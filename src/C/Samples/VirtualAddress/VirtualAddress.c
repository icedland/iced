/*
    Iced (Dis)Assembler - C sample: get the virtual address of a memory operand

This example produces the following output:
OK: 0000001FB55A1234
*/
#include <stdio.h>
#include "Iced.h"

#define EXAMPLE_CODE_BITNESS 64
#define EXAMPLE_CODE_RIP 0
#define EXAMPLE_OFFSET 0x0000001FB55A1234ULL
static const uint8_t EXAMPLE_CODE[] = { 0x42, 0x01, 0xB4, 0xE7, 0x34, 0x12, 0x5A, 0xA5 }; /* add [rdi+r12*8-5AA5EDCCh],esi */

/* Returns the value of a register (segment registers: their base address) */
static bool VirtualAddressResolverCallback(uint8_t reg, size_t index, size_t size, uint64_t *address, void *user_data) {
  (void)index; (void)size; (void)user_data;
  switch (reg) {
  case Register_ES: case Register_CS: case Register_SS: case Register_DS: *address = 0; return true;
  case Register_RDI: *address = 0x10000000; return true;
  case Register_R12: *address = 0x000400000000ULL; return true;
  default: return false;
  }
}

int main(void) {
  Instruction instruction;
  uint64_t offset;
  Decoder *decoder = Decoder_Create(EXAMPLE_CODE_BITNESS, EXAMPLE_CODE, sizeof(EXAMPLE_CODE), EXAMPLE_CODE_RIP, DecoderOptions_NONE);

  Decoder_Decode(decoder, &instruction);
  offset = Instruction_VirtualAddress(&instruction, VirtualAddressResolverCallback, 0, 0, NULL); /* operand 0, element 0 */
  if (offset == EXAMPLE_OFFSET)
    printf("OK: %016llX\n", (unsigned long long)offset);
  else
    printf("Failed.\n");

  IcedFreeMemory((uint8_t *)decoder);
  printf("Press enter to exit.\n");
  getchar();
  return 0;
}
