// SPDX-License-Identifier: MIT
// Copyright (C) 2018-present iced project and contributors

using System;
using System.Collections.Generic;
using System.Linq;
using Generator.Documentation.Rust;
using Generator.IO;

namespace Generator.Enums.Pascal {
	// Updates the enums and their pseudo-class records in src/Delphi/uIced.Types.pas.
	// The unit mirrors the Rust API (C exports in iced-x86-c), so Rust names and Rust docs are used.
	//
	// Regions in the unit (markers at column 0):
	//   // GENERATOR-BEGIN: <Enum>Enum         the enum type (flags: the constants)
	//   // GENERATOR-BEGIN: <Enum>Record       record header + operators + AsString, the record's 'end;' is hand written
	//   // GENERATOR-BEGIN: <Enum>RecordImpl   implementation of the above
	// Hand written members of a record (eg. TCode.Mnemonic) go after the region.
	//
	// Regions in src/Delphi/uIced.Imports.pas: AsStringImports (the <Field>_AsString vars), AsStringLoads (their GetProcAddress)
	// and the DLL side of <Field>_AsString: src/rust/iced-x86-c/src/EnumsAsString.rs (Cfg: its #[cfg(..)] in iced-x86-c, like iced gates the enum)
	[Generator(TargetLanguage.Pascal)]
	sealed class PascalEnumsGenerator : EnumsGenerator {
		sealed record Info(string TypeName, string Prefix, string? Field = null, bool UnderscoreIfLower = false, string? Cfg = null);

		readonly IdentifierConverter idConverter;
		readonly RustDocCommentWriter typeDocWriter;
		readonly RustDocCommentWriter valueDocWriter;
		readonly string filename;
		readonly string importsFilename;
		readonly List<(Info info, EnumType enumType)> asStringEnums = new();
		readonly Dictionary<TypeId, Info> infos;
		readonly HashSet<TypeId> done = new();

		// Full Pascal names the hand written unit used, kept so user code doesn't break
		static readonly Dictionary<(TypeId, string), string> renames = new() {
			{ (TypeIds.Code, "INVALID"), "INVALID_CODE" },
			{ (TypeIds.OpKind, "Register"), "okRegister_" },
			// The other lower case OpCodeOperandKind values have an '_' after the prefix
			{ (TypeIds.OpCodeOperandKind, "farbr2_2"), "ocokfarbr2_2" },
			{ (TypeIds.OpCodeOperandKind, "farbr4_2"), "ocokfarbr4_2" },
			{ (TypeIds.OpCodeOperandKind, "mem_offs"), "ocokmem_offs" },
			{ (TypeIds.OpCodeOperandKind, "mem"), "ocokmem" },
			{ (TypeIds.OpCodeOperandKind, "mem_mpx"), "ocokmem_mpx" },
		};

		public PascalEnumsGenerator(GeneratorContext generatorContext)
			: base(generatorContext.Types) {
			idConverter = RustIdentifierConverter.Create();
			typeDocWriter = new RustDocCommentWriter(idConverter, emptyLineComment: "  //", lineComment: "  // ");
			valueDocWriter = new RustDocCommentWriter(idConverter, emptyLineComment: "    //", lineComment: "    // ");
			filename = genTypes.Dirs.GetPascalFilename("uIced.Types.pas");
			importsFilename = genTypes.Dirs.GetPascalFilename("uIced.Imports.pas");
			infos = new() {
				{ TypeIds.DecoderError, new("TDecoderErrorType", "de", "DecoderError", Cfg: "feature = \"decoder\"") },
				{ TypeIds.DecoderOptions, new("TDecoderOptions", "do") },
				{ TypeIds.BlockEncoderOptions, new("TBlockEncoderOptions", "beo") },
				{ TypeIds.Code, new("TCodeType", "", "Code") },
				{ TypeIds.Mnemonic, new("TMnemonicType", "mn", "Mnemonic") },
				{ TypeIds.EncodingKind, new("TEncodingKindType", "", "EncodingKind", Cfg: "feature = \"decoder\"") },
				{ TypeIds.CpuidFeature, new("TCPUidFeatureType", "cif", "CPUidFeature", Cfg: "feature = \"instr_info\"") },
				{ TypeIds.FlowControl, new("TFlowControlType", "fc", "FlowControl", Cfg: "feature = \"instr_info\"") },
				{ TypeIds.ConditionCode, new("TConditionCodeType", "cc_", "ConditionCode", Cfg: "feature = \"instr_info\"") },
				{ TypeIds.TupleType, new("TTupleTypeType", "tt", "TupleType", Cfg: "feature = \"decoder\"") },
				{ TypeIds.OpCodeTableKind, new("TOpCodeTableKindType", "octk", "OpCodeTableKind", Cfg: "feature = \"op_code_info\"") },
				{ TypeIds.MandatoryPrefix, new("TMandatoryPrefixType", "mp", "MandatoryPrefix", Cfg: "feature = \"op_code_info\"") },
				{ TypeIds.OpCodeOperandKind, new("TOpCodeOperandKindType", "ocok", "OpCodeOperandKind", UnderscoreIfLower: true, Cfg: "feature = \"op_code_info\"") },
				{ TypeIds.MvexEHBit, new("TMvexEHBitType", "meb", "MvexEHBit", Cfg: "feature = \"mvex\"") },
				{ TypeIds.MvexTupleTypeLutKind, new("TMvexTupleTypeLutKindType", "ttlk", "MvexTupleTypeLutKind", Cfg: "feature = \"mvex\"") },
				{ TypeIds.MvexConvFn, new("TMvexConvFnType", "mcf", "MvexConvFn", Cfg: "feature = \"mvex\"") },
				{ TypeIds.MemorySize, new("TMemorySizeType", "ms", "MemorySize") },
				{ TypeIds.Register, new("TRegisterType", "", "Register") },
				{ TypeIds.OpKind, new("TOpKindType", "ok", "OpKind") },
				{ TypeIds.CodeSize, new("TCodeSizeType", "cs", "CodeSize") },
				{ TypeIds.RoundingControl, new("TRoundingControlType", "rc", "RoundingControl") },
				{ TypeIds.MvexRegMemConv, new("TMvexRegMemConvType", "mrmc", "MvexRegMemConv", Cfg: "feature = \"mvex\"") },
				{ TypeIds.NumberBase, new("TNumberBaseType", "nb", "NumberBase", Cfg: "any(feature = \"gas\", feature = \"intel\", feature = \"masm\", feature = \"nasm\")") },
				{ TypeIds.RelocKind, new("TRelocKind", "rk") },
				{ TypeIds.OpAccess, new("TOpAccessType", "oa", "OpAccess", Cfg: "feature = \"instr_info\"") },
				{ TypeIds.FormatterTextKind, new("TFormatterTextKindType", "ftk", "FormatterTextKind", Cfg: "feature = \"formatter\"") },
				{ TypeIds.RepPrefixKind, new("TRepPrefixKindType", "rpk", "RepPrefixKind", Cfg: "feature = \"instr_create\"") },
				{ TypeIds.MemorySizeOptions, new("TMemorySizeOptionsType", "mso", "MemorySizeOptions", Cfg: "feature = \"formatter\"") },
				{ TypeIds.CC_b, new("TCC_b", "") },
				{ TypeIds.CC_ae, new("TCC_ae", "") },
				{ TypeIds.CC_e, new("TCC_e", "") },
				{ TypeIds.CC_ne, new("TCC_ne", "") },
				{ TypeIds.CC_be, new("TCC_be", "") },
				{ TypeIds.CC_a, new("TCC_a", "") },
				{ TypeIds.CC_p, new("TCC_p", "") },
				{ TypeIds.CC_np, new("TCC_np", "") },
				{ TypeIds.CC_l, new("TCC_l", "") },
				{ TypeIds.CC_ge, new("TCC_ge", "") },
				{ TypeIds.CC_le, new("TCC_le", "") },
				{ TypeIds.CC_g, new("TCC_g", "") },
			};
		}

		public override void Generate(EnumType enumType) {
			if (!infos.TryGetValue(enumType.TypeId, out var info))
				return;
			done.Add(enumType.TypeId);
			Update(enumType.RawName + "Enum", writer => WriteEnum(writer, enumType, info));
			if (info.Field is not null) {
				asStringEnums.Add((info, enumType));
				Update(enumType.RawName + "Record", writer => WriteRecord(writer, enumType, info));
				Update(enumType.RawName + "RecordImpl", writer => WriteRecordImpl(writer, enumType, info));
			}
		}

		public override void GenerateEnd() {
			var missing = infos.Where(a => !done.Contains(a.Key)).Select(a => a.Value.TypeName).ToArray();
			if (missing.Length != 0)
				throw new InvalidOperationException($"Enums not generated: {string.Join(", ", missing)}");
			// Every record's AsString calls the DLL's <Field>_AsString
			new FileUpdater(TargetLanguage.Pascal, "AsStringImports", importsFilename).Generate(writer => {
				foreach (var (info, _) in asStringEnums)
					writer.WriteLine($"  {info.Field}_AsString : procedure( const {info.Field} : {info.TypeName}; Output: PAnsiChar; Size : NativeUInt ); cdecl = nil;");
			});
			new FileUpdater(TargetLanguage.Pascal, "AsStringLoads", importsFilename).Generate(writer => {
				foreach (var (info, _) in asStringEnums)
					writer.WriteLine($"  @{info.Field}_AsString := GetProcAddress( Handle, '{info.Field}_AsString' );");
			});
			WriteRustAsString();
		}

		// The exports behind the imports above. TryFrom: an invalid value from C/Delphi gives "", no transmute (UB)
		void WriteRustAsString() {
			var stream = FileUtils.OpenWrite(genTypes.Dirs.GetIcedCFilename("EnumsAsString.rs"));
			using var writer = new FileWriter(TargetLanguage.Rust, stream);
			writer.WriteFileHeader();
			writer.WriteLine("//! `<Enum>_AsString()`: the name of an enum value");
			writer.WriteLine();
			writer.WriteLine("#[allow(unused_imports)]");
			writer.WriteLine("use iced_x86_rust::*;");
			writer.WriteLine();
			writer.WriteLine("// Copies text zero terminated (and truncated) into Output[0..Size]");
			writer.WriteLine("unsafe fn write_str(text: &str, output: *mut u8, size: usize) {");
			using (writer.Indent()) {
				writer.WriteLine("if output.is_null() || size == 0 {");
				using (writer.Indent())
					writer.WriteLine("return;");
				writer.WriteLine("}");
				writer.WriteLine("let n = text.len().min(size - 1);");
				writer.WriteLine("let output = core::slice::from_raw_parts_mut(output, size);");
				writer.WriteLine("output[..n].copy_from_slice(&text.as_bytes()[..n]);");
				writer.WriteLine("output[n] = 0;");
			}
			writer.WriteLine("}");
			foreach (var (info, enumType) in asStringEnums) {
				var type = enumType.Name(idConverter);
				var name = info.Field!;
				writer.WriteLine();
				writer.WriteLine($"/// Name of a `{type}` value, \"\" if it's invalid");
				if (info.Cfg is not null)
					writer.WriteLine($"#[cfg({info.Cfg})]");
				writer.WriteLine("#[no_mangle]");
				writer.WriteLine($"pub unsafe extern \"C\" fn {name}_AsString({name}: {(IntType(enumType) == "Byte" ? "u8" : "u16")}, Output: *mut u8, Size: usize) {{");
				using (writer.Indent())
					writer.WriteLine($"write_str(&{type}::try_from({name} as usize).map(|v| format!(\"{{v:?}}\")).unwrap_or_default(), Output, Size);");
				writer.WriteLine("}");
			}
		}

		// ponytail: rereads the 1.6 MB unit per region (~80x), one pass over all regions if it ever gets slow
		void Update(string id, Action<FileWriter> write) => new FileUpdater(TargetLanguage.Pascal, id, filename).Generate(write);

		string ValueName(EnumType enumType, Info info, EnumValue value) {
			var name = enumType.IsFlags ? idConverter.Constant(value.RawName) : value.Name(idConverter);
			if (renames.TryGetValue((enumType.TypeId, name), out var renamed))
				return renamed;
			if (info.UnderscoreIfLower && char.IsLower(name[0]))
				return info.Prefix + "_" + name;
			return info.Prefix + name;
		}

		void WriteEnum(FileWriter writer, EnumType enumType, Info info) {
			typeDocWriter.WriteSummary(writer, enumType.Documentation.GetComment(TargetLanguage.Rust), enumType.RawName);
			var values = enumType.Values.Where(a => !a.DeprecatedInfo.IsDeprecatedAndRenamed).ToArray();
			if (enumType.IsFlags) {
				// Pascal enums can't be OR'd so flags are constants (the 'const' is hand written)
				foreach (var value in values) {
					valueDocWriter.WriteSummary(writer, value.Documentation.GetComment(TargetLanguage.Rust), enumType.RawName);
					writer.WriteLine($"    {ValueName(enumType, info, value)} = ${value.Value:X8};");
				}
				return;
			}
			writer.WriteLine($"  {info.TypeName} = (");
			for (int i = 0; i < values.Length; i++) {
				var value = values[i];
				valueDocWriter.WriteSummary(writer, value.Documentation.GetComment(TargetLanguage.Rust), enumType.RawName);
				var comma = i + 1 < values.Length ? "," : string.Empty;
				writer.WriteLine($"    {ValueName(enumType, info, value)} = {value.Value}{comma}");
			}
			writer.WriteLine("  );");
		}

		// Same size as the Delphi enum ({$Z1}) and the C export's integer
		static string IntType(EnumType enumType) => enumType.Values.Max(a => a.Value) <= byte.MaxValue ? "Byte" : "Word";

		static void WriteLines(FileWriter writer, string text) {
			foreach (var line in text.Split('\n'))
				writer.WriteLine(line.TrimEnd('\r'));
		}

		void WriteRecord(FileWriter writer, EnumType enumType, Info info) {
			var (t, e, p, i) = ("T" + info.Field, info.TypeName, "A" + info.Field, IntType(enumType));
			const string inl = " {$IF CompilerVersion >= 23}inline;{$IFEND}";
			writer.WriteLine($"  {t} = {{$IFDEF UNICODE}}packed record{{$ELSE}}object{{$ENDIF}}");
			writer.WriteLine($"    {info.Field} : {e};");
			writer.WriteLine("    {$IFDEF UNICODE}");
			foreach (var op in new[] { "Equal", "NotEqual", "In", "GreaterThan", "GreaterThanOrEqual", "LessThan", "LessThanOrEqual" }) {
				if (op == "In") {
					writer.WriteLine($"    class operator In( const self : {t}; const {p} : array of {e} ) : Boolean;");
					continue;
				}
				writer.WriteLine($"    class operator {op}( const self, {p} : {t} ) : Boolean;{inl}");
				writer.WriteLine($"    class operator {op}( const self : {t}; const {p} : {e} ) : Boolean;{inl}");
			}
			writer.WriteLine($"    class operator Implicit( const {p} : {t} ) : String;{inl}");
			writer.WriteLine($"    class operator Implicit( const {p} : {t} ) : {i};{inl}");
			writer.WriteLine($"    class operator Implicit( const {p} : {i} ) : {t};{inl}");
			writer.WriteLine($"    class operator Implicit( const {p} : {t} ) : {e};{inl}");
			writer.WriteLine($"    class operator Implicit( const {p} : {e} ) : {t};{inl}");
			writer.WriteLine("    {$ENDIF UNICODE}");
			writer.WriteLine(string.Empty);
			writer.WriteLine($"    function AsString : String;{inl}");
		}

		void WriteRecordImpl(FileWriter writer, EnumType enumType, Info info) {
			var (t, e, p, i, f) = ("T" + info.Field, info.TypeName, "A" + info.Field, IntType(enumType), info.Field);
			writer.WriteLine("{$IFDEF UNICODE}");
			foreach (var (op, sym) in new[] { ("Equal", "="), ("NotEqual", "<>"), ("In", ""), ("GreaterThan", ">"), ("GreaterThanOrEqual", ">="), ("LessThan", "<"), ("LessThanOrEqual", "<=") }) {
				if (op == "In") {
					WriteLines(writer, $$"""
						class operator {{t}}.In( const self : {{t}}; const {{p}} : array of {{e}} ) : Boolean;
						var
						  i : Integer;
						begin
						  result := False;
						  for i := Low( {{p}} ) to High( {{p}} ) do
						    begin
						    if ( self.{{f}} = {{p}}[ i ] ) then
						      begin
						      result := True;
						      Break;
						      end;
						    end;
						end;

						""");
					continue;
				}
				WriteLines(writer, $$"""
					class operator {{t}}.{{op}}( const self, {{p}} : {{t}} ) : Boolean;
					begin
					  Result := ( self.{{f}} {{sym}} {{p}}.{{f}} );
					end;

					class operator {{t}}.{{op}}( const self : {{t}}; const {{p}} : {{e}} ) : Boolean;
					begin
					  Result := ( self.{{f}} {{sym}} {{p}} );
					end;

					""");
			}
			WriteLines(writer, $$"""
				class operator {{t}}.Implicit( const {{p}} : {{t}} ) : String;
				var
				  tOutput : Array [ 0..255 ] of AnsiChar;
				begin
				  FillChar( tOutput[ 0 ], Length( tOutput ), 0 );
				  {{f}}_AsString( {{p}}.{{f}}, @tOutput[ 0 ], Length( tOutput ) );
				  result := String( tOutput );
				end;

				class operator {{t}}.Implicit( const {{p}} : {{t}} ) : {{i}};
				begin
				  result := {{i}}( {{p}}.{{f}} );
				end;

				class operator {{t}}.Implicit( const {{p}} : {{i}} ) : {{t}};
				begin
				  result.{{f}} := {{e}}( {{p}} );
				end;

				class operator {{t}}.Implicit( const {{p}} : {{t}} ) : {{e}};
				begin
				  result := {{p}}.{{f}};
				end;

				class operator {{t}}.Implicit( const {{p}} : {{e}} ) : {{t}};
				begin
				  result.{{f}} := {{p}};
				end;
				{$ENDIF UNICODE}

				function {{t}}.AsString : String;
				var
				  tOutput : Array [ 0..255 ] of AnsiChar;
				begin
				  FillChar( tOutput[ 0 ], Length( tOutput ), 0 );
				  {{f}}_AsString( self.{{f}}, @tOutput[ 0 ], Length( tOutput ) );
				  result := String( tOutput );
				end;
				""");
		}
	}
}
