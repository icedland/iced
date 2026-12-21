/*
    Iced (Dis)Assembler - C sample: format through a callback that gets each piece of text with its kind, eg. to colorize it
    (the Delphi sample writes into a RichEdit, this one colors the console with ANSI escape sequences)

This example produces the following output:
00007FFAC46ACDA4 48895C2410          mov     [rsp+10h],rbx
00007FFAC46ACDA9 4889742418          mov     [rsp+18h],rsi
00007FFAC46ACDAE 55                  push    rbp
00007FFAC46ACDAF 57                  push    rdi
00007FFAC46ACDB0 4156                push    r14
00007FFAC46ACDB2 488DAC2400FFFFFF    lea     rbp,[rsp-100h]
00007FFAC46ACDBA 4881EC00020000      sub     rsp,200h
00007FFAC46ACDC1 488B0518570A00      mov     rax,[7FFAC47524E0h]
00007FFAC46ACDC8 4833C4              xor     rax,rsp
00007FFAC46ACDCB 488985F0000000      mov     [rbp+0F0h],rax
00007FFAC46ACDD2 4C8B052F240A00      mov     r8,[7FFAC474F208h]
00007FFAC46ACDD9 488D05787C0400      lea     rax,[7FFAC46F4A58h]
00007FFAC46ACDE0 33FF                xor     edi,edi
*/
#include <stdio.h>
#include <windows.h>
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

static bool use_colors;

/* Gets every piece of the formatted instruction together with its kind (FormatterTextKind) */
static void FormatterOutputCallback(const char *text, uint8_t kind, void *user_data) {
  const char *color;
  (void)user_data;
  switch (kind) {
  case FormatterTextKind_Directive:
  case FormatterTextKind_Keyword:  color = "\x1b[93m"; break; /* yellow */
  case FormatterTextKind_Prefix:
  case FormatterTextKind_Mnemonic: color = "\x1b[91m"; break; /* red */
  case FormatterTextKind_Register: color = "\x1b[31m"; break; /* maroon */
  case FormatterTextKind_Number:   color = "\x1b[90m"; break; /* gray */
  default:                         color = "\x1b[0m";  break;
  }
  if (use_colors)
    printf("%s%s\x1b[0m", color, text);
  else
    printf("%s", text);
}

int main(void) {
  Instruction instruction;
  DWORD mode;
  HANDLE console = GetStdHandle(STD_OUTPUT_HANDLE);
  Decoder *decoder = Decoder_Create(EXAMPLE_CODE_BITNESS, EXAMPLE_CODE, sizeof(EXAMPLE_CODE), EXAMPLE_CODE_RIP, DecoderOptions_NONE);
  struct TIntelFormatter *formatter = IntelFormatter_Create(NULL, NULL, NULL);
  struct TFormatterOutput *output = FormatterOutput_Create(FormatterOutputCallback, NULL);

  /* Colors only on a console that understands escape sequences, plain text when redirected */
  use_colors = GetConsoleMode(console, &mode) && SetConsoleMode(console, mode | ENABLE_VIRTUAL_TERMINAL_PROCESSING);

  Formatter_SetFirstOperandCharIndex((uint8_t *)formatter, TFormatterType_Intel, 8);
  while (Decoder_CanDecode(decoder)) {
    size_t i, start_index;
    Decoder_Decode(decoder, &instruction);
    start_index = (size_t)(instruction.next_rip - instruction.len - EXAMPLE_CODE_RIP);
    printf("%016llX ", (unsigned long long)(instruction.next_rip - instruction.len));
    for (i = 0; i < instruction.len; i++)
      printf("%02X", EXAMPLE_CODE[start_index + i]);
    for (i = instruction.len; i < HEXBYTES_COLUMN_BYTE_LENGTH; i++)
      printf("  ");
    Formatter_FormatCallback((uint8_t *)formatter, TFormatterType_Intel, &instruction, output);
    printf("\n");
  }

  IcedFreeMemory((uint8_t *)output);
  IcedFreeMemory((uint8_t *)formatter);
  IcedFreeMemory((uint8_t *)decoder);
  printf("Press enter to exit.\n");
  getchar();
  return 0;
}
