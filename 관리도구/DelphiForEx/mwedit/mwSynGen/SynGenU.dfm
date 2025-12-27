object GenFrm: TGenFrm
  Left = 288
  Top = 270
  ActiveControl = BtnStart
  BorderStyle = bsDialog
  Caption = 'mwEdit Syntax Highlighter Generator'
  ClientHeight = 260
  ClientWidth = 356
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = True
  Position = poScreenCenter
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  PixelsPerInch = 96
  TextHeight = 13
  object LblFilter: TLabel
    Left = 8
    Top = 20
    Width = 56
    Height = 13
    Caption = 'Default filter'
  end
  object LblLangName: TLabel
    Left = 8
    Top = 52
    Width = 77
    Height = 13
    Caption = 'Language name'
  end
  object LblUnknownTokenAttr: TLabel
    Left = 8
    Top = 192
    Width = 161
    Height = 13
    Caption = 'Assign unknown token to attribute'
  end
  object BtnStart: TButton
    Left = 140
    Top = 224
    Width = 75
    Height = 25
    Caption = 'Start'
    Default = True
    TabOrder = 4
    OnClick = BtnStartClick
  end
  object CboLangName: TComboBox
    Left = 96
    Top = 48
    Width = 250
    Height = 21
    ItemHeight = 13
    Items.Strings = (
      'HP48'
      'CA-Clipper'
      'C++'
      'Java'
      'Perl'
      'MS-DOS Batch Language'
      'Delphi/C++ Builder Form Definitions'
      'AWK Script'
      'HTML Document'
      'MS VBScript'
      'Galaxy'
      'General'
      'ObjectPascal'
      'x86 Assembly Language'
      'Python'
      'Tcl/Tk'
      'SQL')
    TabOrder = 1
    OnChange = CboLangNameChange
  end
  object CboFilter: TComboBox
    Left = 96
    Top = 16
    Width = 250
    Height = 21
    ItemHeight = 13
    Items.Strings = (
      'Pascal files (*.pas,*.dpr,*.dpk,*.inc)|*.pas;*.dpr;*.dpk;*.inc'
      'HP48 files (*.s,*.sou,*.a,*.hp)|*.s;*.sou;*.a;*.hp'
      'CA-Clipper files (*.prg, *.ch, *.inc)|*.prg;*.ch;*.inc'
      'C++ files (*.cpp,*.h,*.hpp)|*.cpp;*.h;*.hpp'
      'Java files (*.java)|*.java'
      'Perl files (*.pl,*.pm,*.cgi)|*.pl;*.pm;*.cgi'
      'AWK Script (*.awk)|*.awk'
      'HTML Document (*.htm,*.html)|*.htm;*.html'
      'VBScript files (*.vbs)|*.vbs'
      'Galaxy files (*.gtv,*.galrep,*.txt)|*.gtv;*.galrep;*.txt'
      'Python files (*.py)|*.py'
      'SQL files (*.sql)|*.sql'
      'HP48 files (*.s,*.sou,*.a,*.hp)|*.s;*.sou;*.a;*.hp'
      'Tcl/Tk files (*.tcl)|*.tcl'
      'Rich Text Format (*.rtf)|*.rtf'
      'MS-DOS Batch Files (*.bat)|*.bat'
      'Delphi/C++ Builder Form Files (*.dfm)|*.dfm'
      'x86 Assembly Files (*.asm)|*.asm')
    TabOrder = 0
    Text = 'All files (*.*)|*.*'
    OnChange = CboLangNameChange
  end
  object GrpAttrNames: TGroupBox
    Left = 8
    Top = 80
    Width = 337
    Height = 96
    Caption = 'Attribute names'
    TabOrder = 2
    object LblIdentifier: TLabel
      Left = 16
      Top = 32
      Width = 40
      Height = 13
      Caption = 'Identifier'
    end
    object LblReservedWord: TLabel
      Left = 16
      Top = 64
      Width = 72
      Height = 13
      Caption = 'Reserved word'
    end
    object CboAttrIdentifier: TComboBox
      Left = 112
      Top = 28
      Width = 209
      Height = 21
      Style = csDropDownList
      ItemHeight = 13
      TabOrder = 0
    end
    object CboAttrReservedWord: TComboBox
      Left = 112
      Top = 60
      Width = 209
      Height = 21
      Style = csDropDownList
      ItemHeight = 13
      TabOrder = 1
    end
  end
  object CboUnknownTokenAttr: TComboBox
    Left = 184
    Top = 188
    Width = 161
    Height = 21
    Style = csDropDownList
    ItemHeight = 13
    Items.Strings = (
      'Identifier'
      'Symbol'
      'Miscellaneous')
    TabOrder = 3
  end
  object OpenDialog: TOpenDialog
    Filter = 'Grammar file (*.msg)|*.msg'
    Left = 8
    Top = 224
  end
end
