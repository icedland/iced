/*
    Iced (Dis)Assembler - C sample: decode and format instructions
    (the Delphi samples DisassembleLocal, DisassembleGlobal and DisassembleStringLists in one)

This example produces the following output:
00007FFAC46ACDA4 48895C2410          mov       [rsp+10h],rbx
00007FFAC46ACDA9 4889742418          mov       [rsp+18h],rsi
00007FFAC46ACDAE 55                  push      rbp
00007FFAC46ACDAF 57                  push      rdi
00007FFAC46ACDB0 4156                push      r14
00007FFAC46ACDB2 488DAC2400FFFFFF    lea       rbp,[rsp-100h]
00007FFAC46ACDBA 4881EC00020000      sub       rsp,200h
00007FFAC46ACDC1 488B0518570A00      mov       rax,[rel 7FFA`C475`24E0h]
00007FFAC46ACDC8 4833C4              xor       rax,rsp
00007FFAC46ACDCB 488985F0000000      mov       [rbp+0F0h],rax
00007FFAC46ACDD2 4C8B052F240A00      mov       r8,[rel 7FFA`C474`F208h]
00007FFAC46ACDD9 488D05787C0400      lea       rax,[rel 7FFA`C46F`4A58h]
00007FFAC46ACDE0 33FF                xor       edi,edi
*/
#include <stdio.h>
#include "Iced.h"

#define HEXBYTES_COLUMN_BYTE_LENGTH 10
#define EXAMPLE_CODE_BITNESS 64
#define EXAMPLE_CODE_RIP 0x00007FFAC46ACDA4ULL
static const uint8_t EXAMPLE_CODE[] = {
  0x48, 0x89, 0x5C, 0x24, 0x10, 0x48, 0x89, 0x74, 0x24, 0x18, 0x55, 0x57, 0x41, 0x56, 0x48, 0x8D,
  0xAC, 0x24, 0x00, 0xFF, 0xFF, 0xFF, 0x48, 0x81, 0xEC, 0x00, 0x02, 0x00, 0x00, 0x48, 0x8B, 0x05,
  0x18, 0x57, 0x0A, 0x00, 0x48, 0x33, 0xC4, 0x48, 0x89, 0x85, 0xF0, 0x00, 0x00, 0x00, 0x4C, 0x8B,
  0x05, 0x2F, 0x24, 0x0A, 0x00, 0x48, 0x8D, 0x05, 0x78, 0x7C, 0x04, 0x00, 0x33, 0xFF
};

int main(void) {
  Instruction instruction;
  Decoder *decoder = Decoder_Create(EXAMPLE_CODE_BITNESS, EXAMPLE_CODE, sizeof(EXAMPLE_CODE), EXAMPLE_CODE_RIP, DecoderOptions_NONE);
  /* Formatters: Masm*, Nasm*, Gas* (AT&T) and Intel* (XED).
     For fastest code, see SpecializedFormatter which is ~3.3x faster. Use it if formatting
     speed is more important than being able to re-assemble formatted instructions. */
  struct TNasmFormatter *formatter = NasmFormatter_Create(NULL, NULL, NULL);

  /* Change some options, there are many more */
  Formatter_SetDigitSeparator((uint8_t *)formatter, TFormatterType_Nasm, "`");
  Formatter_SetFirstOperandCharIndex((uint8_t *)formatter, TFormatterType_Nasm, 10);

  while (Decoder_CanDecode(decoder)) {
    const uint8_t *text;
    size_t text_len, i;
    uint64_t ip;

    Decoder_Decode(decoder, &instruction);
    NasmFormatter_Format(formatter, &instruction, &text, &text_len);

    /* Eg. "00007FFAC46ACDB2 488DAC2400FFFFFF     lea       rbp,[rsp-100h]" */
    ip = instruction.next_rip - instruction.len;
    printf("%016llX ", (unsigned long long)ip);
    for (i = 0; i < instruction.len; i++)
      printf("%02X", EXAMPLE_CODE[(size_t)(ip - EXAMPLE_CODE_RIP) + i]);
    for (i = instruction.len; i < HEXBYTES_COLUMN_BYTE_LENGTH; i++)
      printf("  ");
    printf("%.*s\n", (int)text_len, (const char *)text);
  }

  IcedFreeMemory((uint8_t *)formatter);
  IcedFreeMemory((uint8_t *)decoder);
  printf("Press enter to exit.\n");
  getchar();
  return 0;
}
