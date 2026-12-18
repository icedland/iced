/*
	Iced (Dis)Assembler
	C-Compatible Exports

	TetzkatLipHoka 2022-2026
*/

#[cfg(feature = "fast_fmt")]
use crate::FastFormatter::TFastFormatter;
#[cfg(feature = "gas")]
use crate::GasFormatter::TGasFormatter;
#[cfg(feature = "intel")]
use crate::IntelFormatter::TIntelFormatter;
#[cfg(feature = "masm")]
use crate::MasmFormatter::TMasmFormatter;
#[cfg(feature = "nasm")]
use crate::NasmFormatter::TNasmFormatter;
#[cfg(any(feature = "gas", feature = "intel", feature = "masm", feature = "nasm"))]
use crate::OutputCallback::TFormatterOutput;
#[cfg(feature = "fast_fmt")]
use crate::SpecializedFormatter::TSpecializedFormatter;
#[cfg(feature = "fast_fmt")]
use iced_x86_rust::FastFormatterOptions;
use iced_x86_rust::Instruction;
#[cfg(any(feature = "gas", feature = "intel", feature = "masm", feature = "nasm"))]
use iced_x86_rust::{
	CC_a, CC_ae, CC_b, CC_be, CC_e, CC_g, CC_ge, CC_l, CC_le, CC_ne, CC_np, CC_p, Formatter, FormatterOptions, MemorySizeOptions, NumberBase,
};
#[cfg(any(feature = "gas", feature = "intel", feature = "masm", feature = "nasm"))]
use libc::c_char;

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
// Formatter Options
#[repr(u8)]
pub enum TFormatterType {
	// fixed values: they must not move when a formatter feature is off
	#[cfg(feature = "masm")]
	Masm = 0,
	#[cfg(feature = "nasm")]
	Nasm = 1,
	#[cfg(feature = "gas")]
	Gas = 2,
	#[cfg(feature = "intel")]
	Intel = 3,
	#[cfg(feature = "fast_fmt")]
	Fast = 4,
	#[cfg(feature = "fast_fmt")]
	Specialized = 5,
	#[cfg(feature = "masm")]
	Capstone = 6,

	End,
}

// FormatterType from C/Delphi; an unknown value is an error, not a transmute (UB)
impl TryFrom<usize> for TFormatterType {
	type Error = ();
	fn try_from(value: usize) -> Result<Self, ()> {
		match value {
			#[cfg(feature = "masm")]
			0 => Ok(TFormatterType::Masm),
			#[cfg(feature = "nasm")]
			1 => Ok(TFormatterType::Nasm),
			#[cfg(feature = "gas")]
			2 => Ok(TFormatterType::Gas),
			#[cfg(feature = "intel")]
			3 => Ok(TFormatterType::Intel),
			#[cfg(feature = "fast_fmt")]
			4 => Ok(TFormatterType::Fast),
			#[cfg(feature = "fast_fmt")]
			5 => Ok(TFormatterType::Specialized),
			#[cfg(feature = "masm")]
			6 => Ok(TFormatterType::Capstone),
			_ => Err(()),
		}
	}
}

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
// The options behind a formatter handle

// Masm/Nasm/Gas/Intel (Capstone = Masm): their FormatterOptions; None for NULL or another formatter type
#[cfg(any(feature = "gas", feature = "intel", feature = "masm", feature = "nasm"))]
unsafe fn options<'a>(formatter: *mut u8, formatter_type: u8) -> Option<&'a mut FormatterOptions> {
	if formatter.is_null() {
		return None;
	}
	match TFormatterType::try_from(formatter_type as usize).ok()? {
		#[cfg(feature = "masm")]
		TFormatterType::Masm | TFormatterType::Capstone => Some((*(formatter as *mut TMasmFormatter)).Formatter.options_mut()),
		#[cfg(feature = "nasm")]
		TFormatterType::Nasm => Some((*(formatter as *mut TNasmFormatter)).Formatter.options_mut()),
		#[cfg(feature = "gas")]
		TFormatterType::Gas => Some((*(formatter as *mut TGasFormatter)).Formatter.options_mut()),
		#[cfg(feature = "intel")]
		TFormatterType::Intel => Some((*(formatter as *mut TIntelFormatter)).Formatter.options_mut()),
		#[allow(unreachable_patterns)]
		_ => None,
	}
}

// Fast/Specialized: their FastFormatterOptions (only some options); None for NULL or another formatter type
#[cfg(feature = "fast_fmt")]
unsafe fn fast_options<'a>(formatter: *mut u8, formatter_type: u8) -> Option<&'a mut FastFormatterOptions> {
	if formatter.is_null() {
		return None;
	}
	match TFormatterType::try_from(formatter_type as usize).ok()? {
		TFormatterType::Fast => Some((*(formatter as *mut TFastFormatter)).Formatter.options_mut()),
		TFormatterType::Specialized => Some((*(formatter as *mut TSpecializedFormatter)).Formatter.options_mut()),
		#[allow(unreachable_patterns)]
		_ => None,
	}
}

// Copies text zero terminated (and truncated) into value[0..size], returns the copied length
#[cfg(any(feature = "gas", feature = "intel", feature = "masm", feature = "nasm"))]
unsafe fn copy_str(text: &str, value: *mut u8, size: usize) -> usize {
	if value.is_null() || size == 0 {
		return 0;
	}
	let n = text.len().min(size - 1);
	core::slice::from_raw_parts_mut(value, size)[..n].copy_from_slice(&text.as_bytes()[..n]);
	*value.add(n) = 0;
	n
}

#[no_mangle]
pub unsafe extern "C" fn Formatter_Format(
	Formatter: *mut u8, FormatterType: u8, Instruction: *mut Instruction, Output: *mut *const u8, Size: *mut usize,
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

	let Ok(formatterType) = TFormatterType::try_from(FormatterType as usize) else {
		return;
	};
	match formatterType {
		#[cfg(feature = "masm")]
		TFormatterType::Masm | TFormatterType::Capstone => {
			let obj = &mut *(Formatter as *mut TMasmFormatter);
			obj.Output.clear();
			obj.Formatter.format(Instruction.as_mut().unwrap(), &mut obj.Output);
			(*Output) = obj.Output.as_ptr();
			(*Size) = obj.Output.len();
			*obj.Output.as_mut_ptr().add(obj.Output.len()) = 0;
		}
		#[cfg(feature = "nasm")]
		TFormatterType::Nasm => {
			let obj = &mut *(Formatter as *mut TNasmFormatter);
			obj.Output.clear();
			obj.Formatter.format(Instruction.as_mut().unwrap(), &mut obj.Output);
			(*Output) = obj.Output.as_ptr();
			(*Size) = obj.Output.len();
			*obj.Output.as_mut_ptr().add(obj.Output.len()) = 0;
		}
		#[cfg(feature = "gas")]
		TFormatterType::Gas => {
			let obj = &mut *(Formatter as *mut TGasFormatter);
			obj.Output.clear();
			obj.Formatter.format(Instruction.as_mut().unwrap(), &mut obj.Output);
			(*Output) = obj.Output.as_ptr();
			(*Size) = obj.Output.len();
			*obj.Output.as_mut_ptr().add(obj.Output.len()) = 0;
		}
		#[cfg(feature = "intel")]
		TFormatterType::Intel => {
			let obj = &mut *(Formatter as *mut TIntelFormatter);
			obj.Output.clear();
			obj.Formatter.format(Instruction.as_mut().unwrap(), &mut obj.Output);
			(*Output) = obj.Output.as_ptr();
			(*Size) = obj.Output.len();
			*obj.Output.as_mut_ptr().add(obj.Output.len()) = 0;
		}
		#[cfg(feature = "fast_fmt")]
		TFormatterType::Fast => {
			let obj = &mut *(Formatter as *mut TFastFormatter);
			obj.Output.clear();
			obj.Formatter.format(Instruction.as_mut().unwrap(), &mut obj.Output);
			(*Output) = obj.Output.as_ptr();
			(*Size) = obj.Output.len();
			*obj.Output.as_mut_ptr().add(obj.Output.len()) = 0;
		}
		#[cfg(feature = "fast_fmt")]
		TFormatterType::Specialized => {
			let obj = &mut *(Formatter as *mut TSpecializedFormatter);
			obj.Output.clear();
			obj.Formatter.format(Instruction.as_mut().unwrap(), &mut obj.Output);
			(*Output) = obj.Output.as_ptr();
			(*Size) = obj.Output.len();
			*obj.Output.as_mut_ptr().add(obj.Output.len()) = 0;
		}
		_ => {}
	}
}

#[cfg(any(feature = "gas", feature = "intel", feature = "masm", feature = "nasm"))]
#[no_mangle]
pub unsafe extern "C" fn Formatter_FormatCallback(
	Formatter: *mut u8, FormatterType: u8, Instruction: *mut Instruction, FormatterOutput: *mut TFormatterOutput,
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

	let Ok(formatterType) = TFormatterType::try_from(FormatterType as usize) else {
		return;
	};
	match formatterType {
		#[cfg(feature = "masm")]
		TFormatterType::Masm | TFormatterType::Capstone => {
			let obj = &mut *(Formatter as *mut TMasmFormatter);
			let output = &mut *FormatterOutput;
			obj.Formatter.format(Instruction.as_mut().unwrap(), output);
		}
		#[cfg(feature = "nasm")]
		TFormatterType::Nasm => {
			let obj = &mut *(Formatter as *mut TNasmFormatter);
			let output = &mut *FormatterOutput;
			obj.Formatter.format(Instruction.as_mut().unwrap(), output);
		}
		#[cfg(feature = "gas")]
		TFormatterType::Gas => {
			let obj = &mut *(Formatter as *mut TGasFormatter);
			let output = &mut *FormatterOutput;
			obj.Formatter.format(Instruction.as_mut().unwrap(), output);
		}
		#[cfg(feature = "intel")]
		TFormatterType::Intel => {
			let obj = &mut *(Formatter as *mut TIntelFormatter);
			let output = &mut *FormatterOutput;
			obj.Formatter.format(Instruction.as_mut().unwrap(), output);
		}
		/*
			   #[cfg(feature = "fast_fmt")]
			   TFormatterType::Fast => {
				   let mut obj = Box::from_raw( Formatter as *mut TFastFormatter );
				   let mut output = Box::from_raw( FormatterOutput );
				   obj.Formatter.format( Instruction.as_mut().unwrap(), output.as_mut() );
				   let _ = Box::into_raw( obj );
				   let _ = Box::into_raw( output );
			   }
			   #[cfg(feature = "fast_fmt")]
			   TFormatterType::Specialized => {
				   let mut obj = Box::from_raw( Formatter as *mut TSpecializedFormatter );
				   let mut output = Box::from_raw( FormatterOutput );
				   obj.Formatter.format( Instruction.as_mut().unwrap(), output.as_mut() );
				   let _ = Box::into_raw( obj );
				   let _ = Box::into_raw( output );
			   }
		*/
		_ => {}
	}
}

// Prefixes are uppercased
//
// Default | Value | Example
// --------|-------|--------
// _ | `true` | `REP stosd`
// 👍 | `false` | `rep stosd`
#[cfg(any(feature = "gas", feature = "intel", feature = "masm", feature = "nasm"))]
#[no_mangle]
pub unsafe extern "C" fn Formatter_GetUpperCasePrefixes(Formatter: *mut u8, FormatterType: u8) -> bool {
	options(Formatter, FormatterType).is_some_and(|o| o.uppercase_prefixes())
}

// Prefixes are uppercased
//
// Default | Value | Example
// --------|-------|--------
// _ | `true` | `REP stosd`
// 👍 | `false` | `rep stosd`
//
// # Arguments
//
// * `value`: New value
#[cfg(any(feature = "gas", feature = "intel", feature = "masm", feature = "nasm"))]
#[no_mangle]
pub unsafe extern "C" fn Formatter_SetUpperCasePrefixes(Formatter: *mut u8, FormatterType: u8, Value: bool) -> bool {
	let Some(o) = options(Formatter, FormatterType) else {
		return false;
	};
	o.set_uppercase_prefixes(Value);
	true
}

// Mnemonics are uppercased
//
// Default | Value | Example
// --------|-------|--------
// _ | `true` | `MOV rcx,rax`
// 👍 | `false` | `mov rcx,rax`
#[cfg(any(feature = "gas", feature = "intel", feature = "masm", feature = "nasm"))]
#[no_mangle]
pub unsafe extern "C" fn Formatter_GetUpperCaseMnemonics(Formatter: *mut u8, FormatterType: u8) -> bool {
	options(Formatter, FormatterType).is_some_and(|o| o.uppercase_mnemonics())
}

// Mnemonics are uppercased
//
// Default | Value | Example
// --------|-------|--------
// _ | `true` | `MOV rcx,rax`
// 👍 | `false` | `mov rcx,rax`
//
// # Arguments
// * `value`: New value
#[cfg(any(feature = "gas", feature = "intel", feature = "masm", feature = "nasm"))]
#[no_mangle]
pub unsafe extern "C" fn Formatter_SetUpperCaseMnemonics(Formatter: *mut u8, FormatterType: u8, Value: bool) -> bool {
	let Some(o) = options(Formatter, FormatterType) else {
		return false;
	};
	o.set_uppercase_mnemonics(Value);
	true
}

// Registers are uppercased
//
// Default | Value | Example
// --------|-------|--------
// _ | `true` | `mov RCX,[ RAX+RDX*8 ]`
// 👍 | `false` | `mov rcx,[ rax+rdx*8 ]`
#[cfg(any(feature = "gas", feature = "intel", feature = "masm", feature = "nasm"))]
#[no_mangle]
pub unsafe extern "C" fn Formatter_GetUpperCaseRegisters(Formatter: *mut u8, FormatterType: u8) -> bool {
	options(Formatter, FormatterType).is_some_and(|o| o.uppercase_registers())
}

// Registers are uppercased
//
// Default | Value | Example
// --------|-------|--------
// _ | `true` | `mov RCX,[ RAX+RDX*8 ]`
// 👍 | `false` | `mov rcx,[ rax+rdx*8 ]`
//
// # Arguments
// * `value`: New value
#[cfg(any(feature = "gas", feature = "intel", feature = "masm", feature = "nasm"))]
#[no_mangle]
pub unsafe extern "C" fn Formatter_SetUpperCaseRegisters(Formatter: *mut u8, FormatterType: u8, Value: bool) -> bool {
	let Some(o) = options(Formatter, FormatterType) else {
		return false;
	};
	o.set_uppercase_registers(Value);
	true
}

// Keywords are uppercased ( eg. `BYTE PTR`, `SHORT` )
//
// Default | Value | Example
// --------|-------|--------
// _ | `true` | `mov BYTE PTR [ rcx ],12h`
// 👍 | `false` | `mov byte ptr [ rcx ],12h`
#[cfg(any(feature = "gas", feature = "intel", feature = "masm", feature = "nasm"))]
#[no_mangle]
pub unsafe extern "C" fn Formatter_GetUpperCaseKeyWords(Formatter: *mut u8, FormatterType: u8) -> bool {
	options(Formatter, FormatterType).is_some_and(|o| o.uppercase_keywords())
}

// Keywords are uppercased ( eg. `BYTE PTR`, `SHORT` )
//
// Default | Value | Example
// --------|-------|--------
// _ | `true` | `mov BYTE PTR [ rcx ],12h`
// 👍 | `false` | `mov byte ptr [ rcx ],12h`
//
// # Arguments
// * `value`: New value
#[cfg(any(feature = "gas", feature = "intel", feature = "masm", feature = "nasm"))]
#[no_mangle]
pub unsafe extern "C" fn Formatter_SetUpperCaseKeyWords(Formatter: *mut u8, FormatterType: u8, Value: bool) -> bool {
	let Some(o) = options(Formatter, FormatterType) else {
		return false;
	};
	o.set_uppercase_keywords(Value);
	true
}

// Uppercase decorators, eg. `{z}`, `{sae}`, `{rd-sae}` ( but not opmask registers: `{k1}` )
//
// Default | Value | Example
// --------|-------|--------
// _ | `true` | `vunpcklps xmm2{k5}{Z},xmm6,dword bcst [ rax+4 ]`
// 👍 | `false` | `vunpcklps xmm2{k5}{z},xmm6,dword bcst [ rax+4 ]`
#[cfg(any(feature = "gas", feature = "intel", feature = "masm", feature = "nasm"))]
#[no_mangle]
pub unsafe extern "C" fn Formatter_GetUpperCaseDecorators(Formatter: *mut u8, FormatterType: u8) -> bool {
	options(Formatter, FormatterType).is_some_and(|o| o.uppercase_decorators())
}

// Uppercase decorators, eg. `{z}`, `{sae}`, `{rd-sae}` ( but not opmask registers: `{k1}` )
//
// Default | Value | Example
// --------|-------|--------
// _ | `true` | `vunpcklps xmm2{k5}{Z},xmm6,dword bcst [ rax+4 ]`
// 👍 | `false` | `vunpcklps xmm2{k5}{z},xmm6,dword bcst [ rax+4 ]`
//
// # Arguments
// * `value`: New value
#[cfg(any(feature = "gas", feature = "intel", feature = "masm", feature = "nasm"))]
#[no_mangle]
pub unsafe extern "C" fn Formatter_SetUpperCaseDecorators(Formatter: *mut u8, FormatterType: u8, Value: bool) -> bool {
	let Some(o) = options(Formatter, FormatterType) else {
		return false;
	};
	o.set_uppercase_decorators(Value);
	true
}

// Everything is uppercased, except numbers and their prefixes/suffixes
//
// Default | Value | Example
// --------|-------|--------
// _ | `true` | `MOV EAX,GS:[ RCX*4+0ffh ]`
// 👍 | `false` | `mov eax,gs:[ rcx*4+0ffh ]`
#[cfg(any(feature = "gas", feature = "intel", feature = "masm", feature = "nasm"))]
#[no_mangle]
pub unsafe extern "C" fn Formatter_GetUpperCaseEverything(Formatter: *mut u8, FormatterType: u8) -> bool {
	options(Formatter, FormatterType).is_some_and(|o| o.uppercase_all())
}

// Everything is uppercased, except numbers and their prefixes/suffixes
//
// Default | Value | Example
// --------|-------|--------
// _ | `true` | `MOV EAX,GS:[ RCX*4+0ffh ]`
// 👍 | `false` | `mov eax,gs:[ rcx*4+0ffh ]`
//
// # Arguments
//
// * `value`: New value
#[cfg(any(feature = "gas", feature = "intel", feature = "masm", feature = "nasm"))]
#[no_mangle]
pub unsafe extern "C" fn Formatter_SetUpperCaseEverything(Formatter: *mut u8, FormatterType: u8, Value: bool) -> bool {
	let Some(o) = options(Formatter, FormatterType) else {
		return false;
	};
	o.set_uppercase_all(Value);
	true
}

// Character index ( 0-based ) where the first operand is formatted. Can be set to 0 to format it immediately after the mnemonic.
// At least one space or tab is always added between the mnemonic and the first operand.
//
// Default | Value | Example
// --------|-------|--------
// 👍 | `0` | `mov•rcx,rbp`
// _ | `8` | `mov•••••rcx,rbp`
#[cfg(any(feature = "gas", feature = "intel", feature = "masm", feature = "nasm"))]
#[no_mangle]
pub unsafe extern "C" fn Formatter_GetFirstOperandCharIndex(Formatter: *mut u8, FormatterType: u8) -> u32 {
	options(Formatter, FormatterType).map_or(0, |o| o.first_operand_char_index())
}

// Character index ( 0-based ) where the first operand is formatted. Can be set to 0 to format it immediately after the mnemonic.
// At least one space or tab is always added between the mnemonic and the first operand.
//
// Default | Value | Example
// --------|-------|--------
// 👍 | `0` | `mov•rcx,rbp`
// _ | `8` | `mov•••••rcx,rbp`
//
// # Arguments
// * `value`: New value
#[cfg(any(feature = "gas", feature = "intel", feature = "masm", feature = "nasm"))]
#[no_mangle]
pub unsafe extern "C" fn Formatter_SetFirstOperandCharIndex(Formatter: *mut u8, FormatterType: u8, Value: u32) -> bool {
	let Some(o) = options(Formatter, FormatterType) else {
		return false;
	};
	o.set_first_operand_char_index(Value);
	true
}

// Size of a tab character or 0 to use spaces
//
// - Default: `0`
#[cfg(any(feature = "gas", feature = "intel", feature = "masm", feature = "nasm"))]
#[no_mangle]
pub unsafe extern "C" fn Formatter_GetTabSize(Formatter: *mut u8, FormatterType: u8) -> u32 {
	options(Formatter, FormatterType).map_or(0, |o| o.tab_size())
}

// Size of a tab character or 0 to use spaces
//
// - Default: `0`
//
// # Arguments
//
// * `value`: New value
#[cfg(any(feature = "gas", feature = "intel", feature = "masm", feature = "nasm"))]
#[no_mangle]
pub unsafe extern "C" fn Formatter_SetTabSize(Formatter: *mut u8, FormatterType: u8, Value: u32) -> bool {
	let Some(o) = options(Formatter, FormatterType) else {
		return false;
	};
	o.set_tab_size(Value);
	true
}

// Add a space after the operand separator
//
// Default | Value | Example
// --------|-------|--------
// _ | `true` | `mov rax, rcx`
// 👍 | `false` | `mov rax,rcx`
#[no_mangle]
pub unsafe extern "C" fn Formatter_GetSpaceAfterOperandSeparator(Formatter: *mut u8, FormatterType: u8) -> bool {
	#[cfg(any(feature = "gas", feature = "intel", feature = "masm", feature = "nasm"))]
	if let Some(o) = options(Formatter, FormatterType) {
		return o.space_after_operand_separator();
	}
	#[cfg(feature = "fast_fmt")]
	if let Some(o) = fast_options(Formatter, FormatterType) {
		return o.space_after_operand_separator();
	}
	false
}

// Add a space after the operand separator
//
// Default | Value | Example
// --------|-------|--------
// _ | `true` | `mov rax, rcx`
// 👍 | `false` | `mov rax,rcx`
//
// # Arguments
// * `value`: New value
#[no_mangle]
pub unsafe extern "C" fn Formatter_SetSpaceAfterOperandSeparator(Formatter: *mut u8, FormatterType: u8, Value: bool) -> bool {
	#[cfg(any(feature = "gas", feature = "intel", feature = "masm", feature = "nasm"))]
	if let Some(o) = options(Formatter, FormatterType) {
		o.set_space_after_operand_separator(Value);
		return true;
	}
	#[cfg(feature = "fast_fmt")]
	if let Some(o) = fast_options(Formatter, FormatterType) {
		o.set_space_after_operand_separator(Value);
		return true;
	}
	false
}

// Add a space between the memory expression and the brackets
//
// Default | Value | Example
// --------|-------|--------
// _ | `true` | `mov eax,[rcx+rdx ]`
// 👍 | `false` | `mov eax,[ rcx+rdx ]`
#[cfg(any(feature = "gas", feature = "intel", feature = "masm", feature = "nasm"))]
#[no_mangle]
pub unsafe extern "C" fn Formatter_GetSpaceAfterMemoryBracket(Formatter: *mut u8, FormatterType: u8) -> bool {
	options(Formatter, FormatterType).is_some_and(|o| o.space_after_memory_bracket())
}

// Add a space between the memory expression and the brackets
//
// Default | Value | Example
// --------|-------|--------
// _ | `true` | `mov eax,[rcx+rdx ]`
// 👍 | `false` | `mov eax,[ rcx+rdx ]`
//
// # Arguments
// * `value`: New value
#[cfg(any(feature = "gas", feature = "intel", feature = "masm", feature = "nasm"))]
#[no_mangle]
pub unsafe extern "C" fn Formatter_SetSpaceAfterMemoryBracket(Formatter: *mut u8, FormatterType: u8, Value: bool) -> bool {
	let Some(o) = options(Formatter, FormatterType) else {
		return false;
	};
	o.set_space_after_memory_bracket(Value);
	true
}

// Add spaces between memory operand `+` and `-` operators
//
// Default | Value | Example
// --------|-------|--------
// _ | `true` | `mov eax,[ rcx + rdx*8 - 80h ]`
// 👍 | `false` | `mov eax,[ rcx+rdx*8-80h ]`
#[cfg(any(feature = "gas", feature = "intel", feature = "masm", feature = "nasm"))]
#[no_mangle]
pub unsafe extern "C" fn Formatter_GetSpaceBetweenMemoryAddOperators(Formatter: *mut u8, FormatterType: u8) -> bool {
	options(Formatter, FormatterType).is_some_and(|o| o.space_between_memory_add_operators())
}

// Add spaces between memory operand `+` and `-` operators
//
// Default | Value | Example
// --------|-------|--------
// _ | `true` | `mov eax,[ rcx + rdx*8 - 80h ]`
// 👍 | `false` | `mov eax,[ rcx+rdx*8-80h ]`
//
// # Arguments
// * `value`: New value
#[cfg(any(feature = "gas", feature = "intel", feature = "masm", feature = "nasm"))]
#[no_mangle]
pub unsafe extern "C" fn Formatter_SetSpaceBetweenMemoryAddOperators(Formatter: *mut u8, FormatterType: u8, Value: bool) -> bool {
	let Some(o) = options(Formatter, FormatterType) else {
		return false;
	};
	o.set_space_between_memory_add_operators(Value);
	true
}

// Add spaces between memory operand `*` operator
//
// Default | Value | Example
// --------|-------|--------
// _ | `true` | `mov eax,[ rcx+rdx * 8-80h ]`
// 👍 | `false` | `mov eax,[ rcx+rdx*8-80h ]`
#[cfg(any(feature = "gas", feature = "intel", feature = "masm", feature = "nasm"))]
#[no_mangle]
pub unsafe extern "C" fn Formatter_GetSpaceBetweenMemoryMulOperators(Formatter: *mut u8, FormatterType: u8) -> bool {
	options(Formatter, FormatterType).is_some_and(|o| o.space_between_memory_mul_operators())
}

// Add spaces between memory operand `*` operator
//
// Default | Value | Example
// --------|-------|--------
// _ | `true` | `mov eax,[ rcx+rdx * 8-80h ]`
// 👍 | `false` | `mov eax,[ rcx+rdx*8-80h ]`
//
// # Arguments
// * `value`: New value
#[cfg(any(feature = "gas", feature = "intel", feature = "masm", feature = "nasm"))]
#[no_mangle]
pub unsafe extern "C" fn Formatter_SetSpaceBetweenMemoryMulOperators(Formatter: *mut u8, FormatterType: u8, Value: bool) -> bool {
	let Some(o) = options(Formatter, FormatterType) else {
		return false;
	};
	o.set_space_between_memory_mul_operators(Value);
	true
}

// Show memory operand scale value before the index register
//
// Default | Value | Example
// --------|-------|--------
// _ | `true` | `mov eax,[ 8*rdx ]`
// 👍 | `false` | `mov eax,[ rdx*8 ]`
#[cfg(any(feature = "gas", feature = "intel", feature = "masm", feature = "nasm"))]
#[no_mangle]
pub unsafe extern "C" fn Formatter_GetScaleBeforeIndex(Formatter: *mut u8, FormatterType: u8) -> bool {
	options(Formatter, FormatterType).is_some_and(|o| o.scale_before_index())
}

// Show memory operand scale value before the index register
//
// Default | Value | Example
// --------|-------|--------
// _ | `true` | `mov eax,[ 8*rdx ]`
// 👍 | `false` | `mov eax,[ rdx*8 ]`
//
// # Arguments
// * `value`: New value
#[cfg(any(feature = "gas", feature = "intel", feature = "masm", feature = "nasm"))]
#[no_mangle]
pub unsafe extern "C" fn Formatter_SetScaleBeforeIndex(Formatter: *mut u8, FormatterType: u8, Value: bool) -> bool {
	let Some(o) = options(Formatter, FormatterType) else {
		return false;
	};
	o.set_scale_before_index(Value);
	true
}

// Always show the scale value even if it's `*1`
//
// Default | Value | Example
// --------|-------|--------
// _ | `true` | `mov eax,[ rbx+rcx*1 ]`
// 👍 | `false` | `mov eax,[ rbx+rcx ]`
#[cfg(any(feature = "gas", feature = "intel", feature = "masm", feature = "nasm"))]
#[no_mangle]
pub unsafe extern "C" fn Formatter_GetAlwaysShowScale(Formatter: *mut u8, FormatterType: u8) -> bool {
	options(Formatter, FormatterType).is_some_and(|o| o.always_show_scale())
}

// Always show the scale value even if it's `*1`
//
// Default | Value | Example
// --------|-------|--------
// _ | `true` | `mov eax,[ rbx+rcx*1 ]`
// 👍 | `false` | `mov eax,[ rbx+rcx ]`
//
// # Arguments
// * `value`: New value
#[cfg(any(feature = "gas", feature = "intel", feature = "masm", feature = "nasm"))]
#[no_mangle]
pub unsafe extern "C" fn Formatter_SetAlwaysShowScale(Formatter: *mut u8, FormatterType: u8, Value: bool) -> bool {
	let Some(o) = options(Formatter, FormatterType) else {
		return false;
	};
	o.set_always_show_scale(Value);
	true
}

// Always show the effective segment register. If the option is `false`, only show the segment register if
// there's a segment override prefix.
//
// Default | Value | Example
// --------|-------|--------
// _ | `true` | `mov eax,ds:[ ecx ]`
// 👍 | `false` | `mov eax,[ ecx ]`
#[no_mangle]
pub unsafe extern "C" fn Formatter_GetAlwaysShowSegmentRegister(Formatter: *mut u8, FormatterType: u8) -> bool {
	#[cfg(any(feature = "gas", feature = "intel", feature = "masm", feature = "nasm"))]
	if let Some(o) = options(Formatter, FormatterType) {
		return o.always_show_segment_register();
	}
	#[cfg(feature = "fast_fmt")]
	if let Some(o) = fast_options(Formatter, FormatterType) {
		return o.always_show_segment_register();
	}
	false
}

// Always show the effective segment register. If the option is `false`, only show the segment register if
// there's a segment override prefix.
//
// Default | Value | Example
// --------|-------|--------
// _ | `true` | `mov eax,ds:[ ecx ]`
// 👍 | `false` | `mov eax,[ ecx ]`
//
// # Arguments
// * `value`: New value
#[no_mangle]
pub unsafe extern "C" fn Formatter_SetAlwaysShowSegmentRegister(Formatter: *mut u8, FormatterType: u8, Value: bool) -> bool {
	#[cfg(any(feature = "gas", feature = "intel", feature = "masm", feature = "nasm"))]
	if let Some(o) = options(Formatter, FormatterType) {
		o.set_always_show_segment_register(Value);
		return true;
	}
	#[cfg(feature = "fast_fmt")]
	if let Some(o) = fast_options(Formatter, FormatterType) {
		o.set_always_show_segment_register(Value);
		return true;
	}
	false
}

// Show zero displacements
//
// Default | Value | Example
// --------|-------|--------
// _ | `true` | `mov eax,[ rcx*2+0 ]`
// 👍 | `false` | `mov eax,[ rcx*2 ]`
#[cfg(any(feature = "gas", feature = "intel", feature = "masm", feature = "nasm"))]
#[no_mangle]
pub unsafe extern "C" fn Formatter_GetShowZeroDisplacements(Formatter: *mut u8, FormatterType: u8) -> bool {
	options(Formatter, FormatterType).is_some_and(|o| o.show_zero_displacements())
}

// Show zero displacements
//
// Default | Value | Example
// --------|-------|--------
// _ | `true` | `mov eax,[ rcx*2+0 ]`
// 👍 | `false` | `mov eax,[ rcx*2 ]`
//
// # Arguments
// * `value`: New value
#[cfg(any(feature = "gas", feature = "intel", feature = "masm", feature = "nasm"))]
#[no_mangle]
pub unsafe extern "C" fn Formatter_SetShowZeroDisplacements(Formatter: *mut u8, FormatterType: u8, Value: bool) -> bool {
	let Some(o) = options(Formatter, FormatterType) else {
		return false;
	};
	o.set_show_zero_displacements(Value);
	true
}

// Hex number prefix or an empty string, eg. `"0x"`
//
// - Default: `""` ( masm/nasm/intel ), `"0x"` ( gas )
#[cfg(any(feature = "gas", feature = "intel", feature = "masm", feature = "nasm"))]
#[no_mangle]
pub unsafe extern "C" fn Formatter_GetHexPrefix(Formatter: *mut u8, FormatterType: u8, Value: *mut u8, Size: usize) -> usize {
	let Some(o) = options(Formatter, FormatterType) else {
		return 0;
	};
	copy_str(o.hex_prefix(), Value, Size)
}

// Hex number prefix or an empty string, eg. `"0x"`
//
// - Default: `""` ( masm/nasm/intel ), `"0x"` ( gas )
//
// # Arguments
// * `value`: New value
#[cfg(any(feature = "gas", feature = "intel", feature = "masm", feature = "nasm"))]
#[no_mangle]
pub unsafe extern "C" fn Formatter_SetHexPrefix(Formatter: *mut u8, FormatterType: u8, Value: *const c_char) -> bool {
	let Some(value) = crate::CallerString::caller_string(Value) else {
		return false;
	};
	let Some(o) = options(Formatter, FormatterType) else {
		return false;
	};
	o.set_hex_prefix_string(value);
	true
}

// Hex number suffix or an empty string, eg. `"h"`
//
// - Default: `"h"` ( masm/nasm/intel ), `""` ( gas )
#[cfg(any(feature = "gas", feature = "intel", feature = "masm", feature = "nasm"))]
#[no_mangle]
pub unsafe extern "C" fn Formatter_GetHexSuffix(Formatter: *mut u8, FormatterType: u8, Value: *mut u8, Size: usize) -> usize {
	let Some(o) = options(Formatter, FormatterType) else {
		return 0;
	};
	copy_str(o.hex_suffix(), Value, Size)
}

// Hex number suffix or an empty string, eg. `"h"`
//
// - Default: `"h"` ( masm/nasm/intel ), `""` ( gas )
//
// # Arguments
// * `value`: New value
#[cfg(any(feature = "gas", feature = "intel", feature = "masm", feature = "nasm"))]
#[no_mangle]
pub unsafe extern "C" fn Formatter_SetHexSuffix(Formatter: *mut u8, FormatterType: u8, Value: *const c_char) -> bool {
	let Some(value) = crate::CallerString::caller_string(Value) else {
		return false;
	};
	let Some(o) = options(Formatter, FormatterType) else {
		return false;
	};
	o.set_hex_suffix_string(value);
	true
}

// Size of a digit group, see also [ `digit_separator()` ]
//
// [ `digit_separator()` ]: #method.digit_separator
//
// Default | Value | Example
// --------|-------|--------
// _ | `0` | `0x12345678`
// 👍 | `4` | `0x1234_5678`
#[cfg(any(feature = "gas", feature = "intel", feature = "masm", feature = "nasm"))]
#[no_mangle]
pub unsafe extern "C" fn Formatter_GetHexDigitGroupSize(Formatter: *mut u8, FormatterType: u8) -> u32 {
	options(Formatter, FormatterType).map_or(0, |o| o.hex_digit_group_size())
}

// Size of a digit group, see also [ `digit_separator()` ]
//
// [ `digit_separator()` ]: #method.digit_separator
//
// Default | Value | Example
// --------|-------|--------
// _ | `0` | `0x12345678`
// 👍 | `4` | `0x1234_5678`
//
// # Arguments
// * `value`: New value
#[cfg(any(feature = "gas", feature = "intel", feature = "masm", feature = "nasm"))]
#[no_mangle]
pub unsafe extern "C" fn Formatter_SetHexDigitGroupSize(Formatter: *mut u8, FormatterType: u8, Value: u32) -> bool {
	let Some(o) = options(Formatter, FormatterType) else {
		return false;
	};
	o.set_hex_digit_group_size(Value);
	true
}

// Decimal number prefix or an empty string
//
// - Default: `""`
#[cfg(any(feature = "gas", feature = "intel", feature = "masm", feature = "nasm"))]
#[no_mangle]
pub unsafe extern "C" fn Formatter_GetDecimalPrefix(Formatter: *mut u8, FormatterType: u8, Value: *mut u8, Size: usize) -> usize {
	let Some(o) = options(Formatter, FormatterType) else {
		return 0;
	};
	copy_str(o.decimal_prefix(), Value, Size)
}

// Decimal number prefix or an empty string
//
// - Default: `""`
//
// # Arguments
// * `value`: New value
#[cfg(any(feature = "gas", feature = "intel", feature = "masm", feature = "nasm"))]
#[no_mangle]
pub unsafe extern "C" fn Formatter_SetDecimalPrefix(Formatter: *mut u8, FormatterType: u8, Value: *const c_char) -> bool {
	let Some(value) = crate::CallerString::caller_string(Value) else {
		return false;
	};
	let Some(o) = options(Formatter, FormatterType) else {
		return false;
	};
	o.set_decimal_prefix_string(value);
	true
}

// Decimal number suffix or an empty string
//
// - Default: `""`
#[cfg(any(feature = "gas", feature = "intel", feature = "masm", feature = "nasm"))]
#[no_mangle]
pub unsafe extern "C" fn Formatter_GetDecimalSuffix(Formatter: *mut u8, FormatterType: u8, Value: *mut u8, Size: usize) -> usize {
	let Some(o) = options(Formatter, FormatterType) else {
		return 0;
	};
	copy_str(o.decimal_suffix(), Value, Size)
}

// Decimal number suffix or an empty string
//
// - Default: `""`
//
// # Arguments
// * `value`: New value
#[cfg(any(feature = "gas", feature = "intel", feature = "masm", feature = "nasm"))]
#[no_mangle]
pub unsafe extern "C" fn Formatter_SetDecimalSuffix(Formatter: *mut u8, FormatterType: u8, Value: *const c_char) -> bool {
	let Some(value) = crate::CallerString::caller_string(Value) else {
		return false;
	};
	let Some(o) = options(Formatter, FormatterType) else {
		return false;
	};
	o.set_decimal_suffix_string(value);
	true
}

// Size of a digit group, see also [ `digit_separator()` ]
//
// [ `digit_separator()` ]: #method.digit_separator
//
// Default | Value | Example
// --------|-------|--------
// _ | `0` | `12345678`
// 👍 | `3` | `12_345_678`
#[cfg(any(feature = "gas", feature = "intel", feature = "masm", feature = "nasm"))]
#[no_mangle]
pub unsafe extern "C" fn Formatter_GetDecimalDigitGroupSize(Formatter: *mut u8, FormatterType: u8) -> u32 {
	options(Formatter, FormatterType).map_or(0, |o| o.decimal_digit_group_size())
}

// Size of a digit group, see also [ `digit_separator()` ]
//
// [ `digit_separator()` ]: #method.digit_separator
//
// Default | Value | Example
// --------|-------|--------
// _ | `0` | `12345678`
// 👍 | `3` | `12_345_678`
//
// # Arguments
// * `value`: New value
#[cfg(any(feature = "gas", feature = "intel", feature = "masm", feature = "nasm"))]
#[no_mangle]
pub unsafe extern "C" fn Formatter_SetDecimalDigitGroupSize(Formatter: *mut u8, FormatterType: u8, Value: u32) -> bool {
	let Some(o) = options(Formatter, FormatterType) else {
		return false;
	};
	o.set_decimal_digit_group_size(Value);
	true
}

// Octal number prefix or an empty string
//
// - Default: `""` ( masm/nasm/intel ), `"0"` ( gas )
#[cfg(any(feature = "gas", feature = "intel", feature = "masm", feature = "nasm"))]
#[no_mangle]
pub unsafe extern "C" fn Formatter_GetOctalPrefix(Formatter: *mut u8, FormatterType: u8, Value: *mut u8, Size: usize) -> usize {
	let Some(o) = options(Formatter, FormatterType) else {
		return 0;
	};
	copy_str(o.octal_prefix(), Value, Size)
}

// Octal number prefix or an empty string
//
// - Default: `""` ( masm/nasm/intel ), `"0"` ( gas )
//
// # Arguments
// * `value`: New value
#[cfg(any(feature = "gas", feature = "intel", feature = "masm", feature = "nasm"))]
#[no_mangle]
pub unsafe extern "C" fn Formatter_SetOctalPrefix(Formatter: *mut u8, FormatterType: u8, Value: *const c_char) -> bool {
	let Some(value) = crate::CallerString::caller_string(Value) else {
		return false;
	};
	let Some(o) = options(Formatter, FormatterType) else {
		return false;
	};
	o.set_octal_prefix_string(value);
	true
}

// Octal number suffix or an empty string
//
// - Default: `"o"` ( masm/nasm/intel ), `""` ( gas )
#[cfg(any(feature = "gas", feature = "intel", feature = "masm", feature = "nasm"))]
#[no_mangle]
pub unsafe extern "C" fn Formatter_GetOctalSuffix(Formatter: *mut u8, FormatterType: u8, Value: *mut u8, Size: usize) -> usize {
	let Some(o) = options(Formatter, FormatterType) else {
		return 0;
	};
	copy_str(o.octal_suffix(), Value, Size)
}

// Octal number suffix or an empty string
//
// - Default: `"o"` ( masm/nasm/intel ), `""` ( gas )
//
// # Arguments
// * `value`: New value
#[cfg(any(feature = "gas", feature = "intel", feature = "masm", feature = "nasm"))]
#[no_mangle]
pub unsafe extern "C" fn Formatter_SetOctalSuffix(Formatter: *mut u8, FormatterType: u8, Value: *const c_char) -> bool {
	let Some(value) = crate::CallerString::caller_string(Value) else {
		return false;
	};
	let Some(o) = options(Formatter, FormatterType) else {
		return false;
	};
	o.set_octal_suffix_string(value);
	true
}

// Size of a digit group, see also [ `digit_separator()` ]
//
// [ `digit_separator()` ]: #method.digit_separator
//
// Default | Value | Example
// --------|-------|--------
// _ | `0` | `12345670`
// 👍 | `4` | `1234_5670`
#[cfg(any(feature = "gas", feature = "intel", feature = "masm", feature = "nasm"))]
#[no_mangle]
pub unsafe extern "C" fn Formatter_GetOctalDigitGroupSize(Formatter: *mut u8, FormatterType: u8) -> u32 {
	options(Formatter, FormatterType).map_or(0, |o| o.octal_digit_group_size())
}

// Size of a digit group, see also [ `digit_separator()` ]
//
// [ `digit_separator()` ]: #method.digit_separator
//
// Default | Value | Example
// --------|-------|--------
// _ | `0` | `12345670`
// 👍 | `4` | `1234_5670`
//
// # Arguments
// * `value`: New value
#[cfg(any(feature = "gas", feature = "intel", feature = "masm", feature = "nasm"))]
#[no_mangle]
pub unsafe extern "C" fn Formatter_SetOctalDigitGroupSize(Formatter: *mut u8, FormatterType: u8, Value: u32) -> bool {
	let Some(o) = options(Formatter, FormatterType) else {
		return false;
	};
	o.set_octal_digit_group_size(Value);
	true
}

// Binary number prefix or an empty string
//
// - Default: `""` ( masm/nasm/intel ), `"0b"` ( gas )
#[cfg(any(feature = "gas", feature = "intel", feature = "masm", feature = "nasm"))]
#[no_mangle]
pub unsafe extern "C" fn Formatter_GetBinaryPrefix(Formatter: *mut u8, FormatterType: u8, Value: *mut u8, Size: usize) -> usize {
	let Some(o) = options(Formatter, FormatterType) else {
		return 0;
	};
	copy_str(o.binary_prefix(), Value, Size)
}

// Binary number prefix or an empty string
//
// - Default: `""` ( masm/nasm/intel ), `"0b"` ( gas )
//
// # Arguments
// * `value`: New value
#[cfg(any(feature = "gas", feature = "intel", feature = "masm", feature = "nasm"))]
#[no_mangle]
pub unsafe extern "C" fn Formatter_SetBinaryPrefix(Formatter: *mut u8, FormatterType: u8, Value: *const c_char) -> bool {
	let Some(value) = crate::CallerString::caller_string(Value) else {
		return false;
	};
	let Some(o) = options(Formatter, FormatterType) else {
		return false;
	};
	o.set_binary_prefix_string(value);
	true
}

// Binary number suffix or an empty string
//
// - Default: `"b"` ( masm/nasm/intel ), `""` ( gas )
#[cfg(any(feature = "gas", feature = "intel", feature = "masm", feature = "nasm"))]
#[no_mangle]
pub unsafe extern "C" fn Formatter_GetBinarySuffix(Formatter: *mut u8, FormatterType: u8, Value: *mut u8, Size: usize) -> usize {
	let Some(o) = options(Formatter, FormatterType) else {
		return 0;
	};
	copy_str(o.binary_suffix(), Value, Size)
}

// Binary number suffix or an empty string
//
// - Default: `"b"` ( masm/nasm/intel ), `""` ( gas )
//
// # Arguments
// * `value`: New value
#[cfg(any(feature = "gas", feature = "intel", feature = "masm", feature = "nasm"))]
#[no_mangle]
pub unsafe extern "C" fn Formatter_SetBinarySuffix(Formatter: *mut u8, FormatterType: u8, Value: *const c_char) -> bool {
	let Some(value) = crate::CallerString::caller_string(Value) else {
		return false;
	};
	let Some(o) = options(Formatter, FormatterType) else {
		return false;
	};
	o.set_binary_suffix_string(value);
	true
}

// Size of a digit group, see also [ `digit_separator()` ]
//
// [ `digit_separator()` ]: #method.digit_separator
//
// Default | Value | Example
// --------|-------|--------
// _ | `0` | `11010111`
// 👍 | `4` | `1101_0111`
#[cfg(any(feature = "gas", feature = "intel", feature = "masm", feature = "nasm"))]
#[no_mangle]
pub unsafe extern "C" fn Formatter_GetBinaryDigitGroupSize(Formatter: *mut u8, FormatterType: u8) -> u32 {
	options(Formatter, FormatterType).map_or(0, |o| o.binary_digit_group_size())
}

// Size of a digit group, see also [ `digit_separator()` ]
//
// [ `digit_separator()` ]: #method.digit_separator
//
// Default | Value | Example
// --------|-------|--------
// _ | `0` | `11010111`
// 👍 | `4` | `1101_0111`
//
// # Arguments
// * `value`: New value
#[cfg(any(feature = "gas", feature = "intel", feature = "masm", feature = "nasm"))]
#[no_mangle]
pub unsafe extern "C" fn Formatter_SetBinaryDigitGroupSize(Formatter: *mut u8, FormatterType: u8, Value: u32) -> bool {
	let Some(o) = options(Formatter, FormatterType) else {
		return false;
	};
	o.set_binary_digit_group_size(Value);
	true
}

// Digit separator or an empty string. See also eg. [ `hex_digit_group_size()` ]
//
// [ `hex_digit_group_size()` ]: #method.hex_digit_group_size
//
// Default | Value | Example
// --------|-------|--------
// 👍 | `""` | `0x12345678`
// _ | `"_"` | `0x1234_5678`
#[cfg(any(feature = "gas", feature = "intel", feature = "masm", feature = "nasm"))]
#[no_mangle]
pub unsafe extern "C" fn Formatter_GetDigitSeparator(Formatter: *mut u8, FormatterType: u8, Value: *mut u8, Size: usize) -> usize {
	let Some(o) = options(Formatter, FormatterType) else {
		return 0;
	};
	copy_str(o.digit_separator(), Value, Size)
}

// Digit separator or an empty string. See also eg. [ `hex_digit_group_size()` ]
//
// [ `hex_digit_group_size()` ]: #method.hex_digit_group_size
//
// Default | Value | Example
// --------|-------|--------
// 👍 | `""` | `0x12345678`
// _ | `"_"` | `0x1234_5678`
//
// # Arguments
// * `value`: New value
#[cfg(any(feature = "gas", feature = "intel", feature = "masm", feature = "nasm"))]
#[no_mangle]
pub unsafe extern "C" fn Formatter_SetDigitSeparator(Formatter: *mut u8, FormatterType: u8, Value: *const c_char) -> bool {
	let Some(value) = crate::CallerString::caller_string(Value) else {
		return false;
	};
	let Some(o) = options(Formatter, FormatterType) else {
		return false;
	};
	o.set_digit_separator_string(value);
	true
}

// Add leading zeros to hexadecimal/octal/binary numbers.
// This option has no effect on branch targets and displacements, use [ `branch_leading_zeros` ]
// and [ `displacement_leading_zeros` ].
//
// Default | Value | Example
// --------|-------|--------
// _ | `true` | `0x0000000A`/`0000000Ah`
// 👍 | `false` | `0xA`/`0Ah`
#[cfg(any(feature = "gas", feature = "intel", feature = "masm", feature = "nasm"))]
#[no_mangle]
pub unsafe extern "C" fn Formatter_GetLeadingZeros(Formatter: *mut u8, FormatterType: u8) -> bool {
	options(Formatter, FormatterType).is_some_and(|o| o.leading_zeros())
}

// Add leading zeros to hexadecimal/octal/binary numbers.
// This option has no effect on branch targets and displacements, use [ `branch_leading_zeros` ]
// and [ `displacement_leading_zeros` ].
//
// Default | Value | Example
// --------|-------|--------
// _ | `true` | `0x0000000A`/`0000000Ah`
// 👍 | `false` | `0xA`/`0Ah`
//
// # Arguments
// * `value`: New value
#[cfg(any(feature = "gas", feature = "intel", feature = "masm", feature = "nasm"))]
#[no_mangle]
pub unsafe extern "C" fn Formatter_SetLeadingZeros(Formatter: *mut u8, FormatterType: u8, Value: bool) -> bool {
	let Some(o) = options(Formatter, FormatterType) else {
		return false;
	};
	o.set_leading_zeros(Value);
	true
}

// Use uppercase hex digits
//
// Default | Value | Example
// --------|-------|--------
// 👍 | `true` | `0xFF`
// _ | `false` | `0xff`
#[no_mangle]
pub unsafe extern "C" fn Formatter_GetUppercaseHex(Formatter: *mut u8, FormatterType: u8) -> bool {
	#[cfg(any(feature = "gas", feature = "intel", feature = "masm", feature = "nasm"))]
	if let Some(o) = options(Formatter, FormatterType) {
		return o.uppercase_hex();
	}
	#[cfg(feature = "fast_fmt")]
	if let Some(o) = fast_options(Formatter, FormatterType) {
		return o.uppercase_hex();
	}
	false
}

// Use uppercase hex digits
//
// Default | Value | Example
// --------|-------|--------
// 👍 | `true` | `0xFF`
// _ | `false` | `0xff`
//
// # Arguments
// * `value`: New value
#[no_mangle]
pub unsafe extern "C" fn Formatter_SetUppercaseHex(Formatter: *mut u8, FormatterType: u8, Value: bool) -> bool {
	#[cfg(any(feature = "gas", feature = "intel", feature = "masm", feature = "nasm"))]
	if let Some(o) = options(Formatter, FormatterType) {
		o.set_uppercase_hex(Value);
		return true;
	}
	#[cfg(feature = "fast_fmt")]
	if let Some(o) = fast_options(Formatter, FormatterType) {
		o.set_uppercase_hex(Value);
		return true;
	}
	false
}

// Small hex numbers ( -9 .. 9 ) are shown in decimal
//
// Default | Value | Example
// --------|-------|--------
// 👍 | `true` | `9`
// _ | `false` | `0x9`
#[cfg(any(feature = "gas", feature = "intel", feature = "masm", feature = "nasm"))]
#[no_mangle]
pub unsafe extern "C" fn Formatter_GetSmallHexNumbersInDecimal(Formatter: *mut u8, FormatterType: u8) -> bool {
	options(Formatter, FormatterType).is_some_and(|o| o.small_hex_numbers_in_decimal())
}

// Small hex numbers ( -9 .. 9 ) are shown in decimal
//
// Default | Value | Example
// --------|-------|--------
// 👍 | `true` | `9`
// _ | `false` | `0x9`
//
// # Arguments
// * `value`: New value
#[cfg(any(feature = "gas", feature = "intel", feature = "masm", feature = "nasm"))]
#[no_mangle]
pub unsafe extern "C" fn Formatter_SetSmallHexNumbersInDecimal(Formatter: *mut u8, FormatterType: u8, Value: bool) -> bool {
	let Some(o) = options(Formatter, FormatterType) else {
		return false;
	};
	o.set_small_hex_numbers_in_decimal(Value);
	true
}

// Add a leading zero to hex numbers if there's no prefix and the number starts with hex digits `A-F`
//
// Default | Value | Example
// --------|-------|--------
// 👍 | `true` | `0FFh`
// _ | `false` | `FFh`
#[cfg(any(feature = "gas", feature = "intel", feature = "masm", feature = "nasm"))]
#[no_mangle]
pub unsafe extern "C" fn Formatter_GetAddLeadingZeroToHexNumbers(Formatter: *mut u8, FormatterType: u8) -> bool {
	options(Formatter, FormatterType).is_some_and(|o| o.add_leading_zero_to_hex_numbers())
}

// Add a leading zero to hex numbers if there's no prefix and the number starts with hex digits `A-F`
//
// Default | Value | Example
// --------|-------|--------
// 👍 | `true` | `0FFh`
// _ | `false` | `FFh`
//
// # Arguments
// * `value`: New value
#[cfg(any(feature = "gas", feature = "intel", feature = "masm", feature = "nasm"))]
#[no_mangle]
pub unsafe extern "C" fn Formatter_SetAddLeadingZeroToHexNumbers(Formatter: *mut u8, FormatterType: u8, Value: bool) -> bool {
	let Some(o) = options(Formatter, FormatterType) else {
		return false;
	};
	o.set_add_leading_zero_to_hex_numbers(Value);
	true
}

// Number base
//
// - Default: [ `Hexadecimal` ]
//
// [ `Hexadecimal` ]: enum.NumberBase.html#variant.Hexadecimal
#[cfg(any(feature = "gas", feature = "intel", feature = "masm", feature = "nasm"))]
#[no_mangle]
pub unsafe extern "C" fn Formatter_GetNumberBase(Formatter: *mut u8, FormatterType: u8) -> u32 {
	options(Formatter, FormatterType).map_or(0, |o| o.number_base() as u32)
}

// Number base
//
// - Default: [ `Hexadecimal` ]
//
// [ `Hexadecimal` ]: enum.NumberBase.html#variant.Hexadecimal
//
// # Arguments
// * `value`: New value
#[cfg(any(feature = "gas", feature = "intel", feature = "masm", feature = "nasm"))]
#[no_mangle]
pub unsafe extern "C" fn Formatter_SetNumberBase(Formatter: *mut u8, FormatterType: u8, Value: u32 /*NumberBase*/) -> bool {
	let Ok(enum_value) = NumberBase::try_from(Value as usize) else {
		return false;
	};
	let Some(o) = options(Formatter, FormatterType) else {
		return false;
	};
	o.set_number_base(enum_value);
	true
}

// Add leading zeros to branch offsets. Used by `CALL NEAR`, `CALL FAR`, `JMP NEAR`, `JMP FAR`, `Jcc`, `LOOP`, `LOOPcc`, `XBEGIN`
//
// Default | Value | Example
// --------|-------|--------
// 👍 | `true` | `je 00000123h`
// _ | `false` | `je 123h`
#[cfg(any(feature = "gas", feature = "intel", feature = "masm", feature = "nasm"))]
#[no_mangle]
pub unsafe extern "C" fn Formatter_GetBranchLeadingZeros(Formatter: *mut u8, FormatterType: u8) -> bool {
	options(Formatter, FormatterType).is_some_and(|o| o.branch_leading_zeros())
}

// Add leading zeros to branch offsets. Used by `CALL NEAR`, `CALL FAR`, `JMP NEAR`, `JMP FAR`, `Jcc`, `LOOP`, `LOOPcc`, `XBEGIN`
//
// Default | Value | Example
// --------|-------|--------
// 👍 | `true` | `je 00000123h`
// _ | `false` | `je 123h`
//
// # Arguments
// * `value`: New value
#[cfg(any(feature = "gas", feature = "intel", feature = "masm", feature = "nasm"))]
#[no_mangle]
pub unsafe extern "C" fn Formatter_SetBranchLeadingZeros(Formatter: *mut u8, FormatterType: u8, Value: bool) -> bool {
	let Some(o) = options(Formatter, FormatterType) else {
		return false;
	};
	o.set_branch_leading_zeros(Value);
	true
}

// Show immediate operands as signed numbers
//
// Default | Value | Example
// --------|-------|--------
// _ | `true` | `mov eax,-1`
// 👍 | `false` | `mov eax,FFFFFFFF`
#[cfg(any(feature = "gas", feature = "intel", feature = "masm", feature = "nasm"))]
#[no_mangle]
pub unsafe extern "C" fn Formatter_GetSignedImmediateOperands(Formatter: *mut u8, FormatterType: u8) -> bool {
	options(Formatter, FormatterType).is_some_and(|o| o.signed_immediate_operands())
}

// Show immediate operands as signed numbers
//
// Default | Value | Example
// --------|-------|--------
// _ | `true` | `mov eax,-1`
// 👍 | `false` | `mov eax,FFFFFFFF`
//
// # Arguments
// * `value`: New value
#[cfg(any(feature = "gas", feature = "intel", feature = "masm", feature = "nasm"))]
#[no_mangle]
pub unsafe extern "C" fn Formatter_SetSignedImmediateOperands(Formatter: *mut u8, FormatterType: u8, Value: bool) -> bool {
	let Some(o) = options(Formatter, FormatterType) else {
		return false;
	};
	o.set_signed_immediate_operands(Value);
	true
}

// Displacements are signed numbers
//
// Default | Value | Example
// --------|-------|--------
// 👍 | `true` | `mov al,[ eax-2000h ]`
// _ | `false` | `mov al,[ eax+0FFFFE000h ]`
#[cfg(any(feature = "gas", feature = "intel", feature = "masm", feature = "nasm"))]
#[no_mangle]
pub unsafe extern "C" fn Formatter_GetSignedMemoryDisplacements(Formatter: *mut u8, FormatterType: u8) -> bool {
	options(Formatter, FormatterType).is_some_and(|o| o.signed_memory_displacements())
}

// Displacements are signed numbers
//
// Default | Value | Example
// --------|-------|--------
// 👍 | `true` | `mov al,[ eax-2000h ]`
// _ | `false` | `mov al,[ eax+0FFFFE000h ]`
//
// # Arguments
//
// * `value`: New value
#[cfg(any(feature = "gas", feature = "intel", feature = "masm", feature = "nasm"))]
#[no_mangle]
pub unsafe extern "C" fn Formatter_SetSignedMemoryDisplacements(Formatter: *mut u8, FormatterType: u8, Value: bool) -> bool {
	let Some(o) = options(Formatter, FormatterType) else {
		return false;
	};
	o.set_signed_memory_displacements(Value);
	true
}

// Add leading zeros to displacements
//
// Default | Value | Example
// --------|-------|--------
// _ | `true` | `mov al,[ eax+00000012h ]`
// 👍 | `false` | `mov al,[ eax+12h ]`
#[cfg(any(feature = "gas", feature = "intel", feature = "masm", feature = "nasm"))]
#[no_mangle]
pub unsafe extern "C" fn Formatter_GetDisplacementLeadingZeros(Formatter: *mut u8, FormatterType: u8) -> bool {
	options(Formatter, FormatterType).is_some_and(|o| o.displacement_leading_zeros())
}

// Add leading zeros to displacements
//
// Default | Value | Example
// --------|-------|--------
// _ | `true` | `mov al,[ eax+00000012h ]`
// 👍 | `false` | `mov al,[ eax+12h ]`
//
// # Arguments
// * `value`: New value
#[cfg(any(feature = "gas", feature = "intel", feature = "masm", feature = "nasm"))]
#[no_mangle]
pub unsafe extern "C" fn Formatter_SetDisplacementLeadingZeros(Formatter: *mut u8, FormatterType: u8, Value: bool) -> bool {
	let Some(o) = options(Formatter, FormatterType) else {
		return false;
	};
	o.set_displacement_leading_zeros(Value);
	true
}

// Options that control if the memory size ( eg. `DWORD PTR` ) is shown or not.
// This is ignored by the gas ( AT&T ) formatter.
//
// - Default: [ `Default` ]
//
// [ `Default` ]: enum.MemorySizeOptions.html#variant.Default
#[cfg(any(feature = "gas", feature = "intel", feature = "masm", feature = "nasm"))]
#[no_mangle]
pub unsafe extern "C" fn Formatter_GetMemorySizeOptions(Formatter: *mut u8, FormatterType: u8) -> u32 {
	options(Formatter, FormatterType).map_or(0, |o| o.memory_size_options() as u32)
}

// Options that control if the memory size ( eg. `DWORD PTR` ) is shown or not.
// This is ignored by the gas ( AT&T ) formatter.
//
// - Default: [ `Default` ]
//
// [ `Default` ]: enum.MemorySizeOptions.html#variant.Default
//
// # Arguments
// * `value`: New value
#[cfg(any(feature = "gas", feature = "intel", feature = "masm", feature = "nasm"))]
#[no_mangle]
pub unsafe extern "C" fn Formatter_SetMemorySizeOptions(Formatter: *mut u8, FormatterType: u8, Value: u32 /*MemorySizeOptions*/) -> bool {
	let Ok(enum_value) = MemorySizeOptions::try_from(Value as usize) else {
		return false;
	};
	let Some(o) = options(Formatter, FormatterType) else {
		return false;
	};
	o.set_memory_size_options(enum_value);
	true
}

// Show `RIP+displ` or the virtual address
//
// Default | Value | Example
// --------|-------|--------
// _ | `true` | `mov eax,[ rip+12345678h ]`
// 👍 | `false` | `mov eax,[ 1029384756AFBECDh ]`
#[no_mangle]
pub unsafe extern "C" fn Formatter_GetRipRelativeAddresses(Formatter: *mut u8, FormatterType: u8) -> bool {
	#[cfg(any(feature = "gas", feature = "intel", feature = "masm", feature = "nasm"))]
	if let Some(o) = options(Formatter, FormatterType) {
		return o.rip_relative_addresses();
	}
	#[cfg(feature = "fast_fmt")]
	if let Some(o) = fast_options(Formatter, FormatterType) {
		return o.rip_relative_addresses();
	}
	false
}

// Show `RIP+displ` or the virtual address
//
// Default | Value | Example
// --------|-------|--------
// _ | `true` | `mov eax,[ rip+12345678h ]`
// 👍 | `false` | `mov eax,[ 1029384756AFBECDh ]`
//
// # Arguments
// * `value`: New value
#[no_mangle]
pub unsafe extern "C" fn Formatter_SetRipRelativeAddresses(Formatter: *mut u8, FormatterType: u8, Value: bool) -> bool {
	#[cfg(any(feature = "gas", feature = "intel", feature = "masm", feature = "nasm"))]
	if let Some(o) = options(Formatter, FormatterType) {
		o.set_rip_relative_addresses(Value);
		return true;
	}
	#[cfg(feature = "fast_fmt")]
	if let Some(o) = fast_options(Formatter, FormatterType) {
		o.set_rip_relative_addresses(Value);
		return true;
	}
	false
}

// Show `NEAR`, `SHORT`, etc if it's a branch instruction
//
// Default | Value | Example
// --------|-------|--------
// 👍 | `true` | `je short 1234h`
// _ | `false` | `je 1234h`
#[cfg(any(feature = "gas", feature = "intel", feature = "masm", feature = "nasm"))]
#[no_mangle]
pub unsafe extern "C" fn Formatter_GetShowBranchSize(Formatter: *mut u8, FormatterType: u8) -> bool {
	options(Formatter, FormatterType).is_some_and(|o| o.show_branch_size())
}

// Show `NEAR`, `SHORT`, etc if it's a branch instruction
//
// Default | Value | Example
// --------|-------|--------
// 👍 | `true` | `je short 1234h`
// _ | `false` | `je 1234h`
//
// # Arguments
// * `value`: New value
#[cfg(any(feature = "gas", feature = "intel", feature = "masm", feature = "nasm"))]
#[no_mangle]
pub unsafe extern "C" fn Formatter_SetShowBranchSize(Formatter: *mut u8, FormatterType: u8, Value: bool) -> bool {
	let Some(o) = options(Formatter, FormatterType) else {
		return false;
	};
	o.set_show_branch_size(Value);
	true
}

// Use pseudo instructions
//
// Default | Value | Example
// --------|-------|--------
// 👍 | `true` | `vcmpnltsd xmm2,xmm6,xmm3`
// _ | `false` | `vcmpsd xmm2,xmm6,xmm3,5`
#[no_mangle]
pub unsafe extern "C" fn Formatter_GetUsePseudoOps(Formatter: *mut u8, FormatterType: u8) -> bool {
	#[cfg(any(feature = "gas", feature = "intel", feature = "masm", feature = "nasm"))]
	if let Some(o) = options(Formatter, FormatterType) {
		return o.use_pseudo_ops();
	}
	#[cfg(feature = "fast_fmt")]
	if let Some(o) = fast_options(Formatter, FormatterType) {
		return o.use_pseudo_ops();
	}
	false
}

// Use pseudo instructions
//
// Default | Value | Example
// --------|-------|--------
// 👍 | `true` | `vcmpnltsd xmm2,xmm6,xmm3`
// _ | `false` | `vcmpsd xmm2,xmm6,xmm3,5`
//
// # Arguments
// * `value`: New value
#[no_mangle]
pub unsafe extern "C" fn Formatter_SetUsePseudoOps(Formatter: *mut u8, FormatterType: u8, Value: bool) -> bool {
	#[cfg(any(feature = "gas", feature = "intel", feature = "masm", feature = "nasm"))]
	if let Some(o) = options(Formatter, FormatterType) {
		o.set_use_pseudo_ops(Value);
		return true;
	}
	#[cfg(feature = "fast_fmt")]
	if let Some(o) = fast_options(Formatter, FormatterType) {
		o.set_use_pseudo_ops(Value);
		return true;
	}
	false
}

// Show the original value after the symbol name
//
// Default | Value | Example
// --------|-------|--------
// _ | `true` | `mov eax,[ myfield ( 12345678 ) ]`
// 👍 | `false` | `mov eax,[ myfield ]`
#[no_mangle]
pub unsafe extern "C" fn Formatter_GetShowSymbolAddress(Formatter: *mut u8, FormatterType: u8) -> bool {
	#[cfg(any(feature = "gas", feature = "intel", feature = "masm", feature = "nasm"))]
	if let Some(o) = options(Formatter, FormatterType) {
		return o.show_symbol_address();
	}
	#[cfg(feature = "fast_fmt")]
	if let Some(o) = fast_options(Formatter, FormatterType) {
		return o.show_symbol_address();
	}
	false
}

// Show the original value after the symbol name
//
// Default | Value | Example
// --------|-------|--------
// _ | `true` | `mov eax,[ myfield ( 12345678 ) ]`
// 👍 | `false` | `mov eax,[ myfield ]`
//
// # Arguments
//
// * `value`: New value
#[no_mangle]
pub unsafe extern "C" fn Formatter_SetShowSymbolAddress(Formatter: *mut u8, FormatterType: u8, Value: bool) -> bool {
	#[cfg(any(feature = "gas", feature = "intel", feature = "masm", feature = "nasm"))]
	if let Some(o) = options(Formatter, FormatterType) {
		o.set_show_symbol_address(Value);
		return true;
	}
	#[cfg(feature = "fast_fmt")]
	if let Some(o) = fast_options(Formatter, FormatterType) {
		o.set_show_symbol_address(Value);
		return true;
	}
	false
}

// Use `st( 0 )` instead of `st` if `st` can be used. Ignored by the nasm formatter.
//
// Default | Value | Example
// --------|-------|--------
// _ | `true` | `fadd st( 0 ),st( 3 )`
// 👍 | `false` | `fadd st,st( 3 )`
#[cfg(any(feature = "gas", feature = "intel", feature = "masm", feature = "nasm"))]
#[no_mangle]
pub unsafe extern "C" fn Formatter_GetPreferST0(Formatter: *mut u8, FormatterType: u8) -> bool {
	options(Formatter, FormatterType).is_some_and(|o| o.prefer_st0())
}

// Use `st( 0 )` instead of `st` if `st` can be used. Ignored by the nasm formatter.
//
// Default | Value | Example
// --------|-------|--------
// _ | `true` | `fadd st( 0 ),st( 3 )`
// 👍 | `false` | `fadd st,st( 3 )`
//
// # Arguments
// * `value`: New value
#[cfg(any(feature = "gas", feature = "intel", feature = "masm", feature = "nasm"))]
#[no_mangle]
pub unsafe extern "C" fn Formatter_SetPreferST0(Formatter: *mut u8, FormatterType: u8, Value: bool) -> bool {
	let Some(o) = options(Formatter, FormatterType) else {
		return false;
	};
	o.set_prefer_st0(Value);
	true
}

// Show useless prefixes. If it has useless prefixes, it could be data and not code.
//
// Default | Value | Example
// --------|-------|--------
// _ | `true` | `es rep add eax,ecx`
// 👍 | `false` | `add eax,ecx`
#[cfg(any(feature = "gas", feature = "intel", feature = "masm", feature = "nasm"))]
#[no_mangle]
pub unsafe extern "C" fn Formatter_GetShowUselessPrefixes(Formatter: *mut u8, FormatterType: u8) -> bool {
	options(Formatter, FormatterType).is_some_and(|o| o.show_useless_prefixes())
}

// Show useless prefixes. If it has useless prefixes, it could be data and not code.
//
// Default | Value | Example
// --------|-------|--------
// _ | `true` | `es rep add eax,ecx`
// 👍 | `false` | `add eax,ecx`
//
// # Arguments
// * `value`: New value
#[cfg(any(feature = "gas", feature = "intel", feature = "masm", feature = "nasm"))]
#[no_mangle]
pub unsafe extern "C" fn Formatter_SetShowUselessPrefixes(Formatter: *mut u8, FormatterType: u8, Value: bool) -> bool {
	let Some(o) = options(Formatter, FormatterType) else {
		return false;
	};
	o.set_show_useless_prefixes(Value);
	true
}

// Mnemonic condition code selector ( eg. `JB` / `JC` / `JNAE` )
//
// Default: `JB`, `CMOVB`, `SETB`
#[cfg(any(feature = "gas", feature = "intel", feature = "masm", feature = "nasm"))]
#[no_mangle]
pub unsafe extern "C" fn Formatter_GetCC_b(Formatter: *mut u8, FormatterType: u8) -> u32 {
	options(Formatter, FormatterType).map_or(0, |o| o.cc_b() as u32)
}

// Mnemonic condition code selector ( eg. `JB` / `JC` / `JNAE` )
//
// Default: `JB`, `CMOVB`, `SETB`
//
// # Arguments
// * `value`: New value
#[cfg(any(feature = "gas", feature = "intel", feature = "masm", feature = "nasm"))]
#[no_mangle]
pub unsafe extern "C" fn Formatter_SetCC_b(Formatter: *mut u8, FormatterType: u8, Value: u32 /*CC_b*/) -> bool {
	let Ok(enum_value) = CC_b::try_from(Value as usize) else {
		return false;
	};
	let Some(o) = options(Formatter, FormatterType) else {
		return false;
	};
	o.set_cc_b(enum_value);
	true
}

// Mnemonic condition code selector ( eg. `JAE` / `JNB` / `JNC` )
//
// Default: `JAE`, `CMOVAE`, `SETAE`
#[cfg(any(feature = "gas", feature = "intel", feature = "masm", feature = "nasm"))]
#[no_mangle]
pub unsafe extern "C" fn Formatter_GetCC_ae(Formatter: *mut u8, FormatterType: u8) -> u32 {
	options(Formatter, FormatterType).map_or(0, |o| o.cc_ae() as u32)
}

// Mnemonic condition code selector ( eg. `JAE` / `JNB` / `JNC` )
//
// Default: `JAE`, `CMOVAE`, `SETAE`
//
// # Arguments
// * `value`: New value
#[cfg(any(feature = "gas", feature = "intel", feature = "masm", feature = "nasm"))]
#[no_mangle]
pub unsafe extern "C" fn Formatter_SetCC_ae(Formatter: *mut u8, FormatterType: u8, Value: u32) -> bool {
	let Ok(enum_value) = CC_ae::try_from(Value as usize) else {
		return false;
	};
	let Some(o) = options(Formatter, FormatterType) else {
		return false;
	};
	o.set_cc_ae(enum_value);
	true
}

// Mnemonic condition code selector ( eg. `JE` / `JZ` )
//
// Default: `JE`, `CMOVE`, `SETE`, `LOOPE`, `REPE`
#[cfg(any(feature = "gas", feature = "intel", feature = "masm", feature = "nasm"))]
#[no_mangle]
pub unsafe extern "C" fn Formatter_GetCC_e(Formatter: *mut u8, FormatterType: u8) -> u32 {
	options(Formatter, FormatterType).map_or(0, |o| o.cc_e() as u32)
}

// Mnemonic condition code selector ( eg. `JE` / `JZ` )
//
// Default: `JE`, `CMOVE`, `SETE`, `LOOPE`, `REPE`
//
// # Arguments
// * `value`: New value
#[cfg(any(feature = "gas", feature = "intel", feature = "masm", feature = "nasm"))]
#[no_mangle]
pub unsafe extern "C" fn Formatter_SetCC_e(Formatter: *mut u8, FormatterType: u8, Value: u32) -> bool {
	let Ok(enum_value) = CC_e::try_from(Value as usize) else {
		return false;
	};
	let Some(o) = options(Formatter, FormatterType) else {
		return false;
	};
	o.set_cc_e(enum_value);
	true
}

// Mnemonic condition code selector ( eg. `JNE` / `JNZ` )
//
// Default: `JNE`, `CMOVNE`, `SETNE`, `LOOPNE`, `REPNE`
#[cfg(any(feature = "gas", feature = "intel", feature = "masm", feature = "nasm"))]
#[no_mangle]
pub unsafe extern "C" fn Formatter_GetCC_ne(Formatter: *mut u8, FormatterType: u8) -> u32 {
	options(Formatter, FormatterType).map_or(0, |o| o.cc_ne() as u32)
}

// Mnemonic condition code selector ( eg. `JNE` / `JNZ` )
//
// Default: `JNE`, `CMOVNE`, `SETNE`, `LOOPNE`, `REPNE`
//
// # Arguments
// * `value`: New value
#[cfg(any(feature = "gas", feature = "intel", feature = "masm", feature = "nasm"))]
#[no_mangle]
pub unsafe extern "C" fn Formatter_SetCC_ne(Formatter: *mut u8, FormatterType: u8, Value: u32) -> bool {
	let Ok(enum_value) = CC_ne::try_from(Value as usize) else {
		return false;
	};
	let Some(o) = options(Formatter, FormatterType) else {
		return false;
	};
	o.set_cc_ne(enum_value);
	true
}

// Mnemonic condition code selector ( eg. `JBE` / `JNA` )
//
// Default: `JBE`, `CMOVBE`, `SETBE`
#[cfg(any(feature = "gas", feature = "intel", feature = "masm", feature = "nasm"))]
#[no_mangle]
pub unsafe extern "C" fn Formatter_GetCC_be(Formatter: *mut u8, FormatterType: u8) -> u32 {
	options(Formatter, FormatterType).map_or(0, |o| o.cc_be() as u32)
}

// Mnemonic condition code selector ( eg. `JBE` / `JNA` )
//
// Default: `JBE`, `CMOVBE`, `SETBE`
//
// # Arguments
// * `value`: New value
#[cfg(any(feature = "gas", feature = "intel", feature = "masm", feature = "nasm"))]
#[no_mangle]
pub unsafe extern "C" fn Formatter_SetCC_be(Formatter: *mut u8, FormatterType: u8, Value: u32) -> bool {
	let Ok(enum_value) = CC_be::try_from(Value as usize) else {
		return false;
	};
	let Some(o) = options(Formatter, FormatterType) else {
		return false;
	};
	o.set_cc_be(enum_value);
	true
}

// Mnemonic condition code selector ( eg. `JA` / `JNBE` )
//
// Default: `JA`, `CMOVA`, `SETA`
#[cfg(any(feature = "gas", feature = "intel", feature = "masm", feature = "nasm"))]
#[no_mangle]
pub unsafe extern "C" fn Formatter_GetCC_a(Formatter: *mut u8, FormatterType: u8) -> u32 {
	options(Formatter, FormatterType).map_or(0, |o| o.cc_a() as u32)
}

// Mnemonic condition code selector ( eg. `JA` / `JNBE` )
//
// Default: `JA`, `CMOVA`, `SETA`
//
// # Arguments
// * `value`: New value
#[cfg(any(feature = "gas", feature = "intel", feature = "masm", feature = "nasm"))]
#[no_mangle]
pub unsafe extern "C" fn Formatter_SetCC_a(Formatter: *mut u8, FormatterType: u8, Value: u32) -> bool {
	let Ok(enum_value) = CC_a::try_from(Value as usize) else {
		return false;
	};
	let Some(o) = options(Formatter, FormatterType) else {
		return false;
	};
	o.set_cc_a(enum_value);
	true
}

// Mnemonic condition code selector ( eg. `JP` / `JPE` )
//
// Default: `JP`, `CMOVP`, `SETP`
#[cfg(any(feature = "gas", feature = "intel", feature = "masm", feature = "nasm"))]
#[no_mangle]
pub unsafe extern "C" fn Formatter_GetCC_p(Formatter: *mut u8, FormatterType: u8) -> u32 {
	options(Formatter, FormatterType).map_or(0, |o| o.cc_p() as u32)
}

// Mnemonic condition code selector ( eg. `JP` / `JPE` )
//
// Default: `JP`, `CMOVP`, `SETP`
//
// # Arguments
// * `value`: New value
#[cfg(any(feature = "gas", feature = "intel", feature = "masm", feature = "nasm"))]
#[no_mangle]
pub unsafe extern "C" fn Formatter_SetCC_p(Formatter: *mut u8, FormatterType: u8, Value: u32) -> bool {
	let Ok(enum_value) = CC_p::try_from(Value as usize) else {
		return false;
	};
	let Some(o) = options(Formatter, FormatterType) else {
		return false;
	};
	o.set_cc_p(enum_value);
	true
}

// Mnemonic condition code selector ( eg. `JNP` / `JPO` )
//
// Default: `JNP`, `CMOVNP`, `SETNP`
#[cfg(any(feature = "gas", feature = "intel", feature = "masm", feature = "nasm"))]
#[no_mangle]
pub unsafe extern "C" fn Formatter_GetCC_np(Formatter: *mut u8, FormatterType: u8) -> u32 {
	options(Formatter, FormatterType).map_or(0, |o| o.cc_np() as u32)
}

// Mnemonic condition code selector ( eg. `JNP` / `JPO` )
//
// Default: `JNP`, `CMOVNP`, `SETNP`
//
// # Arguments
// * `value`: New value
#[cfg(any(feature = "gas", feature = "intel", feature = "masm", feature = "nasm"))]
#[no_mangle]
pub unsafe extern "C" fn Formatter_SetCC_np(Formatter: *mut u8, FormatterType: u8, Value: u32) -> bool {
	let Ok(enum_value) = CC_np::try_from(Value as usize) else {
		return false;
	};
	let Some(o) = options(Formatter, FormatterType) else {
		return false;
	};
	o.set_cc_np(enum_value);
	true
}

// Mnemonic condition code selector ( eg. `JL` / `JNGE` )
//
// Default: `JL`, `CMOVL`, `SETL`
#[cfg(any(feature = "gas", feature = "intel", feature = "masm", feature = "nasm"))]
#[no_mangle]
pub unsafe extern "C" fn Formatter_GetCC_l(Formatter: *mut u8, FormatterType: u8) -> u32 {
	options(Formatter, FormatterType).map_or(0, |o| o.cc_l() as u32)
}

// Mnemonic condition code selector ( eg. `JL` / `JNGE` )
//
// Default: `JL`, `CMOVL`, `SETL`
//
// # Arguments
// * `value`: New value
#[cfg(any(feature = "gas", feature = "intel", feature = "masm", feature = "nasm"))]
#[no_mangle]
pub unsafe extern "C" fn Formatter_SetCC_l(Formatter: *mut u8, FormatterType: u8, Value: u32) -> bool {
	let Ok(enum_value) = CC_l::try_from(Value as usize) else {
		return false;
	};
	let Some(o) = options(Formatter, FormatterType) else {
		return false;
	};
	o.set_cc_l(enum_value);
	true
}

// Mnemonic condition code selector ( eg. `JGE` / `JNL` )
//
// Default: `JGE`, `CMOVGE`, `SETGE`
#[cfg(any(feature = "gas", feature = "intel", feature = "masm", feature = "nasm"))]
#[no_mangle]
pub unsafe extern "C" fn Formatter_GetCC_ge(Formatter: *mut u8, FormatterType: u8) -> u32 {
	options(Formatter, FormatterType).map_or(0, |o| o.cc_ge() as u32)
}

// Mnemonic condition code selector ( eg. `JGE` / `JNL` )
//
// Default: `JGE`, `CMOVGE`, `SETGE`
//
// # Arguments
// * `value`: New value
#[cfg(any(feature = "gas", feature = "intel", feature = "masm", feature = "nasm"))]
#[no_mangle]
pub unsafe extern "C" fn Formatter_SetCC_ge(Formatter: *mut u8, FormatterType: u8, Value: u32) -> bool {
	let Ok(enum_value) = CC_ge::try_from(Value as usize) else {
		return false;
	};
	let Some(o) = options(Formatter, FormatterType) else {
		return false;
	};
	o.set_cc_ge(enum_value);
	true
}

// Mnemonic condition code selector ( eg. `JLE` / `JNG` )
//
// Default: `JLE`, `CMOVLE`, `SETLE`
#[cfg(any(feature = "gas", feature = "intel", feature = "masm", feature = "nasm"))]
#[no_mangle]
pub unsafe extern "C" fn Formatter_GetCC_le(Formatter: *mut u8, FormatterType: u8) -> u32 {
	options(Formatter, FormatterType).map_or(0, |o| o.cc_le() as u32)
}

// Mnemonic condition code selector ( eg. `JLE` / `JNG` )
//
// Default: `JLE`, `CMOVLE`, `SETLE`
//
// # Arguments
// * `value`: New value
#[cfg(any(feature = "gas", feature = "intel", feature = "masm", feature = "nasm"))]
#[no_mangle]
pub unsafe extern "C" fn Formatter_SetCC_le(Formatter: *mut u8, FormatterType: u8, Value: u32) -> bool {
	let Ok(enum_value) = CC_le::try_from(Value as usize) else {
		return false;
	};
	let Some(o) = options(Formatter, FormatterType) else {
		return false;
	};
	o.set_cc_le(enum_value);
	true
}

// Mnemonic condition code selector ( eg. `JG` / `JNLE` )
//
// Default: `JG`, `CMOVG`, `SETG`
#[cfg(any(feature = "gas", feature = "intel", feature = "masm", feature = "nasm"))]
#[no_mangle]
pub unsafe extern "C" fn Formatter_GetCC_g(Formatter: *mut u8, FormatterType: u8) -> u32 {
	options(Formatter, FormatterType).map_or(0, |o| o.cc_g() as u32)
}

// Mnemonic condition code selector ( eg. `JG` / `JNLE` )
//
// Default: `JG`, `CMOVG`, `SETG`
//
// # Arguments
// * `value`: New value
#[cfg(any(feature = "gas", feature = "intel", feature = "masm", feature = "nasm"))]
#[no_mangle]
pub unsafe extern "C" fn Formatter_SetCC_g(Formatter: *mut u8, FormatterType: u8, Value: u32) -> bool {
	let Ok(enum_value) = CC_g::try_from(Value as usize) else {
		return false;
	};
	let Some(o) = options(Formatter, FormatterType) else {
		return false;
	};
	o.set_cc_g(enum_value);
	true
}
