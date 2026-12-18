/*
	Iced (Dis)Assembler
	C-Compatible Exports

	TetzkatLipHoka 2022-2026
*/

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
// Handles: every object the DLL hands out (Decoder, Encoder, formatters, BlockEncoder results, ...) is
// registered with a function that frees it as its real type, so IcedFreeMemory( pointer ) runs the right
// destructor (formatter strings, BlockEncoder buffers) instead of freeing it as Box<u8>.
use std::collections::HashMap;
use std::sync::Mutex;

type FreeFn = unsafe fn(*mut u8);
static HANDLES: Mutex<Option<HashMap<usize, FreeFn>>> = Mutex::new(None);

unsafe fn drop_as<T>(Pointer: *mut u8) {
	drop(Box::from_raw(Pointer as *mut T));
}

pub(crate) fn new_handle<T>(value: T) -> *mut T {
	let pointer = Box::into_raw(Box::new(value));
	HANDLES.lock().unwrap_or_else(|e| e.into_inner()).get_or_insert_with(HashMap::new).insert(pointer as usize, drop_as::<T>);
	pointer
}

// false for null, unknown and already freed pointers
pub(crate) unsafe fn free_handle(Pointer: *mut u8) -> bool {
	let free = HANDLES.lock().unwrap_or_else(|e| e.into_inner()).as_mut().and_then(|m| m.remove(&(Pointer as usize)));
	match free {
		Some(free) => {
			free(Pointer);
			true
		}
		None => false,
	}
}

#[cfg(test)]
mod tests {
	use std::sync::atomic::{AtomicUsize, Ordering};
	static DROPPED: AtomicUsize = AtomicUsize::new(0);
	struct Probe(Vec<u8>);
	impl Drop for Probe {
		fn drop(&mut self) {
			DROPPED.fetch_add(self.0.len(), Ordering::SeqCst);
		}
	}

	#[test]
	fn frees_with_destructor_once() {
		let p = super::new_handle(Probe(vec![0; 7])) as *mut u8;
		unsafe {
			assert!(super::free_handle(p));
			assert_eq!(DROPPED.load(Ordering::SeqCst), 7); // destructor ran
			assert!(!super::free_handle(p)); // double free is refused
			assert!(!super::free_handle(0x1234 as *mut u8)); // unknown pointer is refused
		}
	}
}
