/*
    Iced (Dis)Assembler - C sample: create instructions, encode them with the BlockEncoder and disassemble the result

This example produces the following output:
00001248FC840000 55                push    %rbp
00001248FC840001 57                push    %rdi
00001248FC840002 56                push    %rsi
00001248FC840003 4881EC50000000    sub     $0x50,%rsp
00001248FC84000A C5F877            vzeroupper
00001248FC84000D 488D6C2460        lea     0x60(%rsp),%rbp
00001248FC840012 488BF1            mov     %rcx,%rsi
00001248FC840015 488D7DC8          lea     -0x38(%rbp),%rdi
00001248FC840019 B90A000000        mov     $0xA,%ecx
00001248FC84001E 33C0              xor     %eax,%eax
00001248FC840020 F3AB              rep stos %eax,(%rdi)
00001248FC840022 4881FE78563412    cmp     $0x12345678,%rsi
00001248FC840029 7501              jne     0x00001248FC84002C
00001248FC84002B 90                nop
00001248FC84002C 4533FF            xor     %r15d,%r15d
00001248FC84002F 4C8D3501000000    lea     0x1248FC840037,%r14
00001248FC840036 90                nop
00001248FC840037 12345678          .byte   0x12,0x34,0x56,0x78
*/
#include <stdio.h>
#include <string.h>
#include "Iced.h"

#define HEXBYTES_COLUMN_BYTE_LENGTH 16
#define EXAMPLE_CODE_BITNESS 64
#define EXAMPLE_CODE_RIP 0x00001248FC840000ULL
static const uint8_t raw_data[] = { 0x12, 0x34, 0x56, 0x78 };

/* A tiny instruction list: all created instructions get an IP of 0. A label is just an IP,
   the branch instruction's *target* IP must be equal to the IP of the target instruction. */
static Instruction instructions[32];
static size_t count;
static uint64_t next_label = 1;

static uint64_t create_label(void) { return next_label++; }
static void add(Instruction instruction) { instructions[count++] = instruction; }
static void add_with_label(Instruction instruction, uint64_t label) { instruction.next_rip = label + instruction.len; add(instruction); }

static TMemoryOperand memory_base_displ(uint8_t base, int64_t displacement) {
  TMemoryOperand memory;
  memset(&memory, 0, sizeof(memory));
  memory.base = base;
  memory.scale = 1;
  memory.displacement = displacement;
  memory.displ_size = 1;
  return memory;
}

static void print_line(uint64_t ip, const uint8_t *bytes, size_t len, const uint8_t *text, size_t text_len) {
  size_t i;
  printf("%016llX ", (unsigned long long)ip);
  for (i = 0; i < len; i++)
    printf("%02X", bytes[i]);
  for (i = 2 * len; i < HEXBYTES_COLUMN_BYTE_LENGTH + 2; i++)
    printf(" ");
  printf("%.*s\n", (int)text_len, (const char *)text);
}

int main(void) {
  Instruction instruction;
  TMemoryOperand memory;
  TBlockEncoderResult results;
  BlockEncoderResult *result_memory;
  struct TGasFormatter *formatter;
  Decoder *decoder;
  const uint8_t *data, *text;
  size_t text_len;
  uint64_t label1, data1;

  label1 = create_label();

  Instruction_With1_Register(&instruction, Code_Push_r64, Register_RBP); add(instruction);
  Instruction_With1_Register(&instruction, Code_Push_r64, Register_RDI); add(instruction);
  Instruction_With1_Register(&instruction, Code_Push_r64, Register_RSI); add(instruction);
  Instruction_With2_Register_u32(&instruction, Code_Sub_rm64_imm32, Register_RSP, 0x50); add(instruction);
  Instruction_With(&instruction, Code_VEX_Vzeroupper); add(instruction);
  memory = memory_base_displ(Register_RSP, 0x60);
  Instruction_With2_Register_MemoryOperand(&instruction, Code_Lea_r64_m, Register_RBP, &memory); add(instruction);
  Instruction_With2_Register_Register(&instruction, Code_Mov_r64_rm64, Register_RSI, Register_RCX); add(instruction);
  memory = memory_base_displ(Register_RBP, -0x38);
  Instruction_With2_Register_MemoryOperand(&instruction, Code_Lea_r64_m, Register_RDI, &memory); add(instruction);
  Instruction_With2_Register_u32(&instruction, Code_Mov_r32_imm32, Register_ECX, 0x0A); add(instruction);
  Instruction_With2_Register_Register(&instruction, Code_Xor_r32_rm32, Register_EAX, Register_EAX); add(instruction);
  Instruction_With_Rep_stosd(&instruction, EXAMPLE_CODE_BITNESS); add(instruction);
  Instruction_With2_Register_u32(&instruction, Code_Cmp_rm64_imm32, Register_RSI, 0x12345678); add(instruction);
  /* Create a branch instruction that references label1 */
  Instruction_With_Branch(&instruction, Code_Jne_rel32_64, label1); add(instruction);
  Instruction_With(&instruction, Code_Nopd); add(instruction);
  /* Add the instruction that is the target of the branch */
  Instruction_With2_Register_Register(&instruction, Code_Xor_r32_rm32, Register_R15D, Register_R15D); add_with_label(instruction, label1);

  /* Create an instruction that accesses some data using an RIP relative memory operand */
  data1 = create_label();
  memory = memory_base_displ(Register_RIP, (int64_t)data1);
  Instruction_With2_Register_MemoryOperand(&instruction, Code_Lea_r64_m, Register_R14, &memory); add(instruction);
  Instruction_With(&instruction, Code_Nopd); add(instruction);
  Instruction_With_Declare_Byte_4(&instruction, raw_data[0], raw_data[1], raw_data[2], raw_data[3]); add_with_label(instruction, data1);

  /* Use BlockEncoder to encode a block of instructions. This block can contain any
     number of branches and any number of instructions. It does support encoding more
     than one block but it's rarely needed. It uses Encoder to encode all instructions.
     If the target of a branch is too far away, it can fix it to use a longer branch.
     This can be disabled by enabling some BlockEncoderOptions flags. */
  result_memory = BlockEncoder(EXAMPLE_CODE_BITNESS, EXAMPLE_CODE_RIP, instructions, count, &results, BlockEncoderOptions_NONE);
  if (results.code_buffer == NULL) {
    printf("Encoding failed.\n");
    return 1;
  }

  /* Now disassemble the encoded instructions. Note that the 'jmp near'
     instruction was turned into a 'jmp short' instruction because we
     didn't disable branch optimizations. */
  data = results.code_buffer;
  decoder = Decoder_Create(EXAMPLE_CODE_BITNESS, results.code_buffer, results.code_buffer_len - sizeof(raw_data), EXAMPLE_CODE_RIP, DecoderOptions_NONE);
  formatter = GasFormatter_Create(NULL, NULL, NULL);
  Formatter_SetFirstOperandCharIndex((uint8_t *)formatter, TFormatterType_Gas, 8);
  while (Decoder_CanDecode(decoder)) {
    Decoder_Decode(decoder, &instruction);
    GasFormatter_Format(formatter, &instruction, &text, &text_len);
    print_line(instruction.next_rip - instruction.len, data, instruction.len, text, text_len);
    data += instruction.len;
  }

  /* The raw data at the end: a "db" pseudo instruction */
  Instruction_With_Declare_Byte_4(&instruction, data[0], data[1], data[2], data[3]);
  instruction.len = sizeof(raw_data);
  GasFormatter_Format(formatter, &instruction, &text, &text_len);
  print_line(Decoder_GetIP(decoder), data, sizeof(raw_data), text, text_len);

  IcedFreeMemory((uint8_t *)formatter);
  IcedFreeMemory((uint8_t *)decoder);
  IcedFreeMemory((uint8_t *)result_memory); /* frees results.code_buffer & co. */
  printf("Press enter to exit.\n");
  getchar();
  return 0;
}
