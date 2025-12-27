object GC9003S1: TGC9003S1
  Left = 338
  Top = 131
  BorderStyle = bsSingle
  Caption = 'GC9003S1 '#44592#52488#53076#46300' '#51312#54924
  ClientHeight = 439
  ClientWidth = 316
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  OnClose = FormClose
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object DBGrid1: TDBGrid
    Left = 5
    Top = 48
    Width = 304
    Height = 344
    DataSource = DS_Like
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = #44404#47548#52404
    Font.Style = []
    ImeName = #54620#44397#50612'('#54620#44544')'
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
    ParentFont = False
    TabOrder = 1
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    OnDblClick = DBGrid1DblClick
    Columns = <
      item
        Color = clInfoBk
        Expanded = False
        FieldName = 'DEPT_CD'
        Title.Alignment = taCenter
        Title.Caption = #48512#49436#53076#46300
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -13
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Width = 88
        Visible = True
      end
      item
        Color = clInfoBk
        Expanded = False
        FieldName = 'DEPT_NM'
        Title.Alignment = taCenter
        Title.Caption = #48512#49436#47749
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -13
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Width = 182
        Visible = True
      end>
  end
  object bbt_Exit: TBitBtn
    Left = 212
    Top = 400
    Width = 87
    Height = 32
    Caption = #51333#47308'(&X)'
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = #44404#47548#52404
    Font.Style = []
    ParentFont = False
    TabOrder = 0
    OnClick = bbt_ExitClick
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
  object rg_Search: TRadioGroup
    Left = 6
    Top = 4
    Width = 122
    Height = 37
    Columns = 2
    DragCursor = crDefault
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = #44404#47548#52404
    Font.Style = []
    ItemIndex = 1
    Items.Strings = (
      #53076#46300
      #51060#47492)
    ParentFont = False
    TabOrder = 2
    OnClick = rg_SearchClick
    OnExit = rg_SearchExit
  end
  object ed_Search: TEdit
    Left = 136
    Top = 18
    Width = 125
    Height = 23
    CharCase = ecUpperCase
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clWindowText
    Font.Height = -15
    Font.Name = #44404#47548#52404
    Font.Style = []
    ImeMode = imSHanguel
    ImeName = #54620#44397#50612'('#54620#44544')'
    ParentFont = False
    TabOrder = 3
    OnKeyDown = ed_SearchKeyDown
  end
  object bbt_Search: TBitBtn
    Left = 266
    Top = 13
    Width = 43
    Height = 29
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = #44404#47548#52404
    Font.Style = []
    ParentFont = False
    TabOrder = 4
    OnClick = bbt_SearchClick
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
  object Bbt_Sel: TBitBtn
    Left = 28
    Top = 401
    Width = 87
    Height = 32
    Caption = #49440#53469
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = #44404#47548#52404
    Font.Style = []
    ParentFont = False
    TabOrder = 5
    OnClick = Bbt_SelClick
    Glyph.Data = {
      76010000424D7601000000000000760000002800000020000000100000000100
      04000000000000010000120B0000120B00001000000000000000000000000000
      800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
      FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00555555555555
      555555555555555555555555555555555555555555FF55555555555559055555
      55555555577FF5555555555599905555555555557777F5555555555599905555
      555555557777FF5555555559999905555555555777777F555555559999990555
      5555557777777FF5555557990599905555555777757777F55555790555599055
      55557775555777FF5555555555599905555555555557777F5555555555559905
      555555555555777FF5555555555559905555555555555777FF55555555555579
      05555555555555777FF5555555555557905555555555555777FF555555555555
      5990555555555555577755555555555555555555555555555555}
    NumGlyphs = 2
  end
  object CDSet_like: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'EP_like'
    ReadOnly = True
    Left = 72
    Top = 135
    object CDSet_likeDEPT_CD: TStringField
      DisplayWidth = 13
      FieldName = 'DEPT_CD'
      Size = 13
    end
    object CDSet_likeDEPT_NM: TStringField
      FieldName = 'DEPT_NM'
      Size = 50
    end
  end
  object DS_Like: TDataSource
    DataSet = CDSet_like
    Left = 120
    Top = 135
  end
  object EP_like: TEnteraProvider
    SelectRPC.Attributes = [raIdempotent]
    SelectRPC.Index = 99
    SelectRPC.Name = 'gca_sel_CCDEPART1'
    SelectRPC.Params = <
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'DEPTCD'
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
        FieldSize = 13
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
    Left = 32
    Top = 135
  end
  object EP_Nm: TEnteraProvider
    SelectRPC.Attributes = [raIdempotent]
    SelectRPC.Index = 100
    SelectRPC.Name = 'gca_sel_CCDEPART2'
    SelectRPC.Params = <
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'I_DEPT_NM'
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
        FieldSize = 13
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
    Left = 32
    Top = 178
  end
end
