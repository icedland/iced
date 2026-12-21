/*
	Iced (Dis)Assembler
	C-Compatible Exports

	TetzkatLipHoka 2022-2026
*/

use iced_x86_rust::{ConstantOffsets, Decoder, Instruction};
use std::{ptr::null_mut, slice};

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
// Decoder

// Creates a decoder
//
// # Errors
// Fails if `bitness` is not one of 16, 32, 64.
//
// # Arguments
// * `bitness`: 16, 32 or 64
// * `data`: Data to decode
// * `data`: ByteSize of `Data`
// * `options`: Decoder options, `0` or eg. `DecoderOptions::NO_INVALID_CHECK | DecoderOptions::AMD`
#[no_mangle]
pub extern "C" fn Decoder_Create(Bitness: u32, Data: *const u8, DataSize: usize, IP: u64, Options: u32) -> *mut Decoder<'static> {
	let data2 = unsafe { slice::from_raw_parts(Data, DataSize) };
	match Decoder::try_with_ip(Bitness, data2, IP, Options) {
		Ok(value) => crate::Handles::new_handle(value),
		Err(_e) => null_mut(),
	}
}

// Returns `true` if there's at least one more byte to decode. It doesn't verify that the
// next instruction is valid, it only checks if there's at least one more byte to read.
// See also [ `position()` ] and [ `max_position()` ]
//
// It's not required to call this method. If this method returns `false`, then [ `decode_out()` ]
// and [ `decode()` ] will return an instruction whose [ `code()` ] == [ `Code::INVALID` ].
#[no_mangle]
pub unsafe extern "C" fn Decoder_CanDecode(Decoder: *mut Decoder) -> bool {
	if Decoder.is_null() {
		return false;
	}
	let obj = &*Decoder;

	obj.can_decode()
}

// Gets the current `IP`/`EIP`/`RIP` value, see also [ `position()` ]
#[no_mangle]
pub unsafe extern "C" fn Decoder_GetIP(Decoder: *mut Decoder) -> u64 {
	if Decoder.is_null() {
		return 0;
	}
	let obj = &*Decoder;

	obj.ip()
}

// Sets the current `IP`/`EIP`/`RIP` value, see also [ `try_set_position()` ]
// This method only updates the IP value, it does not change the data position, use [ `try_set_position()` ] to change the position.
#[no_mangle]
pub unsafe extern "C" fn Decoder_SetIP(Decoder: *mut Decoder, Value: u64) -> bool {
	if Decoder.is_null() {
		return false;
	}
	let obj = &mut *Decoder;

	obj.set_ip(Value);

	true
}

// Gets the bitness ( 16, 32 or 64 )
#[no_mangle]
pub unsafe extern "C" fn Decoder_GetBitness(Decoder: *mut Decoder) -> u32 {
	if Decoder.is_null() {
		return 0;
	}
	let obj = &*Decoder;

	obj.bitness()
}

// Gets the max value that can be passed to [ `try_set_position()` ]. This is the size of the data that gets
// decoded to instructions and it's the length of the slice that was passed to the constructor.
#[no_mangle]
pub unsafe extern "C" fn Decoder_GetMaxPosition(Decoder: *mut Decoder) -> usize {
	if Decoder.is_null() {
		return 0;
	}
	let obj = &*Decoder;

	obj.max_position()
}

// Gets the current data position. This value is always <= [ `max_position()` ].
// When [ `position()` ] == [ `max_position()` ], it's not possible to decode more
// instructions and [ `can_decode()` ] returns `false`.
#[no_mangle]
pub unsafe extern "C" fn Decoder_GetPosition(Decoder: *mut Decoder) -> usize {
	if Decoder.is_null() {
		return 0;
	}
	let obj = &*Decoder;

	obj.position()
}

// Sets the current data position, which is the index into the data passed to the constructor.
// This value is always <= [ `max_position()` ]
#[no_mangle]
pub unsafe extern "C" fn Decoder_SetPosition(Decoder: *mut Decoder, Value: usize) -> bool {
	if Decoder.is_null() {
		return false;
	}
	let obj = &mut *Decoder;

	let value = obj.set_position(Value);

	value.is_ok()
}

// Gets the last decoder error. Unless you need to know the reason it failed,
// it's better to check [ `instruction.is_invalid()` ].
#[no_mangle]
pub unsafe extern "C" fn Decoder_GetLastError(Decoder: *mut Decoder) -> u8 {
	// FFI-Unsafe: TDecoderError
	if Decoder.is_null() {
		return 0; // TDecoderError::None;
	}
	let obj = &*Decoder;

	let value: u8/*TDecoderError*/ = obj.last_error() as u8;

	value
}

// Decodes and returns the next instruction, see also [ `decode_out( &mut Instruction )` ]
// which avoids copying the decoded instruction to the caller's return variable.
// See also [ `last_error()` ].
#[no_mangle]
pub unsafe extern "C" fn Decoder_Decode(Decoder: *mut Decoder, Instruction: *mut Instruction) {
	if Decoder.is_null() {
		return;
	}
	if Instruction.is_null() {
		return;
	}
	let obj = &mut *Decoder;

	obj.decode_out(Instruction.as_mut().unwrap());
}

pub type TDecoderCallback = Option<unsafe extern "C" fn(Instruction: *mut Instruction, Stop: *mut bool, UserData: *mut core::ffi::c_void)>;

#[cfg(feature = "formatter")]
pub type TDecoderFormatCallback =
	Option<unsafe extern "C" fn(Instruction: *mut Instruction, Output: *const u8, Size: usize, Stop: *mut bool, UserData: *mut core::ffi::c_void)>;

#[no_mangle]
pub unsafe extern "C" fn Decoder_DecodeToEnd(Decoder: *mut Decoder, Callback: TDecoderCallback, UserData: *mut core::ffi::c_void) {
	if Decoder.is_null() {
		return;
	}
	if Callback.is_none() {
		return;
	}
	let obj = &mut *Decoder;

	let mut Instruction: Instruction = Instruction::new();
	let mut Stop: bool = false;
	while obj.can_decode() && !Stop {
		obj.decode_out(&mut Instruction);
		Callback.unwrap()(&mut Instruction, &mut Stop, UserData);
	}
}

// Gets the offsets of the constants ( memory displacement and immediate ) in the decoded instruction.
// The caller can check if there are any relocations at those addresses.
//
// # Arguments
// * `instruction`: The latest instruction that was decoded by this decoder
#[no_mangle]
pub unsafe extern "C" fn Decoder_GetConstantOffsets(
	Decoder: *mut Decoder, Instruction: *mut Instruction, ConstantOffsets: *mut ConstantOffsets,
) -> bool {
	if Decoder.is_null() || Instruction.is_null() || ConstantOffsets.is_null() {
		return false;
	}
	let obj = &*Decoder;

	*ConstantOffsets = obj.get_constant_offsets(Instruction.as_mut().unwrap());

	true
}
