// SPDX-License-Identifier: MIT
// Copyright (C) 2018-present iced project and contributors

using System;
using System.Collections.Generic;
using System.Linq;
using Generator.Documentation.Rust;
using Generator.IO;

namespace Generator.Enums.C {
	// src/C/IcedEnums.h: the iced enums of the DLL API. Iced.h (cbindgen) passes them as uint8_t/uint16_t/uint32_t,
	// so these are only the constants: <Enum>_<RustName> (C enumerators share one namespace), flags as #defines.
	[Generator(TargetLanguage.C)]
	sealed class CEnumsGenerator : EnumsGenerator {
		readonly IdentifierConverter idConverter;
		readonly RustDocCommentWriter docWriter;
		readonly HashSet<TypeId> wanted;
		readonly List<EnumType> enums = new();

		public CEnumsGenerator(GeneratorContext generatorContext)
			: base(generatorContext.Types) {
			idConverter = RustIdentifierConverter.Create();
			docWriter = new RustDocCommentWriter(idConverter);
			// The enums of the Delphi units (PascalEnumsGenerator) and RflagsBits
			wanted = new() {
				TypeIds.DecoderError, TypeIds.DecoderOptions, TypeIds.BlockEncoderOptions, TypeIds.Code, TypeIds.Mnemonic,
				TypeIds.EncodingKind, TypeIds.CpuidFeature, TypeIds.FlowControl, TypeIds.ConditionCode, TypeIds.TupleType,
				TypeIds.OpCodeTableKind, TypeIds.MandatoryPrefix, TypeIds.OpCodeOperandKind, TypeIds.MvexEHBit,
				TypeIds.MvexTupleTypeLutKind, TypeIds.MvexConvFn, TypeIds.MemorySize, TypeIds.Register, TypeIds.OpKind,
				TypeIds.CodeSize, TypeIds.RoundingControl, TypeIds.MvexRegMemConv, TypeIds.NumberBase, TypeIds.RelocKind,
				TypeIds.OpAccess, TypeIds.FormatterTextKind, TypeIds.RepPrefixKind, TypeIds.MemorySizeOptions,
				TypeIds.CC_b, TypeIds.CC_ae, TypeIds.CC_e, TypeIds.CC_ne, TypeIds.CC_be, TypeIds.CC_a,
				TypeIds.CC_p, TypeIds.CC_np, TypeIds.CC_l, TypeIds.CC_ge, TypeIds.CC_le, TypeIds.CC_g,
				TypeIds.RflagsBits, // Instruction_RFlags*()
			};
		}

		public override void Generate(EnumType enumType) {
			if (wanted.Contains(enumType.TypeId))
				enums.Add(enumType);
		}

		public override void GenerateEnd() {
			if (enums.Count != wanted.Count)
				throw new InvalidOperationException("Not all enums were generated");
			using var writer = new FileWriter(TargetLanguage.C, FileUtils.OpenWrite(genTypes.Dirs.GetCFilename("IcedEnums.h")));
			writer.WriteFileHeader();
			writer.WriteLine("#ifndef ICED_ENUMS_H");
			writer.WriteLine("#define ICED_ENUMS_H");
			foreach (var enumType in enums) {
				writer.WriteLine();
				WriteEnum(writer, enumType);
			}
			writer.WriteLine();
			writer.WriteLine("#endif // ICED_ENUMS_H");
		}

		void WriteEnum(FileWriter writer, EnumType enumType) {
			docWriter.WriteSummary(writer, enumType.Documentation.GetComment(TargetLanguage.Rust), enumType.RawName);
			var values = enumType.Values.Where(a => !a.DeprecatedInfo.IsDeprecatedAndRenamed).ToArray();
			if (enumType.IsFlags) {
				// #define: a C enumerator must fit in an int
				foreach (var value in values) {
					docWriter.WriteSummary(writer, value.Documentation.GetComment(TargetLanguage.Rust), enumType.RawName);
					writer.WriteLine($"#define {enumType.RawName}_{idConverter.Constant(value.RawName)} 0x{value.Value:X8}u");
				}
				return;
			}
			writer.WriteLine($"enum {enumType.RawName} {{");
			using (writer.Indent()) {
				foreach (var value in values) {
					docWriter.WriteSummary(writer, value.Documentation.GetComment(TargetLanguage.Rust), enumType.RawName);
					writer.WriteLine($"{enumType.RawName}_{value.Name(idConverter)} = {value.Value},");
				}
			}
			writer.WriteLine("};");
		}
	}
}
