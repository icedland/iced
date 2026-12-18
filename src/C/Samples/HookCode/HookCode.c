/*
    Iced (Dis)Assembler - C sample: move code in memory, eg. to hook a function

This example produces the following output:
Original code:
00007FFAC46ACDA4 48895C2410              mov       [rsp+10h],rbx
00007FFAC46ACDA9 4889742418              mov       [rsp+18h],rsi
00007FFAC46ACDAE 55                      push      rbp
00007FFAC46ACDAF 57                      push      rdi
00007FFAC46ACDB0 4156                    push      r14
00007FFAC46ACDB2 488DAC2400FFFFFF        lea       rbp,[rsp-100h]
00007FFAC46ACDBA 4881EC00020000          sub       rsp,200h
00007FFAC46ACDC1 488B0518570A00          mov       rax,[rel 7FFAC47524E0h]
00007FFAC46ACDC8 4833C4                  xor       rax,rsp
00007FFAC46ACDCB 488985F0000000          mov       [rbp+0F0h],rax
00007FFAC46ACDD2 4C8B052F240A00          mov       r8,[rel 7FFAC474F208h]
00007FFAC46ACDD9 488D05787C0400          lea       rax,[rel 7FFAC46F4A58h]
00007FFAC46ACDE0 33FF                    xor       edi,edi

Original + patched code:
00007FFAC46ACDA4 48B8F0DEBC9A78563412    mov       rax,123456789ABCDEF0h
00007FFAC46ACDAE FFE0                    jmp       rax
00007FFAC46ACDB0 4156                    push      r14
00007FFAC46ACDB2 488DAC2400FFFFFF        lea       rbp,[rsp-100h]
00007FFAC46ACDBA 4881EC00020000          sub       rsp,200h
00007FFAC46ACDC1 488B0518570A00          mov       rax,[rel 7FFAC47524E0h]
00007FFAC46ACDC8 4833C4                  xor       rax,rsp
00007FFAC46ACDCB 488985F0000000          mov       [rbp+0F0h],rax
00007FFAC46ACDD2 4C8B052F240A00          mov       r8,[rel 7FFAC474F208h]
00007FFAC46ACDD9 488D05787C0400          lea       rax,[rel 7FFAC46F4A58h]
00007FFAC46ACDE0 33FF                    xor       edi,edi

Moved code:
00007FFAC48ACDA4 48895C2410              mov       [rsp+10h],rbx
00007FFAC48ACDA9 4889742418              mov       [rsp+18h],rsi
00007FFAC48ACDAE 55                      push      rbp
00007FFAC48ACDAF 57                      push      rdi
00007FFAC48ACDB0 E9FBFFDFFF              jmp       00007FFAC46ACDB0h
*/
#include <stdio.h>
#include <string.h>
#include "Iced.h"

#define EXAMPLE_CODE_BITNESS 64
#define HEXBYTES_COLUMN_BYTE_LENGTH 12

static void Disassemble(const uint8_t *data, size_t size, uint64_t rip) {
  Instruction instruction;
  Decoder *decoder = Decoder_Create(EXAMPLE_CODE_BITNESS, data, size, rip, DecoderOptions_NONE);
  struct TNasmFormatter *formatter = NasmFormatter_Create(NULL, NULL, NULL);
  Formatter_SetFirstOperandCharIndex((uint8_t *)formatter, TFormatterType_Nasm, 10);
  while (Decoder_CanDecode(decoder)) {
    const uint8_t *text;
    size_t text_len, i;
    Decoder_Decode(decoder, &instruction);
    NasmFormatter_Format(formatter, &instruction, &text, &text_len);
    printf("%016llX ", (unsigned long long)(instruction.next_rip - instruction.len));
    for (i = 0; i < instruction.len; i++)
      printf("%02X", *data++);
    for (i = instruction.len; i < HEXBYTES_COLUMN_BYTE_LENGTH; i++)
      printf("  ");
    printf("%.*s\n", (int)text_len, (const char *)text);
  }
  printf("\n");
  IcedFreeMemory((uint8_t *)formatter);
  IcedFreeMemory((uint8_t *)decoder);
}

#define EXAMPLE_CODE_RIP 0x00007FFAC46ACDA4ULL
static uint8_t EXAMPLE_CODE[] = {
  0x48, 0x89, 0x5C, 0x24, 0x10, 0x48, 0x89, 0x74, 0x24, 0x18, 0x55, 0x57, 0x41, 0x56, 0x48, 0x8D,
  0xAC, 0x24, 0x00, 0xFF, 0xFF, 0xFF, 0x48, 0x81, 0xEC, 0x00, 0x02, 0x00, 0x00, 0x48, 0x8B, 0x05,
  0x18, 0x57, 0x0A, 0x00, 0x48, 0x33, 0xC4, 0x48, 0x89, 0x85, 0xF0, 0x00, 0x00, 0x00, 0x4C, 0x8B,
  0x05, 0x2F, 0x24, 0x0A, 0x00, 0x48, 0x8D, 0x05, 0x78, 0x7C, 0x04, 0x00, 0x33, 0xFF
};

int main(void) {
  /* We'll overwrite the first instructions with 'mov rax,imm64' + 'jmp rax' */
  const size_t required_bytes = 10 + 2;
  const uint64_t YOUR_FUNC = 0x123456789ABCDEF0ULL; /* Address of your code */
  Instruction instructions[16], instruction;
  TBlockEncoderResult results;
  BlockEncoderResult *result_memory;
  Decoder *decoder;
  size_t count = 0, total_bytes = 0;
  uint64_t relocated_base_address;

  printf("Original code:\n");
  Disassemble(EXAMPLE_CODE, sizeof(EXAMPLE_CODE), EXAMPLE_CODE_RIP);

  /* Decode the first few instructions until we have enough bytes to patch */
  decoder = Decoder_Create(EXAMPLE_CODE_BITNESS, EXAMPLE_CODE, sizeof(EXAMPLE_CODE), EXAMPLE_CODE_RIP, DecoderOptions_NONE);
  while (Decoder_CanDecode(decoder)) {
    Decoder_Decode(decoder, &instruction);
    if (instruction.code == Code_INVALID) {
      printf("Error: Decoding failed.\n");
      return 1;
    }
    instructions[count++] = instruction;
    total_bytes += instruction.len;
    if (total_bytes >= required_bytes)
      break;
    /* Branches would need extra work (their targets move too), not done in this simple example */
    if (Code_FlowControl(instruction.code) != FlowControl_Next) {
      printf("Not supported by this simple example.\n");
      return 1;
    }
  }
  IcedFreeMemory((uint8_t *)decoder);
  if (total_bytes < required_bytes || count < 1) {
    printf("Not enough bytes!\n");
    return 1;
  }

  /* Add a jmp back to the original code, unless the last instruction is a return */
  instruction = instructions[count - 1];
  if (Code_FlowControl(instruction.code) != FlowControl_Return) {
    Instruction_With_Branch(&instruction, Code_Jmp_rel32_64, instruction.next_rip);
    instructions[count++] = instruction;
  }

  /* Relocate the code to some new location. It can fix short/near branches and
     convert them to short/near/long forms if needed. This also works even if it's a
     jrcxz/loop/loopcc instruction which only have short forms. */
  relocated_base_address = EXAMPLE_CODE_RIP + 0x200000;
  result_memory = BlockEncoder(EXAMPLE_CODE_BITNESS, relocated_base_address, instructions, count, &results, BlockEncoderOptions_NONE);
  if (results.code_buffer == NULL) {
    printf("Encoding failed.\n");
    return 1;
  }

  /* Patch the original code. Pretend that we use some OS API to write to memory...
     We could use the BlockEncoder/Encoder for this but it's easy to do yourself too.
     This is 'mov rax,imm64; jmp rax' */
  EXAMPLE_CODE[0] = 0x48; /* \ 'MOV RAX,imm64' */
  EXAMPLE_CODE[1] = 0xB8; /* / */
  memcpy(&EXAMPLE_CODE[2], &YOUR_FUNC, sizeof(YOUR_FUNC));
  EXAMPLE_CODE[10] = 0xFF; /* \ JMP RAX */
  EXAMPLE_CODE[11] = 0xE0; /* / */

  printf("Original + patched code:\n");
  Disassemble(EXAMPLE_CODE, sizeof(EXAMPLE_CODE), EXAMPLE_CODE_RIP);

  printf("Moved code:\n");
  Disassemble(results.code_buffer, results.code_buffer_len, relocated_base_address);

  IcedFreeMemory((uint8_t *)result_memory);
  printf("Press enter to exit.\n");
  getchar();
  return 0;
}
