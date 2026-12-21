iced-x86 for C
[![Latest version](https://img.shields.io/crates/v/iced-x86.svg)](https://crates.io/crates/iced-x86)
[![Documentation](https://docs.rs/iced-x86/badge.svg)](https://docs.rs/iced-x86)
![License](https://img.shields.io/crates/l/iced-x86.svg)

iced-x86 is a blazing fast and correct x86 (16/32/64-bit) instruction decoder, disassembler and assembler written in Rust.
These headers use it through a DLL (`src/rust/iced-x86-c`), the same one the [Delphi units](../Delphi/README.md) use.

- 👍 Supports all Intel and AMD instructions
- 👍 Correct: All instructions are tested and iced has been tested against other disassemblers/assemblers (xed, gas, objdump, masm, dumpbin, nasm, ndisasm) and fuzzed
- 👍 The formatter supports masm, nasm, gas (AT&T), Intel (XED) and there are many options to customize the output
- 👍 Small decoded instructions, only 40 bytes and the decoder doesn't allocate any memory
- 👍 The encoder can be used to re-encode decoded instructions at any address
- 👍 API to get instruction info, eg. read/written registers, memory and rflags bits; CPUID feature flag, control flow info, etc
- 👍 License: MIT

## Requirements

- Windows, x86 or x64
- C99 or C++ (`stdint.h`, `stdbool.h`). Tested with MSVC (`/W4 /WX`, as C and as C++)

## Files

| File | What | Written by |
|---|---|---|
| `Iced.h` | Functions and structs of the DLL | cbindgen, when `iced-x86-c` is built (`build.rs`) |
| `IcedEnums.h` | Enums and flags (`Code`, `Register`, `Mnemonic`, `OpKind`, ...) | iced's generator (`src/csharp/Intel/Generator`, `-l c`) |
| `Iced.def` | Exports, to create the import library | cbindgen, like `Iced.h` |

Don't edit them, they're overwritten.

## Build

The DLL (needs `rustup target add i686-pc-windows-msvc` for x86):

```bat
cd src\rust\iced-x86-c
cargo build --release
cargo build --release --target i686-pc-windows-msvc
```

`_Build.bat` in that folder does the same and copies the DLLs as they're distributed: `target\dist\Iced.dll` (x86) and `target\dist\Iced64.dll` (x64).

The import library for your program:

```bat
lib /def:Iced.def /name:Iced.dll /machine:x86 /out:Iced.lib
lib /def:Iced.def /name:Iced64.dll /machine:x64 /out:Iced64.lib
```

## Usage

```c
#include "Iced.h"
```

- Objects (`Decoder`, the formatters, `Encoder`, ...) are created with `*_Create()` and freed with `IcedFreeMemory()`
- Functions that return `bool` return `false` if an argument is invalid (eg. a `Code` or `Register` value out of range, a NULL pointer) or iced reports an error. Nothing is written then
- Enum values are passed as integers, eg. `uint16_t Code`, `uint8_t Register`. Use the constants from `IcedEnums.h`, eg. `Code_Mov_r64_rm64`, `Register_RAX`
- `Instruction` is iced's 40-byte struct, it can be copied
- Strings passed to the DLL are UTF-8. Text that isn't valid UTF-8 is read as Latin-1 (ANSI)
- Text returned by the DLL is zero terminated. `*_Format()` returns a pointer into the formatter, valid until the next call. `*_AsString()` copies into your buffer, truncated if needed
- Callbacks get back the `void *UserData` that you passed when creating the object

### Example: decode and format

```c
Instruction instruction;
Decoder *decoder = Decoder_Create(64, code, sizeof(code), 0x00007FFAC46ACDA4ULL, DecoderOptions_NONE);
struct TNasmFormatter *formatter = NasmFormatter_Create(NULL, NULL, NULL);
Formatter_SetFirstOperandCharIndex((uint8_t *)formatter, TFormatterType_Nasm, 10);

while (Decoder_CanDecode(decoder)) {
  const uint8_t *text;
  size_t text_len;
  Decoder_Decode(decoder, &instruction);
  NasmFormatter_Format(formatter, &instruction, &text, &text_len);
  printf("%016llX %s\n", (unsigned long long)(instruction.next_rip - instruction.len), (const char *)text);
}

IcedFreeMemory((uint8_t *)formatter);
IcedFreeMemory((uint8_t *)decoder);
```

## Samples

C versions of the Delphi samples. Each one shows the output it produces in a comment at the top.

| Sample | Shows how to |
|---|---|
| [Disassemble](Samples/Disassemble/Disassemble.c) | decode and format instructions |
| [DisassembleFast](Samples/DisassembleFast/DisassembleFast.c) | disassemble fast with the specialized formatter and a callback |
| [DisassembleOldInstructions](Samples/DisassembleOldInstructions/DisassembleOldInstructions.c) | decode old/removed instructions (MPX, Cyrix, ...), they need decoder options |
| [FormatterOutput](Samples/FormatterOutput/FormatterOutput.c) | format through a callback that gets each piece of text with its kind, eg. to colorize it |
| [SymbolResolver](Samples/SymbolResolver/SymbolResolver.c) | show symbols instead of addresses |
| [GetInstructionInfo](Samples/GetInstructionInfo/GetInstructionInfo.c) | get instruction info, eg. read/written registers and memory, flow control, RFLAGS |
| [VirtualAddress](Samples/VirtualAddress/VirtualAddress.c) | get the virtual address of a memory operand |
| [HookCode](Samples/HookCode/HookCode.c) | move code in memory, eg. to hook a function |
| [CreateAndEncode](Samples/CreateAndEncode/CreateAndEncode.c) | create instructions, encode them with the `BlockEncoder` and disassemble the result |

`_Build.bat` builds them with MSVC (Visual Studio is found with `vswhere`) for x86 and x64 into `Samples\Bin`, using the DLLs from `src\rust\iced-x86-c\target`.
CI (`build/build-c`) runs them and compares their output with the comment.
