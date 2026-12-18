/*
    Iced (Dis)Assembler - C sample: fast disassembly with the specialized formatter and a callback

This example produces the following output:
00007FFAC46ACDA4 48895C2410          mov [rsp+0x10],rbx
00007FFAC46ACDA9 4889742418          mov [rsp+0x18],rsi
00007FFAC46ACDAE 55                  push rbp
00007FFAC46ACDAF 57                  push rdi
00007FFAC46ACDB0 4156                push r14
00007FFAC46ACDB2 488DAC2400FFFFFF    lea rbp,[rsp-0x100]
00007FFAC46ACDBA 4881EC00020000      sub rsp,0x200
00007FFAC46ACDC1 488B0518570A00      mov rax,[0x7FFAC47524E0]
00007FFAC46ACDC8 4833C4              xor rax,rsp
00007FFAC46ACDCB 488985F0000000      mov [rbp+0xF0],rax
00007FFAC46ACDD2 4C8B052F240A00      mov r8,[0x7FFAC474F208]
00007FFAC46ACDD9 488D05787C0400      lea rax,[0x7FFAC46F4A58]
00007FFAC46ACDE0 33FF                xor edi,edi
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

/* Called for every decoded and formatted instruction; UserData points to the read position in EXAMPLE_CODE */
static void DecodeFormatCallback(Instruction *instruction, const uint8_t *formatted, size_t size, bool *stop, void *user_data) {
  const uint8_t **data = (const uint8_t **)user_data;
  size_t i;
  (void)stop;
  printf("%016llX ", (unsigned long long)(instruction->next_rip - instruction->len));
  for (i = 0; i < instruction->len; i++)
    printf("%02X", *(*data)++);
  for (i = instruction->len; i < HEXBYTES_COLUMN_BYTE_LENGTH; i++)
    printf("  ");
  printf("%.*s\n", (int)size, (const char *)formatted);
}

int main(void) {
  const uint8_t *data = EXAMPLE_CODE;
  Decoder *decoder = Decoder_Create(EXAMPLE_CODE_BITNESS, EXAMPLE_CODE, sizeof(EXAMPLE_CODE), EXAMPLE_CODE_RIP, DecoderOptions_NONE);
  struct TSpecializedFormatter *formatter = SpecializedFormatter_Create(NULL, NULL);

  SpecializedFormatter_SetUseHexPrefix(formatter, true);
  /* No db/dw/dd/dq, no output buffer check, no symbol resolver: the fastest variant */
  SpecializedFormatter_DecodeFormatToEnd(decoder, formatter, 0, DecodeFormatCallback, &data);

  IcedFreeMemory((uint8_t *)formatter);
  IcedFreeMemory((uint8_t *)decoder);
  printf("Press enter to exit.\n");
  getchar();
  return 0;
}
