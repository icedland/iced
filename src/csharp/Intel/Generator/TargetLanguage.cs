// SPDX-License-Identifier: MIT
// Copyright (C) 2018-present iced project and contributors

namespace Generator {
	enum TargetLanguage {
		// Code that generates files (eg. text files) that is used by the other langs
		Other,
		CSharp,
		Rust,
		// Rust JavaScript bindings code
		RustJS,
		Python,
		Lua,
		Java,
		// Delphi/Free Pascal units (src/Delphi), mirrors the Rust API
		Pascal,
		// C header for the DLL (src/C), mirrors the Rust API
		C,
	}
}
