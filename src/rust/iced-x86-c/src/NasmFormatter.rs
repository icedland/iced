/*
	Iced (Dis)Assembler
	C-Compatible Exports

	TetzkatLipHoka 2022-2026
*/

#[cfg(feature = "decoder")]
use crate::Decoder::TDecoderFormatCallback;
use crate::OptionsProvider::{TFormatterOptionsProvider, TFormatterOptionsProviderCallback};
use crate::OutputCallback::TFormatterOutput;
use crate::SymbolResolver::{TSymbolResolver, TSymbolResolverCallback};
#[cfg(feature = "decoder")]
use iced_x86_rust::Decoder;
use iced_x86_rust::{Formatter, Instruction, NasmFormatter};

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
// Nasm-Formatter
pub(crate) struct TNasmFormatter {
	pub Formatter: NasmFormatter,
	pub Output: String,
}

// Creates a Nasm formatter
//
// # Arguments
// - `symbol_resolver`: Symbol resolver or `None`
// - `options_provider`: Operand options provider or `None`
#[no_mangle]
pub extern "C" fn NasmFormatter_Create(
	SymbolResolver: TSymbolResolverCallback, OptionsProvider: TFormatterOptionsProviderCallback, UserData: *mut core::ffi::c_void,
) -> *mut TNasmFormatter {
	if !SymbolResolver.is_none() && !OptionsProvider.is_none() {
		let symbols = Box::new(TSymbolResolver { callback: SymbolResolver, userData: UserData });
		let options = Box::new(TFormatterOptionsProvider { callback: OptionsProvider, userData: UserData });
		crate::Handles::new_handle(TNasmFormatter { Formatter: NasmFormatter::with_options(Some(symbols), Some(options)), Output: String::new() })
	} else if !SymbolResolver.is_none() {
		let symbols = Box::new(TSymbolResolver { callback: SymbolResolver, userData: UserData });
		crate::Handles::new_handle(TNasmFormatter { Formatter: NasmFormatter::with_options(Some(symbols), None), Output: String::new() })
	} else if !OptionsProvider.is_none() {
		let options = Box::new(TFormatterOptionsProvider { callback: OptionsProvider, userData: UserData });
		crate::Handles::new_handle(TNasmFormatter { Formatter: NasmFormatter::with_options(None, Some(options)), Output: String::new() })
	} else {
		crate::Handles::new_handle(TNasmFormatter { Formatter: NasmFormatter::with_options(None, None), Output: String::new() })
	}
}

// Format Instruction
#[no_mangle]
pub unsafe extern "C" fn NasmFormatter_Format(
	Formatter: *mut TNasmFormatter, Instruction: *mut Instruction, Output: *mut *const u8, Size: *mut usize,
) {
	if Formatter.is_null() {
		return;
	}
	if Instruction.is_null() {
		return;
	}
	if Output.is_null() {
		return;
	}
	if Size.is_null() {
		return;
	}

	let obj = &mut *Formatter;
	obj.Output.clear();
	obj.Formatter.format(Instruction.as_mut().unwrap(), &mut obj.Output);
	let newsize = obj.Output.len() + 1;
	obj.Output.as_mut_vec().resize(newsize, 0);
	(*Output) = obj.Output.as_ptr();
	(*Size) = obj.Output.len();
}

#[no_mangle]
pub unsafe extern "C" fn NasmFormatter_FormatCallback(
	Formatter: *mut TNasmFormatter, Instruction: *mut Instruction, FormatterOutput: *mut TFormatterOutput,
) {
	if Formatter.is_null() {
		return;
	}
	if Instruction.is_null() {
		return;
	}
	if FormatterOutput.is_null() {
		return;
	}

	let obj = &mut *Formatter;
	let output = &mut *FormatterOutput;
	obj.Formatter.format(Instruction.as_mut().unwrap(), output);
}

// Decode and Format Instruction
#[cfg(feature = "decoder")]
#[no_mangle]
pub unsafe extern "C" fn NasmFormatter_DecodeFormat(
	Decoder: *mut Decoder, Formatter: *mut TNasmFormatter, Instruction: *mut Instruction, Output: *mut *const u8, Size: *mut usize,
) {
	if Decoder.is_null() {
		return;
	}
	if Formatter.is_null() {
		return;
	}
	if Instruction.is_null() {
		return;
	}
	if Output.is_null() {
		return;
	}
	if Size.is_null() {
		return;
	}

	// Decode
	let obj = &mut *Decoder;
	obj.decode_out(Instruction.as_mut().unwrap());

	// Format
	let obj = &mut *Formatter;
	obj.Output.clear();
	obj.Formatter.format(Instruction.as_mut().unwrap(), &mut obj.Output);
	let newsize = obj.Output.len() + 1;
	obj.Output.as_mut_vec().resize(newsize, 0);
	(*Output) = obj.Output.as_ptr();
	(*Size) = obj.Output.len();
}

#[cfg(feature = "decoder")]
#[no_mangle]
pub unsafe extern "C" fn NasmFormatter_DecodeFormatCallback(
	Decoder: *mut Decoder, Formatter: *mut TNasmFormatter, Instruction: *mut Instruction, FormatterOutput: *mut TFormatterOutput,
) {
	if Decoder.is_null() {
		return;
	}
	if Formatter.is_null() {
		return;
	}
	if Instruction.is_null() {
		return;
	}
	if FormatterOutput.is_null() {
		return;
	}

	// Decode
	let obj = &mut *Decoder;
	obj.decode_out(Instruction.as_mut().unwrap());

	// Format
	let obj = &mut *Formatter;
	let output = &mut *FormatterOutput;
	obj.Formatter.format(Instruction.as_mut().unwrap(), output);
}

// Decode and Format Instruction until end
#[cfg(feature = "decoder")]
#[no_mangle]
pub unsafe extern "C" fn NasmFormatter_DecodeFormatToEnd(
	Decoder: *mut Decoder, Formatter: *mut TNasmFormatter, Callback: TDecoderFormatCallback, UserData: *mut core::ffi::c_void,
) {
	if Decoder.is_null() {
		return;
	}
	if Formatter.is_null() {
		return;
	}
	if Callback.is_none() {
		return;
	}

	// Decode
	let decoder = &mut *Decoder;
	let formatter = &mut *Formatter;
	let mut stop: bool = false;
	let mut instruction: Instruction = Instruction::new();
	while decoder.can_decode() && !stop {
		decoder.decode_out(&mut instruction);

		// Format
		formatter.Output.clear();
		formatter.Formatter.format(&instruction, &mut formatter.Output);
		let newsize = formatter.Output.len() + 1;
		formatter.Output.as_mut_vec().resize(newsize, 0);

		Callback.unwrap()(&mut instruction, formatter.Output.as_ptr(), formatter.Output.len(), &mut stop, UserData);
	}
}

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
// ( nasm only ): Shows `BYTE`, `WORD`, `DWORD` or `QWORD` if it's a sign extended immediate operand value
//
// Default | Value | Example
// --------|-------|--------
// _ | `true` | `or rcx,byte -1`
// 👍 | `false` | `or rcx,-1`
#[no_mangle]
pub unsafe extern "C" fn NasmFormatter_GetShowSignExtendedImmediateSize(Formatter: *mut TNasmFormatter) -> bool {
	if Formatter.is_null() {
		return false;
	}
	let obj = &mut *Formatter;

	let value = obj.Formatter.options_mut().nasm_show_sign_extended_immediate_size();

	value
}

// ( nasm only ): Shows `BYTE`, `WORD`, `DWORD` or `QWORD` if it's a sign extended immediate operand value
//
// Default | Value | Example
// --------|-------|--------
// _ | `true` | `or rcx,byte -1`
// 👍 | `false` | `or rcx,-1`
//
// # Arguments
// * `value`: New value
#[no_mangle]
pub unsafe extern "C" fn NasmFormatter_SetShowSignExtendedImmediateSize(Formatter: *mut TNasmFormatter, Value: bool) -> bool {
	if Formatter.is_null() {
		return false;
	}
	let obj = &mut *Formatter;

	obj.Formatter.options_mut().set_nasm_show_sign_extended_immediate_size(Value);

	true
}
