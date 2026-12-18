unit uIced.Types;

{
  Iced (Dis)Assembler

  TetzkatLipHoka 2022-2026
}

(*
  Callback Samples
  ---

function SymbolResolverCallback( const Instruction: TInstruction; Operand: Cardinal; InstructionOperand : Cardinal; Address: UInt64; Size: Cardinal; UserData : Pointer ) : PAnsiChar; cdecl;
begin
  result := '';
end;

procedure FormatterOptionsProviderCallback( const Instruction: TInstruction; Operand: Cardinal; InstructionOperand : Cardinal; var Options: TFormatterOperandOptions; var NumberOptions: TNumberFormattingOptions; UserData : Pointer ); cdecl;
begin
  NumberOptions.prefix                          := 0x;          // Number prefix or an empty string
  NumberOptions.suffix                          := '';          // Number suffix or an empty string
  NumberOptions.digit_separator                 := '';          // Digit separator or an empty string to not use a digit separator
  NumberOptions.digit_group_size                := 0;           // Size of a digit group or 0 to not use a digit separator
  NumberOptions.number_base                     := Hexadecimal; // Number base
  NumberOptions.uppercase_hex                   := True;        // Use uppercase hex digits
  NumberOptions.small_hex_numbers_in_decimal    := True;        // Small hex numbers (-9 .. 9) are shown in decimal
  NumberOptions.add_leading_zero_to_hex_numbers := False;       // Add a leading zero to hex numbers if there's no prefix and the number starts with hex digits `A-F`
  NumberOptions.leading_zeros                   := False;       // If `true`, add leading zeros to numbers, eg. `1h` vs `00000001h`
  NumberOptions.signed_number                   := False;       // If `true`, the number is signed, and if `false` it's an unsigned number
  NumberOptions.displacement_leading_zeros      := False;       // Add leading zeros to displacements
end;

procedure FormatterOutputCallback( Text : PAnsiChar; Kind : TFormatterTextKind; UserData : Pointer );
begin
  case Kind of
    ftkDirective,
    ftkKeyword         : FrmIced.redt1.SelAttributes.Color := clYellow;

    ftkPrefix,
    ftkMnemonic        : FrmIced.redt1.SelAttributes.Color := clRed;

    ftkRegister        : FrmIced.redt1.SelAttributes.Color := clAqua;
    ftkNumber          : FrmIced.redt1.SelAttributes.Color := clWebLightCyan;

//    ftkText            : FrmIced.redt1.SelAttributes.Color := ;
//    ftkOperator        : FrmIced.redt1.SelAttributes.Color := ;
//    ftkPunctuation     : FrmIced.redt1.SelAttributes.Color := ;
//
//    ftkDecorator       : FrmIced.redt1.SelAttributes.Color := ;
//    ftkSelectorValue   : FrmIced.redt1.SelAttributes.Color := ;
//    ftkLabelAddress    : FrmIced.redt1.SelAttributes.Color := ;
//    ftkFunctionAddress : FrmIced.redt1.SelAttributes.Color := ;
//    ftkData            : FrmIced.redt1.SelAttributes.Color := ;
//    ftkLabel           : FrmIced.redt1.SelAttributes.Color := ;
//    ftkFunction        : FrmIced.redt1.SelAttributes.Color := ;
  else
    FrmIced.redt1.SelAttributes.Color := clWindowText;
  end;

  FrmIced.redt1.SelText := Text;
end;

function VirtualAddressResolverCallback( Register: TRegister; Index : NativeUInt; Size : NativeUInt; var Address : UInt64; UserData : Pointer ) : boolean; cdecl;
begin
  result := True;
  {$IF CompilerVersion <= 20} // RangeCheck might cause Internal-Error C1118
    {$IFOPT R+}
      {$DEFINE RANGECHECK_REENABLE}
      {$RANGECHECKS OFF} // {$R-}
    {$ENDIF}
  {$IFEND CompilerVersion <= 20} 
  case Register of
    // The base address of ES, CS, SS and DS is always 0 in 64-bit mode
    ES, CS, SS, DS: Address := 0;

    RDI : Address := $10000000;
    R12 : Address := $000400000000;

//    AL    : Address := ;
//    CL    : Address := ;
//    DL    : Address := ;
//    BL    : Address := ;
//    AH    : Address := ;
//    CH    : Address := ;
//    DH    : Address := ;
//    BH    : Address := ;
//    SPL   : Address := ;
//    BPL   : Address := ;
//    SIL   : Address := ;
//    DIL   : Address := ;
//    R8L   : Address := ;
//    R9L   : Address := ;
//    R10L  : Address := ;
//    R11L  : Address := ;
//    R12L  : Address := ;
//    R13L  : Address := ;
//    R14L  : Address := ;
//    R15L  : Address := ;
//    AX    : Address := ;
//    CX    : Address := ;
//    DX    : Address := ;
//    BX    : Address := ;
//    SP    : Address := ;
//    BP    : Address := ;
//    SI    : Address := ;
//    DI    : Address := ;
//    R8W   : Address := ;
//    R9W   : Address := ;
//    R10W  : Address := ;
//    R11W  : Address := ;
//    R12W  : Address := ;
//    R13W  : Address := ;
//    R14W  : Address := ;
//    R15W  : Address := ;
//    EAX   : Address := ;
//    ECX   : Address := ;
//    EDX   : Address := ;
//    EBX   : Address := ;
//    ESP   : Address := ;
//    EBP   : Address := ;
//    ESI   : Address := ;
//    EDI   : Address := ;
//    R8D   : Address := ;
//    R9D   : Address := ;
//    R10D  : Address := ;
//    R11D  : Address := ;
//    R12D  : Address := ;
//    R13D  : Address := ;
//    R14D  : Address := ;
//    R15D  : Address := ;
//    RAX   : Address := ;
//    RCX   : Address := ;
//    RDX   : Address := ;
//    RBX   : Address := ;
//    RSP   : Address := ;
//    RBP   : Address := ;
//    RSI   : Address := ;
//    RDI   : Address := ;
//    R8    : Address := ;
//    R9    : Address := ;
//    R10   : Address := ;
//    R11   : Address := ;
//    R12   : Address := ;
//    R13   : Address := ;
//    R14   : Address := ;
//    R15   : Address := ;
//    EIP   : Address := ;
//    RIP   : Address := ;
//    FS    : Address := ;
//    GS    : Address := ;
//    XMM0  : Address := ;
//    XMM1  : Address := ;
//    XMM2  : Address := ;
//    XMM3  : Address := ;
//    XMM4  : Address := ;
//    XMM5  : Address := ;
//    XMM6  : Address := ;
//    XMM7  : Address := ;
//    XMM8  : Address := ;
//    XMM9  : Address := ;
//    XMM10 : Address := ;
//    XMM11 : Address := ;
//    XMM12 : Address := ;
//    XMM13 : Address := ;
//    XMM14 : Address := ;
//    XMM15 : Address := ;
//    XMM16 : Address := ;
//    XMM17 : Address := ;
//    XMM18 : Address := ;
//    XMM19 : Address := ;
//    XMM20 : Address := ;
//    XMM21 : Address := ;
//    XMM22 : Address := ;
//    XMM23 : Address := ;
//    XMM24 : Address := ;
//    XMM25 : Address := ;
//    XMM26 : Address := ;
//    XMM27 : Address := ;
//    XMM28 : Address := ;
//    XMM29 : Address := ;
//    XMM30 : Address := ;
//    XMM31 : Address := ;
//    YMM0  : Address := ;
//    YMM1  : Address := ;
//    YMM2  : Address := ;
//    YMM3  : Address := ;
//    YMM4  : Address := ;
//    YMM5  : Address := ;
//    YMM6  : Address := ;
//    YMM7  : Address := ;
//    YMM8  : Address := ;
//    YMM9  : Address := ;
//    YMM10 : Address := ;
//    YMM11 : Address := ;
//    YMM12 : Address := ;
//    YMM13 : Address := ;
//    YMM14 : Address := ;
//    YMM15 : Address := ;
//    YMM16 : Address := ;
//    YMM17 : Address := ;
//    YMM18 : Address := ;
//    YMM19 : Address := ;
//    YMM20 : Address := ;
//    YMM21 : Address := ;
//    YMM22 : Address := ;
//    YMM23 : Address := ;
//    YMM24 : Address := ;
//    YMM25 : Address := ;
//    YMM26 : Address := ;
//    YMM27 : Address := ;
//    YMM28 : Address := ;
//    YMM29 : Address := ;
//    YMM30 : Address := ;
//    YMM31 : Address := ;
//    ZMM0  : Address := ;
//    ZMM1  : Address := ;
//    ZMM2  : Address := ;
//    ZMM3  : Address := ;
//    ZMM4  : Address := ;
//    ZMM5  : Address := ;
//    ZMM6  : Address := ;
//    ZMM7  : Address := ;
//    ZMM8  : Address := ;
//    ZMM9  : Address := ;
//    ZMM10 : Address := ;
//    ZMM11 : Address := ;
//    ZMM12 : Address := ;
//    ZMM13 : Address := ;
//    ZMM14 : Address := ;
//    ZMM15 : Address := ;
//    ZMM16 : Address := ;
//    ZMM17 : Address := ;
//    ZMM18 : Address := ;
//    ZMM19 : Address := ;
//    ZMM20 : Address := ;
//    ZMM21 : Address := ;
//    ZMM22 : Address := ;
//    ZMM23 : Address := ;
//    ZMM24 : Address := ;
//    ZMM25 : Address := ;
//    ZMM26 : Address := ;
//    ZMM27 : Address := ;
//    ZMM28 : Address := ;
//    ZMM29 : Address := ;
//    ZMM30 : Address := ;
//    ZMM31 : Address := ;
//    K0    : Address := ;
//    K1    : Address := ;
//    K2    : Address := ;
//    K3    : Address := ;
//    K4    : Address := ;
//    K5    : Address := ;
//    K6    : Address := ;
//    K7    : Address := ;
//    BND0  : Address := ;
//    BND1  : Address := ;
//    BND2  : Address := ;
//    BND3  : Address := ;
//    CR0   : Address := ;
//    CR1   : Address := ;
//    CR2   : Address := ;
//    CR3   : Address := ;
//    CR4   : Address := ;
//    CR5   : Address := ;
//    CR6   : Address := ;
//    CR7   : Address := ;
//    CR8   : Address := ;
//    CR9   : Address := ;
//    CR10  : Address := ;
//    CR11  : Address := ;
//    CR12  : Address := ;
//    CR13  : Address := ;
//    CR14  : Address := ;
//    CR15  : Address := ;
//    DR0   : Address := ;
//    DR1   : Address := ;
//    DR2   : Address := ;
//    DR3   : Address := ;
//    DR4   : Address := ;
//    DR5   : Address := ;
//    DR6   : Address := ;
//    DR7   : Address := ;
//    DR8   : Address := ;
//    DR9   : Address := ;
//    DR10  : Address := ;
//    DR11  : Address := ;
//    DR12  : Address := ;
//    DR13  : Address := ;
//    DR14  : Address := ;
//    DR15  : Address := ;
//    ST0   : Address := ;
//    ST1   : Address := ;
//    ST2   : Address := ;
//    ST3   : Address := ;
//    ST4   : Address := ;
//    ST5   : Address := ;
//    ST6   : Address := ;
//    ST7   : Address := ;
//    MM0   : Address := ;
//    MM1   : Address := ;
//    MM2   : Address := ;
//    MM3   : Address := ;
//    MM4   : Address := ;
//    MM5   : Address := ;
//    MM6   : Address := ;
//    MM7   : Address := ;
//    TR0   : Address := ;
//    TR1   : Address := ;
//    TR2   : Address := ;
//    TR3   : Address := ;
//    TR4   : Address := ;
//    TR5   : Address := ;
//    TR6   : Address := ;
//    TR7   : Address := ;
//    TMM0  : Address := ;
//    TMM1  : Address := ;
//    TMM2  : Address := ;
//    TMM3  : Address := ;
//    TMM4  : Address := ;
//    TMM5  : Address := ;
//    TMM6  : Address := ;
//    TMM7  : Address := ;
  else
    result := False;
  end;
  {$IF CompilerVersion <= 20} // RangeCheck might cause Internal-Error C1118
    {$IFDEF RANGECHECK_REENABLE}
      {$RANGECHECKS ON} // {$R+}
      {$UNDEF RANGECHECK_REENABLE}
    {$ENDIF}
  {$IFEND CompilerVersion <= 20} 
end;
*)

interface

{$IF CompilerVersion >= 22}
  {$LEGACYIFEND ON}
  {$WARN DUPLICATE_CTOR_DTOR OFF}
{$ELSE}
  {$WARN UNSAFE_CODE OFF}
{$IFEND}
{$WARN UNSAFE_TYPE OFF}


{$IF CompilerVersion >= 22} // XE
uses
  System.Generics.Collections;
{$IFEND}

{$IF CompilerVersion < 23}
type
  NativeUInt = Cardinal;
//  NativeInt  = Integer;
  PNativeUInt = ^NativeUInt;
{$IFEND}

{$IF NOT Declared( PUInt64 )}
  PUInt64 = ^UInt64;
{$IFEND}

type
  TIcedBitness = (
    bt16 = 16,
    bt32 = 32,
    bt64 = 64
  );

  TIcedFormatterType = (
    ftMasm,
    ftNasm,
    ftGas,
    ftIntel,
    ftFast,
    ftSpecialized,
    ftCapstone // Masm with adapted Options
  );

  TIcedSpecializedFormatterOptions = {$IFDEF UNICODE}packed record{$ELSE}object{$ENDIF}
    ENABLE_SYMBOL_RESOLVER              : Boolean;
    ENABLE_DB_DW_DD_DQ                  : Boolean;
    verify_output_has_enough_bytes_left : Boolean;

    function Options : Byte;
  end;

const
  DEFAULT_FORMATTER = ftCapstone; // ftMasm;

type
// GENERATOR-BEGIN: DecoderErrorEnum
// GENERATOR-END: DecoderErrorEnum

// GENERATOR-BEGIN: DecoderErrorRecord
// GENERATOR-END: DecoderErrorRecord
  end;

const
// GENERATOR-BEGIN: DecoderOptionsEnum
// GENERATOR-END: DecoderOptionsEnum

// GENERATOR-BEGIN: BlockEncoderOptionsEnum
// GENERATOR-END: BlockEncoderOptionsEnum

type
// GENERATOR-BEGIN: CodeEnum
// GENERATOR-END: CodeEnum

// GENERATOR-BEGIN: MnemonicEnum
// GENERATOR-END: MnemonicEnum

// GENERATOR-BEGIN: MnemonicRecord
// GENERATOR-END: MnemonicRecord
  end;

// GENERATOR-BEGIN: EncodingKindEnum
// GENERATOR-END: EncodingKindEnum

// GENERATOR-BEGIN: EncodingKindRecord
// GENERATOR-END: EncodingKindRecord
  end;

type
// GENERATOR-BEGIN: CpuidFeatureEnum
// GENERATOR-END: CpuidFeatureEnum

// GENERATOR-BEGIN: CpuidFeatureRecord
// GENERATOR-END: CpuidFeatureRecord
  end;

const
  TCPUIDFeaturesMaxEntries = 5;
type
  TCPUIDFeaturesArray = packed record
    Entries : Array [ 0..TCPUIDFeaturesMaxEntries-1 ] of TCPUIDFeature;
    Count : Byte;
  end;

// GENERATOR-BEGIN: FlowControlEnum
// GENERATOR-END: FlowControlEnum

// GENERATOR-BEGIN: FlowControlRecord
// GENERATOR-END: FlowControlRecord
  end;

// GENERATOR-BEGIN: ConditionCodeEnum
// GENERATOR-END: ConditionCodeEnum

// GENERATOR-BEGIN: ConditionCodeRecord
// GENERATOR-END: ConditionCodeRecord
    function Name : String; {$IF CompilerVersion >= 23}inline;{$IFEND}
  end;

const
  TConditionCode_Name : Array [ 0..16 ] of String = (
    'None',
    'Overflow',
    'Not Overflow',
    'Below',
    'Above or Equal',
    'Equal',
    'Not Equal',
    'Below or Equak',
    'Above',
    'Signed (Negative)',
    'Not Signed (Not Negative)',
    'Parity',
    'Not Parity',
    'Less',
    'Greater or Equal',
    'Less or Equal',
    'Greater'
  );

type
// GENERATOR-BEGIN: TupleTypeEnum
// GENERATOR-END: TupleTypeEnum

// GENERATOR-BEGIN: TupleTypeRecord
// GENERATOR-END: TupleTypeRecord
  end;

// GENERATOR-BEGIN: OpCodeTableKindEnum
// GENERATOR-END: OpCodeTableKindEnum

// GENERATOR-BEGIN: OpCodeTableKindRecord
// GENERATOR-END: OpCodeTableKindRecord
  end;

type
// GENERATOR-BEGIN: MandatoryPrefixEnum
// GENERATOR-END: MandatoryPrefixEnum

// GENERATOR-BEGIN: MandatoryPrefixRecord
// GENERATOR-END: MandatoryPrefixRecord
  end;

// GENERATOR-BEGIN: OpCodeOperandKindEnum
// GENERATOR-END: OpCodeOperandKindEnum

// GENERATOR-BEGIN: OpCodeOperandKindRecord
// GENERATOR-END: OpCodeOperandKindRecord
  end;

// GENERATOR-BEGIN: MvexEHBitEnum
// GENERATOR-END: MvexEHBitEnum

// GENERATOR-BEGIN: MvexEHBitRecord
// GENERATOR-END: MvexEHBitRecord
  end;

// GENERATOR-BEGIN: MvexTupleTypeLutKindEnum
// GENERATOR-END: MvexTupleTypeLutKindEnum

// GENERATOR-BEGIN: MvexTupleTypeLutKindRecord
// GENERATOR-END: MvexTupleTypeLutKindRecord
  end;

// GENERATOR-BEGIN: MvexConvFnEnum
// GENERATOR-END: MvexConvFnEnum

// GENERATOR-BEGIN: MvexConvFnRecord
// GENERATOR-END: MvexConvFnRecord
  end;

// GENERATOR-BEGIN: MemorySizeEnum
// GENERATOR-END: MemorySizeEnum

	TMemorySizeInfo = {$IFDEF UNICODE}packed record{$ELSE}object{$ENDIF}
		size        : Word;
		ElementSize : Word;
		MemorySize  : TMemorySizeType;
		ElementType : TMemorySizeType;
		// Use flags if more booleans are needed
		IsSigned    : Boolean;
		IsBroadcast : Boolean;
    function ElementCount : Word;
    function IsPacked : Boolean;
	end;

// GENERATOR-BEGIN: MemorySizeRecord
// GENERATOR-END: MemorySizeRecord

    function Info : TMemorySizeInfo; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function Size : Word; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function ElementSize : Word; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function ElementType : TMemorySize; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function ElementTypeInfo : TMemorySizeInfo; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function IsSigned : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function IsPacked : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function ElementCount : NativeUInt; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function IsBroadcast : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
  end;

//const
//  OpCodeInfoCharCount = 30;
//type
  TOpCodeInfo = {$IFDEF UNICODE}packed record{$ELSE}object{$ENDIF}
//    op_code_string     : Array [ 0..OpCodeInfoCharCount-1 ] of AnsiChar;
//    instruction_string : Array [ 0..OpCodeInfoCharCount-1 ] of AnsiChar;
    code               : TCodeType;
    op_code            : Word;
    encoding           : TEncodingKind;
    operand_size       : Byte;
    address_size       : Byte;
    l                  : Byte;
    tuple_type         : TTupleType;
    table              : TOpCodeTableKind;
    mandatory_prefix   : TMandatoryPrefix;
    // Group index (0-7) or -1. If it's 0-7, it's stored in the `reg` field of the `modrm` byte.
    group_index        : ShortInt;
    // Group index (0-7) or -1. If it's 0-7, it's stored in the `rm` field of the `modrm` byte.
    rm_group_index     : ShortInt;
    op_kinds           : Array [ 0..4 ] of TOpCodeOperandKind; // IcedConstants::MAX_OP_COUNT = 5

    function  OpCodeString : String; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  InstructionString : String; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  Mnemonic : TMnemonic; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  Mode16 : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  Mode32 : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  Mode64 : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  IsAvailableInMode( Bitness : Cardinal ) : Boolean; overload; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  IsAvailableInMode( Bitness : TIcedBitness ) : Boolean; overload; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  IsInstruction : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  Fwait : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  W : Cardinal; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  IsLig : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  IsWig : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  IsWig32 : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  IsRmGroup : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  IsGroup : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  MvexEhBit : TMvexEHBit; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  MvexCanUseEvictionHint : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  MvexCanUseImmRoundingControl : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  MvexIgnoresOpMaskRegister : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  MvexNoSaeRc : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  MvexTupleTypeLutKind : TMvexTupleTypeLutKind; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  MvexConversionFunc : TMvexConvFn; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  MvexValidConversionFuncsMask : Byte; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  MvexValidSwizzleFuncsMask : Byte; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  MemorySize : TMemorySize; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  BroadcastMemorySize : TMemorySize; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  CanBroadcast : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  CanUseRoundingControl : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  CanSuppressAllExceptions : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  CanUseOpMaskRegister : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  RequireOpMaskRegister : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  CanUseZeroingMasking : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  CanUseLockPrefix : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  CanUseXacquirePrefix : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  CanUseXreleasePrefix : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  CanUseRepPrefix : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  CanUseRepnePrefix : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  CanUseBndPrefix : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  CanUseHintTakenPrefix : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  CanUseNotrackPrefix : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  IgnoresRoundingControl : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  AmdLockRegBit : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  DefaultOpSize64 : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  ForceOpSize64 : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  IntelForceOpSize64 : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  MustBeCpl0 : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  Cpl0 : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  Cpl1 : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  Cpl2 : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  Cpl3 : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  IsInputOutput : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  IsNop : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  IsReservedNop : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  IsSerializingIntel : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  IsSerializingAmd : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  MayRequireCpl0 : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  IsCetTracked : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  IsNonTemporal : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  IsFpuNoWait : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  IgnoresModBits : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  No66 : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  Nfx : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  RequiresUniqueRegNums : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  RequiresUniqueDestRegNum : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  IsPrivileged : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  IsSaveRestore : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  IsStackInstruction : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  IgnoresSegment : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  IsOpMaskReadWrite : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  RealMode : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  ProtectedMode : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  Virtual8086Mode : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  CompatibilityMode : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  LongMode : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  UseOutsideSmm : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  UseInSmm : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  UseOutsideEnclaveSgx : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  UseInEnclaveSgx1 : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  UseInEnclaveSgx2 : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  UseOutsideVmxOp : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  UseInVmxRootOp : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  UseInVmxNonRootOp : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  UseOutsideSeam : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  UseInSeam : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  TdxNonRootGenUd : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  TdxNonRootGenVe : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  TdxNonRootMayGenEx : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  IntelVMExit : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  IntelMayVMExit : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  IntelSmmVMExit : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  AmdVMExit : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  AmdMayVMExit : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  TsxAbort : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  TsxImplAbort : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  TsxMayAbort : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  IntelDecoder16 : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  IntelDecoder32 : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  IntelDecoder64 : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  AmdDecoder16 : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  AmdDecoder32 : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  AmdDecoder64 : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  DecoderOption : Cardinal; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  OpCodeLen : Cardinal; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  OPCount : Cardinal; {$IF CompilerVersion >= 23}inline;{$IFEND}
  end;

// GENERATOR-BEGIN: CodeRecord
// GENERATOR-END: CodeRecord

    function Mnemonic : TMnemonic;
    function OPCode : TOpCodeInfo;
    function Encoding : TEncodingKind;
    function CPUidFeature : TCPUIDFeaturesArray;
    function FlowControl : TFlowControl;
    function IsPrivileged : Boolean;
    function IsStackInstruction : Boolean;
    function IsSaveRestoreInstruction : Boolean;
    function IsJccShort : Boolean;
    function IsJmpShort : Boolean;
    function IsJmpShortOrNear : Boolean;
    function IsJmpNear : Boolean;
    function IsJmpFar : Boolean;
    function IsCallNear : Boolean;
    function IsCallFar : Boolean;
    function IsJmpNearIndirect : Boolean;
    function IsJmpFarIndirect : Boolean;
    function IsCallNearIndirect : Boolean;
    function IsCallFarIndirect : Boolean;
    function IsJkccShortOrNear : Boolean;
    function IsJkccNear : Boolean;
    function IsJkccShort : Boolean;
    function ConditionCode : TConditionCode;
    function IsStringInstruction : Boolean;
    function IsJcxShort : Boolean;
    function IsLoopCC : Boolean;
    function IsLoop : Boolean;

    function IsJccShortOrNear : Boolean;
    function NegateConditionCode : TCode;
    function AsShortBranch : TCode;
    function AsNearBranch : TCode;
    function IgnoresSegment : Boolean;
    function IgnoresIndex : Boolean;
    function IsTileStrideIndex : Boolean;
  end;

// GENERATOR-BEGIN: RegisterEnum
// GENERATOR-END: RegisterEnum

// GENERATOR-BEGIN: RegisterRecord
// GENERATOR-END: RegisterRecord

    function Base : TRegister;
    function Number : NativeUInt;
    function FullRegister : TRegister;
    function FullRegister32 : TRegister;
    function Size : NativeUInt;
    function IsSegmentRegister : Boolean;
    function IsGPR : Boolean;
    function IsGPR8 : Boolean;
    function IsGPR16 : Boolean;
    function IsGPR32 : Boolean;
    function IsGPR64 : Boolean;
    function IsXMM : Boolean;
    function IsYMM : Boolean;
    function IsZMM : Boolean;
    function IsVectorRegister : Boolean;
    function IsIP : Boolean;
    function IsK : Boolean;
    function IsCR : Boolean;
    function IsDR : Boolean;
    function IsTR : Boolean;
    function IsST : Boolean;
    function IsBND : Boolean;
    function IsMM : Boolean;
    function IsTMM : Boolean;
  end;

// GENERATOR-BEGIN: OpKindEnum
// GENERATOR-END: OpKindEnum

// GENERATOR-BEGIN: OpKindRecord
// GENERATOR-END: OpKindRecord
  end;

const
  OpKindsMaxEntries = 5;

type
  TOPKindsArray = packed record
    Entries : Array [ 0..OpKindsMaxEntries-1 ] of TOpKind;
    Count : Byte;
  end;

  TInstrScale = (
    Scale1 = 0,
    Scale2 = 1,
    Scale4 = 2,
    Scale8 = 3
  );

  TFpuStackIncrementInfo = packed record // 8 bytes like iced's FpuStackIncrementInfo (the DLL writes all 8)
    increment   : Integer;
    conditional : Boolean;
    writes_top  : Boolean;
    pad         : Array [ 0..1 ] of Byte;
  end;

  TMemoryOperand = {$IFDEF UNICODE}record{$ELSE}object{$ENDIF} // NOT packed: C layout of iced-x86-c TMemoryOperand (#[repr(C)])
    // Segment override or [`Register::None`]
    //
    // [`Register::None`]: enum.Register.html#variant.None
    segment_prefix: TRegister; // FFI-Unsafe: Register,

    // Base register or [`Register::None`]
    //
    // [`Register::None`]: enum.Register.html#variant.None
    base: TRegister; // FFI-Unsafe: Register,

    // Index register or [`Register::None`]
    //
    // [`Register::None`]: enum.Register.html#variant.None
    index: TRegister; // FFI-Unsafe: Register,

    // Index register scale (1, 2, 4, or 8)
    scale: Cardinal;

    // Memory displacement
    displacement: Int64;

    // 0 (no displ), 1 (16/32/64-bit, but use 2/4/8 if it doesn't fit in a `i8`), 2 (16-bit), 4 (32-bit) or 8 (64-bit)
    displ_size: Cardinal;

    // `true` if it's broadcast memory (EVEX instructions)
    is_broadcast: boolean;
    pad: Array [ 0..2 ] of Byte; // 24 bytes like the C struct, Delphi 7 objects get no tail padding

    // # Arguments
    // * `base`: Base register or [`Register::None`]
    // * `index`: Index register or [`Register::None`]
    // * `scale`: Index register scale (1, 2, 4, or 8)
    // * `displacement`: Memory displacement
    // * `displ_size`: 0 (no displ), 1 (16/32/64-bit, but use 2/4/8 if it doesn't fit in a `i8`), 2 (16-bit), 4 (32-bit) or 8 (64-bit)
    // * `is_broadcast`: `true` if it's broadcast memory (EVEX instructions)
    // * `segment_prefix`: Segment override or [`Register::None`]
    class function New( ABase: TRegisterType; AIndex: TRegisterType; AScale: Cardinal; ADisplacement: Int64; ADisplSize : Cardinal; AIsBroadcast : Boolean; ASegmentPrefix : TRegisterType ) : TMemoryOperand; {$IF CompilerVersion >= 23}inline; static;{$IFEND}

    // # Arguments
    // * `base`: Base register or [`Register::None`]
    // * `index`: Index register or [`Register::None`]
    // * `scale`: Index register scale (1, 2, 4, or 8)
    // * `is_broadcast`: `true` if it's broadcast memory (EVEX instructions)
    // * `segment_prefix`: Segment override or [`Register::None`]
    class function With_Base_Index_Scale_Bcst_Seg( ABase: TRegisterType; AIndex: TRegisterType; AScale: Cardinal; AIsBroadcast : Boolean; ASegmentPrefix : TRegisterType ) : TMemoryOperand; {$IF CompilerVersion >= 23}inline; static;{$IFEND}

    // # Arguments
    //
    // * `base`: Base register or [`Register::None`]
    // * `displacement`: Memory displacement
    // * `displ_size`: 0 (no displ), 1 (16/32/64-bit, but use 2/4/8 if it doesn't fit in a `i8`), 2 (16-bit), 4 (32-bit) or 8 (64-bit)
    // * `is_broadcast`: `true` if it's broadcast memory (EVEX instructions)
    // * `segment_prefix`: Segment override or [`Register::None`]
    class function With_Base_Displ_Size_Bcst_Seg( ABase: TRegisterType; ADisplacement: Int64; ADisplSize : Cardinal; AIsBroadcast : Boolean; ASegmentPrefix : TRegisterType ) : TMemoryOperand; {$IF CompilerVersion >= 23}inline; static;{$IFEND}

    // # Arguments
    // * `index`: Index register or [`Register::None`]
    // * `scale`: Index register scale (1, 2, 4, or 8)
    // * `displacement`: Memory displacement
    // * `displ_size`: 0 (no displ), 1 (16/32/64-bit, but use 2/4/8 if it doesn't fit in a `i8`), 2 (16-bit), 4 (32-bit) or 8 (64-bit)
    // * `is_broadcast`: `true` if it's broadcast memory (EVEX instructions)
    // * `segment_prefix`: Segment override or [`Register::None`]
    class function With_Index_Scale_Displ_Size_Bcst_Seg( AIndex: TRegisterType; AScale: Cardinal; ADisplacement: Int64; ADisplSize : Cardinal; AIsBroadcast : Boolean; ASegmentPrefix : TRegisterType ) : TMemoryOperand; {$IF CompilerVersion >= 23}inline; static;{$IFEND}

    // # Arguments
    // * `base`: Base register or [`Register::None`]
    // * `displacement`: Memory displacement
    // * `is_broadcast`: `true` if it's broadcast memory (EVEX instructions)
    // * `segment_prefix`: Segment override or [`Register::None`]
    class function With_Base_Displ_Bcst_Seg( ABase: TRegisterType; ADisplacement: Int64; AIsBroadcast : Boolean; ASegmentPrefix : TRegisterType ) : TMemoryOperand; {$IF CompilerVersion >= 23}inline; static;{$IFEND}

    // # Arguments
    // * `base`: Base register or [`Register::None`]
    // * `index`: Index register or [`Register::None`]
    // * `scale`: Index register scale (1, 2, 4, or 8)
    // * `displacement`: Memory displacement
    // * `displ_size`: 0 (no displ), 1 (16/32/64-bit, but use 2/4/8 if it doesn't fit in a `i8`), 2 (16-bit), 4 (32-bit) or 8 (64-bit)
    class function With_Base_Index_Scale_DisplSize( ABase: TRegisterType; AIndex: TRegisterType; AScale: Cardinal; ADisplacement: Int64; ADisplSize : Cardinal ) : TMemoryOperand; {$IF CompilerVersion >= 23}inline; static;{$IFEND}

    // # Arguments
    // * `base`: Base register or [`Register::None`]
    // * `index`: Index register or [`Register::None`]
    // * `scale`: Index register scale (1, 2, 4, or 8)
    class function With_Base_Index_Scale( ABase: TRegisterType; AIndex: TRegisterType; AScale: Cardinal ) : TMemoryOperand; {$IF CompilerVersion >= 23}inline; static;{$IFEND}

    // # Arguments
    // * `base`: Base register or [`Register::None`]
    // * `index`: Index register or [`Register::None`]
    class function With_Base_Index( ABase: TRegisterType; AIndex: TRegisterType ) : TMemoryOperand; {$IF CompilerVersion >= 23}inline; static;{$IFEND}

    // # Arguments
    // * `base`: Base register or [`Register::None`]
    // * `displacement`: Memory displacement
    // * `displ_size`: 0 (no displ), 1 (16/32/64-bit, but use 2/4/8 if it doesn't fit in a `i8`), 2 (16-bit), 4 (32-bit) or 8 (64-bit)
    class function With_Base_Displ_Size( ABase: TRegisterType; ADisplacement: Int64; ADisplSize : Cardinal ) : TMemoryOperand; {$IF CompilerVersion >= 23}inline; static;{$IFEND}

    // # Arguments
    // * `index`: Index register or [`Register::None`]
    // * `scale`: Index register scale (1, 2, 4, or 8)
    // * `displacement`: Memory displacement
    // * `displ_size`: 0 (no displ), 1 (16/32/64-bit, but use 2/4/8 if it doesn't fit in a `i8`), 2 (16-bit), 4 (32-bit) or 8 (64-bit)
    class function With_Index_Scale_Displ_Size( AIndex: TRegisterType; AScale: Cardinal; ADisplacement: Int64; ADisplSize : Cardinal ) : TMemoryOperand; {$IF CompilerVersion >= 23}inline; static;{$IFEND}

    // # Arguments
    // * `base`: Base register or [`Register::None`]
    // * `displacement`: Memory displacement
    class function With_Base_Displ( ABase: TRegisterType; ADisplacement: Int64 ) : TMemoryOperand; {$IF CompilerVersion >= 23}inline; static;{$IFEND}

    // # Arguments
    // * `base`: Base register or [`Register::None`]
    class function With_Base( ABase: TRegisterType ) : TMemoryOperand; {$IF CompilerVersion >= 23}inline; static;{$IFEND}

    // # Arguments
    // * `displacement`: Memory displacement
    // * `displ_size`: 2 (16-bit), 4 (32-bit) or 8 (64-bit)
    class function With_Displ( ADisplacement: Int64; ADisplSize : Cardinal ) : TMemoryOperand; {$IF CompilerVersion >= 23}inline; static;{$IFEND}

    // # Arguments
    // * `base`: Base register or [`Register::None`]
    // * `index`: Index register or [`Register::None`]
    // * `scale`: Index register scale (1, 2, 4, or 8)
    // * `displacement`: Memory displacement
    // * `displ_size`: 0 (no displ), 1 (16/32/64-bit, but use 2/4/8 if it doesn't fit in a `i8`), 2 (16-bit), 4 (32-bit) or 8 (64-bit)
    // * `is_broadcast`: `true` if it's broadcast memory (EVEX instructions)
    // * `segment_prefix`: Segment override or [`Register::None`]
    constructor From( ABase: TRegisterType; AIndex: TRegisterType; AScale: Cardinal; ADisplacement: Int64; ADisplSize : Cardinal; AIsBroadcast : Boolean; ASegmentPrefix : TRegisterType );

    // # Arguments
    // * `base`: Base register or [`Register::None`]
    // * `index`: Index register or [`Register::None`]
    // * `scale`: Index register scale (1, 2, 4, or 8)
    // * `is_broadcast`: `true` if it's broadcast memory (EVEX instructions)
    // * `segment_prefix`: Segment override or [`Register::None`]
    constructor From_Base_Index_Scale_Bcst_Seg( ABase: TRegisterType; AIndex: TRegisterType; AScale: Cardinal; AIsBroadcast : Boolean; ASegmentPrefix : TRegisterType );

    // # Arguments
    //
    // * `base`: Base register or [`Register::None`]
    // * `displacement`: Memory displacement
    // * `displ_size`: 0 (no displ), 1 (16/32/64-bit, but use 2/4/8 if it doesn't fit in a `i8`), 2 (16-bit), 4 (32-bit) or 8 (64-bit)
    // * `is_broadcast`: `true` if it's broadcast memory (EVEX instructions)
    // * `segment_prefix`: Segment override or [`Register::None`]
    constructor From_Base_Displ_Size_Bcst_Seg( ABase: TRegisterType; ADisplacement: Int64; ADisplSize : Cardinal; AIsBroadcast : Boolean; ASegmentPrefix : TRegisterType );

    // # Arguments
    // * `index`: Index register or [`Register::None`]
    // * `scale`: Index register scale (1, 2, 4, or 8)
    // * `displacement`: Memory displacement
    // * `displ_size`: 0 (no displ), 1 (16/32/64-bit, but use 2/4/8 if it doesn't fit in a `i8`), 2 (16-bit), 4 (32-bit) or 8 (64-bit)
    // * `is_broadcast`: `true` if it's broadcast memory (EVEX instructions)
    // * `segment_prefix`: Segment override or [`Register::None`]
    constructor From_Index_Scale_Displ_Size_Bcst_Seg( AIndex: TRegisterType; AScale: Cardinal; ADisplacement: Int64; ADisplSize : Cardinal; AIsBroadcast : Boolean; ASegmentPrefix : TRegisterType );

    // # Arguments
    // * `base`: Base register or [`Register::None`]
    // * `displacement`: Memory displacement
    // * `is_broadcast`: `true` if it's broadcast memory (EVEX instructions)
    // * `segment_prefix`: Segment override or [`Register::None`]
    constructor From_Base_Displ_Bcst_Seg( ABase: TRegisterType; ADisplacement: Int64; AIsBroadcast : Boolean; ASegmentPrefix : TRegisterType );

    // # Arguments
    // * `base`: Base register or [`Register::None`]
    // * `index`: Index register or [`Register::None`]
    // * `scale`: Index register scale (1, 2, 4, or 8)
    // * `displacement`: Memory displacement
    // * `displ_size`: 0 (no displ), 1 (16/32/64-bit, but use 2/4/8 if it doesn't fit in a `i8`), 2 (16-bit), 4 (32-bit) or 8 (64-bit)
    constructor From_Base_Index_Scale_DisplSize( ABase: TRegisterType; AIndex: TRegisterType; AScale: Cardinal; ADisplacement: Int64; ADisplSize : Cardinal );

    // # Arguments
    // * `base`: Base register or [`Register::None`]
    // * `index`: Index register or [`Register::None`]
    // * `scale`: Index register scale (1, 2, 4, or 8)
    constructor From_Base_Index_Scale( ABase: TRegisterType; AIndex: TRegisterType; AScale: Cardinal );

    // # Arguments
    // * `base`: Base register or [`Register::None`]
    // * `index`: Index register or [`Register::None`]
    constructor From_Base_Index( ABase: TRegisterType; AIndex: TRegisterType );

    // # Arguments
    // * `base`: Base register or [`Register::None`]
    // * `displacement`: Memory displacement
    // * `displ_size`: 0 (no displ), 1 (16/32/64-bit, but use 2/4/8 if it doesn't fit in a `i8`), 2 (16-bit), 4 (32-bit) or 8 (64-bit)
    constructor From_Base_Displ_Size( ABase: TRegisterType; ADisplacement: Int64; ADisplSize : Cardinal );

    // # Arguments
    // * `index`: Index register or [`Register::None`]
    // * `scale`: Index register scale (1, 2, 4, or 8)
    // * `displacement`: Memory displacement
    // * `displ_size`: 0 (no displ), 1 (16/32/64-bit, but use 2/4/8 if it doesn't fit in a `i8`), 2 (16-bit), 4 (32-bit) or 8 (64-bit)
    constructor From_Index_Scale_Displ_Size( AIndex: TRegisterType; AScale: Cardinal; ADisplacement: Int64; ADisplSize : Cardinal );

    // # Arguments
    // * `base`: Base register or [`Register::None`]
    // * `displacement`: Memory displacement
    constructor From_Base_Displ( ABase: TRegisterType; ADisplacement: Int64 );

    // # Arguments
    // * `base`: Base register or [`Register::None`]
    constructor From_Base( ABase: TRegisterType );

    // # Arguments
    // * `displacement`: Memory displacement
    // * `displ_size`: 2 (16-bit), 4 (32-bit) or 8 (64-bit)
    constructor From_Displ( ADisplacement: Int64; ADisplSize : Cardinal );
  end;

  TRFlag = {$IFDEF UNICODE}packed record{$ELSE}object{$ENDIF}
    Value : Cardinal;

    function IsNone : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function OF_ : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function SF : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function ZF : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function AF : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function CF : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function PF : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function DF : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function IF_ : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function AC : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function UIF : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function AsString : String; {$IF CompilerVersion >= 23}inline;{$IFEND}
  end;

  TRFlags = {$IFDEF UNICODE}packed record{$ELSE}object{$ENDIF}
    Read      : TRFlag{Cardinal};
    Written   : TRFlag{Cardinal};
    Cleared   : TRFlag{Cardinal};
    Set_      : TRFlag{Cardinal};
    Undefined : TRFlag{Cardinal};
    Modified  : TRFlag{Cardinal};
    function  ReadAsString : String; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  WrittenAsString : String; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  ClearedAsString : String; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  SetAsString : String; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  UndefinedAsString : String; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  ModifiedAsString : String; {$IF CompilerVersion >= 23}inline;{$IFEND}
  end;

// GENERATOR-BEGIN: CodeSizeEnum
// GENERATOR-END: CodeSizeEnum

// GENERATOR-BEGIN: CodeSizeRecord
// GENERATOR-END: CodeSizeRecord
  end;

// GENERATOR-BEGIN: RoundingControlEnum
// GENERATOR-END: RoundingControlEnum

// GENERATOR-BEGIN: RoundingControlRecord
// GENERATOR-END: RoundingControlRecord
  end;

// GENERATOR-BEGIN: MvexRegMemConvEnum
// GENERATOR-END: MvexRegMemConvEnum

// GENERATOR-BEGIN: MvexRegMemConvRecord
// GENERATOR-END: MvexRegMemConvRecord
  end;

  TVirtualAddressResolverCallback = function( Register: TRegister; Index : NativeUInt; Size : NativeUInt; var Address : UInt64; UserData : Pointer ) : boolean; cdecl;

  TInstruction = {$IFDEF UNICODE}packed record{$ELSE}object{$ENDIF}
    next_rip      : UInt64;
    mem_displ     : UInt64;

    // Field order of iced's Instruction, fixed by #[repr(C)] (no rustc reordering anymore)
    flags1        : Cardinal; // InstrFlags1
    immediate     : Cardinal;
    code          : TCode;
    mem_base_reg  : TRegister;
    mem_index_reg : TRegister;
    regs          : Array [ 0..3 ] of TRegister;
    op_kinds      : Array [ 0..3 ] of TOpKind;
    scale         : TInstrScale;
    displ_size    : Byte;
    len           : Byte;
    pad           : Byte;

    {$IFDEF UNICODE}
    class operator Equal( const self : TInstruction; const Instruction : TInstruction ) : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    class operator NotEqual( const self : TInstruction; const Instruction : TInstruction ) : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    {$ENDIF UNICODE}

    function  GetRIP : UInt64; {$IF CompilerVersion >= 23}inline;{$IFEND}
    procedure SetRIP( Value : UInt64 ); {$IF CompilerVersion >= 23}inline;{$IFEND}
    property  RIP : UInt64 read GetRIP write SetRIP;

    function  GetIP16 : Word; {$IF CompilerVersion >= 23}inline;{$IFEND}
    procedure SetIP16( Value : Word ); {$IF CompilerVersion >= 23}inline;{$IFEND}
    property  IP16 : Word read GetIP16 write SetIP16;

    function  GetIP32 : Cardinal; {$IF CompilerVersion >= 23}inline;{$IFEND}
    procedure SetIP32( Value : Cardinal ); {$IF CompilerVersion >= 23}inline;{$IFEND}
    property  IP32 : Cardinal read GetIP32 write SetIP32;

    function  GetNextIP16 : Word; {$IF CompilerVersion >= 23}inline;{$IFEND}
    procedure SetNextIP16( Value : Word ); {$IF CompilerVersion >= 23}inline;{$IFEND}
    property  NextIP16 : Word read GetNextIP16 write SetNextIP16;

    function  GetNextIP32 : Cardinal; {$IF CompilerVersion >= 23}inline;{$IFEND}
    procedure SetNextIP32( Value : Cardinal ); {$IF CompilerVersion >= 23}inline;{$IFEND}
    property  NextIP32 : Cardinal read GetNextIP32 write SetNextIP32;

    function  GetCodeSize : TCodeSize; {$IF CompilerVersion >= 23}inline;{$IFEND}
    procedure SetCodeSize( Value : TCodeSize ); {$IF CompilerVersion >= 23}inline;{$IFEND}
    property  CodeSize : TCodeSize read GetCodeSize write SetCodeSize;

    function  IsValid : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  IsData : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  IsProcedureStart : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  IsJump : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  IsRegJump : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  IsConditionalJump : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  IsCall : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  IsRet : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  IsFloat : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  IsFloat64 : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  IsEqual( const Instruction : TInstruction; IgnoreRIP : Boolean = True ) : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  IsPartialEqual( const Instruction : TInstruction ) : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  IsSimiliar( const Instruction : TInstruction; MaxDisplacement : Cardinal = 0; StrictType : Boolean = False ) : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}

    function  FPU_StackIncrementInfo : TFpuStackIncrementInfo; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  Encoding : TEncodingKind; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  Mnemonic : TMnemonic; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  CPUIDFeatures : TCPUIDFeaturesArray;  {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  IsStackInstruction : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  StackPointerIncrement : Integer; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  ConditionCode : TConditionCode; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  RFlagsRead : TRFlag{Cardinal}; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  RFlagsWritten : TRFlag{Cardinal}; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  RFlagsCleared : TRFlag{Cardinal}; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  RFlagsSet : TRFlag{Cardinal}; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  RFlagsUndefined : TRFlag{Cardinal}; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  RFlagsModified : TRFlag{Cardinal}; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  RFlags : TRFlags; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  FlowControl : TFlowControl; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  OPKinds( var OPKindsArray : TOPKindsArray ) : TFlowControl; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  MemorySize : TMemorySize; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  OPCount : Cardinal; {$IF CompilerVersion >= 23}inline;{$IFEND}

    function  VSIB : Integer; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  GetLockPrefix : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    procedure SetLockPrefix( Value : Boolean ); {$IF CompilerVersion >= 23}inline;{$IFEND}
    property  HasLockPrefix : Boolean read GetLockPrefix write SetLockPrefix;

    function  IsXacquireInstruction : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  IsXreleaseInstruction : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}

    function  GetHasXacquirePrefix : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    procedure SetHasXacquirePrefix( Value : Boolean ); {$IF CompilerVersion >= 23}inline;{$IFEND}
    property  HasXacquirePrefix : Boolean read GetHasXacquirePrefix write SetHasXacquirePrefix;

    function  GetHasXreleasePrefix : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    procedure SetHasXreleasePrefix( Value : Boolean ); {$IF CompilerVersion >= 23}inline;{$IFEND}
    property  HasXreleasePrefix : Boolean read GetHasXreleasePrefix write SetHasXreleasePrefix;

    function  GetHasRepPrefix : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    procedure SetHasRepPrefix( Value : Boolean ); {$IF CompilerVersion >= 23}inline;{$IFEND}
    property  HasRepPrefix : Boolean read GetHasRepPrefix write SetHasRepPrefix;

    function  GetHasRepePrefix : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    procedure SetHasRepePrefix( Value : Boolean ); {$IF CompilerVersion >= 23}inline;{$IFEND}
    property  HasRepePrefix : Boolean read GetHasRepePrefix write SetHasRepePrefix;

    function  GetHasRepnePrefix : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    procedure SetHasRepnePrefix( Value : Boolean ); {$IF CompilerVersion >= 23}inline;{$IFEND}
    property  HasRepnePrefix : Boolean read GetHasRepnePrefix write SetHasRepnePrefix;

    function  HasSegmentPrefix : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  GetSegmentPrefix : TRegister; {$IF CompilerVersion >= 23}inline;{$IFEND}
    procedure SetSegmentPrefix( Value : TRegister ); {$IF CompilerVersion >= 23}inline;{$IFEND}
    property  SegmentPrefix : TRegister read GetSegmentPrefix write SetSegmentPrefix;

    function  MemorySegment : TRegister; {$IF CompilerVersion >= 23}inline;{$IFEND}

    function  GetMemoryDisplSize : Cardinal; {$IF CompilerVersion >= 23}inline;{$IFEND}
    procedure SetMemoryDisplSize( Value : Cardinal ); {$IF CompilerVersion >= 23}inline;{$IFEND}
    property  MemoryDisplSize : Cardinal read GetMemoryDisplSize write SetMemoryDisplSize;

    function  GetIsBroadcast : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    procedure SetIsBroadcast( Value : Boolean ); {$IF CompilerVersion >= 23}inline;{$IFEND}
    property  IsBroadcast : Boolean read GetIsBroadcast write SetIsBroadcast;

    function  GetMemoryIndexScale : Cardinal; {$IF CompilerVersion >= 23}inline;{$IFEND}
    procedure SetMemoryIndexScale( Value : Cardinal ); {$IF CompilerVersion >= 23}inline;{$IFEND}
    property  MemoryIndexScale : Cardinal read GetMemoryIndexScale write SetMemoryIndexScale;

    function  GetImmediate8 : Byte; {$IF CompilerVersion >= 23}inline;{$IFEND}
    procedure SetImmediate8( Value : Byte ); {$IF CompilerVersion >= 23}inline;{$IFEND}
    property  Immediate8 : Byte read GetImmediate8 write SetImmediate8;

    function  GetImmediate8_2nd : Byte; {$IF CompilerVersion >= 23}inline;{$IFEND}
    procedure SetImmediate8_2nd( Value : Byte ); {$IF CompilerVersion >= 23}inline;{$IFEND}
    property  Immediate8_2nd : Byte read GetImmediate8_2nd write SetImmediate8_2nd;

    function  GetImmediate16 : Word; {$IF CompilerVersion >= 23}inline;{$IFEND}
    procedure SetImmediate16( Value : Word ); {$IF CompilerVersion >= 23}inline;{$IFEND}
    property  Immediate16 : Word read GetImmediate16 write SetImmediate16;

    function  GetImmediate32 : Cardinal; {$IF CompilerVersion >= 23}inline;{$IFEND}
    procedure SetImmediate32( Value : Cardinal ); {$IF CompilerVersion >= 23}inline;{$IFEND}
    property  Immediate32 : Cardinal read GetImmediate32 write SetImmediate32;

    function  GetImmediate64 : UInt64; {$IF CompilerVersion >= 23}inline;{$IFEND}
    procedure SetImmediate64( Value : UInt64 ); {$IF CompilerVersion >= 23}inline;{$IFEND}
    property  Immediate64 : UInt64 read GetImmediate64 write SetImmediate64;

    function  GetImmediate8to16 : SmallInt; {$IF CompilerVersion >= 23}inline;{$IFEND}
    procedure SetImmediate8to16( Value : SmallInt ); {$IF CompilerVersion >= 23}inline;{$IFEND}
    property  Immediate8to16 : SmallInt read GetImmediate8to16 write SetImmediate8to16;

    function  GetImmediate8to32 : Integer; {$IF CompilerVersion >= 23}inline;{$IFEND}
    procedure SetImmediate8to32( Value : Integer ); {$IF CompilerVersion >= 23}inline;{$IFEND}
    property  Immediate8to32 : Integer read GetImmediate8to32 write SetImmediate8to32;

    function  GetImmediate8to64 : Int64; {$IF CompilerVersion >= 23}inline;{$IFEND}
    procedure SetImmediate8to64( Value : Int64 ); {$IF CompilerVersion >= 23}inline;{$IFEND}
    property  Immediate8to64 : Int64 read GetImmediate8to64 write SetImmediate8to64;

    function  GetImmediate32to64 : Int64; {$IF CompilerVersion >= 23}inline;{$IFEND}
    procedure SetImmediate32to64( Value : Int64 ); {$IF CompilerVersion >= 23}inline;{$IFEND}
    property  Immediate32to64 : Int64 read GetImmediate32to64 write SetImmediate32to64;

    function  GetNearBranch16 : Word; {$IF CompilerVersion >= 23}inline;{$IFEND}
    procedure SetNearBranch16( Value : Word ); {$IF CompilerVersion >= 23}inline;{$IFEND}
    property  NearBranch16 : Word read GetNearBranch16 write SetNearBranch16;

    function  GetNearBranch32 : Cardinal; {$IF CompilerVersion >= 23}inline;{$IFEND}
    procedure SetNearBranch32( Value : Cardinal ); {$IF CompilerVersion >= 23}inline;{$IFEND}
    property  NearBranch32 : Cardinal read GetNearBranch32 write SetNearBranch32;

    function  GetNearBranch64 : UInt64; {$IF CompilerVersion >= 23}inline;{$IFEND}
    procedure SetNearBranch64( Value : UInt64 ); {$IF CompilerVersion >= 23}inline;{$IFEND}
    property  NearBranch64 : UInt64 read GetNearBranch64 write SetNearBranch64;

    function  NearBranchTarget : UInt64; {$IF CompilerVersion >= 23}inline;{$IFEND}

    function  GetFarBranch16 : Word; {$IF CompilerVersion >= 23}inline;{$IFEND}
    procedure SetFarBranch16( Value : Word ); {$IF CompilerVersion >= 23}inline;{$IFEND}
    property  FarBranch16 : Word read GetFarBranch16 write SetFarBranch16;

    function  GetFarBranch32 : Cardinal; {$IF CompilerVersion >= 23}inline;{$IFEND}
    procedure SetFarBranch32( Value : Cardinal ); {$IF CompilerVersion >= 23}inline;{$IFEND}
    property  FarBranch32 : Cardinal read GetFarBranch32 write SetFarBranch32;

    function  GetFarBranchSelector : Word; {$IF CompilerVersion >= 23}inline;{$IFEND}
    procedure SetFarBranchSelector( Value : Word ); {$IF CompilerVersion >= 23}inline;{$IFEND}
    property  FarBranchSelector : Word read GetFarBranchSelector write SetFarBranchSelector;

    function  HasOpMask : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}

    function  GetZeroingMasking : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    procedure SetZeroingMasking( Value : Boolean ); {$IF CompilerVersion >= 23}inline;{$IFEND}
    property  ZeroingMasking : Boolean read GetZeroingMasking write SetZeroingMasking;

    function  GetMergingMasking : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    procedure SetMergingMasking( Value : Boolean ); {$IF CompilerVersion >= 23}inline;{$IFEND}
    property  MergingMasking : Boolean read GetMergingMasking write SetMergingMasking;

    function  GetRoundingControl : TRoundingControl; {$IF CompilerVersion >= 23}inline;{$IFEND}
    procedure SetRoundingControl( Value : TRoundingControl ); {$IF CompilerVersion >= 23}inline;{$IFEND}
    property  RoundingControl : TRoundingControl read GetRoundingControl write SetRoundingControl;

    function  GetSuppressAllExceptions : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    procedure SetSuppressAllExceptions( Value : Boolean ); {$IF CompilerVersion >= 23}inline;{$IFEND}
    property  SuppressAllExceptions : Boolean read GetSuppressAllExceptions write SetSuppressAllExceptions;

    function  MemoryDisplacement32 : Cardinal; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  MemoryDisplacement64 : UInt64; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  IsIP_RelMemoryOperand : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  IP_RelMemoryAddress : UInt64; {$IF CompilerVersion >= 23}inline;{$IFEND}

    function  IsPrivileged : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  IsSaveRestoreInstruction : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  IsJccShort : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  IsJmpShort : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  IsJmpShortOrNear : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  IsJmpNear : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  IsJmpFar : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  IsCallNear : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  IsCallFar : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  IsJmpNearIndirect : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  IsJmpFarIndirect : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  IsCallNearIndirect : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  IsCallFarIndirect : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  IsJkccShortOrNear : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  IsJkccNear : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  IsJkccShort : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  IsStringInstruction : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  IsJcxShort : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  IsLoopCC : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  IsLoop : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  IsJccShortOrNear : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    procedure NegateConditionCode; {$IF CompilerVersion >= 23}inline;{$IFEND}
    procedure AsShortBranch; {$IF CompilerVersion >= 23}inline;{$IFEND}
    procedure AsNearBranch; {$IF CompilerVersion >= 23}inline;{$IFEND}

    function  GetIsMvexEvictionHint : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    procedure SetIsMvexEvictionHint( Value : Boolean ); {$IF CompilerVersion >= 23}inline;{$IFEND}
    property  IsMvexEvictionHint : Boolean read GetIsMvexEvictionHint write SetIsMvexEvictionHint;

    function  GetMvexRegMemConv : TMvexRegMemConv; {$IF CompilerVersion >= 23}inline;{$IFEND}
    procedure SetMvexRegMemConv( Value : TMvexRegMemConv ); {$IF CompilerVersion >= 23}inline;{$IFEND}
    property  MvexRegMemConv : TMvexRegMemConv read GetMvexRegMemConv write SetMvexRegMemConv;

    function  GetOpMask : TRegister; {$IF CompilerVersion >= 23}inline;{$IFEND}
    procedure SetOpMask( Value : TRegister ); {$IF CompilerVersion >= 23}inline;{$IFEND}
    property  OpMask : TRegister read GetOpMask write SetOpMask;

    procedure SetDeclareDataLen( Value : NativeUInt ); {$IF CompilerVersion >= 23}inline;{$IFEND}

    function  GetOp4Kind : TOpKind; {$IF CompilerVersion >= 23}inline;{$IFEND}
    procedure SetOp4Kind( Value : TOpKind ); {$IF CompilerVersion >= 23}inline;{$IFEND}
    property  Op4Kind : TOpKind read GetOp4Kind write SetOp4Kind;

    function  GetOpKind( Operand : Cardinal ) : TOpKind; {$IF CompilerVersion >= 23}inline;{$IFEND}
    procedure SetOpKind( Operand : Cardinal; Value : TOpKind ); {$IF CompilerVersion >= 23}inline;{$IFEND}
    property  OpKind[ Operand : Cardinal ] : TOpKind read GetOpKind write SetOpKind;

    function  TryGetImmediate( Operand : Cardinal ) : UInt64; {$IF CompilerVersion >= 23}inline;{$IFEND}
    procedure TrySetImmediate( Operand : Cardinal; Value : UInt64 ); {$IF CompilerVersion >= 23}inline;{$IFEND}
    procedure TrySetImmediate_( Operand : Cardinal; Value : Int64 ); overload; {$IF CompilerVersion >= 23}inline;{$IFEND}
    procedure TrySetImmediate_( Operand : Cardinal; Value : Cardinal ); overload; {$IF CompilerVersion >= 23}inline;{$IFEND}
    procedure TrySetImmediate_( Operand : Cardinal; Value : Integer ); overload; {$IF CompilerVersion >= 23}inline;{$IFEND}
    property  TryImmediate[ Operand : Cardinal ] : UInt64 read TryGetImmediate write TrySetImmediate;

    function  GetDeclareByteValue( index: NativeUInt ) : Byte; {$IF CompilerVersion >= 23}inline;{$IFEND}
    procedure SetDeclareByteValue( index: NativeUInt; Value: Byte ); {$IF CompilerVersion >= 23}inline;{$IFEND}
    procedure SetDeclareByteValue_( index: NativeUInt; Value: ShortInt ); {$IF CompilerVersion >= 23}inline;{$IFEND}
    property  DeclareByteValue[ index : NativeUInt ] : Byte read GetDeclareByteValue write SetDeclareByteValue;

    function  GetDeclareWordValue( index: NativeUInt ) : Word; {$IF CompilerVersion >= 23}inline;{$IFEND}
    procedure SetDeclareWordValue( index: NativeUInt; Value: Word ); {$IF CompilerVersion >= 23}inline;{$IFEND}
    procedure SetDeclareWordValue_( index: NativeUInt; Value: SmallInt ); {$IF CompilerVersion >= 23}inline;{$IFEND}
    property  DeclareWordValue[ index : NativeUInt ] : Word read GetDeclareWordValue write SetDeclareWordValue;

    function  GetDeclareDWordValue( index: NativeUInt ) : Cardinal; {$IF CompilerVersion >= 23}inline;{$IFEND}
    procedure SetDeclareDWordValue( index: NativeUInt; Value: Cardinal ); {$IF CompilerVersion >= 23}inline;{$IFEND}
    procedure SetDeclareDWordValue_( index: NativeUInt; Value: Integer ); {$IF CompilerVersion >= 23}inline;{$IFEND}
    property  DeclareDWordValue[ index : NativeUInt ] : Cardinal read GetDeclareDWordValue write SetDeclareDWordValue;

    function  GetDeclareQWordValue( index: NativeUInt ) : UInt64; {$IF CompilerVersion >= 23}inline;{$IFEND}
    procedure SetDeclareQWordValue( index: NativeUInt; Value: UInt64 ); {$IF CompilerVersion >= 23}inline;{$IFEND}
    procedure SetDeclareQWordValue_( index: NativeUInt; Value: Int64 ); {$IF CompilerVersion >= 23}inline;{$IFEND}
    property  DeclareQWordValue[ index : NativeUInt ] : UInt64 read GetDeclareQWordValue write SetDeclareQWordValue;

    // OpCodeInfo
    function  OpCodeInfo : TOpCodeInfo; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  IsInstruction : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  Mode16 : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  Mode32 : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  Mode64 : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  Fwait : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  OperandSize : Cardinal; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  AddressSize : Cardinal; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  L : Cardinal; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  W : Cardinal; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  IsLig : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  IsWig : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  IsWig32 : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  TupleType : TTupleType; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  MvexEhBit : TMvexEHBit; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  MvexCanUseEvictionHint : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  MvexCanUseImmRoundingControl : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  MvexIgnoresOpMaskRegister : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  MvexNoSaeRc : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  MvexTupleTypeLutKind : TMvexTupleTypeLutKind; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  MvexConversionFunc : TMvexConvFn; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  MvexValidConversionFuncsMask : Byte; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  MvexValidSwizzleFuncsMask : Byte; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  OpCodeInfo_MemorySize : TMemorySize; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  BroadcastMemorySize : TMemorySize; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  CanBroadcast : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  CanUseRoundingControl : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  CanSuppressAllExceptions : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  CanUseOpMaskRegister : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  RequireOpMaskRegister : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  CanUseZeroingMasking : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  CanUseLockPrefix : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  CanUseXacquirePrefix : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  CanUseXreleasePrefix : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  CanUseRepPrefix : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  CanUseRepnePrefix : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  CanUseBndPrefix : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  CanUseHintTakenPrefix : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  CanUseNotrackPrefix : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  IgnoresRoundingControl : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  AmdLockRegBit : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  DefaultOpSize64 : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  ForceOpSize64 : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  IntelForceOpSize64 : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  MustBeCpl0 : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  Cpl0 : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  Cpl1 : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  Cpl2 : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  Cpl3 : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  IsInputOutput : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  IsNop : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  IsReservedNop : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  IsSerializingIntel : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  IsSerializingAmd : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  MayRequireCpl0 : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  IsCetTracked : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  IsNonTemporal : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  IsFpuNoWait : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  IgnoresModBits : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  No66 : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  Nfx : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  RequiresUniqueRegNums : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  RequiresUniqueDestRegNum : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  OpCodeInfo_IsPrivileged : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  IsSaveRestore : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  OpCodeInfo_IsStackInstruction : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  IgnoresSegment : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  IsOpMaskReadWrite : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  RealMode : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  ProtectedMode : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  Virtual8086Mode : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  CompatibilityMode : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  LongMode : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  UseOutsideSmm : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  UseInSmm : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  UseOutsideEnclaveSgx : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  UseInEnclaveSgx1 : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  UseInEnclaveSgx2 : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  UseOutsideVmxOp : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  UseInVmxRootOp : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  UseInVmxNonRootOp : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  UseOutsideSeam : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  UseInSeam : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  TdxNonRootGenUd : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  TdxNonRootGenVe : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  TdxNonRootMayGenEx : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  IntelVMExit : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  IntelMayVMExit : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  IntelSmmVMExit : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  AmdVMExit : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  AmdMayVMExit : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  TsxAbort : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  TsxImplAbort : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  TsxMayAbort : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  IntelDecoder16 : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  IntelDecoder32 : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  IntelDecoder64 : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  AmdDecoder16 : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  AmdDecoder32 : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  AmdDecoder64 : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  DecoderOption : Cardinal; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  Table : TOpCodeTableKind; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  MandatoryPrefix : TMandatoryPrefix; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  OpCode : Word; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  OpCodeLen : Cardinal; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  IsGroup : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  GroupIndex : Integer; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  IsRMGroup : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  RMGroupIndex : Integer; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  OpCodeInfo_OPCount : Cardinal; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  IsAvailableInMode( Bitness : Cardinal ) : Boolean; overload; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  IsAvailableInMode( Bitness : TIcedBitness ) : Boolean; overload; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  OpCodeString : String; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function  InstructionString : String; {$IF CompilerVersion >= 23}inline;{$IFEND}

    function  VirtualAddress( Callback : TVirtualAddressResolverCallback; Operand : Cardinal = 0; Index : NativeUInt = 0; UserData : Pointer = nil ) : UInt64; {$IF CompilerVersion >= 23}inline;{$IFEND}

    {$IFDEF UNICODE}
    class operator Implicit( Instruction : TInstruction ) : AnsiString; {$IF CompilerVersion >= 23}inline;{$IFEND}
    {$ENDIF UNICODE}
    function  Format( AType : TIcedFormatterType = DEFAULT_FORMATTER ) : AnsiString; {$IF CompilerVersion >= 23}inline;{$IFEND}

// GENERATOR-BEGIN: InstrCreateWith
// GENERATOR-END: InstrCreateWith
    class function  With_Declare_Byte( Bytes : Array of Byte ) : TInstruction; overload; {$IF CompilerVersion >= 23}static;{$IFEND} // {$IF CompilerVersion >= 23}inline; static;{$IFEND}
    class function  With_Declare_Byte( Bytes : PByte; Count : Byte ) : TInstruction; overload; {$IF CompilerVersion >= 23}inline; static;{$IFEND}
    class function  With_Declare_Word( Words : Array of Word ) : TInstruction; overload; {$IF CompilerVersion >= 23}static;{$IFEND} // {$IF CompilerVersion >= 23}inline; static;{$IFEND}
    class function  With_Declare_Word( Words : PWord; Count : Byte ) : TInstruction; overload; {$IF CompilerVersion >= 23}inline; static;{$IFEND}
    class function  With_Declare_DWord( DWords : Array of Cardinal ) : TInstruction; overload; {$IF CompilerVersion >= 23}static;{$IFEND} // {$IF CompilerVersion >= 23}inline; static;{$IFEND}
    class function  With_Declare_DWord( DWords : PCardinal; Count : Byte ) : TInstruction; overload;{$IF CompilerVersion >= 23}inline; static;{$IFEND}
    class function  With_Declare_QWord( QWords : Array of UInt64 ) : TInstruction; overload; {$IF CompilerVersion >= 23}static;{$IFEND} // {$IF CompilerVersion >= 23}inline; static;{$IFEND}
    class function  With_Declare_QWord( QWords : PUInt64; Count : Byte ) : TInstruction; overload; {$IF CompilerVersion >= 23}inline; static;{$IFEND}

// GENERATOR-BEGIN: InstrCreateFrom
// GENERATOR-END: InstrCreateFrom
    constructor From_Declare_Byte( Bytes : Array of Byte ); overload;
    constructor From_Declare_Byte( Bytes : PByte; Count : Byte ); overload;
    constructor From_Declare_Word( Words : Array of Word ); overload;
    constructor From_Declare_Word( Words : PWord; Count : Byte ); overload;
    constructor From_Declare_DWord( DWords : Array of Cardinal ); overload;
    constructor From_Declare_DWord( DWords : PCardinal; Count : Byte ); overload;
    constructor From_Declare_QWord( QWords : Array of UInt64 ); overload;
    constructor From_Declare_QWord( QWords : PUInt64; Count : Byte ); overload;
  end;
  PInstruction = ^TInstruction;
  TInstructionArray = Array of TInstruction;
//{$IF CompilerVersion >= 22} // XE
//  TInstructionList = TList<TInstruction>;
//{$ELSE}
  TInstructionList = class(TObject)
  private
    fItems : Array of TInstruction;
    fID    : UInt64;
    function    GetCount : Integer;
    function    GetItems( Index : Integer ) : TInstruction;
    function    GetPointer : PInstruction;
  public
    constructor Create;
    destructor  Destroy; override;
    procedure   Add( AItem : TInstruction ); overload;
    procedure   Add( AItem : TInstruction; RIP : UInt64 ); overload;
    procedure   AddWithCurrentLabel( AItem : TInstruction );
    procedure   Push( AItem : TInstruction ); overload;
    procedure   Push( AItem : TInstruction; RIP : UInt64 ); overload;
    procedure   Remove( const Index : Integer );
    function    CreateLabel : UInt64;
    procedure   Clear;
    property    Count                   : Integer      read GetCount;
    property    Items[ Index: Integer ] : TInstruction read GetItems; default;
    property    Pointer                 : PInstruction read GetPointer;
  end;
//{$IFEND}

  TConstantOffsets = {$IFDEF UNICODE}record{$ELSE}object{$ENDIF}
    displacement_offset : Byte;
    displacement_size   : Byte;
    immediate_offset    : Byte;
    immediate_size      : Byte;
    immediate_offset2   : Byte;
    immediate_size2     : Byte;
    pad : Array [ 0..1 ] of Byte;

    function HasDisplacement : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function HasImmediate : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
    function HasImmediate2 : Boolean; {$IF CompilerVersion >= 23}inline;{$IFEND}
  end;

  TFormatterOperandOptions = packed record
    flags: Cardinal; // FormatterOperandOptionsFlags
  end;

// GENERATOR-BEGIN: NumberBaseEnum
// GENERATOR-END: NumberBaseEnum

// GENERATOR-BEGIN: NumberBaseRecord
// GENERATOR-END: NumberBaseRecord
  end;

  TNumberFormattingOptions = packed record
    // Number prefix or an empty string
    prefix : PAnsiChar;
    // Number suffix or an empty string
    suffix : PAnsiChar;
    // Digit separator or an empty string to not use a digit separator
    digit_separator : PAnsiChar;
    // Size of a digit group or 0 to not use a digit separator
    digit_group_size : Byte;
    // Number base
    number_base : TNumberBase;
    // Use uppercase hex digits
    uppercase_hex : Boolean;
    // Small hex numbers (-9 .. 9) are shown in decimal
    small_hex_numbers_in_decimal : Boolean;
    // Add a leading zero to hex numbers if there's no prefix and the number starts with hex digits `A-F`
    add_leading_zero_to_hex_numbers : Boolean;
    // If `true`, add leading zeros to numbers, eg. `1h` vs `00000001h`
    leading_zeros : Boolean;
    // If `true`, the number is signed, and if `false` it's an unsigned number
    signed_number : Boolean;
    // Add leading zeros to displacements
    displacement_leading_zeros : Boolean;
  end;

// GENERATOR-BEGIN: RelocKindEnum
// GENERATOR-END: RelocKindEnum

  TRelocInfo = packed record // 8 bytes: iced's RelocInfo.kind is zero-sized (RelocKind has only Offset64, always rkOffset64)
    // Address
    address: UInt64;
  end;

  // Dummy-Arrays
  TBlockEncoderResult_Byte = Array [ 0..0 ] of Byte;
  pBlockEncoderResult_Byte = ^TBlockEncoderResult_Byte;
  TBlockEncoderResult_RelocInfo = Array [ 0..0 ] of TRelocInfo;
  pBlockEncoderResult_RelocInfo = ^TBlockEncoderResult_RelocInfo;
  TBlockEncoderResult_Cardinal = Array [ 0..0 ] of Cardinal;
  pBlockEncoderResult_Cardinal = ^TBlockEncoderResult_Cardinal;
  TBlockEncoderResult_ConstantOffsets = Array [ 0..0 ] of TConstantOffsets;
  pBlockEncoderResult_ConstantOffsets = ^TBlockEncoderResult_ConstantOffsets;

  TBlockEncoderResult = packed record
    // Base IP of all encoded instructions
    rip: UInt64;

    // The bytes of all encoded instructions
    code_buffer : pBlockEncoderResult_Byte;
    code_buffer_len : NativeUInt;

    // If [`BlockEncoderOptions::RETURN_RELOC_INFOS`] option was enabled
    reloc_infos : pBlockEncoderResult_RelocInfo;
    reloc_infos_len : NativeUInt;

    // If [`BlockEncoderOptions::RETURN_NEW_INSTRUCTION_OFFSETS`] option was enabled:
    //
    // Offsets of the instructions relative to the base IP. If the instruction was rewritten to a new instruction
    // (eg. `JE TARGET_TOO_FAR_AWAY` -> `JNE SHORT SKIP ; JMP QWORD PTR [MEM]`), the value `u32::MAX` is stored in that element.
    new_instruction_offsets : pBlockEncoderResult_Cardinal;
    new_instruction_offsets_len : NativeUInt;

    // If [`BlockEncoderOptions::RETURN_CONSTANT_OFFSETS`] option was enabled:
    //
    // Offsets of all constants in the new encoded instructions. If the instruction was rewritten,
    // the `default()` value is stored in the corresponding element.
    constant_offsets : pBlockEncoderResult_ConstantOffsets;
    constant_offsets_len : NativeUInt;
  end;

//type
//  RflagsBits = (
const
    // No bit is set
    rfNONE = $00000000{,};
    // `RFLAGS.OF`
    rfOF = $00000001{,};
    // `RFLAGS.SF`
    rfSF = $00000002{,};
    // `RFLAGS.ZF`
    rfZF = $00000004{,};
    // `RFLAGS.AF`
    rfAF = $00000008{,};
    // `RFLAGS.CF`
    rfCF = $00000010{,};
    // `RFLAGS.PF`
    rfPF = $00000020{,};
    // `RFLAGS.DF`
    rfDF = $00000040{,};
    // `RFLAGS.IF`
    rfIF = $00000080{,};
    // `RFLAGS.AC`
    rfAC = $00000100{,};
    // `UIF`
    rfUIF = $00000200{,};
    // FPU status word bit `C0`
    rfC0 = $00000400{,};
    // FPU status word bit `C1`
    rfC1 = $00000800{,};
    // FPU status word bit `C2`
    rfC2 = $00001000{,};
    // FPU status word bit `C3`
    rfC3 = $00002000;
//  );

type
// GENERATOR-BEGIN: OpAccessEnum
// GENERATOR-END: OpAccessEnum

// GENERATOR-BEGIN: OpAccessRecord
// GENERATOR-END: OpAccessRecord
  end;

  TUsedMemory = {$IFDEF UNICODE}packed record{$ELSE}object{$ENDIF}
    displacement : UInt64;
    segment      : TRegister;
    base         : TRegister;
    index        : TRegister;
    scale        : Byte;
    memory_size  : TMemorySize;
    access       : TOpAccess;
    address_size : TCodeSize;
    vsib_size    : Byte;

    function AsString : String; {$IF CompilerVersion >= 23}inline;{$IFEND}
  end;

const
  UsedMemoryMaxEntries = 255;
type
  TUsedMemoryArray = packed record
    Entries : Array [ 0..UsedMemoryMaxEntries-1 ] of TUsedMemory;
    Count   : Byte;
  end;

  TUsedRegister = {$IFDEF UNICODE}packed record{$ELSE}object{$ENDIF}
    register_ : TRegister;
    access    : TOpAccess;

    function AsString : String; {$IF CompilerVersion >= 23}inline;{$IFEND}
  end;

const
  MAX_OP_COUNT = 5;
  UsedRegisterMaxEntries = 100;
type
  TUsedRegisterArray = packed record
    Entries : Array [ 0..UsedRegisterMaxEntries-1 ] of TUsedRegister;
    Count   : Byte;
  end;

  TInstructionInfo = packed record
    used_registers        : TUsedRegisterArray;
    used_memory_locations : TUsedMemoryArray;
    op_accesses           : packed Array [ 0..MAX_OP_COUNT-1 ] of TOpAccess;
  end;

const
//  InstructionInfoOptions = (
    // No option is enabled
    iioNONE = 0{,};
    // Don't include memory usage, i.e., [`InstructionInfo::used_memory()`] will return an empty vector. All
    // registers that are used by memory operands are still returned by [`InstructionInfo::used_registers()`].
    //
    // [`InstructionInfo::used_memory()`]: struct.InstructionInfo.html#method.used_memory
    // [`InstructionInfo::used_registers()`]: struct.InstructionInfo.html#method.used_registers
    iioNO_MEMORY_USAGE = $00000001{,};
    // Don't include register usage, i.e., [`InstructionInfo::used_registers()`] will return an empty vector
    //
    // [`InstructionInfo::used_registers()`]: struct.InstructionInfo.html#method.used_registers
    iioNO_REGISTER_USAGE = $00000002;
//  );

type
// GENERATOR-BEGIN: FormatterTextKindEnum
// GENERATOR-END: FormatterTextKindEnum

// GENERATOR-BEGIN: FormatterTextKindRecord
// GENERATOR-END: FormatterTextKindRecord
  end;

// GENERATOR-BEGIN: RepPrefixKindEnum
// GENERATOR-END: RepPrefixKindEnum

// GENERATOR-BEGIN: RepPrefixKindRecord
// GENERATOR-END: RepPrefixKindRecord
  end;

// GENERATOR-BEGIN: MemorySizeOptionsEnum
// GENERATOR-END: MemorySizeOptionsEnum

// GENERATOR-BEGIN: MemorySizeOptionsRecord
// GENERATOR-END: MemorySizeOptionsRecord
  end;

// GENERATOR-BEGIN: CC_bEnum
// GENERATOR-END: CC_bEnum

// GENERATOR-BEGIN: CC_aeEnum
// GENERATOR-END: CC_aeEnum

// GENERATOR-BEGIN: CC_eEnum
// GENERATOR-END: CC_eEnum

// GENERATOR-BEGIN: CC_neEnum
// GENERATOR-END: CC_neEnum

// GENERATOR-BEGIN: CC_beEnum
// GENERATOR-END: CC_beEnum

// GENERATOR-BEGIN: CC_aEnum
// GENERATOR-END: CC_aEnum

// GENERATOR-BEGIN: CC_pEnum
// GENERATOR-END: CC_pEnum

// GENERATOR-BEGIN: CC_npEnum
// GENERATOR-END: CC_npEnum

// GENERATOR-BEGIN: CC_lEnum
// GENERATOR-END: CC_lEnum

// GENERATOR-BEGIN: CC_geEnum
// GENERATOR-END: CC_geEnum

// GENERATOR-BEGIN: CC_leEnum
// GENERATOR-END: CC_leEnum

// GENERATOR-BEGIN: CC_gEnum
// GENERATOR-END: CC_gEnum

  TDecoderCallback = procedure( const Instruction: TInstruction; var Stop : Boolean; UserData : Pointer ); cdecl;
  TDecoderFormatCallback = procedure( const Instruction: TInstruction; Formatted : PAnsiChar; Size : NativeUInt; var Stop : Boolean; UserData : Pointer ); cdecl;
  TSymbolResolverCallback = function( const Instruction: TInstruction; Operand: Cardinal; InstructionOperand : Cardinal; Address: UInt64; Size: Cardinal; UserData : Pointer = nil ) : PAnsiChar; cdecl;
  TFormatterOptionsProviderCallback = procedure( const Instruction: TInstruction; Operand: Cardinal; InstructionOperand : Cardinal; var Options: TFormatterOperandOptions; var NumberOptions: TNumberFormattingOptions; UserData : Pointer = nil ); cdecl;
  TFormatterOutputCallback = procedure( Text : PAnsiChar; Kind : TFormatterTextKind; UserData : Pointer = nil ); cdecl;

const
  CODE_SIZE_MASK          : Cardinal = $00000003;
  CODE_SIZE_SHIFT         : Cardinal = $00000012;
  EQUALS_IGNORE_MASK      : Cardinal = $000C0000;
  LOCK_PREFIX             : Cardinal = $80000000;
  REPNE_PREFIX            : Cardinal = $40000000;
  REPE_PREFIX             : Cardinal = $20000000;
  SEGMENT_PREFIX_MASK     : Cardinal = $00000007;
  SEGMENT_PREFIX_SHIFT    : Cardinal = $00000005;
  BROADCAST               : Cardinal = $04000000;
  OP_MASK_MASK            : Cardinal = $00000007;
  OP_MASK_SHIFT           : Cardinal = $0000000F;
  ZEROING_MASKING         : Cardinal = $10000000;
  ROUNDING_CONTROL_MASK   : Cardinal = $00000007;
  ROUNDING_CONTROL_SHIFT  : Cardinal = $0000000C;
  SUPPRESS_ALL_EXCEPTIONS : Cardinal = $08000000;
  EVICTION_HINT           : Cardinal = $80000000;
  MVEX_REG_MEM_CONV_SHIFT : Cardinal = $00000010;
  MVEX_REG_MEM_CONV_MASK  : Cardinal = $0000001F;
  DATA_LENGTH_MASK        : Cardinal = $0000000F;
  DATA_LENGTH_SHIFT       : Cardinal = $00000008;

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
function MemoryOperand_New( Base: TRegisterType; Index: TRegisterType; Scale: Cardinal; Displacement: Int64; DisplSize : Cardinal; IsBroadcast : Boolean; SegmentPrefix : TRegisterType ) : TMemoryOperand; {$IF CompilerVersion >= 23}inline;{$IFEND}
function MemoryOperand_With_Base_Index_Scale_Bcst_Seg( Base: TRegisterType; Index: TRegisterType; Scale: Cardinal; IsBroadcast : Boolean; SegmentPrefix : TRegisterType ) : TMemoryOperand; {$IF CompilerVersion >= 23}inline;{$IFEND}
function MemoryOperand_With_Base_Displ_Size_Bcst_Seg( Base: TRegisterType; Displacement: Int64; DisplSize : Cardinal; IsBroadcast : Boolean; SegmentPrefix : TRegisterType ) : TMemoryOperand; {$IF CompilerVersion >= 23}inline;{$IFEND}
function MemoryOperand_With_Index_Scale_Displ_Size_Bcst_Seg( Index: TRegisterType; Scale: Cardinal; Displacement: Int64; DisplSize : Cardinal; IsBroadcast : Boolean; SegmentPrefix : TRegisterType ) : TMemoryOperand; {$IF CompilerVersion >= 23}inline;{$IFEND}
function MemoryOperand_With_Base_Displ_Bcst_Seg( Base: TRegisterType; Displacement: Int64; IsBroadcast : Boolean; SegmentPrefix : TRegisterType ) : TMemoryOperand; {$IF CompilerVersion >= 23}inline;{$IFEND}
function MemoryOperand_With_Base_Index_Scale_DisplSize( Base: TRegisterType; Index: TRegisterType; Scale: Cardinal; Displacement: Int64; DisplSize : Cardinal ) : TMemoryOperand; {$IF CompilerVersion >= 23}inline;{$IFEND}
function MemoryOperand_With_Base_Index_Scale( Base: TRegisterType; Index: TRegisterType; Scale: Cardinal ) : TMemoryOperand; {$IF CompilerVersion >= 23}inline;{$IFEND}
function MemoryOperand_With_Base_Index( Base: TRegisterType; Index: TRegisterType ) : TMemoryOperand; {$IF CompilerVersion >= 23}inline;{$IFEND}
function MemoryOperand_With_Base_Displ_Size( Base: TRegisterType; Displacement: Int64; DisplSize : Cardinal ) : TMemoryOperand; {$IF CompilerVersion >= 23}inline;{$IFEND}
function MemoryOperand_With_Index_Scale_Displ_Size( Index: TRegisterType; Scale: Cardinal; Displacement: Int64; DisplSize : Cardinal ) : TMemoryOperand; {$IF CompilerVersion >= 23}inline;{$IFEND}
function MemoryOperand_With_Base_Displ( Base: TRegisterType; Displacement: Int64 ) : TMemoryOperand; {$IF CompilerVersion >= 23}inline;{$IFEND}
function MemoryOperand_With_Base( Base: TRegisterType ) : TMemoryOperand; {$IF CompilerVersion >= 23}inline;{$IFEND}
function MemoryOperand_With_Displ( Displacement: Int64; DisplSize : Cardinal ) : TMemoryOperand; {$IF CompilerVersion >= 23}inline;{$IFEND}

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
// GENERATOR-BEGIN: InstrCreateGlobal
// GENERATOR-END: InstrCreateGlobal
function Instruction_With_Declare_Byte_( Bytes : Array of Byte ) : TInstruction; overload;
function Instruction_With_Declare_Byte_( Bytes : PByte; Count : Byte ) : TInstruction; overload; {$IF CompilerVersion >= 23}inline;{$IFEND}
function Instruction_With_Declare_Word_( Words : Array of Word ) : TInstruction; overload;
function Instruction_With_Declare_Word_( Words : PWord; Count : Byte ) : TInstruction; overload; {$IF CompilerVersion >= 23}inline;{$IFEND}
function Instruction_With_Declare_DWord_( DWords : Array of Cardinal ) : TInstruction; overload;
function Instruction_With_Declare_DWord_( DWords : PCardinal; Count : Byte ) : TInstruction; overload; {$IF CompilerVersion >= 23}inline;{$IFEND}
function Instruction_With_Declare_QWord_( QWords : Array of UInt64 ) : TInstruction; overload;
function Instruction_With_Declare_QWord_( QWords : PUInt64; Count : Byte ) : TInstruction; overload; {$IF CompilerVersion >= 23}inline;{$IFEND}

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
implementation

uses
  SysUtils,
  uIced.Imports;

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
// TDecoderError (Record)
// GENERATOR-BEGIN: DecoderErrorRecordImpl
// GENERATOR-END: DecoderErrorRecordImpl

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
// TNumberBase (Record)
// GENERATOR-BEGIN: NumberBaseRecordImpl
// GENERATOR-END: NumberBaseRecordImpl

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
// TIcedSpecializedFormatterOptions (Record)
function TIcedSpecializedFormatterOptions.Options : Byte;
begin
  result := 0;
  if ENABLE_SYMBOL_RESOLVER then
    result := result OR 4;
  if ENABLE_DB_DW_DD_DQ then
    result := result OR 2;
  if verify_output_has_enough_bytes_left then
    result := result OR 1;
end;

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
// RFlag (Record)
function TRFlag.IsNone : Boolean;
begin
  result := ( Value = rfNone );
end;

function TRFlag.OF_ : Boolean;
begin
  result := ( ( Value AND rfOF ) <> 0 );
end;

function TRFlag.SF : Boolean;
begin
  result := ( ( Value AND rfSF ) <> 0 );
end;

function TRFlag.ZF : Boolean;
begin
  result := ( ( Value AND rfZF ) <> 0 );
end;

function TRFlag.AF : Boolean;
begin
  result := ( ( Value AND rfAF ) <> 0 );
end;

function TRFlag.CF : Boolean;
begin
  result := ( ( Value AND rfCF ) <> 0 );
end;

function TRFlag.PF : Boolean;
begin
  result := ( ( Value AND rfPF ) <> 0 );
end;

function TRFlag.DF : Boolean;
begin
  result := ( ( Value AND rfDF ) <> 0 );
end;

function TRFlag.IF_ : Boolean;
begin
  result := ( ( Value AND rfIF ) <> 0 );
end;

function TRFlag.AC : Boolean;
begin
  result := ( ( Value AND rfAC ) <> 0 );
end;

function TRFlag.UIF : Boolean;
begin
  result := ( ( Value AND rfUIF ) <> 0 );
end;

function TRFlag.AsString : String;
begin
  result := '';

  if ( ( Value AND rfOF ) <> 0 ) then
    result := result + ', OF';
  if ( ( Value AND rfSF ) <> 0 ) then
    result := result + ', SF';
  if ( ( Value AND rfZF ) <> 0 ) then
    result := result + ', ZF';
  if ( ( Value AND rfAF ) <> 0 ) then
    result := result + ', AF';
  if ( ( Value AND rfCF ) <> 0 ) then
    result := result + ', CF';
  if ( ( Value AND rfPF ) <> 0 ) then
    result := result + ', PF';
  if ( ( Value AND rfDF ) <> 0 ) then
    result := result + ', DF';
  if ( ( Value AND rfIF ) <> 0 ) then
    result := result + ', IF';
  if ( ( Value AND rfAC ) <> 0 ) then
    result := result + ', AC';
  if ( ( Value AND rfUIF ) <> 0 ) then
    result := result + ', UIF';

  if ( Result <> '' ) then
    result := Copy( Result, 3, Length( result )-2 )
  else
    result := '---';
end;

// RFlags (Record)
function TRFlags.ReadAsString : String;
begin
  if ( Read.Value <> rfNONE ) then
    result := Read.AsString
  else
    result := '';
end;

function TRFlags.WrittenAsString : String;
begin
  if ( Written.Value <> rfNONE ) then
    result := Written.AsString
  else
    result := '';
end;

function TRFlags.ClearedAsString : String;
begin
  if ( Cleared.Value <> rfNONE ) then
    result := Cleared.AsString
  else
    result := '';
end;

function TRFlags.SetAsString : String;
begin
  if ( Set_.Value <> rfNONE ) then
    result := Set_.AsString
  else
    result := '';
end;

function TRFlags.UndefinedAsString : String;
begin
  if ( Undefined.Value <> rfNONE ) then
    result := Undefined.AsString
  else
    result := '';
end;

function TRFlags.ModifiedAsString : String;
begin
  if ( Modified.Value <> rfNONE ) then
    result := Modified.AsString
  else
    result := '';
end;

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
// TOpCodeInfo (Record)
function TOpCodeInfo.OpCodeString : String;
var
  tOutput : Array [ 0..255 ] of AnsiChar;
begin
  FillChar( tOutput[ 0 ], Length( tOutput ), 0 );
  OpCodeInfo_OpCodeString( Code, @tOutput[ 0 ], Length( tOutput ) );
  result := String( tOutput );

//  result := string( op_code_string );
end;

function TOpCodeInfo.InstructionString : String;
var
  tOutput : Array [ 0..255 ] of AnsiChar;
begin
  FillChar( tOutput[ 0 ], Length( tOutput ), 0 );
  OpCodeInfo_InstructionString( Code, @tOutput[ 0 ], Length( tOutput ) );
  result := String( tOutput );

//  result := string( InstructionString );
end;

function TOpCodeInfo.Mnemonic : TMnemonic;
begin
  result := TCode( Code ).Mnemonic;
end;

function TOpCodeInfo.Mode16 : Boolean;
begin
  result := OpCodeInfo_Mode16( Code );
end;

function TOpCodeInfo.Mode32 : Boolean;
begin
  result := OpCodeInfo_Mode32( Code );
end;

function TOpCodeInfo.Mode64 : Boolean;
begin
  result := OpCodeInfo_Mode64( Code );
end;

function TOpCodeInfo.IsAvailableInMode( Bitness : Cardinal ) : Boolean;
begin
  case Bitness of
    16 : result := Mode16;
    32 : result := Mode32;
    64 : result := Mode64;
  else
    result := False;
  end;
end;

function TOpCodeInfo.IsAvailableInMode( Bitness : TIcedBitness ) : Boolean;
begin
  case Bitness of
    bt16 : result := Mode16;
    bt32 : result := Mode32;
    bt64 : result := Mode64;
  else
    result := False;
  end;
end;

function TOpCodeInfo.IsInstruction : Boolean;
begin
  result := NOT ( ( Code <= DeclareQword ) OR ( Code = Zero_bytes ) );
end;

function TOpCodeInfo.Fwait : Boolean;
begin
  result := OpCodeInfo_Fwait( Code );
end;

function TOpCodeInfo.W : Cardinal;
begin
  result := OpCodeInfo_W( Code );
end;

function TOpCodeInfo.IsLig : Boolean;
begin
  result := OpCodeInfo_IsLig( Code );
end;

function TOpCodeInfo.IsWig : Boolean;
begin
  result := OpCodeInfo_IsWig( Code );
end;

function TOpCodeInfo.IsWig32 : Boolean;
begin
  result := OpCodeInfo_IsWig32( Code );
end;

function TOpCodeInfo.IsRmGroup : Boolean;
begin
  result := ( rm_group_index >= 0 );
end;

function TOpCodeInfo.IsGroup : Boolean;
begin
  result := ( group_index >= 0 );
end;

function TOpCodeInfo.MvexEhBit : TMvexEHBit;
begin
  result := OpCodeInfo_MvexEhBit( Code );
end;

function TOpCodeInfo.MvexCanUseEvictionHint : Boolean;
begin
  result := OpCodeInfo_MvexCanUseEvictionHint( Code );
end;

function TOpCodeInfo.MvexCanUseImmRoundingControl : Boolean;
begin
  result := OpCodeInfo_MvexCanUseImmRoundingControl( Code );
end;

function TOpCodeInfo.MvexIgnoresOpMaskRegister : Boolean;
begin
  result := OpCodeInfo_MvexIgnoresOpMaskRegister( Code );
end;

function TOpCodeInfo.MvexNoSaeRc : Boolean;
begin
  result := OpCodeInfo_MvexNoSaeRc( Code );
end;

function TOpCodeInfo.MvexTupleTypeLutKind : TMvexTupleTypeLutKind;
begin
  result := OpCodeInfo_MvexTupleTypeLutKind( Code );
end;

function TOpCodeInfo.MvexConversionFunc : TMvexConvFn;
begin
  result := OpCodeInfo_MvexConversionFunc( Code );
end;

function TOpCodeInfo.MvexValidConversionFuncsMask : Byte;
begin
  result := OpCodeInfo_MvexValidConversionFuncsMask( Code );
end;

function TOpCodeInfo.MvexValidSwizzleFuncsMask : Byte;
begin
  result := OpCodeInfo_MvexValidSwizzleFuncsMask( Code );
end;

function TOpCodeInfo.MemorySize : TMemorySize;
begin
  result := OpCodeInfo_MemorySize( Code );
end;

function TOpCodeInfo.BroadcastMemorySize : TMemorySize;
begin
  result := OpCodeInfo_BroadcastMemorySize( Code );
end;

function TOpCodeInfo.CanBroadcast : Boolean;
begin
  result := OpCodeInfo_CanBroadcast( Code );
end;

function TOpCodeInfo.CanUseRoundingControl : Boolean;
begin
  result := OpCodeInfo_CanUseRoundingControl( Code );
end;

function TOpCodeInfo.CanSuppressAllExceptions : Boolean;
begin
  result := OpCodeInfo_CanSuppressAllExceptions( Code );
end;

function TOpCodeInfo.CanUseOpMaskRegister : Boolean;
begin
  result := OpCodeInfo_CanUseOpMaskRegister( Code );
end;

function TOpCodeInfo.RequireOpMaskRegister : Boolean;
begin
  result := OpCodeInfo_RequireOpMaskRegister( Code );
end;

function TOpCodeInfo.CanUseZeroingMasking : Boolean;
begin
  result := OpCodeInfo_CanUseZeroingMasking( Code );
end;

function TOpCodeInfo.CanUseLockPrefix : Boolean;
begin
  result := OpCodeInfo_CanUseLockPrefix( Code );
end;

function TOpCodeInfo.CanUseXacquirePrefix : Boolean;
begin
  result := OpCodeInfo_CanUseXacquirePrefix( Code );
end;

function TOpCodeInfo.CanUseXreleasePrefix : Boolean;
begin
  result := OpCodeInfo_CanUseXreleasePrefix( Code );
end;

function TOpCodeInfo.CanUseRepPrefix : Boolean;
begin
  result := OpCodeInfo_CanUseRepPrefix( Code );
end;

function TOpCodeInfo.CanUseRepnePrefix : Boolean;
begin
  result := OpCodeInfo_CanUseRepnePrefix( Code );
end;

function TOpCodeInfo.CanUseBndPrefix : Boolean;
begin
  result := OpCodeInfo_CanUseBndPrefix( Code );
end;

function TOpCodeInfo.CanUseHintTakenPrefix : Boolean;
begin
  result := OpCodeInfo_CanUseHintTakenPrefix( Code );
end;

function TOpCodeInfo.CanUseNotrackPrefix : Boolean;
begin
  result := OpCodeInfo_CanUseNotrackPrefix( Code );
end;

function TOpCodeInfo.IgnoresRoundingControl : Boolean;
begin
  result := OpCodeInfo_IgnoresRoundingControl( Code );
end;

function TOpCodeInfo.AmdLockRegBit : Boolean;
begin
  result := OpCodeInfo_AmdLockRegBit( Code );
end;

function TOpCodeInfo.DefaultOpSize64 : Boolean;
begin
  result := OpCodeInfo_DefaultOpSize64( Code );
end;

function TOpCodeInfo.ForceOpSize64 : Boolean;
begin
  result := OpCodeInfo_ForceOpSize64( Code );
end;

function TOpCodeInfo.IntelForceOpSize64 : Boolean;
begin
  result := OpCodeInfo_IntelForceOpSize64( Code );
end;

function TOpCodeInfo.MustBeCpl0 : Boolean;
begin
  result := OpCodeInfo_MustBeCpl0( Code );
end;

function TOpCodeInfo.Cpl0 : Boolean;
begin
  result := OpCodeInfo_Cpl0( Code );
end;

function TOpCodeInfo.Cpl1 : Boolean;
begin
  result := OpCodeInfo_Cpl1( Code );
end;

function TOpCodeInfo.Cpl2 : Boolean;
begin
  result := OpCodeInfo_Cpl2( Code );
end;

function TOpCodeInfo.Cpl3 : Boolean;
begin
  result := OpCodeInfo_Cpl3( Code );
end;

function TOpCodeInfo.IsInputOutput : Boolean;
begin
  result := OpCodeInfo_IsInputOutput( Code );
end;

function TOpCodeInfo.IsNop : Boolean;
begin
  result := OpCodeInfo_IsNop( Code );
end;

function TOpCodeInfo.IsReservedNop : Boolean;
begin
  result := OpCodeInfo_IsReservedNop( Code );
end;

function TOpCodeInfo.IsSerializingIntel : Boolean;
begin
  result := OpCodeInfo_IsSerializingIntel( Code );
end;

function TOpCodeInfo.IsSerializingAmd : Boolean;
begin
  result := OpCodeInfo_IsSerializingAmd( Code );
end;

function TOpCodeInfo.MayRequireCpl0 : Boolean;
begin
  result := OpCodeInfo_MayRequireCpl0( Code );
end;

function TOpCodeInfo.IsCetTracked : Boolean;
begin
  result := OpCodeInfo_IsCetTracked( Code );
end;

function TOpCodeInfo.IsNonTemporal : Boolean;
begin
  result := OpCodeInfo_IsNonTemporal( Code );
end;

function TOpCodeInfo.IsFpuNoWait : Boolean;
begin
  result := OpCodeInfo_IsFpuNoWait( Code );
end;

function TOpCodeInfo.IgnoresModBits : Boolean;
begin
  result := OpCodeInfo_IgnoresModBits( Code );
end;

function TOpCodeInfo.No66 : Boolean;
begin
  result := OpCodeInfo_No66( Code );
end;

function TOpCodeInfo.Nfx : Boolean;
begin
  result := OpCodeInfo_Nfx( Code );
end;

function TOpCodeInfo.RequiresUniqueRegNums : Boolean;
begin
  result := OpCodeInfo_RequiresUniqueRegNums( Code );
end;

function TOpCodeInfo.RequiresUniqueDestRegNum : Boolean;
begin
  result := OpCodeInfo_RequiresUniqueDestRegNum( Code );
end;

function TOpCodeInfo.IsPrivileged : Boolean;
begin
  result := OpCodeInfo_IsPrivileged( Code );
end;

function TOpCodeInfo.IsSaveRestore : Boolean;
begin
  result := OpCodeInfo_IsSaveRestore( Code );
end;

function TOpCodeInfo.IsStackInstruction : Boolean;
begin
  result := OpCodeInfo_IsStackInstruction( Code );
end;

function TOpCodeInfo.IgnoresSegment : Boolean;
begin
  result := OpCodeInfo_IgnoresSegment( Code );
end;

function TOpCodeInfo.IsOpMaskReadWrite : Boolean;
begin
  result := OpCodeInfo_IsOpMaskReadWrite( Code );
end;

function TOpCodeInfo.RealMode : Boolean;
begin
  result := OpCodeInfo_RealMode( Code );
end;

function TOpCodeInfo.ProtectedMode : Boolean;
begin
  result := OpCodeInfo_ProtectedMode( Code );
end;

function TOpCodeInfo.Virtual8086Mode : Boolean;
begin
  result := OpCodeInfo_Virtual8086Mode( Code );
end;

function TOpCodeInfo.CompatibilityMode : Boolean;
begin
  result := OpCodeInfo_CompatibilityMode( Code );
end;

function TOpCodeInfo.LongMode : Boolean;
begin
  result := OpCodeInfo_LongMode( Code );
end;

function TOpCodeInfo.UseOutsideSmm : Boolean;
begin
  result := OpCodeInfo_UseOutsideSmm( Code );
end;

function TOpCodeInfo.UseInSmm : Boolean;
begin
  result := OpCodeInfo_UseInSmm( Code );
end;

function TOpCodeInfo.UseOutsideEnclaveSgx : Boolean;
begin
  result := OpCodeInfo_UseOutsideEnclaveSgx( Code );
end;

function TOpCodeInfo.UseInEnclaveSgx1 : Boolean;
begin
  result := OpCodeInfo_UseInEnclaveSgx1( Code );
end;

function TOpCodeInfo.UseInEnclaveSgx2 : Boolean;
begin
  result := OpCodeInfo_UseInEnclaveSgx2( Code );
end;

function TOpCodeInfo.UseOutsideVmxOp : Boolean;
begin
  result := OpCodeInfo_UseOutsideVmxOp( Code );
end;

function TOpCodeInfo.UseInVmxRootOp : Boolean;
begin
  result := OpCodeInfo_UseInVmxRootOp( Code );
end;

function TOpCodeInfo.UseInVmxNonRootOp : Boolean;
begin
  result := OpCodeInfo_UseInVmxNonRootOp( Code );
end;

function TOpCodeInfo.UseOutsideSeam : Boolean;
begin
  result := OpCodeInfo_UseOutsideSeam( Code );
end;

function TOpCodeInfo.UseInSeam : Boolean;
begin
  result := OpCodeInfo_UseInSeam( Code );
end;

function TOpCodeInfo.TdxNonRootGenUd : Boolean;
begin
  result := OpCodeInfo_TdxNonRootGenUd( Code );
end;

function TOpCodeInfo.TdxNonRootGenVe : Boolean;
begin
  result := OpCodeInfo_TdxNonRootGenVe( Code );
end;

function TOpCodeInfo.TdxNonRootMayGenEx : Boolean;
begin
  result := OpCodeInfo_TdxNonRootMayGenEx( Code );
end;

function TOpCodeInfo.IntelVMExit : Boolean;
begin
  result := OpCodeInfo_IntelVMExit( Code );
end;

function TOpCodeInfo.IntelMayVMExit : Boolean;
begin
  result := OpCodeInfo_IntelMayVMExit( Code );
end;

function TOpCodeInfo.IntelSmmVMExit : Boolean;
begin
  result := OpCodeInfo_IntelSmmVMExit( Code );
end;

function TOpCodeInfo.AmdVMExit : Boolean;
begin
  result := OpCodeInfo_AmdVMExit( Code );
end;

function TOpCodeInfo.AmdMayVMExit : Boolean;
begin
  result := OpCodeInfo_AmdMayVMExit( Code );
end;

function TOpCodeInfo.TsxAbort : Boolean;
begin
  result := OpCodeInfo_TsxAbort( Code );
end;

function TOpCodeInfo.TsxImplAbort : Boolean;
begin
  result := OpCodeInfo_TsxImplAbort( Code );
end;

function TOpCodeInfo.TsxMayAbort : Boolean;
begin
  result := OpCodeInfo_TsxMayAbort( Code );
end;

function TOpCodeInfo.IntelDecoder16 : Boolean;
begin
  result := OpCodeInfo_IntelDecoder16( Code );
end;

function TOpCodeInfo.IntelDecoder32 : Boolean;
begin
  result := OpCodeInfo_IntelDecoder32( Code );
end;

function TOpCodeInfo.IntelDecoder64 : Boolean;
begin
  result := OpCodeInfo_IntelDecoder64( Code );
end;

function TOpCodeInfo.AmdDecoder16 : Boolean;
begin
  result := OpCodeInfo_AmdDecoder16( Code );
end;

function TOpCodeInfo.AmdDecoder32 : Boolean;
begin
  result := OpCodeInfo_AmdDecoder32( Code );
end;

function TOpCodeInfo.AmdDecoder64 : Boolean;
begin
  result := OpCodeInfo_AmdDecoder64( Code );
end;

function TOpCodeInfo.DecoderOption : Cardinal;
begin
  result := OpCodeInfo_DecoderOption( Code );
end;

function TOpCodeInfo.OpCodeLen : Cardinal;
begin
  result := OpCodeInfo_OpCodeLen( Code );
end;

function TOpCodeInfo.OPCount : Cardinal;
begin
  result := OpCodeInfo_OPCount( Code );
end;

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
// TCode (Record)
// GENERATOR-BEGIN: CodeRecordImpl
// GENERATOR-END: CodeRecordImpl

function TCode.Mnemonic : TMnemonic;
begin
  result := Code_Mnemonic( Code );
end;

function TCode.OPCode : TOpCodeInfo;
begin
  Code_OPCode( Code, result );
end;

function TCode.Encoding : TEncodingKind;
begin
  result := Code_Encoding( Code );
end;

function TCode.CPUidFeature : TCPUIDFeaturesArray;
begin
  Code_CPUidFeature( Code, result );
end;

function TCode.FlowControl : TFlowControl;
begin
  result := Code_FlowControl( Code );
end;

function TCode.IsPrivileged : Boolean;
begin
  result := Code_IsPrivileged( Code );
end;

function TCode.IsStackInstruction : Boolean;
begin
  result := Code_IsStackInstruction( Code );
end;

function TCode.IsSaveRestoreInstruction : Boolean;
begin
  result := Code_IsSaveRestoreInstruction( Code );
end;

function TCode.IsJccShort : Boolean;
begin
  result := Code_IsJccShort( Code );
end;

function TCode.IsJmpShort : Boolean;
begin
  result := Code_IsJmpShort( Code );
end;

function TCode.IsJmpShortOrNear : Boolean;
begin
  result := Code_IsJmpShortOrNear( Code );
end;

function TCode.IsJmpNear : Boolean;
begin
  result := Code_IsJmpNear( Code );
end;

function TCode.IsJmpFar : Boolean;
begin
  result := Code_IsJmpFar( Code );
end;

function TCode.IsCallNear : Boolean;
begin
  result := Code_IsCallNear( Code );
end;

function TCode.IsCallFar : Boolean;
begin
  result := Code_IsCallFar( Code );
end;

function TCode.IsJmpNearIndirect : Boolean;
begin
  result := Code_IsJmpNearIndirect( Code );
end;

function TCode.IsJmpFarIndirect : Boolean;
begin
  result := Code_IsJmpFarIndirect( Code );
end;

function TCode.IsCallNearIndirect : Boolean;
begin
  result := Code_IsCallNearIndirect( Code );
end;

function TCode.IsCallFarIndirect : Boolean;
begin
  result := Code_IsCallFarIndirect( Code );
end;

function TCode.IsJkccShortOrNear : Boolean;
begin
  result := ( Code = VEX_KNC_Jkzd_kr_rel8_64 ) OR ( Code = VEX_KNC_Jknzd_kr_rel8_64 ) OR ( Code = VEX_KNC_Jkzd_kr_rel32_64 ) OR ( Code = VEX_KNC_Jknzd_kr_rel32_64 );
end;

function TCode.IsJkccNear : Boolean;
begin
  result := ( Code = VEX_KNC_Jkzd_kr_rel32_64 ) OR ( Code = VEX_KNC_Jknzd_kr_rel32_64 );
end;

function TCode.IsJkccShort : Boolean;
begin
  result := ( Code = VEX_KNC_Jkzd_kr_rel8_64 ) OR ( Code = VEX_KNC_Jknzd_kr_rel8_64 );
end;

function TCode.ConditionCode : TConditionCode;
begin
  result := Code_ConditionCode( Code );
end;

function TCode.IsStringInstruction : Boolean;
begin
  result := ( Code = Insb_m8_DX ) OR ( Code = Insw_m16_DX ) OR ( Code = Insd_m32_DX ) OR
            ( Code = Outsb_DX_m8 ) OR ( Code = Outsw_DX_m16 ) OR ( Code = Outsd_DX_m32 ) OR
            ( Code = Movsb_m8_m8 ) OR ( Code = Movsw_m16_m16 ) OR ( Code = Movsd_m32_m32 ) OR
            ( Code = Movsq_m64_m64 ) OR ( Code = Cmpsb_m8_m8 ) OR ( Code = Cmpsw_m16_m16 ) OR
            ( Code = Cmpsd_m32_m32 ) OR ( Code = Cmpsq_m64_m64 ) OR ( Code = Stosb_m8_AL ) OR
            ( Code = Stosw_m16_AX ) OR ( Code = Stosd_m32_EAX ) OR ( Code = Stosq_m64_RAX ) OR

            ( Code = Lodsb_AL_m8 ) OR ( Code = Lodsw_AX_m16 ) OR ( Code = Lodsd_EAX_m32 ) OR
            ( Code = Lodsq_RAX_m64 ) OR ( Code = Scasb_AL_m8 ) OR ( Code = Scasw_AX_m16 ) OR
            ( Code = Scasd_EAX_m32 ) OR ( Code = Scasq_RAX_m64 );
end;

function TCode.IsJcxShort : Boolean;
begin
  result := Code_IsJcxShort( Code );
end;

function TCode.IsLoopCC : Boolean;
begin
  result := Code_IsLoopCC( Code );
end;

function TCode.IsLoop : Boolean;
begin
  result := Code_IsLoop( Code );
end;

function TCode.IsJccShortOrNear : Boolean;
begin
  result := Code_IsJccShortOrNear( Code );
end;

function TCode.NegateConditionCode : TCode;
begin
  result := Code_NegateConditionCode( Code );
end;

function TCode.AsShortBranch : TCode;
begin
  result := Code_AsShortBranch( Code );
end;

function TCode.AsNearBranch : TCode;
begin
  result := Code_AsNearBranch( Code );
end;

function TCode.IgnoresSegment : Boolean;
begin
  result := ( Code = Lea_r16_m ) OR ( Code = Lea_r32_m ) OR ( Code = Lea_r64_m ) OR
            ( Code = Bndcl_bnd_rm32 ) OR ( Code = Bndcl_bnd_rm64 ) OR ( Code = Bndcu_bnd_rm32 ) OR
            ( Code = Bndcu_bnd_rm64 ) OR ( Code = Bndmk_bnd_m32 ) OR ( Code = Bndmk_bnd_m64 ) OR
            ( Code = Bndcn_bnd_rm32 ) OR ( Code = Bndcn_bnd_rm64 );
end;

function TCode.IgnoresIndex : Boolean;
begin
  result := ( Code = Bndldx_bnd_mib ) OR ( Code = Bndstx_mib_bnd );
end;

function TCode.IsTileStrideIndex : Boolean;
begin
  result := ( Code = VEX_Tileloaddt1_tmm_sibmem ) OR ( Code = VEX_Tilestored_sibmem_tmm ) OR ( Code = VEX_Tileloadd_tmm_sibmem );
end;

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
// TMnemonic (Record)
// GENERATOR-BEGIN: MnemonicRecordImpl
// GENERATOR-END: MnemonicRecordImpl

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
// TRegister (Record)
// GENERATOR-BEGIN: RegisterRecordImpl
// GENERATOR-END: RegisterRecordImpl

function TRegister.Base : TRegister;
begin
  result := Register_Base( Self.Register );
end;

function TRegister.Number : NativeUInt;
begin
  result := Register_Number( Self.Register );
end;

function TRegister.FullRegister : TRegister;
begin
  result := Register_FullRegister( Self.Register );
end;

function TRegister.FullRegister32 : TRegister;
begin
  result := Register_FullRegister32( Self.Register );
end;

function TRegister.Size : NativeUInt;
begin
  result := Register_Size( Self.Register );
end;

function TRegister.IsSegmentRegister : Boolean;
begin
  result := ( ES <= self.Register ) AND ( self.Register <= GS );
end;

function TRegister.IsGPR : Boolean;
begin
  result := ( AL <= self.Register ) AND ( self.Register <= R15 );
end;

function TRegister.IsGPR8 : Boolean;
begin
  result := ( AL <= self.Register ) AND ( self.Register <= R15L );
end;

function TRegister.IsGPR16 : Boolean;
begin
  result := ( AX <= self.Register ) AND ( self.Register <= R15W );
end;

function TRegister.IsGPR32 : Boolean;
begin
  result := ( EAX <= self.Register ) AND ( self.Register <= R15D );
end;

function TRegister.IsGPR64 : Boolean;
begin
  result := ( RAX <= self.Register ) AND ( self.Register <= R15 );
end;

function TRegister.IsXMM : Boolean;
begin
  result := ( XMM0 <= self.Register ) AND ( self.Register <= XMM31 );
end;

function TRegister.IsYMM : Boolean;
begin
  result := ( YMM0 <= self.Register ) AND ( self.Register <= YMM31 );
end;

function TRegister.IsZMM : Boolean;
begin
  result := ( ZMM0 <= self.Register ) AND ( self.Register <= ZMM31 );
end;

function TRegister.IsVectorRegister : Boolean;
begin
  result := ( XMM0 <= self.Register ) AND ( self.Register <= ZMM31 );
end;

function TRegister.IsIP : Boolean;
begin
  result := ( self.Register = EIP ) OR ( self.Register = RIP );
end;

function TRegister.IsK : Boolean;
begin
  result := ( K0 <= self.Register ) AND ( self.Register <= K7 );
end;

function TRegister.IsCR : Boolean;
begin
  result := ( CR0 <= self.Register ) AND ( self.Register <= cR15 );
end;

function TRegister.IsDR : Boolean;
begin
  result := ( DR0 <= self.Register ) AND ( self.Register <= DR15 );
end;

function TRegister.IsTR : Boolean;
begin
  result := ( TR0 <= self.Register ) AND ( self.Register <= TR7 );
end;

function TRegister.IsST : Boolean;
begin
  result := ( ST0 <= self.Register ) AND ( self.Register <= ST7 );
end;

function TRegister.IsBND : Boolean;
begin
  result := ( BND0 <= self.Register ) AND ( self.Register <= BND3 );
end;

function TRegister.IsMM : Boolean;
begin
  result := ( MM0 <= self.Register ) AND ( self.Register <= MM7 );
end;

function TRegister.IsTMM : Boolean;
begin
  result := ( TMM0 <= self.Register ) AND ( self.Register <= TMM7 );
end;

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
// TOpKind (Record)
// GENERATOR-BEGIN: OpKindRecordImpl
// GENERATOR-END: OpKindRecordImpl

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
// TEncodingKind (Record)
// GENERATOR-BEGIN: EncodingKindRecordImpl
// GENERATOR-END: EncodingKindRecordImpl

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
// TCPUidFeature (Record)
// GENERATOR-BEGIN: CpuidFeatureRecordImpl
// GENERATOR-END: CpuidFeatureRecordImpl

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
// TConditionCode (Record)
// GENERATOR-BEGIN: ConditionCodeRecordImpl
// GENERATOR-END: ConditionCodeRecordImpl

function TConditionCode.Name : String;
begin
  result := TConditionCode_Name[ Integer( ConditionCode ) ];
end;

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
// TFlowControl (Record)
// GENERATOR-BEGIN: FlowControlRecordImpl
// GENERATOR-END: FlowControlRecordImpl

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
// TTupleType (Record)
// GENERATOR-BEGIN: TupleTypeRecordImpl
// GENERATOR-END: TupleTypeRecordImpl

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
// TMvexEHBit (Record)
// GENERATOR-BEGIN: MvexEHBitRecordImpl
// GENERATOR-END: MvexEHBitRecordImpl

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
// TMvexTupleTypeLutKind (Record)
// GENERATOR-BEGIN: MvexTupleTypeLutKindRecordImpl
// GENERATOR-END: MvexTupleTypeLutKindRecordImpl

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
// TMvexConvFn (Record)
// GENERATOR-BEGIN: MvexConvFnRecordImpl
// GENERATOR-END: MvexConvFnRecordImpl

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
// TMemorySizeInfo (Record)
function TMemorySizeInfo.ElementCount : Word;
begin
  if ( ElementSize = size ) then
    result := 1
  else
    result := size div ElementSize;
end;

function TMemorySizeInfo.IsPacked : Boolean;
begin
  result := ( ElementSize < Size );
end;

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
// TMemorySize (Record)
// GENERATOR-BEGIN: MemorySizeRecordImpl
// GENERATOR-END: MemorySizeRecordImpl

function TMemorySize.Info : TMemorySizeInfo;
begin
  MemorySize_Info( MemorySize, result );
end;

function TMemorySize.Size : Word;
begin
  result := Info.size;
end;

function TMemorySize.ElementSize : Word;
begin
  result := Info.ElementSize;
end;

function TMemorySize.ElementType : TMemorySize;
begin
  result.MemorySize := Info.ElementType;
end;

function TMemorySize.ElementTypeInfo : TMemorySizeInfo;
var
  M : TMemorySize;
begin
  M := TMemorySize( Info.ElementType );
  result := M.Info;
end;

function TMemorySize.IsSigned : Boolean;
begin
  result := Info.IsSigned;
end;

function TMemorySize.IsPacked : Boolean;
begin
  result := Info.IsPacked;
end;

function TMemorySize.ElementCount : NativeUInt;
begin
  result := Info.ElementCount;
end;

function TMemorySize.IsBroadcast : Boolean;
begin
  result := ( MemorySize >= msBroadcast32_Float16 );
end;

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
// TOpCodeTableKind (Record)
// GENERATOR-BEGIN: OpCodeTableKindRecordImpl
// GENERATOR-END: OpCodeTableKindRecordImpl

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
// TMandatoryPrefix (Record)
// GENERATOR-BEGIN: MandatoryPrefixRecordImpl
// GENERATOR-END: MandatoryPrefixRecordImpl

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
// TOpCodeOperandKind (Record)
// GENERATOR-BEGIN: OpCodeOperandKindRecordImpl
// GENERATOR-END: OpCodeOperandKindRecordImpl

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
// Instruction (Record)
{$IFDEF UNICODE}
class operator TInstruction.Equal( const self : TInstruction; const Instruction : TInstruction ) : Boolean;
begin
  result := self.IsEqual( Instruction );
end;

class operator TInstruction.NotEqual( const self : TInstruction; const Instruction : TInstruction ) : Boolean;
begin
  result := NOT self.IsEqual( Instruction );
end;
{$ENDIF UNICODE}

function TInstruction.GetRIP : UInt64;
begin
  if ( next_rip < len )  then
    begin
    {$IF CompilerVersion <= 20} // RangeCheck might cause Internal-Error C1118
      {$IFOPT R+}
        {$DEFINE RANGECHECK_REENABLE}
        {$RANGECHECKS OFF} // {$R-}
      {$ENDIF}
    {$IFEND CompilerVersion <= 20} 
    result := 0;
    {$IF CompilerVersion <= 20} // RangeCheck might cause Internal-Error C1118
      {$IFDEF RANGECHECK_REENABLE}
        {$RANGECHECKS ON} // {$R+}
        {$UNDEF RANGECHECK_REENABLE}
      {$ENDIF}
    {$IFEND CompilerVersion <= 20} 
    Exit;
    end;

  {$IF CompilerVersion <= 20} // RangeCheck might cause Internal-Error C1118
    {$IFOPT R+}
      {$DEFINE RANGECHECK_REENABLE}
      {$RANGECHECKS OFF} // {$R-}
    {$ENDIF}
  {$IFEND CompilerVersion <= 20} 
  result := next_rip-len;
  {$IF CompilerVersion <= 20} // RangeCheck might cause Internal-Error C1118
    {$IFDEF RANGECHECK_REENABLE}
      {$RANGECHECKS ON} // {$R+}
      {$UNDEF RANGECHECK_REENABLE}
    {$ENDIF}
  {$IFEND CompilerVersion <= 20} 
end;

procedure TInstruction.SetRIP( Value : UInt64 );
begin
  {$IF CompilerVersion <= 20} // RangeCheck might cause Internal-Error C1118
    {$IFOPT R+}
      {$DEFINE RANGECHECK_REENABLE}
      {$RANGECHECKS OFF} // {$R-}
    {$ENDIF}
  {$IFEND CompilerVersion <= 20} 
  next_rip := Value+len;
  {$IF CompilerVersion <= 20} // RangeCheck might cause Internal-Error C1118
    {$IFDEF RANGECHECK_REENABLE}
      {$RANGECHECKS ON} // {$R+}
      {$UNDEF RANGECHECK_REENABLE}
    {$ENDIF}
  {$IFEND CompilerVersion <= 20} 
end;

function TInstruction.GetIP16 : Word;
begin
  if ( next_rip < len )  then
    begin
    {$IF CompilerVersion <= 20} // RangeCheck might cause Internal-Error C1118
      {$IFOPT R+}
        {$DEFINE RANGECHECK_REENABLE}
        {$RANGECHECKS OFF} // {$R-}
      {$ENDIF}
    {$IFEND CompilerVersion <= 20} 
    result := 0;
    {$IF CompilerVersion <= 20} // RangeCheck might cause Internal-Error C1118
      {$IFDEF RANGECHECK_REENABLE}
        {$RANGECHECKS ON} // {$R+}
        {$UNDEF RANGECHECK_REENABLE}
      {$ENDIF}
    {$IFEND CompilerVersion <= 20} 
    Exit;
    end;

  {$IF CompilerVersion <= 20} // RangeCheck might cause Internal-Error C1118
    {$IFOPT R+}
      {$DEFINE RANGECHECK_REENABLE}
      {$RANGECHECKS OFF} // {$R-}
    {$ENDIF}
  {$IFEND CompilerVersion <= 20} 
  result := next_rip-len;
  {$IF CompilerVersion <= 20} // RangeCheck might cause Internal-Error C1118
    {$IFDEF RANGECHECK_REENABLE}
      {$RANGECHECKS ON} // {$R+}
      {$UNDEF RANGECHECK_REENABLE}
    {$ENDIF}
  {$IFEND CompilerVersion <= 20} 
end;

procedure TInstruction.SetIP16( Value : Word );
begin
  {$IF CompilerVersion <= 20} // RangeCheck might cause Internal-Error C1118
    {$IFOPT R+}
      {$DEFINE RANGECHECK_REENABLE}
      {$RANGECHECKS OFF} // {$R-}
    {$ENDIF}
  {$IFEND CompilerVersion <= 20} 
  next_rip := Value + len;
  {$IF CompilerVersion <= 20} // RangeCheck might cause Internal-Error C1118
    {$IFDEF RANGECHECK_REENABLE}
      {$RANGECHECKS ON} // {$R+}
      {$UNDEF RANGECHECK_REENABLE}
    {$ENDIF}
  {$IFEND CompilerVersion <= 20} 
end;

function TInstruction.GetIP32 : Cardinal;
begin
  if ( next_rip < len )  then
    begin
    {$IF CompilerVersion <= 20} // RangeCheck might cause Internal-Error C1118
      {$IFOPT R+}
        {$DEFINE RANGECHECK_REENABLE}
        {$RANGECHECKS OFF} // {$R-}
      {$ENDIF}
    {$IFEND CompilerVersion <= 20} 
    result := 0;
    {$IF CompilerVersion <= 20} // RangeCheck might cause Internal-Error C1118
      {$IFDEF RANGECHECK_REENABLE}
        {$RANGECHECKS ON} // {$R+}
        {$UNDEF RANGECHECK_REENABLE}
      {$ENDIF}
    {$IFEND CompilerVersion <= 20} 
    Exit;
    end;

  {$IF CompilerVersion <= 20} // RangeCheck might cause Internal-Error C1118
    {$IFOPT R+}
      {$DEFINE RANGECHECK_REENABLE}
      {$RANGECHECKS OFF} // {$R-}
    {$ENDIF}
  {$IFEND CompilerVersion <= 20} 
  result := next_rip-len;
  {$IF CompilerVersion <= 20} // RangeCheck might cause Internal-Error C1118
    {$IFDEF RANGECHECK_REENABLE}
      {$RANGECHECKS ON} // {$R+}
      {$UNDEF RANGECHECK_REENABLE}
    {$ENDIF}
  {$IFEND CompilerVersion <= 20} 
end;

procedure TInstruction.SetIP32( Value : Cardinal );
begin
  {$IF CompilerVersion <= 20} // RangeCheck might cause Internal-Error C1118
    {$IFOPT R+}
      {$DEFINE RANGECHECK_REENABLE}
      {$RANGECHECKS OFF} // {$R-}
    {$ENDIF}
  {$IFEND CompilerVersion <= 20} 
  next_rip := Value + len;
  {$IF CompilerVersion <= 20} // RangeCheck might cause Internal-Error C1118
    {$IFDEF RANGECHECK_REENABLE}
      {$RANGECHECKS ON} // {$R+}
      {$UNDEF RANGECHECK_REENABLE}
    {$ENDIF}
  {$IFEND CompilerVersion <= 20} 
end;

function TInstruction.GetNextIP16 : Word;
begin
  if ( next_rip < len )  then
    begin
    {$IF CompilerVersion <= 20} // RangeCheck might cause Internal-Error C1118
      {$IFOPT R+}
        {$DEFINE RANGECHECK_REENABLE}
        {$RANGECHECKS OFF} // {$R-}
      {$ENDIF}
    {$IFEND CompilerVersion <= 20} 
    result := 0;
    {$IF CompilerVersion <= 20} // RangeCheck might cause Internal-Error C1118
      {$IFDEF RANGECHECK_REENABLE}
        {$RANGECHECKS ON} // {$R+}
        {$UNDEF RANGECHECK_REENABLE}
      {$ENDIF}
    {$IFEND CompilerVersion <= 20} 
    Exit;
    end;

  {$IF CompilerVersion <= 20} // RangeCheck might cause Internal-Error C1118
    {$IFOPT R+}
      {$DEFINE RANGECHECK_REENABLE}
      {$RANGECHECKS OFF} // {$R-}
    {$ENDIF}
  {$IFEND CompilerVersion <= 20} 
  result := next_rip-len;
  {$IF CompilerVersion <= 20} // RangeCheck might cause Internal-Error C1118
    {$IFDEF RANGECHECK_REENABLE}
      {$RANGECHECKS ON} // {$R+}
      {$UNDEF RANGECHECK_REENABLE}
    {$ENDIF}
  {$IFEND CompilerVersion <= 20} 
end;

procedure TInstruction.SetNextIP16( Value : Word );
begin
  {$IF CompilerVersion <= 20} // RangeCheck might cause Internal-Error C1118
    {$IFOPT R+}
      {$DEFINE RANGECHECK_REENABLE}
      {$RANGECHECKS OFF} // {$R-}
    {$ENDIF}
  {$IFEND CompilerVersion <= 20} 
  next_rip := Value;
  {$IF CompilerVersion <= 20} // RangeCheck might cause Internal-Error C1118
    {$IFDEF RANGECHECK_REENABLE}
      {$RANGECHECKS ON} // {$R+}
      {$UNDEF RANGECHECK_REENABLE}
    {$ENDIF}
  {$IFEND CompilerVersion <= 20} 
end;

function TInstruction.GetNextIP32 : Cardinal;
begin
  if ( next_rip < len )  then
    begin
    {$IF CompilerVersion <= 20} // RangeCheck might cause Internal-Error C1118
      {$IFOPT R+}
        {$DEFINE RANGECHECK_REENABLE}
        {$RANGECHECKS OFF} // {$R-}
      {$ENDIF}
    {$IFEND CompilerVersion <= 20} 
    result := 0;
    {$IF CompilerVersion <= 20} // RangeCheck might cause Internal-Error C1118
      {$IFDEF RANGECHECK_REENABLE}
        {$RANGECHECKS ON} // {$R+}
        {$UNDEF RANGECHECK_REENABLE}
      {$ENDIF}
    {$IFEND CompilerVersion <= 20} 
    Exit;
    end;

  {$IF CompilerVersion <= 20} // RangeCheck might cause Internal-Error C1118
    {$IFOPT R+}
      {$DEFINE RANGECHECK_REENABLE}
      {$RANGECHECKS OFF} // {$R-}
    {$ENDIF}
  {$IFEND CompilerVersion <= 20} 
  result := next_rip-len;
  {$IF CompilerVersion <= 20} // RangeCheck might cause Internal-Error C1118
    {$IFDEF RANGECHECK_REENABLE}
      {$RANGECHECKS ON} // {$R+}
      {$UNDEF RANGECHECK_REENABLE}
    {$ENDIF}
  {$IFEND CompilerVersion <= 20} 
end;

procedure TInstruction.SetNextIP32( Value : Cardinal );
begin
  {$IF CompilerVersion <= 20} // RangeCheck might cause Internal-Error C1118
    {$IFOPT R+}
      {$DEFINE RANGECHECK_REENABLE}
      {$RANGECHECKS OFF} // {$R-}
    {$ENDIF}
  {$IFEND CompilerVersion <= 20} 
  next_rip := Value;
  {$IF CompilerVersion <= 20} // RangeCheck might cause Internal-Error C1118
    {$IFDEF RANGECHECK_REENABLE}
      {$RANGECHECKS ON} // {$R+}
      {$UNDEF RANGECHECK_REENABLE}
    {$ENDIF}
  {$IFEND CompilerVersion <= 20} 
end;

function TInstruction.GetCodeSize : TCodeSize;
begin
  result.CodeSize := TCodeSizeType( ( flags1 SHR CODE_SIZE_SHIFT ) AND CODE_SIZE_MASK );
end;

procedure TInstruction.SetCodeSize( Value : TCodeSize );
begin
  flags1 := ( flags1 AND NOT ( CODE_SIZE_MASK SHL CODE_SIZE_SHIFT ) ) OR ( ( Cardinal( Value.CodeSize ) AND CODE_SIZE_MASK ) SHL CODE_SIZE_SHIFT );
end;

function TInstruction.IsValid : Boolean;
begin
  result := NOT ( Code.Code in [ INVALID_CODE{, Int3} ] ) AND NOT ( ( Code.Code = Add_rm8_r8 ) AND ( Regs[ 1 ].Register = AL ) AND ( mem_base_reg.Register = RAX ) );
end;

function TInstruction.IsData : Boolean;
begin
  result := ( Code.Code in [ INVALID_CODE{, Int3}, DeclareByte, DeclareWord, DeclareDWord, DeclareQword ] ) OR ( ( Code.Code = Add_rm8_r8 ) AND ( Regs[ 1 ].Register = AL ) AND ( mem_base_reg.Register = RAX ) );
end;

function TInstruction.IsProcedureStart : Boolean;
begin
  result := ( Code.Code in [ Push_r16, Push_r32, Push_r64 ] ) AND ( Regs[ 0 ].Register in [ EBP, RBP ] );
end;

function TInstruction.IsJump : Boolean;
begin
  result := ( Code.Code = Jmp_rel16 ) OR
            ( Code.Code = Jmp_rel32_32 ) OR ( Code.Code = Jmp_rel32_64 ) OR
            ( Code.Code = Jmp_ptr1616 )  OR ( Code.Code = Jmp_ptr1632 )  OR
            ( Code.Code = Jmp_rel8_16 )  OR ( Code.Code = Jmp_rel8_32 )  OR ( Code.Code = Jmp_rel8_64 ) OR
            ( Code.Code = Jmp_rm16 )     OR ( Code.Code = Jmp_rm32 )     OR ( Code.Code = Jmp_rm64 ) OR
            ( Code.Code = Jmp_m1616 )    OR ( Code.Code = Jmp_m1632 )    OR ( Code.Code = Jmp_m1664 ) OR

            IsConditionalJump OR IsCall;
end;

function TInstruction.IsRegJump : Boolean;
begin
  result := IsJump AND ( ( op_kinds[ 0 ].OpKind = okRegister_ ) OR ( mem_displ = 0 ) );
end;

function TInstruction.IsConditionalJump : Boolean;
begin
  result := ( Code.Code = Je_rel8_64 )  OR  ( Code.Code = Jp_rel8_16 )  OR ( Code.Code = Jg_rel8_32 ) OR ( Code.Code = Jle_rel16 )    OR ( Code.Code = Jle_rel32_32 ) OR ( Code.Code = Jle_rel32_64 ) OR ( Code.Code = Jnp_rel16 ) OR
            ( Code.Code = Jne_rel8_16 ) OR  ( Code.Code = Jp_rel8_32 )  OR ( Code.Code = Jg_rel8_64 ) OR ( Code.Code = Jg_rel16 )     OR ( Code.Code = Jg_rel32_32 )  OR ( Code.Code = Jg_rel32_64 )  OR ( Code.Code = Jl_rel16 )  OR
            ( Code.Code = Jne_rel8_32 ) OR  ( Code.Code = Jp_rel8_64 )  OR ( Code.Code = Jo_rel16 )   OR ( Code.Code = Jo_rel32_32 )  OR ( Code.Code = Jo_rel32_64 )  OR ( Code.Code = Jo_rel8_16 )   OR ( Code.Code = Jge_rel16 ) OR
            ( Code.Code = Jne_rel8_64 ) OR  ( Code.Code = Jnp_rel8_16 ) OR ( Code.Code = Jno_rel16 )  OR ( Code.Code = Jno_rel32_32 ) OR ( Code.Code = Jno_rel32_64 ) OR ( Code.Code = Jo_rel8_32 )   OR
            ( Code.Code = Jbe_rel8_16 ) OR  ( Code.Code = Jnp_rel8_32 ) OR ( Code.Code = Jb_rel16 )   OR ( Code.Code = Jb_rel32_32 )  OR ( Code.Code = Jb_rel32_64 )  OR ( Code.Code = Jo_rel8_64 )   OR
            ( Code.Code = Jbe_rel8_32 ) OR  ( Code.Code = Jnp_rel8_64 ) OR ( Code.Code = Jae_rel16 )  OR ( Code.Code = Jae_rel32_32 ) OR ( Code.Code = Jae_rel32_64 ) OR ( Code.Code = Jno_rel8_16 )  OR
            ( Code.Code = Jbe_rel8_64 ) OR  ( Code.Code = Jl_rel8_16 )  OR ( Code.Code = Je_rel16 )   OR ( Code.Code = Je_rel32_32 )  OR ( Code.Code = Je_rel32_64 )  OR ( Code.Code = Jno_rel8_32 )  OR
            ( Code.Code = Ja_rel8_16 )  OR  ( Code.Code = Jl_rel8_32 )  OR ( Code.Code = Jne_rel16 )  OR ( Code.Code = Jne_rel32_32 ) OR ( Code.Code = Jne_rel32_64 ) OR ( Code.Code = Jno_rel8_64 )  OR
            ( Code.Code = Ja_rel8_32 )  OR  ( Code.Code = Jl_rel8_64 )  OR ( Code.Code = Jbe_rel16 )  OR ( Code.Code = Jbe_rel32_32 ) OR ( Code.Code = Jbe_rel32_64 ) OR ( Code.Code = Jb_rel8_16 )   OR
            ( Code.Code = Ja_rel8_64 )  OR  ( Code.Code = Jge_rel8_16 ) OR ( Code.Code = Ja_rel16 )   OR ( Code.Code = Ja_rel32_32 )  OR ( Code.Code = Ja_rel32_64 )  OR ( Code.Code = Jb_rel8_32 )   OR
            ( Code.Code = Js_rel8_16 )  OR  ( Code.Code = Jge_rel8_32 ) OR ( Code.Code = Js_rel16 )   OR ( Code.Code = Js_rel32_32 )  OR ( Code.Code = Js_rel32_64 )  OR ( Code.Code = Jb_rel8_64 )   OR
            ( Code.Code = Js_rel8_32 )  OR  ( Code.Code = Jge_rel8_64 ) OR ( Code.Code = Jns_rel16 )  OR ( Code.Code = Jns_rel32_32 ) OR ( Code.Code = Jns_rel32_64 ) OR ( Code.Code = Jae_rel8_16 )  OR
            ( Code.Code = Js_rel8_64 )  OR  ( Code.Code = Jle_rel8_16 ) OR ( Code.Code = Jp_rel16 )   OR ( Code.Code = Jp_rel32_32 )  OR ( Code.Code = Jp_rel32_64 )  OR ( Code.Code = Jae_rel8_32 )  OR
            ( Code.Code = Jns_rel8_16 ) OR  ( Code.Code = Jle_rel8_32 ) OR ( Code.Code = Jnp_rel16 )  OR ( Code.Code = Jnp_rel32_32 ) OR ( Code.Code = Jnp_rel32_64 ) OR ( Code.Code = Jae_rel8_64 )  OR
            ( Code.Code = Jns_rel8_32 ) OR  ( Code.Code = Jle_rel8_64 ) OR ( Code.Code = Jl_rel16 )   OR ( Code.Code = Jl_rel32_32 )  OR ( Code.Code = Jl_rel32_64 )  OR ( Code.Code = Je_rel8_16 )   OR
            ( Code.Code = Jns_rel8_64 ) OR  ( Code.Code = Jg_rel8_16 )  OR ( Code.Code = Jge_rel16 )  OR ( Code.Code = Jge_rel32_32 ) OR ( Code.Code = Jge_rel32_64 ) OR ( Code.Code = Je_rel8_32 );
end;

function TInstruction.IsCall : Boolean;
begin
  result := ( Code.Code = Call_ptr1616 )  OR ( Code.Code = Call_ptr1632 )  OR ( Code.Code = Call_rel16 ) OR
            ( Code.Code = Call_rel32_32 ) OR ( Code.Code = Call_rel32_64 ) OR
            ( Code.Code = Call_rm16 )     OR ( Code.Code = Call_rm32 )     OR ( Code.Code = Call_rm64 ) OR
            ( Code.Code = Call_m1616 )    OR ( Code.Code = Call_m1632 )    OR ( Code.Code = Call_m1664 );
end;

function TInstruction.IsRet : Boolean;
begin
  result := ( Code.Code = Retnw_imm16 ) OR ( Code.Code = Retnd_imm16 ) OR ( Code.Code = Retnq_imm16 ) OR
            ( Code.Code = Retnw ) OR ( Code.Code = Retnd ) OR ( Code.Code = Retnq );
end;

function TInstruction.IsEqual( const Instruction : TInstruction; IgnoreRIP : Boolean = True ) : Boolean;
begin
  result := ( IgnoreRIP OR ( NOT IgnoreRIP AND ( next_rip = Instruction.next_rip ) ) ) AND
            ( mem_displ     = Instruction.mem_displ ) AND
            ( flags1        = Instruction.flags1 ) AND
            ( immediate     = Instruction.immediate ) AND
//            ( Code.Code          = Instruction.Code.Code ) AND

            ( ( ( Code.Code          = Instruction.Code.Code ) AND
                ( mem_base_reg.Register  = Instruction.mem_base_reg.Register ) ) OR

            // Keystone compensation (mov rax, [] to movabs rax, [])
              // mov [ ], rax
              ( ( Regs[ 1 ].Register = RAX ) AND
              ( ( ( mem_base_reg.Register = {$IF CompilerVersion >= 23}TRegisterType.RIP{$ELSE}TRegisterType( 70{RIP} ){$IFEND} ) AND ( Instruction.mem_base_reg.Register = None ) AND ( Code.Code = Mov_rm64_r64 ) AND ( Instruction.Code.Code = Mov_moffs64_RAX ) ) OR
                ( ( mem_base_reg.Register = None ) AND ( Instruction.mem_base_reg.Register = {$IF CompilerVersion >= 23}TRegisterType.RIP{$ELSE}TRegisterType( 70{RIP} ){$IFEND} ) AND ( Code.Code = Mov_moffs64_RAX ) AND ( Instruction.Code.Code = Mov_rm64_r64 ) ) ) ) OR

              ( ( Regs[ 1 ].Register = EAX ) AND
              ( ( ( mem_base_reg.Register = {$IF CompilerVersion >= 23}TRegisterType.RIP{$ELSE}TRegisterType( 70{RIP} ){$IFEND} ) AND ( Instruction.mem_base_reg.Register = None ) AND ( Code.Code = Mov_rm32_r32 ) AND ( Instruction.Code.Code = Mov_moffs32_EAX ) ) OR
                ( ( mem_base_reg.Register = None ) AND ( Instruction.mem_base_reg.Register = {$IF CompilerVersion >= 23}TRegisterType.RIP{$ELSE}TRegisterType( 70{RIP} ){$IFEND} ) AND ( Code.Code = Mov_moffs32_EAX ) AND ( Instruction.Code.Code = Mov_rm32_r32 ) ) ) ) OR

              ( ( Regs[ 1 ].Register = AX ) AND
              ( ( ( mem_base_reg.Register = {$IF CompilerVersion >= 23}TRegisterType.RIP{$ELSE}TRegisterType( 70{RIP} ){$IFEND} ) AND ( Instruction.mem_base_reg.Register = None ) AND ( Code.Code = Mov_rm16_r16 ) AND ( Instruction.Code.Code = Mov_moffs16_AX ) ) OR
                ( ( mem_base_reg.Register = None ) AND ( Instruction.mem_base_reg.Register = {$IF CompilerVersion >= 23}TRegisterType.RIP{$ELSE}TRegisterType( 70{RIP} ){$IFEND} ) AND ( Code.Code = Mov_moffs16_AX ) AND ( Instruction.Code.Code = Mov_rm16_r16 ) ) ) ) OR

              ( ( Regs[ 1 ].Register = AL ) AND
              ( ( ( mem_base_reg.Register = {$IF CompilerVersion >= 23}TRegisterType.RIP{$ELSE}TRegisterType( 70{RIP} ){$IFEND} ) AND ( Instruction.mem_base_reg.Register = None ) AND ( Code.Code = Mov_rm8_r8 ) AND ( Instruction.Code.Code = Mov_moffs8_AL ) ) OR
                ( ( mem_base_reg.Register = None ) AND ( Instruction.mem_base_reg.Register = {$IF CompilerVersion >= 23}TRegisterType.RIP{$ELSE}TRegisterType( 70{RIP} ){$IFEND} ) AND ( Code.Code = Mov_moffs8_AL ) AND ( Instruction.Code.Code = Mov_rm8_r8 ) ) ) ) OR

              // mov rax, [ ]
              ( ( Regs[ 0 ].Register = RAX ) AND
              ( ( ( mem_base_reg.Register = None ) AND ( Instruction.mem_base_reg.Register = {$IF CompilerVersion >= 23}TRegisterType.RIP{$ELSE}TRegisterType( 70{RIP} ){$IFEND} ) AND ( Code.Code = Mov_r64_rm64 ) AND ( Instruction.Code.Code = Mov_RAX_moffs64 ) ) OR
                ( ( mem_base_reg.Register = {$IF CompilerVersion >= 23}TRegisterType.RIP{$ELSE}TRegisterType( 70{RIP} ){$IFEND} ) AND ( Instruction.mem_base_reg.Register = None ) AND ( Code.Code = Mov_RAX_moffs64 ) AND ( Instruction.Code.Code = Mov_r64_rm64 ) ) ) ) OR

              ( ( Regs[ 0 ].Register = EAX ) AND
              ( ( ( mem_base_reg.Register = None ) AND ( Instruction.mem_base_reg.Register = {$IF CompilerVersion >= 23}TRegisterType.RIP{$ELSE}TRegisterType( 70{RIP} ){$IFEND} ) AND ( Code.Code = Mov_r32_rm32 ) AND ( Instruction.Code.Code = Mov_EAX_moffs32 ) ) OR
                ( ( mem_base_reg.Register = {$IF CompilerVersion >= 23}TRegisterType.RIP{$ELSE}TRegisterType( 70{RIP} ){$IFEND} ) AND ( Instruction.mem_base_reg.Register = None ) AND ( Code.Code = Mov_EAX_moffs32 ) AND ( Instruction.Code.Code = Mov_r32_rm32 ) ) ) ) OR

              ( ( Regs[ 0 ].Register = AX ) AND
              ( ( ( mem_base_reg.Register = None ) AND ( Instruction.mem_base_reg.Register = {$IF CompilerVersion >= 23}TRegisterType.RIP{$ELSE}TRegisterType( 70{RIP} ){$IFEND} ) AND ( Code.Code = Mov_r16_rm16 ) AND ( Instruction.Code.Code = Mov_AX_moffs16 ) ) OR
                ( ( mem_base_reg.Register = {$IF CompilerVersion >= 23}TRegisterType.RIP{$ELSE}TRegisterType( 70{RIP} ){$IFEND} ) AND ( Instruction.mem_base_reg.Register = None ) AND ( Code.Code = Mov_AX_moffs16 ) AND ( Instruction.Code.Code = Mov_r16_rm16 ) ) ) ) OR

              ( ( Regs[ 0 ].Register = AL ) AND
              ( ( ( mem_base_reg.Register = None ) AND ( Instruction.mem_base_reg.Register = {$IF CompilerVersion >= 23}TRegisterType.RIP{$ELSE}TRegisterType( 70{RIP} ){$IFEND} ) AND ( Code.Code = Mov_r8_rm8 ) AND ( Instruction.Code.Code = Mov_AL_moffs8 ) ) OR
                ( ( mem_base_reg.Register = {$IF CompilerVersion >= 23}TRegisterType.RIP{$ELSE}TRegisterType( 70{RIP} ){$IFEND} ) AND ( Instruction.mem_base_reg.Register = None ) AND ( Code.Code = Mov_AL_moffs8 ) AND ( Instruction.Code.Code = Mov_r8_rm8 ) ) ) )
            ) AND

//            ( mem_base_reg.Register  = Instruction.mem_base_reg.Register ) AND
            ( mem_index_reg.Register = Instruction.mem_index_reg.Register ) AND

            ( regs[ 0 ].Register = Instruction.regs[ 0 ].Register ) AND
            ( regs[ 1 ].Register = Instruction.regs[ 1 ].Register ) AND
            ( regs[ 2 ].Register = Instruction.regs[ 2 ].Register ) AND
            ( regs[ 3 ].Register = Instruction.regs[ 3 ].Register ) AND

            ( op_kinds[ 0 ].OpKind = Instruction.op_kinds[ 0 ].OpKind ) AND
            ( op_kinds[ 1 ].OpKind = Instruction.op_kinds[ 1 ].OpKind ) AND
            ( op_kinds[ 2 ].OpKind = Instruction.op_kinds[ 2 ].OpKind ) AND
            ( op_kinds[ 3 ].OpKind = Instruction.op_kinds[ 3 ].OpKind ) AND

            ( scale         = Instruction.scale ) AND
            ( displ_size    = Instruction.displ_size ) AND
            ( len           = Instruction.len ) AND
            ( pad           = Instruction.pad );
end;

function TInstruction.IsPartialEqual( const Instruction : TInstruction ) : Boolean;
begin
  result := ( mem_displ     = Instruction.mem_displ ) AND
            ( ( ( flags1 XOR Instruction.flags1 ) AND NOT EQUALS_IGNORE_MASK ) = 0 ) AND

            ( immediate     = Instruction.immediate ) AND
//            ( Code.Code          = Instruction.Code.Code ) AND

            ( ( ( Code.Code          = Instruction.Code.Code ) AND
                ( mem_base_reg.Register  = Instruction.mem_base_reg.Register ) ) OR

            // Keystone compensation (mov rax, [] to movabs rax, [])
              // mov [ ], rax
              ( ( Regs[ 1 ].Register = RAX ) AND
              ( ( ( mem_base_reg.Register = {$IF CompilerVersion >= 23}TRegisterType.RIP{$ELSE}TRegisterType( 70{RIP} ){$IFEND} ) AND ( Instruction.mem_base_reg.Register = None ) AND ( Code.Code = Mov_rm64_r64 ) AND ( Instruction.Code.Code = Mov_moffs64_RAX ) ) OR
                ( ( mem_base_reg.Register = None ) AND ( Instruction.mem_base_reg.Register = {$IF CompilerVersion >= 23}TRegisterType.RIP{$ELSE}TRegisterType( 70{RIP} ){$IFEND} ) AND ( Code.Code = Mov_moffs64_RAX ) AND ( Instruction.Code.Code = Mov_rm64_r64 ) ) ) ) OR

              ( ( Regs[ 1 ].Register = EAX ) AND
              ( ( ( mem_base_reg.Register = {$IF CompilerVersion >= 23}TRegisterType.RIP{$ELSE}TRegisterType( 70{RIP} ){$IFEND} ) AND ( Instruction.mem_base_reg.Register = None ) AND ( Code.Code = Mov_rm32_r32 ) AND ( Instruction.Code.Code = Mov_moffs32_EAX ) ) OR
                ( ( mem_base_reg.Register = None ) AND ( Instruction.mem_base_reg.Register = {$IF CompilerVersion >= 23}TRegisterType.RIP{$ELSE}TRegisterType( 70{RIP} ){$IFEND} ) AND ( Code.Code = Mov_moffs32_EAX ) AND ( Instruction.Code.Code = Mov_rm32_r32 ) ) ) ) OR

              ( ( Regs[ 1 ].Register = AX ) AND
              ( ( ( mem_base_reg.Register = {$IF CompilerVersion >= 23}TRegisterType.RIP{$ELSE}TRegisterType( 70{RIP} ){$IFEND} ) AND ( Instruction.mem_base_reg.Register = None ) AND ( Code.Code = Mov_rm16_r16 ) AND ( Instruction.Code.Code = Mov_moffs16_AX ) ) OR
                ( ( mem_base_reg.Register = None ) AND ( Instruction.mem_base_reg.Register = {$IF CompilerVersion >= 23}TRegisterType.RIP{$ELSE}TRegisterType( 70{RIP} ){$IFEND} ) AND ( Code.Code = Mov_moffs16_AX ) AND ( Instruction.Code.Code = Mov_rm16_r16 ) ) ) ) OR

              ( ( Regs[ 1 ].Register = AL ) AND
              ( ( ( mem_base_reg.Register = {$IF CompilerVersion >= 23}TRegisterType.RIP{$ELSE}TRegisterType( 70{RIP} ){$IFEND} ) AND ( Instruction.mem_base_reg.Register = None ) AND ( Code.Code = Mov_rm8_r8 ) AND ( Instruction.Code.Code = Mov_moffs8_AL ) ) OR
                ( ( mem_base_reg.Register = None ) AND ( Instruction.mem_base_reg.Register = {$IF CompilerVersion >= 23}TRegisterType.RIP{$ELSE}TRegisterType( 70{RIP} ){$IFEND} ) AND ( Code.Code = Mov_moffs8_AL ) AND ( Instruction.Code.Code = Mov_rm8_r8 ) ) ) ) OR

              // mov rax, [ ]
              ( ( Regs[ 0 ].Register = RAX ) AND
              ( ( ( mem_base_reg.Register = None ) AND ( Instruction.mem_base_reg.Register = {$IF CompilerVersion >= 23}TRegisterType.RIP{$ELSE}TRegisterType( 70{RIP} ){$IFEND} ) AND ( Code.Code = Mov_r64_rm64 ) AND ( Instruction.Code.Code = Mov_RAX_moffs64 ) ) OR
                ( ( mem_base_reg.Register = {$IF CompilerVersion >= 23}TRegisterType.RIP{$ELSE}TRegisterType( 70{RIP} ){$IFEND} ) AND ( Instruction.mem_base_reg.Register = None ) AND ( Code.Code = Mov_RAX_moffs64 ) AND ( Instruction.Code.Code = Mov_r64_rm64 ) ) ) ) OR

              ( ( Regs[ 0 ].Register = EAX ) AND
              ( ( ( mem_base_reg.Register = None ) AND ( Instruction.mem_base_reg.Register = {$IF CompilerVersion >= 23}TRegisterType.RIP{$ELSE}TRegisterType( 70{RIP} ){$IFEND} ) AND ( Code.Code = Mov_r32_rm32 ) AND ( Instruction.Code.Code = Mov_EAX_moffs32 ) ) OR
                ( ( mem_base_reg.Register = {$IF CompilerVersion >= 23}TRegisterType.RIP{$ELSE}TRegisterType( 70{RIP} ){$IFEND} ) AND ( Instruction.mem_base_reg.Register = None ) AND ( Code.Code = Mov_EAX_moffs32 ) AND ( Instruction.Code.Code = Mov_r32_rm32 ) ) ) ) OR

              ( ( Regs[ 0 ].Register = AX ) AND
              ( ( ( mem_base_reg.Register = None ) AND ( Instruction.mem_base_reg.Register = {$IF CompilerVersion >= 23}TRegisterType.RIP{$ELSE}TRegisterType( 70{RIP} ){$IFEND} ) AND ( Code.Code = Mov_r16_rm16 ) AND ( Instruction.Code.Code = Mov_AX_moffs16 ) ) OR
                ( ( mem_base_reg.Register = {$IF CompilerVersion >= 23}TRegisterType.RIP{$ELSE}TRegisterType( 70{RIP} ){$IFEND} ) AND ( Instruction.mem_base_reg.Register = None ) AND ( Code.Code = Mov_AX_moffs16 ) AND ( Instruction.Code.Code = Mov_r16_rm16 ) ) ) ) OR

              ( ( Regs[ 0 ].Register = AL ) AND
              ( ( ( mem_base_reg.Register = None ) AND ( Instruction.mem_base_reg.Register = {$IF CompilerVersion >= 23}TRegisterType.RIP{$ELSE}TRegisterType( 70{RIP} ){$IFEND} ) AND ( Code.Code = Mov_r8_rm8 ) AND ( Instruction.Code.Code = Mov_AL_moffs8 ) ) OR
                ( ( mem_base_reg.Register = {$IF CompilerVersion >= 23}TRegisterType.RIP{$ELSE}TRegisterType( 70{RIP} ){$IFEND} ) AND ( Instruction.mem_base_reg.Register = None ) AND ( Code.Code = Mov_AL_moffs8 ) AND ( Instruction.Code.Code = Mov_r8_rm8 ) ) ) )
            ) AND

//            ( mem_base_reg.Register  = Instruction.mem_base_reg.Register ) AND
            ( mem_index_reg.Register = Instruction.mem_index_reg.Register ) AND

            ( regs[ 0 ].Register = Instruction.regs[ 0 ].Register ) AND
            ( regs[ 1 ].Register = Instruction.regs[ 1 ].Register ) AND
            ( regs[ 2 ].Register = Instruction.regs[ 2 ].Register ) AND
            ( regs[ 3 ].Register = Instruction.regs[ 3 ].Register ) AND

            ( op_kinds[ 0 ].OpKind = Instruction.op_kinds[ 0 ].OpKind ) AND
            ( op_kinds[ 1 ].OpKind = Instruction.op_kinds[ 1 ].OpKind ) AND
            ( op_kinds[ 2 ].OpKind = Instruction.op_kinds[ 2 ].OpKind ) AND
            ( op_kinds[ 3 ].OpKind = Instruction.op_kinds[ 3 ].OpKind ) AND

            ( scale         = Instruction.scale ) AND
            ( displ_size    = Instruction.displ_size ) AND
            ( pad           = Instruction.pad );
end;

function TInstruction.IsSimiliar( const Instruction : TInstruction; MaxDisplacement : Cardinal = 0; StrictType : Boolean = False ) : Boolean;
//const
//  MAX_DISPLACEMENT = $1000;
var
  Cnt1,
  Cnt2 : Byte;
  i    : Integer;
  Dev  : UInt64;
  T1,
  T2   : Byte;
begin
  Cnt1 := 0;
  Cnt2 := 0;

  if StrictType then
    begin
    if ( mem_base_reg.Register in [ SPL, BPL, SP, BP, ESP, EBP, RSP, RBP ] ) OR
       ( mem_index_reg.Register in [ SPL, BPL, SP, BP, ESP, EBP, RSP, RBP ] ) then
      T1 := 1
    else if ( mem_base_reg.Register in [ EIP, TRegisterType( 70 ){RIP} ] ) OR
            ( mem_index_reg.Register in [ EIP, TRegisterType( 70 ){RIP} ] ) then
      T1 := 2
    else
      T1 := 0;

    if ( Instruction.mem_base_reg.Register in [ SPL, BPL, SP, BP, ESP, EBP, RSP, RBP ] ) OR
       ( Instruction.mem_index_reg.Register in [ SPL, BPL, SP, BP, ESP, EBP, RSP, RBP ] ) then
      T2 := 1
    else if ( Instruction.mem_base_reg.Register in [ EIP, TRegisterType( 70 ){RIP} ] ) OR
            ( Instruction.mem_index_reg.Register in [ EIP, TRegisterType( 70 ){RIP} ] ) then
      T2 := 2
    else
      T2 := 0;
    end
  else
    begin
    T1 := 0;
    T2 := 0;
    end;

  for i := Low( regs ) to High( regs ) do
    begin
    if ( Regs[ i ].Register = None ) then
      Inc( Cnt1 )
    else if StrictType AND ( T1 = 0 ) then
      begin
      if ( Regs[ i ].Register in [ SPL, BPL, SP, BP, ESP, EBP, RSP, RBP ] ) then
        T1 := 1
      else if ( Regs[ i ].Register in [ EIP, TRegisterType( 70 ){RIP} ] ) then
        T1 := 2;
      end;

    if ( Instruction.Regs[ i ].Register = None ) then
      Inc( Cnt2 )
    else if StrictType AND ( T2 = 0 ) then
      begin
      if ( Instruction.Regs[ i ].Register in [ SPL, BPL, SP, BP, ESP, EBP, RSP, RBP ] ) then
        T2 := 1
      else if ( Instruction.Regs[ i ].Register in [ EIP, TRegisterType( 70 ){RIP} ] ) then
        T2 := 2;
      end;
    end;

  {$IF CompilerVersion <= 20} // RangeCheck might cause Internal-Error C1118
    {$IFOPT R+}
      {$DEFINE RANGECHECK_REENABLE}
      {$RANGECHECKS OFF} // {$R-}
    {$ENDIF}
  {$IFEND CompilerVersion <= 20} 
  if ( MaxDisplacement > 0 ) then
    begin
    if ( mem_displ > Instruction.mem_displ ) then
      Dev := mem_displ - Instruction.mem_displ
    else if ( mem_displ < Instruction.mem_displ ) then
      Dev := Instruction.mem_displ - mem_displ
    else //if ( mem_displ = Instruction.mem_displ ) then
      Dev := 0;
    end
  else
    Dev := 0;
  {$IF CompilerVersion <= 20} // RangeCheck might cause Internal-Error C1118
    {$IFDEF RANGECHECK_REENABLE}
      {$RANGECHECKS ON} // {$R+}
      {$UNDEF RANGECHECK_REENABLE}
    {$ENDIF}
  {$IFEND CompilerVersion <= 20} 

  result := //( next_rip      = Instruction.next_rip ) AND
//            ( mem_displ     = Instruction.mem_displ ) AND
            ( Dev           <= MaxDisplacement ) AND
            ( flags1        = Instruction.flags1 ) AND
            ( immediate     = Instruction.immediate ) AND
//            ( Code.Code          = Instruction.Code.Code ) AND
            ( ( Code.Code          = Instruction.Code.Code ) OR
            // Keystone compensation (mov rax, [] to movabs rax, [])
              // mov [ ], rax
              ( ( Regs[ 1 ].Register = RAX ) AND
              ( ( ( Code.Code = Mov_rm64_r64 ) AND ( Instruction.Code.Code = Mov_moffs64_RAX ) ) OR
                ( ( Code.Code = Mov_moffs64_RAX ) AND ( Instruction.Code.Code = Mov_rm64_r64 ) ) ) ) OR

              ( ( Regs[ 1 ].Register = EAX ) AND
              ( ( ( Code.Code = Mov_rm32_r32 ) AND ( Instruction.Code.Code = Mov_moffs32_EAX ) ) OR
                ( ( Code.Code = Mov_moffs32_EAX ) AND ( Instruction.Code.Code = Mov_rm32_r32 ) ) ) ) OR

              ( ( Regs[ 1 ].Register = AX ) AND
              ( ( ( Code.Code = Mov_rm16_r16 ) AND ( Instruction.Code.Code = Mov_moffs16_AX ) ) OR
                ( ( Code.Code = Mov_moffs16_AX ) AND ( Instruction.Code.Code = Mov_rm16_r16 ) ) ) ) OR

              ( ( Regs[ 1 ].Register = AL ) AND
              ( ( ( Code.Code = Mov_rm8_r8 ) AND ( Instruction.Code.Code = Mov_moffs8_AL ) ) OR
                ( ( Code.Code = Mov_moffs8_AL ) AND ( Instruction.Code.Code = Mov_rm8_r8 ) ) ) ) OR

              // mov rax, [ ]
              ( ( Regs[ 0 ].Register = RAX ) AND
              ( ( ( Code.Code = Mov_r64_rm64 ) AND ( Instruction.Code.Code = Mov_RAX_moffs64 ) ) OR
                ( ( Code.Code = Mov_RAX_moffs64 ) AND ( Instruction.Code.Code = Mov_r64_rm64 ) ) ) ) OR

              ( ( Regs[ 0 ].Register = EAX ) AND
              ( ( ( Code.Code = Mov_r32_rm32 ) AND ( Instruction.Code.Code = Mov_EAX_moffs32 ) ) OR
                ( ( Code.Code = Mov_EAX_moffs32 ) AND ( Instruction.Code.Code = Mov_r32_rm32 ) ) ) ) OR

              ( ( Regs[ 0 ].Register = AX ) AND
              ( ( ( Code.Code = Mov_r16_rm16 ) AND ( Instruction.Code.Code = Mov_AX_moffs16 ) ) OR
                ( ( Code.Code = Mov_AX_moffs16 ) AND ( Instruction.Code.Code = Mov_r16_rm16 ) ) ) ) OR

              ( ( Regs[ 0 ].Register = AL ) AND
              ( ( ( Code.Code = Mov_r8_rm8 ) AND ( Instruction.Code.Code = Mov_AL_moffs8 ) ) OR
                ( ( Code.Code = Mov_AL_moffs8 ) AND ( Instruction.Code.Code = Mov_r8_rm8 ) ) ) )
            ) AND

//            ( mem_base_reg.Register  = Instruction.mem_base_reg ) AND
//            ( mem_index_reg.Register = Instruction.mem_index_reg ) AND

//            ( regs[ 0 ].Register = Instruction.regs[ 0 ].Register ) AND
//            ( regs[ 1 ].Register = Instruction.regs[ 1 ].Register ) AND
//            ( regs[ 2 ].Register = Instruction.regs[ 2 ].Register ) AND
//            ( regs[ 3 ].Register = Instruction.regs[ 3 ].Register ) AND
            ( Cnt1 = Cnt2 ) AND
            ( T1 = T2 ) AND

            ( op_kinds[ 0 ].OpKind = Instruction.op_kinds[ 0 ].OpKind ) AND
            ( op_kinds[ 1 ].OpKind = Instruction.op_kinds[ 1 ].OpKind ) AND
            ( op_kinds[ 2 ].OpKind = Instruction.op_kinds[ 2 ].OpKind ) AND
            ( op_kinds[ 3 ].OpKind = Instruction.op_kinds[ 3 ].OpKind ) AND

            ( scale         = Instruction.scale ) AND
            ( displ_size    = Instruction.displ_size ) AND
//            ( len           = Instruction.len ) AND
            ( pad           = Instruction.pad );
end;

function TInstruction.IsFloat : Boolean;
begin
  if( Code.Code = Movups_xmm_xmmm128 ) OR ( Code.Code = VEX_Vmovups_xmm_xmmm128 ) OR ( Code.Code = EVEX_Vmovups_xmm_k1z_xmmm128 ) OR
    ( Code.Code = Movupd_xmm_xmmm128 ) OR ( Code.Code = VEX_Vmovupd_xmm_xmmm128 ) OR ( Code.Code = EVEX_Vmovupd_xmm_k1z_xmmm128 ) OR
    ( Code.Code = Movss_xmm_xmmm32 ) OR ( Code.Code = VEX_Vmovss_xmm_xmm_xmm ) OR ( Code.Code = VEX_Vmovss_xmm_m32 ) OR
    ( Code.Code = EVEX_Vmovss_xmm_k1z_xmm_xmm ) OR ( Code.Code = EVEX_Vmovss_xmm_k1z_m32 ) OR ( Code.Code = Movsd_xmm_xmmm64 ) OR
    ( Code.Code = VEX_Vmovsd_xmm_xmm_xmm ) OR ( Code.Code = VEX_Vmovsd_xmm_m64 ) OR ( Code.Code = EVEX_Vmovsd_xmm_k1z_xmm_xmm ) OR
    ( Code.Code = EVEX_Vmovsd_xmm_k1z_m64 ) OR ( Code.Code = Movups_xmmm128_xmm ) OR ( Code.Code = VEX_Vmovups_xmmm128_xmm ) OR
    ( Code.Code = EVEX_Vmovups_xmmm128_k1z_xmm ) OR ( Code.Code = Movupd_xmmm128_xmm ) OR ( Code.Code = VEX_Vmovupd_xmmm128_xmm ) OR
    ( Code.Code = EVEX_Vmovupd_xmmm128_k1z_xmm ) OR ( Code.Code = Movss_xmmm32_xmm ) OR ( Code.Code = VEX_Vmovss_xmm_xmm_xmm_0F11 ) OR
    ( Code.Code = VEX_Vmovss_m32_xmm ) OR ( Code.Code = EVEX_Vmovss_xmm_k1z_xmm_xmm_0F11 ) OR ( Code.Code = EVEX_Vmovss_m32_k1_xmm ) OR
    ( Code.Code = Movsd_xmmm64_xmm ) OR ( Code.Code = VEX_Vmovsd_xmm_xmm_xmm_0F11 ) OR ( Code.Code = VEX_Vmovsd_m64_xmm ) OR
    ( Code.Code = EVEX_Vmovsd_xmm_k1z_xmm_xmm_0F11 ) OR ( Code.Code = EVEX_Vmovsd_m64_k1_xmm ) OR ( Code.Code = Movhlps_xmm_xmm ) OR
    ( Code.Code = Movlps_xmm_m64 ) OR ( Code.Code = VEX_Vmovhlps_xmm_xmm_xmm ) OR ( Code.Code = VEX_Vmovlps_xmm_xmm_m64 ) OR
    ( Code.Code = EVEX_Vmovhlps_xmm_xmm_xmm ) OR ( Code.Code = EVEX_Vmovlps_xmm_xmm_m64 ) OR ( Code.Code = Movlpd_xmm_m64 ) OR
    ( Code.Code = VEX_Vmovlpd_xmm_xmm_m64 ) OR ( Code.Code = EVEX_Vmovlpd_xmm_xmm_m64 ) OR ( Code.Code = Movsldup_xmm_xmmm128 ) OR
    ( Code.Code = VEX_Vmovsldup_xmm_xmmm128 ) OR ( Code.Code = EVEX_Vmovsldup_xmm_k1z_xmmm128 ) OR ( Code.Code = Movddup_xmm_xmmm64 ) OR
    ( Code.Code = VEX_Vmovddup_xmm_xmmm64 ) OR ( Code.Code = EVEX_Vmovddup_xmm_k1z_xmmm64 ) OR ( Code.Code = Movlps_m64_xmm ) OR
    ( Code.Code = VEX_Vmovlps_m64_xmm ) OR ( Code.Code = EVEX_Vmovlps_m64_xmm ) OR ( Code.Code = Movlpd_m64_xmm ) OR
    ( Code.Code = VEX_Vmovlpd_m64_xmm ) OR ( Code.Code = EVEX_Vmovlpd_m64_xmm ) OR ( Code.Code = Unpcklps_xmm_xmmm128 ) OR
    ( Code.Code = VEX_Vunpcklps_xmm_xmm_xmmm128 ) OR ( Code.Code = EVEX_Vunpcklps_xmm_k1z_xmm_xmmm128b32 ) OR ( Code.Code = Unpcklpd_xmm_xmmm128 ) OR
    ( Code.Code = VEX_Vunpcklpd_xmm_xmm_xmmm128 ) OR ( Code.Code = EVEX_Vunpcklpd_xmm_k1z_xmm_xmmm128b64 ) OR ( Code.Code = Unpckhps_xmm_xmmm128 ) OR
    ( Code.Code = VEX_Vunpckhps_xmm_xmm_xmmm128 ) OR ( Code.Code = EVEX_Vunpckhps_xmm_k1z_xmm_xmmm128b32 ) OR ( Code.Code = Unpckhpd_xmm_xmmm128 ) OR
    ( Code.Code = VEX_Vunpckhpd_xmm_xmm_xmmm128 ) OR ( Code.Code = EVEX_Vunpckhpd_xmm_k1z_xmm_xmmm128b64 ) OR ( Code.Code = Movlhps_xmm_xmm ) OR
    ( Code.Code = VEX_Vmovlhps_xmm_xmm_xmm ) OR ( Code.Code = EVEX_Vmovlhps_xmm_xmm_xmm ) OR ( Code.Code = Movhps_xmm_m64 ) OR
    ( Code.Code = VEX_Vmovhps_xmm_xmm_m64 ) OR ( Code.Code = EVEX_Vmovhps_xmm_xmm_m64 ) OR ( Code.Code = Movhpd_xmm_m64 ) OR
    ( Code.Code = VEX_Vmovhpd_xmm_xmm_m64 ) OR ( Code.Code = EVEX_Vmovhpd_xmm_xmm_m64 ) OR ( Code.Code = Movshdup_xmm_xmmm128 ) OR
    ( Code.Code = VEX_Vmovshdup_xmm_xmmm128 ) OR ( Code.Code = EVEX_Vmovshdup_xmm_k1z_xmmm128 ) OR ( Code.Code = Movhps_m64_xmm ) OR
    ( Code.Code = VEX_Vmovhps_m64_xmm ) OR ( Code.Code = EVEX_Vmovhps_m64_xmm ) OR ( Code.Code = Movhpd_m64_xmm ) OR
    ( Code.Code = VEX_Vmovhpd_m64_xmm ) OR ( Code.Code = EVEX_Vmovhpd_m64_xmm ) OR ( Code.Code = Movaps_xmm_xmmm128 ) OR
    ( Code.Code = VEX_Vmovaps_xmm_xmmm128 ) OR ( Code.Code = EVEX_Vmovaps_xmm_k1z_xmmm128 ) OR ( Code.Code = Movapd_xmm_xmmm128 ) OR
    ( Code.Code = VEX_Vmovapd_xmm_xmmm128 ) OR ( Code.Code = EVEX_Vmovapd_xmm_k1z_xmmm128 ) OR ( Code.Code = Movaps_xmmm128_xmm ) OR
    ( Code.Code = VEX_Vmovaps_xmmm128_xmm ) OR ( Code.Code = EVEX_Vmovaps_xmmm128_k1z_xmm ) OR ( Code.Code = Movapd_xmmm128_xmm ) OR
    ( Code.Code = VEX_Vmovapd_xmmm128_xmm ) OR ( Code.Code = EVEX_Vmovapd_xmmm128_k1z_xmm ) OR ( Code.Code = Cvtpi2ps_xmm_mmm64 ) OR
    ( Code.Code = Cvtpi2pd_xmm_mmm64 ) OR ( Code.Code = Cvtsi2ss_xmm_rm32 ) OR ( Code.Code = Cvtsi2ss_xmm_rm64 ) OR
    ( Code.Code = VEX_Vcvtsi2ss_xmm_xmm_rm32 ) OR ( Code.Code = VEX_Vcvtsi2ss_xmm_xmm_rm64 ) OR ( Code.Code = EVEX_Vcvtsi2ss_xmm_xmm_rm32_er ) OR
    ( Code.Code = EVEX_Vcvtsi2ss_xmm_xmm_rm64_er ) OR ( Code.Code = Cvtsi2sd_xmm_rm32 ) OR ( Code.Code = Cvtsi2sd_xmm_rm64 ) OR
    ( Code.Code = VEX_Vcvtsi2sd_xmm_xmm_rm32 ) OR ( Code.Code = VEX_Vcvtsi2sd_xmm_xmm_rm64 ) OR ( Code.Code = EVEX_Vcvtsi2sd_xmm_xmm_rm32_er ) OR
    ( Code.Code = EVEX_Vcvtsi2sd_xmm_xmm_rm64_er ) OR ( Code.Code = Movntps_m128_xmm ) OR ( Code.Code = VEX_Vmovntps_m128_xmm ) OR
    ( Code.Code = EVEX_Vmovntps_m128_xmm ) OR ( Code.Code = Movntpd_m128_xmm ) OR ( Code.Code = VEX_Vmovntpd_m128_xmm ) OR
    ( Code.Code = EVEX_Vmovntpd_m128_xmm ) OR ( Code.Code = Movntss_m32_xmm ) OR ( Code.Code = Movntsd_m64_xmm ) OR
    ( Code.Code = Cvttps2pi_mm_xmmm64 ) OR ( Code.Code = Cvttpd2pi_mm_xmmm128 ) OR ( Code.Code = Cvttss2si_r32_xmmm32 ) OR
    ( Code.Code = Cvttss2si_r64_xmmm32 ) OR ( Code.Code = VEX_Vcvttss2si_r32_xmmm32 ) OR ( Code.Code = VEX_Vcvttss2si_r64_xmmm32 ) OR
    ( Code.Code = EVEX_Vcvttss2si_r32_xmmm32_sae ) OR ( Code.Code = EVEX_Vcvttss2si_r64_xmmm32_sae ) OR ( Code.Code = Cvttsd2si_r32_xmmm64 ) OR
    ( Code.Code = Cvttsd2si_r64_xmmm64 ) OR ( Code.Code = VEX_Vcvttsd2si_r32_xmmm64 ) OR ( Code.Code = VEX_Vcvttsd2si_r64_xmmm64 ) OR
    ( Code.Code = EVEX_Vcvttsd2si_r32_xmmm64_sae ) OR ( Code.Code = EVEX_Vcvttsd2si_r64_xmmm64_sae ) OR ( Code.Code = Cvtps2pi_mm_xmmm64 ) OR
    ( Code.Code = Cvtpd2pi_mm_xmmm128 ) OR ( Code.Code = Cvtss2si_r32_xmmm32 ) OR ( Code.Code = Cvtss2si_r64_xmmm32 ) OR
    ( Code.Code = VEX_Vcvtss2si_r32_xmmm32 ) OR ( Code.Code = VEX_Vcvtss2si_r64_xmmm32 ) OR ( Code.Code = EVEX_Vcvtss2si_r32_xmmm32_er ) OR
    ( Code.Code = EVEX_Vcvtss2si_r64_xmmm32_er ) OR ( Code.Code = Cvtsd2si_r32_xmmm64 ) OR ( Code.Code = Cvtsd2si_r64_xmmm64 ) OR
    ( Code.Code = VEX_Vcvtsd2si_r32_xmmm64 ) OR ( Code.Code = VEX_Vcvtsd2si_r64_xmmm64 ) OR ( Code.Code = EVEX_Vcvtsd2si_r32_xmmm64_er ) OR
    ( Code.Code = EVEX_Vcvtsd2si_r64_xmmm64_er ) OR ( Code.Code = Ucomiss_xmm_xmmm32 ) OR ( Code.Code = VEX_Vucomiss_xmm_xmmm32 ) OR
    ( Code.Code = EVEX_Vucomiss_xmm_xmmm32_sae ) OR ( Code.Code = Ucomisd_xmm_xmmm64 ) OR ( Code.Code = VEX_Vucomisd_xmm_xmmm64 ) OR
    ( Code.Code = EVEX_Vucomisd_xmm_xmmm64_sae ) OR ( Code.Code = Comiss_xmm_xmmm32 ) OR ( Code.Code = Comisd_xmm_xmmm64 ) OR
    ( Code.Code = VEX_Vcomiss_xmm_xmmm32 ) OR ( Code.Code = VEX_Vcomisd_xmm_xmmm64 ) OR ( Code.Code = EVEX_Vcomiss_xmm_xmmm32_sae ) OR
    ( Code.Code = EVEX_Vcomisd_xmm_xmmm64_sae ) OR ( Code.Code = Movmskps_r32_xmm ) OR ( Code.Code = Movmskps_r64_xmm ) OR
    ( Code.Code = VEX_Vmovmskps_r32_xmm ) OR ( Code.Code = VEX_Vmovmskps_r64_xmm ) OR ( Code.Code = Movmskpd_r32_xmm ) OR
    ( Code.Code = Movmskpd_r64_xmm ) OR ( Code.Code = VEX_Vmovmskpd_r32_xmm ) OR ( Code.Code = VEX_Vmovmskpd_r64_xmm ) OR
    ( Code.Code = Sqrtps_xmm_xmmm128 ) OR ( Code.Code = VEX_Vsqrtps_xmm_xmmm128 ) OR ( Code.Code = EVEX_Vsqrtps_xmm_k1z_xmmm128b32 ) OR
    ( Code.Code = Sqrtpd_xmm_xmmm128 ) OR ( Code.Code = VEX_Vsqrtpd_xmm_xmmm128 ) OR ( Code.Code = EVEX_Vsqrtpd_xmm_k1z_xmmm128b64 ) OR
    ( Code.Code = Sqrtss_xmm_xmmm32 ) OR ( Code.Code = VEX_Vsqrtss_xmm_xmm_xmmm32 ) OR ( Code.Code = EVEX_Vsqrtss_xmm_k1z_xmm_xmmm32_er ) OR
    ( Code.Code = Sqrtsd_xmm_xmmm64 ) OR ( Code.Code = VEX_Vsqrtsd_xmm_xmm_xmmm64 ) OR ( Code.Code = EVEX_Vsqrtsd_xmm_k1z_xmm_xmmm64_er ) OR
    ( Code.Code = Rsqrtps_xmm_xmmm128 ) OR ( Code.Code = VEX_Vrsqrtps_xmm_xmmm128 ) OR ( Code.Code = Rsqrtss_xmm_xmmm32 ) OR
    ( Code.Code = VEX_Vrsqrtss_xmm_xmm_xmmm32 ) OR ( Code.Code = Rcpps_xmm_xmmm128 ) OR ( Code.Code = VEX_Vrcpps_xmm_xmmm128 ) OR
    ( Code.Code = Rcpss_xmm_xmmm32 ) OR ( Code.Code = VEX_Vrcpss_xmm_xmm_xmmm32 ) OR ( Code.Code = Andps_xmm_xmmm128 ) OR
    ( Code.Code = VEX_Vandps_xmm_xmm_xmmm128 ) OR ( Code.Code = EVEX_Vandps_xmm_k1z_xmm_xmmm128b32 ) OR ( Code.Code = Andpd_xmm_xmmm128 ) OR
    ( Code.Code = VEX_Vandpd_xmm_xmm_xmmm128 ) OR ( Code.Code = EVEX_Vandpd_xmm_k1z_xmm_xmmm128b64 ) OR ( Code.Code = Andnps_xmm_xmmm128 ) OR
    ( Code.Code = VEX_Vandnps_xmm_xmm_xmmm128 ) OR ( Code.Code = EVEX_Vandnps_xmm_k1z_xmm_xmmm128b32 ) OR ( Code.Code = Andnpd_xmm_xmmm128 ) OR
    ( Code.Code = VEX_Vandnpd_xmm_xmm_xmmm128 ) OR ( Code.Code = EVEX_Vandnpd_xmm_k1z_xmm_xmmm128b64 ) OR ( Code.Code = Orps_xmm_xmmm128 ) OR
    ( Code.Code = VEX_Vorps_xmm_xmm_xmmm128 ) OR ( Code.Code = EVEX_Vorps_xmm_k1z_xmm_xmmm128b32 ) OR ( Code.Code = Orpd_xmm_xmmm128 ) OR
    ( Code.Code = VEX_Vorpd_xmm_xmm_xmmm128 ) OR ( Code.Code = EVEX_Vorpd_xmm_k1z_xmm_xmmm128b64 ) OR ( Code.Code = Xorps_xmm_xmmm128 ) OR
    ( Code.Code = VEX_Vxorps_xmm_xmm_xmmm128 ) OR ( Code.Code = EVEX_Vxorps_xmm_k1z_xmm_xmmm128b32 ) OR ( Code.Code = Xorpd_xmm_xmmm128 ) OR
    ( Code.Code = VEX_Vxorpd_xmm_xmm_xmmm128 ) OR ( Code.Code = EVEX_Vxorpd_xmm_k1z_xmm_xmmm128b64 ) OR ( Code.Code = Addps_xmm_xmmm128 ) OR
    ( Code.Code = VEX_Vaddps_xmm_xmm_xmmm128 ) OR ( Code.Code = EVEX_Vaddps_xmm_k1z_xmm_xmmm128b32 ) OR ( Code.Code = Addpd_xmm_xmmm128 ) OR
    ( Code.Code = VEX_Vaddpd_xmm_xmm_xmmm128 ) OR ( Code.Code = EVEX_Vaddpd_xmm_k1z_xmm_xmmm128b64 ) OR ( Code.Code = Addss_xmm_xmmm32 ) OR
    ( Code.Code = VEX_Vaddss_xmm_xmm_xmmm32 ) OR ( Code.Code = EVEX_Vaddss_xmm_k1z_xmm_xmmm32_er ) OR ( Code.Code = Addsd_xmm_xmmm64 ) OR
    ( Code.Code = VEX_Vaddsd_xmm_xmm_xmmm64 ) OR ( Code.Code = EVEX_Vaddsd_xmm_k1z_xmm_xmmm64_er ) OR ( Code.Code = Mulps_xmm_xmmm128 ) OR
    ( Code.Code = VEX_Vmulps_xmm_xmm_xmmm128 ) OR ( Code.Code = EVEX_Vmulps_xmm_k1z_xmm_xmmm128b32 ) OR ( Code.Code = Mulpd_xmm_xmmm128 ) OR
    ( Code.Code = VEX_Vmulpd_xmm_xmm_xmmm128 ) OR ( Code.Code = EVEX_Vmulpd_xmm_k1z_xmm_xmmm128b64 ) OR ( Code.Code = Mulss_xmm_xmmm32 ) OR
    ( Code.Code = VEX_Vmulss_xmm_xmm_xmmm32 ) OR ( Code.Code = EVEX_Vmulss_xmm_k1z_xmm_xmmm32_er ) OR ( Code.Code = Mulsd_xmm_xmmm64 ) OR
    ( Code.Code = VEX_Vmulsd_xmm_xmm_xmmm64 ) OR ( Code.Code = EVEX_Vmulsd_xmm_k1z_xmm_xmmm64_er ) OR ( Code.Code = Cvtps2pd_xmm_xmmm64 ) OR
    ( Code.Code = VEX_Vcvtps2pd_xmm_xmmm64 ) OR ( Code.Code = VEX_Vcvtps2pd_ymm_xmmm128 ) OR ( Code.Code = EVEX_Vcvtps2pd_xmm_k1z_xmmm64b32 ) OR
    ( Code.Code = EVEX_Vcvtps2pd_ymm_k1z_xmmm128b32 ) OR ( Code.Code = Cvtpd2ps_xmm_xmmm128 ) OR ( Code.Code = VEX_Vcvtpd2ps_xmm_xmmm128 ) OR
    ( Code.Code = VEX_Vcvtpd2ps_xmm_ymmm256 ) OR ( Code.Code = EVEX_Vcvtpd2ps_xmm_k1z_xmmm128b64 ) OR ( Code.Code = EVEX_Vcvtpd2ps_xmm_k1z_ymmm256b64 ) OR
    ( Code.Code = Cvtss2sd_xmm_xmmm32 ) OR ( Code.Code = VEX_Vcvtss2sd_xmm_xmm_xmmm32 ) OR ( Code.Code = EVEX_Vcvtss2sd_xmm_k1z_xmm_xmmm32_sae ) OR
    ( Code.Code = Cvtsd2ss_xmm_xmmm64 ) OR ( Code.Code = VEX_Vcvtsd2ss_xmm_xmm_xmmm64 ) OR ( Code.Code = EVEX_Vcvtsd2ss_xmm_k1z_xmm_xmmm64_er ) OR
    ( Code.Code = Cvtdq2ps_xmm_xmmm128 ) OR ( Code.Code = VEX_Vcvtdq2ps_xmm_xmmm128 ) OR ( Code.Code = EVEX_Vcvtdq2ps_xmm_k1z_xmmm128b32 ) OR
    ( Code.Code = EVEX_Vcvtqq2ps_xmm_k1z_xmmm128b64 ) OR ( Code.Code = EVEX_Vcvtqq2ps_xmm_k1z_ymmm256b64 ) OR ( Code.Code = Cvtps2dq_xmm_xmmm128 ) OR
    ( Code.Code = VEX_Vcvtps2dq_xmm_xmmm128 ) OR ( Code.Code = EVEX_Vcvtps2dq_xmm_k1z_xmmm128b32 ) OR ( Code.Code = Cvttps2dq_xmm_xmmm128 ) OR
    ( Code.Code = VEX_Vcvttps2dq_xmm_xmmm128 ) OR ( Code.Code = EVEX_Vcvttps2dq_xmm_k1z_xmmm128b32 ) OR ( Code.Code = Subps_xmm_xmmm128 ) OR
    ( Code.Code = VEX_Vsubps_xmm_xmm_xmmm128 ) OR ( Code.Code = EVEX_Vsubps_xmm_k1z_xmm_xmmm128b32 ) OR ( Code.Code = Subpd_xmm_xmmm128 ) OR
    ( Code.Code = VEX_Vsubpd_xmm_xmm_xmmm128 ) OR ( Code.Code = EVEX_Vsubpd_xmm_k1z_xmm_xmmm128b64 ) OR ( Code.Code = Subss_xmm_xmmm32 ) OR
    ( Code.Code = VEX_Vsubss_xmm_xmm_xmmm32 ) OR ( Code.Code = EVEX_Vsubss_xmm_k1z_xmm_xmmm32_er ) OR ( Code.Code = Subsd_xmm_xmmm64 ) OR
    ( Code.Code = VEX_Vsubsd_xmm_xmm_xmmm64 ) OR ( Code.Code = EVEX_Vsubsd_xmm_k1z_xmm_xmmm64_er ) OR ( Code.Code = Minps_xmm_xmmm128 ) OR
    ( Code.Code = VEX_Vminps_xmm_xmm_xmmm128 ) OR ( Code.Code = EVEX_Vminps_xmm_k1z_xmm_xmmm128b32 ) OR ( Code.Code = Minpd_xmm_xmmm128 ) OR
    ( Code.Code = VEX_Vminpd_xmm_xmm_xmmm128 ) OR ( Code.Code = EVEX_Vminpd_xmm_k1z_xmm_xmmm128b64 ) OR ( Code.Code = Minss_xmm_xmmm32 ) OR
    ( Code.Code = VEX_Vminss_xmm_xmm_xmmm32 ) OR ( Code.Code = EVEX_Vminss_xmm_k1z_xmm_xmmm32_sae ) OR ( Code.Code = Minsd_xmm_xmmm64 ) OR
    ( Code.Code = VEX_Vminsd_xmm_xmm_xmmm64 ) OR ( Code.Code = EVEX_Vminsd_xmm_k1z_xmm_xmmm64_sae ) OR ( Code.Code = Divps_xmm_xmmm128 ) OR
    ( Code.Code = VEX_Vdivps_xmm_xmm_xmmm128 ) OR ( Code.Code = EVEX_Vdivps_xmm_k1z_xmm_xmmm128b32 ) OR ( Code.Code = Divpd_xmm_xmmm128 ) OR
    ( Code.Code = VEX_Vdivpd_xmm_xmm_xmmm128 ) OR ( Code.Code = EVEX_Vdivpd_xmm_k1z_xmm_xmmm128b64 ) OR ( Code.Code = Divss_xmm_xmmm32 ) OR
    ( Code.Code = VEX_Vdivss_xmm_xmm_xmmm32 ) OR ( Code.Code = EVEX_Vdivss_xmm_k1z_xmm_xmmm32_er ) OR ( Code.Code = Divsd_xmm_xmmm64 ) OR
    ( Code.Code = VEX_Vdivsd_xmm_xmm_xmmm64 ) OR ( Code.Code = EVEX_Vdivsd_xmm_k1z_xmm_xmmm64_er ) OR ( Code.Code = Maxps_xmm_xmmm128 ) OR
    ( Code.Code = VEX_Vmaxps_xmm_xmm_xmmm128 ) OR ( Code.Code = EVEX_Vmaxps_xmm_k1z_xmm_xmmm128b32 ) OR ( Code.Code = Maxpd_xmm_xmmm128 ) OR
    ( Code.Code = VEX_Vmaxpd_xmm_xmm_xmmm128 ) OR ( Code.Code = EVEX_Vmaxpd_xmm_k1z_xmm_xmmm128b64 ) OR ( Code.Code = Maxss_xmm_xmmm32 ) OR
    ( Code.Code = VEX_Vmaxss_xmm_xmm_xmmm32 ) OR ( Code.Code = EVEX_Vmaxss_xmm_k1z_xmm_xmmm32_sae ) OR ( Code.Code = Maxsd_xmm_xmmm64 ) OR
    ( Code.Code = VEX_Vmaxsd_xmm_xmm_xmmm64 ) OR ( Code.Code = EVEX_Vmaxsd_xmm_k1z_xmm_xmmm64_sae ) OR ( Code.Code = Punpcklbw_xmm_xmmm128 ) OR
    ( Code.Code = VEX_Vpunpcklbw_xmm_xmm_xmmm128 ) OR ( Code.Code = EVEX_Vpunpcklbw_xmm_k1z_xmm_xmmm128 ) OR ( Code.Code = Punpcklwd_xmm_xmmm128 ) OR
    ( Code.Code = VEX_Vpunpcklwd_xmm_xmm_xmmm128 ) OR ( Code.Code = EVEX_Vpunpcklwd_xmm_k1z_xmm_xmmm128 ) OR ( Code.Code = Punpckldq_xmm_xmmm128 ) OR
    ( Code.Code = VEX_Vpunpckldq_xmm_xmm_xmmm128 ) OR ( Code.Code = EVEX_Vpunpckldq_xmm_k1z_xmm_xmmm128b32 ) OR ( Code.Code = Packsswb_xmm_xmmm128 ) OR
    ( Code.Code = VEX_Vpacksswb_xmm_xmm_xmmm128 ) OR ( Code.Code = EVEX_Vpacksswb_xmm_k1z_xmm_xmmm128 ) OR ( Code.Code = Pcmpgtb_xmm_xmmm128 ) OR
    ( Code.Code = VEX_Vpcmpgtb_xmm_xmm_xmmm128 ) OR ( Code.Code = EVEX_Vpcmpgtb_kr_k1_xmm_xmmm128 ) OR ( Code.Code = Pcmpgtw_xmm_xmmm128 ) OR
    ( Code.Code = VEX_Vpcmpgtw_xmm_xmm_xmmm128 ) OR ( Code.Code = EVEX_Vpcmpgtw_kr_k1_xmm_xmmm128 ) OR ( Code.Code = Pcmpgtd_xmm_xmmm128 ) OR
    ( Code.Code = VEX_Vpcmpgtd_xmm_xmm_xmmm128 ) OR ( Code.Code = EVEX_Vpcmpgtd_kr_k1_xmm_xmmm128b32 ) OR ( Code.Code = Packuswb_xmm_xmmm128 ) OR
    ( Code.Code = VEX_Vpackuswb_xmm_xmm_xmmm128 ) OR ( Code.Code = EVEX_Vpackuswb_xmm_k1z_xmm_xmmm128 ) OR ( Code.Code = Punpckhbw_xmm_xmmm128 ) OR
    ( Code.Code = VEX_Vpunpckhbw_xmm_xmm_xmmm128 ) OR ( Code.Code = EVEX_Vpunpckhbw_xmm_k1z_xmm_xmmm128 ) OR ( Code.Code = Punpckhwd_xmm_xmmm128 ) OR
    ( Code.Code = VEX_Vpunpckhwd_xmm_xmm_xmmm128 ) OR ( Code.Code = EVEX_Vpunpckhwd_xmm_k1z_xmm_xmmm128 ) OR ( Code.Code = Punpckhdq_xmm_xmmm128 ) OR
    ( Code.Code = VEX_Vpunpckhdq_xmm_xmm_xmmm128 ) OR ( Code.Code = EVEX_Vpunpckhdq_xmm_k1z_xmm_xmmm128b32 ) OR ( Code.Code = Packssdw_xmm_xmmm128 ) OR
    ( Code.Code = VEX_Vpackssdw_xmm_xmm_xmmm128 ) OR ( Code.Code = EVEX_Vpackssdw_xmm_k1z_xmm_xmmm128b32 ) OR ( Code.Code = Punpcklqdq_xmm_xmmm128 ) OR
    ( Code.Code = VEX_Vpunpcklqdq_xmm_xmm_xmmm128 ) OR ( Code.Code = EVEX_Vpunpcklqdq_xmm_k1z_xmm_xmmm128b64 ) OR ( Code.Code = Punpckhqdq_xmm_xmmm128 ) OR
    ( Code.Code = VEX_Vpunpckhqdq_xmm_xmm_xmmm128 ) OR ( Code.Code = EVEX_Vpunpckhqdq_xmm_k1z_xmm_xmmm128b64 ) OR ( Code.Code = Movd_xmm_rm32 ) OR
    ( Code.Code = Movq_xmm_rm64 ) OR ( Code.Code = VEX_Vmovd_xmm_rm32 ) OR ( Code.Code = VEX_Vmovq_xmm_rm64 ) OR
    ( Code.Code = EVEX_Vmovd_xmm_rm32 ) OR ( Code.Code = EVEX_Vmovq_xmm_rm64 ) OR ( Code.Code = Movdqa_xmm_xmmm128 ) OR
    ( Code.Code = VEX_Vmovdqa_xmm_xmmm128 ) OR ( Code.Code = EVEX_Vmovdqa32_xmm_k1z_xmmm128 ) OR ( Code.Code = EVEX_Vmovdqa64_xmm_k1z_xmmm128 ) OR
    ( Code.Code = Movdqu_xmm_xmmm128 ) OR ( Code.Code = VEX_Vmovdqu_xmm_xmmm128 ) OR ( Code.Code = EVEX_Vmovdqu32_xmm_k1z_xmmm128 ) OR
    ( Code.Code = EVEX_Vmovdqu64_xmm_k1z_xmmm128 ) OR ( Code.Code = EVEX_Vmovdqu8_xmm_k1z_xmmm128 ) OR ( Code.Code = EVEX_Vmovdqu16_xmm_k1z_xmmm128 ) OR
    ( Code.Code = Pshufd_xmm_xmmm128_imm8 ) OR ( Code.Code = VEX_Vpshufd_xmm_xmmm128_imm8 ) OR ( Code.Code = EVEX_Vpshufd_xmm_k1z_xmmm128b32_imm8 ) OR
    ( Code.Code = Pshufhw_xmm_xmmm128_imm8 ) OR ( Code.Code = VEX_Vpshufhw_xmm_xmmm128_imm8 ) OR ( Code.Code = EVEX_Vpshufhw_xmm_k1z_xmmm128_imm8 ) OR
    ( Code.Code = Pshuflw_xmm_xmmm128_imm8 ) OR ( Code.Code = VEX_Vpshuflw_xmm_xmmm128_imm8 ) OR ( Code.Code = EVEX_Vpshuflw_xmm_k1z_xmmm128_imm8 ) OR
    ( Code.Code = Psrlw_xmm_imm8 ) OR ( Code.Code = VEX_Vpsrlw_xmm_xmm_imm8 ) OR ( Code.Code = EVEX_Vpsrlw_xmm_k1z_xmmm128_imm8 ) OR
    ( Code.Code = Psraw_xmm_imm8 ) OR ( Code.Code = VEX_Vpsraw_xmm_xmm_imm8 ) OR ( Code.Code = EVEX_Vpsraw_xmm_k1z_xmmm128_imm8 ) OR
    ( Code.Code = Psllw_xmm_imm8 ) OR ( Code.Code = VEX_Vpsllw_xmm_xmm_imm8 ) OR ( Code.Code = EVEX_Vpsllw_xmm_k1z_xmmm128_imm8 ) OR
    ( Code.Code = EVEX_Vprord_xmm_k1z_xmmm128b32_imm8 ) OR ( Code.Code = EVEX_Vprorq_xmm_k1z_xmmm128b64_imm8 ) OR ( Code.Code = EVEX_Vprold_xmm_k1z_xmmm128b32_imm8 ) OR
    ( Code.Code = EVEX_Vprolq_xmm_k1z_xmmm128b64_imm8 ) OR ( Code.Code = Psrld_xmm_imm8 ) OR ( Code.Code = VEX_Vpsrld_xmm_xmm_imm8 ) OR
    ( Code.Code = EVEX_Vpsrld_xmm_k1z_xmmm128b32_imm8 ) OR ( Code.Code = Psrad_xmm_imm8 ) OR ( Code.Code = VEX_Vpsrad_xmm_xmm_imm8 ) OR
    ( Code.Code = EVEX_Vpsrad_xmm_k1z_xmmm128b32_imm8 ) OR ( Code.Code = EVEX_Vpsraq_xmm_k1z_xmmm128b64_imm8 ) OR ( Code.Code = Pslld_xmm_imm8 ) OR
    ( Code.Code = VEX_Vpslld_xmm_xmm_imm8 ) OR ( Code.Code = EVEX_Vpslld_xmm_k1z_xmmm128b32_imm8 ) OR ( Code.Code = Psrlq_xmm_imm8 ) OR
    ( Code.Code = VEX_Vpsrlq_xmm_xmm_imm8 ) OR ( Code.Code = EVEX_Vpsrlq_xmm_k1z_xmmm128b64_imm8 ) OR ( Code.Code = Psrldq_xmm_imm8 ) OR
    ( Code.Code = VEX_Vpsrldq_xmm_xmm_imm8 ) OR ( Code.Code = EVEX_Vpsrldq_xmm_xmmm128_imm8 ) OR ( Code.Code = Psllq_xmm_imm8 ) OR
    ( Code.Code = VEX_Vpsllq_xmm_xmm_imm8 ) OR ( Code.Code = EVEX_Vpsllq_xmm_k1z_xmmm128b64_imm8 ) OR ( Code.Code = Pslldq_xmm_imm8 ) OR
    ( Code.Code = VEX_Vpslldq_xmm_xmm_imm8 ) OR ( Code.Code = EVEX_Vpslldq_xmm_xmmm128_imm8 ) OR ( Code.Code = Pcmpeqb_xmm_xmmm128 ) OR
    ( Code.Code = VEX_Vpcmpeqb_xmm_xmm_xmmm128 ) OR ( Code.Code = EVEX_Vpcmpeqb_kr_k1_xmm_xmmm128 ) OR ( Code.Code = Pcmpeqw_xmm_xmmm128 ) OR
    ( Code.Code = VEX_Vpcmpeqw_xmm_xmm_xmmm128 ) OR ( Code.Code = EVEX_Vpcmpeqw_kr_k1_xmm_xmmm128 ) OR ( Code.Code = Pcmpeqd_xmm_xmmm128 ) OR
    ( Code.Code = VEX_Vpcmpeqd_xmm_xmm_xmmm128 ) OR ( Code.Code = EVEX_Vpcmpeqd_kr_k1_xmm_xmmm128b32 ) OR ( Code.Code = EVEX_Vcvttps2udq_xmm_k1z_xmmm128b32 ) OR
    ( Code.Code = EVEX_Vcvttpd2udq_xmm_k1z_xmmm128b64 ) OR ( Code.Code = EVEX_Vcvttpd2udq_xmm_k1z_ymmm256b64 ) OR ( Code.Code = Extrq_xmm_imm8_imm8 ) OR
    ( Code.Code = EVEX_Vcvttps2uqq_xmm_k1z_xmmm64b32 ) OR ( Code.Code = EVEX_Vcvttps2uqq_ymm_k1z_xmmm128b32 ) OR ( Code.Code = EVEX_Vcvttpd2uqq_xmm_k1z_xmmm128b64 ) OR
    ( Code.Code = EVEX_Vcvttss2usi_r32_xmmm32_sae ) OR ( Code.Code = EVEX_Vcvttss2usi_r64_xmmm32_sae ) OR ( Code.Code = Insertq_xmm_xmm_imm8_imm8 ) OR
    ( Code.Code = EVEX_Vcvttsd2usi_r32_xmmm64_sae ) OR ( Code.Code = EVEX_Vcvttsd2usi_r64_xmmm64_sae ) OR ( Code.Code = EVEX_Vcvtps2udq_xmm_k1z_xmmm128b32 ) OR
    ( Code.Code = EVEX_Vcvtpd2udq_xmm_k1z_xmmm128b64 ) OR ( Code.Code = EVEX_Vcvtpd2udq_xmm_k1z_ymmm256b64 ) OR ( Code.Code = Extrq_xmm_xmm ) OR
    ( Code.Code = EVEX_Vcvtps2uqq_xmm_k1z_xmmm64b32 ) OR ( Code.Code = EVEX_Vcvtps2uqq_ymm_k1z_xmmm128b32 ) OR ( Code.Code = EVEX_Vcvtpd2uqq_xmm_k1z_xmmm128b64 ) OR
    ( Code.Code = EVEX_Vcvtss2usi_r32_xmmm32_er ) OR ( Code.Code = EVEX_Vcvtss2usi_r64_xmmm32_er ) OR ( Code.Code = Insertq_xmm_xmm ) OR
    ( Code.Code = EVEX_Vcvtsd2usi_r32_xmmm64_er ) OR ( Code.Code = EVEX_Vcvtsd2usi_r64_xmmm64_er ) OR ( Code.Code = EVEX_Vcvttps2qq_xmm_k1z_xmmm64b32 ) OR
    ( Code.Code = EVEX_Vcvttps2qq_ymm_k1z_xmmm128b32 ) OR ( Code.Code = EVEX_Vcvttpd2qq_xmm_k1z_xmmm128b64 ) OR ( Code.Code = EVEX_Vcvtudq2pd_xmm_k1z_xmmm64b32 ) OR
    ( Code.Code = EVEX_Vcvtudq2pd_ymm_k1z_xmmm128b32 ) OR ( Code.Code = EVEX_Vcvtuqq2pd_xmm_k1z_xmmm128b64 ) OR ( Code.Code = EVEX_Vcvtudq2ps_xmm_k1z_xmmm128b32 ) OR
    ( Code.Code = EVEX_Vcvtuqq2ps_xmm_k1z_xmmm128b64 ) OR ( Code.Code = EVEX_Vcvtuqq2ps_xmm_k1z_ymmm256b64 ) OR ( Code.Code = EVEX_Vcvtps2qq_xmm_k1z_xmmm64b32 ) OR
    ( Code.Code = EVEX_Vcvtps2qq_ymm_k1z_xmmm128b32 ) OR ( Code.Code = EVEX_Vcvtpd2qq_xmm_k1z_xmmm128b64 ) OR ( Code.Code = EVEX_Vcvtusi2ss_xmm_xmm_rm32_er ) OR
    ( Code.Code = EVEX_Vcvtusi2ss_xmm_xmm_rm64_er ) OR ( Code.Code = EVEX_Vcvtusi2sd_xmm_xmm_rm32_er ) OR ( Code.Code = EVEX_Vcvtusi2sd_xmm_xmm_rm64_er ) OR
    ( Code.Code = Haddpd_xmm_xmmm128 ) OR ( Code.Code = VEX_Vhaddpd_xmm_xmm_xmmm128 ) OR ( Code.Code = Haddps_xmm_xmmm128 ) OR
    ( Code.Code = VEX_Vhaddps_xmm_xmm_xmmm128 ) OR ( Code.Code = Hsubpd_xmm_xmmm128 ) OR ( Code.Code = VEX_Vhsubpd_xmm_xmm_xmmm128 ) OR
    ( Code.Code = Hsubps_xmm_xmmm128 ) OR ( Code.Code = VEX_Vhsubps_xmm_xmm_xmmm128 ) OR ( Code.Code = Movd_rm32_xmm ) OR
    ( Code.Code = Movq_rm64_xmm ) OR ( Code.Code = VEX_Vmovd_rm32_xmm ) OR ( Code.Code = VEX_Vmovq_rm64_xmm ) OR
    ( Code.Code = EVEX_Vmovd_rm32_xmm ) OR ( Code.Code = EVEX_Vmovq_rm64_xmm ) OR ( Code.Code = Movq_xmm_xmmm64 ) OR
    ( Code.Code = VEX_Vmovq_xmm_xmmm64 ) OR ( Code.Code = EVEX_Vmovq_xmm_xmmm64 ) OR ( Code.Code = Movdqa_xmmm128_xmm ) OR
    ( Code.Code = VEX_Vmovdqa_xmmm128_xmm ) OR ( Code.Code = EVEX_Vmovdqa32_xmmm128_k1z_xmm ) OR ( Code.Code = EVEX_Vmovdqa64_xmmm128_k1z_xmm ) OR
    ( Code.Code = Movdqu_xmmm128_xmm ) OR ( Code.Code = VEX_Vmovdqu_xmmm128_xmm ) OR ( Code.Code = EVEX_Vmovdqu32_xmmm128_k1z_xmm ) OR
    ( Code.Code = EVEX_Vmovdqu64_xmmm128_k1z_xmm ) OR ( Code.Code = EVEX_Vmovdqu8_xmmm128_k1z_xmm ) OR ( Code.Code = EVEX_Vmovdqu16_xmmm128_k1z_xmm ) OR
    ( Code.Code = Cmpps_xmm_xmmm128_imm8 ) OR ( Code.Code = VEX_Vcmpps_xmm_xmm_xmmm128_imm8 ) OR ( Code.Code = EVEX_Vcmpps_kr_k1_xmm_xmmm128b32_imm8 ) OR
    ( Code.Code = Cmppd_xmm_xmmm128_imm8 ) OR ( Code.Code = VEX_Vcmppd_xmm_xmm_xmmm128_imm8 ) OR ( Code.Code = EVEX_Vcmppd_kr_k1_xmm_xmmm128b64_imm8 ) OR
    ( Code.Code = Cmpss_xmm_xmmm32_imm8 ) OR ( Code.Code = VEX_Vcmpss_xmm_xmm_xmmm32_imm8 ) OR ( Code.Code = EVEX_Vcmpss_kr_k1_xmm_xmmm32_imm8_sae ) OR
    ( Code.Code = Cmpsd_xmm_xmmm64_imm8 ) OR ( Code.Code = VEX_Vcmpsd_xmm_xmm_xmmm64_imm8 ) OR ( Code.Code = EVEX_Vcmpsd_kr_k1_xmm_xmmm64_imm8_sae ) OR
    ( Code.Code = Pinsrw_xmm_r32m16_imm8 ) OR ( Code.Code = Pinsrw_xmm_r64m16_imm8 ) OR ( Code.Code = VEX_Vpinsrw_xmm_xmm_r32m16_imm8 ) OR
    ( Code.Code = VEX_Vpinsrw_xmm_xmm_r64m16_imm8 ) OR ( Code.Code = EVEX_Vpinsrw_xmm_xmm_r32m16_imm8 ) OR ( Code.Code = EVEX_Vpinsrw_xmm_xmm_r64m16_imm8 ) OR
    ( Code.Code = Pextrw_r32_xmm_imm8 ) OR ( Code.Code = Pextrw_r64_xmm_imm8 ) OR ( Code.Code = VEX_Vpextrw_r32_xmm_imm8 ) OR
    ( Code.Code = VEX_Vpextrw_r64_xmm_imm8 ) OR ( Code.Code = EVEX_Vpextrw_r32_xmm_imm8 ) OR ( Code.Code = EVEX_Vpextrw_r64_xmm_imm8 ) OR
    ( Code.Code = Shufps_xmm_xmmm128_imm8 ) OR ( Code.Code = VEX_Vshufps_xmm_xmm_xmmm128_imm8 ) OR ( Code.Code = EVEX_Vshufps_xmm_k1z_xmm_xmmm128b32_imm8 ) OR
    ( Code.Code = Shufpd_xmm_xmmm128_imm8 ) OR ( Code.Code = VEX_Vshufpd_xmm_xmm_xmmm128_imm8 ) OR ( Code.Code = EVEX_Vshufpd_xmm_k1z_xmm_xmmm128b64_imm8 ) OR
    ( Code.Code = Addsubpd_xmm_xmmm128 ) OR ( Code.Code = VEX_Vaddsubpd_xmm_xmm_xmmm128 ) OR ( Code.Code = Addsubps_xmm_xmmm128 ) OR
    ( Code.Code = VEX_Vaddsubps_xmm_xmm_xmmm128 ) OR ( Code.Code = Psrlw_xmm_xmmm128 ) OR ( Code.Code = VEX_Vpsrlw_xmm_xmm_xmmm128 ) OR
    ( Code.Code = VEX_Vpsrlw_ymm_ymm_xmmm128 ) OR ( Code.Code = EVEX_Vpsrlw_xmm_k1z_xmm_xmmm128 ) OR ( Code.Code = EVEX_Vpsrlw_ymm_k1z_ymm_xmmm128 ) OR
    ( Code.Code = EVEX_Vpsrlw_zmm_k1z_zmm_xmmm128 ) OR ( Code.Code = Psrld_xmm_xmmm128 ) OR ( Code.Code = VEX_Vpsrld_xmm_xmm_xmmm128 ) OR
    ( Code.Code = VEX_Vpsrld_ymm_ymm_xmmm128 ) OR ( Code.Code = EVEX_Vpsrld_xmm_k1z_xmm_xmmm128 ) OR ( Code.Code = EVEX_Vpsrld_ymm_k1z_ymm_xmmm128 ) OR
    ( Code.Code = EVEX_Vpsrld_zmm_k1z_zmm_xmmm128 ) OR ( Code.Code = Psrlq_xmm_xmmm128 ) OR ( Code.Code = VEX_Vpsrlq_xmm_xmm_xmmm128 ) OR
    ( Code.Code = VEX_Vpsrlq_ymm_ymm_xmmm128 ) OR ( Code.Code = EVEX_Vpsrlq_xmm_k1z_xmm_xmmm128 ) OR ( Code.Code = EVEX_Vpsrlq_ymm_k1z_ymm_xmmm128 ) OR
    ( Code.Code = EVEX_Vpsrlq_zmm_k1z_zmm_xmmm128 ) OR ( Code.Code = Paddq_xmm_xmmm128 ) OR ( Code.Code = VEX_Vpaddq_xmm_xmm_xmmm128 ) OR
    ( Code.Code = EVEX_Vpaddq_xmm_k1z_xmm_xmmm128b64 ) OR ( Code.Code = Pmullw_xmm_xmmm128 ) OR ( Code.Code = VEX_Vpmullw_xmm_xmm_xmmm128 ) OR
    ( Code.Code = EVEX_Vpmullw_xmm_k1z_xmm_xmmm128 ) OR ( Code.Code = Movq_xmmm64_xmm ) OR ( Code.Code = VEX_Vmovq_xmmm64_xmm ) OR
    ( Code.Code = EVEX_Vmovq_xmmm64_xmm ) OR ( Code.Code = Movq2dq_xmm_mm ) OR ( Code.Code = Movdq2q_mm_xmm ) OR
    ( Code.Code = Pmovmskb_r32_xmm ) OR ( Code.Code = Pmovmskb_r64_xmm ) OR ( Code.Code = VEX_Vpmovmskb_r32_xmm ) OR
    ( Code.Code = VEX_Vpmovmskb_r64_xmm ) OR ( Code.Code = Psubusb_xmm_xmmm128 ) OR ( Code.Code = VEX_Vpsubusb_xmm_xmm_xmmm128 ) OR
    ( Code.Code = EVEX_Vpsubusb_xmm_k1z_xmm_xmmm128 ) OR ( Code.Code = Psubusw_xmm_xmmm128 ) OR ( Code.Code = VEX_Vpsubusw_xmm_xmm_xmmm128 ) OR
    ( Code.Code = EVEX_Vpsubusw_xmm_k1z_xmm_xmmm128 ) OR ( Code.Code = Pminub_xmm_xmmm128 ) OR ( Code.Code = VEX_Vpminub_xmm_xmm_xmmm128 ) OR
    ( Code.Code = EVEX_Vpminub_xmm_k1z_xmm_xmmm128 ) OR ( Code.Code = Pand_xmm_xmmm128 ) OR ( Code.Code = VEX_Vpand_xmm_xmm_xmmm128 ) OR
    ( Code.Code = EVEX_Vpandd_xmm_k1z_xmm_xmmm128b32 ) OR ( Code.Code = EVEX_Vpandq_xmm_k1z_xmm_xmmm128b64 ) OR ( Code.Code = Paddusb_xmm_xmmm128 ) OR
    ( Code.Code = VEX_Vpaddusb_xmm_xmm_xmmm128 ) OR ( Code.Code = EVEX_Vpaddusb_xmm_k1z_xmm_xmmm128 ) OR ( Code.Code = Paddusw_xmm_xmmm128 ) OR
    ( Code.Code = VEX_Vpaddusw_xmm_xmm_xmmm128 ) OR ( Code.Code = EVEX_Vpaddusw_xmm_k1z_xmm_xmmm128 ) OR ( Code.Code = Pmaxub_xmm_xmmm128 ) OR
    ( Code.Code = VEX_Vpmaxub_xmm_xmm_xmmm128 ) OR ( Code.Code = EVEX_Vpmaxub_xmm_k1z_xmm_xmmm128 ) OR ( Code.Code = Pandn_xmm_xmmm128 ) OR
    ( Code.Code = VEX_Vpandn_xmm_xmm_xmmm128 ) OR ( Code.Code = EVEX_Vpandnd_xmm_k1z_xmm_xmmm128b32 ) OR ( Code.Code = EVEX_Vpandnq_xmm_k1z_xmm_xmmm128b64 ) OR
    ( Code.Code = Pavgb_xmm_xmmm128 ) OR ( Code.Code = VEX_Vpavgb_xmm_xmm_xmmm128 ) OR ( Code.Code = EVEX_Vpavgb_xmm_k1z_xmm_xmmm128 ) OR
    ( Code.Code = Psraw_xmm_xmmm128 ) OR ( Code.Code = VEX_Vpsraw_xmm_xmm_xmmm128 ) OR ( Code.Code = VEX_Vpsraw_ymm_ymm_xmmm128 ) OR
    ( Code.Code = EVEX_Vpsraw_xmm_k1z_xmm_xmmm128 ) OR ( Code.Code = EVEX_Vpsraw_ymm_k1z_ymm_xmmm128 ) OR ( Code.Code = EVEX_Vpsraw_zmm_k1z_zmm_xmmm128 ) OR
    ( Code.Code = Psrad_xmm_xmmm128 ) OR ( Code.Code = VEX_Vpsrad_xmm_xmm_xmmm128 ) OR ( Code.Code = VEX_Vpsrad_ymm_ymm_xmmm128 ) OR
    ( Code.Code = EVEX_Vpsrad_xmm_k1z_xmm_xmmm128 ) OR ( Code.Code = EVEX_Vpsrad_ymm_k1z_ymm_xmmm128 ) OR ( Code.Code = EVEX_Vpsrad_zmm_k1z_zmm_xmmm128 ) OR
    ( Code.Code = EVEX_Vpsraq_xmm_k1z_xmm_xmmm128 ) OR ( Code.Code = EVEX_Vpsraq_ymm_k1z_ymm_xmmm128 ) OR ( Code.Code = EVEX_Vpsraq_zmm_k1z_zmm_xmmm128 ) OR
    ( Code.Code = Pavgw_xmm_xmmm128 ) OR ( Code.Code = VEX_Vpavgw_xmm_xmm_xmmm128 ) OR ( Code.Code = EVEX_Vpavgw_xmm_k1z_xmm_xmmm128 ) OR
    ( Code.Code = Pmulhuw_xmm_xmmm128 ) OR ( Code.Code = VEX_Vpmulhuw_xmm_xmm_xmmm128 ) OR ( Code.Code = EVEX_Vpmulhuw_xmm_k1z_xmm_xmmm128 ) OR
    ( Code.Code = Pmulhw_xmm_xmmm128 ) OR ( Code.Code = VEX_Vpmulhw_xmm_xmm_xmmm128 ) OR ( Code.Code = EVEX_Vpmulhw_xmm_k1z_xmm_xmmm128 ) OR
    ( Code.Code = Cvttpd2dq_xmm_xmmm128 ) OR ( Code.Code = VEX_Vcvttpd2dq_xmm_xmmm128 ) OR ( Code.Code = VEX_Vcvttpd2dq_xmm_ymmm256 ) OR
    ( Code.Code = EVEX_Vcvttpd2dq_xmm_k1z_xmmm128b64 ) OR ( Code.Code = EVEX_Vcvttpd2dq_xmm_k1z_ymmm256b64 ) OR ( Code.Code = Cvtdq2pd_xmm_xmmm64 ) OR
    ( Code.Code = VEX_Vcvtdq2pd_xmm_xmmm64 ) OR ( Code.Code = VEX_Vcvtdq2pd_ymm_xmmm128 ) OR ( Code.Code = EVEX_Vcvtdq2pd_xmm_k1z_xmmm64b32 ) OR
    ( Code.Code = EVEX_Vcvtdq2pd_ymm_k1z_xmmm128b32 ) OR ( Code.Code = EVEX_Vcvtqq2pd_xmm_k1z_xmmm128b64 ) OR ( Code.Code = Cvtpd2dq_xmm_xmmm128 ) OR
    ( Code.Code = VEX_Vcvtpd2dq_xmm_xmmm128 ) OR ( Code.Code = VEX_Vcvtpd2dq_xmm_ymmm256 ) OR ( Code.Code = EVEX_Vcvtpd2dq_xmm_k1z_xmmm128b64 ) OR
    ( Code.Code = EVEX_Vcvtpd2dq_xmm_k1z_ymmm256b64 ) OR ( Code.Code = Movntdq_m128_xmm ) OR ( Code.Code = VEX_Vmovntdq_m128_xmm ) OR
    ( Code.Code = EVEX_Vmovntdq_m128_xmm ) OR ( Code.Code = Psubsb_xmm_xmmm128 ) OR ( Code.Code = VEX_Vpsubsb_xmm_xmm_xmmm128 ) OR
    ( Code.Code = EVEX_Vpsubsb_xmm_k1z_xmm_xmmm128 ) OR ( Code.Code = Psubsw_xmm_xmmm128 ) OR ( Code.Code = VEX_Vpsubsw_xmm_xmm_xmmm128 ) OR
    ( Code.Code = EVEX_Vpsubsw_xmm_k1z_xmm_xmmm128 ) OR ( Code.Code = Pminsw_xmm_xmmm128 ) OR ( Code.Code = VEX_Vpminsw_xmm_xmm_xmmm128 ) OR
    ( Code.Code = EVEX_Vpminsw_xmm_k1z_xmm_xmmm128 ) OR ( Code.Code = Por_xmm_xmmm128 ) OR ( Code.Code = VEX_Vpor_xmm_xmm_xmmm128 ) OR
    ( Code.Code = EVEX_Vpord_xmm_k1z_xmm_xmmm128b32 ) OR ( Code.Code = EVEX_Vporq_xmm_k1z_xmm_xmmm128b64 ) OR ( Code.Code = Paddsb_xmm_xmmm128 ) OR
    ( Code.Code = VEX_Vpaddsb_xmm_xmm_xmmm128 ) OR ( Code.Code = EVEX_Vpaddsb_xmm_k1z_xmm_xmmm128 ) OR ( Code.Code = Paddsw_xmm_xmmm128 ) OR
    ( Code.Code = VEX_Vpaddsw_xmm_xmm_xmmm128 ) OR ( Code.Code = EVEX_Vpaddsw_xmm_k1z_xmm_xmmm128 ) OR ( Code.Code = Pmaxsw_xmm_xmmm128 ) OR
    ( Code.Code = VEX_Vpmaxsw_xmm_xmm_xmmm128 ) OR ( Code.Code = EVEX_Vpmaxsw_xmm_k1z_xmm_xmmm128 ) OR ( Code.Code = Pxor_xmm_xmmm128 ) OR
    ( Code.Code = VEX_Vpxor_xmm_xmm_xmmm128 ) OR ( Code.Code = EVEX_Vpxord_xmm_k1z_xmm_xmmm128b32 ) OR ( Code.Code = EVEX_Vpxorq_xmm_k1z_xmm_xmmm128b64 ) OR
    ( Code.Code = Lddqu_xmm_m128 ) OR ( Code.Code = VEX_Vlddqu_xmm_m128 ) OR ( Code.Code = Psllw_xmm_xmmm128 ) OR
    ( Code.Code = VEX_Vpsllw_xmm_xmm_xmmm128 ) OR ( Code.Code = VEX_Vpsllw_ymm_ymm_xmmm128 ) OR ( Code.Code = EVEX_Vpsllw_xmm_k1z_xmm_xmmm128 ) OR
    ( Code.Code = EVEX_Vpsllw_ymm_k1z_ymm_xmmm128 ) OR ( Code.Code = EVEX_Vpsllw_zmm_k1z_zmm_xmmm128 ) OR ( Code.Code = Pslld_xmm_xmmm128 ) OR
    ( Code.Code = VEX_Vpslld_xmm_xmm_xmmm128 ) OR ( Code.Code = VEX_Vpslld_ymm_ymm_xmmm128 ) OR ( Code.Code = EVEX_Vpslld_xmm_k1z_xmm_xmmm128 ) OR
    ( Code.Code = EVEX_Vpslld_ymm_k1z_ymm_xmmm128 ) OR ( Code.Code = EVEX_Vpslld_zmm_k1z_zmm_xmmm128 ) OR ( Code.Code = Psllq_xmm_xmmm128 ) OR
    ( Code.Code = VEX_Vpsllq_xmm_xmm_xmmm128 ) OR ( Code.Code = VEX_Vpsllq_ymm_ymm_xmmm128 ) OR ( Code.Code = EVEX_Vpsllq_xmm_k1z_xmm_xmmm128 ) OR
    ( Code.Code = EVEX_Vpsllq_ymm_k1z_ymm_xmmm128 ) OR ( Code.Code = EVEX_Vpsllq_zmm_k1z_zmm_xmmm128 ) OR ( Code.Code = Pmuludq_xmm_xmmm128 ) OR
    ( Code.Code = VEX_Vpmuludq_xmm_xmm_xmmm128 ) OR ( Code.Code = EVEX_Vpmuludq_xmm_k1z_xmm_xmmm128b64 ) OR ( Code.Code = Pmaddwd_xmm_xmmm128 ) OR
    ( Code.Code = VEX_Vpmaddwd_xmm_xmm_xmmm128 ) OR ( Code.Code = EVEX_Vpmaddwd_xmm_k1z_xmm_xmmm128 ) OR ( Code.Code = Psadbw_xmm_xmmm128 ) OR
    ( Code.Code = VEX_Vpsadbw_xmm_xmm_xmmm128 ) OR ( Code.Code = EVEX_Vpsadbw_xmm_xmm_xmmm128 ) OR ( Code.Code = Maskmovdqu_rDI_xmm_xmm ) OR
    ( Code.Code = VEX_Vmaskmovdqu_rDI_xmm_xmm ) OR ( Code.Code = Psubb_xmm_xmmm128 ) OR ( Code.Code = VEX_Vpsubb_xmm_xmm_xmmm128 ) OR
    ( Code.Code = EVEX_Vpsubb_xmm_k1z_xmm_xmmm128 ) OR ( Code.Code = Psubw_xmm_xmmm128 ) OR ( Code.Code = VEX_Vpsubw_xmm_xmm_xmmm128 ) OR
    ( Code.Code = EVEX_Vpsubw_xmm_k1z_xmm_xmmm128 ) OR ( Code.Code = Psubd_xmm_xmmm128 ) OR ( Code.Code = VEX_Vpsubd_xmm_xmm_xmmm128 ) OR
    ( Code.Code = EVEX_Vpsubd_xmm_k1z_xmm_xmmm128b32 ) OR ( Code.Code = Psubq_xmm_xmmm128 ) OR ( Code.Code = VEX_Vpsubq_xmm_xmm_xmmm128 ) OR
    ( Code.Code = EVEX_Vpsubq_xmm_k1z_xmm_xmmm128b64 ) OR ( Code.Code = Paddb_xmm_xmmm128 ) OR ( Code.Code = VEX_Vpaddb_xmm_xmm_xmmm128 ) OR
    ( Code.Code = EVEX_Vpaddb_xmm_k1z_xmm_xmmm128 ) OR ( Code.Code = Paddw_xmm_xmmm128 ) OR ( Code.Code = VEX_Vpaddw_xmm_xmm_xmmm128 ) OR
    ( Code.Code = EVEX_Vpaddw_xmm_k1z_xmm_xmmm128 ) OR ( Code.Code = Paddd_xmm_xmmm128 ) OR ( Code.Code = VEX_Vpaddd_xmm_xmm_xmmm128 ) OR
    ( Code.Code = EVEX_Vpaddd_xmm_k1z_xmm_xmmm128b32 ) OR ( Code.Code = Pshufb_xmm_xmmm128 ) OR ( Code.Code = VEX_Vpshufb_xmm_xmm_xmmm128 ) OR
    ( Code.Code = EVEX_Vpshufb_xmm_k1z_xmm_xmmm128 ) OR ( Code.Code = Phaddw_xmm_xmmm128 ) OR ( Code.Code = VEX_Vphaddw_xmm_xmm_xmmm128 ) OR
    ( Code.Code = Phaddd_xmm_xmmm128 ) OR ( Code.Code = VEX_Vphaddd_xmm_xmm_xmmm128 ) OR ( Code.Code = Phaddsw_xmm_xmmm128 ) OR
    ( Code.Code = VEX_Vphaddsw_xmm_xmm_xmmm128 ) OR ( Code.Code = Pmaddubsw_xmm_xmmm128 ) OR ( Code.Code = VEX_Vpmaddubsw_xmm_xmm_xmmm128 ) OR
    ( Code.Code = EVEX_Vpmaddubsw_xmm_k1z_xmm_xmmm128 ) OR ( Code.Code = Phsubw_xmm_xmmm128 ) OR ( Code.Code = VEX_Vphsubw_xmm_xmm_xmmm128 ) OR
    ( Code.Code = Phsubd_xmm_xmmm128 ) OR ( Code.Code = VEX_Vphsubd_xmm_xmm_xmmm128 ) OR ( Code.Code = Phsubsw_xmm_xmmm128 ) OR
    ( Code.Code = VEX_Vphsubsw_xmm_xmm_xmmm128 ) OR ( Code.Code = Psignb_xmm_xmmm128 ) OR ( Code.Code = VEX_Vpsignb_xmm_xmm_xmmm128 ) OR
    ( Code.Code = Psignw_xmm_xmmm128 ) OR ( Code.Code = VEX_Vpsignw_xmm_xmm_xmmm128 ) OR ( Code.Code = Psignd_xmm_xmmm128 ) OR
    ( Code.Code = VEX_Vpsignd_xmm_xmm_xmmm128 ) OR ( Code.Code = Pmulhrsw_xmm_xmmm128 ) OR ( Code.Code = VEX_Vpmulhrsw_xmm_xmm_xmmm128 ) OR
    ( Code.Code = EVEX_Vpmulhrsw_xmm_k1z_xmm_xmmm128 ) OR ( Code.Code = VEX_Vpermilps_xmm_xmm_xmmm128 ) OR ( Code.Code = EVEX_Vpermilps_xmm_k1z_xmm_xmmm128b32 ) OR
    ( Code.Code = VEX_Vpermilpd_xmm_xmm_xmmm128 ) OR ( Code.Code = EVEX_Vpermilpd_xmm_k1z_xmm_xmmm128b64 ) OR ( Code.Code = VEX_Vtestps_xmm_xmmm128 ) OR
    ( Code.Code = VEX_Vtestpd_xmm_xmmm128 ) OR ( Code.Code = Pblendvb_xmm_xmmm128 ) OR ( Code.Code = EVEX_Vpsrlvw_xmm_k1z_xmm_xmmm128 ) OR
    ( Code.Code = EVEX_Vpmovuswb_xmmm64_k1z_xmm ) OR ( Code.Code = EVEX_Vpmovuswb_xmmm128_k1z_ymm ) OR ( Code.Code = EVEX_Vpsravw_xmm_k1z_xmm_xmmm128 ) OR
    ( Code.Code = EVEX_Vpmovusdb_xmmm32_k1z_xmm ) OR ( Code.Code = EVEX_Vpmovusdb_xmmm64_k1z_ymm ) OR ( Code.Code = EVEX_Vpmovusdb_xmmm128_k1z_zmm ) OR
    ( Code.Code = EVEX_Vpsllvw_xmm_k1z_xmm_xmmm128 ) OR ( Code.Code = EVEX_Vpmovusqb_xmmm16_k1z_xmm ) OR ( Code.Code = EVEX_Vpmovusqb_xmmm32_k1z_ymm ) OR
    ( Code.Code = EVEX_Vpmovusqb_xmmm64_k1z_zmm ) OR ( Code.Code = VEX_Vcvtph2ps_xmm_xmmm64 ) OR ( Code.Code = VEX_Vcvtph2ps_ymm_xmmm128 ) OR
    ( Code.Code = EVEX_Vcvtph2ps_xmm_k1z_xmmm64 ) OR ( Code.Code = EVEX_Vcvtph2ps_ymm_k1z_xmmm128 ) OR ( Code.Code = EVEX_Vpmovusdw_xmmm64_k1z_xmm ) OR
    ( Code.Code = EVEX_Vpmovusdw_xmmm128_k1z_ymm ) OR ( Code.Code = Blendvps_xmm_xmmm128 ) OR ( Code.Code = EVEX_Vprorvd_xmm_k1z_xmm_xmmm128b32 ) OR
    ( Code.Code = EVEX_Vprorvq_xmm_k1z_xmm_xmmm128b64 ) OR ( Code.Code = EVEX_Vpmovusqw_xmmm32_k1z_xmm ) OR ( Code.Code = EVEX_Vpmovusqw_xmmm64_k1z_ymm ) OR
    ( Code.Code = EVEX_Vpmovusqw_xmmm128_k1z_zmm ) OR ( Code.Code = Blendvpd_xmm_xmmm128 ) OR ( Code.Code = EVEX_Vprolvd_xmm_k1z_xmm_xmmm128b32 ) OR
    ( Code.Code = EVEX_Vprolvq_xmm_k1z_xmm_xmmm128b64 ) OR ( Code.Code = EVEX_Vpmovusqd_xmmm64_k1z_xmm ) OR ( Code.Code = EVEX_Vpmovusqd_xmmm128_k1z_ymm ) OR
    ( Code.Code = Ptest_xmm_xmmm128 ) OR ( Code.Code = VEX_Vptest_xmm_xmmm128 ) OR ( Code.Code = VEX_Vbroadcastss_xmm_m32 ) OR
    ( Code.Code = EVEX_Vbroadcastss_xmm_k1z_xmmm32 ) OR ( Code.Code = EVEX_Vbroadcastss_ymm_k1z_xmmm32 ) OR ( Code.Code = EVEX_Vbroadcastss_zmm_k1z_xmmm32 ) OR
    ( Code.Code = EVEX_Vbroadcastf32x2_ymm_k1z_xmmm64 ) OR ( Code.Code = EVEX_Vbroadcastf32x2_zmm_k1z_xmmm64 ) OR ( Code.Code = EVEX_Vbroadcastsd_ymm_k1z_xmmm64 ) OR
    ( Code.Code = EVEX_Vbroadcastsd_zmm_k1z_xmmm64 ) OR ( Code.Code = Pabsb_xmm_xmmm128 ) OR ( Code.Code = VEX_Vpabsb_xmm_xmmm128 ) OR
    ( Code.Code = EVEX_Vpabsb_xmm_k1z_xmmm128 ) OR ( Code.Code = Pabsw_xmm_xmmm128 ) OR ( Code.Code = VEX_Vpabsw_xmm_xmmm128 ) OR
    ( Code.Code = EVEX_Vpabsw_xmm_k1z_xmmm128 ) OR ( Code.Code = Pabsd_xmm_xmmm128 ) OR ( Code.Code = VEX_Vpabsd_xmm_xmmm128 ) OR
    ( Code.Code = EVEX_Vpabsd_xmm_k1z_xmmm128b32 ) OR ( Code.Code = EVEX_Vpabsq_xmm_k1z_xmmm128b64 ) OR ( Code.Code = Pmovsxbw_xmm_xmmm64 ) OR
    ( Code.Code = VEX_Vpmovsxbw_xmm_xmmm64 ) OR ( Code.Code = VEX_Vpmovsxbw_ymm_xmmm128 ) OR ( Code.Code = EVEX_Vpmovsxbw_xmm_k1z_xmmm64 ) OR
    ( Code.Code = EVEX_Vpmovsxbw_ymm_k1z_xmmm128 ) OR ( Code.Code = EVEX_Vpmovswb_xmmm64_k1z_xmm ) OR ( Code.Code = EVEX_Vpmovswb_xmmm128_k1z_ymm ) OR
    ( Code.Code = Pmovsxbd_xmm_xmmm32 ) OR ( Code.Code = VEX_Vpmovsxbd_xmm_xmmm32 ) OR ( Code.Code = VEX_Vpmovsxbd_ymm_xmmm64 ) OR
    ( Code.Code = EVEX_Vpmovsxbd_xmm_k1z_xmmm32 ) OR ( Code.Code = EVEX_Vpmovsxbd_ymm_k1z_xmmm64 ) OR ( Code.Code = EVEX_Vpmovsxbd_zmm_k1z_xmmm128 ) OR
    ( Code.Code = EVEX_Vpmovsdb_xmmm32_k1z_xmm ) OR ( Code.Code = EVEX_Vpmovsdb_xmmm64_k1z_ymm ) OR ( Code.Code = EVEX_Vpmovsdb_xmmm128_k1z_zmm ) OR
    ( Code.Code = Pmovsxbq_xmm_xmmm16 ) OR ( Code.Code = VEX_Vpmovsxbq_xmm_xmmm16 ) OR ( Code.Code = VEX_Vpmovsxbq_ymm_xmmm32 ) OR
    ( Code.Code = EVEX_Vpmovsxbq_xmm_k1z_xmmm16 ) OR ( Code.Code = EVEX_Vpmovsxbq_ymm_k1z_xmmm32 ) OR ( Code.Code = EVEX_Vpmovsxbq_zmm_k1z_xmmm64 ) OR
    ( Code.Code = EVEX_Vpmovsqb_xmmm16_k1z_xmm ) OR ( Code.Code = EVEX_Vpmovsqb_xmmm32_k1z_ymm ) OR ( Code.Code = EVEX_Vpmovsqb_xmmm64_k1z_zmm ) OR
    ( Code.Code = Pmovsxwd_xmm_xmmm64 ) OR ( Code.Code = VEX_Vpmovsxwd_xmm_xmmm64 ) OR ( Code.Code = VEX_Vpmovsxwd_ymm_xmmm128 ) OR
    ( Code.Code = EVEX_Vpmovsxwd_xmm_k1z_xmmm64 ) OR ( Code.Code = EVEX_Vpmovsxwd_ymm_k1z_xmmm128 ) OR ( Code.Code = EVEX_Vpmovsdw_xmmm64_k1z_xmm ) OR
    ( Code.Code = EVEX_Vpmovsdw_xmmm128_k1z_ymm ) OR ( Code.Code = Pmovsxwq_xmm_xmmm32 ) OR ( Code.Code = VEX_Vpmovsxwq_xmm_xmmm32 ) OR
    ( Code.Code = VEX_Vpmovsxwq_ymm_xmmm64 ) OR ( Code.Code = EVEX_Vpmovsxwq_xmm_k1z_xmmm32 ) OR ( Code.Code = EVEX_Vpmovsxwq_ymm_k1z_xmmm64 ) OR
    ( Code.Code = EVEX_Vpmovsxwq_zmm_k1z_xmmm128 ) OR ( Code.Code = EVEX_Vpmovsqw_xmmm32_k1z_xmm ) OR ( Code.Code = EVEX_Vpmovsqw_xmmm64_k1z_ymm ) OR
    ( Code.Code = EVEX_Vpmovsqw_xmmm128_k1z_zmm ) OR ( Code.Code = Pmovsxdq_xmm_xmmm64 ) OR ( Code.Code = VEX_Vpmovsxdq_xmm_xmmm64 ) OR
    ( Code.Code = VEX_Vpmovsxdq_ymm_xmmm128 ) OR ( Code.Code = EVEX_Vpmovsxdq_xmm_k1z_xmmm64 ) OR ( Code.Code = EVEX_Vpmovsxdq_ymm_k1z_xmmm128 ) OR
    ( Code.Code = EVEX_Vpmovsqd_xmmm64_k1z_xmm ) OR ( Code.Code = EVEX_Vpmovsqd_xmmm128_k1z_ymm ) OR ( Code.Code = EVEX_Vptestmb_kr_k1_xmm_xmmm128 ) OR
    ( Code.Code = EVEX_Vptestmw_kr_k1_xmm_xmmm128 ) OR ( Code.Code = EVEX_Vptestnmb_kr_k1_xmm_xmmm128 ) OR ( Code.Code = EVEX_Vptestnmw_kr_k1_xmm_xmmm128 ) OR
    ( Code.Code = EVEX_Vptestmd_kr_k1_xmm_xmmm128b32 ) OR ( Code.Code = EVEX_Vptestmq_kr_k1_xmm_xmmm128b64 ) OR ( Code.Code = EVEX_Vptestnmd_kr_k1_xmm_xmmm128b32 ) OR
    ( Code.Code = EVEX_Vptestnmq_kr_k1_xmm_xmmm128b64 ) OR ( Code.Code = Pmuldq_xmm_xmmm128 ) OR ( Code.Code = VEX_Vpmuldq_xmm_xmm_xmmm128 ) OR
    ( Code.Code = EVEX_Vpmuldq_xmm_k1z_xmm_xmmm128b64 ) OR ( Code.Code = EVEX_Vpmovm2b_xmm_kr ) OR ( Code.Code = EVEX_Vpmovm2w_xmm_kr ) OR
    ( Code.Code = Pcmpeqq_xmm_xmmm128 ) OR ( Code.Code = VEX_Vpcmpeqq_xmm_xmm_xmmm128 ) OR ( Code.Code = EVEX_Vpcmpeqq_kr_k1_xmm_xmmm128b64 ) OR
    ( Code.Code = EVEX_Vpmovb2m_kr_xmm ) OR ( Code.Code = EVEX_Vpmovw2m_kr_xmm ) OR ( Code.Code = Movntdqa_xmm_m128 ) OR
    ( Code.Code = VEX_Vmovntdqa_xmm_m128 ) OR ( Code.Code = EVEX_Vmovntdqa_xmm_m128 ) OR ( Code.Code = EVEX_Vpbroadcastmb2q_xmm_kr ) OR
    ( Code.Code = Packusdw_xmm_xmmm128 ) OR ( Code.Code = VEX_Vpackusdw_xmm_xmm_xmmm128 ) OR ( Code.Code = EVEX_Vpackusdw_xmm_k1z_xmm_xmmm128b32 ) OR
    ( Code.Code = VEX_Vmaskmovps_xmm_xmm_m128 ) OR ( Code.Code = EVEX_Vscalefps_xmm_k1z_xmm_xmmm128b32 ) OR ( Code.Code = EVEX_Vscalefpd_xmm_k1z_xmm_xmmm128b64 ) OR
    ( Code.Code = VEX_Vmaskmovpd_xmm_xmm_m128 ) OR ( Code.Code = EVEX_Vscalefss_xmm_k1z_xmm_xmmm32_er ) OR ( Code.Code = EVEX_Vscalefsd_xmm_k1z_xmm_xmmm64_er ) OR
    ( Code.Code = VEX_Vmaskmovps_m128_xmm_xmm ) OR ( Code.Code = VEX_Vmaskmovpd_m128_xmm_xmm ) OR ( Code.Code = Pmovzxbw_xmm_xmmm64 ) OR
    ( Code.Code = VEX_Vpmovzxbw_xmm_xmmm64 ) OR ( Code.Code = VEX_Vpmovzxbw_ymm_xmmm128 ) OR ( Code.Code = EVEX_Vpmovzxbw_xmm_k1z_xmmm64 ) OR
    ( Code.Code = EVEX_Vpmovzxbw_ymm_k1z_xmmm128 ) OR ( Code.Code = EVEX_Vpmovwb_xmmm64_k1z_xmm ) OR ( Code.Code = EVEX_Vpmovwb_xmmm128_k1z_ymm ) OR
    ( Code.Code = Pmovzxbd_xmm_xmmm32 ) OR ( Code.Code = VEX_Vpmovzxbd_xmm_xmmm32 ) OR ( Code.Code = VEX_Vpmovzxbd_ymm_xmmm64 ) OR
    ( Code.Code = EVEX_Vpmovzxbd_xmm_k1z_xmmm32 ) OR ( Code.Code = EVEX_Vpmovzxbd_ymm_k1z_xmmm64 ) OR ( Code.Code = EVEX_Vpmovzxbd_zmm_k1z_xmmm128 ) OR
    ( Code.Code = EVEX_Vpmovdb_xmmm32_k1z_xmm ) OR ( Code.Code = EVEX_Vpmovdb_xmmm64_k1z_ymm ) OR ( Code.Code = EVEX_Vpmovdb_xmmm128_k1z_zmm ) OR
    ( Code.Code = Pmovzxbq_xmm_xmmm16 ) OR ( Code.Code = VEX_Vpmovzxbq_xmm_xmmm16 ) OR ( Code.Code = VEX_Vpmovzxbq_ymm_xmmm32 ) OR
    ( Code.Code = EVEX_Vpmovzxbq_xmm_k1z_xmmm16 ) OR ( Code.Code = EVEX_Vpmovzxbq_ymm_k1z_xmmm32 ) OR ( Code.Code = EVEX_Vpmovzxbq_zmm_k1z_xmmm64 ) OR
    ( Code.Code = EVEX_Vpmovqb_xmmm16_k1z_xmm ) OR ( Code.Code = EVEX_Vpmovqb_xmmm32_k1z_ymm ) OR ( Code.Code = EVEX_Vpmovqb_xmmm64_k1z_zmm ) OR
    ( Code.Code = Pmovzxwd_xmm_xmmm64 ) OR ( Code.Code = VEX_Vpmovzxwd_xmm_xmmm64 ) OR ( Code.Code = VEX_Vpmovzxwd_ymm_xmmm128 ) OR
    ( Code.Code = EVEX_Vpmovzxwd_xmm_k1z_xmmm64 ) OR ( Code.Code = EVEX_Vpmovzxwd_ymm_k1z_xmmm128 ) OR ( Code.Code = EVEX_Vpmovdw_xmmm64_k1z_xmm ) OR
    ( Code.Code = EVEX_Vpmovdw_xmmm128_k1z_ymm ) OR ( Code.Code = Pmovzxwq_xmm_xmmm32 ) OR ( Code.Code = VEX_Vpmovzxwq_xmm_xmmm32 ) OR
    ( Code.Code = VEX_Vpmovzxwq_ymm_xmmm64 ) OR ( Code.Code = EVEX_Vpmovzxwq_xmm_k1z_xmmm32 ) OR ( Code.Code = EVEX_Vpmovzxwq_ymm_k1z_xmmm64 ) OR
    ( Code.Code = EVEX_Vpmovzxwq_zmm_k1z_xmmm128 ) OR ( Code.Code = EVEX_Vpmovqw_xmmm32_k1z_xmm ) OR ( Code.Code = EVEX_Vpmovqw_xmmm64_k1z_ymm ) OR
    ( Code.Code = EVEX_Vpmovqw_xmmm128_k1z_zmm ) OR ( Code.Code = Pmovzxdq_xmm_xmmm64 ) OR ( Code.Code = VEX_Vpmovzxdq_xmm_xmmm64 ) OR
    ( Code.Code = VEX_Vpmovzxdq_ymm_xmmm128 ) OR ( Code.Code = EVEX_Vpmovzxdq_xmm_k1z_xmmm64 ) OR ( Code.Code = EVEX_Vpmovzxdq_ymm_k1z_xmmm128 ) OR
    ( Code.Code = EVEX_Vpmovqd_xmmm64_k1z_xmm ) OR ( Code.Code = EVEX_Vpmovqd_xmmm128_k1z_ymm ) OR ( Code.Code = Pcmpgtq_xmm_xmmm128 ) OR
    ( Code.Code = VEX_Vpcmpgtq_xmm_xmm_xmmm128 ) OR ( Code.Code = EVEX_Vpcmpgtq_kr_k1_xmm_xmmm128b64 ) OR ( Code.Code = Pminsb_xmm_xmmm128 ) OR
    ( Code.Code = VEX_Vpminsb_xmm_xmm_xmmm128 ) OR ( Code.Code = EVEX_Vpminsb_xmm_k1z_xmm_xmmm128 ) OR ( Code.Code = EVEX_Vpmovm2d_xmm_kr ) OR
    ( Code.Code = EVEX_Vpmovm2q_xmm_kr ) OR ( Code.Code = Pminsd_xmm_xmmm128 ) OR ( Code.Code = VEX_Vpminsd_xmm_xmm_xmmm128 ) OR
    ( Code.Code = EVEX_Vpminsd_xmm_k1z_xmm_xmmm128b32 ) OR ( Code.Code = EVEX_Vpminsq_xmm_k1z_xmm_xmmm128b64 ) OR ( Code.Code = EVEX_Vpmovd2m_kr_xmm ) OR
    ( Code.Code = EVEX_Vpmovq2m_kr_xmm ) OR ( Code.Code = Pminuw_xmm_xmmm128 ) OR ( Code.Code = VEX_Vpminuw_xmm_xmm_xmmm128 ) OR
    ( Code.Code = EVEX_Vpminuw_xmm_k1z_xmm_xmmm128 ) OR ( Code.Code = EVEX_Vpbroadcastmw2d_xmm_kr ) OR ( Code.Code = Pminud_xmm_xmmm128 ) OR
    ( Code.Code = VEX_Vpminud_xmm_xmm_xmmm128 ) OR ( Code.Code = EVEX_Vpminud_xmm_k1z_xmm_xmmm128b32 ) OR ( Code.Code = EVEX_Vpminuq_xmm_k1z_xmm_xmmm128b64 ) OR
    ( Code.Code = Pmaxsb_xmm_xmmm128 ) OR ( Code.Code = VEX_Vpmaxsb_xmm_xmm_xmmm128 ) OR ( Code.Code = EVEX_Vpmaxsb_xmm_k1z_xmm_xmmm128 ) OR
    ( Code.Code = Pmaxsd_xmm_xmmm128 ) OR ( Code.Code = VEX_Vpmaxsd_xmm_xmm_xmmm128 ) OR ( Code.Code = EVEX_Vpmaxsd_xmm_k1z_xmm_xmmm128b32 ) OR
    ( Code.Code = EVEX_Vpmaxsq_xmm_k1z_xmm_xmmm128b64 ) OR ( Code.Code = Pmaxuw_xmm_xmmm128 ) OR ( Code.Code = VEX_Vpmaxuw_xmm_xmm_xmmm128 ) OR
    ( Code.Code = EVEX_Vpmaxuw_xmm_k1z_xmm_xmmm128 ) OR ( Code.Code = Pmaxud_xmm_xmmm128 ) OR ( Code.Code = VEX_Vpmaxud_xmm_xmm_xmmm128 ) OR
    ( Code.Code = EVEX_Vpmaxud_xmm_k1z_xmm_xmmm128b32 ) OR ( Code.Code = EVEX_Vpmaxuq_xmm_k1z_xmm_xmmm128b64 ) OR ( Code.Code = Pmulld_xmm_xmmm128 ) OR
    ( Code.Code = VEX_Vpmulld_xmm_xmm_xmmm128 ) OR ( Code.Code = EVEX_Vpmulld_xmm_k1z_xmm_xmmm128b32 ) OR ( Code.Code = EVEX_Vpmullq_xmm_k1z_xmm_xmmm128b64 ) OR
    ( Code.Code = Phminposuw_xmm_xmmm128 ) OR ( Code.Code = VEX_Vphminposuw_xmm_xmmm128 ) OR ( Code.Code = EVEX_Vgetexpps_xmm_k1z_xmmm128b32 ) OR
    ( Code.Code = EVEX_Vgetexppd_xmm_k1z_xmmm128b64 ) OR ( Code.Code = EVEX_Vgetexpss_xmm_k1z_xmm_xmmm32_sae ) OR ( Code.Code = EVEX_Vgetexpsd_xmm_k1z_xmm_xmmm64_sae ) OR
    ( Code.Code = EVEX_Vplzcntd_xmm_k1z_xmmm128b32 ) OR ( Code.Code = EVEX_Vplzcntq_xmm_k1z_xmmm128b64 ) OR ( Code.Code = VEX_Vpsrlvd_xmm_xmm_xmmm128 ) OR
    ( Code.Code = VEX_Vpsrlvq_xmm_xmm_xmmm128 ) OR ( Code.Code = EVEX_Vpsrlvd_xmm_k1z_xmm_xmmm128b32 ) OR ( Code.Code = EVEX_Vpsrlvq_xmm_k1z_xmm_xmmm128b64 ) OR
    ( Code.Code = VEX_Vpsravd_xmm_xmm_xmmm128 ) OR ( Code.Code = EVEX_Vpsravd_xmm_k1z_xmm_xmmm128b32 ) OR ( Code.Code = EVEX_Vpsravq_xmm_k1z_xmm_xmmm128b64 ) OR
    ( Code.Code = VEX_Vpsllvd_xmm_xmm_xmmm128 ) OR ( Code.Code = VEX_Vpsllvq_xmm_xmm_xmmm128 ) OR ( Code.Code = EVEX_Vpsllvd_xmm_k1z_xmm_xmmm128b32 ) OR
    ( Code.Code = EVEX_Vpsllvq_xmm_k1z_xmm_xmmm128b64 ) OR ( Code.Code = EVEX_Vrcp14ps_xmm_k1z_xmmm128b32 ) OR ( Code.Code = EVEX_Vrcp14pd_xmm_k1z_xmmm128b64 ) OR
    ( Code.Code = EVEX_Vrcp14ss_xmm_k1z_xmm_xmmm32 ) OR ( Code.Code = EVEX_Vrcp14sd_xmm_k1z_xmm_xmmm64 ) OR ( Code.Code = EVEX_Vrsqrt14ps_xmm_k1z_xmmm128b32 ) OR
    ( Code.Code = EVEX_Vrsqrt14pd_xmm_k1z_xmmm128b64 ) OR ( Code.Code = EVEX_Vrsqrt14ss_xmm_k1z_xmm_xmmm32 ) OR ( Code.Code = EVEX_Vrsqrt14sd_xmm_k1z_xmm_xmmm64 ) OR
    ( Code.Code = EVEX_Vpdpbusd_xmm_k1z_xmm_xmmm128b32 ) OR ( Code.Code = EVEX_Vpdpbusds_xmm_k1z_xmm_xmmm128b32 ) OR ( Code.Code = EVEX_Vpdpwssd_xmm_k1z_xmm_xmmm128b32 ) OR
    ( Code.Code = EVEX_Vdpbf16ps_xmm_k1z_xmm_xmmm128b32 ) OR ( Code.Code = EVEX_Vpdpwssds_xmm_k1z_xmm_xmmm128b32 ) OR ( Code.Code = EVEX_Vpopcntb_xmm_k1z_xmmm128 ) OR
    ( Code.Code = EVEX_Vpopcntw_xmm_k1z_xmmm128 ) OR ( Code.Code = EVEX_Vpopcntd_xmm_k1z_xmmm128b32 ) OR ( Code.Code = EVEX_Vpopcntq_xmm_k1z_xmmm128b64 ) OR
    ( Code.Code = VEX_Vpbroadcastd_xmm_xmmm32 ) OR ( Code.Code = VEX_Vpbroadcastd_ymm_xmmm32 ) OR ( Code.Code = EVEX_Vpbroadcastd_xmm_k1z_xmmm32 ) OR
    ( Code.Code = EVEX_Vpbroadcastd_ymm_k1z_xmmm32 ) OR ( Code.Code = EVEX_Vpbroadcastd_zmm_k1z_xmmm32 ) OR ( Code.Code = VEX_Vpbroadcastq_xmm_xmmm64 ) OR
    ( Code.Code = VEX_Vpbroadcastq_ymm_xmmm64 ) OR ( Code.Code = EVEX_Vbroadcasti32x2_xmm_k1z_xmmm64 ) OR ( Code.Code = EVEX_Vbroadcasti32x2_ymm_k1z_xmmm64 ) OR
    ( Code.Code = EVEX_Vbroadcasti32x2_zmm_k1z_xmmm64 ) OR ( Code.Code = EVEX_Vpbroadcastq_xmm_k1z_xmmm64 ) OR ( Code.Code = EVEX_Vpbroadcastq_ymm_k1z_xmmm64 ) OR
    ( Code.Code = EVEX_Vpbroadcastq_zmm_k1z_xmmm64 ) OR ( Code.Code = EVEX_Vpexpandb_xmm_k1z_xmmm128 ) OR ( Code.Code = EVEX_Vpexpandw_xmm_k1z_xmmm128 ) OR
    ( Code.Code = EVEX_Vpcompressb_xmmm128_k1z_xmm ) OR ( Code.Code = EVEX_Vpcompressw_xmmm128_k1z_xmm ) OR ( Code.Code = EVEX_Vpblendmd_xmm_k1z_xmm_xmmm128b32 ) OR
    ( Code.Code = EVEX_Vpblendmq_xmm_k1z_xmm_xmmm128b64 ) OR ( Code.Code = EVEX_Vblendmps_xmm_k1z_xmm_xmmm128b32 ) OR ( Code.Code = EVEX_Vblendmpd_xmm_k1z_xmm_xmmm128b64 ) OR
    ( Code.Code = EVEX_Vpblendmb_xmm_k1z_xmm_xmmm128 ) OR ( Code.Code = EVEX_Vpblendmw_xmm_k1z_xmm_xmmm128 ) OR ( Code.Code = EVEX_Vp2intersectd_kp1_xmm_xmmm128b32 ) OR
    ( Code.Code = EVEX_Vp2intersectq_kp1_xmm_xmmm128b64 ) OR ( Code.Code = EVEX_Vpshldvw_xmm_k1z_xmm_xmmm128 ) OR ( Code.Code = EVEX_Vpshldvd_xmm_k1z_xmm_xmmm128b32 ) OR
    ( Code.Code = EVEX_Vpshldvq_xmm_k1z_xmm_xmmm128b64 ) OR ( Code.Code = EVEX_Vpshrdvw_xmm_k1z_xmm_xmmm128 ) OR ( Code.Code = EVEX_Vcvtneps2bf16_xmm_k1z_xmmm128b32 ) OR
    ( Code.Code = EVEX_Vcvtneps2bf16_xmm_k1z_ymmm256b32 ) OR ( Code.Code = EVEX_Vcvtne2ps2bf16_xmm_k1z_xmm_xmmm128b32 ) OR ( Code.Code = EVEX_Vpshrdvd_xmm_k1z_xmm_xmmm128b32 ) OR
    ( Code.Code = EVEX_Vpshrdvq_xmm_k1z_xmm_xmmm128b64 ) OR ( Code.Code = EVEX_Vpermi2b_xmm_k1z_xmm_xmmm128 ) OR ( Code.Code = EVEX_Vpermi2w_xmm_k1z_xmm_xmmm128 ) OR
    ( Code.Code = EVEX_Vpermi2d_xmm_k1z_xmm_xmmm128b32 ) OR ( Code.Code = EVEX_Vpermi2q_xmm_k1z_xmm_xmmm128b64 ) OR ( Code.Code = EVEX_Vpermi2ps_xmm_k1z_xmm_xmmm128b32 ) OR
    ( Code.Code = EVEX_Vpermi2pd_xmm_k1z_xmm_xmmm128b64 ) OR ( Code.Code = VEX_Vpbroadcastb_xmm_xmmm8 ) OR ( Code.Code = VEX_Vpbroadcastb_ymm_xmmm8 ) OR
    ( Code.Code = EVEX_Vpbroadcastb_xmm_k1z_xmmm8 ) OR ( Code.Code = EVEX_Vpbroadcastb_ymm_k1z_xmmm8 ) OR ( Code.Code = EVEX_Vpbroadcastb_zmm_k1z_xmmm8 ) OR
    ( Code.Code = VEX_Vpbroadcastw_xmm_xmmm16 ) OR ( Code.Code = VEX_Vpbroadcastw_ymm_xmmm16 ) OR ( Code.Code = EVEX_Vpbroadcastw_xmm_k1z_xmmm16 ) OR
    ( Code.Code = EVEX_Vpbroadcastw_ymm_k1z_xmmm16 ) OR ( Code.Code = EVEX_Vpbroadcastw_zmm_k1z_xmmm16 ) OR ( Code.Code = EVEX_Vpbroadcastb_xmm_k1z_r32 ) OR
    ( Code.Code = EVEX_Vpbroadcastw_xmm_k1z_r32 ) OR ( Code.Code = EVEX_Vpbroadcastd_xmm_k1z_r32 ) OR ( Code.Code = EVEX_Vpbroadcastq_xmm_k1z_r64 ) OR
    ( Code.Code = EVEX_Vpermt2b_xmm_k1z_xmm_xmmm128 ) OR ( Code.Code = EVEX_Vpermt2w_xmm_k1z_xmm_xmmm128 ) OR ( Code.Code = EVEX_Vpermt2d_xmm_k1z_xmm_xmmm128b32 ) OR
    ( Code.Code = EVEX_Vpermt2q_xmm_k1z_xmm_xmmm128b64 ) OR ( Code.Code = EVEX_Vpermt2ps_xmm_k1z_xmm_xmmm128b32 ) OR ( Code.Code = EVEX_Vpermt2pd_xmm_k1z_xmm_xmmm128b64 ) OR
    ( Code.Code = EVEX_Vpmultishiftqb_xmm_k1z_xmm_xmmm128b64 ) OR ( Code.Code = EVEX_Vexpandps_xmm_k1z_xmmm128 ) OR ( Code.Code = EVEX_Vexpandpd_xmm_k1z_xmmm128 ) OR
    ( Code.Code = EVEX_Vpexpandd_xmm_k1z_xmmm128 ) OR ( Code.Code = EVEX_Vpexpandq_xmm_k1z_xmmm128 ) OR ( Code.Code = EVEX_Vcompressps_xmmm128_k1z_xmm ) OR
    ( Code.Code = EVEX_Vcompresspd_xmmm128_k1z_xmm ) OR ( Code.Code = EVEX_Vpcompressd_xmmm128_k1z_xmm ) OR ( Code.Code = EVEX_Vpcompressq_xmmm128_k1z_xmm ) OR
    ( Code.Code = VEX_Vpmaskmovd_xmm_xmm_m128 ) OR ( Code.Code = VEX_Vpmaskmovq_xmm_xmm_m128 ) OR ( Code.Code = EVEX_Vpermb_xmm_k1z_xmm_xmmm128 ) OR
    ( Code.Code = EVEX_Vpermw_xmm_k1z_xmm_xmmm128 ) OR ( Code.Code = VEX_Vpmaskmovd_m128_xmm_xmm ) OR ( Code.Code = VEX_Vpmaskmovq_m128_xmm_xmm ) OR
    ( Code.Code = EVEX_Vpshufbitqmb_kr_k1_xmm_xmmm128 ) OR ( Code.Code = VEX_Vpgatherdd_xmm_vm32x_xmm ) OR ( Code.Code = VEX_Vpgatherdq_xmm_vm32x_xmm ) OR
    ( Code.Code = EVEX_Vpgatherdd_xmm_k1_vm32x ) OR ( Code.Code = EVEX_Vpgatherdq_xmm_k1_vm32x ) OR ( Code.Code = VEX_Vpgatherqd_xmm_vm64x_xmm ) OR
    ( Code.Code = VEX_Vpgatherqd_xmm_vm64y_xmm ) OR ( Code.Code = VEX_Vpgatherqq_xmm_vm64x_xmm ) OR ( Code.Code = EVEX_Vpgatherqd_xmm_k1_vm64x ) OR
    ( Code.Code = EVEX_Vpgatherqd_xmm_k1_vm64y ) OR ( Code.Code = EVEX_Vpgatherqq_xmm_k1_vm64x ) OR ( Code.Code = VEX_Vgatherdps_xmm_vm32x_xmm ) OR
    ( Code.Code = VEX_Vgatherdpd_xmm_vm32x_xmm ) OR ( Code.Code = EVEX_Vgatherdps_xmm_k1_vm32x ) OR ( Code.Code = EVEX_Vgatherdpd_xmm_k1_vm32x ) OR
    ( Code.Code = VEX_Vgatherqps_xmm_vm64x_xmm ) OR ( Code.Code = VEX_Vgatherqps_xmm_vm64y_xmm ) OR ( Code.Code = VEX_Vgatherqpd_xmm_vm64x_xmm ) OR
    ( Code.Code = EVEX_Vgatherqps_xmm_k1_vm64x ) OR ( Code.Code = EVEX_Vgatherqps_xmm_k1_vm64y ) OR ( Code.Code = EVEX_Vgatherqpd_xmm_k1_vm64x ) OR
    ( Code.Code = VEX_Vfmaddsub132ps_xmm_xmm_xmmm128 ) OR ( Code.Code = VEX_Vfmaddsub132pd_xmm_xmm_xmmm128 ) OR ( Code.Code = EVEX_Vfmaddsub132ps_xmm_k1z_xmm_xmmm128b32 ) OR
    ( Code.Code = EVEX_Vfmaddsub132pd_xmm_k1z_xmm_xmmm128b64 ) OR ( Code.Code = VEX_Vfmsubadd132ps_xmm_xmm_xmmm128 ) OR ( Code.Code = VEX_Vfmsubadd132pd_xmm_xmm_xmmm128 ) OR
    ( Code.Code = EVEX_Vfmsubadd132ps_xmm_k1z_xmm_xmmm128b32 ) OR ( Code.Code = EVEX_Vfmsubadd132pd_xmm_k1z_xmm_xmmm128b64 ) OR ( Code.Code = VEX_Vfmadd132ps_xmm_xmm_xmmm128 ) OR
    ( Code.Code = VEX_Vfmadd132pd_xmm_xmm_xmmm128 ) OR ( Code.Code = EVEX_Vfmadd132ps_xmm_k1z_xmm_xmmm128b32 ) OR ( Code.Code = EVEX_Vfmadd132pd_xmm_k1z_xmm_xmmm128b64 ) OR
    ( Code.Code = VEX_Vfmadd132ss_xmm_xmm_xmmm32 ) OR ( Code.Code = VEX_Vfmadd132sd_xmm_xmm_xmmm64 ) OR ( Code.Code = EVEX_Vfmadd132ss_xmm_k1z_xmm_xmmm32_er ) OR
    ( Code.Code = EVEX_Vfmadd132sd_xmm_k1z_xmm_xmmm64_er ) OR ( Code.Code = VEX_Vfmsub132ps_xmm_xmm_xmmm128 ) OR ( Code.Code = VEX_Vfmsub132pd_xmm_xmm_xmmm128 ) OR
    ( Code.Code = EVEX_Vfmsub132ps_xmm_k1z_xmm_xmmm128b32 ) OR ( Code.Code = EVEX_Vfmsub132pd_xmm_k1z_xmm_xmmm128b64 ) OR ( Code.Code = VEX_Vfmsub132ss_xmm_xmm_xmmm32 ) OR
    ( Code.Code = VEX_Vfmsub132sd_xmm_xmm_xmmm64 ) OR ( Code.Code = EVEX_Vfmsub132ss_xmm_k1z_xmm_xmmm32_er ) OR ( Code.Code = EVEX_Vfmsub132sd_xmm_k1z_xmm_xmmm64_er ) OR
    ( Code.Code = EVEX_V4fmaddss_xmm_k1z_xmmp3_m128 ) OR ( Code.Code = VEX_Vfnmadd132ps_xmm_xmm_xmmm128 ) OR ( Code.Code = VEX_Vfnmadd132pd_xmm_xmm_xmmm128 ) OR
    ( Code.Code = EVEX_Vfnmadd132ps_xmm_k1z_xmm_xmmm128b32 ) OR ( Code.Code = EVEX_Vfnmadd132pd_xmm_k1z_xmm_xmmm128b64 ) OR ( Code.Code = VEX_Vfnmadd132ss_xmm_xmm_xmmm32 ) OR
    ( Code.Code = VEX_Vfnmadd132sd_xmm_xmm_xmmm64 ) OR ( Code.Code = EVEX_Vfnmadd132ss_xmm_k1z_xmm_xmmm32_er ) OR ( Code.Code = EVEX_Vfnmadd132sd_xmm_k1z_xmm_xmmm64_er ) OR
    ( Code.Code = VEX_Vfnmsub132ps_xmm_xmm_xmmm128 ) OR ( Code.Code = VEX_Vfnmsub132pd_xmm_xmm_xmmm128 ) OR ( Code.Code = EVEX_Vfnmsub132ps_xmm_k1z_xmm_xmmm128b32 ) OR
    ( Code.Code = EVEX_Vfnmsub132pd_xmm_k1z_xmm_xmmm128b64 ) OR ( Code.Code = VEX_Vfnmsub132ss_xmm_xmm_xmmm32 ) OR ( Code.Code = VEX_Vfnmsub132sd_xmm_xmm_xmmm64 ) OR
    ( Code.Code = EVEX_Vfnmsub132ss_xmm_k1z_xmm_xmmm32_er ) OR ( Code.Code = EVEX_Vfnmsub132sd_xmm_k1z_xmm_xmmm64_er ) OR ( Code.Code = EVEX_Vpscatterdd_vm32x_k1_xmm ) OR
    ( Code.Code = EVEX_Vpscatterdq_vm32x_k1_xmm ) OR ( Code.Code = EVEX_Vpscatterqd_vm64x_k1_xmm ) OR ( Code.Code = EVEX_Vpscatterqd_vm64y_k1_xmm ) OR
    ( Code.Code = EVEX_Vpscatterqq_vm64x_k1_xmm ) OR ( Code.Code = EVEX_Vscatterdps_vm32x_k1_xmm ) OR ( Code.Code = EVEX_Vscatterdpd_vm32x_k1_xmm ) OR
    ( Code.Code = EVEX_Vscatterqps_vm64x_k1_xmm ) OR ( Code.Code = EVEX_Vscatterqps_vm64y_k1_xmm ) OR ( Code.Code = EVEX_Vscatterqpd_vm64x_k1_xmm ) OR
    ( Code.Code = VEX_Vfmaddsub213ps_xmm_xmm_xmmm128 ) OR ( Code.Code = VEX_Vfmaddsub213pd_xmm_xmm_xmmm128 ) OR ( Code.Code = EVEX_Vfmaddsub213ps_xmm_k1z_xmm_xmmm128b32 ) OR
    ( Code.Code = EVEX_Vfmaddsub213pd_xmm_k1z_xmm_xmmm128b64 ) OR ( Code.Code = VEX_Vfmsubadd213ps_xmm_xmm_xmmm128 ) OR ( Code.Code = VEX_Vfmsubadd213pd_xmm_xmm_xmmm128 ) OR
    ( Code.Code = EVEX_Vfmsubadd213ps_xmm_k1z_xmm_xmmm128b32 ) OR ( Code.Code = EVEX_Vfmsubadd213pd_xmm_k1z_xmm_xmmm128b64 ) OR ( Code.Code = VEX_Vfmadd213ps_xmm_xmm_xmmm128 ) OR
    ( Code.Code = VEX_Vfmadd213pd_xmm_xmm_xmmm128 ) OR ( Code.Code = EVEX_Vfmadd213ps_xmm_k1z_xmm_xmmm128b32 ) OR ( Code.Code = EVEX_Vfmadd213pd_xmm_k1z_xmm_xmmm128b64 ) OR
    ( Code.Code = VEX_Vfmadd213ss_xmm_xmm_xmmm32 ) OR ( Code.Code = VEX_Vfmadd213sd_xmm_xmm_xmmm64 ) OR ( Code.Code = EVEX_Vfmadd213ss_xmm_k1z_xmm_xmmm32_er ) OR
    ( Code.Code = EVEX_Vfmadd213sd_xmm_k1z_xmm_xmmm64_er ) OR ( Code.Code = VEX_Vfmsub213ps_xmm_xmm_xmmm128 ) OR ( Code.Code = VEX_Vfmsub213pd_xmm_xmm_xmmm128 ) OR
    ( Code.Code = EVEX_Vfmsub213ps_xmm_k1z_xmm_xmmm128b32 ) OR ( Code.Code = EVEX_Vfmsub213pd_xmm_k1z_xmm_xmmm128b64 ) OR ( Code.Code = VEX_Vfmsub213ss_xmm_xmm_xmmm32 ) OR
    ( Code.Code = VEX_Vfmsub213sd_xmm_xmm_xmmm64 ) OR ( Code.Code = EVEX_Vfmsub213ss_xmm_k1z_xmm_xmmm32_er ) OR ( Code.Code = EVEX_Vfmsub213sd_xmm_k1z_xmm_xmmm64_er ) OR
    ( Code.Code = EVEX_V4fnmaddss_xmm_k1z_xmmp3_m128 ) OR ( Code.Code = VEX_Vfnmadd213ps_xmm_xmm_xmmm128 ) OR ( Code.Code = VEX_Vfnmadd213pd_xmm_xmm_xmmm128 ) OR
    ( Code.Code = EVEX_Vfnmadd213ps_xmm_k1z_xmm_xmmm128b32 ) OR ( Code.Code = EVEX_Vfnmadd213pd_xmm_k1z_xmm_xmmm128b64 ) OR ( Code.Code = VEX_Vfnmadd213ss_xmm_xmm_xmmm32 ) OR
    ( Code.Code = VEX_Vfnmadd213sd_xmm_xmm_xmmm64 ) OR ( Code.Code = EVEX_Vfnmadd213ss_xmm_k1z_xmm_xmmm32_er ) OR ( Code.Code = EVEX_Vfnmadd213sd_xmm_k1z_xmm_xmmm64_er ) OR
    ( Code.Code = VEX_Vfnmsub213ps_xmm_xmm_xmmm128 ) OR ( Code.Code = VEX_Vfnmsub213pd_xmm_xmm_xmmm128 ) OR ( Code.Code = EVEX_Vfnmsub213ps_xmm_k1z_xmm_xmmm128b32 ) OR
    ( Code.Code = EVEX_Vfnmsub213pd_xmm_k1z_xmm_xmmm128b64 ) OR ( Code.Code = VEX_Vfnmsub213ss_xmm_xmm_xmmm32 ) OR ( Code.Code = VEX_Vfnmsub213sd_xmm_xmm_xmmm64 ) OR
    ( Code.Code = EVEX_Vfnmsub213ss_xmm_k1z_xmm_xmmm32_er ) OR ( Code.Code = EVEX_Vfnmsub213sd_xmm_k1z_xmm_xmmm64_er ) OR ( Code.Code = EVEX_Vpmadd52luq_xmm_k1z_xmm_xmmm128b64 ) OR
    ( Code.Code = EVEX_Vpmadd52huq_xmm_k1z_xmm_xmmm128b64 ) OR ( Code.Code = VEX_Vfmaddsub231ps_xmm_xmm_xmmm128 ) OR ( Code.Code = VEX_Vfmaddsub231pd_xmm_xmm_xmmm128 ) OR
    ( Code.Code = EVEX_Vfmaddsub231ps_xmm_k1z_xmm_xmmm128b32 ) OR ( Code.Code = EVEX_Vfmaddsub231pd_xmm_k1z_xmm_xmmm128b64 ) OR ( Code.Code = VEX_Vfmsubadd231ps_xmm_xmm_xmmm128 ) OR
    ( Code.Code = VEX_Vfmsubadd231pd_xmm_xmm_xmmm128 ) OR ( Code.Code = EVEX_Vfmsubadd231ps_xmm_k1z_xmm_xmmm128b32 ) OR ( Code.Code = EVEX_Vfmsubadd231pd_xmm_k1z_xmm_xmmm128b64 ) OR
    ( Code.Code = VEX_Vfmadd231ps_xmm_xmm_xmmm128 ) OR ( Code.Code = VEX_Vfmadd231pd_xmm_xmm_xmmm128 ) OR ( Code.Code = EVEX_Vfmadd231ps_xmm_k1z_xmm_xmmm128b32 ) OR
    ( Code.Code = EVEX_Vfmadd231pd_xmm_k1z_xmm_xmmm128b64 ) OR ( Code.Code = VEX_Vfmadd231ss_xmm_xmm_xmmm32 ) OR ( Code.Code = VEX_Vfmadd231sd_xmm_xmm_xmmm64 ) OR
    ( Code.Code = EVEX_Vfmadd231ss_xmm_k1z_xmm_xmmm32_er ) OR ( Code.Code = EVEX_Vfmadd231sd_xmm_k1z_xmm_xmmm64_er ) OR ( Code.Code = VEX_Vfmsub231ps_xmm_xmm_xmmm128 ) OR
    ( Code.Code = VEX_Vfmsub231pd_xmm_xmm_xmmm128 ) OR ( Code.Code = EVEX_Vfmsub231ps_xmm_k1z_xmm_xmmm128b32 ) OR ( Code.Code = EVEX_Vfmsub231pd_xmm_k1z_xmm_xmmm128b64 ) OR
    ( Code.Code = VEX_Vfmsub231ss_xmm_xmm_xmmm32 ) OR ( Code.Code = VEX_Vfmsub231sd_xmm_xmm_xmmm64 ) OR ( Code.Code = EVEX_Vfmsub231ss_xmm_k1z_xmm_xmmm32_er ) OR
    ( Code.Code = EVEX_Vfmsub231sd_xmm_k1z_xmm_xmmm64_er ) OR ( Code.Code = VEX_Vfnmadd231ps_xmm_xmm_xmmm128 ) OR ( Code.Code = VEX_Vfnmadd231pd_xmm_xmm_xmmm128 ) OR
    ( Code.Code = EVEX_Vfnmadd231ps_xmm_k1z_xmm_xmmm128b32 ) OR ( Code.Code = EVEX_Vfnmadd231pd_xmm_k1z_xmm_xmmm128b64 ) OR ( Code.Code = VEX_Vfnmadd231ss_xmm_xmm_xmmm32 ) OR
    ( Code.Code = VEX_Vfnmadd231sd_xmm_xmm_xmmm64 ) OR ( Code.Code = EVEX_Vfnmadd231ss_xmm_k1z_xmm_xmmm32_er ) OR ( Code.Code = EVEX_Vfnmadd231sd_xmm_k1z_xmm_xmmm64_er ) OR
    ( Code.Code = VEX_Vfnmsub231ps_xmm_xmm_xmmm128 ) OR ( Code.Code = VEX_Vfnmsub231pd_xmm_xmm_xmmm128 ) OR ( Code.Code = EVEX_Vfnmsub231ps_xmm_k1z_xmm_xmmm128b32 ) OR
    ( Code.Code = EVEX_Vfnmsub231pd_xmm_k1z_xmm_xmmm128b64 ) OR ( Code.Code = VEX_Vfnmsub231ss_xmm_xmm_xmmm32 ) OR ( Code.Code = VEX_Vfnmsub231sd_xmm_xmm_xmmm64 ) OR
    ( Code.Code = EVEX_Vfnmsub231ss_xmm_k1z_xmm_xmmm32_er ) OR ( Code.Code = EVEX_Vfnmsub231sd_xmm_k1z_xmm_xmmm64_er ) OR ( Code.Code = EVEX_Vpconflictd_xmm_k1z_xmmm128b32 ) OR
    ( Code.Code = EVEX_Vpconflictq_xmm_k1z_xmmm128b64 ) OR ( Code.Code = Sha1nexte_xmm_xmmm128 ) OR ( Code.Code = Sha1msg1_xmm_xmmm128 ) OR
    ( Code.Code = Sha1msg2_xmm_xmmm128 ) OR ( Code.Code = Sha256rnds2_xmm_xmmm128 ) OR ( Code.Code = EVEX_Vrcp28ss_xmm_k1z_xmm_xmmm32_sae ) OR
    ( Code.Code = EVEX_Vrcp28sd_xmm_k1z_xmm_xmmm64_sae ) OR ( Code.Code = Sha256msg1_xmm_xmmm128 ) OR ( Code.Code = Sha256msg2_xmm_xmmm128 ) OR
    ( Code.Code = EVEX_Vrsqrt28ss_xmm_k1z_xmm_xmmm32_sae ) OR ( Code.Code = EVEX_Vrsqrt28sd_xmm_k1z_xmm_xmmm64_sae ) OR ( Code.Code = Gf2p8mulb_xmm_xmmm128 ) OR
    ( Code.Code = VEX_Vgf2p8mulb_xmm_xmm_xmmm128 ) OR ( Code.Code = EVEX_Vgf2p8mulb_xmm_k1z_xmm_xmmm128 ) OR ( Code.Code = Aesimc_xmm_xmmm128 ) OR
    ( Code.Code = VEX_Vaesimc_xmm_xmmm128 ) OR ( Code.Code = Aesenc_xmm_xmmm128 ) OR ( Code.Code = VEX_Vaesenc_xmm_xmm_xmmm128 ) OR
    ( Code.Code = EVEX_Vaesenc_xmm_xmm_xmmm128 ) OR ( Code.Code = Aesenclast_xmm_xmmm128 ) OR ( Code.Code = VEX_Vaesenclast_xmm_xmm_xmmm128 ) OR
    ( Code.Code = EVEX_Vaesenclast_xmm_xmm_xmmm128 ) OR ( Code.Code = Aesdec_xmm_xmmm128 ) OR ( Code.Code = VEX_Vaesdec_xmm_xmm_xmmm128 ) OR
    ( Code.Code = EVEX_Vaesdec_xmm_xmm_xmmm128 ) OR ( Code.Code = Aesdeclast_xmm_xmmm128 ) OR ( Code.Code = VEX_Vaesdeclast_xmm_xmm_xmmm128 ) OR
    ( Code.Code = EVEX_Vaesdeclast_xmm_xmm_xmmm128 ) OR ( Code.Code = VEX_Vpblendd_xmm_xmm_xmmm128_imm8 ) OR ( Code.Code = EVEX_Valignd_xmm_k1z_xmm_xmmm128b32_imm8 ) OR
    ( Code.Code = EVEX_Valignq_xmm_k1z_xmm_xmmm128b64_imm8 ) OR ( Code.Code = VEX_Vpermilps_xmm_xmmm128_imm8 ) OR ( Code.Code = EVEX_Vpermilps_xmm_k1z_xmmm128b32_imm8 ) OR
    ( Code.Code = VEX_Vpermilpd_xmm_xmmm128_imm8 ) OR ( Code.Code = EVEX_Vpermilpd_xmm_k1z_xmmm128b64_imm8 ) OR ( Code.Code = Roundps_xmm_xmmm128_imm8 ) OR
    ( Code.Code = VEX_Vroundps_xmm_xmmm128_imm8 ) OR ( Code.Code = EVEX_Vrndscaleps_xmm_k1z_xmmm128b32_imm8 ) OR ( Code.Code = Roundpd_xmm_xmmm128_imm8 ) OR
    ( Code.Code = VEX_Vroundpd_xmm_xmmm128_imm8 ) OR ( Code.Code = EVEX_Vrndscalepd_xmm_k1z_xmmm128b64_imm8 ) OR ( Code.Code = Roundss_xmm_xmmm32_imm8 ) OR
    ( Code.Code = VEX_Vroundss_xmm_xmm_xmmm32_imm8 ) OR ( Code.Code = EVEX_Vrndscaless_xmm_k1z_xmm_xmmm32_imm8_sae ) OR ( Code.Code = Roundsd_xmm_xmmm64_imm8 ) OR
    ( Code.Code = VEX_Vroundsd_xmm_xmm_xmmm64_imm8 ) OR ( Code.Code = EVEX_Vrndscalesd_xmm_k1z_xmm_xmmm64_imm8_sae ) OR ( Code.Code = Blendps_xmm_xmmm128_imm8 ) OR
    ( Code.Code = VEX_Vblendps_xmm_xmm_xmmm128_imm8 ) OR ( Code.Code = Blendpd_xmm_xmmm128_imm8 ) OR ( Code.Code = VEX_Vblendpd_xmm_xmm_xmmm128_imm8 ) OR
    ( Code.Code = Pblendw_xmm_xmmm128_imm8 ) OR ( Code.Code = VEX_Vpblendw_xmm_xmm_xmmm128_imm8 ) OR ( Code.Code = Palignr_xmm_xmmm128_imm8 ) OR
    ( Code.Code = VEX_Vpalignr_xmm_xmm_xmmm128_imm8 ) OR ( Code.Code = EVEX_Vpalignr_xmm_k1z_xmm_xmmm128_imm8 ) OR ( Code.Code = Pextrb_r32m8_xmm_imm8 ) OR
    ( Code.Code = Pextrb_r64m8_xmm_imm8 ) OR ( Code.Code = VEX_Vpextrb_r32m8_xmm_imm8 ) OR ( Code.Code = VEX_Vpextrb_r64m8_xmm_imm8 ) OR
    ( Code.Code = EVEX_Vpextrb_r32m8_xmm_imm8 ) OR ( Code.Code = EVEX_Vpextrb_r64m8_xmm_imm8 ) OR ( Code.Code = Pextrw_r32m16_xmm_imm8 ) OR
    ( Code.Code = Pextrw_r64m16_xmm_imm8 ) OR ( Code.Code = VEX_Vpextrw_r32m16_xmm_imm8 ) OR ( Code.Code = VEX_Vpextrw_r64m16_xmm_imm8 ) OR
    ( Code.Code = EVEX_Vpextrw_r32m16_xmm_imm8 ) OR ( Code.Code = EVEX_Vpextrw_r64m16_xmm_imm8 ) OR ( Code.Code = Pextrd_rm32_xmm_imm8 ) OR
    ( Code.Code = Pextrq_rm64_xmm_imm8 ) OR ( Code.Code = VEX_Vpextrd_rm32_xmm_imm8 ) OR ( Code.Code = VEX_Vpextrq_rm64_xmm_imm8 ) OR
    ( Code.Code = EVEX_Vpextrd_rm32_xmm_imm8 ) OR ( Code.Code = EVEX_Vpextrq_rm64_xmm_imm8 ) OR ( Code.Code = Extractps_rm32_xmm_imm8 ) OR
    ( Code.Code = Extractps_r64m32_xmm_imm8 ) OR ( Code.Code = VEX_Vextractps_rm32_xmm_imm8 ) OR ( Code.Code = VEX_Vextractps_r64m32_xmm_imm8 ) OR
    ( Code.Code = EVEX_Vextractps_rm32_xmm_imm8 ) OR ( Code.Code = EVEX_Vextractps_r64m32_xmm_imm8 ) OR ( Code.Code = VEX_Vinsertf128_ymm_ymm_xmmm128_imm8 ) OR
    ( Code.Code = EVEX_Vinsertf32x4_ymm_k1z_ymm_xmmm128_imm8 ) OR ( Code.Code = EVEX_Vinsertf32x4_zmm_k1z_zmm_xmmm128_imm8 ) OR ( Code.Code = EVEX_Vinsertf64x2_ymm_k1z_ymm_xmmm128_imm8 ) OR
    ( Code.Code = EVEX_Vinsertf64x2_zmm_k1z_zmm_xmmm128_imm8 ) OR ( Code.Code = VEX_Vextractf128_xmmm128_ymm_imm8 ) OR ( Code.Code = EVEX_Vextractf32x4_xmmm128_k1z_ymm_imm8 ) OR
    ( Code.Code = EVEX_Vextractf32x4_xmmm128_k1z_zmm_imm8 ) OR ( Code.Code = EVEX_Vextractf64x2_xmmm128_k1z_ymm_imm8 ) OR ( Code.Code = EVEX_Vextractf64x2_xmmm128_k1z_zmm_imm8 ) OR
    ( Code.Code = VEX_Vcvtps2ph_xmmm64_xmm_imm8 ) OR ( Code.Code = VEX_Vcvtps2ph_xmmm128_ymm_imm8 ) OR ( Code.Code = EVEX_Vcvtps2ph_xmmm64_k1z_xmm_imm8 ) OR
    ( Code.Code = EVEX_Vcvtps2ph_xmmm128_k1z_ymm_imm8 ) OR ( Code.Code = EVEX_Vpcmpud_kr_k1_xmm_xmmm128b32_imm8 ) OR ( Code.Code = EVEX_Vpcmpuq_kr_k1_xmm_xmmm128b64_imm8 ) OR
    ( Code.Code = EVEX_Vpcmpd_kr_k1_xmm_xmmm128b32_imm8 ) OR ( Code.Code = EVEX_Vpcmpq_kr_k1_xmm_xmmm128b64_imm8 ) OR ( Code.Code = Pinsrb_xmm_r32m8_imm8 ) OR
    ( Code.Code = Pinsrb_xmm_r64m8_imm8 ) OR ( Code.Code = VEX_Vpinsrb_xmm_xmm_r32m8_imm8 ) OR ( Code.Code = VEX_Vpinsrb_xmm_xmm_r64m8_imm8 ) OR
    ( Code.Code = EVEX_Vpinsrb_xmm_xmm_r32m8_imm8 ) OR ( Code.Code = EVEX_Vpinsrb_xmm_xmm_r64m8_imm8 ) OR ( Code.Code = Insertps_xmm_xmmm32_imm8 ) OR
    ( Code.Code = VEX_Vinsertps_xmm_xmm_xmmm32_imm8 ) OR ( Code.Code = EVEX_Vinsertps_xmm_xmm_xmmm32_imm8 ) OR ( Code.Code = Pinsrd_xmm_rm32_imm8 ) OR
    ( Code.Code = Pinsrq_xmm_rm64_imm8 ) OR ( Code.Code = VEX_Vpinsrd_xmm_xmm_rm32_imm8 ) OR ( Code.Code = VEX_Vpinsrq_xmm_xmm_rm64_imm8 ) OR
    ( Code.Code = EVEX_Vpinsrd_xmm_xmm_rm32_imm8 ) OR ( Code.Code = EVEX_Vpinsrq_xmm_xmm_rm64_imm8 ) OR ( Code.Code = EVEX_Vpternlogd_xmm_k1z_xmm_xmmm128b32_imm8 ) OR
    ( Code.Code = EVEX_Vpternlogq_xmm_k1z_xmm_xmmm128b64_imm8 ) OR ( Code.Code = EVEX_Vgetmantps_xmm_k1z_xmmm128b32_imm8 ) OR ( Code.Code = EVEX_Vgetmantpd_xmm_k1z_xmmm128b64_imm8 ) OR
    ( Code.Code = EVEX_Vgetmantss_xmm_k1z_xmm_xmmm32_imm8_sae ) OR ( Code.Code = EVEX_Vgetmantsd_xmm_k1z_xmm_xmmm64_imm8_sae ) OR ( Code.Code = VEX_Vinserti128_ymm_ymm_xmmm128_imm8 ) OR
    ( Code.Code = EVEX_Vinserti32x4_ymm_k1z_ymm_xmmm128_imm8 ) OR ( Code.Code = EVEX_Vinserti32x4_zmm_k1z_zmm_xmmm128_imm8 ) OR ( Code.Code = EVEX_Vinserti64x2_ymm_k1z_ymm_xmmm128_imm8 ) OR
    ( Code.Code = EVEX_Vinserti64x2_zmm_k1z_zmm_xmmm128_imm8 ) OR ( Code.Code = VEX_Vextracti128_xmmm128_ymm_imm8 ) OR ( Code.Code = EVEX_Vextracti32x4_xmmm128_k1z_ymm_imm8 ) OR
    ( Code.Code = EVEX_Vextracti32x4_xmmm128_k1z_zmm_imm8 ) OR ( Code.Code = EVEX_Vextracti64x2_xmmm128_k1z_ymm_imm8 ) OR ( Code.Code = EVEX_Vextracti64x2_xmmm128_k1z_zmm_imm8 ) OR
    ( Code.Code = EVEX_Vpcmpub_kr_k1_xmm_xmmm128_imm8 ) OR ( Code.Code = EVEX_Vpcmpuw_kr_k1_xmm_xmmm128_imm8 ) OR ( Code.Code = EVEX_Vpcmpb_kr_k1_xmm_xmmm128_imm8 ) OR
    ( Code.Code = EVEX_Vpcmpw_kr_k1_xmm_xmmm128_imm8 ) OR ( Code.Code = Dpps_xmm_xmmm128_imm8 ) OR ( Code.Code = VEX_Vdpps_xmm_xmm_xmmm128_imm8 ) OR
    ( Code.Code = Dppd_xmm_xmmm128_imm8 ) OR ( Code.Code = VEX_Vdppd_xmm_xmm_xmmm128_imm8 ) OR ( Code.Code = Mpsadbw_xmm_xmmm128_imm8 ) OR
    ( Code.Code = VEX_Vmpsadbw_xmm_xmm_xmmm128_imm8 ) OR ( Code.Code = EVEX_Vdbpsadbw_xmm_k1z_xmm_xmmm128_imm8 ) OR ( Code.Code = Pclmulqdq_xmm_xmmm128_imm8 ) OR
    ( Code.Code = VEX_Vpclmulqdq_xmm_xmm_xmmm128_imm8 ) OR ( Code.Code = EVEX_Vpclmulqdq_xmm_xmm_xmmm128_imm8 ) OR ( Code.Code = VEX_Vpermil2ps_xmm_xmm_xmmm128_xmm_imm4 ) OR
    ( Code.Code = VEX_Vpermil2ps_xmm_xmm_xmm_xmmm128_imm4 ) OR ( Code.Code = VEX_Vpermil2pd_xmm_xmm_xmmm128_xmm_imm4 ) OR ( Code.Code = VEX_Vpermil2pd_xmm_xmm_xmm_xmmm128_imm4 ) OR
    ( Code.Code = VEX_Vblendvps_xmm_xmm_xmmm128_xmm ) OR ( Code.Code = VEX_Vblendvpd_xmm_xmm_xmmm128_xmm ) OR ( Code.Code = VEX_Vpblendvb_xmm_xmm_xmmm128_xmm ) OR
    ( Code.Code = EVEX_Vrangeps_xmm_k1z_xmm_xmmm128b32_imm8 ) OR ( Code.Code = EVEX_Vrangepd_xmm_k1z_xmm_xmmm128b64_imm8 ) OR ( Code.Code = EVEX_Vrangess_xmm_k1z_xmm_xmmm32_imm8_sae ) OR
    ( Code.Code = EVEX_Vrangesd_xmm_k1z_xmm_xmmm64_imm8_sae ) OR ( Code.Code = EVEX_Vfixupimmps_xmm_k1z_xmm_xmmm128b32_imm8 ) OR ( Code.Code = EVEX_Vfixupimmpd_xmm_k1z_xmm_xmmm128b64_imm8 ) OR
    ( Code.Code = EVEX_Vfixupimmss_xmm_k1z_xmm_xmmm32_imm8_sae ) OR ( Code.Code = EVEX_Vfixupimmsd_xmm_k1z_xmm_xmmm64_imm8_sae ) OR ( Code.Code = EVEX_Vreduceps_xmm_k1z_xmmm128b32_imm8 ) OR
    ( Code.Code = EVEX_Vreducepd_xmm_k1z_xmmm128b64_imm8 ) OR ( Code.Code = EVEX_Vreducess_xmm_k1z_xmm_xmmm32_imm8_sae ) OR ( Code.Code = EVEX_Vreducesd_xmm_k1z_xmm_xmmm64_imm8_sae ) OR
    ( Code.Code = VEX_Vfmaddsubps_xmm_xmm_xmmm128_xmm ) OR ( Code.Code = VEX_Vfmaddsubps_xmm_xmm_xmm_xmmm128 ) OR ( Code.Code = VEX_Vfmaddsubpd_xmm_xmm_xmmm128_xmm ) OR
    ( Code.Code = VEX_Vfmaddsubpd_xmm_xmm_xmm_xmmm128 ) OR ( Code.Code = VEX_Vfmsubaddps_xmm_xmm_xmmm128_xmm ) OR ( Code.Code = VEX_Vfmsubaddps_xmm_xmm_xmm_xmmm128 ) OR
    ( Code.Code = VEX_Vfmsubaddpd_xmm_xmm_xmmm128_xmm ) OR ( Code.Code = VEX_Vfmsubaddpd_xmm_xmm_xmm_xmmm128 ) OR ( Code.Code = Pcmpestrm_xmm_xmmm128_imm8 ) OR
    ( Code.Code = Pcmpestrm64_xmm_xmmm128_imm8 ) OR ( Code.Code = VEX_Vpcmpestrm_xmm_xmmm128_imm8 ) OR ( Code.Code = VEX_Vpcmpestrm64_xmm_xmmm128_imm8 ) OR
    ( Code.Code = Pcmpestri_xmm_xmmm128_imm8 ) OR ( Code.Code = Pcmpestri64_xmm_xmmm128_imm8 ) OR ( Code.Code = VEX_Vpcmpestri_xmm_xmmm128_imm8 ) OR
    ( Code.Code = VEX_Vpcmpestri64_xmm_xmmm128_imm8 ) OR ( Code.Code = Pcmpistrm_xmm_xmmm128_imm8 ) OR ( Code.Code = VEX_Vpcmpistrm_xmm_xmmm128_imm8 ) OR
    ( Code.Code = Pcmpistri_xmm_xmmm128_imm8 ) OR ( Code.Code = VEX_Vpcmpistri_xmm_xmmm128_imm8 ) OR ( Code.Code = EVEX_Vfpclassps_kr_k1_xmmm128b32_imm8 ) OR
    ( Code.Code = EVEX_Vfpclasspd_kr_k1_xmmm128b64_imm8 ) OR ( Code.Code = EVEX_Vfpclassss_kr_k1_xmmm32_imm8 ) OR ( Code.Code = EVEX_Vfpclasssd_kr_k1_xmmm64_imm8 ) OR
    ( Code.Code = VEX_Vfmaddps_xmm_xmm_xmmm128_xmm ) OR ( Code.Code = VEX_Vfmaddps_xmm_xmm_xmm_xmmm128 ) OR ( Code.Code = VEX_Vfmaddpd_xmm_xmm_xmmm128_xmm ) OR
    ( Code.Code = VEX_Vfmaddpd_xmm_xmm_xmm_xmmm128 ) OR ( Code.Code = VEX_Vfmaddss_xmm_xmm_xmmm32_xmm ) OR ( Code.Code = VEX_Vfmaddss_xmm_xmm_xmm_xmmm32 ) OR
    ( Code.Code = VEX_Vfmaddsd_xmm_xmm_xmmm64_xmm ) OR ( Code.Code = VEX_Vfmaddsd_xmm_xmm_xmm_xmmm64 ) OR ( Code.Code = VEX_Vfmsubps_xmm_xmm_xmmm128_xmm ) OR
    ( Code.Code = VEX_Vfmsubps_xmm_xmm_xmm_xmmm128 ) OR ( Code.Code = VEX_Vfmsubpd_xmm_xmm_xmmm128_xmm ) OR ( Code.Code = VEX_Vfmsubpd_xmm_xmm_xmm_xmmm128 ) OR
    ( Code.Code = VEX_Vfmsubss_xmm_xmm_xmmm32_xmm ) OR ( Code.Code = VEX_Vfmsubss_xmm_xmm_xmm_xmmm32 ) OR ( Code.Code = VEX_Vfmsubsd_xmm_xmm_xmmm64_xmm ) OR
    ( Code.Code = VEX_Vfmsubsd_xmm_xmm_xmm_xmmm64 ) OR ( Code.Code = EVEX_Vpshldw_xmm_k1z_xmm_xmmm128_imm8 ) OR ( Code.Code = EVEX_Vpshldd_xmm_k1z_xmm_xmmm128b32_imm8 ) OR
    ( Code.Code = EVEX_Vpshldq_xmm_k1z_xmm_xmmm128b64_imm8 ) OR ( Code.Code = EVEX_Vpshrdw_xmm_k1z_xmm_xmmm128_imm8 ) OR ( Code.Code = EVEX_Vpshrdd_xmm_k1z_xmm_xmmm128b32_imm8 ) OR
    ( Code.Code = EVEX_Vpshrdq_xmm_k1z_xmm_xmmm128b64_imm8 ) OR ( Code.Code = VEX_Vfnmaddps_xmm_xmm_xmmm128_xmm ) OR ( Code.Code = VEX_Vfnmaddps_xmm_xmm_xmm_xmmm128 ) OR
    ( Code.Code = VEX_Vfnmaddpd_xmm_xmm_xmmm128_xmm ) OR ( Code.Code = VEX_Vfnmaddpd_xmm_xmm_xmm_xmmm128 ) OR ( Code.Code = VEX_Vfnmaddss_xmm_xmm_xmmm32_xmm ) OR
    ( Code.Code = VEX_Vfnmaddss_xmm_xmm_xmm_xmmm32 ) OR ( Code.Code = VEX_Vfnmaddsd_xmm_xmm_xmmm64_xmm ) OR ( Code.Code = VEX_Vfnmaddsd_xmm_xmm_xmm_xmmm64 ) OR
    ( Code.Code = VEX_Vfnmsubps_xmm_xmm_xmmm128_xmm ) OR ( Code.Code = VEX_Vfnmsubps_xmm_xmm_xmm_xmmm128 ) OR ( Code.Code = VEX_Vfnmsubpd_xmm_xmm_xmmm128_xmm ) OR
    ( Code.Code = VEX_Vfnmsubpd_xmm_xmm_xmm_xmmm128 ) OR ( Code.Code = VEX_Vfnmsubss_xmm_xmm_xmmm32_xmm ) OR ( Code.Code = VEX_Vfnmsubss_xmm_xmm_xmm_xmmm32 ) OR
    ( Code.Code = VEX_Vfnmsubsd_xmm_xmm_xmmm64_xmm ) OR ( Code.Code = VEX_Vfnmsubsd_xmm_xmm_xmm_xmmm64 ) OR ( Code.Code = Sha1rnds4_xmm_xmmm128_imm8 ) OR
    ( Code.Code = Gf2p8affineqb_xmm_xmmm128_imm8 ) OR ( Code.Code = VEX_Vgf2p8affineqb_xmm_xmm_xmmm128_imm8 ) OR ( Code.Code = EVEX_Vgf2p8affineqb_xmm_k1z_xmm_xmmm128b64_imm8 ) OR
    ( Code.Code = Gf2p8affineinvqb_xmm_xmmm128_imm8 ) OR ( Code.Code = VEX_Vgf2p8affineinvqb_xmm_xmm_xmmm128_imm8 ) OR ( Code.Code = EVEX_Vgf2p8affineinvqb_xmm_k1z_xmm_xmmm128b64_imm8 ) OR
    ( Code.Code = Aeskeygenassist_xmm_xmmm128_imm8 ) OR ( Code.Code = VEX_Vaeskeygenassist_xmm_xmmm128_imm8 ) OR ( Code.Code = XOP_Vpmacssww_xmm_xmm_xmmm128_xmm ) OR
    ( Code.Code = XOP_Vpmacsswd_xmm_xmm_xmmm128_xmm ) OR ( Code.Code = XOP_Vpmacssdql_xmm_xmm_xmmm128_xmm ) OR ( Code.Code = XOP_Vpmacssdd_xmm_xmm_xmmm128_xmm ) OR
    ( Code.Code = XOP_Vpmacssdqh_xmm_xmm_xmmm128_xmm ) OR ( Code.Code = XOP_Vpmacsww_xmm_xmm_xmmm128_xmm ) OR ( Code.Code = XOP_Vpmacswd_xmm_xmm_xmmm128_xmm ) OR
    ( Code.Code = XOP_Vpmacsdql_xmm_xmm_xmmm128_xmm ) OR ( Code.Code = XOP_Vpmacsdd_xmm_xmm_xmmm128_xmm ) OR ( Code.Code = XOP_Vpmacsdqh_xmm_xmm_xmmm128_xmm ) OR
    ( Code.Code = XOP_Vpcmov_xmm_xmm_xmmm128_xmm ) OR ( Code.Code = XOP_Vpcmov_xmm_xmm_xmm_xmmm128 ) OR ( Code.Code = XOP_Vpperm_xmm_xmm_xmmm128_xmm ) OR
    ( Code.Code = XOP_Vpperm_xmm_xmm_xmm_xmmm128 ) OR ( Code.Code = XOP_Vpmadcsswd_xmm_xmm_xmmm128_xmm ) OR ( Code.Code = XOP_Vpmadcswd_xmm_xmm_xmmm128_xmm ) OR
    ( Code.Code = XOP_Vprotb_xmm_xmmm128_imm8 ) OR ( Code.Code = XOP_Vprotw_xmm_xmmm128_imm8 ) OR ( Code.Code = XOP_Vprotd_xmm_xmmm128_imm8 ) OR
    ( Code.Code = XOP_Vprotq_xmm_xmmm128_imm8 ) OR ( Code.Code = XOP_Vpcomb_xmm_xmm_xmmm128_imm8 ) OR ( Code.Code = XOP_Vpcomw_xmm_xmm_xmmm128_imm8 ) OR
    ( Code.Code = XOP_Vpcomd_xmm_xmm_xmmm128_imm8 ) OR ( Code.Code = XOP_Vpcomq_xmm_xmm_xmmm128_imm8 ) OR ( Code.Code = XOP_Vpcomub_xmm_xmm_xmmm128_imm8 ) OR
    ( Code.Code = XOP_Vpcomuw_xmm_xmm_xmmm128_imm8 ) OR ( Code.Code = XOP_Vpcomud_xmm_xmm_xmmm128_imm8 ) OR ( Code.Code = XOP_Vpcomuq_xmm_xmm_xmmm128_imm8 ) OR
    ( Code.Code = XOP_Vfrczps_xmm_xmmm128 ) OR ( Code.Code = XOP_Vfrczpd_xmm_xmmm128 ) OR ( Code.Code = XOP_Vfrczss_xmm_xmmm32 ) OR
    ( Code.Code = XOP_Vfrczsd_xmm_xmmm64 ) OR ( Code.Code = XOP_Vprotb_xmm_xmmm128_xmm ) OR ( Code.Code = XOP_Vprotb_xmm_xmm_xmmm128 ) OR
    ( Code.Code = XOP_Vprotw_xmm_xmmm128_xmm ) OR ( Code.Code = XOP_Vprotw_xmm_xmm_xmmm128 ) OR ( Code.Code = XOP_Vprotd_xmm_xmmm128_xmm ) OR
    ( Code.Code = XOP_Vprotd_xmm_xmm_xmmm128 ) OR ( Code.Code = XOP_Vprotq_xmm_xmmm128_xmm ) OR ( Code.Code = XOP_Vprotq_xmm_xmm_xmmm128 ) OR
    ( Code.Code = XOP_Vpshlb_xmm_xmmm128_xmm ) OR ( Code.Code = XOP_Vpshlb_xmm_xmm_xmmm128 ) OR ( Code.Code = XOP_Vpshlw_xmm_xmmm128_xmm ) OR
    ( Code.Code = XOP_Vpshlw_xmm_xmm_xmmm128 ) OR ( Code.Code = XOP_Vpshld_xmm_xmmm128_xmm ) OR ( Code.Code = XOP_Vpshld_xmm_xmm_xmmm128 ) OR
    ( Code.Code = XOP_Vpshlq_xmm_xmmm128_xmm ) OR ( Code.Code = XOP_Vpshlq_xmm_xmm_xmmm128 ) OR ( Code.Code = XOP_Vpshab_xmm_xmmm128_xmm ) OR
    ( Code.Code = XOP_Vpshab_xmm_xmm_xmmm128 ) OR ( Code.Code = XOP_Vpshaw_xmm_xmmm128_xmm ) OR ( Code.Code = XOP_Vpshaw_xmm_xmm_xmmm128 ) OR
    ( Code.Code = XOP_Vpshad_xmm_xmmm128_xmm ) OR ( Code.Code = XOP_Vpshad_xmm_xmm_xmmm128 ) OR ( Code.Code = XOP_Vpshaq_xmm_xmmm128_xmm ) OR
    ( Code.Code = XOP_Vpshaq_xmm_xmm_xmmm128 ) OR ( Code.Code = XOP_Vphaddbw_xmm_xmmm128 ) OR ( Code.Code = XOP_Vphaddbd_xmm_xmmm128 ) OR
    ( Code.Code = XOP_Vphaddbq_xmm_xmmm128 ) OR ( Code.Code = XOP_Vphaddwd_xmm_xmmm128 ) OR ( Code.Code = XOP_Vphaddwq_xmm_xmmm128 ) OR
    ( Code.Code = XOP_Vphadddq_xmm_xmmm128 ) OR ( Code.Code = XOP_Vphaddubw_xmm_xmmm128 ) OR ( Code.Code = XOP_Vphaddubd_xmm_xmmm128 ) OR
    ( Code.Code = XOP_Vphaddubq_xmm_xmmm128 ) OR ( Code.Code = XOP_Vphadduwd_xmm_xmmm128 ) OR ( Code.Code = XOP_Vphadduwq_xmm_xmmm128 ) OR
    ( Code.Code = XOP_Vphaddudq_xmm_xmmm128 ) OR ( Code.Code = XOP_Vphsubbw_xmm_xmmm128 ) OR ( Code.Code = XOP_Vphsubwd_xmm_xmmm128 ) OR
    ( Code.Code = XOP_Vphsubdq_xmm_xmmm128 ) OR ( Code.Code = Loadiwkey_xmm_xmm ) OR ( Code.Code = Aesenc128kl_xmm_m384 ) OR
    ( Code.Code = Aesdec128kl_xmm_m384 ) OR ( Code.Code = Aesenc256kl_xmm_m512 ) OR ( Code.Code = Aesdec256kl_xmm_m512 ) OR
    ( Code.Code = VEX_Vbroadcastss_xmm_xmm ) OR ( Code.Code = VEX_Vbroadcastss_ymm_xmm ) OR ( Code.Code = VEX_Vbroadcastsd_ymm_xmm ) OR
    ( Code.Code = VEX_Vpdpbusd_xmm_xmm_xmmm128 ) OR ( Code.Code = VEX_Vpdpbusds_xmm_xmm_xmmm128 ) OR ( Code.Code = VEX_Vpdpwssd_xmm_xmm_xmmm128 ) OR
    ( Code.Code = VEX_Vpdpwssds_xmm_xmm_xmmm128 ) OR ( Code.Code = EVEX_Vaddph_xmm_k1z_xmm_xmmm128b16 ) OR ( Code.Code = EVEX_Vaddsh_xmm_k1z_xmm_xmmm16_er ) OR
    ( Code.Code = EVEX_Vcmpph_kr_k1_xmm_xmmm128b16_imm8 ) OR ( Code.Code = EVEX_Vcmpsh_kr_k1_xmm_xmmm16_imm8_sae ) OR ( Code.Code = EVEX_Vcomish_xmm_xmmm16_sae ) OR
    ( Code.Code = EVEX_Vcvtdq2ph_xmm_k1z_xmmm128b32 ) OR ( Code.Code = EVEX_Vcvtdq2ph_xmm_k1z_ymmm256b32 ) OR ( Code.Code = EVEX_Vcvtpd2ph_xmm_k1z_xmmm128b64 ) OR
    ( Code.Code = EVEX_Vcvtpd2ph_xmm_k1z_ymmm256b64 ) OR ( Code.Code = EVEX_Vcvtpd2ph_xmm_k1z_zmmm512b64_er ) OR ( Code.Code = EVEX_Vcvtph2dq_xmm_k1z_xmmm64b16 ) OR
    ( Code.Code = EVEX_Vcvtph2dq_ymm_k1z_xmmm128b16 ) OR ( Code.Code = EVEX_Vcvtph2pd_xmm_k1z_xmmm32b16 ) OR ( Code.Code = EVEX_Vcvtph2pd_ymm_k1z_xmmm64b16 ) OR
    ( Code.Code = EVEX_Vcvtph2pd_zmm_k1z_xmmm128b16_sae ) OR ( Code.Code = EVEX_Vcvtph2psx_xmm_k1z_xmmm64b16 ) OR ( Code.Code = EVEX_Vcvtph2psx_ymm_k1z_xmmm128b16 ) OR
    ( Code.Code = EVEX_Vcvtph2qq_xmm_k1z_xmmm32b16 ) OR ( Code.Code = EVEX_Vcvtph2qq_ymm_k1z_xmmm64b16 ) OR ( Code.Code = EVEX_Vcvtph2qq_zmm_k1z_xmmm128b16_er ) OR
    ( Code.Code = EVEX_Vcvtph2udq_xmm_k1z_xmmm64b16 ) OR ( Code.Code = EVEX_Vcvtph2udq_ymm_k1z_xmmm128b16 ) OR ( Code.Code = EVEX_Vcvtph2uqq_xmm_k1z_xmmm32b16 ) OR
    ( Code.Code = EVEX_Vcvtph2uqq_ymm_k1z_xmmm64b16 ) OR ( Code.Code = EVEX_Vcvtph2uqq_zmm_k1z_xmmm128b16_er ) OR ( Code.Code = EVEX_Vcvtph2uw_xmm_k1z_xmmm128b16 ) OR
    ( Code.Code = EVEX_Vcvtph2w_xmm_k1z_xmmm128b16 ) OR ( Code.Code = EVEX_Vcvtps2phx_xmm_k1z_xmmm128b32 ) OR ( Code.Code = EVEX_Vcvtps2phx_xmm_k1z_ymmm256b32 ) OR
    ( Code.Code = EVEX_Vcvtqq2ph_xmm_k1z_xmmm128b64 ) OR ( Code.Code = EVEX_Vcvtqq2ph_xmm_k1z_ymmm256b64 ) OR ( Code.Code = EVEX_Vcvtqq2ph_xmm_k1z_zmmm512b64_er ) OR
    ( Code.Code = EVEX_Vcvtsd2sh_xmm_k1z_xmm_xmmm64_er ) OR ( Code.Code = EVEX_Vcvtsh2sd_xmm_k1z_xmm_xmmm16_sae ) OR ( Code.Code = EVEX_Vcvtsh2si_r32_xmmm16_er ) OR
    ( Code.Code = EVEX_Vcvtsh2si_r64_xmmm16_er ) OR ( Code.Code = EVEX_Vcvtsh2ss_xmm_k1z_xmm_xmmm16_sae ) OR ( Code.Code = EVEX_Vcvtsh2usi_r32_xmmm16_er ) OR
    ( Code.Code = EVEX_Vcvtsh2usi_r64_xmmm16_er ) OR ( Code.Code = EVEX_Vcvtsi2sh_xmm_xmm_rm32_er ) OR ( Code.Code = EVEX_Vcvtsi2sh_xmm_xmm_rm64_er ) OR
    ( Code.Code = EVEX_Vcvtss2sh_xmm_k1z_xmm_xmmm32_er ) OR ( Code.Code = EVEX_Vcvttph2dq_xmm_k1z_xmmm64b16 ) OR ( Code.Code = EVEX_Vcvttph2dq_ymm_k1z_xmmm128b16 ) OR
    ( Code.Code = EVEX_Vcvttph2qq_xmm_k1z_xmmm32b16 ) OR ( Code.Code = EVEX_Vcvttph2qq_ymm_k1z_xmmm64b16 ) OR ( Code.Code = EVEX_Vcvttph2qq_zmm_k1z_xmmm128b16_sae ) OR
    ( Code.Code = EVEX_Vcvttph2udq_xmm_k1z_xmmm64b16 ) OR ( Code.Code = EVEX_Vcvttph2udq_ymm_k1z_xmmm128b16 ) OR ( Code.Code = EVEX_Vcvttph2uqq_xmm_k1z_xmmm32b16 ) OR
    ( Code.Code = EVEX_Vcvttph2uqq_ymm_k1z_xmmm64b16 ) OR ( Code.Code = EVEX_Vcvttph2uqq_zmm_k1z_xmmm128b16_sae ) OR ( Code.Code = EVEX_Vcvttph2uw_xmm_k1z_xmmm128b16 ) OR
    ( Code.Code = EVEX_Vcvttph2w_xmm_k1z_xmmm128b16 ) OR ( Code.Code = EVEX_Vcvttsh2si_r32_xmmm16_sae ) OR ( Code.Code = EVEX_Vcvttsh2si_r64_xmmm16_sae ) OR
    ( Code.Code = EVEX_Vcvttsh2usi_r32_xmmm16_sae ) OR ( Code.Code = EVEX_Vcvttsh2usi_r64_xmmm16_sae ) OR ( Code.Code = EVEX_Vcvtudq2ph_xmm_k1z_xmmm128b32 ) OR
    ( Code.Code = EVEX_Vcvtudq2ph_xmm_k1z_ymmm256b32 ) OR ( Code.Code = EVEX_Vcvtuqq2ph_xmm_k1z_xmmm128b64 ) OR ( Code.Code = EVEX_Vcvtuqq2ph_xmm_k1z_ymmm256b64 ) OR
    ( Code.Code = EVEX_Vcvtuqq2ph_xmm_k1z_zmmm512b64_er ) OR ( Code.Code = EVEX_Vcvtusi2sh_xmm_xmm_rm32_er ) OR ( Code.Code = EVEX_Vcvtusi2sh_xmm_xmm_rm64_er ) OR
    ( Code.Code = EVEX_Vcvtuw2ph_xmm_k1z_xmmm128b16 ) OR ( Code.Code = EVEX_Vcvtw2ph_xmm_k1z_xmmm128b16 ) OR ( Code.Code = EVEX_Vdivph_xmm_k1z_xmm_xmmm128b16 ) OR
    ( Code.Code = EVEX_Vdivsh_xmm_k1z_xmm_xmmm16_er ) OR ( Code.Code = EVEX_Vfcmaddcph_xmm_k1z_xmm_xmmm128b32 ) OR ( Code.Code = EVEX_Vfmaddcph_xmm_k1z_xmm_xmmm128b32 ) OR
    ( Code.Code = EVEX_Vfcmaddcsh_xmm_k1z_xmm_xmmm32_er ) OR ( Code.Code = EVEX_Vfmaddcsh_xmm_k1z_xmm_xmmm32_er ) OR ( Code.Code = EVEX_Vfcmulcph_xmm_k1z_xmm_xmmm128b32 ) OR
    ( Code.Code = EVEX_Vfmulcph_xmm_k1z_xmm_xmmm128b32 ) OR ( Code.Code = EVEX_Vfcmulcsh_xmm_k1z_xmm_xmmm32_er ) OR ( Code.Code = EVEX_Vfmulcsh_xmm_k1z_xmm_xmmm32_er ) OR
    ( Code.Code = EVEX_Vfmaddsub132ph_xmm_k1z_xmm_xmmm128b16 ) OR ( Code.Code = EVEX_Vfmaddsub213ph_xmm_k1z_xmm_xmmm128b16 ) OR ( Code.Code = EVEX_Vfmaddsub231ph_xmm_k1z_xmm_xmmm128b16 ) OR
    ( Code.Code = EVEX_Vfmsubadd132ph_xmm_k1z_xmm_xmmm128b16 ) OR ( Code.Code = EVEX_Vfmsubadd213ph_xmm_k1z_xmm_xmmm128b16 ) OR ( Code.Code = EVEX_Vfmsubadd231ph_xmm_k1z_xmm_xmmm128b16 ) OR
    ( Code.Code = EVEX_Vfmadd132ph_xmm_k1z_xmm_xmmm128b16 ) OR ( Code.Code = EVEX_Vfmadd213ph_xmm_k1z_xmm_xmmm128b16 ) OR ( Code.Code = EVEX_Vfmadd231ph_xmm_k1z_xmm_xmmm128b16 ) OR
    ( Code.Code = EVEX_Vfnmadd132ph_xmm_k1z_xmm_xmmm128b16 ) OR ( Code.Code = EVEX_Vfnmadd213ph_xmm_k1z_xmm_xmmm128b16 ) OR ( Code.Code = EVEX_Vfnmadd231ph_xmm_k1z_xmm_xmmm128b16 ) OR
    ( Code.Code = EVEX_Vfmadd132sh_xmm_k1z_xmm_xmmm16_er ) OR ( Code.Code = EVEX_Vfmadd213sh_xmm_k1z_xmm_xmmm16_er ) OR ( Code.Code = EVEX_Vfmadd231sh_xmm_k1z_xmm_xmmm16_er ) OR
    ( Code.Code = EVEX_Vfnmadd132sh_xmm_k1z_xmm_xmmm16_er ) OR ( Code.Code = EVEX_Vfnmadd213sh_xmm_k1z_xmm_xmmm16_er ) OR ( Code.Code = EVEX_Vfnmadd231sh_xmm_k1z_xmm_xmmm16_er ) OR
    ( Code.Code = EVEX_Vfmsub132ph_xmm_k1z_xmm_xmmm128b16 ) OR ( Code.Code = EVEX_Vfmsub213ph_xmm_k1z_xmm_xmmm128b16 ) OR ( Code.Code = EVEX_Vfmsub231ph_xmm_k1z_xmm_xmmm128b16 ) OR
    ( Code.Code = EVEX_Vfnmsub132ph_xmm_k1z_xmm_xmmm128b16 ) OR ( Code.Code = EVEX_Vfnmsub213ph_xmm_k1z_xmm_xmmm128b16 ) OR ( Code.Code = EVEX_Vfnmsub231ph_xmm_k1z_xmm_xmmm128b16 ) OR
    ( Code.Code = EVEX_Vfmsub132sh_xmm_k1z_xmm_xmmm16_er ) OR ( Code.Code = EVEX_Vfmsub213sh_xmm_k1z_xmm_xmmm16_er ) OR ( Code.Code = EVEX_Vfmsub231sh_xmm_k1z_xmm_xmmm16_er ) OR
    ( Code.Code = EVEX_Vfnmsub132sh_xmm_k1z_xmm_xmmm16_er ) OR ( Code.Code = EVEX_Vfnmsub213sh_xmm_k1z_xmm_xmmm16_er ) OR ( Code.Code = EVEX_Vfnmsub231sh_xmm_k1z_xmm_xmmm16_er ) OR
    ( Code.Code = EVEX_Vfpclassph_kr_k1_xmmm128b16_imm8 ) OR ( Code.Code = EVEX_Vfpclasssh_kr_k1_xmmm16_imm8 ) OR ( Code.Code = EVEX_Vgetexpph_xmm_k1z_xmmm128b16 ) OR
    ( Code.Code = EVEX_Vgetexpsh_xmm_k1z_xmm_xmmm16_sae ) OR ( Code.Code = EVEX_Vgetmantph_xmm_k1z_xmmm128b16_imm8 ) OR ( Code.Code = EVEX_Vgetmantsh_xmm_k1z_xmm_xmmm16_imm8_sae ) OR
    ( Code.Code = EVEX_Vmaxph_xmm_k1z_xmm_xmmm128b16 ) OR ( Code.Code = EVEX_Vmaxsh_xmm_k1z_xmm_xmmm16_sae ) OR ( Code.Code = EVEX_Vminph_xmm_k1z_xmm_xmmm128b16 ) OR
    ( Code.Code = EVEX_Vminsh_xmm_k1z_xmm_xmmm16_sae ) OR ( Code.Code = EVEX_Vmovsh_xmm_k1z_m16 ) OR ( Code.Code = EVEX_Vmovsh_m16_k1_xmm ) OR
    ( Code.Code = EVEX_Vmovsh_xmm_k1z_xmm_xmm ) OR ( Code.Code = EVEX_Vmovsh_xmm_k1z_xmm_xmm_MAP5_11 ) OR ( Code.Code = EVEX_Vmovw_xmm_r32m16 ) OR
    ( Code.Code = EVEX_Vmovw_xmm_r64m16 ) OR ( Code.Code = EVEX_Vmovw_r32m16_xmm ) OR ( Code.Code = EVEX_Vmovw_r64m16_xmm ) OR
    ( Code.Code = EVEX_Vmulph_xmm_k1z_xmm_xmmm128b16 ) OR ( Code.Code = EVEX_Vmulsh_xmm_k1z_xmm_xmmm16_er ) OR ( Code.Code = EVEX_Vrcpph_xmm_k1z_xmmm128b16 ) OR
    ( Code.Code = EVEX_Vrcpsh_xmm_k1z_xmm_xmmm16 ) OR ( Code.Code = EVEX_Vreduceph_xmm_k1z_xmmm128b16_imm8 ) OR ( Code.Code = EVEX_Vreducesh_xmm_k1z_xmm_xmmm16_imm8_sae ) OR
    ( Code.Code = EVEX_Vrndscaleph_xmm_k1z_xmmm128b16_imm8 ) OR ( Code.Code = EVEX_Vrndscalesh_xmm_k1z_xmm_xmmm16_imm8_sae ) OR ( Code.Code = EVEX_Vrsqrtph_xmm_k1z_xmmm128b16 ) OR
    ( Code.Code = EVEX_Vrsqrtsh_xmm_k1z_xmm_xmmm16 ) OR ( Code.Code = EVEX_Vscalefph_xmm_k1z_xmm_xmmm128b16 ) OR ( Code.Code = EVEX_Vscalefsh_xmm_k1z_xmm_xmmm16_er ) OR
    ( Code.Code = EVEX_Vsqrtph_xmm_k1z_xmmm128b16 ) OR ( Code.Code = EVEX_Vsqrtsh_xmm_k1z_xmm_xmmm16_er ) OR ( Code.Code = EVEX_Vsubph_xmm_k1z_xmm_xmmm128b16 ) OR
    ( Code.Code = EVEX_Vsubsh_xmm_k1z_xmm_xmmm16_er ) then
      result := True
  else
    result := False;
end;

function TInstruction.IsFloat64 : Boolean;
begin
  if( Code.Code = Cvtsi2ss_xmm_rm64 ) OR
    ( Code.Code = VEX_Vcvtsi2ss_xmm_xmm_rm64 ) OR
    ( Code.Code = EVEX_Vcvtsi2ss_xmm_xmm_rm64_er ) OR
    ( Code.Code = Cvtsi2sd_xmm_rm64 ) OR
    ( Code.Code = VEX_Vcvtsi2sd_xmm_xmm_rm64 ) OR
    ( Code.Code = EVEX_Vcvtsi2sd_xmm_xmm_rm64_er ) OR
    ( Code.Code = Cvttss2si_r64_xmmm32 ) OR
    ( Code.Code = VEX_Vcvttss2si_r64_xmmm32 ) OR
    ( Code.Code = EVEX_Vcvttss2si_r64_xmmm32_sae ) OR
    ( Code.Code = Cvttsd2si_r64_xmmm64 ) OR
    ( Code.Code = VEX_Vcvttsd2si_r64_xmmm64 ) OR
    ( Code.Code = EVEX_Vcvttsd2si_r64_xmmm64_sae ) OR
    ( Code.Code = Cvtss2si_r64_xmmm32 ) OR
    ( Code.Code = VEX_Vcvtss2si_r64_xmmm32 ) OR
    ( Code.Code = EVEX_Vcvtss2si_r64_xmmm32_er ) OR
    ( Code.Code = Cvtsd2si_r64_xmmm64 ) OR
    ( Code.Code = VEX_Vcvtsd2si_r64_xmmm64 ) OR
    ( Code.Code = EVEX_Vcvtsd2si_r64_xmmm64_er ) OR
    ( Code.Code = Movmskps_r64_xmm ) OR
    ( Code.Code = VEX_Vmovmskps_r64_xmm ) OR
    ( Code.Code = Movmskpd_r64_xmm ) OR
    ( Code.Code = VEX_Vmovmskpd_r64_xmm ) OR
    ( Code.Code = Movq_xmm_rm64 ) OR
    ( Code.Code = VEX_Vmovq_xmm_rm64 ) OR
    ( Code.Code = EVEX_Vmovq_xmm_rm64 ) OR
    ( Code.Code = EVEX_Vcvttss2usi_r64_xmmm32_sae ) OR
    ( Code.Code = EVEX_Vcvttsd2usi_r64_xmmm64_sae ) OR
    ( Code.Code = EVEX_Vcvtss2usi_r64_xmmm32_er ) OR
    ( Code.Code = EVEX_Vcvtsd2usi_r64_xmmm64_er ) OR
    ( Code.Code = EVEX_Vcvtusi2ss_xmm_xmm_rm64_er ) OR
    ( Code.Code = EVEX_Vcvtusi2sd_xmm_xmm_rm64_er ) OR
    ( Code.Code = Movq_rm64_xmm ) OR
    ( Code.Code = VEX_Vmovq_rm64_xmm ) OR
    ( Code.Code = EVEX_Vmovq_rm64_xmm ) OR
    ( Code.Code = Pinsrw_xmm_r64m16_imm8 ) OR
    ( Code.Code = VEX_Vpinsrw_xmm_xmm_r64m16_imm8 ) OR
    ( Code.Code = EVEX_Vpinsrw_xmm_xmm_r64m16_imm8 ) OR
    ( Code.Code = Pextrw_r64_xmm_imm8 ) OR
    ( Code.Code = VEX_Vpextrw_r64_xmm_imm8 ) OR
    ( Code.Code = EVEX_Vpextrw_r64_xmm_imm8 ) OR
    ( Code.Code = Pmovmskb_r64_xmm ) OR
    ( Code.Code = VEX_Vpmovmskb_r64_xmm ) OR
    ( Code.Code = EVEX_Vpbroadcastq_xmm_k1z_r64 ) OR
    ( Code.Code = Pextrb_r64m8_xmm_imm8 ) OR
    ( Code.Code = VEX_Vpextrb_r64m8_xmm_imm8 ) OR
    ( Code.Code = EVEX_Vpextrb_r64m8_xmm_imm8 ) OR
    ( Code.Code = Pextrw_r64m16_xmm_imm8 ) OR
    ( Code.Code = VEX_Vpextrw_r64m16_xmm_imm8 ) OR
    ( Code.Code = EVEX_Vpextrw_r64m16_xmm_imm8 ) OR
    ( Code.Code = Pextrq_rm64_xmm_imm8 ) OR
    ( Code.Code = VEX_Vpextrq_rm64_xmm_imm8 ) OR
    ( Code.Code = EVEX_Vpextrq_rm64_xmm_imm8 ) OR
    ( Code.Code = Extractps_r64m32_xmm_imm8 ) OR
    ( Code.Code = VEX_Vextractps_r64m32_xmm_imm8 ) OR
    ( Code.Code = EVEX_Vextractps_r64m32_xmm_imm8 ) OR
    ( Code.Code = Pinsrb_xmm_r64m8_imm8 ) OR
    ( Code.Code = VEX_Vpinsrb_xmm_xmm_r64m8_imm8 ) OR
    ( Code.Code = EVEX_Vpinsrb_xmm_xmm_r64m8_imm8 ) OR
    ( Code.Code = Pinsrq_xmm_rm64_imm8 ) OR
    ( Code.Code = VEX_Vpinsrq_xmm_xmm_rm64_imm8 ) OR
    ( Code.Code = EVEX_Vpinsrq_xmm_xmm_rm64_imm8 ) OR
    ( Code.Code = Pcmpestrm64_xmm_xmmm128_imm8 ) OR
    ( Code.Code = VEX_Vpcmpestrm64_xmm_xmmm128_imm8 ) OR
    ( Code.Code = Pcmpestri64_xmm_xmmm128_imm8 ) OR
    ( Code.Code = VEX_Vpcmpestri64_xmm_xmmm128_imm8 ) OR
    ( Code.Code = EVEX_Vcvtsh2si_r64_xmmm16_er ) OR
    ( Code.Code = EVEX_Vcvtsh2usi_r64_xmmm16_er ) OR
    ( Code.Code = EVEX_Vcvtsi2sh_xmm_xmm_rm64_er ) OR
    ( Code.Code = EVEX_Vcvttsh2si_r64_xmmm16_sae ) OR
    ( Code.Code = EVEX_Vcvttsh2usi_r64_xmmm16_sae ) OR
    ( Code.Code = EVEX_Vcvtusi2sh_xmm_xmm_rm64_er ) OR
    ( Code.Code = EVEX_Vmovw_xmm_r64m16 ) then
    result := True
  else
    result := False;
end;

function TInstruction.FPU_StackIncrementInfo : TFpuStackIncrementInfo;
begin
  Instruction_FPU_StackIncrementInfo( self, result );
end;

function TInstruction.Encoding : TEncodingKind;
begin
  result := Code.Encoding;
end;

function TInstruction.Mnemonic : TMnemonic;
begin
  result := Code.Mnemonic;
end;

function TInstruction.CPUIDFeatures : TCPUIDFeaturesArray;
begin
  result := Code.CPUidFeature
end;

function TInstruction.IsStackInstruction : Boolean;
begin
  result := Code.IsStackInstruction;
end;

function TInstruction.StackPointerIncrement : Integer;
begin
  result := Instruction_StackPointerIncrement( self );
end;

function TInstruction.ConditionCode : TConditionCode;
begin
  result := Code.ConditionCode;
end;

function TInstruction.RFlagsRead : TRFlag{Cardinal};
begin
  result := Instruction_RFlagsRead( self );
end;

function TInstruction.RFlagsWritten : TRFlag{Cardinal};
begin
  result := Instruction_RFlagsWritten( self );
end;

function TInstruction.RFlagsCleared : TRFlag{Cardinal};
begin
  result := Instruction_RFlagsCleared( self );
end;

function TInstruction.RFlagsSet : TRFlag{Cardinal};
begin
  result := Instruction_RFlagsSet( self );
end;

function TInstruction.RFlagsUndefined : TRFlag{Cardinal};
begin
  result := Instruction_RFlagsUndefined( self );
end;

function TInstruction.RFlagsModified : TRFlag{Cardinal};
begin
  result := Instruction_RFlagsModified( self );
end;

function TInstruction.RFlags : TRFlags;
begin
  result.Read      := RFlagsRead;
  result.Written   := RFlagsWritten;
  result.Cleared   := RFlagsCleared;
  result.Set_      := RFlagsSet;
  result.Undefined := RFlagsUndefined;
  result.Modified  := RFlagsModified;
end;

function TInstruction.FlowControl : TFlowControl;
begin
  result := Code.FlowControl;
end;

function TInstruction.OPKinds( var OPKindsArray : TOPKindsArray ) : TFlowControl;
begin
  result := Instruction_OPKinds( self, OPKindsArray );
end;

function TInstruction.MemorySize : TMemorySize;
begin
  result := Instruction_MemorySize( self );
end;

function TInstruction.OPCount : Cardinal;
begin
  result := Instruction_OPCount( self );
end;

function TInstruction.VSIB : Integer;
begin
  if ( Code.Code = VEX_Vpgatherdd_xmm_vm32x_xmm ) OR
     ( Code.Code = VEX_Vpgatherdd_ymm_vm32y_ymm ) OR
     ( Code.Code = VEX_Vpgatherdq_xmm_vm32x_xmm ) OR
     ( Code.Code = VEX_Vpgatherdq_ymm_vm32x_ymm ) OR
     ( Code.Code = EVEX_Vpgatherdd_xmm_k1_vm32x ) OR
     ( Code.Code = EVEX_Vpgatherdd_ymm_k1_vm32y ) OR
     ( Code.Code = EVEX_Vpgatherdd_zmm_k1_vm32z ) OR
     ( Code.Code = EVEX_Vpgatherdq_xmm_k1_vm32x ) OR
     ( Code.Code = EVEX_Vpgatherdq_ymm_k1_vm32x ) OR
     ( Code.Code = EVEX_Vpgatherdq_zmm_k1_vm32y ) OR
     ( Code.Code = VEX_Vgatherdps_xmm_vm32x_xmm ) OR
     ( Code.Code = VEX_Vgatherdps_ymm_vm32y_ymm ) OR
     ( Code.Code = VEX_Vgatherdpd_xmm_vm32x_xmm ) OR
     ( Code.Code = VEX_Vgatherdpd_ymm_vm32x_ymm ) OR
     ( Code.Code = EVEX_Vgatherdps_xmm_k1_vm32x ) OR
     ( Code.Code = EVEX_Vgatherdps_ymm_k1_vm32y ) OR
     ( Code.Code = EVEX_Vgatherdps_zmm_k1_vm32z ) OR
     ( Code.Code = EVEX_Vgatherdpd_xmm_k1_vm32x ) OR
     ( Code.Code = EVEX_Vgatherdpd_ymm_k1_vm32x ) OR
     ( Code.Code = EVEX_Vgatherdpd_zmm_k1_vm32y ) OR
     ( Code.Code = EVEX_Vpscatterdd_vm32x_k1_xmm ) OR
     ( Code.Code = EVEX_Vpscatterdd_vm32y_k1_ymm ) OR
     ( Code.Code = EVEX_Vpscatterdd_vm32z_k1_zmm ) OR
     ( Code.Code = EVEX_Vpscatterdq_vm32x_k1_xmm ) OR
     ( Code.Code = EVEX_Vpscatterdq_vm32x_k1_ymm ) OR
     ( Code.Code = EVEX_Vpscatterdq_vm32y_k1_zmm ) OR
     ( Code.Code = EVEX_Vscatterdps_vm32x_k1_xmm ) OR
     ( Code.Code = EVEX_Vscatterdps_vm32y_k1_ymm ) OR
     ( Code.Code = EVEX_Vscatterdps_vm32z_k1_zmm ) OR
     ( Code.Code = EVEX_Vscatterdpd_vm32x_k1_xmm ) OR
     ( Code.Code = EVEX_Vscatterdpd_vm32x_k1_ymm ) OR
     ( Code.Code = EVEX_Vscatterdpd_vm32y_k1_zmm ) OR
     ( Code.Code = EVEX_Vgatherpf0dps_vm32z_k1 ) OR
     ( Code.Code = EVEX_Vgatherpf0dpd_vm32y_k1 ) OR
     ( Code.Code = EVEX_Vgatherpf1dps_vm32z_k1 ) OR
     ( Code.Code = EVEX_Vgatherpf1dpd_vm32y_k1 ) OR
     ( Code.Code = EVEX_Vscatterpf0dps_vm32z_k1 ) OR
     ( Code.Code = EVEX_Vscatterpf0dpd_vm32y_k1 ) OR
     ( Code.Code = EVEX_Vscatterpf1dps_vm32z_k1 ) OR
     ( Code.Code = EVEX_Vscatterpf1dpd_vm32y_k1 ) OR
     ( Code.Code = MVEX_Vpgatherdd_zmm_k1_mvt ) OR
     ( Code.Code = MVEX_Vpgatherdq_zmm_k1_mvt ) OR
     ( Code.Code = MVEX_Vgatherdps_zmm_k1_mvt ) OR
     ( Code.Code = MVEX_Vgatherdpd_zmm_k1_mvt ) OR
     ( Code.Code = MVEX_Vpscatterdd_mvt_k1_zmm ) OR
     ( Code.Code = MVEX_Vpscatterdq_mvt_k1_zmm ) OR
     ( Code.Code = MVEX_Vscatterdps_mvt_k1_zmm ) OR
     ( Code.Code = MVEX_Vscatterdpd_mvt_k1_zmm ) OR
     ( Code.Code = MVEX_Undoc_zmm_k1_mvt_512_66_0F38_W0_B0 ) OR
     ( Code.Code = MVEX_Undoc_zmm_k1_mvt_512_66_0F38_W0_B2 ) OR
     ( Code.Code = MVEX_Undoc_zmm_k1_mvt_512_66_0F38_W0_C0 ) OR
     ( Code.Code = MVEX_Vgatherpf0hintdps_mvt_k1 ) OR
     ( Code.Code = MVEX_Vgatherpf0hintdpd_mvt_k1 ) OR
     ( Code.Code = MVEX_Vgatherpf0dps_mvt_k1 ) OR
     ( Code.Code = MVEX_Vgatherpf1dps_mvt_k1 ) OR
     ( Code.Code = MVEX_Vscatterpf0hintdps_mvt_k1 ) OR
     ( Code.Code = MVEX_Vscatterpf0hintdpd_mvt_k1 ) OR
     ( Code.Code = MVEX_Vscatterpf0dps_mvt_k1 ) OR
     ( Code.Code = MVEX_Vscatterpf1dps_mvt_k1 ) then
    result := 0
  else if
			( Code.Code = VEX_Vpgatherqd_xmm_vm64x_xmm ) OR
			( Code.Code = VEX_Vpgatherqd_xmm_vm64y_xmm ) OR
			( Code.Code = VEX_Vpgatherqq_xmm_vm64x_xmm ) OR
			( Code.Code = VEX_Vpgatherqq_ymm_vm64y_ymm ) OR
			( Code.Code = EVEX_Vpgatherqd_xmm_k1_vm64x ) OR
			( Code.Code = EVEX_Vpgatherqd_xmm_k1_vm64y ) OR
			( Code.Code = EVEX_Vpgatherqd_ymm_k1_vm64z ) OR
			( Code.Code = EVEX_Vpgatherqq_xmm_k1_vm64x ) OR
			( Code.Code = EVEX_Vpgatherqq_ymm_k1_vm64y ) OR
			( Code.Code = EVEX_Vpgatherqq_zmm_k1_vm64z ) OR
			( Code.Code = VEX_Vgatherqps_xmm_vm64x_xmm ) OR
			( Code.Code = VEX_Vgatherqps_xmm_vm64y_xmm ) OR
			( Code.Code = VEX_Vgatherqpd_xmm_vm64x_xmm ) OR
			( Code.Code = VEX_Vgatherqpd_ymm_vm64y_ymm ) OR
			( Code.Code = EVEX_Vgatherqps_xmm_k1_vm64x ) OR
			( Code.Code = EVEX_Vgatherqps_xmm_k1_vm64y ) OR
			( Code.Code = EVEX_Vgatherqps_ymm_k1_vm64z ) OR
			( Code.Code = EVEX_Vgatherqpd_xmm_k1_vm64x ) OR
			( Code.Code = EVEX_Vgatherqpd_ymm_k1_vm64y ) OR
			( Code.Code = EVEX_Vgatherqpd_zmm_k1_vm64z ) OR
			( Code.Code = EVEX_Vpscatterqd_vm64x_k1_xmm ) OR
			( Code.Code = EVEX_Vpscatterqd_vm64y_k1_xmm ) OR
			( Code.Code = EVEX_Vpscatterqd_vm64z_k1_ymm ) OR
			( Code.Code = EVEX_Vpscatterqq_vm64x_k1_xmm ) OR
			( Code.Code = EVEX_Vpscatterqq_vm64y_k1_ymm ) OR
			( Code.Code = EVEX_Vpscatterqq_vm64z_k1_zmm ) OR
			( Code.Code = EVEX_Vscatterqps_vm64x_k1_xmm ) OR
			( Code.Code = EVEX_Vscatterqps_vm64y_k1_xmm ) OR
			( Code.Code = EVEX_Vscatterqps_vm64z_k1_ymm ) OR
			( Code.Code = EVEX_Vscatterqpd_vm64x_k1_xmm ) OR
			( Code.Code = EVEX_Vscatterqpd_vm64y_k1_ymm ) OR
			( Code.Code = EVEX_Vscatterqpd_vm64z_k1_zmm ) OR
			( Code.Code = EVEX_Vgatherpf0qps_vm64z_k1 ) OR
			( Code.Code = EVEX_Vgatherpf0qpd_vm64z_k1 ) OR
			( Code.Code = EVEX_Vgatherpf1qps_vm64z_k1 ) OR
			( Code.Code = EVEX_Vgatherpf1qpd_vm64z_k1 ) OR
			( Code.Code = EVEX_Vscatterpf0qps_vm64z_k1 ) OR
			( Code.Code = EVEX_Vscatterpf0qpd_vm64z_k1 ) OR
			( Code.Code = EVEX_Vscatterpf1qps_vm64z_k1 ) OR
			( Code.Code = EVEX_Vscatterpf1qpd_vm64z_k1 ) then
    result := 1
  else
    result := -1;
end;

function TInstruction.GetLockPrefix : Boolean;
begin
  result := ( flags1 AND LOCK_PREFIX ) <> 0;
end;

procedure TInstruction.SetLockPrefix( Value : Boolean );
begin
  if Value then
    flags1 := flags1 OR LOCK_PREFIX
  else
    flags1 := flags1 AND NOT LOCK_PREFIX;
end;

function TInstruction.IsXacquireInstruction : Boolean;
begin
  if ( op_kinds[ 0 ].OpKind <> okMemory ) then
    result := false
  else if HasLockPrefix then
    result := Code.Code <> Cmpxchg16b_m128
  else
    result := Mnemonic.Mnemonic = mnXchg;
end;

function TInstruction.IsXreleaseInstruction : Boolean;
begin
  if ( op_kinds[ 0 ].OpKind <> okMemory ) then
    result := false
  else if HasLockPrefix then
    result := Code.Code <> Cmpxchg16b_m128
  else
    result := ( Code.Code = Xchg_rm8_r8 ) OR
              ( Code.Code = Xchg_rm16_r16 ) OR
              ( Code.Code = Xchg_rm32_r32 ) OR
              ( Code.Code = Xchg_rm64_r64 ) OR
              ( Code.Code = Mov_rm8_r8 ) OR
              ( Code.Code = Mov_rm16_r16 ) OR
              ( Code.Code = Mov_rm32_r32 ) OR
              ( Code.Code = Mov_rm64_r64 ) OR
              ( Code.Code = Mov_rm8_imm8 ) OR
              ( Code.Code = Mov_rm16_imm16 ) OR
              ( Code.Code = Mov_rm32_imm32 ) OR
              ( Code.Code = Mov_rm64_imm32 );
end;

function TInstruction.GetHasXacquirePrefix : Boolean;
begin
  result := ( ( flags1 AND REPNE_PREFIX ) <> 0 ) AND IsXacquireInstruction;
end;

procedure TInstruction.SetHasXacquirePrefix( Value : Boolean );
begin
  if Value then
    flags1 := flags1 OR REPNE_PREFIX
  else
    flags1 := flags1 AND NOT REPNE_PREFIX;
end;

function TInstruction.GetHasXreleasePrefix : Boolean;
begin
  result := ( ( flags1 AND REPE_PREFIX ) <> 0 ) AND self.IsXreleaseInstruction;
end;

procedure TInstruction.SetHasXreleasePrefix( Value : Boolean );
begin
  if Value then
    flags1 := flags1 OR REPE_PREFIX
  else
    flags1 := flags1 AND NOT REPE_PREFIX;
end;

function TInstruction.GetHasRepPrefix : Boolean;

begin
  result := ( flags1 AND REPE_PREFIX ) <> 0;
end;

procedure TInstruction.SetHasRepPrefix( Value : Boolean );
begin
  if Value then
    flags1 := flags1 OR REPE_PREFIX
  else
    flags1 := flags1 AND NOT REPE_PREFIX;
end;

function TInstruction.GetHasRepePrefix : Boolean;
begin
  result := ( flags1 AND REPE_PREFIX ) <> 0;
end;

procedure TInstruction.SetHasRepePrefix( Value : Boolean );
begin
  if Value then
    flags1 := flags1 OR REPE_PREFIX
  else
    flags1 := flags1 AND NOT REPE_PREFIX;
end;

function TInstruction.GetHasRepnePrefix : Boolean;
begin
  result := ( flags1 AND REPNE_PREFIX ) <> 0;
end;

procedure TInstruction.SetHasRepnePrefix( Value : Boolean );
begin
  if Value then
    flags1 := flags1 OR REPNE_PREFIX
  else
    flags1 := flags1 AND NOT REPNE_PREFIX;
end;

function TInstruction.HasSegmentPrefix : Boolean;
begin
  result := ( ( flags1 SHR SEGMENT_PREFIX_SHIFT ) AND SEGMENT_PREFIX_MASK )-1 < 6;
end;

function TInstruction.GetSegmentPrefix : TRegister;
var
  index : Cardinal;
begin
  index := ( ( flags1 SHR SEGMENT_PREFIX_SHIFT ) AND SEGMENT_PREFIX_MASK )-1;
  assert( Cardinal( ES )+1 = Cardinal( CS ) );
  assert( Cardinal( ES )+2 = Cardinal( SS ) );
  assert( Cardinal( ES )+3 = Cardinal( DS ) );
  assert( Cardinal( ES )+4 = Cardinal( FS ) );
  assert( Cardinal( ES )+5 = Cardinal( GS ) );
  if ( index < 6 ) then
    // SAFETY: ES+index is a valid enum variant, see above const assert!()'s
    result.Register := TRegisterType( Cardinal( ES ) + index )
  else
    result.Register := None;
end;

procedure TInstruction.SetSegmentPrefix( Value : TRegister );
var
  enc_value : Cardinal;
begin
  assert( ( Value.Register = None ) OR ( ( ES <= Value.Register ) AND ( Value.Register <= GS ) ) );
  if ( Value.Register = None ) then
    enc_value := 0
  else
    enc_value := ( Cardinal( Value.Register ) - ( Cardinal( ES ) ) + 1 ) AND SEGMENT_PREFIX_MASK;

  flags1 := ( flags1 AND NOT ( SEGMENT_PREFIX_MASK SHL SEGMENT_PREFIX_SHIFT ) ) OR
            ( enc_value SHL SEGMENT_PREFIX_SHIFT );
end;

function TInstruction.MemorySegment : TRegister;
var
  seg_reg : TRegister;
begin
  seg_reg := SegmentPrefix;
  if seg_reg.Register <> None then
    begin
    result := seg_reg;
    Exit;
    end;

  if ( mem_base_reg.Register in [ BP, EBP, ESP, RBP, RSP ] ) then
    result.Register := SS
  else
    result.Register := DS;
end;

function TInstruction.GetMemoryDisplSize : Cardinal;
begin
  result := displ_size;
  if ( result <= 2 ) then

  else if ( result = 3 ) then
    result := 4
  else
    result := 8;
end;

procedure TInstruction.SetMemoryDisplSize( Value : Cardinal );
begin
  case Value of
    0 : displ_size := 0;
    1 : displ_size := 1;
    2 : displ_size := 2;
    4 : displ_size := 3;
  else
    displ_size := 4;
  end;
end;

function TInstruction.GetIsBroadcast : Boolean;
begin
  result := ( flags1 AND BROADCAST ) <> 0;
end;

procedure TInstruction.SetIsBroadcast( Value : Boolean );
begin
  if Value then
    flags1 := flags1 OR BROADCAST
  else
    flags1 := flags1 AND NOT BROADCAST;
end;

function TInstruction.GetMemoryIndexScale : Cardinal;
begin
  result := 1 SHL Byte( scale )
end;

procedure TInstruction.SetMemoryIndexScale( Value : Cardinal );
begin
  case Value of
    1 : scale := Scale1;
    2 : scale := Scale2;
    4 : scale := Scale4;
    8 : scale := Scale8;
  end;
end;

function TInstruction.GetImmediate8 : Byte;
begin
  result := Byte( immediate );
end;

procedure TInstruction.SetImmediate8( Value : Byte );
begin
  // MVEX
  immediate := ( immediate AND $FFFFFF00 ) OR Cardinal( Value );
  // !MVEX
//  immediate := Value;
end;

function TInstruction.GetImmediate8_2nd : Byte;
begin
  result := mem_displ;
end;

procedure TInstruction.SetImmediate8_2nd( Value : Byte );
begin
  {$IF CompilerVersion <= 20} // RangeCheck might cause Internal-Error C1118
    {$IFOPT R+}
      {$DEFINE RANGECHECK_REENABLE}
      {$RANGECHECKS OFF} // {$R-}
    {$ENDIF}
  {$IFEND CompilerVersion <= 20} 
  mem_displ := Value;
  {$IF CompilerVersion <= 20} // RangeCheck might cause Internal-Error C1118
    {$IFDEF RANGECHECK_REENABLE}
      {$RANGECHECKS ON} // {$R+}
      {$UNDEF RANGECHECK_REENABLE}
    {$ENDIF}
  {$IFEND CompilerVersion <= 20} 
end;

function TInstruction.GetImmediate16 : Word;
begin
  result := immediate;
end;

procedure TInstruction.SetImmediate16( Value : Word );
begin
  immediate := Value;
end;

function TInstruction.GetImmediate32 : Cardinal;
begin
  result := immediate;
end;

procedure TInstruction.SetImmediate32( Value : Cardinal );
begin
  immediate := Value;
end;

function TInstruction.GetImmediate64 : UInt64;
begin
  {$IF CompilerVersion <= 20} // RangeCheck might cause Internal-Error C1118
    {$IFOPT R+}
      {$DEFINE RANGECHECK_REENABLE}
      {$RANGECHECKS OFF} // {$R-}
    {$ENDIF}
  {$IFEND CompilerVersion <= 20} 
  result := ( mem_displ SHL 32 ) OR UInt64( immediate );
  {$IF CompilerVersion <= 20} // RangeCheck might cause Internal-Error C1118
    {$IFDEF RANGECHECK_REENABLE}
      {$RANGECHECKS ON} // {$R+}
      {$UNDEF RANGECHECK_REENABLE}
    {$ENDIF}
  {$IFEND CompilerVersion <= 20} 
end;

procedure TInstruction.SetImmediate64( Value : UInt64 );
begin
  immediate := Value;
  {$IF CompilerVersion <= 20} // RangeCheck might cause Internal-Error C1118
    {$IFOPT R+}
      {$DEFINE RANGECHECK_REENABLE}
      {$RANGECHECKS OFF} // {$R-}
    {$ENDIF}
  {$IFEND CompilerVersion <= 20} 
  mem_displ := Value SHR 32;
  {$IF CompilerVersion <= 20} // RangeCheck might cause Internal-Error C1118
    {$IFDEF RANGECHECK_REENABLE}
      {$RANGECHECKS ON} // {$R+}
      {$UNDEF RANGECHECK_REENABLE}
    {$ENDIF}
  {$IFEND CompilerVersion <= 20} 
end;

function TInstruction.GetImmediate8to16 : SmallInt;
begin
  result := ShortInt( immediate );
end;

procedure TInstruction.SetImmediate8to16( Value : SmallInt );
begin
  immediate := Cardinal( ShortInt( Value ) );
end;

function TInstruction.GetImmediate8to32 : Integer;
begin
  result := ShortInt( immediate );
end;

procedure TInstruction.SetImmediate8to32( Value : Integer );
begin
  immediate := Cardinal( ShortInt( Value ) );
end;

function TInstruction.GetImmediate8to64 : Int64;
begin
  result := ShortInt( immediate );
end;

procedure TInstruction.SetImmediate8to64( Value : Int64 );
begin
  immediate := Cardinal( ShortInt( Value ) );
end;

function TInstruction.GetImmediate32to64 : Int64;
begin
  result := Integer( immediate );
end;

procedure TInstruction.SetImmediate32to64( Value : Int64 );
begin
  immediate := Cardinal( Value );
end;

function TInstruction.GetNearBranch16 : Word;
begin
  result := mem_displ;
end;

procedure TInstruction.SetNearBranch16( Value : Word );
begin
  {$IF CompilerVersion <= 20} // RangeCheck might cause Internal-Error C1118
    {$IFOPT R+}
      {$DEFINE RANGECHECK_REENABLE}
      {$RANGECHECKS OFF} // {$R-}
    {$ENDIF}
  {$IFEND CompilerVersion <= 20} 
  mem_displ := Value;
  {$IF CompilerVersion <= 20} // RangeCheck might cause Internal-Error C1118
    {$IFDEF RANGECHECK_REENABLE}
      {$RANGECHECKS ON} // {$R+}
      {$UNDEF RANGECHECK_REENABLE}
    {$ENDIF}
  {$IFEND CompilerVersion <= 20} 
end;

function TInstruction.GetNearBranch32 : Cardinal;
begin
  result := mem_displ;
end;

procedure TInstruction.SetNearBranch32( Value : Cardinal );
begin
  {$IF CompilerVersion <= 20} // RangeCheck might cause Internal-Error C1118
    {$IFOPT R+}
      {$DEFINE RANGECHECK_REENABLE}
      {$RANGECHECKS OFF} // {$R-}
    {$ENDIF}
  {$IFEND CompilerVersion <= 20} 
  mem_displ := Value;
  {$IF CompilerVersion <= 20} // RangeCheck might cause Internal-Error C1118
    {$IFDEF RANGECHECK_REENABLE}
      {$RANGECHECKS ON} // {$R+}
      {$UNDEF RANGECHECK_REENABLE}
    {$ENDIF}
  {$IFEND CompilerVersion <= 20} 
end;

function TInstruction.GetNearBranch64 : UInt64;
begin
  {$IF CompilerVersion <= 20} // RangeCheck might cause Internal-Error C1118
    {$IFOPT R+}
      {$DEFINE RANGECHECK_REENABLE}
      {$RANGECHECKS OFF} // {$R-}
    {$ENDIF}
  {$IFEND CompilerVersion <= 20} 
  result := mem_displ;
  {$IF CompilerVersion <= 20} // RangeCheck might cause Internal-Error C1118
    {$IFDEF RANGECHECK_REENABLE}
      {$RANGECHECKS ON} // {$R+}
      {$UNDEF RANGECHECK_REENABLE}
    {$ENDIF}
  {$IFEND CompilerVersion <= 20} 
end;

procedure TInstruction.SetNearBranch64( Value : UInt64 );
begin
  {$IF CompilerVersion <= 20} // RangeCheck might cause Internal-Error C1118
    {$IFOPT R+}
      {$DEFINE RANGECHECK_REENABLE}
      {$RANGECHECKS OFF} // {$R-}
    {$ENDIF}
  {$IFEND CompilerVersion <= 20} 
  mem_displ := Value;
  {$IF CompilerVersion <= 20} // RangeCheck might cause Internal-Error C1118
    {$IFDEF RANGECHECK_REENABLE}
      {$RANGECHECKS ON} // {$R+}
      {$UNDEF RANGECHECK_REENABLE}
    {$ENDIF}
  {$IFEND CompilerVersion <= 20} 
end;

function TInstruction.NearBranchTarget : UInt64;
var
  op_kind : TOpKind;
begin
  op_kind := op_kinds[ 0 ];
  // MVEX - Check if JKZD/JKNZD
  if ( OPCount = 2 ) then
    op_kind := op_kinds[ 1 ];

  {$IF CompilerVersion <= 20} // RangeCheck might cause Internal-Error C1118
    {$IFOPT R+}
      {$DEFINE RANGECHECK_REENABLE}
      {$RANGECHECKS OFF} // {$R-}
    {$ENDIF}
  {$IFEND CompilerVersion <= 20} 
  case op_kind.OpKind of
    okNearBranch16 : result := NearBranch16;
    okNearBranch32 : result := NearBranch32;
    okNearBranch64 : result := NearBranch64;
  else
    result := 0;
  end;
  {$IF CompilerVersion <= 20} // RangeCheck might cause Internal-Error C1118
    {$IFDEF RANGECHECK_REENABLE}
      {$RANGECHECKS ON} // {$R+}
      {$UNDEF RANGECHECK_REENABLE}
    {$ENDIF}
  {$IFEND CompilerVersion <= 20} 
end;

function TInstruction.GetFarBranch16 : Word;
begin
  result := immediate;
end;

procedure TInstruction.SetFarBranch16( Value : Word );
begin
  immediate := Value;
end;

function TInstruction.GetFarBranch32 : Cardinal;
begin
  result := immediate;
end;

procedure TInstruction.SetFarBranch32( Value : Cardinal );
begin
  immediate := Value;
end;

function TInstruction.GetFarBranchSelector : Word;
begin
  result := mem_displ;
end;

procedure TInstruction.SetFarBranchSelector( Value : Word );
begin
  {$IF CompilerVersion <= 20} // RangeCheck might cause Internal-Error C1118
    {$IFOPT R+}
      {$DEFINE RANGECHECK_REENABLE}
      {$RANGECHECKS OFF} // {$R-}
    {$ENDIF}
  {$IFEND CompilerVersion <= 20} 
  mem_displ := Value;
  {$IF CompilerVersion <= 20} // RangeCheck might cause Internal-Error C1118
    {$IFDEF RANGECHECK_REENABLE}
      {$RANGECHECKS ON} // {$R+}
      {$UNDEF RANGECHECK_REENABLE}
    {$ENDIF}
  {$IFEND CompilerVersion <= 20} 
end;

function TInstruction.HasOpMask : Boolean;
begin
  result := ( flags1 AND ( OP_MASK_MASK SHL OP_MASK_SHIFT ) ) <> 0;
end;

function TInstruction.GetZeroingMasking : Boolean;
begin
  result := ( flags1 AND ZEROING_MASKING ) <> 0;
end;

procedure TInstruction.SetZeroingMasking( Value : Boolean );
begin
  if Value then
    flags1 := flags1 OR ZEROING_MASKING
  else
    flags1 := flags1 AND NOT ZEROING_MASKING;
end;

function TInstruction.GetMergingMasking : Boolean;
begin
  result := ( flags1 AND ZEROING_MASKING ) = 0;
end;

procedure TInstruction.SetMergingMasking( Value : Boolean );
begin
  if Value then
    flags1 := flags1 AND NOT ZEROING_MASKING
  else
    flags1 := flags1 OR ZEROING_MASKING;
end;

function TInstruction.GetRoundingControl : TRoundingControl;
begin
  result.RoundingControl := TRoundingControlType( ( ( flags1 SHR ROUNDING_CONTROL_SHIFT ) AND ROUNDING_CONTROL_MASK ) );
end;

procedure TInstruction.SetRoundingControl( Value : TRoundingControl );
begin
  flags1 := ( flags1 AND NOT ( ROUNDING_CONTROL_MASK SHL ROUNDING_CONTROL_SHIFT ) ) OR
            ( Cardinal( Value.RoundingControl ) SHL ROUNDING_CONTROL_SHIFT );
end;

function TInstruction.GetSuppressAllExceptions : Boolean;
begin
  result := ( flags1 AND SUPPRESS_ALL_EXCEPTIONS ) <> 0;
end;

procedure TInstruction.SetSuppressAllExceptions( Value : Boolean );
begin
  if Value then
    flags1 := flags1 OR SUPPRESS_ALL_EXCEPTIONS
  else
    flags1 := flags1 AND NOT SUPPRESS_ALL_EXCEPTIONS;
end;

function TInstruction.MemoryDisplacement32 : Cardinal;
begin
  result := mem_displ;
end;

function TInstruction.MemoryDisplacement64 : UInt64;
begin
  {$IF CompilerVersion <= 20} // RangeCheck might cause Internal-Error C1118
    {$IFOPT R+}
      {$DEFINE RANGECHECK_REENABLE}
      {$RANGECHECKS OFF} // {$R-}
    {$ENDIF}
  {$IFEND CompilerVersion <= 20} 
  result := mem_displ;
  {$IF CompilerVersion <= 20} // RangeCheck might cause Internal-Error C1118
    {$IFDEF RANGECHECK_REENABLE}
      {$RANGECHECKS ON} // {$R+}
      {$UNDEF RANGECHECK_REENABLE}
    {$ENDIF}
  {$IFEND CompilerVersion <= 20} 
end;

function TInstruction.IsIP_RelMemoryOperand : Boolean;
begin
  result := ( mem_base_reg.Register = {$IF CompilerVersion >= 23}TRegisterType.RIP{$ELSE}TRegisterType( 70{RIP} ){$IFEND} ) OR ( mem_base_reg.Register = EIP );
end;

function TInstruction.IP_RelMemoryAddress : UInt64;
begin
  if ( mem_base_reg.Register = {$IF CompilerVersion >= 23}TRegisterType.RIP{$ELSE}TRegisterType( 70{RIP} ){$IFEND} ) then
    {$IF CompilerVersion <= 20} // RangeCheck might cause Internal-Error C1118
      {$IFOPT R+}
        {$DEFINE RANGECHECK_REENABLE}
        {$RANGECHECKS OFF} // {$R-}
      {$ENDIF}
    {$IFEND CompilerVersion <= 20} 
    result := MemoryDisplacement64
    {$IF CompilerVersion <= 20} // RangeCheck might cause Internal-Error C1118
      {$IFDEF RANGECHECK_REENABLE}
        {$RANGECHECKS ON} // {$R+}
        {$UNDEF RANGECHECK_REENABLE}
      {$ENDIF}
    {$IFEND CompilerVersion <= 20} 
  else
    {$IF CompilerVersion <= 20} // RangeCheck might cause Internal-Error C1118
      {$IFOPT R+}
        {$DEFINE RANGECHECK_REENABLE}
        {$RANGECHECKS OFF} // {$R-}
      {$ENDIF}
    {$IFEND CompilerVersion <= 20} 
    result := MemoryDisplacement32;
    {$IF CompilerVersion <= 20} // RangeCheck might cause Internal-Error C1118
      {$IFDEF RANGECHECK_REENABLE}
        {$RANGECHECKS ON} // {$R+}
        {$UNDEF RANGECHECK_REENABLE}
      {$ENDIF}
    {$IFEND CompilerVersion <= 20} 
end;

function TInstruction.IsPrivileged : Boolean;
begin
  result := Code.IsPrivileged;
end;

function TInstruction.IsSaveRestoreInstruction : Boolean;
begin
  result := Code.IsSaveRestoreInstruction;
end;

function TInstruction.IsJccShort : Boolean;
begin
  result := Code.IsJccShort;
end;

function TInstruction.IsJmpShort : Boolean;
begin
  result := Code.IsJmpShort;
end;

function TInstruction.IsJmpShortOrNear : Boolean;
begin
  result := Code.IsJmpShortOrNear;
end;

function TInstruction.IsJmpNear : Boolean;
begin
  result := Code.IsJmpNear;
end;

function TInstruction.IsJmpFar : Boolean;
begin
  result := Code.IsJmpFar;
end;

function TInstruction.IsCallNear : Boolean;
begin
  result := Code.IsCallNear;
end;

function TInstruction.IsCallFar : Boolean;
begin
  result := Code.IsCallFar;
end;

function TInstruction.IsJmpNearIndirect : Boolean;
begin
  result := Code.IsJmpNearIndirect;
end;

function TInstruction.IsJmpFarIndirect : Boolean;
begin
  result := Code.IsJmpFarIndirect;
end;

function TInstruction.IsCallNearIndirect : Boolean;
begin
  result := Code.IsCallNearIndirect;
end;

function TInstruction.IsCallFarIndirect : Boolean;
begin
  result := Code.IsCallFarIndirect;
end;

function TInstruction.IsJkccShortOrNear : Boolean;
begin
  result := Code.IsJkccShortOrNear;
end;

function TInstruction.IsJkccNear : Boolean;
begin
  result := Code.IsJkccNear;
end;

function TInstruction.IsJkccShort : Boolean;
begin
  result := Code.IsJkccShort;
end;

function TInstruction.IsStringInstruction : Boolean;
begin
  result := Code.IsStringInstruction;
end;

function TInstruction.IsJcxShort : Boolean;
begin
  result := Code.IsJcxShort;
end;

function TInstruction.IsLoopCC : Boolean;
begin
  result := Code.IsLoopCC;
end;

function TInstruction.IsLoop : Boolean;
begin
  result := Code.IsLoop;
end;

function TInstruction.IsJccShortOrNear : Boolean;
begin
  result := Code.IsJccShortOrNear;
end;

procedure TInstruction.NegateConditionCode;
begin
  Code := Code.NegateConditionCode;
end;

procedure TInstruction.AsShortBranch;
begin
  Code := Code.AsShortBranch;
end;

procedure TInstruction.AsNearBranch;
begin
  Code := Code.AsNearBranch;
end;

function TInstruction.GetIsMvexEvictionHint : Boolean;
begin
  result := Instruction_IsMvexEvictionHint( self );
end;

procedure TInstruction.SetIsMvexEvictionHint( Value : Boolean );
begin
  if Value then
    immediate := immediate OR EVICTION_HINT
  else
    immediate := immediate AND NOT EVICTION_HINT;
end;

function TInstruction.GetMvexRegMemConv : TMvexRegMemConv;
begin
  result := Instruction_MvexRegMemConv( self );
end;

procedure TInstruction.SetMvexRegMemConv( Value : TMvexRegMemConv );
begin
  immediate := ( immediate AND NOT ( MVEX_REG_MEM_CONV_MASK SHL MVEX_REG_MEM_CONV_SHIFT ) ) OR
              ( Cardinal( Value.MvexRegMemConv ) SHL MVEX_REG_MEM_CONV_SHIFT );
end;

function TInstruction.GetOpMask : TRegister;
var
  r : Cardinal;
begin
  r := ( flags1 SHR OP_MASK_SHIFT ) AND OP_MASK_MASK;
  if ( r = 0 ) then
    result.Register := None
  else
    begin
    assert( OP_MASK_MASK = 7 );
    assert( Cardinal( K0 ) + 1 = Cardinal( K1 ) );
    assert( Cardinal( K0 ) + 2 = Cardinal( K2 ) );
    assert( Cardinal( K0 ) + 3 = Cardinal( K3 ) );
    assert( Cardinal( K0 ) + 4 = Cardinal( K4 ) );
    assert( Cardinal( K0 ) + 5 = Cardinal( K5 ) );
    assert( Cardinal( K0 ) + 6 = Cardinal( K6 ) );
    assert( Cardinal( K0 ) + 7 = Cardinal( K7 ) );
    // SAFETY: r+K0 is a valid TRegister variant since 1<=r<=7
    result.Register := TRegisterType( r + Cardinal( K0 ) )
    end;
end;

procedure TInstruction.SetOpMask( Value : TRegister );
var
  r : Cardinal;
begin
  assert( ( Value.Register = None ) OR ( ( K1 <= Value.Register ) AND ( Value.Register <= K7 ) ) );

  if ( Value.Register = None ) then
    r := 0
  else
    r := ( Cardinal( Value.Register ) - Cardinal( K0 ) ) AND OP_MASK_MASK;

  flags1 := ( flags1 AND NOT ( OP_MASK_MASK SHL OP_MASK_SHIFT ) ) OR ( r SHL OP_MASK_SHIFT );
end;

procedure TInstruction.SetDeclareDataLen( Value : NativeUInt );
begin
  assert( ( 1 <= Value ) AND ( Value <= $10 ) );
  flags1 := ( flags1 AND NOT ( DATA_LENGTH_MASK SHL DATA_LENGTH_SHIFT ) ) OR
            ( ( ( Cardinal( Value ) - 1 ) AND DATA_LENGTH_MASK ) SHL DATA_LENGTH_SHIFT );
end;

function TInstruction.GetOp4Kind : TOpKind;
begin
  result.OpKind := okImmediate8;
end;

procedure TInstruction.SetOp4Kind( Value : TOpKind );
begin
  assert( Value.OpKind = okImmediate8 );
end;

function TInstruction.GetOpKind( Operand : Cardinal ) : TOpKind;
begin
  if ( Operand <= High( op_kinds ) ) then
    result := op_kinds[ Operand ]
  else // if ( Operand = Length( op_kinds ) ) then
    result.OpKind := okImmediate8 // Op4Kind
end;

procedure TInstruction.SetOpKind( Operand : Cardinal; Value : TOpKind );
begin
  if ( Operand <= High( op_kinds ) ) then
    op_kinds[ Operand ] := Value
  else
    assert( Value.OpKind = okImmediate8 );
end;

function TInstruction.TryGetImmediate( Operand : Cardinal ) : UInt64;
begin
  {$IF CompilerVersion <= 20} // RangeCheck might cause Internal-Error C1118
    {$IFOPT R+}
      {$DEFINE RANGECHECK_REENABLE}
      {$RANGECHECKS OFF} // {$R-}
    {$ENDIF}
  {$IFEND CompilerVersion <= 20} 
  case GetOpKind( Operand ).OpKind of
    okImmediate8      : result := immediate8;
    okImmediate8_2nd  : result := immediate8_2nd;
    okImmediate16     : result := immediate16;
    okImmediate32     : result := immediate32;
    okImmediate64     : result := immediate64;
    okImmediate8to16  : result := immediate8to16;
    okImmediate8to32  : result := immediate8to32;
    okImmediate8to64  : result := immediate8to64;
    okImmediate32to64 : result := immediate32to64;
  else
    result := 0;
  end;
  {$IF CompilerVersion <= 20} // RangeCheck might cause Internal-Error C1118
    {$IFDEF RANGECHECK_REENABLE}
      {$RANGECHECKS ON} // {$R+}
      {$UNDEF RANGECHECK_REENABLE}
    {$ENDIF}
  {$IFEND CompilerVersion <= 20} 
end;

procedure TInstruction.TrySetImmediate( Operand : Cardinal; Value : UInt64 );
begin
  {$IF CompilerVersion <= 20} // RangeCheck might cause Internal-Error C1118
    {$IFOPT R+}
      {$DEFINE RANGECHECK_REENABLE}
      {$RANGECHECKS OFF} // {$R-}
    {$ENDIF}
  {$IFEND CompilerVersion <= 20} 
  case GetOpKind( Operand ).OpKind of
    okImmediate8      : immediate8 := Value;
    okImmediate8_2nd  : immediate8_2nd := Value;
    okImmediate16     : immediate16 := Value;
    okImmediate32     : immediate32 := Value;
    okImmediate64     : immediate64 := Value;
    okImmediate8to16  : immediate8to16 := Value;
    okImmediate8to32  : immediate8to32 := Value;
    okImmediate8to64  : immediate8to64 := Value;
    okImmediate32to64 : immediate32to64 := Value;
  end;
  {$IF CompilerVersion <= 20} // RangeCheck might cause Internal-Error C1118
    {$IFDEF RANGECHECK_REENABLE}
      {$RANGECHECKS ON} // {$R+}
      {$UNDEF RANGECHECK_REENABLE}
    {$ENDIF}
  {$IFEND CompilerVersion <= 20} 
end;

procedure TInstruction.TrySetImmediate_( Operand : Cardinal; Value : Int64 );
begin
  TrySetImmediate( Operand, UInt64( Value ) );
end;

procedure TInstruction.TrySetImmediate_( Operand : Cardinal; Value : Cardinal );
begin
  TrySetImmediate( Operand, UInt64( Value ) );
end;

procedure TInstruction.TrySetImmediate_( Operand : Cardinal; Value : Integer );
begin
  TrySetImmediate( Operand, UInt64( Value ) );
end;

function TInstruction.GetDeclareByteValue( index: NativeUInt ) : Byte;
begin
  case index of
    0 : result := Byte( regs[ 0 ].Register );
    1 : result := Byte( regs[ 1 ].Register );
    2 : result := Byte( regs[ 2 ].Register );
    3 : result := Byte( regs[ 3 ].Register );
    4 : result := immediate;
    5 : result := ( immediate SHR 8 );
    6 : result := ( immediate SHR 16 );
    7 : result := ( immediate SHR 24 );
    8 : result := mem_displ;
    9 : result := ( Cardinal( mem_displ ) SHR 8 );
    10 : result := ( Cardinal( mem_displ ) SHR 16 );
    11 : result := ( Cardinal( mem_displ ) SHR 24 );
    12 : result := ( mem_displ SHR 32 );
    13 : result := ( mem_displ SHR 40 );
    14 : result := ( mem_displ SHR 48 );
    15 : result := ( mem_displ SHR 56 );
  else
    result := 0;
  end;
end;

procedure TInstruction.SetDeclareByteValue( index: NativeUInt; Value: Byte );
begin
  {$IF CompilerVersion <= 20} // RangeCheck might cause Internal-Error C1118
    {$IFOPT R+}
      {$DEFINE RANGECHECK_REENABLE}
      {$RANGECHECKS OFF} // {$R-}
    {$ENDIF}
  {$IFEND CompilerVersion <= 20} 
  case index of
    0 : regs[ 0 ].Register := TRegisterType( Value );
    1 : regs[ 1 ].Register := TRegisterType( Value );
    2 : regs[ 2 ].Register := TRegisterType( Value );
    3 : regs[ 3 ].Register := TRegisterType( Value );
    4 : immediate := ( immediate AND $FFFFFF00 ) OR Cardinal( Value );
    5 : immediate := ( immediate AND $FFFF00FF ) OR ( Cardinal( Value ) SHL 8 );
    6 : immediate := ( immediate AND $FF00FFFF ) OR ( Cardinal( Value ) SHL 16 );
    7 : immediate := ( immediate AND $00FFFFFF ) OR ( Cardinal( Value ) SHL 24 );
    8 : mem_displ := ( mem_displ AND $FFFFFFFFFFFFFF00 ) OR UInt64( Value );
    9 : mem_displ := ( mem_displ AND $FFFFFFFFFFFF00FF ) OR ( UInt64( Value ) SHL 8 );
    10 : mem_displ := ( mem_displ AND $FFFFFFFFFF00FFFF ) OR ( UInt64( Value ) SHL 16 );
    11 : mem_displ := ( mem_displ AND $FFFFFFFF00FFFFFF ) OR ( UInt64( Value ) SHL 24 );
    12 : mem_displ := ( mem_displ AND $FFFFFF00FFFFFFFF ) OR ( UInt64( Value ) SHL 32 );
    13 : mem_displ := ( mem_displ AND $FFFF00FFFFFFFFFF ) OR ( UInt64( Value ) SHL 40 );
    14 : mem_displ := ( mem_displ AND $FF00FFFFFFFFFFFF ) OR ( UInt64( Value ) SHL 48 );
    15 : mem_displ := ( mem_displ AND $00FFFFFFFFFFFFFF ) OR ( UInt64( Value ) SHL 56 );
  end;
  {$IF CompilerVersion <= 20} // RangeCheck might cause Internal-Error C1118
    {$IFDEF RANGECHECK_REENABLE}
      {$RANGECHECKS ON} // {$R+}
      {$UNDEF RANGECHECK_REENABLE}
    {$ENDIF}
  {$IFEND CompilerVersion <= 20} 
end;

procedure TInstruction.SetDeclareByteValue_( index: NativeUInt; Value: ShortInt );
begin
  SetDeclareByteValue( index, Byte( Value ) );
end;

function TInstruction.GetDeclareWordValue( index: NativeUInt ) : Word;
begin
  case Index of
    0 : result := Word( regs[ 0 ].Register ) OR ( Word( regs[ 1 ].Register ) SHL 8 );
    1 : result := Word( regs[ 2 ].Register ) OR ( Word( regs[ 3 ].Register ) SHL 8 );
    2 : result := immediate;
    3 : result := ( immediate SHR 16 );
    4 : result := mem_displ;
    5 : result := ( Cardinal( mem_displ ) SHR 16 );
    6 : result := ( mem_displ SHR 32 );
    7 : result := ( mem_displ SHR 48 );
   else
     result := 0;
  end;
end;

procedure TInstruction.SetDeclareWordValue( index: NativeUInt; Value: Word );
begin
  {$IF CompilerVersion <= 20} // RangeCheck might cause Internal-Error C1118
    {$IFOPT R+}
      {$DEFINE RANGECHECK_REENABLE}
      {$RANGECHECKS OFF} // {$R-}
    {$ENDIF}
  {$IFEND CompilerVersion <= 20} 
  case index of
    0 : begin
        regs[ 0 ].Register := TRegisterType( Value );
        regs[ 1 ].Register := TRegisterType( Value SHR 8 );
        end;
    1 : begin
        regs[ 2 ].Register := TRegisterType( Value );
        regs[ 3 ].Register := TRegisterType( Value SHR 8 );
        end;
    2 : immediate := ( immediate AND $FFFF0000 ) OR Cardinal( Value );
    3 : immediate := Cardinal( Word( immediate ) ) OR Cardinal( Value ) SHL 16;
    4 : mem_displ := ( mem_displ AND $FFFFFFFFFFFF0000 ) OR UInt64( Value );
    5 : mem_displ := ( mem_displ AND $FFFFFFFF0000FFFF ) OR ( UInt64( Value ) SHL 16 );
    6 : mem_displ := ( mem_displ AND $FFFF0000FFFFFFFF ) OR ( UInt64( Value ) SHL 32 );
    7 : mem_displ := ( mem_displ AND $0000FFFFFFFFFFFF ) OR ( UInt64( Value ) SHL 48 );
  end;
  {$IF CompilerVersion <= 20} // RangeCheck might cause Internal-Error C1118
    {$IFDEF RANGECHECK_REENABLE}
      {$RANGECHECKS ON} // {$R+}
      {$UNDEF RANGECHECK_REENABLE}
    {$ENDIF}
  {$IFEND CompilerVersion <= 20} 
end;

procedure TInstruction.SetDeclareWordValue_( index: NativeUInt; Value: SmallInt );
begin
  SetDeclareWordValue( index, Word( Value ) );
end;

function TInstruction.GetDeclareDWordValue( index: NativeUInt ) : Cardinal;
begin
  case Index of
    0 : result := Cardinal( regs[ 0 ].Register ) OR ( Cardinal( regs[ 1 ].Register ) SHL 8 ) OR ( Cardinal( regs[ 2 ].Register ) SHL 16 ) OR ( Cardinal( regs[ 3 ].Register ) SHL 24 );
    1 : result := immediate;
    2 : result := mem_displ;
    3 : result := ( mem_displ SHR 32 );
  else
    result := 0;
  end;
end;

procedure TInstruction.SetDeclareDWordValue( index: NativeUInt; Value: Cardinal );
begin
  {$IF CompilerVersion <= 20} // RangeCheck might cause Internal-Error C1118
    {$IFOPT R+}
      {$DEFINE RANGECHECK_REENABLE}
      {$RANGECHECKS OFF} // {$R-}
    {$ENDIF}
  {$IFEND CompilerVersion <= 20} 
  case Index of
    0 : begin
        regs[ 0 ].Register := TRegisterType( Value );
        regs[ 1 ].Register := TRegisterType( Value SHR 8 );
        regs[ 2 ].Register := TRegisterType( Value SHR 16 );
        regs[ 3 ].Register := TRegisterType( Value SHR 24 );
        end;
    1 : immediate := Value;
    2 : mem_displ := ( mem_displ AND $FFFFFFFF00000000 ) OR UInt64( Value );
    3 : mem_displ := ( mem_displ AND $00000000FFFFFFFF ) OR UInt64( Value ) SHL 32;
  end;
  {$IF CompilerVersion <= 20} // RangeCheck might cause Internal-Error C1118
    {$IFDEF RANGECHECK_REENABLE}
      {$RANGECHECKS ON} // {$R+}
      {$UNDEF RANGECHECK_REENABLE}
    {$ENDIF}
  {$IFEND CompilerVersion <= 20} 
end;

procedure TInstruction.SetDeclareDWordValue_( index: NativeUInt; Value: Integer );
begin
  SetDeclareDWordValue( index, Cardinal( Value ) );
end;

function TInstruction.GetDeclareQWordValue( index: NativeUInt ) : UInt64;
begin
  {$IF CompilerVersion <= 20} // RangeCheck might cause Internal-Error C1118
    {$IFOPT R+}
      {$DEFINE RANGECHECK_REENABLE}
      {$RANGECHECKS OFF} // {$R-}
    {$ENDIF}
  {$IFEND CompilerVersion <= 20} 
  case Index of
    0 : result := UInt64( regs[ 0 ].Register ) OR
//                ( UInt64( regs[ 1 ].Register ) SHL 8 ) OR
//                ( UInt64( regs[ 2 ].Register ) SHL 16 ) OR
//                ( UInt64( regs[ 3 ].Register ) SHL 24 ) OR
                ( UInt64( immediate ) SHL 32 );
    1 : result := mem_displ;
  else
    result := 0;
  end;
  {$IF CompilerVersion <= 20} // RangeCheck might cause Internal-Error C1118
    {$IFDEF RANGECHECK_REENABLE}
      {$RANGECHECKS ON} // {$R+}
      {$UNDEF RANGECHECK_REENABLE}
    {$ENDIF}
  {$IFEND CompilerVersion <= 20} 
end;

procedure TInstruction.SetDeclareQWordValue( index: NativeUInt; Value: UInt64 );
begin
  {$IF CompilerVersion <= 20} // RangeCheck might cause Internal-Error C1118
    {$IFOPT R+}
      {$DEFINE RANGECHECK_REENABLE}
      {$RANGECHECKS OFF} // {$R-}
    {$ENDIF}
  {$IFEND CompilerVersion <= 20} 
  case index of
    0 : begin
        regs[ 0 ].Register := TRegisterType( Value );
        regs[ 1 ].Register := TRegisterType( Value SHR 8 );
        regs[ 2 ].Register := TRegisterType( Value SHR 16 );
        regs[ 3 ].Register := TRegisterType( Value SHR 24 );
        immediate := Cardinal( Value SHR 32 );
        end;
    1 : mem_displ := Value;
  end;
  {$IF CompilerVersion <= 20} // RangeCheck might cause Internal-Error C1118
    {$IFDEF RANGECHECK_REENABLE}
      {$RANGECHECKS ON} // {$R+}
      {$UNDEF RANGECHECK_REENABLE}
    {$ENDIF}
  {$IFEND CompilerVersion <= 20} 
end;

procedure TInstruction.SetDeclareQWordValue_( index: NativeUInt; Value: Int64 );
begin
  SetDeclareQWordValue( index, UInt64( Value ) );
end;

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
function TInstruction.OpCodeInfo : TOpCodeInfo;
begin
  result := Code.OPCode;
end;

function TInstruction.IsInstruction : Boolean;
begin
  result := OpCodeInfo.IsInstruction;
end;

function TInstruction.Mode16 : Boolean;
begin
  result := OpCodeInfo.Mode16;
end;

function TInstruction.Mode32 : Boolean;
begin
  result := OpCodeInfo.Mode32;
end;

function TInstruction.Mode64 : Boolean;
begin
  result := OpCodeInfo.Mode64;
end;

function TInstruction.Fwait : Boolean;
begin
  result := OpCodeInfo.Fwait;
end;

function TInstruction.OperandSize : Cardinal;
begin
  result := OpCodeInfo.operand_size;
end;

function TInstruction.AddressSize : Cardinal;
begin
  result := OpCodeInfo.address_size;
end;

function TInstruction.L : Cardinal;
begin
  result := OpCodeInfo.l;
end;

function TInstruction.W : Cardinal;
begin
  result := OpCodeInfo.w;
end;

function TInstruction.IsLig : Boolean;
begin
  result := OpCodeInfo.IsLig;
end;

function TInstruction.IsWig : Boolean;
begin
  result := OpCodeInfo.IsWig;
end;

function TInstruction.IsWig32 : Boolean;
begin
  result := OpCodeInfo.IsWig32;
end;

function TInstruction.TupleType : TTupleType;
begin
  result := OpCodeInfo.tuple_type;
end;

function TInstruction.MvexEhBit : TMvexEHBit;
begin
  result := OpCodeInfo.MvexEhBit;
end;

function TInstruction.MvexCanUseEvictionHint : Boolean;
begin
  result := OpCodeInfo.MvexCanUseEvictionHint;
end;

function TInstruction.MvexCanUseImmRoundingControl : Boolean;
begin
  result := OpCodeInfo.MvexCanUseImmRoundingControl;
end;

function TInstruction.MvexIgnoresOpMaskRegister : Boolean;
begin
  result := OpCodeInfo.MvexIgnoresOpMaskRegister;
end;

function TInstruction.MvexNoSaeRc : Boolean;
begin
  result := OpCodeInfo.MvexNoSaeRc;
end;

function TInstruction.MvexTupleTypeLutKind : TMvexTupleTypeLutKind;
begin
  result := OpCodeInfo.MvexTupleTypeLutKind;
end;

function TInstruction.MvexConversionFunc : TMvexConvFn;
begin
  result := OpCodeInfo.MvexConversionFunc;
end;

function TInstruction.MvexValidConversionFuncsMask : Byte;
begin
  result := OpCodeInfo.MvexValidConversionFuncsMask;
end;

function TInstruction.MvexValidSwizzleFuncsMask : Byte;
begin
  result := OpCodeInfo.MvexValidSwizzleFuncsMask;
end;

function TInstruction.OpCodeInfo_MemorySize : TMemorySize;
begin
  result := OpCodeInfo.MemorySize;
end;

function TInstruction.BroadcastMemorySize : TMemorySize;
begin
  result := OpCodeInfo.BroadcastMemorySize;
end;

function TInstruction.CanBroadcast : Boolean;
begin
  result := OpCodeInfo.CanBroadcast;
end;

function TInstruction.CanUseRoundingControl : Boolean;
begin
  result := OpCodeInfo.CanUseRoundingControl;
end;

function TInstruction.CanSuppressAllExceptions : Boolean;
begin
  result := OpCodeInfo.CanSuppressAllExceptions;
end;

function TInstruction.CanUseOpMaskRegister : Boolean;
begin
  result := OpCodeInfo.CanUseOpMaskRegister;
end;

function TInstruction.RequireOpMaskRegister : Boolean;
begin
  result := OpCodeInfo.RequireOpMaskRegister;
end;

function TInstruction.CanUseZeroingMasking : Boolean;
begin
  result := OpCodeInfo.CanUseZeroingMasking;
end;

function TInstruction.CanUseLockPrefix : Boolean;
begin
  result := OpCodeInfo.CanUseLockPrefix;
end;

function TInstruction.CanUseXacquirePrefix : Boolean;
begin
  result := OpCodeInfo.CanUseXacquirePrefix;
end;

function TInstruction.CanUseXreleasePrefix : Boolean;
begin
  result := OpCodeInfo.CanUseXreleasePrefix;
end;

function TInstruction.CanUseRepPrefix : Boolean;
begin
  result := OpCodeInfo.CanUseRepPrefix;
end;

function TInstruction.CanUseRepnePrefix : Boolean;
begin
  result := OpCodeInfo.CanUseRepnePrefix;
end;

function TInstruction.CanUseBndPrefix : Boolean;
begin
  result := OpCodeInfo.CanUseBndPrefix;
end;

function TInstruction.CanUseHintTakenPrefix : Boolean;
begin
  result := OpCodeInfo.CanUseHintTakenPrefix;
end;

function TInstruction.CanUseNotrackPrefix : Boolean;
begin
  result := OpCodeInfo.CanUseNotrackPrefix;
end;

function TInstruction.IgnoresRoundingControl : Boolean;
begin
  result := OpCodeInfo.IgnoresRoundingControl;
end;

function TInstruction.AmdLockRegBit : Boolean;
begin
  result := OpCodeInfo.AmdLockRegBit;
end;

function TInstruction.DefaultOpSize64 : Boolean;
begin
  result := OpCodeInfo.DefaultOpSize64;
end;

function TInstruction.ForceOpSize64 : Boolean;
begin
  result := OpCodeInfo.ForceOpSize64;
end;

function TInstruction.IntelForceOpSize64 : Boolean;
begin
  result := OpCodeInfo.IntelForceOpSize64;
end;

function TInstruction.MustBeCpl0 : Boolean;
begin
  result := OpCodeInfo.MustBeCpl0;
end;

function TInstruction.Cpl0 : Boolean;
begin
  result := OpCodeInfo.Cpl0;
end;

function TInstruction.Cpl1 : Boolean;
begin
  result := OpCodeInfo.Cpl1;
end;

function TInstruction.Cpl2 : Boolean;
begin
  result := OpCodeInfo.Cpl2;
end;

function TInstruction.Cpl3 : Boolean;
begin
  result := OpCodeInfo.Cpl3;
end;

function TInstruction.IsInputOutput : Boolean;
begin
  result := OpCodeInfo.IsInputOutput;
end;

function TInstruction.IsNop : Boolean;
begin
  result := OpCodeInfo.IsNop;
end;

function TInstruction.IsReservedNop : Boolean;
begin
  result := OpCodeInfo.IsReservedNop;
end;

function TInstruction.IsSerializingIntel : Boolean;
begin
  result := OpCodeInfo.IsSerializingIntel;
end;

function TInstruction.IsSerializingAmd : Boolean;
begin
  result := OpCodeInfo.IsSerializingAmd;
end;

function TInstruction.MayRequireCpl0 : Boolean;
begin
  result := OpCodeInfo.MayRequireCpl0;
end;

function TInstruction.IsCetTracked : Boolean;
begin
  result := OpCodeInfo.IsCetTracked;
end;

function TInstruction.IsNonTemporal : Boolean;
begin
  result := OpCodeInfo.IsNonTemporal;
end;

function TInstruction.IsFpuNoWait : Boolean;
begin
  result := OpCodeInfo.IsFpuNoWait;
end;

function TInstruction.IgnoresModBits : Boolean;
begin
  result := OpCodeInfo.IgnoresModBits;
end;

function TInstruction.No66 : Boolean;
begin
  result := OpCodeInfo.No66;
end;

function TInstruction.Nfx : Boolean;
begin
  result := OpCodeInfo.Nfx;
end;

function TInstruction.RequiresUniqueRegNums : Boolean;
begin
  result := OpCodeInfo.RequiresUniqueRegNums;
end;

function TInstruction.RequiresUniqueDestRegNum : Boolean;
begin
  result := OpCodeInfo.RequiresUniqueDestRegNum;
end;

function TInstruction.OpCodeInfo_IsPrivileged : Boolean;
begin
  result := OpCodeInfo.IsPrivileged;
end;

function TInstruction.IsSaveRestore : Boolean;
begin
  result := OpCodeInfo.IsSaveRestore;
end;

function TInstruction.OpCodeInfo_IsStackInstruction : Boolean;
begin
  result := OpCodeInfo.IsStackInstruction;
end;

function TInstruction.IgnoresSegment : Boolean;
begin
  result := OpCodeInfo.IgnoresSegment;
end;

function TInstruction.IsOpMaskReadWrite : Boolean;
begin
  result := OpCodeInfo.IsOpMaskReadWrite;
end;

function TInstruction.RealMode : Boolean;
begin
  result := OpCodeInfo.RealMode;
end;

function TInstruction.ProtectedMode : Boolean;
begin
  result := OpCodeInfo.ProtectedMode;
end;

function TInstruction.Virtual8086Mode : Boolean;
begin
  result := OpCodeInfo.Virtual8086Mode;
end;

function TInstruction.CompatibilityMode : Boolean;
begin
  result := OpCodeInfo.CompatibilityMode;
end;

function TInstruction.LongMode : Boolean;
begin
  result := OpCodeInfo.LongMode;
end;

function TInstruction.UseOutsideSmm : Boolean;
begin
  result := OpCodeInfo.UseOutsideSmm;
end;

function TInstruction.UseInSmm : Boolean;
begin
  result := OpCodeInfo.UseInSmm;
end;

function TInstruction.UseOutsideEnclaveSgx : Boolean;
begin
  result := OpCodeInfo.UseOutsideEnclaveSgx;
end;

function TInstruction.UseInEnclaveSgx1 : Boolean;
begin
  result := OpCodeInfo.UseInEnclaveSgx1;
end;

function TInstruction.UseInEnclaveSgx2 : Boolean;
begin
  result := OpCodeInfo.UseInEnclaveSgx2;
end;

function TInstruction.UseOutsideVmxOp : Boolean;
begin
  result := OpCodeInfo.UseOutsideVmxOp;
end;

function TInstruction.UseInVmxRootOp : Boolean;
begin
  result := OpCodeInfo.UseInVmxRootOp;
end;

function TInstruction.UseInVmxNonRootOp : Boolean;
begin
  result := OpCodeInfo.UseInVmxNonRootOp;
end;

function TInstruction.UseOutsideSeam : Boolean;
begin
  result := OpCodeInfo.UseOutsideSeam;
end;

function TInstruction.UseInSeam : Boolean;
begin
  result := OpCodeInfo.UseInSeam;
end;

function TInstruction.TdxNonRootGenUd : Boolean;
begin
  result := OpCodeInfo.TdxNonRootGenUd;
end;

function TInstruction.TdxNonRootGenVe : Boolean;
begin
  result := OpCodeInfo.TdxNonRootGenVe;
end;

function TInstruction.TdxNonRootMayGenEx : Boolean;
begin
  result := OpCodeInfo.TdxNonRootMayGenEx;
end;

function TInstruction.IntelVMExit : Boolean;
begin
  result := OpCodeInfo.IntelVMExit;
end;

function TInstruction.IntelMayVMExit : Boolean;
begin
  result := OpCodeInfo.IntelMayVMExit;
end;

function TInstruction.IntelSmmVMExit : Boolean;
begin
  result := OpCodeInfo.IntelSmmVMExit;
end;

function TInstruction.AmdVMExit : Boolean;
begin
  result := OpCodeInfo.AmdVMExit;
end;

function TInstruction.AmdMayVMExit : Boolean;
begin
  result := OpCodeInfo.AmdMayVMExit;
end;

function TInstruction.TsxAbort : Boolean;
begin
  result := OpCodeInfo.TsxAbort;
end;

function TInstruction.TsxImplAbort : Boolean;
begin
  result := OpCodeInfo.TsxImplAbort;
end;

function TInstruction.TsxMayAbort : Boolean;
begin
  result := OpCodeInfo.TsxMayAbort;
end;

function TInstruction.IntelDecoder16 : Boolean;
begin
  result := OpCodeInfo.IntelDecoder16;
end;

function TInstruction.IntelDecoder32 : Boolean;
begin
  result := OpCodeInfo.IntelDecoder32;
end;

function TInstruction.IntelDecoder64 : Boolean;
begin
  result := OpCodeInfo.IntelDecoder64;
end;

function TInstruction.AmdDecoder16 : Boolean;
begin
  result := OpCodeInfo.AmdDecoder16;
end;

function TInstruction.AmdDecoder32 : Boolean;
begin
  result := OpCodeInfo.AmdDecoder32;
end;

function TInstruction.AmdDecoder64 : Boolean;
begin
  result := OpCodeInfo.AmdDecoder64;
end;

function TInstruction.DecoderOption : Cardinal;
begin
  result := OpCodeInfo.DecoderOption;
end;

function TInstruction.Table : TOpCodeTableKind;
begin
  result := OpCodeInfo.Table;
end;

function TInstruction.MandatoryPrefix : TMandatoryPrefix;
begin
  result := OpCodeInfo.Mandatory_Prefix;
end;

function TInstruction.OpCode : Word;
begin
  result := OpCodeInfo.op_code;
end;

function TInstruction.OpCodeLen : Cardinal;
begin
  result := OpCodeInfo.OpCodeLen;
end;

function TInstruction.IsGroup : Boolean;
begin
  result := OpCodeInfo.IsGroup;
end;

function TInstruction.GroupIndex : Integer;
begin
  result := OpCodeInfo.group_index;
end;

function TInstruction.IsRMGroup : Boolean;
begin
  result := OpCodeInfo.IsRMGroup;
end;

function TInstruction.RMGroupIndex : Integer;
begin
  result := OpCodeInfo.rm_group_index;
end;

function TInstruction.OpCodeInfo_OPCount : Cardinal;
begin
  result := OpCodeInfo.OPCount;
end;

function TInstruction.IsAvailableInMode( Bitness : Cardinal ) : Boolean;
begin
  result := OpCodeInfo.IsAvailableInMode( Bitness );
end;

function TInstruction.IsAvailableInMode( Bitness : TIcedBitness ) : Boolean;
begin
  result := OpCodeInfo.IsAvailableInMode( Cardinal( Bitness ) );
end;

function TInstruction.OpCodeString : String;
begin
  result := Code.OPCode.OpCodeString;
end;

function TInstruction.InstructionString : String;
begin
  result := Code.OPCode.InstructionString;
end;

function TInstruction.VirtualAddress( Callback : TVirtualAddressResolverCallback; Operand : Cardinal = 0; Index : NativeUInt = 0; UserData : Pointer = nil ) : UInt64;
begin
  result := Instruction_VirtualAddress( self, Callback, Operand, Index, UserData );
end;

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
{$IFDEF UNICODE}
class operator TInstruction.Implicit( Instruction : TInstruction ) : AnsiString;
begin
  result := Instruction.Format;
end;
{$ENDIF UNICODE}

function TInstruction.Format( AType : TIcedFormatterType = DEFAULT_FORMATTER ) : AnsiString;
var
  Handle : Pointer;
  P      : PAnsiChar;
  Size   : NativeUInt;
begin
  P    := nil;
  Size := 0;
  case AType of
//    ftMasm        : begin
//                    Handle := MasmFormatter_Create( nil{SymbolResolver}, nil{OptionsProvider}, nil{UserData} );
//                    MasmFormatter_Format( Handle, self, P, Size );
//                    end;
    ftNasm        : begin
                    Handle := NasmFormatter_Create( nil{SymbolResolver}, nil{OptionsProvider}, nil{UserData} );
                    NasmFormatter_Format( Handle, self, P, Size );
                    end;
    ftGas         : begin
                    Handle := GasFormatter_Create( nil{SymbolResolver}, nil{OptionsProvider}, nil{UserData} );
                    GasFormatter_Format( Handle, self, P, Size );
                    end;
    ftIntel       : begin
                    Handle := IntelFormatter_Create( nil{SymbolResolver}, nil{OptionsProvider}, nil{UserData} );
                    IntelFormatter_Format( Handle, self, P, Size );
                    end;
    ftFast        : begin
                    Handle := FastFormatter_Create( nil{SymbolResolver}, nil{UserData} );
                    FastFormatter_Format( Handle, self, P, Size );
                    end;
    ftSpecialized : begin
                    Handle := SpecializedFormatter_Create( nil{SymbolResolver}, nil{UserData} );
                    SpecializedFormatter_Format( Handle, 0, self, P, Size );
                    end;
  else
    begin
    Handle := MasmFormatter_Create( nil{SymbolResolver}, nil{OptionsProvider}, nil{UserData} );
    MasmFormatter_Format( Handle, self, P, Size );
    end;
  end;
  result := P;
  IcedFreeMemory( Handle );
end;

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
// ConstantOffsets
function TConstantOffsets.HasDisplacement : Boolean;
begin
  result := ( displacement_size <> 0 );
end;

function TConstantOffsets.HasImmediate : Boolean;
begin
  result := ( immediate_size <> 0 );
end;

function TConstantOffsets.HasImmediate2 : Boolean;
begin
  result := ( immediate_size2 <> 0 );
end;

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
// TOpAccess (Record)
// GENERATOR-BEGIN: OpAccessRecordImpl
// GENERATOR-END: OpAccessRecordImpl

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
// TUsedRegister (Record)
function TUsedMemory.AsString : String;
begin
  result := segment.AsString + ';';

  if ( Base.Register <> None ) then
    result := result + base.AsString + '+';

  result := Format( '%s0x%.2x', [ result, displacement ] );

  if ( index.Register <> None ) then
    result := result + ';' + index.AsString + '+' + IntToStr( scale );

  result := result + ';' + memory_size.AsString + ';' + access.AsString + ';' + address_size.AsString + ';' + IntToStr( vsib_size );
end;

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
// TUsedRegister (Record)
function TUsedRegister.AsString : String;
begin
  result := register_.AsString + ':' + access.AsString
end;

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
// TCodeSize (Record)
// GENERATOR-BEGIN: CodeSizeRecordImpl
// GENERATOR-END: CodeSizeRecordImpl

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
// TRoundingControl (Record)
// GENERATOR-BEGIN: RoundingControlRecordImpl
// GENERATOR-END: RoundingControlRecordImpl

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
// TMvexRegMemConv (Record)
// GENERATOR-BEGIN: MvexRegMemConvRecordImpl
// GENERATOR-END: MvexRegMemConvRecordImpl

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
// TFormatterTextKind (Record)
// GENERATOR-BEGIN: FormatterTextKindRecordImpl
// GENERATOR-END: FormatterTextKindRecordImpl

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
// TRepPrefixKind (Record)
// GENERATOR-BEGIN: RepPrefixKindRecordImpl
// GENERATOR-END: RepPrefixKindRecordImpl

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
// TMemorySizeOptions (Record)
// GENERATOR-BEGIN: MemorySizeOptionsRecordImpl
// GENERATOR-END: MemorySizeOptionsRecordImpl

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
// MemoryOperand (Record)
// # Arguments
// * `base`: Base register or [`Register::None`]
// * `index`: Index register or [`Register::None`]
// * `scale`: Index register scale (1, 2, 4, or 8)
// * `displacement`: Memory displacement
// * `displ_size`: 0 (no displ), 1 (16/32/64-bit, but use 2/4/8 if it doesn't fit in a `i8`), 2 (16-bit), 4 (32-bit) or 8 (64-bit)
// * `is_broadcast`: `true` if it's broadcast memory (EVEX instructions)
// * `segment_prefix`: Segment override or [`Register::None`]
class function TMemoryOperand.New( ABase: TRegisterType; AIndex: TRegisterType; AScale: Cardinal; ADisplacement: Int64; ADisplSize : Cardinal; AIsBroadcast : Boolean; ASegmentPrefix : TRegisterType ) : TMemoryOperand;
begin
  result.Base.Register           := ABase;
  result.Index.Register          := AIndex;
  result.Scale                   := AScale;
  result.Displacement            := ADisplacement;
  result.displ_size              := ADisplSize;
  result.is_broadcast            := AIsBroadcast;
  result.segment_prefix.Register := ASegmentPrefix;
end;

// # Arguments
// * `base`: Base register or [`Register::None`]
// * `index`: Index register or [`Register::None`]
// * `scale`: Index register scale (1, 2, 4, or 8)
// * `is_broadcast`: `true` if it's broadcast memory (EVEX instructions)
// * `segment_prefix`: Segment override or [`Register::None`]
class function TMemoryOperand.With_Base_Index_Scale_Bcst_Seg( ABase: TRegisterType; AIndex: TRegisterType; AScale: Cardinal; AIsBroadcast : Boolean; ASegmentPrefix : TRegisterType ) : TMemoryOperand;
begin
  result.Base.Register           := ABase;
  result.Index.Register          := AIndex;
  result.Scale                   := AScale;
  result.Displacement            := 0;
  result.displ_size              := 0;
  result.is_broadcast            := AIsBroadcast;
  result.segment_prefix.Register := ASegmentPrefix;
end;

// # Arguments
//
// * `base`: Base register or [`Register::None`]
// * `displacement`: Memory displacement
// * `displ_size`: 0 (no displ), 1 (16/32/64-bit, but use 2/4/8 if it doesn't fit in a `i8`), 2 (16-bit), 4 (32-bit) or 8 (64-bit)
// * `is_broadcast`: `true` if it's broadcast memory (EVEX instructions)
// * `segment_prefix`: Segment override or [`Register::None`]
class function TMemoryOperand.With_Base_Displ_Size_Bcst_Seg( ABase: TRegisterType; ADisplacement: Int64; ADisplSize : Cardinal; AIsBroadcast : Boolean; ASegmentPrefix : TRegisterType ) : TMemoryOperand;
begin
  result.Base.Register           := ABase;
  result.Index.Register          := None;
  result.Scale                   := 1;
  result.Displacement            := ADisplacement;
  result.displ_size              := ADisplSize;
  result.is_broadcast            := AIsBroadcast;
  result.segment_prefix.Register := ASegmentPrefix;
end;

// # Arguments
// * `index`: Index register or [`Register::None`]
// * `scale`: Index register scale (1, 2, 4, or 8)
// * `displacement`: Memory displacement
// * `displ_size`: 0 (no displ), 1 (16/32/64-bit, but use 2/4/8 if it doesn't fit in a `i8`), 2 (16-bit), 4 (32-bit) or 8 (64-bit)
// * `is_broadcast`: `true` if it's broadcast memory (EVEX instructions)
// * `segment_prefix`: Segment override or [`Register::None`]
class function TMemoryOperand.With_Index_Scale_Displ_Size_Bcst_Seg( AIndex: TRegisterType; AScale: Cardinal; ADisplacement: Int64; ADisplSize : Cardinal; AIsBroadcast : Boolean; ASegmentPrefix : TRegisterType ) : TMemoryOperand;
begin
  result.Base.Register           := None;
  result.Index.Register          := AIndex;
  result.Scale                   := AScale;
  result.Displacement            := ADisplacement;
  result.displ_size              := ADisplSize;
  result.is_broadcast            := AIsBroadcast;
  result.segment_prefix.Register := ASegmentPrefix;
end;

// # Arguments
// * `base`: Base register or [`Register::None`]
// * `displacement`: Memory displacement
// * `is_broadcast`: `true` if it's broadcast memory (EVEX instructions)
// * `segment_prefix`: Segment override or [`Register::None`]
class function TMemoryOperand.With_Base_Displ_Bcst_Seg( ABase: TRegisterType; ADisplacement: Int64; AIsBroadcast : Boolean; ASegmentPrefix : TRegisterType ) : TMemoryOperand;
begin
  result.Base.Register           := ABase;
  result.Index.Register          := None;
  result.Scale                   := 1;
  result.Displacement            := ADisplacement;
  result.displ_size              := 1;
  result.is_broadcast            := AIsBroadcast;
  result.segment_prefix.Register := ASegmentPrefix;
end;

// # Arguments
// * `base`: Base register or [`Register::None`]
// * `index`: Index register or [`Register::None`]
// * `scale`: Index register scale (1, 2, 4, or 8)
// * `displacement`: Memory displacement
// * `displ_size`: 0 (no displ), 1 (16/32/64-bit, but use 2/4/8 if it doesn't fit in a `i8`), 2 (16-bit), 4 (32-bit) or 8 (64-bit)
class function TMemoryOperand.With_Base_Index_Scale_DisplSize( ABase: TRegisterType; AIndex: TRegisterType; AScale: Cardinal; ADisplacement: Int64; ADisplSize : Cardinal ) : TMemoryOperand;
begin
  result.Base.Register           := ABase;
  result.Index.Register          := AIndex;
  result.Scale                   := AScale;
  result.Displacement            := ADisplacement;
  result.displ_size              := ADisplSize;
  result.is_broadcast            := False;
  result.segment_prefix.Register := None;
end;

// # Arguments
// * `base`: Base register or [`Register::None`]
// * `index`: Index register or [`Register::None`]
// * `scale`: Index register scale (1, 2, 4, or 8)
class function TMemoryOperand.With_Base_Index_Scale( ABase: TRegisterType; AIndex: TRegisterType; AScale: Cardinal ) : TMemoryOperand;
begin
  result.Base.Register           := ABase;
  result.Index.Register          := AIndex;
  result.Scale                   := AScale;
  result.Displacement            := 0;
  result.displ_size              := 0;
  result.is_broadcast            := False;
  result.segment_prefix.Register := None;
end;

// # Arguments
// * `base`: Base register or [`Register::None`]
// * `index`: Index register or [`Register::None`]
class function TMemoryOperand.With_Base_Index( ABase: TRegisterType; AIndex: TRegisterType ) : TMemoryOperand;
begin
  result.Base.Register           := ABase;
  result.Index.Register          := AIndex;
  result.Scale                   := 1;
  result.Displacement            := 0;
  result.displ_size              := 0;
  result.is_broadcast            := False;
  result.segment_prefix.Register := None;
end;

// # Arguments
// * `base`: Base register or [`Register::None`]
// * `displacement`: Memory displacement
// * `displ_size`: 0 (no displ), 1 (16/32/64-bit, but use 2/4/8 if it doesn't fit in a `i8`), 2 (16-bit), 4 (32-bit) or 8 (64-bit)
class function TMemoryOperand.With_Base_Displ_Size( ABase: TRegisterType; ADisplacement: Int64; ADisplSize : Cardinal ) : TMemoryOperand;
begin
  result.Base.Register           := ABase;
  result.Index.Register          := None;
  result.Scale                   := 1;
  result.Displacement            := ADisplacement;
  result.displ_size              := ADisplSize;
  result.is_broadcast            := False;
  result.segment_prefix.Register := None;
end;

// # Arguments
// * `index`: Index register or [`Register::None`]
// * `scale`: Index register scale (1, 2, 4, or 8)
// * `displacement`: Memory displacement
// * `displ_size`: 0 (no displ), 1 (16/32/64-bit, but use 2/4/8 if it doesn't fit in a `i8`), 2 (16-bit), 4 (32-bit) or 8 (64-bit)
class function TMemoryOperand.With_Index_Scale_Displ_Size( AIndex: TRegisterType; AScale: Cardinal; ADisplacement: Int64; ADisplSize : Cardinal ) : TMemoryOperand;
begin
  result.Base.Register           := None;
  result.Index.Register          := AIndex;
  result.Scale                   := AScale;
  result.Displacement            := ADisplacement;
  result.displ_size              := ADisplSize;
  result.is_broadcast            := False;
  result.segment_prefix.Register := None;
end;

// # Arguments
// * `base`: Base register or [`Register::None`]
// * `displacement`: Memory displacement
class function TMemoryOperand.With_Base_Displ( ABase: TRegisterType; ADisplacement: Int64 ) : TMemoryOperand;
begin
  result.Base.Register           := ABase;
  result.Index.Register          := None;
  result.Scale                   := 1;
  result.Displacement            := ADisplacement;
  result.displ_size              := 1;
  result.is_broadcast            := False;
  result.segment_prefix.Register := None;
end;

// # Arguments
// * `base`: Base register or [`Register::None`]
class function TMemoryOperand.With_Base( ABase: TRegisterType ) : TMemoryOperand;
begin
  result.Base.Register           := ABase;
  result.Index.Register          := None;
  result.Scale                   := 1;
  result.Displacement            := 0;
  result.displ_size              := 0;
  result.is_broadcast            := False;
  result.segment_prefix.Register := None;
end;

// # Arguments
// * `displacement`: Memory displacement
// * `displ_size`: 2 (16-bit), 4 (32-bit) or 8 (64-bit)
class function TMemoryOperand.With_Displ( ADisplacement: Int64; ADisplSize : Cardinal ) : TMemoryOperand;
begin
  result.Base.Register           := None;
  result.Index.Register          := None;
  result.Scale                   := 1;
  result.Displacement            := ADisplacement;
  result.displ_size              := ADisplSize;
  result.is_broadcast            := False;
  result.segment_prefix.Register := None;
end;

// # Arguments
// * `base`: Base register or [`Register::None`]
// * `index`: Index register or [`Register::None`]
// * `scale`: Index register scale (1, 2, 4, or 8)
// * `displacement`: Memory displacement
// * `displ_size`: 0 (no displ), 1 (16/32/64-bit, but use 2/4/8 if it doesn't fit in a `i8`), 2 (16-bit), 4 (32-bit) or 8 (64-bit)
// * `is_broadcast`: `true` if it's broadcast memory (EVEX instructions)
// * `segment_prefix`: Segment override or [`Register::None`]
constructor TMemoryOperand.From( ABase: TRegisterType; AIndex: TRegisterType; AScale: Cardinal; ADisplacement: Int64; ADisplSize : Cardinal; AIsBroadcast : Boolean; ASegmentPrefix : TRegisterType );
begin
  inherited;

  self.Base.Register           := ABase;
  self.Index.Register          := AIndex;
  self.Scale                   := AScale;
  self.Displacement            := ADisplacement;
  self.displ_size              := ADisplSize;
  self.is_broadcast            := AIsBroadcast;
  self.segment_prefix.Register := ASegmentPrefix;
end;

// # Arguments
// * `base`: Base register or [`Register::None`]
// * `index`: Index register or [`Register::None`]
// * `scale`: Index register scale (1, 2, 4, or 8)
// * `is_broadcast`: `true` if it's broadcast memory (EVEX instructions)
// * `segment_prefix`: Segment override or [`Register::None`]
constructor TMemoryOperand.From_Base_Index_Scale_Bcst_Seg( ABase: TRegisterType; AIndex: TRegisterType; AScale: Cardinal; AIsBroadcast : Boolean; ASegmentPrefix : TRegisterType );
begin
  inherited;

  self.Base.Register           := ABase;
  self.Index.Register          := AIndex;
  self.Scale                   := AScale;
  self.Displacement            := 0;
  self.displ_size              := 0;
  self.is_broadcast            := AIsBroadcast;
  self.segment_prefix.Register := ASegmentPrefix;
end;

// # Arguments
//
// * `base`: Base register or [`Register::None`]
// * `displacement`: Memory displacement
// * `displ_size`: 0 (no displ), 1 (16/32/64-bit, but use 2/4/8 if it doesn't fit in a `i8`), 2 (16-bit), 4 (32-bit) or 8 (64-bit)
// * `is_broadcast`: `true` if it's broadcast memory (EVEX instructions)
// * `segment_prefix`: Segment override or [`Register::None`]
constructor TMemoryOperand.From_Base_Displ_Size_Bcst_Seg( ABase: TRegisterType; ADisplacement: Int64; ADisplSize : Cardinal; AIsBroadcast : Boolean; ASegmentPrefix : TRegisterType );
begin
  inherited;

  self.Base.Register           := ABase;
  self.Index.Register          := None;
  self.Scale                   := 1;
  self.Displacement            := ADisplacement;
  self.displ_size              := ADisplSize;
  self.is_broadcast            := AIsBroadcast;
  self.segment_prefix.Register := ASegmentPrefix;
end;

// # Arguments
// * `index`: Index register or [`Register::None`]
// * `scale`: Index register scale (1, 2, 4, or 8)
// * `displacement`: Memory displacement
// * `displ_size`: 0 (no displ), 1 (16/32/64-bit, but use 2/4/8 if it doesn't fit in a `i8`), 2 (16-bit), 4 (32-bit) or 8 (64-bit)
// * `is_broadcast`: `true` if it's broadcast memory (EVEX instructions)
// * `segment_prefix`: Segment override or [`Register::None`]
constructor TMemoryOperand.From_Index_Scale_Displ_Size_Bcst_Seg( AIndex: TRegisterType; AScale: Cardinal; ADisplacement: Int64; ADisplSize : Cardinal; AIsBroadcast : Boolean; ASegmentPrefix : TRegisterType );
begin
  inherited;

  self.Base.Register           := None;
  self.Index.Register          := AIndex;
  self.Scale                   := AScale;
  self.Displacement            := ADisplacement;
  self.displ_size              := ADisplSize;
  self.is_broadcast            := AIsBroadcast;
  self.segment_prefix.Register := ASegmentPrefix;
end;

// # Arguments
// * `base`: Base register or [`Register::None`]
// * `displacement`: Memory displacement
// * `is_broadcast`: `true` if it's broadcast memory (EVEX instructions)
// * `segment_prefix`: Segment override or [`Register::None`]
constructor TMemoryOperand.From_Base_Displ_Bcst_Seg( ABase: TRegisterType; ADisplacement: Int64; AIsBroadcast : Boolean; ASegmentPrefix : TRegisterType );
begin
  inherited;

  self.Base.Register           := ABase;
  self.Index.Register          := None;
  self.Scale                   := 1;
  self.Displacement            := ADisplacement;
  self.displ_size              := 1;
  self.is_broadcast            := AIsBroadcast;
  self.segment_prefix.Register := ASegmentPrefix;
end;

// # Arguments
// * `base`: Base register or [`Register::None`]
// * `index`: Index register or [`Register::None`]
// * `scale`: Index register scale (1, 2, 4, or 8)
// * `displacement`: Memory displacement
// * `displ_size`: 0 (no displ), 1 (16/32/64-bit, but use 2/4/8 if it doesn't fit in a `i8`), 2 (16-bit), 4 (32-bit) or 8 (64-bit)
constructor TMemoryOperand.From_Base_Index_Scale_DisplSize( ABase: TRegisterType; AIndex: TRegisterType; AScale: Cardinal; ADisplacement: Int64; ADisplSize : Cardinal );
begin
  inherited;

  self.Base.Register           := ABase;
  self.Index.Register          := AIndex;
  self.Scale                   := AScale;
  self.Displacement            := ADisplacement;
  self.displ_size              := ADisplSize;
  self.is_broadcast            := False;
  self.segment_prefix.Register := None;
end;

// # Arguments
// * `base`: Base register or [`Register::None`]
// * `index`: Index register or [`Register::None`]
// * `scale`: Index register scale (1, 2, 4, or 8)
constructor TMemoryOperand.From_Base_Index_Scale( ABase: TRegisterType; AIndex: TRegisterType; AScale: Cardinal );
begin
  inherited;

  self.Base.Register           := ABase;
  self.Index.Register          := AIndex;
  self.Scale                   := AScale;
  self.Displacement            := 0;
  self.displ_size              := 0;
  self.is_broadcast            := False;
  self.segment_prefix.Register := None;
end;

// # Arguments
// * `base`: Base register or [`Register::None`]
// * `index`: Index register or [`Register::None`]
constructor TMemoryOperand.From_Base_Index( ABase: TRegisterType; AIndex: TRegisterType );
begin
  inherited;

  self.Base.Register           := ABase;
  self.Index.Register          := AIndex;
  self.Scale                   := 1;
  self.Displacement            := 0;
  self.displ_size              := 0;
  self.is_broadcast            := False;
  self.segment_prefix.Register := None;
end;

// # Arguments
// * `base`: Base register or [`Register::None`]
// * `displacement`: Memory displacement
// * `displ_size`: 0 (no displ), 1 (16/32/64-bit, but use 2/4/8 if it doesn't fit in a `i8`), 2 (16-bit), 4 (32-bit) or 8 (64-bit)
constructor TMemoryOperand.From_Base_Displ_Size( ABase: TRegisterType; ADisplacement: Int64; ADisplSize : Cardinal );
begin
  inherited;

  self.Base.Register           := ABase;
  self.Index.Register          := None;
  self.Scale                   := 1;
  self.Displacement            := ADisplacement;
  self.displ_size              := ADisplSize;
  self.is_broadcast            := False;
  self.segment_prefix.Register := None;
end;

// # Arguments
// * `index`: Index register or [`Register::None`]
// * `scale`: Index register scale (1, 2, 4, or 8)
// * `displacement`: Memory displacement
// * `displ_size`: 0 (no displ), 1 (16/32/64-bit, but use 2/4/8 if it doesn't fit in a `i8`), 2 (16-bit), 4 (32-bit) or 8 (64-bit)
constructor TMemoryOperand.From_Index_Scale_Displ_Size( AIndex: TRegisterType; AScale: Cardinal; ADisplacement: Int64; ADisplSize : Cardinal );
begin
  inherited;

  self.Base.Register           := None;
  self.Index.Register          := AIndex;
  self.Scale                   := AScale;
  self.Displacement            := ADisplacement;
  self.displ_size              := ADisplSize;
  self.is_broadcast            := False;
  self.segment_prefix.Register := None;
end;

// # Arguments
// * `base`: Base register or [`Register::None`]
// * `displacement`: Memory displacement
constructor TMemoryOperand.From_Base_Displ( ABase: TRegisterType; ADisplacement: Int64 );
begin
  inherited;

  self.Base.Register           := ABase;
  self.Index.Register          := None;
  self.Scale                   := 1;
  self.Displacement            := ADisplacement;
  self.displ_size              := 1;
  self.is_broadcast            := False;
  self.segment_prefix.Register := None;
end;

// # Arguments
// * `base`: Base register or [`Register::None`]
constructor TMemoryOperand.From_Base( ABase: TRegisterType );
begin
  inherited;

  self.Base.Register           := ABase;
  self.Index.Register          := None;
  self.Scale                   := 1;
  self.Displacement            := 0;
  self.displ_size              := 0;
  self.is_broadcast            := False;
  self.segment_prefix.Register := None;
end;

// # Arguments
// * `displacement`: Memory displacement
// * `displ_size`: 2 (16-bit), 4 (32-bit) or 8 (64-bit)
constructor TMemoryOperand.From_Displ( ADisplacement: Int64; ADisplSize : Cardinal );
begin
  inherited;

  self.Base.Register           := None;
  self.Index.Register          := None;
  self.Scale                   := 1;
  self.Displacement            := ADisplacement;
  self.displ_size              := ADisplSize;
  self.is_broadcast            := False;
  self.segment_prefix.Register := None;
end;

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
// MemoryOperand
// # Arguments
// * `base`: Base register or [`Register::None`]
// * `index`: Index register or [`Register::None`]
// * `scale`: Index register scale (1, 2, 4, or 8)
// * `displacement`: Memory displacement
// * `displ_size`: 0 (no displ), 1 (16/32/64-bit, but use 2/4/8 if it doesn't fit in a `i8`), 2 (16-bit), 4 (32-bit) or 8 (64-bit)
// * `is_broadcast`: `true` if it's broadcast memory (EVEX instructions)
// * `segment_prefix`: Segment override or [`Register::None`]
function MemoryOperand_New( Base: TRegisterType; Index: TRegisterType; Scale: Cardinal; Displacement: Int64; DisplSize : Cardinal; IsBroadcast : Boolean; SegmentPrefix : TRegisterType ) : TMemoryOperand;
begin
  result.Base.Register           := Base;
  result.Index.Register          := Index;
  result.Scale                   := Scale;
  result.Displacement            := Displacement;
  result.displ_size              := DisplSize;
  result.is_broadcast            := IsBroadcast;
  result.segment_prefix.Register := SegmentPrefix;
end;

// # Arguments
// * `base`: Base register or [`Register::None`]
// * `index`: Index register or [`Register::None`]
// * `scale`: Index register scale (1, 2, 4, or 8)
// * `is_broadcast`: `true` if it's broadcast memory (EVEX instructions)
// * `segment_prefix`: Segment override or [`Register::None`]
function MemoryOperand_With_Base_Index_Scale_Bcst_Seg( Base: TRegisterType; Index: TRegisterType; Scale: Cardinal; IsBroadcast : Boolean; SegmentPrefix : TRegisterType ) : TMemoryOperand;
begin
  result.Base.Register           := Base;
  result.Index.Register          := Index;
  result.Scale                   := Scale;
  result.Displacement            := 0;
  result.displ_size              := 0;
  result.is_broadcast            := IsBroadcast;
  result.segment_prefix.Register := SegmentPrefix;
end;

// # Arguments
//
// * `base`: Base register or [`Register::None`]
// * `displacement`: Memory displacement
// * `displ_size`: 0 (no displ), 1 (16/32/64-bit, but use 2/4/8 if it doesn't fit in a `i8`), 2 (16-bit), 4 (32-bit) or 8 (64-bit)
// * `is_broadcast`: `true` if it's broadcast memory (EVEX instructions)
// * `segment_prefix`: Segment override or [`Register::None`]
function MemoryOperand_With_Base_Displ_Size_Bcst_Seg( Base: TRegisterType; Displacement: Int64; DisplSize : Cardinal; IsBroadcast : Boolean; SegmentPrefix : TRegisterType ) : TMemoryOperand;
begin
  result.Base.Register           := Base;
  result.Index.Register          := None;
  result.Scale                   := 1;
  result.Displacement            := Displacement;
  result.displ_size              := DisplSize;
  result.is_broadcast            := IsBroadcast;
  result.segment_prefix.Register := SegmentPrefix;
end;

// # Arguments
// * `index`: Index register or [`Register::None`]
// * `scale`: Index register scale (1, 2, 4, or 8)
// * `displacement`: Memory displacement
// * `displ_size`: 0 (no displ), 1 (16/32/64-bit, but use 2/4/8 if it doesn't fit in a `i8`), 2 (16-bit), 4 (32-bit) or 8 (64-bit)
// * `is_broadcast`: `true` if it's broadcast memory (EVEX instructions)
// * `segment_prefix`: Segment override or [`Register::None`]
function MemoryOperand_With_Index_Scale_Displ_Size_Bcst_Seg( Index: TRegisterType; Scale: Cardinal; Displacement: Int64; DisplSize : Cardinal; IsBroadcast : Boolean; SegmentPrefix : TRegisterType ) : TMemoryOperand;
begin
  result.Base.Register           := None;
  result.Index.Register          := Index;
  result.Scale                   := Scale;
  result.Displacement            := Displacement;
  result.displ_size              := DisplSize;
  result.is_broadcast            := IsBroadcast;
  result.segment_prefix.Register := SegmentPrefix;
end;

// # Arguments
// * `base`: Base register or [`Register::None`]
// * `displacement`: Memory displacement
// * `is_broadcast`: `true` if it's broadcast memory (EVEX instructions)
// * `segment_prefix`: Segment override or [`Register::None`]
function MemoryOperand_With_Base_Displ_Bcst_Seg( Base: TRegisterType; Displacement: Int64; IsBroadcast : Boolean; SegmentPrefix : TRegisterType ) : TMemoryOperand;
begin
  result.Base.Register           := Base;
  result.Index.Register          := None;
  result.Scale                   := 1;
  result.Displacement            := Displacement;
  result.displ_size              := 1;
  result.is_broadcast            := IsBroadcast;
  result.segment_prefix.Register := SegmentPrefix;
end;

// # Arguments
// * `base`: Base register or [`Register::None`]
// * `index`: Index register or [`Register::None`]
// * `scale`: Index register scale (1, 2, 4, or 8)
// * `displacement`: Memory displacement
// * `displ_size`: 0 (no displ), 1 (16/32/64-bit, but use 2/4/8 if it doesn't fit in a `i8`), 2 (16-bit), 4 (32-bit) or 8 (64-bit)
function MemoryOperand_With_Base_Index_Scale_DisplSize( Base: TRegisterType; Index: TRegisterType; Scale: Cardinal; Displacement: Int64; DisplSize : Cardinal ) : TMemoryOperand;
begin
  result.Base.Register           := Base;
  result.Index.Register          := Index;
  result.Scale                   := Scale;
  result.Displacement            := Displacement;
  result.displ_size              := DisplSize;
  result.is_broadcast            := False;
  result.segment_prefix.Register := None;
end;

// # Arguments
// * `base`: Base register or [`Register::None`]
// * `index`: Index register or [`Register::None`]
// * `scale`: Index register scale (1, 2, 4, or 8)
function MemoryOperand_With_Base_Index_Scale( Base: TRegisterType; Index: TRegisterType; Scale: Cardinal ) : TMemoryOperand;
begin
  result.Base.Register           := Base;
  result.Index.Register          := Index;
  result.Scale                   := Scale;
  result.Displacement            := 0;
  result.displ_size              := 0;
  result.is_broadcast            := False;
  result.segment_prefix.Register := None;
end;

// # Arguments
// * `base`: Base register or [`Register::None`]
// * `index`: Index register or [`Register::None`]
function MemoryOperand_With_Base_Index( Base: TRegisterType; Index: TRegisterType ) : TMemoryOperand;
begin
  result.Base.Register           := Base;
  result.Index.Register          := Index;
  result.Scale                   := 1;
  result.Displacement            := 0;
  result.displ_size              := 0;
  result.is_broadcast            := False;
  result.segment_prefix.Register := None;
end;

// # Arguments
// * `base`: Base register or [`Register::None`]
// * `displacement`: Memory displacement
// * `displ_size`: 0 (no displ), 1 (16/32/64-bit, but use 2/4/8 if it doesn't fit in a `i8`), 2 (16-bit), 4 (32-bit) or 8 (64-bit)
function MemoryOperand_With_Base_Displ_Size( Base: TRegisterType; Displacement: Int64; DisplSize : Cardinal ) : TMemoryOperand;
begin
  result.Base.Register           := Base;
  result.Index.Register          := None;
  result.Scale                   := 1;
  result.Displacement            := Displacement;
  result.displ_size              := DisplSize;
  result.is_broadcast            := False;
  result.segment_prefix.Register := None;
end;

// # Arguments
// * `index`: Index register or [`Register::None`]
// * `scale`: Index register scale (1, 2, 4, or 8)
// * `displacement`: Memory displacement
// * `displ_size`: 0 (no displ), 1 (16/32/64-bit, but use 2/4/8 if it doesn't fit in a `i8`), 2 (16-bit), 4 (32-bit) or 8 (64-bit)
function MemoryOperand_With_Index_Scale_Displ_Size( Index: TRegisterType; Scale: Cardinal; Displacement: Int64; DisplSize : Cardinal ) : TMemoryOperand;
begin
  result.Base.Register           := None;
  result.Index.Register          := Index;
  result.Scale                   := Scale;
  result.Displacement            := Displacement;
  result.displ_size              := DisplSize;
  result.is_broadcast            := False;
  result.segment_prefix.Register := None;
end;

// # Arguments
// * `base`: Base register or [`Register::None`]
// * `displacement`: Memory displacement
function MemoryOperand_With_Base_Displ( Base: TRegisterType; Displacement: Int64 ) : TMemoryOperand;
begin
  result.Base.Register           := Base;
  result.Index.Register          := None;
  result.Scale                   := 1;
  result.Displacement            := Displacement;
  result.displ_size              := 1;
  result.is_broadcast            := False;
  result.segment_prefix.Register := None;
end;

// # Arguments
// * `base`: Base register or [`Register::None`]
function MemoryOperand_With_Base( Base: TRegisterType ) : TMemoryOperand;
begin
  result.Base.Register           := Base;
  result.Index.Register          := None;
  result.Scale                   := 1;
  result.Displacement            := 0;
  result.displ_size              := 0;
  result.is_broadcast            := False;
  result.segment_prefix.Register := None;
end;

// # Arguments
// * `displacement`: Memory displacement
// * `displ_size`: 2 (16-bit), 4 (32-bit) or 8 (64-bit)
function MemoryOperand_With_Displ( Displacement: Int64; DisplSize : Cardinal ) : TMemoryOperand;
begin
  result.Base.Register           := None;
  result.Index.Register          := None;
  result.Scale                   := 1;
  result.Displacement            := Displacement;
  result.displ_size              := DisplSize;
  result.is_broadcast            := False;
  result.segment_prefix.Register := None;
end;

// GENERATOR-BEGIN: InstrCreateWithImpl
// GENERATOR-END: InstrCreateWithImpl

class function TInstruction.With_Declare_Byte( Bytes : Array of Byte ) : TInstruction;
begin
  case Length( Bytes ) of
    1 : begin
        if NOT Instruction_With_Declare_Byte_1( result, Bytes[ 0 ] ) then
          FillChar( result, SizeOf( result ), 0 );
        end;
    2 : begin
        if NOT Instruction_With_Declare_Byte_2( result, Bytes[ 0 ], Bytes[ 1 ] ) then
          FillChar( result, SizeOf( result ), 0 );
        end;
    3 : begin
        if NOT Instruction_With_Declare_Byte_3( result, Bytes[ 0 ], Bytes[ 1 ], Bytes[ 2 ] ) then
          FillChar( result, SizeOf( result ), 0 );
        end;
    4 : begin
        if NOT Instruction_With_Declare_Byte_4( result, Bytes[ 0 ], Bytes[ 1 ], Bytes[ 2 ], Bytes[ 3 ] ) then
          FillChar( result, SizeOf( result ), 0 );
        end;
    5 : begin
        if NOT Instruction_With_Declare_Byte_5( result, Bytes[ 0 ], Bytes[ 1 ], Bytes[ 2 ], Bytes[ 3 ], Bytes[ 4 ] ) then
          FillChar( result, SizeOf( result ), 0 );
        end;
    6 : begin
        if NOT Instruction_With_Declare_Byte_6( result, Bytes[ 0 ], Bytes[ 1 ], Bytes[ 2 ], Bytes[ 3 ], Bytes[ 4 ], Bytes[ 5 ] ) then
          FillChar( result, SizeOf( result ), 0 );
        end;
    7 : begin
        if NOT Instruction_With_Declare_Byte_7( result, Bytes[ 0 ], Bytes[ 1 ], Bytes[ 2 ], Bytes[ 3 ], Bytes[ 4 ], Bytes[ 5 ], Bytes[ 6 ] ) then
          FillChar( result, SizeOf( result ), 0 );
        end;
    8 : begin
        if NOT Instruction_With_Declare_Byte_8( result, Bytes[ 0 ], Bytes[ 1 ], Bytes[ 2 ], Bytes[ 3 ], Bytes[ 4 ], Bytes[ 5 ], Bytes[ 6 ], Bytes[ 7 ] ) then
          FillChar( result, SizeOf( result ), 0 );
        end;
    9 : begin
        if NOT Instruction_With_Declare_Byte_9( result, Bytes[ 0 ], Bytes[ 1 ], Bytes[ 2 ], Bytes[ 3 ], Bytes[ 4 ], Bytes[ 5 ], Bytes[ 6 ], Bytes[ 7 ], Bytes[ 8 ] ) then
          FillChar( result, SizeOf( result ), 0 );
        end;
   10 : begin
        if NOT Instruction_With_Declare_Byte_10( result, Bytes[ 0 ], Bytes[ 1 ], Bytes[ 2 ], Bytes[ 3 ], Bytes[ 4 ], Bytes[ 5 ], Bytes[ 6 ], Bytes[ 7 ], Bytes[ 8 ], Bytes[ 9 ] ) then
          FillChar( result, SizeOf( result ), 0 );
        end;
   11 : begin
        if NOT Instruction_With_Declare_Byte_11( result, Bytes[ 0 ], Bytes[ 1 ], Bytes[ 2 ], Bytes[ 3 ], Bytes[ 4 ], Bytes[ 5 ], Bytes[ 6 ], Bytes[ 7 ], Bytes[ 8 ], Bytes[ 9 ], Bytes[ 10 ] ) then
          FillChar( result, SizeOf( result ), 0 );
        end;
   12 : begin
        if NOT Instruction_With_Declare_Byte_12( result, Bytes[ 0 ], Bytes[ 1 ], Bytes[ 2 ], Bytes[ 3 ], Bytes[ 4 ], Bytes[ 5 ], Bytes[ 6 ], Bytes[ 7 ], Bytes[ 8 ], Bytes[ 9 ], Bytes[ 10 ], Bytes[ 11 ] ) then
          FillChar( result, SizeOf( result ), 0 );
        end;
   13 : begin
        if NOT Instruction_With_Declare_Byte_13( result, Bytes[ 0 ], Bytes[ 1 ], Bytes[ 2 ], Bytes[ 3 ], Bytes[ 4 ], Bytes[ 5 ], Bytes[ 6 ], Bytes[ 7 ], Bytes[ 8 ], Bytes[ 9 ], Bytes[ 10 ], Bytes[ 11 ], Bytes[ 12 ] ) then
          FillChar( result, SizeOf( result ), 0 );
        end;
   14 : begin
        if NOT Instruction_With_Declare_Byte_14( result, Bytes[ 0 ], Bytes[ 1 ], Bytes[ 2 ], Bytes[ 3 ], Bytes[ 4 ], Bytes[ 5 ], Bytes[ 6 ], Bytes[ 7 ], Bytes[ 8 ], Bytes[ 9 ], Bytes[ 10 ], Bytes[ 11 ], Bytes[ 12 ], Bytes[ 13 ] ) then
          FillChar( result, SizeOf( result ), 0 );
        end;
   15 : begin
        if NOT Instruction_With_Declare_Byte_15( result, Bytes[ 0 ], Bytes[ 1 ], Bytes[ 2 ], Bytes[ 3 ], Bytes[ 4 ], Bytes[ 5 ], Bytes[ 6 ], Bytes[ 7 ], Bytes[ 8 ], Bytes[ 9 ], Bytes[ 10 ], Bytes[ 11 ], Bytes[ 12 ], Bytes[ 13 ], Bytes[ 14 ] ) then
          FillChar( result, SizeOf( result ), 0 );
        end;
   16 : begin
        if NOT Instruction_With_Declare_Byte_16( result, Bytes[ 0 ], Bytes[ 1 ], Bytes[ 2 ], Bytes[ 3 ], Bytes[ 4 ], Bytes[ 5 ], Bytes[ 6 ], Bytes[ 7 ], Bytes[ 8 ], Bytes[ 9 ], Bytes[ 10 ], Bytes[ 11 ], Bytes[ 12 ], Bytes[ 13 ], Bytes[ 14 ], Bytes[ 14 ] ) then
          FillChar( result, SizeOf( result ), 0 );
        end;
  else
    FillChar( result, SizeOf( result ), 0 );
  end;
end;

class function TInstruction.With_Declare_Byte( Bytes : PByte; Count : Byte ) : TInstruction;
type
  TByteArray = Array [ 0..15 ] of Byte;
  PByteArray = ^TByteArray;
var
  ByteArray : PByteArray absolute Bytes;
begin
  case Count of
    1 : begin
        if NOT Instruction_With_Declare_Byte_1( result, ByteArray^[ 0 ] ) then
          FillChar( result, SizeOf( result ), 0 );
        end;
    2 : begin
        if NOT Instruction_With_Declare_Byte_2( result, ByteArray^[ 0 ], ByteArray^[ 1 ] ) then
          FillChar( result, SizeOf( result ), 0 );
        end;
    3 : begin
        if NOT Instruction_With_Declare_Byte_3( result, ByteArray^[ 0 ], ByteArray^[ 1 ], ByteArray^[ 2 ] ) then
          FillChar( result, SizeOf( result ), 0 );
        end;
    4 : begin
        if NOT Instruction_With_Declare_Byte_4( result, ByteArray^[ 0 ], ByteArray^[ 1 ], ByteArray^[ 2 ], ByteArray^[ 3 ] ) then
          FillChar( result, SizeOf( result ), 0 );
        end;
    5 : begin
        if NOT Instruction_With_Declare_Byte_5( result, ByteArray^[ 0 ], ByteArray^[ 1 ], ByteArray^[ 2 ], ByteArray^[ 3 ], ByteArray^[ 4 ] ) then
          FillChar( result, SizeOf( result ), 0 );
        end;
    6 : begin
        if NOT Instruction_With_Declare_Byte_6( result, ByteArray^[ 0 ], ByteArray^[ 1 ], ByteArray^[ 2 ], ByteArray^[ 3 ], ByteArray^[ 4 ], ByteArray^[ 5 ] ) then
          FillChar( result, SizeOf( result ), 0 );
        end;
    7 : begin
        if NOT Instruction_With_Declare_Byte_7( result, ByteArray^[ 0 ], ByteArray^[ 1 ], ByteArray^[ 2 ], ByteArray^[ 3 ], ByteArray^[ 4 ], ByteArray^[ 5 ], ByteArray^[ 6 ] ) then
          FillChar( result, SizeOf( result ), 0 );
        end;
    8 : begin
        if NOT Instruction_With_Declare_Byte_8( result, ByteArray^[ 0 ], ByteArray^[ 1 ], ByteArray^[ 2 ], ByteArray^[ 3 ], ByteArray^[ 4 ], ByteArray^[ 5 ], ByteArray^[ 6 ], ByteArray^[ 7 ] ) then
          FillChar( result, SizeOf( result ), 0 );
        end;
    9 : begin
        if NOT Instruction_With_Declare_Byte_9( result, ByteArray^[ 0 ], ByteArray^[ 1 ], ByteArray^[ 2 ], ByteArray^[ 3 ], ByteArray^[ 4 ], ByteArray^[ 5 ], ByteArray^[ 6 ], ByteArray^[ 7 ], ByteArray^[ 8 ] ) then
          FillChar( result, SizeOf( result ), 0 );
        end;
   10 : begin
        if NOT Instruction_With_Declare_Byte_10( result, ByteArray^[ 0 ], ByteArray^[ 1 ], ByteArray^[ 2 ], ByteArray^[ 3 ], ByteArray^[ 4 ], ByteArray^[ 5 ], ByteArray^[ 6 ], ByteArray^[ 7 ], ByteArray^[ 8 ], ByteArray^[ 9 ] ) then
          FillChar( result, SizeOf( result ), 0 );
        end;
   11 : begin
        if NOT Instruction_With_Declare_Byte_11( result, ByteArray^[ 0 ], ByteArray^[ 1 ], ByteArray^[ 2 ], ByteArray^[ 3 ], ByteArray^[ 4 ], ByteArray^[ 5 ], ByteArray^[ 6 ], ByteArray^[ 7 ], ByteArray^[ 8 ], ByteArray^[ 9 ], ByteArray^[ 10 ] ) then
          FillChar( result, SizeOf( result ), 0 );
        end;
   12 : begin
        if NOT Instruction_With_Declare_Byte_12( result, ByteArray^[ 0 ], ByteArray^[ 1 ], ByteArray^[ 2 ], ByteArray^[ 3 ], ByteArray^[ 4 ], ByteArray^[ 5 ], ByteArray^[ 6 ], ByteArray^[ 7 ], ByteArray^[ 8 ], ByteArray^[ 9 ], ByteArray^[ 10 ], ByteArray^[ 11 ] ) then
          FillChar( result, SizeOf( result ), 0 );
        end;
   13 : begin
        if NOT Instruction_With_Declare_Byte_13( result, ByteArray^[ 0 ], ByteArray^[ 1 ], ByteArray^[ 2 ], ByteArray^[ 3 ], ByteArray^[ 4 ], ByteArray^[ 5 ], ByteArray^[ 6 ], ByteArray^[ 7 ], ByteArray^[ 8 ], ByteArray^[ 9 ], ByteArray^[ 10 ], ByteArray^[ 11 ], ByteArray^[ 12 ] ) then
          FillChar( result, SizeOf( result ), 0 );
        end;
   14 : begin
        if NOT Instruction_With_Declare_Byte_14( result, ByteArray^[ 0 ], ByteArray^[ 1 ], ByteArray^[ 2 ], ByteArray^[ 3 ], ByteArray^[ 4 ], ByteArray^[ 5 ], ByteArray^[ 6 ], ByteArray^[ 7 ], ByteArray^[ 8 ], ByteArray^[ 9 ], ByteArray^[ 10 ], ByteArray^[ 11 ], ByteArray^[ 12 ], ByteArray^[ 13 ] ) then
          FillChar( result, SizeOf( result ), 0 );
        end;
   15 : begin
        if NOT Instruction_With_Declare_Byte_15( result, ByteArray^[ 0 ], ByteArray^[ 1 ], ByteArray^[ 2 ], ByteArray^[ 3 ], ByteArray^[ 4 ], ByteArray^[ 5 ], ByteArray^[ 6 ], ByteArray^[ 7 ], ByteArray^[ 8 ], ByteArray^[ 9 ], ByteArray^[ 10 ], ByteArray^[ 11 ], ByteArray^[ 12 ], ByteArray^[ 13 ], ByteArray^[ 14 ] ) then
          FillChar( result, SizeOf( result ), 0 );
        end;
   16 : begin
        if NOT Instruction_With_Declare_Byte_16( result, ByteArray^[ 0 ], ByteArray^[ 1 ], ByteArray^[ 2 ], ByteArray^[ 3 ], ByteArray^[ 4 ], ByteArray^[ 5 ], ByteArray^[ 6 ], ByteArray^[ 7 ], ByteArray^[ 8 ], ByteArray^[ 9 ], ByteArray^[ 10 ], ByteArray^[ 11 ], ByteArray^[ 12 ], ByteArray^[ 13 ], ByteArray^[ 14 ], ByteArray^[ 14 ] ) then
          FillChar( result, SizeOf( result ), 0 );
        end;
  else
    FillChar( result, SizeOf( result ), 0 );
  end;
end;

class function TInstruction.With_Declare_Word( Words : Array of Word ) : TInstruction;
begin
  case Length( Words ) of
    1 : begin
        if NOT Instruction_With_Declare_Word_1( result, Words[ 0 ] ) then
          FillChar( result, SizeOf( result ), 0 );
        end;
    2 : begin
        if NOT Instruction_With_Declare_Word_2( result, Words[ 0 ], Words[ 1 ] ) then
          FillChar( result, SizeOf( result ), 0 );
        end;
    3 : begin
        if NOT Instruction_With_Declare_Word_3( result, Words[ 0 ], Words[ 1 ], Words[ 2 ] ) then
          FillChar( result, SizeOf( result ), 0 );
        end;
    4 : begin
        if NOT Instruction_With_Declare_Word_4( result, Words[ 0 ], Words[ 1 ], Words[ 2 ], Words[ 3 ] ) then
          FillChar( result, SizeOf( result ), 0 );
        end;
    5 : begin
        if NOT Instruction_With_Declare_Word_5( result, Words[ 0 ], Words[ 1 ], Words[ 2 ], Words[ 3 ], Words[ 4 ] ) then
          FillChar( result, SizeOf( result ), 0 );
        end;
    6 : begin
        if NOT Instruction_With_Declare_Word_6( result, Words[ 0 ], Words[ 1 ], Words[ 2 ], Words[ 3 ], Words[ 4 ], Words[ 5 ] ) then
          FillChar( result, SizeOf( result ), 0 );
        end;
    7 : begin
        if NOT Instruction_With_Declare_Word_7( result, Words[ 0 ], Words[ 1 ], Words[ 2 ], Words[ 3 ], Words[ 4 ], Words[ 5 ], Words[ 6 ] ) then
          FillChar( result, SizeOf( result ), 0 );
        end;
    8 : begin
        if NOT Instruction_With_Declare_Word_8( result, Words[ 0 ], Words[ 1 ], Words[ 2 ], Words[ 3 ], Words[ 4 ], Words[ 5 ], Words[ 6 ], Words[ 7 ] ) then
          FillChar( result, SizeOf( result ), 0 );
        end;
  else
    FillChar( result, SizeOf( result ), 0 );
  end;
end;

class function TInstruction.With_Declare_Word( Words : PWord; Count : Byte ) : TInstruction;
type
  TWordArray = Array [ 0..7 ] of Word;
  PWordArray = ^TWordArray;
var
  WordArray : PWordArray absolute Words;
begin
  case Count of
    1 : begin
        if NOT Instruction_With_Declare_Word_1( result, WordArray^[ 0 ] ) then
          FillChar( result, SizeOf( result ), 0 );
        end;
    2 : begin
        if NOT Instruction_With_Declare_Word_2( result, WordArray^[ 0 ], WordArray^[ 1 ] ) then
          FillChar( result, SizeOf( result ), 0 );
        end;
    3 : begin
        if NOT Instruction_With_Declare_Word_3( result, WordArray^[ 0 ], WordArray^[ 1 ], WordArray^[ 2 ] ) then
          FillChar( result, SizeOf( result ), 0 );
        end;
    4 : begin
        if NOT Instruction_With_Declare_Word_4( result, WordArray^[ 0 ], WordArray^[ 1 ], WordArray^[ 2 ], WordArray^[ 3 ] ) then
          FillChar( result, SizeOf( result ), 0 );
        end;
    5 : begin
        if NOT Instruction_With_Declare_Word_5( result, WordArray^[ 0 ], WordArray^[ 1 ], WordArray^[ 2 ], WordArray^[ 3 ], WordArray^[ 4 ] ) then
          FillChar( result, SizeOf( result ), 0 );
        end;
    6 : begin
        if NOT Instruction_With_Declare_Word_6( result, WordArray^[ 0 ], WordArray^[ 1 ], WordArray^[ 2 ], WordArray^[ 3 ], WordArray^[ 4 ], WordArray^[ 5 ] ) then
          FillChar( result, SizeOf( result ), 0 );
        end;
    7 : begin
        if NOT Instruction_With_Declare_Word_7( result, WordArray^[ 0 ], WordArray^[ 1 ], WordArray^[ 2 ], WordArray^[ 3 ], WordArray^[ 4 ], WordArray^[ 5 ], WordArray^[ 6 ] ) then
          FillChar( result, SizeOf( result ), 0 );
        end;
    8 : begin
        if NOT Instruction_With_Declare_Word_8( result, WordArray^[ 0 ], WordArray^[ 1 ], WordArray^[ 2 ], WordArray^[ 3 ], WordArray^[ 4 ], WordArray^[ 5 ], WordArray^[ 6 ], WordArray^[ 7 ] ) then
          FillChar( result, SizeOf( result ), 0 );
        end;
  else
    FillChar( result, SizeOf( result ), 0 );
  end;
end;

class function TInstruction.With_Declare_DWord( DWords : Array of Cardinal ) : TInstruction;
begin
  case Length( DWords ) of
    1 : begin
        if NOT Instruction_With_Declare_DWord_1( result, DWords[ 0 ] ) then
          FillChar( result, SizeOf( result ), 0 );
        end;
    2 : begin
        if NOT Instruction_With_Declare_DWord_2( result, DWords[ 0 ], DWords[ 1 ] ) then
          FillChar( result, SizeOf( result ), 0 );
        end;
    3 : begin
        if NOT Instruction_With_Declare_DWord_3( result, DWords[ 0 ], DWords[ 1 ], DWords[ 2 ] ) then
          FillChar( result, SizeOf( result ), 0 );
        end;
    4 : begin
        if NOT Instruction_With_Declare_DWord_4( result, DWords[ 0 ], DWords[ 1 ], DWords[ 2 ], DWords[ 3 ] ) then
          FillChar( result, SizeOf( result ), 0 );
        end;
  else
    FillChar( result, SizeOf( result ), 0 );
  end;
end;

class function TInstruction.With_Declare_DWord( DWords : PCardinal; Count : Byte ) : TInstruction;
type
  TDWordArray = Array [ 0..3 ] of Cardinal;
  PDWordArray = ^TDWordArray;
var
  DWordArray : PDWordArray absolute DWords;
begin
  case Count of
    1 : begin
        if NOT Instruction_With_Declare_DWord_1( result, DWordArray^[ 0 ] ) then
          FillChar( result, SizeOf( result ), 0 );
        end;
    2 : begin
        if NOT Instruction_With_Declare_DWord_2( result, DWordArray^[ 0 ], DWordArray^[ 1 ] ) then
          FillChar( result, SizeOf( result ), 0 );
        end;
    3 : begin
        if NOT Instruction_With_Declare_DWord_3( result, DWordArray^[ 0 ], DWordArray^[ 1 ], DWordArray^[ 2 ] ) then
          FillChar( result, SizeOf( result ), 0 );
        end;
    4 : begin
        if NOT Instruction_With_Declare_DWord_4( result, DWordArray^[ 0 ], DWordArray^[ 1 ], DWordArray^[ 2 ], DWordArray^[ 3 ] ) then
          FillChar( result, SizeOf( result ), 0 );
        end;
  else
    FillChar( result, SizeOf( result ), 0 );
  end;
end;

class function TInstruction.With_Declare_QWord( QWords : Array of UInt64 ) : TInstruction;
begin
  case Length( QWords ) of
    1 : begin
        if NOT Instruction_With_Declare_QWord_1( result, QWords[ 0 ] ) then
          FillChar( result, SizeOf( result ), 0 );
        end;
    2 : begin
        if NOT Instruction_With_Declare_QWord_2( result, QWords[ 0 ], QWords[ 1 ] ) then
          FillChar( result, SizeOf( result ), 0 );
        end;
  else
    FillChar( result, SizeOf( result ), 0 );
  end;
end;

class function TInstruction.With_Declare_QWord( QWords : PUInt64; Count : Byte ) : TInstruction;
type
  TQWordArray = Array [ 0..1 ] of UInt64;
  PQWordArray = ^TQWordArray;
var
  QWordArray : PQWordArray absolute QWords;
begin
  case Count of
    1 : begin
        if NOT Instruction_With_Declare_QWord_1( result, QWordArray^[ 0 ] ) then
          FillChar( result, SizeOf( result ), 0 );
        end;
    2 : begin
        if NOT Instruction_With_Declare_QWord_2( result, QWordArray^[ 0 ], QWordArray^[ 1 ] ) then
          FillChar( result, SizeOf( result ), 0 );
        end;
  else
    FillChar( result, SizeOf( result ), 0 );
  end;
end;


// GENERATOR-BEGIN: InstrCreateFromImpl
// GENERATOR-END: InstrCreateFromImpl

constructor TInstruction.From_Declare_Byte( Bytes : Array of Byte );
begin
  case Length( Bytes ) of
    1 : begin
        if NOT Instruction_With_Declare_Byte_1( self, Bytes[ 0 ] ) then
          FillChar( self, SizeOf( self ), 0 );
        end;
    2 : begin
        if NOT Instruction_With_Declare_Byte_2( self, Bytes[ 0 ], Bytes[ 1 ] ) then
          FillChar( self, SizeOf( self ), 0 );
        end;
    3 : begin
        if NOT Instruction_With_Declare_Byte_3( self, Bytes[ 0 ], Bytes[ 1 ], Bytes[ 2 ] ) then
          FillChar( self, SizeOf( self ), 0 );
        end;
    4 : begin
        if NOT Instruction_With_Declare_Byte_4( self, Bytes[ 0 ], Bytes[ 1 ], Bytes[ 2 ], Bytes[ 3 ] ) then
          FillChar( self, SizeOf( self ), 0 );
        end;
    5 : begin
        if NOT Instruction_With_Declare_Byte_5( self, Bytes[ 0 ], Bytes[ 1 ], Bytes[ 2 ], Bytes[ 3 ], Bytes[ 4 ] ) then
          FillChar( self, SizeOf( self ), 0 );
        end;
    6 : begin
        if NOT Instruction_With_Declare_Byte_6( self, Bytes[ 0 ], Bytes[ 1 ], Bytes[ 2 ], Bytes[ 3 ], Bytes[ 4 ], Bytes[ 5 ] ) then
          FillChar( self, SizeOf( self ), 0 );
        end;
    7 : begin
        if NOT Instruction_With_Declare_Byte_7( self, Bytes[ 0 ], Bytes[ 1 ], Bytes[ 2 ], Bytes[ 3 ], Bytes[ 4 ], Bytes[ 5 ], Bytes[ 6 ] ) then
          FillChar( self, SizeOf( self ), 0 );
        end;
    8 : begin
        if NOT Instruction_With_Declare_Byte_8( self, Bytes[ 0 ], Bytes[ 1 ], Bytes[ 2 ], Bytes[ 3 ], Bytes[ 4 ], Bytes[ 5 ], Bytes[ 6 ], Bytes[ 7 ] ) then
          FillChar( self, SizeOf( self ), 0 );
        end;
    9 : begin
        if NOT Instruction_With_Declare_Byte_9( self, Bytes[ 0 ], Bytes[ 1 ], Bytes[ 2 ], Bytes[ 3 ], Bytes[ 4 ], Bytes[ 5 ], Bytes[ 6 ], Bytes[ 7 ], Bytes[ 8 ] ) then
          FillChar( self, SizeOf( self ), 0 );
        end;
   10 : begin
        if NOT Instruction_With_Declare_Byte_10( self, Bytes[ 0 ], Bytes[ 1 ], Bytes[ 2 ], Bytes[ 3 ], Bytes[ 4 ], Bytes[ 5 ], Bytes[ 6 ], Bytes[ 7 ], Bytes[ 8 ], Bytes[ 9 ] ) then
          FillChar( self, SizeOf( self ), 0 );
        end;
   11 : begin
        if NOT Instruction_With_Declare_Byte_11( self, Bytes[ 0 ], Bytes[ 1 ], Bytes[ 2 ], Bytes[ 3 ], Bytes[ 4 ], Bytes[ 5 ], Bytes[ 6 ], Bytes[ 7 ], Bytes[ 8 ], Bytes[ 9 ], Bytes[ 10 ] ) then
          FillChar( self, SizeOf( self ), 0 );
        end;
   12 : begin
        if NOT Instruction_With_Declare_Byte_12( self, Bytes[ 0 ], Bytes[ 1 ], Bytes[ 2 ], Bytes[ 3 ], Bytes[ 4 ], Bytes[ 5 ], Bytes[ 6 ], Bytes[ 7 ], Bytes[ 8 ], Bytes[ 9 ], Bytes[ 10 ], Bytes[ 11 ] ) then
          FillChar( self, SizeOf( self ), 0 );
        end;
   13 : begin
        if NOT Instruction_With_Declare_Byte_13( self, Bytes[ 0 ], Bytes[ 1 ], Bytes[ 2 ], Bytes[ 3 ], Bytes[ 4 ], Bytes[ 5 ], Bytes[ 6 ], Bytes[ 7 ], Bytes[ 8 ], Bytes[ 9 ], Bytes[ 10 ], Bytes[ 11 ], Bytes[ 12 ] ) then
          FillChar( self, SizeOf( self ), 0 );
        end;
   14 : begin
        if NOT Instruction_With_Declare_Byte_14( self, Bytes[ 0 ], Bytes[ 1 ], Bytes[ 2 ], Bytes[ 3 ], Bytes[ 4 ], Bytes[ 5 ], Bytes[ 6 ], Bytes[ 7 ], Bytes[ 8 ], Bytes[ 9 ], Bytes[ 10 ], Bytes[ 11 ], Bytes[ 12 ], Bytes[ 13 ] ) then
          FillChar( self, SizeOf( self ), 0 );
        end;
   15 : begin
        if NOT Instruction_With_Declare_Byte_15( self, Bytes[ 0 ], Bytes[ 1 ], Bytes[ 2 ], Bytes[ 3 ], Bytes[ 4 ], Bytes[ 5 ], Bytes[ 6 ], Bytes[ 7 ], Bytes[ 8 ], Bytes[ 9 ], Bytes[ 10 ], Bytes[ 11 ], Bytes[ 12 ], Bytes[ 13 ], Bytes[ 14 ] ) then
          FillChar( self, SizeOf( self ), 0 );
        end;
   16 : begin
        if NOT Instruction_With_Declare_Byte_16( self, Bytes[ 0 ], Bytes[ 1 ], Bytes[ 2 ], Bytes[ 3 ], Bytes[ 4 ], Bytes[ 5 ], Bytes[ 6 ], Bytes[ 7 ], Bytes[ 8 ], Bytes[ 9 ], Bytes[ 10 ], Bytes[ 11 ], Bytes[ 12 ], Bytes[ 13 ], Bytes[ 14 ], Bytes[ 14 ] ) then
          FillChar( self, SizeOf( self ), 0 );
        end;
  else
    FillChar( self, SizeOf( self ), 0 );
  end;
end;

constructor TInstruction.From_Declare_Byte( Bytes : PByte; Count : Byte );
type
  TByteArray = Array [ 0..15 ] of Byte;
  PByteArray = ^TByteArray;
var
  ByteArray : PByteArray absolute Bytes;
begin
  case Count of
    1 : begin
        if NOT Instruction_With_Declare_Byte_1( self, ByteArray^[ 0 ] ) then
          FillChar( self, SizeOf( self ), 0 );
        end;
    2 : begin
        if NOT Instruction_With_Declare_Byte_2( self, ByteArray^[ 0 ], ByteArray^[ 1 ] ) then
          FillChar( self, SizeOf( self ), 0 );
        end;
    3 : begin
        if NOT Instruction_With_Declare_Byte_3( self, ByteArray^[ 0 ], ByteArray^[ 1 ], ByteArray^[ 2 ] ) then
          FillChar( self, SizeOf( self ), 0 );
        end;
    4 : begin
        if NOT Instruction_With_Declare_Byte_4( self, ByteArray^[ 0 ], ByteArray^[ 1 ], ByteArray^[ 2 ], ByteArray^[ 3 ] ) then
          FillChar( self, SizeOf( self ), 0 );
        end;
    5 : begin
        if NOT Instruction_With_Declare_Byte_5( self, ByteArray^[ 0 ], ByteArray^[ 1 ], ByteArray^[ 2 ], ByteArray^[ 3 ], ByteArray^[ 4 ] ) then
          FillChar( self, SizeOf( self ), 0 );
        end;
    6 : begin
        if NOT Instruction_With_Declare_Byte_6( self, ByteArray^[ 0 ], ByteArray^[ 1 ], ByteArray^[ 2 ], ByteArray^[ 3 ], ByteArray^[ 4 ], ByteArray^[ 5 ] ) then
          FillChar( self, SizeOf( self ), 0 );
        end;
    7 : begin
        if NOT Instruction_With_Declare_Byte_7( self, ByteArray^[ 0 ], ByteArray^[ 1 ], ByteArray^[ 2 ], ByteArray^[ 3 ], ByteArray^[ 4 ], ByteArray^[ 5 ], ByteArray^[ 6 ] ) then
          FillChar( self, SizeOf( self ), 0 );
        end;
    8 : begin
        if NOT Instruction_With_Declare_Byte_8( self, ByteArray^[ 0 ], ByteArray^[ 1 ], ByteArray^[ 2 ], ByteArray^[ 3 ], ByteArray^[ 4 ], ByteArray^[ 5 ], ByteArray^[ 6 ], ByteArray^[ 7 ] ) then
          FillChar( self, SizeOf( self ), 0 );
        end;
    9 : begin
        if NOT Instruction_With_Declare_Byte_9( self, ByteArray^[ 0 ], ByteArray^[ 1 ], ByteArray^[ 2 ], ByteArray^[ 3 ], ByteArray^[ 4 ], ByteArray^[ 5 ], ByteArray^[ 6 ], ByteArray^[ 7 ], ByteArray^[ 8 ] ) then
          FillChar( self, SizeOf( self ), 0 );
        end;
   10 : begin
        if NOT Instruction_With_Declare_Byte_10( self, ByteArray^[ 0 ], ByteArray^[ 1 ], ByteArray^[ 2 ], ByteArray^[ 3 ], ByteArray^[ 4 ], ByteArray^[ 5 ], ByteArray^[ 6 ], ByteArray^[ 7 ], ByteArray^[ 8 ], ByteArray^[ 9 ] ) then
          FillChar( self, SizeOf( self ), 0 );
        end;
   11 : begin
        if NOT Instruction_With_Declare_Byte_11( self, ByteArray^[ 0 ], ByteArray^[ 1 ], ByteArray^[ 2 ], ByteArray^[ 3 ], ByteArray^[ 4 ], ByteArray^[ 5 ], ByteArray^[ 6 ], ByteArray^[ 7 ], ByteArray^[ 8 ], ByteArray^[ 9 ], ByteArray^[ 10 ] ) then
          FillChar( self, SizeOf( self ), 0 );
        end;
   12 : begin
        if NOT Instruction_With_Declare_Byte_12( self, ByteArray^[ 0 ], ByteArray^[ 1 ], ByteArray^[ 2 ], ByteArray^[ 3 ], ByteArray^[ 4 ], ByteArray^[ 5 ], ByteArray^[ 6 ], ByteArray^[ 7 ], ByteArray^[ 8 ], ByteArray^[ 9 ], ByteArray^[ 10 ], ByteArray^[ 11 ] ) then
          FillChar( self, SizeOf( self ), 0 );
        end;
   13 : begin
        if NOT Instruction_With_Declare_Byte_13( self, ByteArray^[ 0 ], ByteArray^[ 1 ], ByteArray^[ 2 ], ByteArray^[ 3 ], ByteArray^[ 4 ], ByteArray^[ 5 ], ByteArray^[ 6 ], ByteArray^[ 7 ], ByteArray^[ 8 ], ByteArray^[ 9 ], ByteArray^[ 10 ], ByteArray^[ 11 ], ByteArray^[ 12 ] ) then
          FillChar( self, SizeOf( self ), 0 );
        end;
   14 : begin
        if NOT Instruction_With_Declare_Byte_14( self, ByteArray^[ 0 ], ByteArray^[ 1 ], ByteArray^[ 2 ], ByteArray^[ 3 ], ByteArray^[ 4 ], ByteArray^[ 5 ], ByteArray^[ 6 ], ByteArray^[ 7 ], ByteArray^[ 8 ], ByteArray^[ 9 ], ByteArray^[ 10 ], ByteArray^[ 11 ], ByteArray^[ 12 ], ByteArray^[ 13 ] ) then
          FillChar( self, SizeOf( self ), 0 );
        end;
   15 : begin
        if NOT Instruction_With_Declare_Byte_15( self, ByteArray^[ 0 ], ByteArray^[ 1 ], ByteArray^[ 2 ], ByteArray^[ 3 ], ByteArray^[ 4 ], ByteArray^[ 5 ], ByteArray^[ 6 ], ByteArray^[ 7 ], ByteArray^[ 8 ], ByteArray^[ 9 ], ByteArray^[ 10 ], ByteArray^[ 11 ], ByteArray^[ 12 ], ByteArray^[ 13 ], ByteArray^[ 14 ] ) then
          FillChar( self, SizeOf( self ), 0 );
        end;
   16 : begin
        if NOT Instruction_With_Declare_Byte_16( self, ByteArray^[ 0 ], ByteArray^[ 1 ], ByteArray^[ 2 ], ByteArray^[ 3 ], ByteArray^[ 4 ], ByteArray^[ 5 ], ByteArray^[ 6 ], ByteArray^[ 7 ], ByteArray^[ 8 ], ByteArray^[ 9 ], ByteArray^[ 10 ], ByteArray^[ 11 ], ByteArray^[ 12 ], ByteArray^[ 13 ], ByteArray^[ 14 ], ByteArray^[ 14 ] ) then
          FillChar( self, SizeOf( self ), 0 );
        end;
  else
    FillChar( self, SizeOf( self ), 0 );
  end;
end;

constructor TInstruction.From_Declare_Word( Words : Array of Word );
begin
  case Length( Words ) of
    1 : begin
        if NOT Instruction_With_Declare_Word_1( self, Words[ 0 ] ) then
          FillChar( self, SizeOf( self ), 0 );
        end;
    2 : begin
        if NOT Instruction_With_Declare_Word_2( self, Words[ 0 ], Words[ 1 ] ) then
          FillChar( self, SizeOf( self ), 0 );
        end;
    3 : begin
        if NOT Instruction_With_Declare_Word_3( self, Words[ 0 ], Words[ 1 ], Words[ 2 ] ) then
          FillChar( self, SizeOf( self ), 0 );
        end;
    4 : begin
        if NOT Instruction_With_Declare_Word_4( self, Words[ 0 ], Words[ 1 ], Words[ 2 ], Words[ 3 ] ) then
          FillChar( self, SizeOf( self ), 0 );
        end;
    5 : begin
        if NOT Instruction_With_Declare_Word_5( self, Words[ 0 ], Words[ 1 ], Words[ 2 ], Words[ 3 ], Words[ 4 ] ) then
          FillChar( self, SizeOf( self ), 0 );
        end;
    6 : begin
        if NOT Instruction_With_Declare_Word_6( self, Words[ 0 ], Words[ 1 ], Words[ 2 ], Words[ 3 ], Words[ 4 ], Words[ 5 ] ) then
          FillChar( self, SizeOf( self ), 0 );
        end;
    7 : begin
        if NOT Instruction_With_Declare_Word_7( self, Words[ 0 ], Words[ 1 ], Words[ 2 ], Words[ 3 ], Words[ 4 ], Words[ 5 ], Words[ 6 ] ) then
          FillChar( self, SizeOf( self ), 0 );
        end;
    8 : begin
        if NOT Instruction_With_Declare_Word_8( self, Words[ 0 ], Words[ 1 ], Words[ 2 ], Words[ 3 ], Words[ 4 ], Words[ 5 ], Words[ 6 ], Words[ 7 ] ) then
          FillChar( self, SizeOf( self ), 0 );
        end;
  else
    FillChar( self, SizeOf( self ), 0 );
  end;
end;

constructor TInstruction.From_Declare_Word( Words : PWord; Count : Byte );
type
  TWordArray = Array [ 0..7 ] of Word;
  PWordArray = ^TWordArray;
var
  WordArray : PWordArray absolute Words;
begin
  case Count of
    1 : begin
        if NOT Instruction_With_Declare_Word_1( self, WordArray^[ 0 ] ) then
          FillChar( self, SizeOf( self ), 0 );
        end;
    2 : begin
        if NOT Instruction_With_Declare_Word_2( self, WordArray^[ 0 ], WordArray^[ 1 ] ) then
          FillChar( self, SizeOf( self ), 0 );
        end;
    3 : begin
        if NOT Instruction_With_Declare_Word_3( self, WordArray^[ 0 ], WordArray^[ 1 ], WordArray^[ 2 ] ) then
          FillChar( self, SizeOf( self ), 0 );
        end;
    4 : begin
        if NOT Instruction_With_Declare_Word_4( self, WordArray^[ 0 ], WordArray^[ 1 ], WordArray^[ 2 ], WordArray^[ 3 ] ) then
          FillChar( self, SizeOf( self ), 0 );
        end;
    5 : begin
        if NOT Instruction_With_Declare_Word_5( self, WordArray^[ 0 ], WordArray^[ 1 ], WordArray^[ 2 ], WordArray^[ 3 ], WordArray^[ 4 ] ) then
          FillChar( self, SizeOf( self ), 0 );
        end;
    6 : begin
        if NOT Instruction_With_Declare_Word_6( self, WordArray^[ 0 ], WordArray^[ 1 ], WordArray^[ 2 ], WordArray^[ 3 ], WordArray^[ 4 ], WordArray^[ 5 ] ) then
          FillChar( self, SizeOf( self ), 0 );
        end;
    7 : begin
        if NOT Instruction_With_Declare_Word_7( self, WordArray^[ 0 ], WordArray^[ 1 ], WordArray^[ 2 ], WordArray^[ 3 ], WordArray^[ 4 ], WordArray^[ 5 ], WordArray^[ 6 ] ) then
          FillChar( self, SizeOf( self ), 0 );
        end;
    8 : begin
        if NOT Instruction_With_Declare_Word_8( self, WordArray^[ 0 ], WordArray^[ 1 ], WordArray^[ 2 ], WordArray^[ 3 ], WordArray^[ 4 ], WordArray^[ 5 ], WordArray^[ 6 ], WordArray^[ 7 ] ) then
          FillChar( self, SizeOf( self ), 0 );
        end;
  else
    FillChar( self, SizeOf( self ), 0 );
  end;
end;

constructor TInstruction.From_Declare_DWord( DWords : Array of Cardinal );
begin
  case Length( DWords ) of
    1 : begin
        if NOT Instruction_With_Declare_DWord_1( self, DWords[ 0 ] ) then
          FillChar( self, SizeOf( self ), 0 );
        end;
    2 : begin
        if NOT Instruction_With_Declare_DWord_2( self, DWords[ 0 ], DWords[ 1 ] ) then
          FillChar( self, SizeOf( self ), 0 );
        end;
    3 : begin
        if NOT Instruction_With_Declare_DWord_3( self, DWords[ 0 ], DWords[ 1 ], DWords[ 2 ] ) then
          FillChar( self, SizeOf( self ), 0 );
        end;
    4 : begin
        if NOT Instruction_With_Declare_DWord_4( self, DWords[ 0 ], DWords[ 1 ], DWords[ 2 ], DWords[ 3 ] ) then
          FillChar( self, SizeOf( self ), 0 );
        end;
  else
    FillChar( self, SizeOf( self ), 0 );
  end;
end;

constructor TInstruction.From_Declare_DWord( DWords : PCardinal; Count : Byte );
type
  TDWordArray = Array [ 0..3 ] of Cardinal;
  PDWordArray = ^TDWordArray;
var
  DWordArray : PDWordArray absolute DWords;
begin
  case Count of
    1 : begin
        if NOT Instruction_With_Declare_DWord_1( self, DWordArray^[ 0 ] ) then
          FillChar( self, SizeOf( self ), 0 );
        end;
    2 : begin
        if NOT Instruction_With_Declare_DWord_2( self, DWordArray^[ 0 ], DWordArray^[ 1 ] ) then
          FillChar( self, SizeOf( self ), 0 );
        end;
    3 : begin
        if NOT Instruction_With_Declare_DWord_3( self, DWordArray^[ 0 ], DWordArray^[ 1 ], DWordArray^[ 2 ] ) then
          FillChar( self, SizeOf( self ), 0 );
        end;
    4 : begin
        if NOT Instruction_With_Declare_DWord_4( self, DWordArray^[ 0 ], DWordArray^[ 1 ], DWordArray^[ 2 ], DWordArray^[ 3 ] ) then
          FillChar( self, SizeOf( self ), 0 );
        end;
  else
    FillChar( self, SizeOf( self ), 0 );
  end;
end;

constructor TInstruction.From_Declare_QWord( QWords : Array of UInt64 );
begin
  case Length( QWords ) of
    1 : begin
        if NOT Instruction_With_Declare_QWord_1( self, QWords[ 0 ] ) then
          FillChar( self, SizeOf( self ), 0 );
        end;
    2 : begin
        if NOT Instruction_With_Declare_QWord_2( self, QWords[ 0 ], QWords[ 1 ] ) then
          FillChar( self, SizeOf( self ), 0 );
        end;
  else
    FillChar( self, SizeOf( self ), 0 );
  end;
end;

constructor TInstruction.From_Declare_QWord( QWords : PUInt64; Count : Byte );
type
  TQWordArray = Array [ 0..1 ] of UInt64;
  PQWordArray = ^TQWordArray;
var
  QWordArray : PQWordArray absolute QWords;
begin
  case Count of
    1 : begin
        if NOT Instruction_With_Declare_QWord_1( self, QWordArray^[ 0 ] ) then
          FillChar( self, SizeOf( self ), 0 );
        end;
    2 : begin
        if NOT Instruction_With_Declare_QWord_2( self, QWordArray^[ 0 ], QWordArray^[ 1 ] ) then
          FillChar( self, SizeOf( self ), 0 );
        end;
  else
    FillChar( self, SizeOf( self ), 0 );
  end;
end;


// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
//{$IF CompilerVersion < 22} // XE
constructor TInstructionList.Create;
begin
  inherited;
  Clear;
end;

destructor TInstructionList.Destroy;
begin
  Clear;
  inherited;
end;

procedure TInstructionList.Add( AItem : TInstruction );
begin
  SetLength( fItems, Length( fItems )+1 );
  fItems[ High( fItems ) ] := AItem;
end;

procedure TInstructionList.Add( AItem : TInstruction; RIP : UInt64 );
begin
  SetLength( fItems, Length( fItems )+1 );
  fItems[ High( fItems ) ]     := AItem;
  {$IF CompilerVersion <= 20} // RangeCheck might cause Internal-Error C1118
    {$IFOPT R+}
      {$DEFINE RANGECHECK_REENABLE}
      {$RANGECHECKS OFF} // {$R-}
    {$ENDIF}
  {$IFEND CompilerVersion <= 20} 
  fItems[ High( fItems ) ].RIP := RIP;
  {$IF CompilerVersion <= 20} // RangeCheck might cause Internal-Error C1118
    {$IFDEF RANGECHECK_REENABLE}
      {$RANGECHECKS ON} // {$R+}
      {$UNDEF RANGECHECK_REENABLE}
    {$ENDIF}
  {$IFEND CompilerVersion <= 20} 
end;

procedure TInstructionList.AddWithCurrentLabel( AItem : TInstruction );
begin
  SetLength( fItems, Length( fItems )+1 );
  fItems[ High( fItems ) ]     := AItem;
  {$IF CompilerVersion <= 20} // RangeCheck might cause Internal-Error C1118
    {$IFOPT R+}
      {$DEFINE RANGECHECK_REENABLE}
      {$RANGECHECKS OFF} // {$R-}
    {$ENDIF}
  {$IFEND CompilerVersion <= 20} 
  fItems[ High( fItems ) ].RIP := fID;
  {$IF CompilerVersion <= 20} // RangeCheck might cause Internal-Error C1118
    {$IFDEF RANGECHECK_REENABLE}
      {$RANGECHECKS ON} // {$R+}
      {$UNDEF RANGECHECK_REENABLE}
    {$ENDIF}
  {$IFEND CompilerVersion <= 20} 
end;

procedure TInstructionList.Push( AItem : TInstruction );
begin
  SetLength( fItems, Length( fItems )+1 );
  fItems[ High( fItems ) ] := AItem;
end;

procedure TInstructionList.Push( AItem : TInstruction; RIP : UInt64 );
begin
  SetLength( fItems, Length( fItems )+1 );
  fItems[ High( fItems ) ]     := AItem;
  {$IF CompilerVersion <= 20} // RangeCheck might cause Internal-Error C1118
    {$IFOPT R+}
      {$DEFINE RANGECHECK_REENABLE}
      {$RANGECHECKS OFF} // {$R-}
    {$ENDIF}
  {$IFEND CompilerVersion <= 20} 
  fItems[ High( fItems ) ].RIP := RIP;
  {$IF CompilerVersion <= 20} // RangeCheck might cause Internal-Error C1118
    {$IFDEF RANGECHECK_REENABLE}
      {$RANGECHECKS ON} // {$R+}
      {$UNDEF RANGECHECK_REENABLE}
    {$ENDIF}
  {$IFEND CompilerVersion <= 20} 
end;

procedure TInstructionList.Clear;
begin
  if ( self = nil ) then
    Exit;
  SetLength( fItems, 0 );
  {$IF CompilerVersion <= 20} // RangeCheck might cause Internal-Error C1118
    {$IFOPT R+}
      {$DEFINE RANGECHECK_REENABLE}
      {$RANGECHECKS OFF} // {$R-}
    {$ENDIF}
  {$IFEND CompilerVersion <= 20} 
  fID := 1;
  {$IF CompilerVersion <= 20} // RangeCheck might cause Internal-Error C1118
    {$IFDEF RANGECHECK_REENABLE}
      {$RANGECHECKS ON} // {$R+}
      {$UNDEF RANGECHECK_REENABLE}
    {$ENDIF}
  {$IFEND CompilerVersion <= 20} 
end;

function TInstructionList.GetCount : Integer;
begin
  result := 0;
  if ( self = nil ) then
    Exit;

  result := Length( fItems );
end;

procedure TInstructionList.Remove( const Index : Integer );
var
  i : Integer;
begin
  if ( Index > High( fItems ) ) then
    Exit;
  for i := Index to High( fItems )-1 do
    fItems[ i ] := fItems[ i+1 ];
  SetLength( fItems, Length( fItems )-1 );
end;

function TInstructionList.GetItems( Index : Integer ) : TInstruction;
begin
  if ( self = nil ) then
    begin
    FillChar( result, SizeOf( result ), 0 );
    Exit;
    end;
  Result := fItems[ Index ];
end;

function TInstructionList.GetPointer : PInstruction;
begin
  result := nil;
  if ( self = nil ) then
    Exit;
  if ( Length( fItems ) < 1 ) then
    Exit;
  Result := @fItems[ 0 ];
end;

function TInstructionList.CreateLabel : UInt64;
begin
  {$IF CompilerVersion <= 20} // RangeCheck might cause Internal-Error C1118
    {$IFOPT R+}
      {$DEFINE RANGECHECK_REENABLE}
      {$RANGECHECKS OFF} // {$R-}
    {$ENDIF}
  {$IFEND CompilerVersion <= 20} 
  result := fID;
  {$IF CompilerVersion <= 20} // RangeCheck might cause Internal-Error C1118
    {$IFDEF RANGECHECK_REENABLE}
      {$RANGECHECKS ON} // {$R+}
      {$UNDEF RANGECHECK_REENABLE}
    {$ENDIF}
  {$IFEND CompilerVersion <= 20} 
  Inc( fID );
end;
//{$IFEND}

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
// GENERATOR-BEGIN: InstrCreateGlobalImpl
// GENERATOR-END: InstrCreateGlobalImpl

function Instruction_With_Declare_Byte_( Bytes : Array of Byte ) : TInstruction;
begin
  case Length( Bytes ) of
    1 : begin
        if NOT Instruction_With_Declare_Byte_1( result, Bytes[ 0 ] ) then
          FillChar( result, SizeOf( result ), 0 );
        end;
    2 : begin
        if NOT Instruction_With_Declare_Byte_2( result, Bytes[ 0 ], Bytes[ 1 ] ) then
          FillChar( result, SizeOf( result ), 0 );
        end;
    3 : begin
        if NOT Instruction_With_Declare_Byte_3( result, Bytes[ 0 ], Bytes[ 1 ], Bytes[ 2 ] ) then
          FillChar( result, SizeOf( result ), 0 );
        end;
    4 : begin
        if NOT Instruction_With_Declare_Byte_4( result, Bytes[ 0 ], Bytes[ 1 ], Bytes[ 2 ], Bytes[ 3 ] ) then
          FillChar( result, SizeOf( result ), 0 );
        end;
    5 : begin
        if NOT Instruction_With_Declare_Byte_5( result, Bytes[ 0 ], Bytes[ 1 ], Bytes[ 2 ], Bytes[ 3 ], Bytes[ 4 ] ) then
          FillChar( result, SizeOf( result ), 0 );
        end;
    6 : begin
        if NOT Instruction_With_Declare_Byte_6( result, Bytes[ 0 ], Bytes[ 1 ], Bytes[ 2 ], Bytes[ 3 ], Bytes[ 4 ], Bytes[ 5 ] ) then
          FillChar( result, SizeOf( result ), 0 );
        end;
    7 : begin
        if NOT Instruction_With_Declare_Byte_7( result, Bytes[ 0 ], Bytes[ 1 ], Bytes[ 2 ], Bytes[ 3 ], Bytes[ 4 ], Bytes[ 5 ], Bytes[ 6 ] ) then
          FillChar( result, SizeOf( result ), 0 );
        end;
    8 : begin
        if NOT Instruction_With_Declare_Byte_8( result, Bytes[ 0 ], Bytes[ 1 ], Bytes[ 2 ], Bytes[ 3 ], Bytes[ 4 ], Bytes[ 5 ], Bytes[ 6 ], Bytes[ 7 ] ) then
          FillChar( result, SizeOf( result ), 0 );
        end;
    9 : begin
        if NOT Instruction_With_Declare_Byte_9( result, Bytes[ 0 ], Bytes[ 1 ], Bytes[ 2 ], Bytes[ 3 ], Bytes[ 4 ], Bytes[ 5 ], Bytes[ 6 ], Bytes[ 7 ], Bytes[ 8 ] ) then
          FillChar( result, SizeOf( result ), 0 );
        end;
   10 : begin
        if NOT Instruction_With_Declare_Byte_10( result, Bytes[ 0 ], Bytes[ 1 ], Bytes[ 2 ], Bytes[ 3 ], Bytes[ 4 ], Bytes[ 5 ], Bytes[ 6 ], Bytes[ 7 ], Bytes[ 8 ], Bytes[ 9 ] ) then
          FillChar( result, SizeOf( result ), 0 );
        end;
   11 : begin
        if NOT Instruction_With_Declare_Byte_11( result, Bytes[ 0 ], Bytes[ 1 ], Bytes[ 2 ], Bytes[ 3 ], Bytes[ 4 ], Bytes[ 5 ], Bytes[ 6 ], Bytes[ 7 ], Bytes[ 8 ], Bytes[ 9 ], Bytes[ 10 ] ) then
          FillChar( result, SizeOf( result ), 0 );
        end;
   12 : begin
        if NOT Instruction_With_Declare_Byte_12( result, Bytes[ 0 ], Bytes[ 1 ], Bytes[ 2 ], Bytes[ 3 ], Bytes[ 4 ], Bytes[ 5 ], Bytes[ 6 ], Bytes[ 7 ], Bytes[ 8 ], Bytes[ 9 ], Bytes[ 10 ], Bytes[ 11 ] ) then
          FillChar( result, SizeOf( result ), 0 );
        end;
   13 : begin
        if NOT Instruction_With_Declare_Byte_13( result, Bytes[ 0 ], Bytes[ 1 ], Bytes[ 2 ], Bytes[ 3 ], Bytes[ 4 ], Bytes[ 5 ], Bytes[ 6 ], Bytes[ 7 ], Bytes[ 8 ], Bytes[ 9 ], Bytes[ 10 ], Bytes[ 11 ], Bytes[ 12 ] ) then
          FillChar( result, SizeOf( result ), 0 );
        end;
   14 : begin
        if NOT Instruction_With_Declare_Byte_14( result, Bytes[ 0 ], Bytes[ 1 ], Bytes[ 2 ], Bytes[ 3 ], Bytes[ 4 ], Bytes[ 5 ], Bytes[ 6 ], Bytes[ 7 ], Bytes[ 8 ], Bytes[ 9 ], Bytes[ 10 ], Bytes[ 11 ], Bytes[ 12 ], Bytes[ 13 ] ) then
          FillChar( result, SizeOf( result ), 0 );
        end;
   15 : begin
        if NOT Instruction_With_Declare_Byte_15( result, Bytes[ 0 ], Bytes[ 1 ], Bytes[ 2 ], Bytes[ 3 ], Bytes[ 4 ], Bytes[ 5 ], Bytes[ 6 ], Bytes[ 7 ], Bytes[ 8 ], Bytes[ 9 ], Bytes[ 10 ], Bytes[ 11 ], Bytes[ 12 ], Bytes[ 13 ], Bytes[ 14 ] ) then
          FillChar( result, SizeOf( result ), 0 );
        end;
   16 : begin
        if NOT Instruction_With_Declare_Byte_16( result, Bytes[ 0 ], Bytes[ 1 ], Bytes[ 2 ], Bytes[ 3 ], Bytes[ 4 ], Bytes[ 5 ], Bytes[ 6 ], Bytes[ 7 ], Bytes[ 8 ], Bytes[ 9 ], Bytes[ 10 ], Bytes[ 11 ], Bytes[ 12 ], Bytes[ 13 ], Bytes[ 14 ], Bytes[ 14 ] ) then
          FillChar( result, SizeOf( result ), 0 );
        end;
  else
    FillChar( result, SizeOf( result ), 0 );
  end;
end;

function Instruction_With_Declare_Byte_( Bytes : PByte; Count : Byte ) : TInstruction;
type
  TByteArray = Array [ 0..15 ] of Byte;
  PByteArray = ^TByteArray;
var
  ByteArray : PByteArray absolute Bytes;
begin
  case Count of
    1 : begin
        if NOT Instruction_With_Declare_Byte_1( result, ByteArray^[ 0 ] ) then
          FillChar( result, SizeOf( result ), 0 );
        end;
    2 : begin
        if NOT Instruction_With_Declare_Byte_2( result, ByteArray^[ 0 ], ByteArray^[ 1 ] ) then
          FillChar( result, SizeOf( result ), 0 );
        end;
    3 : begin
        if NOT Instruction_With_Declare_Byte_3( result, ByteArray^[ 0 ], ByteArray^[ 1 ], ByteArray^[ 2 ] ) then
          FillChar( result, SizeOf( result ), 0 );
        end;
    4 : begin
        if NOT Instruction_With_Declare_Byte_4( result, ByteArray^[ 0 ], ByteArray^[ 1 ], ByteArray^[ 2 ], ByteArray^[ 3 ] ) then
          FillChar( result, SizeOf( result ), 0 );
        end;
    5 : begin
        if NOT Instruction_With_Declare_Byte_5( result, ByteArray^[ 0 ], ByteArray^[ 1 ], ByteArray^[ 2 ], ByteArray^[ 3 ], ByteArray^[ 4 ] ) then
          FillChar( result, SizeOf( result ), 0 );
        end;
    6 : begin
        if NOT Instruction_With_Declare_Byte_6( result, ByteArray^[ 0 ], ByteArray^[ 1 ], ByteArray^[ 2 ], ByteArray^[ 3 ], ByteArray^[ 4 ], ByteArray^[ 5 ] ) then
          FillChar( result, SizeOf( result ), 0 );
        end;
    7 : begin
        if NOT Instruction_With_Declare_Byte_7( result, ByteArray^[ 0 ], ByteArray^[ 1 ], ByteArray^[ 2 ], ByteArray^[ 3 ], ByteArray^[ 4 ], ByteArray^[ 5 ], ByteArray^[ 6 ] ) then
          FillChar( result, SizeOf( result ), 0 );
        end;
    8 : begin
        if NOT Instruction_With_Declare_Byte_8( result, ByteArray^[ 0 ], ByteArray^[ 1 ], ByteArray^[ 2 ], ByteArray^[ 3 ], ByteArray^[ 4 ], ByteArray^[ 5 ], ByteArray^[ 6 ], ByteArray^[ 7 ] ) then
          FillChar( result, SizeOf( result ), 0 );
        end;
    9 : begin
        if NOT Instruction_With_Declare_Byte_9( result, ByteArray^[ 0 ], ByteArray^[ 1 ], ByteArray^[ 2 ], ByteArray^[ 3 ], ByteArray^[ 4 ], ByteArray^[ 5 ], ByteArray^[ 6 ], ByteArray^[ 7 ], ByteArray^[ 8 ] ) then
          FillChar( result, SizeOf( result ), 0 );
        end;
   10 : begin
        if NOT Instruction_With_Declare_Byte_10( result, ByteArray^[ 0 ], ByteArray^[ 1 ], ByteArray^[ 2 ], ByteArray^[ 3 ], ByteArray^[ 4 ], ByteArray^[ 5 ], ByteArray^[ 6 ], ByteArray^[ 7 ], ByteArray^[ 8 ], ByteArray^[ 9 ] ) then
          FillChar( result, SizeOf( result ), 0 );
        end;
   11 : begin
        if NOT Instruction_With_Declare_Byte_11( result, ByteArray^[ 0 ], ByteArray^[ 1 ], ByteArray^[ 2 ], ByteArray^[ 3 ], ByteArray^[ 4 ], ByteArray^[ 5 ], ByteArray^[ 6 ], ByteArray^[ 7 ], ByteArray^[ 8 ], ByteArray^[ 9 ], ByteArray^[ 10 ] ) then
          FillChar( result, SizeOf( result ), 0 );
        end;
   12 : begin
        if NOT Instruction_With_Declare_Byte_12( result, ByteArray^[ 0 ], ByteArray^[ 1 ], ByteArray^[ 2 ], ByteArray^[ 3 ], ByteArray^[ 4 ], ByteArray^[ 5 ], ByteArray^[ 6 ], ByteArray^[ 7 ], ByteArray^[ 8 ], ByteArray^[ 9 ], ByteArray^[ 10 ], ByteArray^[ 11 ] ) then
          FillChar( result, SizeOf( result ), 0 );
        end;
   13 : begin
        if NOT Instruction_With_Declare_Byte_13( result, ByteArray^[ 0 ], ByteArray^[ 1 ], ByteArray^[ 2 ], ByteArray^[ 3 ], ByteArray^[ 4 ], ByteArray^[ 5 ], ByteArray^[ 6 ], ByteArray^[ 7 ], ByteArray^[ 8 ], ByteArray^[ 9 ], ByteArray^[ 10 ], ByteArray^[ 11 ], ByteArray^[ 12 ] ) then
          FillChar( result, SizeOf( result ), 0 );
        end;
   14 : begin
        if NOT Instruction_With_Declare_Byte_14( result, ByteArray^[ 0 ], ByteArray^[ 1 ], ByteArray^[ 2 ], ByteArray^[ 3 ], ByteArray^[ 4 ], ByteArray^[ 5 ], ByteArray^[ 6 ], ByteArray^[ 7 ], ByteArray^[ 8 ], ByteArray^[ 9 ], ByteArray^[ 10 ], ByteArray^[ 11 ], ByteArray^[ 12 ], ByteArray^[ 13 ] ) then
          FillChar( result, SizeOf( result ), 0 );
        end;
   15 : begin
        if NOT Instruction_With_Declare_Byte_15( result, ByteArray^[ 0 ], ByteArray^[ 1 ], ByteArray^[ 2 ], ByteArray^[ 3 ], ByteArray^[ 4 ], ByteArray^[ 5 ], ByteArray^[ 6 ], ByteArray^[ 7 ], ByteArray^[ 8 ], ByteArray^[ 9 ], ByteArray^[ 10 ], ByteArray^[ 11 ], ByteArray^[ 12 ], ByteArray^[ 13 ], ByteArray^[ 14 ] ) then
          FillChar( result, SizeOf( result ), 0 );
        end;
   16 : begin
        if NOT Instruction_With_Declare_Byte_16( result, ByteArray^[ 0 ], ByteArray^[ 1 ], ByteArray^[ 2 ], ByteArray^[ 3 ], ByteArray^[ 4 ], ByteArray^[ 5 ], ByteArray^[ 6 ], ByteArray^[ 7 ], ByteArray^[ 8 ], ByteArray^[ 9 ], ByteArray^[ 10 ], ByteArray^[ 11 ], ByteArray^[ 12 ], ByteArray^[ 13 ], ByteArray^[ 14 ], ByteArray^[ 14 ] ) then
          FillChar( result, SizeOf( result ), 0 );
        end;
  else
    FillChar( result, SizeOf( result ), 0 );
  end;
end;

function Instruction_With_Declare_Word_( Words : Array of Word ) : TInstruction;
begin
  case Length( Words ) of
    1 : begin
        if NOT Instruction_With_Declare_Word_1( result, Words[ 0 ] ) then
          FillChar( result, SizeOf( result ), 0 );
        end;
    2 : begin
        if NOT Instruction_With_Declare_Word_2( result, Words[ 0 ], Words[ 1 ] ) then
          FillChar( result, SizeOf( result ), 0 );
        end;
    3 : begin
        if NOT Instruction_With_Declare_Word_3( result, Words[ 0 ], Words[ 1 ], Words[ 2 ] ) then
          FillChar( result, SizeOf( result ), 0 );
        end;
    4 : begin
        if NOT Instruction_With_Declare_Word_4( result, Words[ 0 ], Words[ 1 ], Words[ 2 ], Words[ 3 ] ) then
          FillChar( result, SizeOf( result ), 0 );
        end;
    5 : begin
        if NOT Instruction_With_Declare_Word_5( result, Words[ 0 ], Words[ 1 ], Words[ 2 ], Words[ 3 ], Words[ 4 ] ) then
          FillChar( result, SizeOf( result ), 0 );
        end;
    6 : begin
        if NOT Instruction_With_Declare_Word_6( result, Words[ 0 ], Words[ 1 ], Words[ 2 ], Words[ 3 ], Words[ 4 ], Words[ 5 ] ) then
          FillChar( result, SizeOf( result ), 0 );
        end;
    7 : begin
        if NOT Instruction_With_Declare_Word_7( result, Words[ 0 ], Words[ 1 ], Words[ 2 ], Words[ 3 ], Words[ 4 ], Words[ 5 ], Words[ 6 ] ) then
          FillChar( result, SizeOf( result ), 0 );
        end;
    8 : begin
        if NOT Instruction_With_Declare_Word_8( result, Words[ 0 ], Words[ 1 ], Words[ 2 ], Words[ 3 ], Words[ 4 ], Words[ 5 ], Words[ 6 ], Words[ 7 ] ) then
          FillChar( result, SizeOf( result ), 0 );
        end;
  else
    FillChar( result, SizeOf( result ), 0 );
  end;
end;

function Instruction_With_Declare_Word_( Words : PWord; Count : Byte ) : TInstruction;
type
  TWordArray = Array [ 0..7 ] of Word;
  PWordArray = ^TWordArray;
var
  WordArray : PWordArray absolute Words;
begin
  case Count of
    1 : begin
        if NOT Instruction_With_Declare_Word_1( result, WordArray^[ 0 ] ) then
          FillChar( result, SizeOf( result ), 0 );
        end;
    2 : begin
        if NOT Instruction_With_Declare_Word_2( result, WordArray^[ 0 ], WordArray^[ 1 ] ) then
          FillChar( result, SizeOf( result ), 0 );
        end;
    3 : begin
        if NOT Instruction_With_Declare_Word_3( result, WordArray^[ 0 ], WordArray^[ 1 ], WordArray^[ 2 ] ) then
          FillChar( result, SizeOf( result ), 0 );
        end;
    4 : begin
        if NOT Instruction_With_Declare_Word_4( result, WordArray^[ 0 ], WordArray^[ 1 ], WordArray^[ 2 ], WordArray^[ 3 ] ) then
          FillChar( result, SizeOf( result ), 0 );
        end;
    5 : begin
        if NOT Instruction_With_Declare_Word_5( result, WordArray^[ 0 ], WordArray^[ 1 ], WordArray^[ 2 ], WordArray^[ 3 ], WordArray^[ 4 ] ) then
          FillChar( result, SizeOf( result ), 0 );
        end;
    6 : begin
        if NOT Instruction_With_Declare_Word_6( result, WordArray^[ 0 ], WordArray^[ 1 ], WordArray^[ 2 ], WordArray^[ 3 ], WordArray^[ 4 ], WordArray^[ 5 ] ) then
          FillChar( result, SizeOf( result ), 0 );
        end;
    7 : begin
        if NOT Instruction_With_Declare_Word_7( result, WordArray^[ 0 ], WordArray^[ 1 ], WordArray^[ 2 ], WordArray^[ 3 ], WordArray^[ 4 ], WordArray^[ 5 ], WordArray^[ 6 ] ) then
          FillChar( result, SizeOf( result ), 0 );
        end;
    8 : begin
        if NOT Instruction_With_Declare_Word_8( result, WordArray^[ 0 ], WordArray^[ 1 ], WordArray^[ 2 ], WordArray^[ 3 ], WordArray^[ 4 ], WordArray^[ 5 ], WordArray^[ 6 ], WordArray^[ 7 ] ) then
          FillChar( result, SizeOf( result ), 0 );
        end;
  else
    FillChar( result, SizeOf( result ), 0 );
  end;
end;

function Instruction_With_Declare_DWord_( DWords : Array of Cardinal ) : TInstruction;
begin
  case Length( DWords ) of
    1 : begin
        if NOT Instruction_With_Declare_DWord_1( result, DWords[ 0 ] ) then
          FillChar( result, SizeOf( result ), 0 );
        end;
    2 : begin
        if NOT Instruction_With_Declare_DWord_2( result, DWords[ 0 ], DWords[ 1 ] ) then
          FillChar( result, SizeOf( result ), 0 );
        end;
    3 : begin
        if NOT Instruction_With_Declare_DWord_3( result, DWords[ 0 ], DWords[ 1 ], DWords[ 2 ] ) then
          FillChar( result, SizeOf( result ), 0 );
        end;
    4 : begin
        if NOT Instruction_With_Declare_DWord_4( result, DWords[ 0 ], DWords[ 1 ], DWords[ 2 ], DWords[ 3 ] ) then
          FillChar( result, SizeOf( result ), 0 );
        end;
  else
    FillChar( result, SizeOf( result ), 0 );
  end;
end;

function Instruction_With_Declare_DWord_( DWords : PCardinal; Count : Byte ) : TInstruction;
type
  TDWordArray = Array [ 0..3 ] of Cardinal;
  PDWordArray = ^TDWordArray;
var
  DWordArray : PDWordArray absolute DWords;
begin
  case Count of
    1 : begin
        if NOT Instruction_With_Declare_DWord_1( result, DWordArray^[ 0 ] ) then
          FillChar( result, SizeOf( result ), 0 );
        end;
    2 : begin
        if NOT Instruction_With_Declare_DWord_2( result, DWordArray^[ 0 ], DWordArray^[ 1 ] ) then
          FillChar( result, SizeOf( result ), 0 );
        end;
    3 : begin
        if NOT Instruction_With_Declare_DWord_3( result, DWordArray^[ 0 ], DWordArray^[ 1 ], DWordArray^[ 2 ] ) then
          FillChar( result, SizeOf( result ), 0 );
        end;
    4 : begin
        if NOT Instruction_With_Declare_DWord_4( result, DWordArray^[ 0 ], DWordArray^[ 1 ], DWordArray^[ 2 ], DWordArray^[ 3 ] ) then
          FillChar( result, SizeOf( result ), 0 );
        end;
  else
    FillChar( result, SizeOf( result ), 0 );
  end;
end;

function Instruction_With_Declare_QWord_( QWords : Array of UInt64 ) : TInstruction;
begin
  case Length( QWords ) of
    1 : begin
        if NOT Instruction_With_Declare_QWord_1( result, QWords[ 0 ] ) then
          FillChar( result, SizeOf( result ), 0 );
        end;
    2 : begin
        if NOT Instruction_With_Declare_QWord_2( result, QWords[ 0 ], QWords[ 1 ] ) then
          FillChar( result, SizeOf( result ), 0 );
        end;
  else
    FillChar( result, SizeOf( result ), 0 );
  end;
end;

function Instruction_With_Declare_QWord_( QWords : PUInt64; Count : Byte ) : TInstruction;
type
  TQWordArray = Array [ 0..1 ] of UInt64;
  PQWordArray = ^TQWordArray;
var
  QWordArray : PQWordArray absolute QWords;
begin
  case Count of
    1 : begin
        if NOT Instruction_With_Declare_QWord_1( result, QWordArray^[ 0 ] ) then
          FillChar( result, SizeOf( result ), 0 );
        end;
    2 : begin
        if NOT Instruction_With_Declare_QWord_2( result, QWordArray^[ 0 ], QWordArray^[ 1 ] ) then
          FillChar( result, SizeOf( result ), 0 );
        end;
  else
    FillChar( result, SizeOf( result ), 0 );
  end;
end;


// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

end.
