/*
	Iced (Dis)Assembler
	C-Compatible Exports

	TetzkatLipHoka 2022-2026
*/

//#![allow( non_snake_case )]
//extern crate libc;

use iced_x86_rust::{FormatterOutput, FormatterTextKind};
use libc::c_char;
use std::ffi::CString;
use std::{ptr::null_mut, str};

// Formatter Output Callback
// Used by a [`Formatter`] to write all text. `String` also implements this trait.
//
// The only method that must be implemented is [`write()`], all other methods call it if they're not overridden.
pub type TFormatterOutputCallback =
	Option<unsafe extern "C" fn(Text: *const c_char, Kind: u8 /*FormatterTextKind*/, UserData: *mut core::ffi::c_void)>;

pub struct TFormatterOutput {
	pub(crate) userData: *mut core::ffi::c_void,
	pub(crate) callback: TFormatterOutputCallback,
}

impl FormatterOutput for TFormatterOutput {
	fn write(&mut self, text: &str, kind: FormatterTextKind) {
		let value = CString::new(text).unwrap();
		unsafe {
			self.callback.unwrap()(value.to_bytes().as_ptr() as *const i8, kind as u8, self.userData);
		}
	}
}

// Creates a formatter Output Callback
#[no_mangle]
pub extern "C" fn FormatterOutput_Create(Callback: TFormatterOutputCallback, UserData: *mut core::ffi::c_void) -> *mut TFormatterOutput {
	if Callback.is_none() {
		return null_mut();
	}

	crate::Handles::new_handle(TFormatterOutput { callback: Callback, userData: UserData })
}
