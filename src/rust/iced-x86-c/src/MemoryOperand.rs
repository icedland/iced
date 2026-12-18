/*
	Iced (Dis)Assembler
	C-Compatible Exports

	TetzkatLipHoka 2022-2026
*/

use iced_x86_rust::{MemoryOperand, Register};

#[repr(C)]
pub struct TMemoryOperand {
	/// Segment override or [`Register::None`]
	///
	/// [`Register::None`]: enum.Register.html#variant.None
	pub segment_prefix: u8, // FFI-Unsafe: Register

	/// Base register or [`Register::None`]
	///
	/// [`Register::None`]: enum.Register.html#variant.None
	pub base: u8, // FFI-Unsafe: Register

	/// Index register or [`Register::None`]
	///
	/// [`Register::None`]: enum.Register.html#variant.None
	pub index: u8, // FFI-Unsafe: Register

	/// Index register scale (1, 2, 4, or 8)
	pub scale: u32,

	/// Memory displacement
	pub displacement: i64,

	/// 0 (no displ), 1 (16/32/64-bit, but use 2/4/8 if it doesn't fit in a `i8`), 2 (16-bit), 4 (32-bit) or 8 (64-bit)
	pub displ_size: u32,

	/// `true` if it's broadcast memory (EVEX instructions)
	pub is_broadcast: bool,
}

impl TMemoryOperand {
	/// iced's `MemoryOperand`, `None` if a register is invalid
	pub(crate) fn to_iced(&self) -> Option<MemoryOperand> {
		Some(MemoryOperand {
			segment_prefix: Register::try_from(self.segment_prefix as usize).ok()?,
			base: Register::try_from(self.base as usize).ok()?,
			index: Register::try_from(self.index as usize).ok()?,
			scale: self.scale,
			displacement: self.displacement,
			displ_size: self.displ_size,
			is_broadcast: self.is_broadcast,
		})
	}
}
