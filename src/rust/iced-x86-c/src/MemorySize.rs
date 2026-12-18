/*
	Iced (Dis)Assembler
	C-Compatible Exports

	TetzkatLipHoka 2022-2026
*/

#[cfg(feature = "instr_create")]
use iced_x86_rust::MemorySize;
#[cfg(feature = "instr_create")]
use iced_x86_rust::MemorySizeInfo;

#[cfg(feature = "instr_create")]
#[no_mangle]
pub unsafe extern "C" fn MemorySize_Info(MemorySize: u8, Info: *mut MemorySizeInfo) {
	// FFI-Unsafe: MemorySize
	if Info.is_null() {
		return;
	}

	let Ok(memorySize) = MemorySize::try_from(MemorySize as usize) else {
		return;
	};
	let info = memorySize.info();
	*Info = *info;
}
