/*
    Iced (Dis)Assembler - C sample: show symbols instead of addresses

This example produces the following output:
mov rcx,[rdx+my_data (5AA55AA5h)]
*/
#include <stdio.h>
#include "Iced.h"

static const struct { uint64_t offset; const char *name; } Symbols[] = {
  { 0x5AA55AA5, "my_data" }
};

/* Returns the symbol at Address, or "" if there is none */
static const char *SymbolResolverCallback(const Instruction *instruction, uint32_t operand, uint32_t instruction_operand,
                                          uint64_t address, uint32_t size, void *user_data) {
  size_t i;
  (void)instruction; (void)operand; (void)instruction_operand; (void)size; (void)user_data;
  for (i = 0; i < sizeof(Symbols) / sizeof(Symbols[0]); i++) {
    if (Symbols[i].offset == address)
      return Symbols[i].name;
  }
  return "";
}

#define EXAMPLE_CODE_BITNESS 64
#define EXAMPLE_CODE_RIP 0
static const uint8_t EXAMPLE_CODE[] = { 0x48, 0x8B, 0x8A, 0xA5, 0x5A, 0xA5, 0x5A };

int main(void) {
  Instruction instruction;
  const uint8_t *text;
  size_t text_len;
  Decoder *decoder = Decoder_Create(EXAMPLE_CODE_BITNESS, EXAMPLE_CODE, sizeof(EXAMPLE_CODE), EXAMPLE_CODE_RIP, DecoderOptions_NONE);
  struct TNasmFormatter *formatter = NasmFormatter_Create(SymbolResolverCallback, NULL, NULL);

  Formatter_SetShowSymbolAddress((uint8_t *)formatter, TFormatterType_Nasm, true);
  Decoder_Decode(decoder, &instruction);
  NasmFormatter_Format(formatter, &instruction, &text, &text_len);
  printf("%.*s\n", (int)text_len, (const char *)text);

  IcedFreeMemory((uint8_t *)formatter);
  IcedFreeMemory((uint8_t *)decoder);
  printf("Press enter to exit.\n");
  getchar();
  return 0;
}
