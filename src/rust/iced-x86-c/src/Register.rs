/*
	Iced (Dis)Assembler
	C-Compatible Exports

	TetzkatLipHoka 2022-2026
*/

#[cfg(feature = "instr_info")]
use iced_x86_rust::Register;

#[cfg(feature = "instr_info")]
#[no_mangle]
pub unsafe extern "C" fn Register_Base(Register: u8) -> u8 {
	// FFI-Unsafe: Register
	let Ok(register) = Register::try_from(Register as usize) else {
		return 0;
	};
	register.base() as u8
}

#[cfg(feature = "instr_info")]
#[no_mangle]
pub unsafe extern "C" fn Register_Number(Register: u8) -> usize {
	// FFI-Unsafe: Register
	let Ok(register) = Register::try_from(Register as usize) else {
		return 0;
	};
	register.number()
}

#[cfg(feature = "instr_info")]
#[no_mangle]
pub unsafe extern "C" fn Register_FullRegister(Register: u8) -> u8 {
	// FFI-Unsafe: Register
	let Ok(register) = Register::try_from(Register as usize) else {
		return 0;
	};
	register.full_register() as u8
}

#[cfg(feature = "instr_info")]
#[no_mangle]
pub unsafe extern "C" fn Register_FullRegister32(Register: u8) -> u8 {
	// FFI-Unsafe: Register
	let Ok(register) = Register::try_from(Register as usize) else {
		return 0;
	};
	register.full_register32() as u8
}

#[cfg(feature = "instr_info")]
#[no_mangle]
pub unsafe extern "C" fn Register_Size(Register: u8) -> usize {
	// FFI-Unsafe: Register
	let Ok(register) = Register::try_from(Register as usize) else {
		return 0;
	};
	register.size()
}
