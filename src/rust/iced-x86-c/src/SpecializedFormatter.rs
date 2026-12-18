/*
	Iced (Dis)Assembler
	C-Compatible Exports

	TetzkatLipHoka 2022-2026
*/

#[cfg(feature = "decoder")]
use crate::Decoder::TDecoderFormatCallback;
use crate::SpecializedFormatterTraitOptions::*;
use crate::SymbolResolver::{TSymbolResolver, TSymbolResolverCallback};
#[cfg(feature = "decoder")]
use iced_x86_rust::Decoder;
use iced_x86_rust::{DefaultSpecializedFormatterTraitOptions, Instruction, SpecializedFormatter};

use std::ptr::null_mut;

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
// Specialized-Formatter
pub(crate) type TSpecializedFormatterDefault = SpecializedFormatter<DefaultSpecializedFormatterTraitOptions>;

pub(crate) struct TSpecializedFormatter {
	pub Formatter: TSpecializedFormatterDefault,
	pub Output: String,
}
// Creates a Specialized formatter
#[no_mangle]
pub extern "C" fn SpecializedFormatter_Create(
	SymbolResolver: TSymbolResolverCallback, UserData: *mut core::ffi::c_void,
) -> *mut TSpecializedFormatter {
	if !SymbolResolver.is_none() {
		let symbols = Box::new(TSymbolResolver { callback: SymbolResolver, userData: UserData });

		match TSpecializedFormatterDefault::try_with_options(Some(symbols)) {
			Ok(value) => crate::Handles::new_handle(TSpecializedFormatter { Formatter: value, Output: String::new() }),
			Err(_e) => null_mut(),
		}
	} else {
		match TSpecializedFormatterDefault::try_with_options(None) {
			Ok(value) => crate::Handles::new_handle(TSpecializedFormatter { Formatter: value, Output: String::new() }),
			Err(_e) => null_mut(),
		}
	}
}

// Format Instruction
/*
#[no_mangle]
pub unsafe extern "C" fn SpecializedFormatter_Format( Formatter: *mut TSpecializedFormatter, Options : u16, Instruction: *mut Instruction, Output : *mut u8, Size : usize ) {
	if Formatter.is_null() {
		return;
	}
	if Instruction.is_null() {
		return;
	}
	if Output.is_null() {
		return;
	}
	if Size == 0 {
		return;
	}

	let mut obj = Box::from_raw( Formatter );
	obj.Output.clear();
	obj.Formatter.format( Instruction.as_mut().unwrap(), &mut obj.Output );
	if obj.Output.len() < 315/*MAX_FMT_INSTR_LEN*/ {
		*obj.Output.as_mut_ptr().add(obj.Output.len()) = 0;
	} else {
		let newsize = obj.Output.len()+1;
		obj.Output.as_mut_vec().resize( newsize, 0 );
	}
	(*Output) = obj.Output.as_ptr();
	(*Size) = obj.Output.len();
	let _ = Box::into_raw( obj );
}
*/

#[no_mangle]
pub unsafe extern "C" fn SpecializedFormatter_Format(
	Formatter: *mut TSpecializedFormatter, Options: u8, Instruction: *mut Instruction, Output: *mut *const u8, Size: *mut usize,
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

	match Options {
		0 => {
			let obj = &mut *(Formatter as *mut TSpecializedFormatter000);
			obj.Output.clear();
			obj.Formatter.format(Instruction.as_mut().unwrap(), &mut obj.Output);
			if obj.Output.len() < 315
			/*MAX_FMT_INSTR_LEN*/
			{
				*obj.Output.as_mut_ptr().add(obj.Output.len()) = 0;
			} else {
				let newsize = obj.Output.len() + 1;
				obj.Output.as_mut_vec().resize(newsize, 0);
			}
			(*Output) = obj.Output.as_ptr();
			(*Size) = obj.Output.len();
		}

		1 => {
			let obj = &mut *(Formatter as *mut TSpecializedFormatter001);
			obj.Output.clear();
			obj.Formatter.format(Instruction.as_mut().unwrap(), &mut obj.Output);
			if obj.Output.len() < 315
			/*MAX_FMT_INSTR_LEN*/
			{
				*obj.Output.as_mut_ptr().add(obj.Output.len()) = 0;
			} else {
				let newsize = obj.Output.len() + 1;
				obj.Output.as_mut_vec().resize(newsize, 0);
			}
			(*Output) = obj.Output.as_ptr();
			(*Size) = obj.Output.len();
		}

		2 => {
			let obj = &mut *(Formatter as *mut TSpecializedFormatter010);
			obj.Output.clear();
			obj.Formatter.format(Instruction.as_mut().unwrap(), &mut obj.Output);
			(*Output) = obj.Output.as_ptr();
			(*Size) = obj.Output.len();
			*obj.Output.as_mut_ptr().add(obj.Output.len()) = 0;
		}

		3 => {
			let obj = &mut *(Formatter as *mut TSpecializedFormatter011);
			obj.Output.clear();
			obj.Formatter.format(Instruction.as_mut().unwrap(), &mut obj.Output);
			if obj.Output.len() < 315
			/*MAX_FMT_INSTR_LEN*/
			{
				*obj.Output.as_mut_ptr().add(obj.Output.len()) = 0;
			} else {
				let newsize = obj.Output.len() + 1;
				obj.Output.as_mut_vec().resize(newsize, 0);
			}
			(*Output) = obj.Output.as_ptr();
			(*Size) = obj.Output.len();
		}

		4 => {
			let obj = &mut *(Formatter as *mut TSpecializedFormatter100);
			obj.Output.clear();
			obj.Formatter.format(Instruction.as_mut().unwrap(), &mut obj.Output);
			if obj.Output.len() < 315
			/*MAX_FMT_INSTR_LEN*/
			{
				*obj.Output.as_mut_ptr().add(obj.Output.len()) = 0;
			} else {
				let newsize = obj.Output.len() + 1;
				obj.Output.as_mut_vec().resize(newsize, 0);
			}
			(*Output) = obj.Output.as_ptr();
			(*Size) = obj.Output.len();
		}

		5 => {
			let obj = &mut *(Formatter as *mut TSpecializedFormatter101);
			obj.Output.clear();
			obj.Formatter.format(Instruction.as_mut().unwrap(), &mut obj.Output);
			if obj.Output.len() < 315
			/*MAX_FMT_INSTR_LEN*/
			{
				*obj.Output.as_mut_ptr().add(obj.Output.len()) = 0;
			} else {
				let newsize = obj.Output.len() + 1;
				obj.Output.as_mut_vec().resize(newsize, 0);
			}
			(*Output) = obj.Output.as_ptr();
			(*Size) = obj.Output.len();
		}

		6 => {
			let obj = &mut *(Formatter as *mut TSpecializedFormatter110);
			obj.Output.clear();
			obj.Formatter.format(Instruction.as_mut().unwrap(), &mut obj.Output);
			if obj.Output.len() < 315
			/*MAX_FMT_INSTR_LEN*/
			{
				*obj.Output.as_mut_ptr().add(obj.Output.len()) = 0;
			} else {
				let newsize = obj.Output.len() + 1;
				obj.Output.as_mut_vec().resize(newsize, 0);
			}
			(*Output) = obj.Output.as_ptr();
			(*Size) = obj.Output.len();
		}

		7 => {
			let obj = &mut *(Formatter as *mut TSpecializedFormatter111);
			obj.Output.clear();
			obj.Formatter.format(Instruction.as_mut().unwrap(), &mut obj.Output);
			if obj.Output.len() < 315
			/*MAX_FMT_INSTR_LEN*/
			{
				*obj.Output.as_mut_ptr().add(obj.Output.len()) = 0;
			} else {
				let newsize = obj.Output.len() + 1;
				obj.Output.as_mut_vec().resize(newsize, 0);
			}
			(*Output) = obj.Output.as_ptr();
			(*Size) = obj.Output.len();
		}

		_ => {
			//let mut obj = Box::from_raw( Formatter );
			//obj.Output.clear();
			//obj.Formatter.format( Instruction.as_mut().unwrap(), &mut obj.Output );
			//*obj.Output.as_mut_ptr().add(obj.Output.len()) = 0;
			//Box::into_raw( obj );
		}
	}
}

#[cfg(feature = "decoder")]
#[no_mangle]
pub unsafe extern "C" fn SpecializedFormatter_DecodeFormat(
	Decoder: *mut Decoder, Formatter: *mut TSpecializedFormatter, Options: u8, Instruction: *mut Instruction, Output: *mut *const u8,
	Size: *mut usize,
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
	match Options {
		0 => {
			let obj = &mut *(Formatter as *mut TSpecializedFormatter000);
			obj.Output.clear();
			obj.Formatter.format(Instruction.as_mut().unwrap(), &mut obj.Output);
			if obj.Output.len() < 315
			/*MAX_FMT_INSTR_LEN*/
			{
				*obj.Output.as_mut_ptr().add(obj.Output.len()) = 0;
			} else {
				let newsize = obj.Output.len() + 1;
				obj.Output.as_mut_vec().resize(newsize, 0);
			}
			(*Output) = obj.Output.as_ptr();
			(*Size) = obj.Output.len();
		}

		1 => {
			let obj = &mut *(Formatter as *mut TSpecializedFormatter001);
			obj.Output.clear();
			obj.Formatter.format(Instruction.as_mut().unwrap(), &mut obj.Output);
			if obj.Output.len() < 315
			/*MAX_FMT_INSTR_LEN*/
			{
				*obj.Output.as_mut_ptr().add(obj.Output.len()) = 0;
			} else {
				let newsize = obj.Output.len() + 1;
				obj.Output.as_mut_vec().resize(newsize, 0);
			}
			(*Output) = obj.Output.as_ptr();
			(*Size) = obj.Output.len();
		}

		2 => {
			let obj = &mut *(Formatter as *mut TSpecializedFormatter010);
			obj.Output.clear();
			obj.Formatter.format(Instruction.as_mut().unwrap(), &mut obj.Output);
			(*Output) = obj.Output.as_ptr();
			(*Size) = obj.Output.len();
			if obj.Output.len() < 315
			/*MAX_FMT_INSTR_LEN*/
			{
				*obj.Output.as_mut_ptr().add(obj.Output.len()) = 0;
			} else {
				let newsize = obj.Output.len() + 1;
				obj.Output.as_mut_vec().resize(newsize, 0);
			}
		}

		3 => {
			let obj = &mut *(Formatter as *mut TSpecializedFormatter011);
			obj.Output.clear();
			obj.Formatter.format(Instruction.as_mut().unwrap(), &mut obj.Output);
			if obj.Output.len() < 315
			/*MAX_FMT_INSTR_LEN*/
			{
				*obj.Output.as_mut_ptr().add(obj.Output.len()) = 0;
			} else {
				let newsize = obj.Output.len() + 1;
				obj.Output.as_mut_vec().resize(newsize, 0);
			}
			(*Output) = obj.Output.as_ptr();
			(*Size) = obj.Output.len();
		}

		4 => {
			let obj = &mut *(Formatter as *mut TSpecializedFormatter100);
			obj.Output.clear();
			obj.Formatter.format(Instruction.as_mut().unwrap(), &mut obj.Output);
			if obj.Output.len() < 315
			/*MAX_FMT_INSTR_LEN*/
			{
				*obj.Output.as_mut_ptr().add(obj.Output.len()) = 0;
			} else {
				let newsize = obj.Output.len() + 1;
				obj.Output.as_mut_vec().resize(newsize, 0);
			}
			(*Output) = obj.Output.as_ptr();
			(*Size) = obj.Output.len();
		}

		5 => {
			let obj = &mut *(Formatter as *mut TSpecializedFormatter101);
			obj.Output.clear();
			obj.Formatter.format(Instruction.as_mut().unwrap(), &mut obj.Output);
			if obj.Output.len() < 315
			/*MAX_FMT_INSTR_LEN*/
			{
				*obj.Output.as_mut_ptr().add(obj.Output.len()) = 0;
			} else {
				let newsize = obj.Output.len() + 1;
				obj.Output.as_mut_vec().resize(newsize, 0);
			}
			(*Output) = obj.Output.as_ptr();
			(*Size) = obj.Output.len();
		}

		6 => {
			let obj = &mut *(Formatter as *mut TSpecializedFormatter110);
			obj.Output.clear();
			obj.Formatter.format(Instruction.as_mut().unwrap(), &mut obj.Output);
			if obj.Output.len() < 315
			/*MAX_FMT_INSTR_LEN*/
			{
				*obj.Output.as_mut_ptr().add(obj.Output.len()) = 0;
			} else {
				let newsize = obj.Output.len() + 1;
				obj.Output.as_mut_vec().resize(newsize, 0);
			}
			(*Output) = obj.Output.as_ptr();
			(*Size) = obj.Output.len();
		}

		7 => {
			let obj = &mut *(Formatter as *mut TSpecializedFormatter111);
			obj.Output.clear();
			obj.Formatter.format(Instruction.as_mut().unwrap(), &mut obj.Output);
			if obj.Output.len() < 315
			/*MAX_FMT_INSTR_LEN*/
			{
				*obj.Output.as_mut_ptr().add(obj.Output.len()) = 0;
			} else {
				let newsize = obj.Output.len() + 1;
				obj.Output.as_mut_vec().resize(newsize, 0);
			}
			(*Output) = obj.Output.as_ptr();
			(*Size) = obj.Output.len();
		}

		_ => {
			/*
						let mut obj = Box::from_raw( Formatter );
						obj.Output.clear();
						obj.Formatter.format( Instruction.as_mut().unwrap(), &mut obj.Output );
						if obj.Output.len() < 315/*MAX_FMT_INSTR_LEN*/ {
							*obj.Output.as_mut_ptr().add(obj.Output.len()) = 0;
						} else {
							let newsize = obj.Output.len()+1;
							obj.Output.as_mut_vec().resize( newsize, 0 );
						}
						(*Output) = obj.Output.as_ptr();
						(*Size) = obj.Output.len();
						let _ = Box::into_raw( obj );
			*/
		}
	}
}

#[cfg(feature = "decoder")]
#[no_mangle]
pub unsafe extern "C" fn SpecializedFormatter_DecodeFormatToEnd(
	Decoder: *mut Decoder, Formatter: *mut TSpecializedFormatter, Options: u8, Callback: TDecoderFormatCallback, UserData: *mut core::ffi::c_void,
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

	let decoder = &mut *Decoder;
	let mut stop: bool = false;
	let mut instruction: Instruction = Instruction::new();

	match Options {
		0 => {
			let formatter = &mut *(Formatter as *mut TSpecializedFormatter000);
			while decoder.can_decode() && !stop {
				decoder.decode_out(&mut instruction);

				formatter.Output.clear();
				formatter.Formatter.format(&instruction, &mut formatter.Output);
				if formatter.Output.len() < 315
				/*MAX_FMT_INSTR_LEN*/
				{
					*formatter.Output.as_mut_ptr().add(formatter.Output.len()) = 0;
				} else {
					let newsize = formatter.Output.len() + 1;
					formatter.Output.as_mut_vec().resize(newsize, 0);
				}

				Callback.unwrap()(&mut instruction, formatter.Output.as_ptr(), formatter.Output.len(), &mut stop, UserData);
			}
		}

		1 => {
			let formatter = &mut *(Formatter as *mut TSpecializedFormatter001);
			while decoder.can_decode() && !stop {
				decoder.decode_out(&mut instruction);

				formatter.Output.clear();
				formatter.Formatter.format(&instruction, &mut formatter.Output);
				if formatter.Output.len() < 315
				/*MAX_FMT_INSTR_LEN*/
				{
					*formatter.Output.as_mut_ptr().add(formatter.Output.len()) = 0;
				} else {
					let newsize = formatter.Output.len() + 1;
					formatter.Output.as_mut_vec().resize(newsize, 0);
				}

				Callback.unwrap()(&mut instruction, formatter.Output.as_ptr(), formatter.Output.len(), &mut stop, UserData);
			}
		}

		2 => {
			let formatter = &mut *(Formatter as *mut TSpecializedFormatter010);
			while decoder.can_decode() && !stop {
				decoder.decode_out(&mut instruction);

				formatter.Output.clear();
				formatter.Formatter.format(&instruction, &mut formatter.Output);
				if formatter.Output.len() < 315
				/*MAX_FMT_INSTR_LEN*/
				{
					*formatter.Output.as_mut_ptr().add(formatter.Output.len()) = 0;
				} else {
					let newsize = formatter.Output.len() + 1;
					formatter.Output.as_mut_vec().resize(newsize, 0);
				}

				Callback.unwrap()(&mut instruction, formatter.Output.as_ptr(), formatter.Output.len(), &mut stop, UserData);
			}
		}

		3 => {
			let formatter = &mut *(Formatter as *mut TSpecializedFormatter011);
			while decoder.can_decode() && !stop {
				decoder.decode_out(&mut instruction);

				formatter.Output.clear();
				formatter.Formatter.format(&instruction, &mut formatter.Output);
				if formatter.Output.len() < 315
				/*MAX_FMT_INSTR_LEN*/
				{
					*formatter.Output.as_mut_ptr().add(formatter.Output.len()) = 0;
				} else {
					let newsize = formatter.Output.len() + 1;
					formatter.Output.as_mut_vec().resize(newsize, 0);
				}

				Callback.unwrap()(&mut instruction, formatter.Output.as_ptr(), formatter.Output.len(), &mut stop, UserData);
			}
		}

		4 => {
			let formatter = &mut *(Formatter as *mut TSpecializedFormatter100);
			while decoder.can_decode() && !stop {
				decoder.decode_out(&mut instruction);

				formatter.Output.clear();
				formatter.Formatter.format(&instruction, &mut formatter.Output);
				if formatter.Output.len() < 315
				/*MAX_FMT_INSTR_LEN*/
				{
					*formatter.Output.as_mut_ptr().add(formatter.Output.len()) = 0;
				} else {
					let newsize = formatter.Output.len() + 1;
					formatter.Output.as_mut_vec().resize(newsize, 0);
				}

				Callback.unwrap()(&mut instruction, formatter.Output.as_ptr(), formatter.Output.len(), &mut stop, UserData);
			}
		}

		5 => {
			let formatter = &mut *(Formatter as *mut TSpecializedFormatter101);
			while decoder.can_decode() && !stop {
				decoder.decode_out(&mut instruction);

				formatter.Output.clear();
				formatter.Formatter.format(&instruction, &mut formatter.Output);
				if formatter.Output.len() < 315
				/*MAX_FMT_INSTR_LEN*/
				{
					*formatter.Output.as_mut_ptr().add(formatter.Output.len()) = 0;
				} else {
					let newsize = formatter.Output.len() + 1;
					formatter.Output.as_mut_vec().resize(newsize, 0);
				}

				Callback.unwrap()(&mut instruction, formatter.Output.as_ptr(), formatter.Output.len(), &mut stop, UserData);
			}
		}

		6 => {
			let formatter = &mut *(Formatter as *mut TSpecializedFormatter110);
			while decoder.can_decode() && !stop {
				decoder.decode_out(&mut instruction);

				formatter.Output.clear();
				formatter.Formatter.format(&instruction, &mut formatter.Output);
				if formatter.Output.len() < 315
				/*MAX_FMT_INSTR_LEN*/
				{
					*formatter.Output.as_mut_ptr().add(formatter.Output.len()) = 0;
				} else {
					let newsize = formatter.Output.len() + 1;
					formatter.Output.as_mut_vec().resize(newsize, 0);
				}

				Callback.unwrap()(&mut instruction, formatter.Output.as_ptr(), formatter.Output.len(), &mut stop, UserData);
			}
		}

		7 => {
			let formatter = &mut *(Formatter as *mut TSpecializedFormatter111);
			while decoder.can_decode() && !stop {
				decoder.decode_out(&mut instruction);

				formatter.Output.clear();
				formatter.Formatter.format(&instruction, &mut formatter.Output);
				if formatter.Output.len() < 315
				/*MAX_FMT_INSTR_LEN*/
				{
					*formatter.Output.as_mut_ptr().add(formatter.Output.len()) = 0;
				} else {
					let newsize = formatter.Output.len() + 1;
					formatter.Output.as_mut_vec().resize(newsize, 0);
				}

				Callback.unwrap()(&mut instruction, formatter.Output.as_ptr(), formatter.Output.len(), &mut stop, UserData);
			}
		}

		_ => {
			/*
					   let mut formatter = Box::from_raw( Formatter );
					   while decoder.can_decode() && !stop {
						   decoder.decode_out( &mut instruction );

						   formatter.Output.clear();
						   formatter.Formatter.format( &instruction, &mut formatter.Output );
						   if formatter.Output.len() < 315/*MAX_FMT_INSTR_LEN*/ {
							   *formatter.Output.as_mut_ptr().add(formatter.Output.len()) = 0;
						   } else {
							   let newsize = formatter.Output.len()+1;
							   formatter.Output.as_mut_vec().resize( newsize, 0 );
						   }

						   Callback.unwrap()( &mut instruction, formatter.Output.as_ptr(), formatter.Output.len(), &mut stop, UserData );
					   }
			*/
			//return;
		}
	}
}

// NOTE: Specialized Formatter only supports the following Options
// Options

// Always show the size of memory operands
//
// Default | Value | Example | Example
// --------|-------|---------|--------
// _ | `true` | `mov eax,dword ptr [ ebx ]` | `add byte ptr [ eax ],0x12`
// 👍 | `false` | `mov eax,[ ebx ]` | `add byte ptr [ eax ],0x12`
#[no_mangle]
pub unsafe extern "C" fn SpecializedFormatter_GetAlwaysShowMemorySize(Formatter: *mut TSpecializedFormatter) -> bool {
	if Formatter.is_null() {
		return false;
	}
	let obj = &mut *Formatter;

	let value = obj.Formatter.options_mut().always_show_memory_size();

	value
}

// Always show the size of memory operands
//
// Default | Value | Example | Example
// --------|-------|---------|--------
// _ | `true` | `mov eax,dword ptr [ ebx ]` | `add byte ptr [ eax ],0x12`
// 👍 | `false` | `mov eax,[ ebx ]` | `add byte ptr [ eax ],0x12`
//
// # Arguments
// * `value`: New value
#[no_mangle]
pub unsafe extern "C" fn SpecializedFormatter_SetAlwaysShowMemorySize(Formatter: *mut TSpecializedFormatter, Value: bool) -> bool {
	if Formatter.is_null() {
		return false;
	}
	let obj = &mut *Formatter;

	obj.Formatter.options_mut().set_always_show_memory_size(Value);

	true
}

// Use a hex prefix ( `0x` ) or a hex suffix ( `h` )
//
// Default | Value | Example
// --------|-------|--------
// _ | `true` | `0x5A`
// X | `false` | `5Ah`
#[no_mangle]
pub unsafe extern "C" fn SpecializedFormatter_GetUseHexPrefix(Formatter: *mut TSpecializedFormatter) -> bool {
	if Formatter.is_null() {
		return false;
	}
	let obj = &mut *Formatter;

	let value = obj.Formatter.options_mut().use_hex_prefix();

	value
}

// Use a hex prefix ( `0x` ) or a hex suffix ( `h` )
//
// Default | Value | Example
// --------|-------|--------
// _ | `true` | `0x5A`
// X | `false` | `5Ah`
//
// # Arguments
// * `value`: New value
#[no_mangle]
pub unsafe extern "C" fn SpecializedFormatter_SetUseHexPrefix(Formatter: *mut TSpecializedFormatter, Value: bool) -> bool {
	if Formatter.is_null() {
		return false;
	}
	let obj = &mut *Formatter;

	obj.Formatter.options_mut().set_use_hex_prefix(Value);

	true
}
