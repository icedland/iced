/*
    Iced (Dis)Assembler - C sample: instruction info, eg. read/written registers and memory, flow control, RFLAGS, ...

This example produces the following output:
00007FFAC46ACDA4 48895C2410 mov [rsp+10h],rbx
    OpCode: o64 89 /r
    Instruction: MOV r/m64, r64
    Encoding: Legacy
    Mnemonic: Mov
    Code: Mov_rm64_r64
    CpuidFeature: X64
    FlowControl: Next
    Displacement offset = 4, size = 1
    Memory Size: 8
    Op0Access: Write
    Op1Access: Read
    Op0: r64_or_mem
    Op1: r64_reg
    Used reg: RSP:Read
    Used reg: RBX:Read
    Used mem: SS:RSP+0x10:None:1:UInt64:Write:Code64:0
00007FFAC46ACDA9 4889742418 mov [rsp+18h],rsi
    OpCode: o64 89 /r
    Instruction: MOV r/m64, r64
    Encoding: Legacy
    Mnemonic: Mov
    Code: Mov_rm64_r64
    CpuidFeature: X64
    FlowControl: Next
    Displacement offset = 4, size = 1
    Memory Size: 8
    Op0Access: Write
    Op1Access: Read
    Op0: r64_or_mem
...
*/
#include <stdio.h>
#include <string.h>
#include "Iced.h"

#define EXAMPLE_CODE_BITNESS 64
#define EXAMPLE_CODE_RIP 0x00007FFAC46ACDA4ULL
static const uint8_t EXAMPLE_CODE[] = {
  0x48, 0x89, 0x5C, 0x24, 0x10, 0x48, 0x89, 0x74, 0x24, 0x18, 0x55, 0x57, 0x41, 0x56, 0x48, 0x8D,
  0xAC, 0x24, 0x00, 0xFF, 0xFF, 0xFF, 0x48, 0x81, 0xEC, 0x00, 0x02, 0x00, 0x00, 0x48, 0x8B, 0x05,
  0x18, 0x57, 0x0A, 0x00, 0x48, 0x33, 0xC4, 0x48, 0x89, 0x85, 0xF0, 0x00, 0x00, 0x00, 0x4C, 0x8B,
  0x05, 0x2F, 0x24, 0x0A, 0x00, 0x48, 0x8D, 0x05, 0x78, 0x7C, 0x04, 0x00, 0x33, 0xFF
};

/* The <Enum>_AsString exports write a zero terminated name into a buffer */
typedef void (*AsStringFunc)(uint8_t value, uint8_t *output, size_t size);
static const char *name8(AsStringFunc as_string, uint8_t value, char *buffer, size_t size) {
  as_string(value, (uint8_t *)buffer, size);
  return buffer;
}
#define NAME(func, value) name8(func, (uint8_t)(value), names[name_index++ % 8], sizeof(names[0]))
static char names[8][64];
static unsigned name_index;

/* "OF, SF, ZF" */
static void print_rflags(const char *what, uint32_t flags) {
  static const struct { uint32_t bit; const char *name; } bits[] = {
    { RflagsBits_OF, "OF" }, { RflagsBits_SF, "SF" }, { RflagsBits_ZF, "ZF" }, { RflagsBits_AF, "AF" }, { RflagsBits_CF, "CF" },
    { RflagsBits_PF, "PF" }, { RflagsBits_DF, "DF" }, { RflagsBits_IF, "IF" }, { RflagsBits_AC, "AC" }, { RflagsBits_UIF, "UIF" }
  };
  const char *separator = "";
  size_t i;
  if (flags == RflagsBits_NONE)
    return;
  printf("    RFLAGS %s: ", what);
  for (i = 0; i < sizeof(bits) / sizeof(bits[0]); i++) {
    if (flags & bits[i].bit) {
      printf("%s%s", separator, bits[i].name);
      separator = ", ";
    }
  }
  printf("\n");
}

int main(void) {
  Instruction instruction;
  ConstantOffsets offsets;
  FpuStackIncrementInfo fpu_info;
  struct TCPUIDFeaturesArray cpuid_features;
  struct TOPKindsArray op_kinds;
  struct TOpCodeInfo op_code_info;
  struct TInstructionInfo info;
  MemorySizeInfo memory_size_info;
  char text[256];
  const uint8_t *data = EXAMPLE_CODE, *formatted;
  size_t formatted_len;
  uint32_t i, rflags_read, rflags_written, rflags_cleared, rflags_set, rflags_undefined, rflags_modified;
  uint16_t code;

  Decoder *decoder = Decoder_Create(EXAMPLE_CODE_BITNESS, EXAMPLE_CODE, sizeof(EXAMPLE_CODE), EXAMPLE_CODE_RIP, DecoderOptions_NONE);
  struct TMasmFormatter *formatter = MasmFormatter_Create(NULL, NULL, NULL);
  InstructionInfoFactory *info_factory = InstructionInfoFactory_Create();

  while (Decoder_CanDecode(decoder)) {
    Decoder_Decode(decoder, &instruction);
    MasmFormatter_Format(formatter, &instruction, &formatted, &formatted_len);
    code = instruction.code;

    printf("%016llX ", (unsigned long long)(instruction.next_rip - instruction.len));
    for (i = 0; i < instruction.len; i++)
      printf("%02X", *data++);
    printf(" %.*s\n", (int)formatted_len, (const char *)formatted);

    Decoder_GetConstantOffsets(decoder, &instruction, &offsets);
    OpCodeInfo_OpCodeString(code, (uint8_t *)text, sizeof(text));
    printf("    OpCode: %s\n", text);
    OpCodeInfo_InstructionString(code, (uint8_t *)text, sizeof(text));
    printf("    Instruction: %s\n", text);
    printf("    Encoding: %s\n", NAME(EncodingKind_AsString, Code_Encoding(code)));
    Mnemonic_AsString(Code_Mnemonic(code), (uint8_t *)text, sizeof(text));
    printf("    Mnemonic: %s\n", text);
    Code_AsString(code, (uint8_t *)text, sizeof(text));
    printf("    Code: %s\n", text);

    memset(&cpuid_features, 0, sizeof(cpuid_features));
    Code_CPUidFeature(code, &cpuid_features);
    printf("    CpuidFeature: ");
    for (i = 0; i < cpuid_features.Count; i++)
      printf("%s%s", i > 0 ? "AND " : "", NAME(CPUidFeature_AsString, cpuid_features.Entries[i]));
    printf("\n");
    printf("    FlowControl: %s\n", NAME(FlowControl_AsString, Code_FlowControl(code)));

    Instruction_FPU_StackIncrementInfo(&instruction, &fpu_info);
    if (fpu_info.writes_top) {
      if (fpu_info.increment == 0)
        printf("    FPU TOP: the instruction overwrites TOP\n");
      else
        printf("    FPU TOP inc: %d\n", fpu_info.increment);
      printf("    FPU TOP cond write: %s\n", fpu_info.conditional ? "true" : "false");
    }
    if (offsets.displacement_size != 0)
      printf("    Displacement offset = %u, size = %u\n", offsets.displacement_offset, offsets.displacement_size);
    if (offsets.immediate_size != 0)
      printf("    Immediate offset = %u, size = %u\n", offsets.immediate_offset, offsets.immediate_size);
    if (offsets.immediate_size2 != 0)
      printf("    Immediate #2 offset = %u, size = %u\n", offsets.immediate_offset2, offsets.immediate_size2);
    if (Code_IsStackInstruction(code))
      printf("    SP Increment: %d\n", Instruction_StackPointerIncrement(&instruction));
    if (Code_ConditionCode(code) != ConditionCode_None)
      printf("    Condition code: %s\n", NAME(ConditionCode_AsString, Code_ConditionCode(code)));

    rflags_read = Instruction_RFlagsRead(&instruction);
    rflags_written = Instruction_RFlagsWritten(&instruction);
    rflags_cleared = Instruction_RFlagsCleared(&instruction);
    rflags_set = Instruction_RFlagsSet(&instruction);
    rflags_undefined = Instruction_RFlagsUndefined(&instruction);
    rflags_modified = Instruction_RFlagsModified(&instruction);
    print_rflags("Read", rflags_read);
    print_rflags("Written", rflags_written);
    print_rflags("Cleared", rflags_cleared);
    print_rflags("Set", rflags_set);
    print_rflags("Undefined", rflags_undefined);
    print_rflags("Modified", rflags_modified);

    memset(&op_kinds, 0, sizeof(op_kinds));
    Instruction_OPKinds(&instruction, &op_kinds);
    for (i = 0; i < op_kinds.Count; i++) {
      if (op_kinds.Entries[i] == OpKind_Memory) {
        MemorySize_Info(Instruction_MemorySize(&instruction), &memory_size_info);
        if (memory_size_info.size != 0)
          printf("    Memory Size: %u\n", memory_size_info.size);
        break;
      }
    }

    InstructionInfoFactory_Info(info_factory, &instruction, &info, InstructionInfoOptions_NONE);
    for (i = 0; i < Instruction_OPCount(&instruction); i++)
      printf("    Op%uAccess: %s\n", i, NAME(OpAccess_AsString, info.op_accesses[i]));
    Code_OPCode(code, &op_code_info);
    for (i = 0; i < OpCodeInfo_OPCount(code); i++)
      printf("    Op%u: %s\n", i, NAME(OpCodeOperandKind_AsString, op_code_info.op_kinds[i]));
    for (i = 0; i < info.used_registers.Count; i++)
      printf("    Used reg: %s:%s\n", NAME(Register_AsString, info.used_registers.Entries[i].register_),
                                     NAME(OpAccess_AsString, info.used_registers.Entries[i].access));
    for (i = 0; i < info.used_memory_locations.Count; i++) {
      const struct TUsedMemory *m = &info.used_memory_locations.Entries[i];
      printf("    Used mem: %s:%s+0x%02llX:%s:%u:%s:%s:%s:%u\n", NAME(Register_AsString, m->segment), NAME(Register_AsString, m->base),
             (unsigned long long)m->displacement, NAME(Register_AsString, m->index), m->scale, NAME(MemorySize_AsString, m->memory_size),
             NAME(OpAccess_AsString, m->access), NAME(CodeSize_AsString, m->address_size), m->vsib_size);
    }
  }

  IcedFreeMemory((uint8_t *)info_factory);
  IcedFreeMemory((uint8_t *)formatter);
  IcedFreeMemory((uint8_t *)decoder);
  printf("Press enter to exit.\n");
  getchar();
  return 0;
}
