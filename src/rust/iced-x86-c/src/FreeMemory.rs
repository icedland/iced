/*
	Iced (Dis)Assembler
	C-Compatible Exports

	TetzkatLipHoka 2022-2026
*/

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
// Free Memory
#[no_mangle]
pub unsafe extern "C" fn IcedFreeMemory(Pointer: *mut u8) -> bool {
	if Pointer.is_null() {
		return false;
	}

	crate::Handles::free_handle(Pointer) // frees it as its real type
}
