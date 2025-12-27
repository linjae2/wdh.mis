object GDA009S: TGDA009S
  Left = 256
  Top = 147
  BorderStyle = bsSingle
  Caption = 'GDA009S - 사용자 관리'
  ClientHeight = 619
  ClientWidth = 908
  Color = clBtnFace
  Font.Charset = HANGEUL_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = '굴림체'
  Font.Style = []
  FormStyle = fsMDIChild
  OldCreateOrder = True
  PopupMenu = PopupMenu1
  Position = poScreenCenter
  Visible = True
  OnClose = FormClose
  OnCloseQuery = FormCloseQuery
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Panel2: TPanel
    Left = 0
    Top = 0
    Width = 908
    Height = 556
    Align = alClient
    TabOrder = 4
    object Bevel1: TBevel
      Left = 206
      Top = 14
      Width = 2
      Height = 530
    end
    object RG: TRadioGroup
      Left = 219
      Top = 11
      Width = 678
      Height = 102
      Caption = '[조회조건]'
      ItemIndex = 0
      Items.Strings = (
        '부서명'
        '성명'
        '개인번호')
      TabOrder = 0
    end
    object cbx1: TCheckBox
      Left = 650
      Top = 33
      Width = 121
      Height = 17
      Caption = '하위부서포함'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = '굴림체'
      Font.Style = []
      ParentFont = False
      TabOrder = 1
    end
    object bbt_Sel: TBitBtn
      Left = 542
      Top = 79
      Width = 100
      Height = 25
      Caption = '조회(&F)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = '굴림체'
      Font.Style = []
      ParentFont = False
      TabOrder = 2
      OnClick = BitBtnSelClick
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000120B0000120B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333300000000
        0000333377777777777733330FFFFFFFFFF033337F3FFF3F3FF733330F000F0F
        00F033337F777373773733330FFFFFFFFFF033337F3FF3FF3FF733330F00F00F
        00F033337F773773773733330FFFFFFFFFF033337FF3333FF3F7333300FFFF00
        F0F03333773FF377F7373330FB00F0F0FFF0333733773737F3F7330FB0BF0FB0
        F0F0337337337337373730FBFBF0FB0FFFF037F333373373333730BFBF0FB0FF
        FFF037F3337337333FF700FBFBFB0FFF000077F333337FF37777E0BFBFB000FF
        0FF077FF3337773F7F37EE0BFB0BFB0F0F03777FF3733F737F73EEE0BFBF00FF
        00337777FFFF77FF7733EEEE0000000003337777777777777333}
      NumGlyphs = 2
    end
    object Ed_emp_nm: TEdit
      Left = 309
      Top = 56
      Width = 124
      Height = 21
      ImeName = '한국어(한글)'
      MaxLength = 20
      TabOrder = 3
      OnEnter = Ed_emp_nmEnter
    end
    object Ed_emp_no: TEdit
      Left = 309
      Top = 83
      Width = 124
      Height = 21
      ImeName = '한국어(한글)'
      MaxLength = 5
      TabOrder = 4
      OnEnter = Ed_emp_noEnter
    end
    object ed_Cost_Nm: TEdit
      Left = 309
      Top = 30
      Width = 332
      Height = 21
      Color = 14342874
      ImeName = '한국어(한글)'
      ReadOnly = True
      TabOrder = 5
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 556
    Width = 908
    Height = 41
    Align = alBottom
    TabOrder = 0
    object bbt_New: TBitBtn
      Left = 410
      Top = 8
      Width = 100
      Height = 25
      Caption = '추가(&N)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = '굴림체'
      Font.Style = []
      ParentFont = False
      TabOrder = 0
      OnClick = bbt_NewClick
      Glyph.Data = {
        6E040000424D6E04000000000000360000002800000013000000120000000100
        18000000000038040000CE0E0000C40E00000000000000000000BFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBF7F
        7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F
        7F7F7FBFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000BF
        BFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000BFBFBFBFBF
        BFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000BFBFBFBFBFBFBFBFBF
        BFBFBF000000BFBFBFBFBFBFBFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000BFBFBFBFBFBFBFBFBFBFBFBF00
        0000BFBFBFBFBFBFBFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFF000000BFBFBFBFBFBFBFBFBFBFBFBF000000BFBF
        BFBFBFBFBFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFF000000BFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBF
        BFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFF000000BFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        000000BFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000BF
        BFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000BFBFBFBFBF
        BFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000BFBFBFBFBFBFBFBFBF
        BFBFBF000000BFBFBFBFBFBFBFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000BFBFBFBFBFBFBFBFBFBFBFBF00
        0000BFBFBFBFBFBFBFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFF000000FFFFFF7F7F7FBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000BFBF
        BFBFBFBFBFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF00
        00007F7F7FBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBF
        BFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000BFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000}
    end
    object bbt_Sav: TBitBtn
      Left = 518
      Top = 8
      Width = 100
      Height = 25
      Caption = '저장(&S)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = '굴림체'
      Font.Style = []
      ParentFont = False
      TabOrder = 1
      OnClick = BitBtnSavClick
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000130B0000130B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333330070
        7700333333337777777733333333008088003333333377F73377333333330088
        88003333333377FFFF7733333333000000003FFFFFFF77777777000000000000
        000077777777777777770FFFFFFF0FFFFFF07F3333337F3333370FFFFFFF0FFF
        FFF07F3FF3FF7FFFFFF70F00F0080CCC9CC07F773773777777770FFFFFFFF039
        99337F3FFFF3F7F777F30F0000F0F09999937F7777373777777F0FFFFFFFF999
        99997F3FF3FFF77777770F00F000003999337F773777773777F30FFFF0FF0339
        99337F3FF7F3733777F30F08F0F0337999337F7737F73F7777330FFFF0039999
        93337FFFF7737777733300000033333333337777773333333333}
      NumGlyphs = 2
    end
    object bbt_Del: TBitBtn
      Left = 626
      Top = 8
      Width = 100
      Height = 25
      Caption = '삭제(&D)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = '굴림체'
      Font.Style = []
      ParentFont = False
      TabOrder = 2
      OnClick = BitBtnDelClick
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000130B0000130B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
        3333333333333333FF3333333333333003333333333333377F33333333333307
        733333FFF333337773333C003333307733333777FF333777FFFFC0CC03330770
        000077777FF377777777C033C03077FFFFF077FF77F777FFFFF7CC00000F7777
        777077777777777777773CCCCC00000000003777777777777777333330030FFF
        FFF03333F77F7F3FF3F7333C0C030F00F0F03337777F7F77373733C03C030FFF
        FFF03377F77F7F3F333733C03C030F0FFFF03377F7737F733FF733C000330FFF
        0000337777F37F3F7777333CCC330F0F0FF0333777337F737F37333333330FFF
        0F03333333337FFF7F7333333333000000333333333377777733}
      NumGlyphs = 2
    end
    object bbt_End: TBitBtn
      Left = 734
      Top = 8
      Width = 100
      Height = 25
      Caption = '종료(&X)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = '굴림체'
      Font.Style = []
      ParentFont = False
      TabOrder = 3
      OnClick = BitBtnEndClick
      Glyph.Data = {
        6E040000424D6E04000000000000360000002800000013000000120000000100
        18000000000038040000CE0E0000D80E00000000000000000000BFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFBF
        BFBFFFFFFFBFBFBFFFFFFFFFFFFFBFBFBFFFFFFF000000000000FFFFFFBFBFBF
        FFFFFFBFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBFFFFFFFBFBFBFFFFFFFFFFF
        FFBFBFBFFFFFFFBFBFBFFFFFFFFFFFFF000000FFFF00000000FFFFFFFFFFFFBF
        BFBFBFBFBFBFBFBFBFBFBF000000BFBFBFFFFFFFBFBFBFFFFFFFBFBFBFFFFFFF
        FFFFFFBFBFBFFFFFFFBFBFBF000000FFFF007F7F00000000BFBFBFFFFFFFFFFF
        FFBFBFBFBFBFBF000000BFBFBF000000000000000000000000000000000000FF
        FFFFFFFFFFBFBFBF000000FFFF007F7F007F7F00000000000000000000BFBFBF
        BFBFBF000000BFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFBF
        BFFFFFFF000000FFFF007F7F007F7F00000000BFBFBFFFFFFFBFBFBFBFBFBF00
        0000BFBFBFFFFFFFFFFFFFFFFFFFFFFFFF000000BFBFBF7F7F7F7F7F7F7F7F7F
        000000FFFF007F7F007F7F00000000BFBFBFFFFFFFBFBFBFBFBFBF000000BFBF
        BFFFFFFFFFFFFFFFFFFFFFFFFF0000000000007F7F7F7F7F7F7F7F7F000000FF
        FF007F7F007F7F00000000BFBFBFFFFFFFBFBFBFBFBFBF000000BFBFBFFFFFFF
        FFFFFFBFBFBFBFBFBF0000007F7F000000007F7F7F7F7F7F000000FFFF007F7F
        7F7F7F00000000BFBFBFFFFFFFBFBFBFBFBFBF000000BFBFBFFFFFFF00000000
        0000000000000000FFFF007F7F000000007F7F7F000000FFFF000000007F7F00
        000000BFBFBFFFFFFFBFBFBFBFBFBF000000BFBFBF000000FFFF00FFFF00FFFF
        00FFFF00FFFF00FFFF007F7F00000000000000FFFF007F7F007F7F00000000BF
        BFBFFFFFFFBFBFBFBFBFBF000000BFBFBF000000FFFF00FFFF00FFFF00FFFF00
        FFFF00FFFF007F7F007F7F7F000000FFFF007F7F007F7F00000000BFBFBFFFFF
        FFBFBFBFBFBFBF000000BFBFBFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFF007F
        7F007F7F7F7F7F7F000000FFFF007F7F007F7F00000000BFBFBFFFFFFFBFBFBF
        BFBFBF000000BFBFBFFFFFFFFFFFFFFFFFFFFFFFFF0000007F7F007F7F7F7F7F
        7F7F7F7F000000FFFF007F7F007F7F00000000BFBFBFFFFFFFBFBFBFBFBFBF00
        0000BFBFBFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFFFF7F7F7F7F7F7F7F7F7F
        7F7F7F000000FFFF007F7F00000000BFBFBFFFFFFFBFBFBFBFBFBF000000BFBF
        BFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF7F7F7F7F7F7F7F7F7F7F7F7F7F
        7F7F000000FFFF00000000BFBFBFFFFFFFBFBFBFBFBFBF000000BFBFBFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0000000000000000000000000000000000
        00000000000000FFFFFFFFFFFFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000}
    end
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 597
    Width = 908
    Height = 22
    Panels = <
      item
        Text = '사용자 수정화면입니다.'
        Width = 50
      end>
    SimplePanel = False
    SizeGrip = False
  end
  object TreeRep: TTreeView
    Left = 9
    Top = 41
    Width = 186
    Height = 504
    Images = GDA019S.ImageList1
    Indent = 19
    ReadOnly = True
    TabOrder = 1
    OnClick = TreeRepClick
    OnCollapsing = TreeRepCollapsing
    OnCollapsed = TreeRepCollapsed
    OnExpanding = TreeRepCollapsing
    OnExpanded = TreeRepCollapsed
    OnGetSelectedIndex = TreeRepGetSelectedIndex
  end
  object Panel5: TPanel
    Left = 10
    Top = 12
    Width = 185
    Height = 27
    BorderStyle = bsSingle
    Caption = '부서코드 선택'
    Color = 16771818
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clBlack
    Font.Height = -13
    Font.Name = '굴림체'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 2
  end
  object dbgd1: TDBGrid
    Left = 219
    Top = 120
    Width = 678
    Height = 425
    DataSource = DS1
    ImeName = '한국어(한글)'
    Options = [dgEditing, dgAlwaysShowEditor, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
    TabOrder = 5
    TitleFont.Charset = HANGEUL_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -13
    TitleFont.Name = '굴림체'
    TitleFont.Style = []
    OnKeyPress = dbgd1KeyPress
    Columns = <
      item
        Expanded = False
        FieldName = 'EMP_NO'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = 16512
        Font.Height = -13
        Font.Name = '굴림체'
        Font.Style = []
        Visible = True
      end
      item
        Color = 15856113
        Expanded = False
        FieldName = 'EMP_NM'
        ReadOnly = True
        Width = 110
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'COST_UNT'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = 4194304
        Font.Height = -13
        Font.Name = '굴림체'
        Font.Style = []
        Visible = True
      end
      item
        Color = 15856113
        Expanded = False
        FieldName = 'Lu_Cost_Nm'
        ReadOnly = True
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'AUTHORITY'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clRed
        Font.Height = -13
        Font.Name = '굴림체'
        Font.Style = []
        Width = 50
        Visible = True
      end>
  end
  object EP1: TEnteraProvider
    DeleteRPC.Index = 88
    DeleteRPC.Name = 'gda_del_GDUSERMT'
    DeleteRPC.Params = <
      item
        DataType = dtString
        FieldSize = 5
        FieldType = ftString
        ParamName = 'EMP_NO'
        ParamType = ptOldValue
      end>
    InsertRPC.Index = 76
    InsertRPC.Name = 'gda_ins_GDUSERMT'
    InsertRPC.Params = <
      item
        DataType = dtString
        FieldSize = 5
        FieldType = ftString
        ParamName = 'EMP_NO'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'EMP_NM'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 5
        FieldType = ftString
        ParamName = 'COST_UNT'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 40
        FieldType = ftString
        ParamName = 'COST_UNT_NM'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 1
        FieldType = ftString
        ParamName = 'COST_LEVEL'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 1
        FieldType = ftString
        ParamName = 'AUTHORITY'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 8
        FieldType = ftString
        ParamName = 'PASSWD'
        ParamType = ptNewValue
      end>
    SelectRPC.Attributes = [raIdempotent]
    SelectRPC.Index = 59
    SelectRPC.Name = 'gda_sel_GDUSERMT03'
    SelectRPC.Params = <
      item
        DataType = dtString
        FieldName = 'COST_UNT'
        FieldSize = 5
        FieldType = ftString
        ParamName = 'iCost_Unt'
        ParamType = ptInput
      end
      item
        DataType = dtInteger
        FieldType = ftInteger
        ParamName = 'Rows'
        ParamType = ptOutput
      end
      item
        DataType = dtString
        FieldSize = 5
        FieldType = ftString
        ParamName = 'EMP_NO'
        ParamType = ptColumn
      end
      item
        FieldSize = 20
        FieldType = ftString
        ParamName = 'EMP_NM'
        ParamType = ptColumn
      end
      item
        FieldSize = 5
        FieldType = ftString
        ParamName = 'COST_UNT'
        ParamType = ptColumn
      end
      item
        FieldSize = 40
        FieldType = ftString
        ParamName = 'COST_UNT_NM'
        ParamType = ptColumn
      end
      item
        FieldSize = 1
        FieldType = ftString
        ParamName = 'COST_LEVEL'
        ParamType = ptColumn
      end
      item
        FieldSize = 1
        FieldType = ftString
        ParamName = 'AUTHORITY'
        ParamType = ptColumn
      end
      item
        FieldSize = 8
        FieldType = ftString
        ParamName = 'PASSWD'
        ParamType = ptColumn
      end>
    Server = MainDM.ECGDA
    UpdateRPC.Index = 78
    UpdateRPC.Name = 'gda_upd_GDUSERMT'
    UpdateRPC.Params = <
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'EMP_NM'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 5
        FieldType = ftString
        ParamName = 'COST_UNT'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 40
        FieldType = ftString
        ParamName = 'COST_UNT_NM'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 1
        FieldType = ftString
        ParamName = 'COST_LEVEL'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 1
        FieldType = ftString
        ParamName = 'AUTHORITY'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 8
        FieldType = ftString
        ParamName = 'PASSWD'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 5
        FieldType = ftString
        ParamName = 'EMP_NO'
        ParamType = ptOldValue
      end>
    Left = 355
    Top = 185
  end
  object CDSet1: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'EP4'
    BeforeInsert = CDSet1BeforeInsert
    AfterInsert = CDSet1AfterInsert
    BeforePost = CDSet1BeforePost
    AfterPost = CDSet1AfterPost
    Left = 460
    Top = 260
    object CDSet1EMP_NO: TStringField
      DisplayLabel = '개인번호'
      FieldName = 'EMP_NO'
      Size = 5
    end
    object CDSet1EMP_NM: TStringField
      DisplayLabel = '성명'
      FieldName = 'EMP_NM'
    end
    object CDSet1COST_UNT: TStringField
      DisplayLabel = '부서코드'
      FieldName = 'COST_UNT'
      Size = 5
    end
    object CDSet1COST_UNT_NM: TStringField
      FieldName = 'COST_UNT_NM'
      Size = 40
    end
    object CDSet1COST_LEVEL: TStringField
      FieldName = 'COST_LEVEL'
      Size = 1
    end
    object CDSet1AUTHORITY: TStringField
      DisplayLabel = '권한'
      FieldName = 'AUTHORITY'
      Size = 1
    end
    object CDSet1PASSWD: TStringField
      FieldName = 'PASSWD'
      Size = 8
    end
    object CDSet1Lu_Cost_Nm: TStringField
      DisplayLabel = '부서명'
      FieldKind = fkLookup
      FieldName = 'Lu_Cost_Nm'
      LookupDataSet = MainDM.CDSet_DEPT_NM
      LookupKeyFields = 'DEPT_CD'
      LookupResultField = 'DEPT_NM'
      KeyFields = 'COST_UNT'
      Size = 40
      Lookup = True
    end
  end
  object DS1: TDataSource
    DataSet = CDSet1
    Left = 525
    Top = 260
  end
  object EPCostChk: TEnteraProvider
    SelectRPC.Attributes = [raIdempotent]
    SelectRPC.Index = 55
    SelectRPC.Name = 'gda_sel_GDREPCDT10'
    SelectRPC.Params = <
      item
        DataType = dtString
        FieldName = 'COST_UNT_NM'
        FieldSize = 20
        FieldType = ftString
        ParamName = 'iCost_Unt_Nm'
        ParamType = ptInput
      end
      item
        DataType = dtInteger
        FieldType = ftInteger
        ParamName = 'Rows'
        ParamType = ptOutput
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'COST_UNT'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'COST_UNT_NM'
        ParamType = ptColumn
      end>
    Server = MainDM.ECGDA
    Left = 660
    Top = 278
  end
  object CDSetCostChk: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'EPCostChk'
    Left = 734
    Top = 278
  end
  object CDSetChk: TClientDataSet
    Aggregates = <>
    Params = <>
    Left = 460
    Top = 315
    object StringField1: TStringField
      FieldName = 'EMP_NO'
      Size = 5
    end
  end
  object EP2: TEnteraProvider
    DeleteRPC.Index = 90
    DeleteRPC.Name = 'gda_del_GDUSERMT'
    DeleteRPC.Params = <
      item
        DataType = dtString
        FieldSize = 5
        FieldType = ftString
        ParamName = 'EMP_NO'
        ParamType = ptOldValue
      end>
    InsertRPC.Index = 76
    InsertRPC.Name = 'gda_ins_GDUSERMT'
    InsertRPC.Params = <
      item
        DataType = dtString
        FieldSize = 5
        FieldType = ftString
        ParamName = 'EMP_NO'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'EMP_NM'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 5
        FieldType = ftString
        ParamName = 'COST_UNT'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 40
        FieldType = ftString
        ParamName = 'COST_UNT_NM'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 1
        FieldType = ftString
        ParamName = 'COST_LEVEL'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 1
        FieldType = ftString
        ParamName = 'AUTHORITY'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 8
        FieldType = ftString
        ParamName = 'PASSWD'
        ParamType = ptNewValue
      end>
    SelectRPC.Attributes = [raIdempotent]
    SelectRPC.Index = 60
    SelectRPC.Name = 'gda_sel_GDUSERMT04'
    SelectRPC.Params = <
      item
        DataType = dtString
        FieldName = 'COST_UNT'
        FieldSize = 5
        FieldType = ftString
        ParamName = 'iCost_Unt'
        ParamType = ptInput
      end
      item
        DataType = dtInteger
        FieldType = ftInteger
        ParamName = 'Rows'
        ParamType = ptOutput
      end
      item
        DataType = dtString
        FieldSize = 5
        FieldType = ftString
        ParamName = 'EMP_NO'
        ParamType = ptColumn
      end
      item
        FieldSize = 20
        FieldType = ftString
        ParamName = 'EMP_NM'
        ParamType = ptColumn
      end
      item
        FieldSize = 5
        FieldType = ftString
        ParamName = 'COST_UNT'
        ParamType = ptColumn
      end
      item
        FieldSize = 40
        FieldType = ftString
        ParamName = 'COST_UNT_NM'
        ParamType = ptColumn
      end
      item
        FieldSize = 1
        FieldType = ftString
        ParamName = 'COST_LEVEL'
        ParamType = ptColumn
      end
      item
        FieldSize = 1
        FieldType = ftString
        ParamName = 'AUTHORITY'
        ParamType = ptColumn
      end
      item
        FieldSize = 8
        FieldType = ftString
        ParamName = 'PASSWD'
        ParamType = ptColumn
      end>
    Server = MainDM.ECGDA
    UpdateRPC.Index = 80
    UpdateRPC.Name = 'gda_upd_GDUSERMT'
    UpdateRPC.Params = <
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'EMP_NM'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 5
        FieldType = ftString
        ParamName = 'COST_UNT'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 40
        FieldType = ftString
        ParamName = 'COST_UNT_NM'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 1
        FieldType = ftString
        ParamName = 'COST_LEVEL'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 1
        FieldType = ftString
        ParamName = 'AUTHORITY'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 8
        FieldType = ftString
        ParamName = 'PASSWD'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 5
        FieldType = ftString
        ParamName = 'EMP_NO'
        ParamType = ptOldValue
      end>
    Left = 355
    Top = 230
  end
  object CDSetCost: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'EPCost'
    ReadOnly = True
    Left = 714
    Top = 215
    object CDSetCostLEVEL: TStringField
      FieldName = 'LEVEL'
    end
    object CDSetCostCOST_UNT: TStringField
      FieldName = 'COST_UNT'
    end
    object CDSetCostCOST_UNT_NM: TStringField
      FieldName = 'COST_UNT_NM'
    end
  end
  object EPCost: TEnteraProvider
    SelectRPC.Attributes = [raIdempotent]
    SelectRPC.Index = 54
    SelectRPC.Name = 'gda_sel_GDREPCDT09'
    SelectRPC.Params = <
      item
        DataType = dtInteger
        FieldType = ftInteger
        ParamName = 'Rows'
        ParamType = ptOutput
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'LEVEL'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'COST_UNT'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'COST_UNT_NM'
        ParamType = ptColumn
      end>
    Server = MainDM.ECGDA
    Left = 655
    Top = 215
  end
  object EP3: TEnteraProvider
    DeleteRPC.Index = 98
    DeleteRPC.Name = 'gda_del_GDUSERMT'
    DeleteRPC.Params = <
      item
        DataType = dtString
        FieldSize = 5
        FieldType = ftString
        ParamName = 'EMP_NO'
        ParamType = ptOldValue
      end>
    InsertRPC.Index = 78
    InsertRPC.Name = 'gda_ins_GDUSERMT'
    InsertRPC.Params = <
      item
        DataType = dtString
        FieldSize = 5
        FieldType = ftString
        ParamName = 'EMP_NO'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'EMP_NM'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 5
        FieldType = ftString
        ParamName = 'COST_UNT'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 40
        FieldType = ftString
        ParamName = 'COST_UNT_NM'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 1
        FieldType = ftString
        ParamName = 'COST_LEVEL'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 1
        FieldType = ftString
        ParamName = 'AUTHORITY'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 8
        FieldType = ftString
        ParamName = 'PASSWD'
        ParamType = ptNewValue
      end>
    SelectRPC.Attributes = [raIdempotent]
    SelectRPC.Index = 68
    SelectRPC.Name = 'gda_sel_GDUSERMT05'
    SelectRPC.Params = <
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'iEmp_Nm'
        ParamType = ptInput
      end
      item
        DataType = dtInteger
        FieldType = ftInteger
        ParamName = 'Rows'
        ParamType = ptOutput
      end
      item
        DataType = dtString
        FieldSize = 5
        FieldType = ftString
        ParamName = 'EMP_NO'
        ParamType = ptColumn
      end
      item
        FieldSize = 20
        FieldType = ftString
        ParamName = 'EMP_NM'
        ParamType = ptColumn
      end
      item
        FieldSize = 5
        FieldType = ftString
        ParamName = 'COST_UNT'
        ParamType = ptColumn
      end
      item
        FieldSize = 40
        FieldType = ftString
        ParamName = 'COST_UNT_NM'
        ParamType = ptColumn
      end
      item
        FieldSize = 1
        FieldType = ftString
        ParamName = 'COST_LEVEL'
        ParamType = ptColumn
      end
      item
        FieldSize = 1
        FieldType = ftString
        ParamName = 'AUTHORITY'
        ParamType = ptColumn
      end
      item
        FieldSize = 8
        FieldType = ftString
        ParamName = 'PASSWD'
        ParamType = ptColumn
      end>
    Server = MainDM.ECGDA
    UpdateRPC.Index = 88
    UpdateRPC.Name = 'gda_upd_GDUSERMT'
    UpdateRPC.Params = <
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'EMP_NM'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 5
        FieldType = ftString
        ParamName = 'COST_UNT'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 40
        FieldType = ftString
        ParamName = 'COST_UNT_NM'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 1
        FieldType = ftString
        ParamName = 'COST_LEVEL'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 1
        FieldType = ftString
        ParamName = 'AUTHORITY'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 8
        FieldType = ftString
        ParamName = 'PASSWD'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 5
        FieldType = ftString
        ParamName = 'EMP_NO'
        ParamType = ptOldValue
      end>
    Left = 355
    Top = 275
  end
  object EP4: TEnteraProvider
    DeleteRPC.Index = 98
    DeleteRPC.Name = 'gda_del_GDUSERMT'
    DeleteRPC.Params = <
      item
        DataType = dtString
        FieldSize = 5
        FieldType = ftString
        ParamName = 'EMP_NO'
        ParamType = ptOldValue
      end>
    InsertRPC.Index = 78
    InsertRPC.Name = 'gda_ins_GDUSERMT'
    InsertRPC.Params = <
      item
        DataType = dtString
        FieldSize = 5
        FieldType = ftString
        ParamName = 'EMP_NO'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'EMP_NM'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 5
        FieldType = ftString
        ParamName = 'COST_UNT'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 40
        FieldType = ftString
        ParamName = 'COST_UNT_NM'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 1
        FieldType = ftString
        ParamName = 'COST_LEVEL'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 1
        FieldType = ftString
        ParamName = 'AUTHORITY'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 8
        FieldType = ftString
        ParamName = 'PASSWD'
        ParamType = ptNewValue
      end>
    SelectRPC.Attributes = [raIdempotent]
    SelectRPC.Index = 64
    SelectRPC.Name = 'gda_sel_GDUSERMT01'
    SelectRPC.Params = <
      item
        DataType = dtString
        FieldName = 'Emp_no'
        FieldSize = 5
        FieldType = ftString
        ParamName = 'iEmp_no'
        ParamType = ptInput
      end
      item
        DataType = dtInteger
        FieldType = ftInteger
        ParamName = 'Rows'
        ParamType = ptOutput
      end
      item
        DataType = dtString
        FieldSize = 5
        FieldType = ftString
        ParamName = 'EMP_NO'
        ParamType = ptColumn
      end
      item
        FieldSize = 20
        FieldType = ftString
        ParamName = 'EMP_NM'
        ParamType = ptColumn
      end
      item
        FieldSize = 5
        FieldType = ftString
        ParamName = 'COST_UNT'
        ParamType = ptColumn
      end
      item
        FieldSize = 40
        FieldType = ftString
        ParamName = 'COST_UNT_NM'
        ParamType = ptColumn
      end
      item
        FieldSize = 1
        FieldType = ftString
        ParamName = 'COST_LEVEL'
        ParamType = ptColumn
      end
      item
        FieldSize = 1
        FieldType = ftString
        ParamName = 'AUTHORITY'
        ParamType = ptColumn
      end
      item
        FieldSize = 8
        FieldType = ftString
        ParamName = 'PASSWD'
        ParamType = ptColumn
      end>
    Server = MainDM.ECGDA
    UpdateRPC.Index = 88
    UpdateRPC.Name = 'gda_upd_GDUSERMT'
    UpdateRPC.Params = <
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'EMP_NM'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 5
        FieldType = ftString
        ParamName = 'COST_UNT'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 40
        FieldType = ftString
        ParamName = 'COST_UNT_NM'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 1
        FieldType = ftString
        ParamName = 'COST_LEVEL'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 1
        FieldType = ftString
        ParamName = 'AUTHORITY'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 8
        FieldType = ftString
        ParamName = 'PASSWD'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 5
        FieldType = ftString
        ParamName = 'EMP_NO'
        ParamType = ptOldValue
      end>
    Left = 355
    Top = 320
  end
  object PopupMenu1: TPopupMenu
    Left = 252
    Top = 245
    object N1: TMenuItem
      Caption = '조회'
      OnClick = N1Click
    end
    object N2: TMenuItem
      Caption = '추가'
      OnClick = N2Click
    end
    object N3: TMenuItem
      Caption = '저장'
      OnClick = N3Click
    end
    object N4: TMenuItem
      Caption = '삭제'
      OnClick = N4Click
    end
    object N5: TMenuItem
      Caption = '-'
    end
    object N6: TMenuItem
      Caption = '종료'
      OnClick = N6Click
    end
  end
  object EPInsa: TEnteraProvider
    SelectRPC.Attributes = [raIdempotent]
    SelectRPC.Index = 3
    SelectRPC.Name = 'gdb_sel_GAINSAMT01'
    SelectRPC.Params = <
      item
        DataType = dtString
        FieldName = 'A.ID'
        FieldSize = 20
        FieldType = ftString
        ParamName = 'iID'
        ParamType = ptInput
      end
      item
        DataType = dtInteger
        FieldType = ftInteger
        ParamName = 'Rows'
        ParamType = ptOutput
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'NM'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'DEPT_CD'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 50
        FieldType = ftString
        ParamName = 'DEPT_NM'
        ParamType = ptColumn
      end>
    Server = MainDM.ECGDB
    Left = 464
    Top = 424
  end
  object CDSetInsa: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'EPInsa'
    Left = 512
    Top = 424
    object CDSetInsaNM: TStringField
      FieldName = 'NM'
    end
    object CDSetInsaDEPT_CD: TStringField
      FieldName = 'DEPT_CD'
    end
    object CDSetInsaDEPT_NM: TStringField
      FieldName = 'DEPT_NM'
      Size = 50
    end
  end
  object EPInsaB: TEnteraProvider
    SelectRPC.Attributes = [raIdempotent]
    SelectRPC.Index = 4
    SelectRPC.Name = 'gdb_sel_GAINSABT01'
    SelectRPC.Params = <
      item
        DataType = dtString
        FieldName = 'A.ID'
        FieldSize = 20
        FieldType = ftString
        ParamName = 'iID'
        ParamType = ptInput
      end
      item
        DataType = dtInteger
        FieldType = ftInteger
        ParamName = 'Rows'
        ParamType = ptOutput
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'NM'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'DEPT_CD'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 50
        FieldType = ftString
        ParamName = 'DEPT_NM'
        ParamType = ptColumn
      end>
    Server = MainDM.ECGDB
    Left = 464
    Top = 480
  end
  object CDSetInsaB: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'EPInsaB'
    Left = 512
    Top = 480
    object CDSetInsaBNM: TStringField
      FieldName = 'NM'
    end
    object CDSetInsaBDEPT_CD: TStringField
      FieldName = 'DEPT_CD'
    end
    object CDSetInsaBDEPT_NM: TStringField
      FieldName = 'DEPT_NM'
      Size = 50
    end
  end
end
