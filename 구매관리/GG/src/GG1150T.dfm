object GG1150S0: TGG1150S0
  Left = 434
  Top = 199
  Width = 541
  Height = 364
  Caption = 'GG1150S0-부품사용내역 조회'
  Color = clBtnFace
  Font.Charset = HANGEUL_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = '굴림'
  Font.Style = []
  FormStyle = fsMDIChild
  OldCreateOrder = False
  Position = poScreenCenter
  Visible = True
  OnClose = FormClose
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Panel1: TPanel
    Left = 0
    Top = 291
    Width = 533
    Height = 46
    Align = alBottom
    BevelInner = bvLowered
    TabOrder = 0
    object bbt_Exit: TBitBtn
      Left = 213
      Top = 6
      Width = 89
      Height = 34
      Caption = '종료(&X)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = '굴림'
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
      NumGlyphs = 2
      Spacing = 7
    end
  end
  object DBGrid1: TDBGrid
    Left = 0
    Top = 0
    Width = 533
    Height = 291
    Align = alClient
    DataSource = DS_PART
    ImeName = '한국어(한글)'
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
    TabOrder = 1
    TitleFont.Charset = HANGEUL_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -13
    TitleFont.Name = '굴림'
    TitleFont.Style = []
    Columns = <
      item
        Expanded = False
        FieldName = 'PARTS_NM'
        Title.Alignment = taCenter
        Title.Caption = '부품명'
        Width = 244
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'USE_QTY'
        Title.Alignment = taCenter
        Title.Caption = '수량'
        Width = 68
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'PRC'
        Title.Alignment = taCenter
        Title.Caption = '단가'
        Width = 94
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'calmony'
        Title.Alignment = taCenter
        Title.Caption = '금액'
        Width = 84
        Visible = True
      end>
  end
  object EP_PART: TEnteraProvider
    SelectRPC.Attributes = [raIdempotent]
    SelectRPC.Index = 49
    SelectRPC.Name = 'gga_sel_GGRPMODT1150'
    SelectRPC.Params = <
      item
        DataType = dtString
        FieldName = 'EQUIP_MGTNO'
        FieldSize = 20
        FieldType = ftString
        ParamName = 'I_EQUIP_MGTNO'
        ParamType = ptInput
      end
      item
        DataType = dtString
        FieldName = 'REQ_NO'
        FieldSize = 20
        FieldType = ftString
        ParamName = 'I_REQ_NO'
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
        FieldSize = 50
        FieldType = ftString
        ParamName = 'PARTS_NM'
        ParamType = ptColumn
      end
      item
        DataType = dtInteger
        FieldType = ftInteger
        ParamName = 'USE_QTY'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'UNT'
        ParamType = ptColumn
      end
      item
        DataType = dtDouble
        FieldType = ftFloat
        ParamName = 'PRC'
        ParamType = ptColumn
      end>
    Server = GGDMS.EC1
    Left = 64
    Top = 158
  end
  object CDSET_PART: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'EP_PART'
    OnCalcFields = CDSET_PARTCalcFields
    Left = 128
    Top = 158
    object CDSET_PARTcalmony: TFloatField
      FieldKind = fkCalculated
      FieldName = 'calmony'
      DisplayFormat = '#,##0'
      Calculated = True
    end
    object CDSET_PARTPARTS_NM: TStringField
      FieldName = 'PARTS_NM'
      Size = 50
    end
    object CDSET_PARTUSE_QTY: TIntegerField
      FieldName = 'USE_QTY'
      DisplayFormat = '#,##0'
    end
    object CDSET_PARTUNT: TStringField
      FieldName = 'UNT'
    end
    object CDSET_PARTPRC: TFloatField
      FieldName = 'PRC'
      DisplayFormat = '#,##0'
    end
  end
  object DS_PART: TDataSource
    DataSet = CDSET_PART
    Left = 200
    Top = 158
  end
end
