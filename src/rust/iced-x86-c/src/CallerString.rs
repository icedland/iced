/*
	Iced (Dis)Assembler
	C-Compatible Exports

	TetzkatLipHoka 2022-2026
*/

//! Strings from the caller (C: `char*`, Delphi: `PAnsiChar`). Never `from_utf8_unchecked`: invalid UTF-8 in a `str` is UB.

use core::ffi::{c_char, CStr};

/// UTF-8 if the bytes are valid UTF-8, else every byte as Latin-1 (Delphi passes ANSI); `None` for NULL
pub(crate) unsafe fn caller_string(text: *const c_char) -> Option<String> {
	if text.is_null() {
		return None;
	}
	let bytes = CStr::from_ptr(text).to_bytes();
	Some(match core::str::from_utf8(bytes) {
		Ok(s) => s.to_owned(),
		Err(_) => bytes.iter().map(|&b| b as char).collect(),
	})
}

/// For options iced keeps as `&str` (borrowed from the caller): `None` for NULL or invalid UTF-8
pub(crate) unsafe fn caller_str<'a>(text: *const c_char) -> Option<&'a str> {
	if text.is_null() {
		return None;
	}
	core::str::from_utf8(CStr::from_ptr(text).to_bytes()).ok()
}
