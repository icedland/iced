/*
    Iced (Dis)Assembler - C sample: decode old/removed instructions (MPX, Cyrix, ...), they need decoder options

This example produces the following output:
00000000731E0A03 660F1A08  bndmov bnd1,[eax]
00000000731E0A07 0F26DE    mov tr3,esi
00000000731E0A0A 0F3600    rdshr [eax]
00000000731E0A0D 0F39      dmint
00000000731E0A0F 0F7808    svdc [eax],cs
00000000731E0A12 0F3D      cpu_read
00000000731E0A14 0F5808    pmvzb mm1,[eax]
00000000731E0A17 DFFC      frinear
00000000731E0A19 0F3F      altinst
*/
#include <stdio.h>
#include "Iced.h"

#define HEXBYTES_COLUMN_BYTE_LENGTH 5
#define EXAMPLE_CODE_BITNESS 32
#define EXAMPLE_CODE_RIP 0x731E0A03ULL
static const uint8_t EXAMPLE_CODE[] = {
  0x66, 0x0F, 0x1A, 0x08, /* bndmov bnd1,[eax] */
  0x0F, 0x26, 0xDE,       /* mov tr3,esi */
  0x0F, 0x36, 0x00,       /* rdshr [eax] */
  0x0F, 0x39,             /* dmint */
  0x0F, 0x78, 0x08,       /* svdc [eax],cs */
  0x0F, 0x3D,             /* cpu_read */
  0x0F, 0x58, 0x08,       /* pmvzb mm1,[eax] */
  0xDF, 0xFC,             /* frinear */
  0x0F, 0x3F              /* altinst */
};

int main(void) {
  Instruction instruction;
  Decoder *decoder = Decoder_Create(EXAMPLE_CODE_BITNESS, EXAMPLE_CODE, sizeof(EXAMPLE_CODE), EXAMPLE_CODE_RIP,
    DecoderOptions_MPX | DecoderOptions_MOV_TR | DecoderOptions_CYRIX | DecoderOptions_CYRIX_DMI | DecoderOptions_ALTINST);
  struct TNasmFormatter *formatter = NasmFormatter_Create(NULL, NULL, NULL);

  while (Decoder_CanDecode(decoder)) {
    const uint8_t *text;
    size_t text_len, i;
    uint64_t ip;

    Decoder_Decode(decoder, &instruction);
    NasmFormatter_Format(formatter, &instruction, &text, &text_len);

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
