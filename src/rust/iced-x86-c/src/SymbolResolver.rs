/*
	Iced (Dis)Assembler
	C-Compatible Exports

	TetzkatLipHoka 2022-2026
*/

use iced_x86_rust::{Instruction, SymbolResolver, SymbolResult};
use libc::c_char;

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
// Callbacks

// Tries to resolve a symbol
//
// # Arguments
// - `instruction`: Instruction
// - `operand`: Operand number, 0-based. This is a formatter operand and isn't necessarily the same as an instruction operand.
// - `instruction_operand`: Instruction operand number, 0-based, or `None` if it's an operand created by the formatter.
// - `address`: Address
// - `address_size`: Size of `address` in bytes ( eg. 1, 2, 4 or 8 )
pub type TSymbolResolverCallback = Option<
	unsafe extern "C" fn(
		Instruction: *const Instruction,
		Operand: u32,
		InstructionOperand: u32,
		Address: u64,
		Size: u32,
		UserData: *mut core::ffi::c_void,
	) -> *const c_char,
>;

pub(crate) struct TSymbolResolver {
	//map: HashMap<u64, String>,
	pub(crate) userData: *mut core::ffi::c_void,
	pub(crate) callback: TSymbolResolverCallback,
}

impl SymbolResolver for TSymbolResolver {
	fn symbol(
		&mut self, Instruction: &Instruction, Operand: u32, InstructionOperand: Option<u32>, Address: u64, Size: u32,
	) -> Option<SymbolResult<'_>> {
		unsafe {
			if let Some(callback) = self.callback {
				//let value = callback( &mut u as *mut u32, &mut i as *mut i32 );// Var-Parameter-Sample

				let instructionoperand: u32 = InstructionOperand.unwrap_or(0xFFFF_FFFF);

				let value = callback(Instruction, Operand, instructionoperand, Address, Size, self.userData);
				let symbol_string = crate::CallerString::caller_string(value).unwrap_or_default();
				if !symbol_string.is_empty() {
					// The 'Address' arg is the address of the symbol and doesn't have to be identical
					// to the 'address' arg passed to symbol(). If it's different from the input
					// address, the formatter will add +N or -N, eg. '[ rax+symbol+123 ]'
					Some(SymbolResult::with_string(Address, symbol_string))
				} else {
					None
					/*
					if let Some( symbol_string ) = self.map.get( &addr ) {
						// The 'address' arg is the address of the symbol and doesn't have to be identical
						// to the 'address' arg passed to symbol(). If it's different from the input
						// address, the formatter will add +N or -N, eg. '[ rax+symbol+123 ]'
						return Some( SymbolResult::with_str( addr, symbol_string.as_str() ) )
						//Some( SymbolResult::with_str( Address, symbol_string.as_str() ) )
					}else {
						return None
					}
					*/
				}
			} else {
				None
				/*
				if let Some( symbol_string ) = self.map.get( &address ) {
					// The 'address' arg is the address of the symbol and doesn't have to be identical
					// to the 'address' arg passed to symbol(). If it's different from the input
					// address, the formatter will add +N or -N, eg. '[ rax+symbol+123 ]'
					return Some( SymbolResult::with_str( addr, symbol_string.as_str() ) )
					//return Some( SymbolResult::with_str( Address, symbol_string.as_str() ) )
				}else {
					return None
				}
				*/
			}
		}
	}
}
