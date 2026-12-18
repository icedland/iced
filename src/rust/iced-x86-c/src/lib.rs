/*
	Iced (Dis)Assembler
	C-Compatible Exports

	TetzkatLipHoka 2022-2026
*/

#![allow(non_snake_case)]
#![allow(dead_code)] // TFormatterType
extern crate libc;

mod CallerString;
mod Code;
mod EnumsAsString; // generated
mod FreeMemory;
mod Handles;
mod Instruction;
#[cfg(test)]
mod LayoutTest;
mod MemorySize;
mod Register;

#[cfg(feature = "op_code_info")]
mod OpCodeInfo;

#[cfg(feature = "instr_info")]
mod InstructionInfoFactory;

#[cfg(feature = "instr_create")]
#[rustfmt::skip]
mod InstructionWith; // generated
#[cfg(feature = "instr_create")]
mod MemoryOperand;

#[cfg(feature = "decoder")]
mod Decoder;

#[cfg(feature = "encoder")]
mod Encoder;

#[cfg(feature = "block_encoder")]
mod BlockEncoder;

#[cfg(any(feature = "gas", feature = "intel", feature = "masm", feature = "nasm"))]
mod OptionsProvider;
#[cfg(any(feature = "gas", feature = "intel", feature = "masm", feature = "nasm"))]
mod OutputCallback;
#[cfg(feature = "formatter")]
mod SymbolResolver;
mod VirtualAddressResolver;

#[cfg(feature = "fast_fmt")]
mod FastFormatter;
#[cfg(feature = "formatter")]
mod Formatter;
#[cfg(feature = "gas")]
mod GasFormatter;
#[cfg(feature = "intel")]
mod IntelFormatter;
#[cfg(feature = "masm")]
mod MasmFormatter;
#[cfg(feature = "nasm")]
mod NasmFormatter;
// ~100KB more
#[cfg(feature = "fast_fmt")]
mod SpecializedFormatter;
#[cfg(feature = "fast_fmt")]
mod SpecializedFormatterTraitOptions;
