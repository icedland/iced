// Layout of the iced-x86 types that cross the DLL boundary. Instruction is #[repr(C)] (see instruction.rs), the
// small ones are not #[repr(C)] in iced-x86, so rustc may lay them out differently after a toolchain update. Iced.h (cbindgen.toml: after_includes) and
// uIced.Types.pas (TInstruction, TFpuStackIncrementInfo, TMemorySizeInfo, TConstantOffsets, TRelocInfo)
// hard-code this layout: if this test fails, update both.  Run: cargo test
use core::mem::{offset_of, size_of};
use iced_x86_rust::*;

fn bytes<T>(v: &T) -> &[u8] {
	unsafe { core::slice::from_raw_parts(v as *const T as *const u8, size_of::<T>()) }
}

#[test]
fn enum_sizes() {
	assert_eq!(size_of::<Code>(), 2);
	for (name, size) in [
		("Register", size_of::<Register>()),
		("OpKind", size_of::<OpKind>()),
		("MemorySize", size_of::<MemorySize>()),
		("CpuidFeature", size_of::<CpuidFeature>()),
		("NumberBase", size_of::<NumberBase>()),
		("OpAccess", size_of::<OpAccess>()),
	] {
		assert_eq!(size, 1, "{name}");
	}
}

#[test]
fn instruction_layout() {
	// next_rip@0 mem_displ@8 flags1@16 immediate@20 code@24 mem_base_reg@26 mem_index_reg@27 regs@28 op_kinds@32 scale@36 displ_size@37 len@38
	assert_eq!(size_of::<Instruction>(), 40);
	let mem = MemoryOperand::with_base_index_scale_displ_size(Register::RBX, Register::RCX, 4, 0x1122_3344, 4);
	let mut i = Instruction::with2(Code::Mov_rm64_imm32, mem, 0x5566_7788u32).unwrap();
	i.set_next_ip(0xA1A2_A3A4_A5A6_A7A8);
	i.set_len(9);
	let b = bytes(&i).to_vec();
	assert_eq!(b[0..8], 0xA1A2_A3A4_A5A6_A7A8u64.to_le_bytes());
	assert_eq!(b[8..16], 0x1122_3344u64.to_le_bytes());
	assert_eq!(b[20..24], 0x5566_7788u32.to_le_bytes());
	assert_eq!(b[24..26], (Code::Mov_rm64_imm32 as u16).to_le_bytes());
	assert_eq!(b[26..28], [Register::RBX as u8, Register::RCX as u8]);
	assert_eq!(b[32..34], [i.op0_kind() as u8, i.op1_kind() as u8]); // Memory, Immediate32to64
	assert_eq!(b[36], 2); // scale *4
	assert_eq!(b[37], 3); // displ_size 4 is stored as 3
	assert_eq!(b[38], 9);

	i.set_segment_prefix(Register::FS); // lives in flags1
	let b2 = bytes(&i).to_vec();
	let changed: Vec<usize> = (0..40).filter(|&k| b[k] != b2[k]).collect();
	assert!(!changed.is_empty() && changed.iter().all(|&k| (16..20).contains(&k)), "flags1 @16: {changed:?}");

	let r = Instruction::with2(Code::Mov_r64_rm64, Register::RDX, Register::RSI).unwrap();
	assert_eq!(bytes(&r)[28..30], [Register::RDX as u8, Register::RSI as u8]);
}

#[test]
fn small_structs_layout() {
	let mut d = Decoder::new(64, &[0xD9, 0xC0], DecoderOptions::NONE); // fld st(0)
	let fpu = d.decode().fpu_stack_increment_info();
	assert_eq!(bytes(&fpu)[0..6], [0xFF, 0xFF, 0xFF, 0xFF, 0, 1]); // increment@0 conditional@4 writes_top@5
	assert_eq!(size_of::<FpuStackIncrementInfo>(), 8);

	let msi = MemorySize::Packed128_UInt16.info(); // size@0 element_size@2 memory_size@4 element_type@5 is_signed@6 is_broadcast@7
	assert_eq!(bytes(msi), [16, 0, 2, 0, MemorySize::Packed128_UInt16 as u8, MemorySize::UInt16 as u8, 0, 0]);

	let code = [0x48, 0xC7, 0x80, 0x78, 0x56, 0x34, 0x12, 0xEF, 0xBE, 0xAD, 0xDE]; // mov qword [rax+12345678h],0DEADBEEFh
	let mut d = Decoder::new(64, &code, DecoderOptions::NONE);
	let ins = d.decode();
	assert_eq!(bytes(&d.get_constant_offsets(&ins)), [3, 4, 7, 4, 0, 0, 0, 0]);

	assert_eq!(size_of::<RelocInfo>(), 8); // kind (RelocKind) is zero-sized
	assert_eq!(offset_of!(RelocInfo, address), 0);
	assert_eq!(size_of::<FormatterOperandOptions>(), 4);
}
