// SPDX-License-Identifier: MIT
// Copyright (C) 2018-present iced project and contributors

// Test ser/de with serde_json and bincode since they trigger different code paths in our generated ser/de impls

use crate::decoder::tests::decoder_mem_test_case::DecoderMemoryTestCase;
use crate::decoder::tests::decoder_test_case::DecoderTestCase;
use crate::decoder::tests::test_cases;
use crate::test_utils::create_decoder;
use crate::test_utils::from_str_conv::to_vec_u8;
use crate::*;

struct TestCase {
	bitness: u32,
	hex_bytes: &'static str,
	ip: u64,
	code: Code,
	decoder_options: u32,
}

impl From<&'static DecoderTestCase> for TestCase {
	fn from(tc: &'static DecoderTestCase) -> Self {
		Self { bitness: tc.bitness, hex_bytes: &tc.hex_bytes, ip: tc.ip, code: tc.code, decoder_options: tc.decoder_options }
	}
}

impl From<&'static DecoderMemoryTestCase> for TestCase {
	fn from(tc: &'static DecoderMemoryTestCase) -> Self {
		Self { bitness: tc.bitness, hex_bytes: &tc.hex_bytes, ip: tc.ip, code: tc.code, decoder_options: tc.decoder_options }
	}
}

#[test]
fn test_serde_json() {
	test_serde(|instruction| {
		let ser_str = serde_json::to_string(instruction).unwrap();
		serde_json::from_str(&ser_str).unwrap()
	});
}

#[test]
fn test_bincode() {
	test_serde(|instruction| {
		let ser_bytes = bincode::serialize(instruction).unwrap();
		#[cfg(not(feature = "__internal_flip"))]
		assert_eq!(ser_bytes.len(), INSTRUCTION_TOTAL_SIZE);
		bincode::deserialize(&ser_bytes).unwrap()
	});
}

fn test_serde<F: Fn(&Instruction) -> Instruction>(f: F) {
	for &bitness in &[16, 32, 64] {
		let tests = test_cases::get_test_cases(bitness)
			.iter()
			.map(TestCase::from)
			.chain(test_cases::get_misc_test_cases(bitness).iter().map(TestCase::from))
			.chain(test_cases::get_mem_test_cases(bitness).iter().map(TestCase::from));
		for tc in tests {
			let bytes = to_vec_u8(tc.hex_bytes).unwrap();
			let (mut decoder, _, _) = create_decoder(tc.bitness, &bytes, tc.ip, tc.decoder_options);
			let instr = decoder.decode();
			assert_eq!(instr.code(), tc.code);
			let de_instr = f(&instr);
			assert!(instr.eq_all_bits(&de_instr));
		}
	}
	#[cfg(feature = "encoder")]
	{
		let instr = Instruction::with_declare_byte(b"\x03\x73\x27\x80\xE7\x49\x11\xEB\xB2\xFA\x13\xC8\x87\x42\xF7\x4B").unwrap();
		let de_instr = f(&instr);
		assert!(instr.eq_all_bits(&de_instr));
	}
}

// flags1 bits 12-14, see InstrFlags1::ROUNDING_CONTROL_SHIFT / ROUNDING_CONTROL_MASK
const ROUNDING_CONTROL_SHIFT: u32 = 12;
const ROUNDING_CONTROL_MAX: u32 = 7;

#[test]
fn test_serde_json_invalid_rounding_control() {
	test_invalid_rounding_control(|flags1| {
		let mut value = serde_json::to_value(Instruction::default()).unwrap();
		assert!(value["flags1"].is_u64());
		value["flags1"] = flags1.into();
		serde_json::from_value(value).ok()
	});
}

#[test]
fn test_bincode_invalid_rounding_control() {
	test_invalid_rounding_control(|flags1| {
		let mut ser_bytes = bincode::serialize(&Instruction::default()).unwrap();
		// Fields before flags1: next_rip (u64), mem_displ (u64)
		const FLAGS1_OFFSET: usize = 16;
		assert_eq!(&ser_bytes[FLAGS1_OFFSET..FLAGS1_OFFSET + 4], &[0, 0, 0, 0]);
		ser_bytes[FLAGS1_OFFSET..FLAGS1_OFFSET + 4].copy_from_slice(&flags1.to_le_bytes());
		bincode::deserialize(&ser_bytes).ok()
	});
}

fn test_invalid_rounding_control<F: Fn(u32) -> Option<Instruction>>(f: F) {
	for rc in 0..=ROUNDING_CONTROL_MAX {
		let result = f(rc << ROUNDING_CONTROL_SHIFT);
		match <RoundingControl as TryFrom<usize>>::try_from(rc as usize) {
			Ok(expected) => {
				let mut instr = Instruction::default();
				instr.set_rounding_control(expected);
				let de_instr = result.unwrap();
				assert!(instr.eq_all_bits(&de_instr));
				assert_eq!(de_instr.rounding_control(), expected);
			}
			Err(_) => assert!(result.is_none(), "rc = {}", rc),
		}
	}
}

// Verifies that the deserializer rejects values that the decoder and the setters (when called with valid arguments) never produce
#[test]
fn test_serde_invalid_fields() {
	use crate::instruction::InstrFlags1;

	fn check(instr: &Instruction, is_valid: bool) {
		let json = serde_json::to_string(instr).unwrap();
		let json_result: Result<Instruction, _> = serde_json::from_str(&json);
		let bin = bincode::serialize(instr).unwrap();
		let bin_result: Result<Instruction, _> = bincode::deserialize(&bin);
		assert_eq!(json_result.is_ok(), is_valid, "json: {}", json);
		assert_eq!(bin_result.is_ok(), is_valid, "bincode: {}", json);
		if is_valid {
			assert!(instr.eq_all_bits(&json_result.unwrap()));
			assert!(instr.eq_all_bits(&bin_result.unwrap()));
		}
	}

	// Segment prefix: 0 = none, 1-6 = ES-GS, 7 = invalid
	for seg in 0..=InstrFlags1::SEGMENT_PREFIX_MASK {
		let mut instr = Instruction::default();
		instr.flags1 = seg << InstrFlags1::SEGMENT_PREFIX_SHIFT;
		check(&instr, seg <= 6);
	}
	for (i, &seg) in [Register::None, Register::ES, Register::CS, Register::SS, Register::DS, Register::FS, Register::GS].iter().enumerate() {
		let mut instr = Instruction::default();
		instr.set_segment_prefix(seg);
		assert_eq!((instr.flags1 >> InstrFlags1::SEGMENT_PREFIX_SHIFT) & InstrFlags1::SEGMENT_PREFIX_MASK, i as u32);
		check(&instr, true);
	}

	// Every flags1 bit is either used (valid when set on its own) or unused (always invalid)
	const UNUSED_FLAGS1_BITS: u32 = 0x03F0_001F;
	for bit in 0..32 {
		let mut instr = Instruction::default();
		instr.flags1 = 1 << bit;
		check(&instr, (UNUSED_FLAGS1_BITS & (1 << bit)) == 0);
	}
	{
		// All valid bits set: GS prefix, 16 data elements, RoundTowardZero, K7, Code64 and all bit flags
		let mut instr = Instruction::default();
		instr.flags1 = !UNUSED_FLAGS1_BITS & !(7 << InstrFlags1::ROUNDING_CONTROL_SHIFT) & !(7 << InstrFlags1::SEGMENT_PREFIX_SHIFT)
			| (4 << InstrFlags1::ROUNDING_CONTROL_SHIFT)
			| (6 << InstrFlags1::SEGMENT_PREFIX_SHIFT);
		check(&instr, true);
	}

	// displ_size: 0-4 are valid, see Instruction::set_memory_displ_size()
	for displ_size in 0..=u8::MAX {
		let mut instr = Instruction::default();
		instr.displ_size = displ_size;
		check(&instr, displ_size <= 4);
	}
	for &size in &[0, 1, 2, 4, 8] {
		let mut instr = Instruction::default();
		instr.set_memory_displ_size(size);
		check(&instr, true);
	}

	// pad: always 0. It can't be set with the public API so patch the serialized data.
	for pad in 0..=u8::MAX {
		let mut value = serde_json::to_value(Instruction::default()).unwrap();
		assert_eq!(value["pad"], 0);
		value["pad"] = pad.into();
		assert_eq!(serde_json::from_value::<Instruction>(value).is_ok(), pad == 0, "json: pad = {}", pad);

		let mut bin = bincode::serialize(&Instruction::default()).unwrap();
		// pad is the last field
		*bin.last_mut().unwrap() = pad;
		assert_eq!(bincode::deserialize::<Instruction>(&bin).is_ok(), pad == 0, "bincode: pad = {}", pad);
	}

	// The immediate field isn't checked if it's not an MVEX instruction
	{
		let mut instr = Instruction::default();
		instr.set_code(Code::Add_rm32_imm32);
		instr.immediate = u32::MAX;
		check(&instr, true);
	}
}

#[cfg(feature = "mvex")]
#[test]
fn test_serde_invalid_mvex_reg_mem_conv() {
	use crate::instruction::MvexInstrFlags;

	for conv in 0..=MvexInstrFlags::MVEX_REG_MEM_CONV_MASK {
		let mut instr = Instruction::default();
		instr.set_code(Code::MVEX_Vmovaps_zmm_k1_zmmmt);
		instr.immediate = (conv << MvexInstrFlags::MVEX_REG_MEM_CONV_SHIFT) | MvexInstrFlags::EVICTION_HINT;
		let expected = <MvexRegMemConv as TryFrom<usize>>::try_from(conv as usize);
		let json = serde_json::to_string(&instr).unwrap();
		let json_result: Result<Instruction, _> = serde_json::from_str(&json);
		let bin_result: Result<Instruction, _> = bincode::deserialize(&bincode::serialize(&instr).unwrap());
		assert_eq!(json_result.is_ok(), expected.is_ok(), "conv = {}", conv);
		assert_eq!(bin_result.is_ok(), expected.is_ok(), "conv = {}", conv);
		if let Ok(expected) = expected {
			assert_eq!(json_result.unwrap().mvex_reg_mem_conv(), expected);
			assert_eq!(bin_result.unwrap().mvex_reg_mem_conv(), expected);
		}
	}

	// Every immediate bit of an MVEX instruction is either used (valid when set on its own) or unused (always invalid)
	const UNUSED_MVEX_IMMEDIATE_BITS: u32 = 0x7FE0_FF00;
	for bit in 0..32 {
		let mut instr = Instruction::default();
		instr.set_code(Code::MVEX_Vmovaps_zmm_k1_zmmmt);
		instr.immediate = 1 << bit;
		let is_valid = (UNUSED_MVEX_IMMEDIATE_BITS & (1 << bit)) == 0;
		let json_result: Result<Instruction, _> = serde_json::from_str(&serde_json::to_string(&instr).unwrap());
		let bin_result: Result<Instruction, _> = bincode::deserialize(&bincode::serialize(&instr).unwrap());
		assert_eq!(json_result.is_ok(), is_valid, "json: bit = {}", bit);
		assert_eq!(bin_result.is_ok(), is_valid, "bincode: bit = {}", bit);
	}
}
