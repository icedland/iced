// SPDX-License-Identifier: MIT
// Copyright (C) 2018-present iced project and contributors

//! Verifies that integers aren't truncated when they're passed to Lua. `lua_Integer` is only 32 bits
//! if it's Lua 5.1 or 5.2 and a 32-bit target. `build-rust --test-32bit` runs these tests.
//!
//! The Lua API functions are implemented here so no (32-bit) Lua lib is needed.

use loona::lua::Lua;
use loona::lua_api::{lua_Integer, lua_State};
use std::cell::Cell;
use std::ptr;

thread_local! {
	static PUSHED: Cell<Option<i64>> = const { Cell::new(None) };
}

#[no_mangle]
extern "C" fn lua_pushinteger(_state: lua_State, n: lua_Integer) {
	#[allow(clippy::unnecessary_cast)]
	PUSHED.with(|v| v.set(Some(n as i64)));
}

#[no_mangle]
extern "C" fn lua_pushnumber(_state: lua_State, n: f64) {
	PUSHED.with(|v| v.set(Some(n as i64)));
}

/// Returns the value `push` passed to Lua
fn pushed(push: impl FnOnce(&Lua<'_>)) -> i64 {
	let state: lua_State = ptr::NonNull::<u8>::dangling().as_ptr().cast();
	PUSHED.with(|v| v.set(None));
	// SAFETY: `state` is only passed to the functions above and they don't use it
	push(&unsafe { Lua::new(&state) });
	PUSHED.with(Cell::take).expect("Nothing was pushed")
}

// All values must be exactly representable as an f64
#[test]
fn push_ints() {
	unsafe {
		for v in [0, 1, i32::MAX as u32, 0x8000_0000, u32::MAX] {
			assert_eq!(pushed(|lua| lua.push_u32(v)), v as i64);
			assert_eq!(pushed(|lua| lua.push_usize(v as usize)), v as i64);
		}
		for v in [i32::MIN, -1, 0, 1, i32::MAX] {
			assert_eq!(pushed(|lua| lua.push_i32(v)), v as i64);
			assert_eq!(pushed(|lua| lua.push_isize(v as isize)), v as i64);
		}
		for v in [i64::MIN, -0x1_0000_0005, -0x8000_0001, -1, 0, 1, 0x8000_0000, 0x1_0000_0005, 0x1234_5678_9000] {
			assert_eq!(pushed(|lua| lua.push_i64(v)), v);
			assert_eq!(pushed(|lua| lua.push_u64(v as u64)), v);
		}
	}
}
