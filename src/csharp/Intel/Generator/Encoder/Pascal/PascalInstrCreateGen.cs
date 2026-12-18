// SPDX-License-Identifier: MIT
// Copyright (C) 2018-present iced project and contributors

using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Text.RegularExpressions;
using Generator.Enums;
using Generator.IO;

namespace Generator.Encoder.Pascal {
	// The create methods of the C/Delphi binding:
	//	rust/iced-x86-c/src/InstructionWith.rs	the Instruction_With* exports
	//	Delphi/uIced.Imports.pas				their imports
	//	Delphi/uIced.Types.pas					TInstruction.With*(), TInstruction.From*() and Instruction_With*_()
	[Generator(TargetLanguage.Pascal)]
	sealed class PascalInstrCreateGen {
		readonly GenTypes genTypes;

		public PascalInstrCreateGen(GeneratorContext generatorContext) => genTypes = generatorContext.Types;

		// typedN: number of operands of a Instruction::withN() method, -1 if it's another method
		// tail: the name after "With"/"From": "1".."5" (typed) or "_Branch", "_Rep_outsb", "_Declare_Byte" (overloaded by count)
		sealed record Export(string Name, string Tail, int TypedN, bool IsDeclare, string RustCall, bool CanFail, string Doc, List<MethodArg> Args);

		public void Generate() {
			var exports = new Collector(genTypes).Collect();
			if (exports.Select(e => e.Name).Distinct().Count() != exports.Count)
				throw new InvalidOperationException("Duplicate export name");
			WriteRust(exports);
			WritePascal(exports);
		}

		sealed class Collector : InstrCreateGen {
			readonly List<Export> exports = new();
			readonly IdentifierConverter rustIdConverter = RustIdentifierConverter.Create();

			public Collector(GenTypes genTypes) : base(genTypes) { }

			public List<Export> Collect() {
				using (var writer = new FileWriter(TargetLanguage.Pascal, new StringWriter()))
					Generate(writer);
				return exports;
			}

			protected override (TargetLanguage language, string id, string filename) GetFileInfo() => throw new InvalidOperationException();

			void Add(string name, string tail, int typedN, string rustCall, bool canFail, CreateMethod method, bool isDeclare = false) =>
				exports.Add(new Export(name, tail, typedN, isDeclare, rustCall, canFail, method.Docs[0], method.Args.ToList()));

			protected override void GenCreate(FileWriter writer, CreateMethod method, InstructionGroup group, int id) {
				int n = method.Args.Count - 1;
				var name = n == 0 ? "Instruction_With" : $"Instruction_With{n}" + string.Concat(method.Args.Skip(1).Select(a => a.Type switch {
					MethodArgType.Register => "_Register",
					// The only one with a short name, kept for compatibility
					MethodArgType.Memory => n == 1 ? "_Memory" : "_MemoryOperand",
					MethodArgType.Int32 => "_i32",
					MethodArgType.UInt32 => "_u32",
					MethodArgType.Int64 => "_i64",
					MethodArgType.UInt64 => "_u64",
					_ => throw new InvalidOperationException(),
				}));
				Add(name, n == 0 ? string.Empty : n.ToString(), n, Rust.InstrCreateGenImpl.GetRustOverloadedCreateName(method), canFail: n > 0, method);
			}

			protected override void GenCreateBranch(FileWriter writer, CreateMethod method) =>
				AddOther("Branch", Rust.RustInstrCreateGenNames.with_branch, method);
			protected override void GenCreateFarBranch(FileWriter writer, CreateMethod method) =>
				AddOther("Far_Branch", Rust.RustInstrCreateGenNames.with_far_branch, method);
			protected override void GenCreateXbegin(FileWriter writer, CreateMethod method) =>
				AddOther("xbegin", Rust.RustInstrCreateGenNames.with_xbegin, method);

			void AddOther(string suffix, string rustCall, CreateMethod method) =>
				Add("Instruction_With_" + suffix, "_" + suffix, -1, rustCall, canFail: true, method);

			// "RepeScasb" -> "Repe_scasb"
			void AddString(StringMethodKind kind, string methodBaseName, CreateMethod method) {
				var prefix = kind switch {
					StringMethodKind.Full => string.Empty,
					StringMethodKind.Rep => "Rep",
					StringMethodKind.Repe => "Repe",
					StringMethodKind.Repne => "Repne",
					_ => throw new InvalidOperationException(),
				};
				var mnemonic = methodBaseName[prefix.Length..].ToLowerInvariant();
				AddOther(prefix.Length == 0 ? mnemonic : prefix + "_" + mnemonic, rustIdConverter.Method("With" + methodBaseName), method);
			}

			protected override void GenCreateString_Reg_SegRSI(FileWriter writer, CreateMethod method, StringMethodKind kind, string methodBaseName, EnumValue code, EnumValue register) =>
				AddString(kind, methodBaseName, method);
			protected override void GenCreateString_Reg_ESRDI(FileWriter writer, CreateMethod method, StringMethodKind kind, string methodBaseName, EnumValue code, EnumValue register) =>
				AddString(kind, methodBaseName, method);
			protected override void GenCreateString_ESRDI_Reg(FileWriter writer, CreateMethod method, StringMethodKind kind, string methodBaseName, EnumValue code, EnumValue register) =>
				AddString(kind, methodBaseName, method);
			protected override void GenCreateString_SegRSI_ESRDI(FileWriter writer, CreateMethod method, StringMethodKind kind, string methodBaseName, EnumValue code) =>
				AddString(kind, methodBaseName, method);
			protected override void GenCreateString_ESRDI_SegRSI(FileWriter writer, CreateMethod method, StringMethodKind kind, string methodBaseName, EnumValue code) =>
				AddString(kind, methodBaseName, method);
			protected override void GenCreateMaskmov(FileWriter writer, CreateMethod method, string methodBaseName, EnumValue code) =>
				AddString(StringMethodKind.Full, methodBaseName, method);

			protected override void GenCreateDeclareData(FileWriter writer, CreateMethod method, DeclareDataKind kind) {
				var (pas, rust) = kind switch {
					DeclareDataKind.Byte => ("Byte", "byte"),
					DeclareDataKind.Word => ("Word", "word"),
					DeclareDataKind.Dword => ("DWord", "dword"),
					DeclareDataKind.Qword => ("QWord", "qword"),
					_ => throw new InvalidOperationException(),
				};
				int count = method.Args.Count;
				Add($"Instruction_With_Declare_{pas}_{count}", "_Declare_" + pas, -1, $"try_with_declare_{rust}_{count}", canFail: true, method, isDeclare: true);
			}

			// Delphi has its own array/pointer overloads, they call the exports above
			protected override void GenCreateDeclareDataArray(FileWriter writer, CreateMethod method, DeclareDataKind kind, ArrayType arrayType) { }
			protected override void GenCreateDeclareDataArrayLength(FileWriter writer, CreateMethod method, DeclareDataKind kind, ArrayType arrayType) { }
		}

		static string Doc(string doc) => Regex.Replace(doc, @"#\(\w:([^)]*)\)#", "$1");
		static string Pascal(string name) => char.ToUpperInvariant(name[0]) + name[1..];
		// The DLL takes the segment prefix of the string instructions as a u32, all other registers as a u8
		static bool IsU32Register(MethodArg arg) => arg.Type == MethodArgType.Register && arg.Name == "segmentPrefix";

		// ---------------------------------------------------------------- Rust

		void WriteRust(List<Export> exports) {
			var stream = FileUtils.OpenWrite(genTypes.Dirs.GetIcedCFilename("InstructionWith.rs"));
			using var writer = new FileWriter(TargetLanguage.Rust, stream);
			writer.WriteFileHeader();
			writer.WriteLine("//! `Instruction_With*()`: creates an instruction, `false` if an argument is invalid or `Instruction` is NULL");
			writer.WriteLine();
			writer.WriteLine("use crate::MemoryOperand::TMemoryOperand;");
			writer.WriteLine("use iced_x86_rust::{Code, IcedError, Instruction, MemoryOperand, Register, RepPrefixKind};");
			writer.WriteLine();
			writer.WriteLine("unsafe fn store(dst: *mut Instruction, instruction: Result<Instruction, IcedError>) -> bool {");
			writer.WriteLine("\tmatch (dst.as_mut(), instruction) {");
			writer.WriteLine("\t\t(Some(dst), Ok(instruction)) => {");
			writer.WriteLine("\t\t\t*dst = instruction;");
			writer.WriteLine("\t\t\ttrue");
			writer.WriteLine("\t\t}");
			writer.WriteLine("\t\t_ => false,");
			writer.WriteLine("\t}");
			writer.WriteLine("}");
			writer.WriteLine("fn to_code(value: u16) -> Option<Code> {");
			writer.WriteLine("\tCode::try_from(value as usize).ok()");
			writer.WriteLine("}");
			writer.WriteLine("fn to_register(value: usize) -> Option<Register> {");
			writer.WriteLine("\tRegister::try_from(value).ok()");
			writer.WriteLine("}");
			writer.WriteLine("fn to_rep_prefix_kind(value: u32) -> Option<RepPrefixKind> {");
			writer.WriteLine("\tRepPrefixKind::try_from(value as usize).ok()");
			writer.WriteLine("}");
			writer.WriteLine("unsafe fn to_memory(value: *const TMemoryOperand) -> Option<MemoryOperand> {");
			writer.WriteLine("\tvalue.as_ref()?.to_iced()");
			writer.WriteLine("}");
			foreach (var e in exports) {
				writer.WriteLine();
				writer.WriteLine($"/// {Doc(e.Doc)}");
				writer.WriteLine("#[no_mangle]");
				var args = string.Concat(e.Args.Select(a => $", {Pascal(a.Name)}: {RustType(a)}"));
				writer.WriteLine($"pub unsafe extern \"C\" fn {e.Name}(Instruction: *mut Instruction{args}) -> bool {{");
				using (writer.Indent()) {
					var checks = e.Args.Select(a => (a, conv: RustConversion(a))).Where(x => x.conv is not null).ToArray();
					if (checks.Length == 1)
						writer.WriteLine($"let Some({checks[0].a.Name.ToLowerInvariant()}) = {checks[0].conv} else {{ return false; }};");
					else if (checks.Length > 1) {
						var vars = string.Join(", ", checks.Select(x => $"Some({x.a.Name.ToLowerInvariant()})"));
						var convs = string.Join(", ", checks.Select(x => x.conv));
						writer.WriteLine($"let ({vars}) = ({convs}) else {{ return false; }};");
					}
					var call = $"Instruction::{e.RustCall}({string.Join(", ", e.Args.Select(a => RustConversion(a) is null ? Pascal(a.Name) : a.Name.ToLowerInvariant()))})";
					writer.WriteLine(e.CanFail ? $"store(Instruction, {call})" : $"store(Instruction, Ok({call}))");
				}
				writer.WriteLine("}");
			}
		}

		static string RustType(MethodArg arg) =>
			arg.Type switch {
				MethodArgType.Code => "u16",
				MethodArgType.Register => IsU32Register(arg) ? "u32" : "u8",
				MethodArgType.RepPrefixKind => "u32",
				MethodArgType.Memory => "*const TMemoryOperand",
				MethodArgType.UInt8 => "u8",
				MethodArgType.UInt16 => "u16",
				MethodArgType.Int32 => "i32",
				MethodArgType.UInt32 or MethodArgType.PreferredInt32 => "u32",
				MethodArgType.Int64 => "i64",
				MethodArgType.UInt64 => "u64",
				_ => throw new InvalidOperationException(),
			};

		static string? RustConversion(MethodArg arg) =>
			arg.Type switch {
				MethodArgType.Code => $"to_code({Pascal(arg.Name)})",
				MethodArgType.Register => $"to_register({Pascal(arg.Name)} as usize)",
				MethodArgType.RepPrefixKind => $"to_rep_prefix_kind({Pascal(arg.Name)})",
				MethodArgType.Memory => $"to_memory({Pascal(arg.Name)})",
				_ => null,
			};

		// ---------------------------------------------------------------- Delphi

		static string PasType(MethodArg arg) =>
			arg.Type switch {
				MethodArgType.Code => "TCodeType",
				MethodArgType.Register => IsU32Register(arg) ? "Cardinal" : "TRegisterType",
				MethodArgType.RepPrefixKind => "Cardinal",
				MethodArgType.Memory => "TMemoryOperand",
				MethodArgType.UInt8 => "Byte",
				MethodArgType.UInt16 => "Word",
				MethodArgType.Int32 => "Integer",
				MethodArgType.UInt32 or MethodArgType.PreferredInt32 => "Cardinal",
				MethodArgType.Int64 => "Int64",
				MethodArgType.UInt64 => "UInt64",
				_ => throw new InvalidOperationException(),
			};

		// prefix "A" for the TInstruction methods. "Register_" in the wrappers, "Register" is a directive
		static string PasArg(Export e, MethodArg arg, string prefix) {
			var name = Pascal(arg.Name);
			if (e.IsDeclare)
				return name;
			return prefix + (name == "Register" ? "Register_" : name);
		}

		static string PasParams(Export e, string prefix) => string.Join("; ", e.Args.Select(a => $"{PasArg(e, a, prefix)} : {PasType(a)}"));
		static string PasCallArgs(Export e, string self, string prefix) => string.Join(", ", e.Args.Select(a => PasArg(e, a, prefix)).Prepend(self));

		static string WithName(Export e) => e.TypedN == 0 ? "With_" : "With" + e.Tail;
		static string FromName(Export e) => "From" + e.Tail;
		static string GlobalName(Export e) => e.TypedN == 0 ? "Instruction_With_" : e.TypedN > 0 ? "Instruction_With" + e.Tail : "Instruction_With" + e.Tail + "_";

		void WritePascal(List<Export> exports) {
			var imports = genTypes.Dirs.GetPascalFilename("uIced.Imports.pas");
			var types = genTypes.Dirs.GetPascalFilename("uIced.Types.pas");
			// An overloaded name needs "overload". Declare_*: also overloaded by the hand written array/pointer methods
			var overloaded = exports.GroupBy(e => e.Tail).Where(g => g.Count() > 1 || g.First().IsDeclare).Select(g => g.Key).ToHashSet();
			string Overload(Export e) => overloaded.Contains(e.Tail) ? " overload;" : string.Empty;

			void Update(string filename, string id, Action<FileWriter, Export> write) =>
				new FileUpdater(TargetLanguage.Pascal, id, filename).Generate(writer => {
					string? doc = null;
					foreach (var e in exports) {
						if (Doc(e.Doc) != doc) {
							doc = Doc(e.Doc);
							writer.WriteLine($"// {doc}");
						}
						write(writer, e);
					}
				});

			Update(imports, "InstrCreateImports", (w, e) => {
				var args = string.Concat(e.Args.Select(a => $"; {(a.Type == MethodArgType.Memory ? "var " : string.Empty)}{PasArg(e, a, string.Empty).TrimEnd('_')} : {PasType(a)}"));
				w.WriteLine($"  {e.Name} : function( var Instruction : TInstruction{args} ) : Boolean; cdecl = nil;");
			});
			Update(imports, "InstrCreateLoads", (w, e) =>
				w.WriteLine($"  @{e.Name} := GetProcAddress( Handle, '{e.Name}' );"));

			Update(types, "InstrCreateWith", (w, e) =>
				w.WriteLine($"    class function  {WithName(e)}( {PasParams(e, "A")} ) : TInstruction;{Overload(e)} {{$IF CompilerVersion >= 23}}inline; static;{{$IFEND}}"));
			Update(types, "InstrCreateFrom", (w, e) =>
				w.WriteLine($"    constructor {FromName(e)}( {PasParams(e, "A")} );{Overload(e)}"));
			Update(types, "InstrCreateGlobal", (w, e) =>
				w.WriteLine($"function {GlobalName(e)}( {PasParams(e, string.Empty)} ) : TInstruction;{Overload(e)} {{$IF CompilerVersion >= 23}}inline;{{$IFEND}}"));

			Update(types, "InstrCreateWithImpl", (w, e) =>
				WriteBody(w, $"class function TInstruction.{WithName(e)}( {PasParams(e, "A")} ) : TInstruction;", e, "result", "A"));
			Update(types, "InstrCreateFromImpl", (w, e) =>
				WriteBody(w, $"constructor TInstruction.{FromName(e)}( {PasParams(e, "A")} );", e, "self", "A"));
			Update(types, "InstrCreateGlobalImpl", (w, e) =>
				WriteBody(w, $"function {GlobalName(e)}( {PasParams(e, string.Empty)} ) : TInstruction;{Overload(e)}", e, "result", string.Empty));
		}

		static void WriteBody(FileWriter w, string header, Export e, string self, string prefix) {
			w.WriteLine(header);
			w.WriteLine("begin");
			w.WriteLine($"  if NOT {e.Name}( {PasCallArgs(e, self, prefix)} ) then");
			w.WriteLine($"    FillChar( {self}, SizeOf( {self} ), 0 );");
			w.WriteLine("end;");
			w.WriteLine();
		}
	}
}
