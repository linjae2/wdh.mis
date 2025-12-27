object GE8203S0: TGE8203S0
  Left = 252
  Top = 157
  BorderStyle = bsSingle
  Caption = 'GE8203S0-'#51228#51312#54924#49324#51312#54924
  ClientHeight = 576
  ClientWidth = 938
  Color = clBtnFace
  Font.Charset = HANGEUL_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = #44404#47548#52404
  Font.Style = []
  FormStyle = fsMDIChild
  OldCreateOrder = True
  Position = poScreenCenter
  Visible = True
  OnClose = FormClose
  PixelsPerInch = 96
  TextHeight = 13
  object DBGrid1: TDBGrid
    Left = 0
    Top = 68
    Width = 377
    Height = 508
    Align = alLeft
    DataSource = DS_Mak_Cd
    ImeName = #54620#44397#50612'('#54620#44544')'
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
    TabOrder = 1
    TitleFont.Charset = HANGEUL_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -13
    TitleFont.Name = #44404#47548#52404
    TitleFont.Style = []
    Columns = <
      item
        Expanded = False
        FieldName = 'MAKER_CD'
        Title.Alignment = taCenter
        Title.Caption = #53076#46300
        Width = 51
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'MAKER_NM'
        Title.Alignment = taCenter
        Title.Caption = #51228#51312#54924#49324' '#47749
        Width = 149
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'MGT_DEPT_CD'
        Title.Alignment = taCenter
        Title.Caption = #44288#47532#48512#49436
        Width = 75
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'CalNatNm'
        Title.Alignment = taCenter
        Title.Caption = #44397#51201
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clBlack
        Title.Font.Height = -13
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = []
        Width = 76
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'NAT_YN'
        Visible = False
      end>
  end
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 938
    Height = 68
    Align = alTop
    BevelInner = bvLowered
    TabOrder = 0
    object rg_QuerySeq: TRadioGroup
      Left = 22
      Top = 10
      Width = 145
      Height = 41
      Caption = #51312#54924#49692#49436
      Columns = 2
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ItemIndex = 0
      Items.Strings = (
        #53076#46300
        #51060#47492)
      ParentFont = False
      TabOrder = 0
      OnClick = rg_QuerySeqClick
    end
    object bbt_Exit: TBitBtn
      Left = 828
      Top = 10
      Width = 96
      Height = 46
      Caption = #51333#47308
      TabOrder = 2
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
    object bbt_Query: TBitBtn
      Left = 605
      Top = 10
      Width = 96
      Height = 46
      Caption = #51312#54924
      TabOrder = 1
      OnClick = bbt_QueryClick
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
    object Edit_Srch: TEdit
      Left = 184
      Top = 24
      Width = 121
      Height = 21
      CharCase = ecUpperCase
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 3
      OnKeyPress = Edit_SrchKeyPress
    end
  end
  object DBGrid2: TDBGrid
    Left = 377
    Top = 68
    Width = 561
    Height = 508
    Align = alClient
    DataSource = DS_Mtr
    ImeName = #54620#44397#50612'('#54620#44544')'
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
    TabOrder = 2
    TitleFont.Charset = HANGEUL_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -13
    TitleFont.Name = #44404#47548#52404
    TitleFont.Style = []
    Columns = <
      item
        Color = clWhite
        Expanded = False
        FieldName = 'MtrCd'
        Title.Alignment = taCenter
        Title.Caption = #47932#54408#53076#46300
        Width = 85
        Visible = True
      end
      item
        Color = clWhite
        Expanded = False
        FieldName = 'MTR_SUBCD'
        Title.Caption = #48512#53076#46300
        Width = 51
        Visible = True
      end
      item
        Color = clWhite
        Expanded = False
        FieldName = 'MTR_NM_KOR'
        Title.Alignment = taCenter
        Title.Caption = #47932#54408#47749
        Width = 119
        Visible = True
      end
      item
        Color = clWhite
        Expanded = False
        FieldName = 'SZ'
        Title.Alignment = taCenter
        Title.Caption = #44508#44201
        Width = 49
        Visible = True
      end
      item
        Color = clWhite
        Expanded = False
        FieldName = 'UNT'
        Title.Alignment = taCenter
        Title.Caption = #45800#50948
        Width = 39
        Visible = True
      end
      item
        Color = clWhite
        Expanded = False
        FieldName = 'VENDOR_NM'
        Title.Alignment = taCenter
        Title.Caption = #44144#47000#52376#47749
        Width = 79
        Visible = True
      end>
  end
  object DS_Mak_Cd: TDataSource
    DataSet = CDSet_Mak_Cd
    OnDataChange = DS_Mak_CdDataChange
    Left = 224
    Top = 120
  end
  object DS_Mak_Nm: TDataSource
    DataSet = CDSet_Mak_Nm
    OnDataChange = DS_Mak_NmDataChange
    Left = 216
    Top = 224
  end
  object DS_Mtr: TDataSource
    DataSet = CDSet_Mtr
    Left = 704
    Top = 160
  end
  object CDSet_Mak_Cd: TADOQuery
    Connection = DM0.ADOConnection1
    CursorType = ctStatic
    OnCalcFields = CDSet_Mak_CdCalcFields
    EnableBCD = False
    Parameters = <>
    Left = 144
    Top = 120
    object CDSet_Mak_CdMAKER_CD: TStringField
      FieldName = 'MAKER_CD'
      Size = 5
    end
    object CDSet_Mak_CdMAKER_NM: TStringField
      FieldName = 'MAKER_NM'
      Size = 40
    end
    object CDSet_Mak_CdNAT_YN: TStringField
      FieldName = 'NAT_YN'
      Size = 1
    end
    object CDSet_Mak_CdMGT_DEPT_CD: TStringField
      FieldName = 'MGT_DEPT_CD'
      Size = 5
    end
    object CDSet_Mak_CdCalNatNm: TStringField
      FieldKind = fkCalculated
      FieldName = 'CalNatNm'
      LookupCache = True
      Calculated = True
    end
  end
  object CDSet_Mak_Nm: TADOQuery
    Connection = DM0.ADOConnection1
    CursorType = ctStatic
    OnCalcFields = CDSet_Mak_NmCalcFields
    EnableBCD = False
    Parameters = <>
    Left = 144
    Top = 232
    object CDSet_Mak_NmMAKER_CD: TStringField
      FieldName = 'MAKER_CD'
      Size = 5
    end
    object CDSet_Mak_NmMAKER_NM: TStringField
      FieldName = 'MAKER_NM'
      Size = 40
    end
    object CDSet_Mak_NmNAT_YN: TStringField
      FieldName = 'NAT_YN'
      Size = 1
    end
    object CDSet_Mak_NmMGT_DEPT_CD: TStringField
      FieldName = 'MGT_DEPT_CD'
      Size = 5
    end
    object CDSet_Mak_NmCalNatNm: TStringField
      FieldKind = fkCalculated
      FieldName = 'CalNatNm'
      Calculated = True
    end
  end
  object CDSet_Mtr: TADOQuery
    Connection = DM0.ADOConnection1
    CursorType = ctStatic
    OnCalcFields = CDSet_MtrCalcFields
    EnableBCD = False
    Parameters = <>
    Left = 632
    Top = 168
    object CDSet_MtrMtrCd: TStringField
      FieldKind = fkCalculated
      FieldName = 'MtrCd'
      Calculated = True
    end
    object CDSet_MtrASSET_CLS: TStringField
      FieldName = 'ASSET_CLS'
      Size = 1
    end
    object CDSet_MtrMTR_CD: TStringField
      FieldName = 'MTR_CD'
      Size = 7
    end
    object CDSet_MtrMTR_SUBCD: TStringField
      FieldName = 'MTR_SUBCD'
      Size = 2
    end
    object CDSet_MtrVENDOR_NM: TStringField
      FieldName = 'VENDOR_NM'
      Size = 60
    end
    object CDSet_MtrMTR_NM_KOR: TStringField
      FieldName = 'MTR_NM_KOR'
      Size = 50
    end
    object CDSet_MtrSZ: TStringField
      FieldName = 'SZ'
      Size = 30
    end
    object CDSet_MtrUNT: TStringField
      FieldName = 'UNT'
      Size = 4
    end
  end
end
