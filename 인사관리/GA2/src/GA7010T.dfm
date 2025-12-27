object GA7010S: TGA7010S
  Left = 534
  Top = 213
  BorderStyle = bsSingle
  Caption = 'GA7010S '#44368#50977#50672#44396#48512' '#52292#50857#51221#48372#52636#47141
  ClientHeight = 339
  ClientWidth = 370
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  FormStyle = fsMDIChild
  OldCreateOrder = False
  Position = poScreenCenter
  Visible = True
  OnClose = FormClose
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object rg_1: TRadioGroup
    Left = 0
    Top = 61
    Width = 370
    Height = 259
    Align = alClient
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clNavy
    Font.Height = -13
    Font.Name = #44404#47548#52404
    Font.Style = [fsBold]
    ItemIndex = 0
    Items.Strings = (
      #51204#51076#51032#49324' '#51116#51649#54788#54889
      #51064#53556#54633#44201#51088' '#47749#45800
      #51204#44277#51032'('#51064#53556')'#51648#50896' '#48143' '#54633#44201#54788#54889
      #51204#44277#51032'('#47112#51648#45912#53944')'#51648#50896' '#48143' '#54633#44201#54788#54889
      #51204#44277#51032' '#51648#50896#54788#54889'('#44284#48324#53685#44228')'
      #51204#44277#51032' '#51648#50896#54788#54889)
    ParentFont = False
    TabOrder = 0
  end
  object gbbx_1: TGroupBox
    Left = 0
    Top = 0
    Width = 370
    Height = 61
    Align = alTop
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clNavy
    Font.Height = -13
    Font.Name = #44404#47548#52404
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 1
    object Label13: TLabel
      Left = 5
      Top = 28
      Width = 30
      Height = 13
      Caption = #45380#46020
    end
    object sped_Year: TSpinEdit
      Left = 37
      Top = 23
      Width = 62
      Height = 22
      MaxLength = 4
      MaxValue = 2090
      MinValue = 1990
      TabOrder = 0
      Value = 2004
    end
    object bbt_close: TBitBtn
      Left = 275
      Top = 20
      Width = 85
      Height = 30
      Caption = #51333#47308'(&X)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 1
      OnClick = bbt_closeClick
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
    object bbt_print: TBitBtn
      Tag = 2
      Left = 189
      Top = 20
      Width = 85
      Height = 30
      Caption = #51064#49604'(&P)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 2
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000130B0000130B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00300000000000
        00033FFFFFFFFFFFFFFF0888888888888880777777777777777F088888888888
        8880777777777777777F0000000000000000FFFFFFFFFFFFFFFF0F8F8F8F8F8F
        8F80777777777777777F08F8F8F8F8F8F9F0777777777777777F0F8F8F8F8F8F
        8F807777777777777F7F0000000000000000777777777777777F3330FFFFFFFF
        03333337F3FFFF3F7F333330F0000F0F03333337F77773737F333330FFFFFFFF
        03333337F3FF3FFF7F333330F00F000003333337F773777773333330FFFF0FF0
        33333337F3FF7F3733333330F08F0F0333333337F7737F7333333330FFFF0033
        33333337FFFF7733333333300000033333333337777773333333}
      NumGlyphs = 2
    end
    object bbt_Preview: TBitBtn
      Tag = 1
      Left = 104
      Top = 20
      Width = 85
      Height = 30
      Caption = #48120#47532#48372#44592
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 3
      OnClick = bbt_PreviewClick
      Glyph.Data = {
        6E040000424D6E04000000000000360000002800000013000000120000000100
        18000000000038040000CE0E0000C40E00000000000000000000BFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBF000000BFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF00000000
        7F7F000000BFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000007F7F7F7F00BFBF
        BFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBF000000007F7F7F7F00BFBFBFBFBFBFBFBFBF
        BFBFBF000000BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBF000000007F7F7F7F00BFBFBFBFBFBFBFBFBFBFBFBFBFBFBF00
        0000BFBFBFBFBFBFBFBFBFBFBFBF0000000000000000000000007F7F7FBFBFBF
        000000FFFFFF7F7F00BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000BFBF
        BFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBF0000000000007F7F0000
        0000BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBF
        000000BFBFBFFFFF00FFFFFFFFFFFFFFFFFFFFFF00000000000000BFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBF000000BFBFBFFF
        FF00FFFF00BFBFBF7F7F007F7F00FFFFFFFFFF000000007F7F7FBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBF000000FFFF00FFFF00FFFF
        00FFFF00FFFF00BFBFBF7F7F00FFFFFFBFBFBF000000BFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBF000000BFBFBF000000FFFF00FFFFFFFFFF00FFFF00
        FFFF00FFFF007F7F00FFFFFFBFBFBF000000BFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBF000000BFBFBF000000FFFF00FFFFFFFFFF00FFFF00FFFFFFFF
        FF00BFBFBFFFFFFFBFBFBF000000BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBF000000BFBFBFBFBFBFBFBFBFFFFF00FFFFFFFFFF00FFFF00FFFF00FFFF
        00FFFF00000000000000BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF00
        0000BFBFBF000000000000BFBFBFFFFF00FFFFFFFFFFFFFFFFFFFFFF00BFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000BFBF
        BFBFBFBF000000000000BFBFBFFFFF00FFFF00BFBFBFBFBFBF000000BFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBF
        BFBFBF000000BFBFBF000000000000000000000000BFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000}
    end
  end
  object Panel5: TPanel
    Left = 0
    Top = 62
    Width = 87
    Height = 16
    BevelOuter = bvNone
    Caption = #52636#47141#47932#44396#48516
    Color = clNavy
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clWhite
    Font.Height = -13
    Font.Name = #44404#47548#52404
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 2
  end
  object Panel1: TPanel
    Left = 0
    Top = -1
    Width = 88
    Height = 19
    BevelOuter = bvNone
    Caption = #52636#47141#51312#44148
    Color = clNavy
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clWhite
    Font.Height = -13
    Font.Name = #44404#47548#52404
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 3
  end
  object pl_Wait2: TPanel
    Left = 29
    Top = 150
    Width = 253
    Height = 56
    BevelInner = bvLowered
    BevelWidth = 2
    Color = 8421631
    TabOrder = 4
    Visible = False
    object Label17: TLabel
      Left = 77
      Top = 23
      Width = 160
      Height = 13
      Caption = #51088#47308#51312#54924' '#51473' '#51077#45768#45796'...'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Animate1: TAnimate
      Left = 17
      Top = 5
      Width = 16
      Height = 16
      Active = True
      CommonAVI = aviFindComputer
      StopFrame = 8
    end
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 320
    Width = 370
    Height = 19
    Panels = <>
  end
  object DS7200: TDataSource
    DataSet = CDSet7200R
    Left = 234
    Top = 87
  end
  object DS7570: TDataSource
    DataSet = CDSet7570R
    Left = 236
    Top = 148
  end
  object DS7560: TDataSource
    DataSet = CDSet7560R
    Left = 236
    Top = 193
  end
  object DS7530: TDataSource
    DataSet = CDSet7530R
    Left = 106
    Top = 87
  end
  object DS7520: TDataSource
    DataSet = CDSet7520R
    Left = 104
    Top = 135
  end
  object DS7510: TDataSource
    DataSet = CDSet7510R
    Left = 104
    Top = 187
  end
  object CDSet7200R: TADOQuery
    Connection = GADMCOS.ADOConn
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT'
      '   YR,'#9'        '
      '   EXMNO,'#9'    '
      '   PY_YN,'#9#9'  '
      '   SDEPT_CLS,'#9
      '   SUB_RESID,'#9
      '   NM,'#9#9'      '
      '   SEX_CLS,'#9'  '
      '   SSN,'#9#9'    '
      '   SCHOOL_CD,'#9
      '   GSCHOOL_NM,'#9
      '   DOC_LIC_DTE,'
      '   MIL_DIS_DTE,'
      '   APPOINT_DTE,'
      '   BONYN,'#9#9'  '
      '   ASSESS_RSLT '
      'FROM GAFELLOT ')
    Left = 178
    Top = 88
    object CDSet7200RYR: TStringField
      FieldName = 'YR'
    end
    object CDSet7200REXMNO: TStringField
      FieldName = 'EXMNO'
    end
    object CDSet7200RPY_YN: TStringField
      FieldName = 'PY_YN'
    end
    object CDSet7200RSDEPT_CLS: TStringField
      FieldName = 'SDEPT_CLS'
    end
    object CDSet7200RSUB_RESID: TStringField
      FieldName = 'SUB_RESID'
    end
    object CDSet7200RNM: TStringField
      FieldName = 'NM'
    end
    object CDSet7200RSSN: TStringField
      FieldName = 'SSN'
    end
    object CDSet7200RSEX_CLS: TStringField
      FieldName = 'SEX_CLS'
    end
    object CDSet7200RSCHOOL_CD: TStringField
      FieldName = 'SCHOOL_CD'
    end
    object CDSet7200RGSCHOOL_NM: TStringField
      FieldName = 'GSCHOOL_NM'
    end
    object CDSet7200RDOC_LIC_DTE: TStringField
      FieldName = 'DOC_LIC_DTE'
    end
    object CDSet7200RMIL_DIS_DTE: TStringField
      FieldName = 'MIL_DIS_DTE'
    end
    object CDSet7200RAPPOINT_DTE: TStringField
      FieldName = 'APPOINT_DTE'
    end
    object CDSet7200RBONYN: TStringField
      FieldName = 'BONYN'
    end
    object CDSet7200RASSESS_RSLT: TStringField
      FieldName = 'ASSESS_RSLT'
    end
    object CDSet7200RLu_DEPT_CD: TStringField
      FieldKind = fkLookup
      FieldName = 'Lu_DEPT_CD'
      LookupDataSet = GADMCOS.CDSet009
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'SDEPT_CLS'
      Size = 50
      Lookup = True
    end
  end
  object CDSet7570R: TADOQuery
    Connection = GADMCOS.ADOConn
    CursorType = ctStatic
    OnCalcFields = CDSet7570RCalcFields
    Parameters = <>
    SQL.Strings = (
      'SELECT'
      '    ADDPTS2,'
      '    ADDR2,'
      '    ADDR,'
      '    HPHONE_NO,'
      '    PAGER_NO,'
      '    YR,'#9'/*Y*/'#9'/*'#45380#46020'*/'
      '    EXMNO,'#9'/*Y*/'#9'/*'#49688#54744#48264#54840'*/'
      '    NM,'#9#9'/*'#49457#47749'*/'
      '    SSN,'#9#9'/*'#51452#48124#46321#47197#48264#54840'*/'
      '    SCHOOL,'#9#9'/*'#52636#49888#44368#53076#46300'*/'
      '    GRAD_YR,'#9#9
      '    ISNULL(MED_CLG_RSLT, 0)'#9'MED_CLG_RSLT,'#9#9
      '    ISNULL(CONV_PTS, 0)'#9'  CONV_PTS,'#9#9
      '    ISNULL(NT_PTS, 0)'#9'  NT_PTS,'#9#9
      '    ISNULL(NT_CONV, 0)'#9'  NT_CONV,'#9#9
      '    ISNULL(REAL_PTS, 0)'#9'  REAL_PTS,'#9#9
      '    ISNULL(INTV_RSLT, 0)  INTV_RSLT,'#9#9
      '    ISNULL(ADDPTS, 0)'#9'  ADDPTS,'#9#9
      '    ISNULL(T_PT, 0)'#9'      T_PT,'#9#9
      '    MIL_CLS,'#9#9
      '    ISNULL(RKNG_GRP,0)'#9'  RKNG_GRP,'#9#9
      '    ISNULL(RKNG_TOTAL, 0) RKNG_TOTAL,'#9#9
      '    ASSESS_RSLT'#9#9#9
      'FROM GAINAPPT'#9)
    Left = 184
    Top = 150
    object CDSet7570RCa_MIL_CLS: TStringField
      FieldKind = fkCalculated
      FieldName = 'Ca_MIL_CLS'
      Size = 6
      Calculated = True
    end
    object CDSet7570RCa_MIL_CLS2: TStringField
      FieldKind = fkCalculated
      FieldName = 'Ca_MIL_CLS2'
      Size = 6
      Calculated = True
    end
    object CDSet7570RADDPTS2: TBCDField
      FieldName = 'ADDPTS2'
      Precision = 6
      Size = 2
    end
    object CDSet7570RADDR2: TStringField
      FieldName = 'ADDR2'
      Size = 100
    end
    object CDSet7570RADDR: TStringField
      FieldName = 'ADDR'
      Size = 50
    end
    object CDSet7570RHPHONE_NO: TStringField
      FieldName = 'HPHONE_NO'
    end
    object CDSet7570RPAGER_NO: TStringField
      FieldName = 'PAGER_NO'
    end
    object CDSet7570RYR: TStringField
      FieldName = 'YR'
      Size = 4
    end
    object CDSet7570REXMNO: TStringField
      FieldName = 'EXMNO'
    end
    object CDSet7570RNM: TStringField
      FieldName = 'NM'
      Size = 10
    end
    object CDSet7570RSSN: TStringField
      FieldName = 'SSN'
      Size = 13
    end
    object CDSet7570RSCHOOL: TStringField
      FieldName = 'SCHOOL'
    end
    object CDSet7570RGRAD_YR: TStringField
      FieldName = 'GRAD_YR'
    end
    object CDSet7570RMED_CLG_RSLT: TBCDField
      FieldName = 'MED_CLG_RSLT'
      Precision = 10
      Size = 2
    end
    object CDSet7570RCONV_PTS: TBCDField
      FieldName = 'CONV_PTS'
      Precision = 12
      Size = 0
    end
    object CDSet7570RNT_PTS: TBCDField
      FieldName = 'NT_PTS'
      Precision = 12
      Size = 0
    end
    object CDSet7570RNT_CONV: TBCDField
      FieldName = 'NT_CONV'
      Precision = 12
      Size = 0
    end
    object CDSet7570RREAL_PTS: TBCDField
      FieldName = 'REAL_PTS'
      Precision = 12
      Size = 0
    end
    object CDSet7570RINTV_RSLT: TBCDField
      FieldName = 'INTV_RSLT'
      Precision = 12
      Size = 0
    end
    object CDSet7570RADDPTS: TBCDField
      FieldName = 'ADDPTS'
      Precision = 12
      Size = 0
    end
    object CDSet7570RT_PT: TBCDField
      FieldName = 'T_PT'
      Precision = 10
      Size = 2
    end
    object CDSet7570RMIL_CLS: TStringField
      FieldName = 'MIL_CLS'
    end
    object CDSet7570RRKNG_GRP: TBCDField
      FieldName = 'RKNG_GRP'
      Precision = 12
      Size = 0
    end
    object CDSet7570RRKNG_TOTAL: TBCDField
      FieldName = 'RKNG_TOTAL'
      Precision = 12
      Size = 0
    end
    object CDSet7570RASSESS_RSLT: TStringField
      FieldName = 'ASSESS_RSLT'
      Size = 10
    end
  end
  object CDSet7560R: TADOQuery
    Connection = GADMCOS.ADOConn
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT'
      '    ISNULL(G.CNT0, 0)  CNT0,'
      '    ISNULL(A.CNT1, 0)  CNT1,'
      '    ISNULL(B.CNT2, 0)  CNT2,'
      '    ISNULL(C.CNT3, 0)  CNT3,'
      '    ISNULL(D.CNT4, 0)  CNT4,'
      '    ISNULL(E.CNT5, 0)  CNT5,'
      '    ISNULL(F.CNT6, 0)  CNT6,'
      '    ISNULL(A.CNT1+B.CNT2+C.CNT3+D.CNT4+E.CNT5+F.CNT6, 0)  TOTAL'
      'FROM'
      
        '(SELECT COUNT(EXMNO) CNT1 FROM GAINAPPT  WHERE MIL_CLS = '#39#44400#39' AND' +
        ' YR = '#39'2004'#39') A,'
      
        '(SELECT COUNT(EXMNO) CNT2 FROM GAINAPPT  WHERE MIL_CLS = '#39#48708#39' AND' +
        ' YR = '#39'2004'#39') B,'
      
        '(SELECT COUNT(EXMNO) CNT3 FROM GAINAPPT  WHERE ASSESS_RSLT = '#39'Y'#39 +
        ' AND MIL_CLS = '#39#44400#39' AND YR = '#39'2004'#39') C,'
      
        '(SELECT COUNT(EXMNO) CNT4 FROM GAINAPPT  WHERE ASSESS_RSLT = '#39'Y'#39 +
        ' AND MIL_CLS = '#39#48708#39' AND YR = '#39'2004'#39') D,'
      
        '(SELECT COUNT(EXMNO) CNT5 FROM GAINAPPT  WHERE ASSESS_RSLT = '#39'N'#39 +
        ' AND MIL_CLS = '#39#44400#39' AND YR = '#39'2004'#39') E,'
      
        '(SELECT COUNT(EXMNO) CNT6 FROM GAINAPPT  WHERE ASSESS_RSLT = '#39'N'#39 +
        ' AND MIL_CLS = '#39#48708#39' AND YR = '#39'2004'#39') F,'
      
        '(SELECT ISNULL((GUNBO+BGUNBO),0) CNT0 FROM GARESAGT WHERE YR = '#39 +
        '2004'#39' AND DEPT_CD = '#39'RTO'#39') G')
    Left = 185
    Top = 201
    object CDSet7560RCNT0: TBCDField
      FieldName = 'CNT0'
      Precision = 13
      Size = 0
    end
    object CDSet7560RCNT1: TIntegerField
      FieldName = 'CNT1'
    end
    object CDSet7560RCNT2: TIntegerField
      FieldName = 'CNT2'
    end
    object CDSet7560RCNT3: TIntegerField
      FieldName = 'CNT3'
    end
    object CDSet7560RCNT4: TIntegerField
      FieldName = 'CNT4'
    end
    object CDSet7560RCNT5: TIntegerField
      FieldName = 'CNT5'
    end
    object CDSet7560RCNT6: TIntegerField
      FieldName = 'CNT6'
    end
    object CDSet7560RTOTAL: TIntegerField
      FieldName = 'TOTAL'
    end
  end
  object CDSet7530R: TADOQuery
    Connection = GADMCOS.ADOConn
    CursorType = ctStatic
    OnCalcFields = CDSet7530RCalcFields
    Parameters = <>
    SQL.Strings = (
      '--SELECT *  FROM GAINSAMT WHERE RET_DTE IS NULL'
      ''
      ''
      'SELECT'
      '    A.DEPT_CD'#9#9#9#9'    DEPT_CD,'
      '    ISNULL(B.CNT,  0) '#9#9#9#9'CNT,'
      '    ISNULL(C.CNT2, 0) '#9#9#9#9'CNT2,'
      '    ISNULL(D.CNT2, 0) '#9#9#9#9'CNT3,'
      '    ISNULL(B.CNT1, 0) '#9#9#9#9'CNT4,'
      '    ISNULL(E.CNT2, 0) '#9#9#9#9'CNT5,'
      '    ISNULL(F.CNT2, 0) '#9#9#9#9'CNT6,'
      '    ISNULL((ISNULL(B.CNT, 0)+ISNULL(B.CNT1, 0)),0) CNT7,'
      '    ISNULL((ISNULL(C.CNT2,0)+ISNULL(E.CNT2, 0)),0) CNT8,'
      '    ISNULL((ISNULL(D.CNT2,0)+ISNULL(F.CNT2,0)),0)  CNT9'
      'FROM'
      '('
      
        'SELECT DISTINCT SDEPT_CLS DEPT_CD FROM GARESAPT WHERE YR = '#39'2004' +
        #39
      'UNION'
      'SELECT DEPT_CD FROM GARESAGT WHERE YR = '#39'2004'#39
      ') A,'
      
        '(SELECT DEPT_CD, GUNBO CNT, BGUNBO CNT1 FROM GARESAGT WHERE YR =' +
        ' '#39'2004'#39
      ') B,'
      
        '(SELECT SDEPT_CLS DEPT_CD, COUNT(*) CNT2 FROM GARESAPT  WHERE YR' +
        ' = '#39'2004'#39' AND MIL_CLS = '#39#44400#39' GROUP BY SDEPT_CLS'
      ') C,'
      
        '(SELECT SDEPT_CLS DEPT_CD, COUNT(*) CNT2 FROM GARESAPT  WHERE YR' +
        ' = '#39'2004'#39' AND MIL_CLS = '#39#44400#39' AND ASSESS_RSLT = '#39'Y'#39' GROUP BY SDEPT' +
        '_CLS'
      ') D,'
      
        '(SELECT SDEPT_CLS DEPT_CD, COUNT(*) CNT2 FROM GARESAPT  WHERE YR' +
        ' = '#39'2004'#39' AND MIL_CLS = '#39#48708#39' GROUP BY SDEPT_CLS'
      ') E,'
      
        '(SELECT SDEPT_CLS DEPT_CD, COUNT(*) CNT2 FROM GARESAPT  WHERE YR' +
        ' = '#39'2004'#39' AND MIL_CLS = '#39#48708#39' AND ASSESS_RSLT = '#39'Y'#39' GROUP BY SDEPT' +
        '_CLS'
      ') F,'
      'CCDEPART G'
      'WHERE A.DEPT_CD *= B.DEPT_CD'
      'AND'#9'  A.DEPT_CD *= C.DEPT_CD'
      'AND'#9'  A.DEPT_CD *= D.DEPT_CD'
      'AND'#9'  A.DEPT_CD *= E.DEPT_CD'
      'AND'#9'  A.DEPT_CD *= F.DEPT_CD'
      'AND'#9'  A.DEPT_CD *= G.DEPT_CD'
      'ORDER BY G.SERIALNO')
    Left = 58
    Top = 91
    object CDSet7530RDEPT_CD: TStringField
      FieldName = 'DEPT_CD'
    end
    object CDSet7530RLu_DEPT_CD: TStringField
      FieldKind = fkLookup
      FieldName = 'Lu_DEPT_CD'
      LookupDataSet = GADMCOS.CDSet099
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'DEPT_CD'
      Size = 50
      Lookup = True
    end
    object CDSet7530RCa_DIV: TIntegerField
      FieldKind = fkCalculated
      FieldName = 'Ca_DIV'
      Calculated = True
    end
    object CDSet7530RCNT: TBCDField
      FieldName = 'CNT'
      Precision = 12
      Size = 0
    end
    object CDSet7530RCNT2: TIntegerField
      FieldName = 'CNT2'
    end
    object CDSet7530RCNT3: TIntegerField
      FieldName = 'CNT3'
    end
    object CDSet7530RCNT4: TBCDField
      FieldName = 'CNT4'
      Precision = 12
      Size = 0
    end
    object CDSet7530RCNT5: TIntegerField
      FieldName = 'CNT5'
    end
    object CDSet7530RCNT6: TIntegerField
      FieldName = 'CNT6'
    end
    object CDSet7530RCNT7: TBCDField
      FieldName = 'CNT7'
      Precision = 13
      Size = 0
    end
    object CDSet7530RCNT8: TIntegerField
      FieldName = 'CNT8'
    end
    object CDSet7530RCNT9: TIntegerField
      FieldName = 'CNT9'
    end
  end
  object CDSet7520R: TADOQuery
    Connection = GADMCOS.ADOConn
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT'
      '   A.DEPT_CD'#9#9'       DEPT_CD,'
      '   ISNULL(B.CNT, 0) '#9#9'  CNT1,'
      '   ISNULL(C.CNT2,0) '#9#9'  CNT2,'
      '   ISNULL(B.CNT1,0) '#9#9'  CNT3,'
      '   ISNULL(D.CNT2,0) '#9#9'  CNT4,'
      '   ISNULL((B.CNT+B.CNT1),0)  CNT5,'
      '   ISNULL((C.CNT2+D.CNT2),0) CNT6,'
      '   ISNULL(E.CNT2,0) '#9#9'  CNT7,'
      '   ISNULL(F.CNT2,0) '#9#9'  CNT8'
      'FROM'
      '('
      
        'SELECT DISTINCT SDEPT_CLS DEPT_CD FROM GARESAPT WHERE YR =  '#39'200' +
        '4'#39
      'UNION'
      'SELECT DEPT_CD FROM GARESAGT WHERE YR =  '#39'2004'#39
      'UNION'
      
        'SELECT APPLY2 FROM GARESAPT WHERE YR =  '#39'2004'#39'  AND APPLY2 IS NO' +
        'T NULL'
      ') A,'
      
        '(SELECT DEPT_CD, GUNBO CNT, BGUNBO CNT1 FROM GARESAGT WHERE YR =' +
        '  '#39'2004'#39
      ') B,'
      
        '(SELECT SDEPT_CLS DEPT_CD, COUNT(*) CNT2 FROM GARESAPT  WHERE YR' +
        ' =  '#39'2004'#39'  AND MIL_CLS = '#39#44400#39' GROUP BY SDEPT_CLS'
      ') C,'
      
        '(SELECT SDEPT_CLS DEPT_CD, COUNT(*) CNT2 FROM GARESAPT  WHERE YR' +
        ' =  '#39'2004'#39'  AND MIL_CLS = '#39#48708#39' GROUP BY SDEPT_CLS'
      ') D,'
      
        '(SELECT APPLY2 DEPT_CD, COUNT(*) CNT2 FROM GARESAPT  WHERE YR = ' +
        ' '#39'2004'#39'  AND MIL_CLS = '#39#44400#39' GROUP BY APPLY2'
      ') E,'
      
        '(SELECT APPLY2 DEPT_CD, COUNT(*) CNT2 FROM GARESAPT  WHERE YR = ' +
        ' '#39'2004'#39'  AND MIL_CLS = '#39#48708#39' GROUP BY APPLY2'
      ') F,'
      'CCDEPART G'
      'WHERE A.DEPT_CD =* B.DEPT_CD'
      'AND'#9'  A.DEPT_CD =* C.DEPT_CD'
      'AND'#9'  A.DEPT_CD =* D.DEPT_CD'
      'AND'#9'  A.DEPT_CD =* E.DEPT_CD'
      'AND'#9'  A.DEPT_CD =* F.DEPT_CD'
      'AND'#9'  A.DEPT_CD =* G.DEPT_CD'
      'ORDER BY G.SERIALNO'
      '')
    Left = 60
    Top = 138
    object CDSet7520RDEPT_CD: TStringField
      FieldName = 'DEPT_CD'
    end
    object CDSet7520RLu_DEPT_CD: TStringField
      FieldKind = fkLookup
      FieldName = 'Lu_DEPT_CD'
      LookupDataSet = GADMCOS.CDSet099
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'DEPT_CD'
      Size = 50
      Lookup = True
    end
    object CDSet7520RCNT1: TBCDField
      FieldName = 'CNT1'
      Precision = 12
      Size = 0
    end
    object CDSet7520RCNT2: TIntegerField
      FieldName = 'CNT2'
    end
    object CDSet7520RCNT3: TBCDField
      FieldName = 'CNT3'
      Precision = 12
      Size = 0
    end
    object CDSet7520RCNT4: TIntegerField
      FieldName = 'CNT4'
    end
    object CDSet7520RCNT5: TBCDField
      FieldName = 'CNT5'
      Precision = 13
      Size = 0
    end
    object CDSet7520RCNT6: TIntegerField
      FieldName = 'CNT6'
    end
    object CDSet7520RCNT7: TIntegerField
      FieldName = 'CNT7'
    end
    object CDSet7520RCNT8: TIntegerField
      FieldName = 'CNT8'
    end
  end
  object CDSet7510R: TADOQuery
    Connection = GADMCOS.ADOConn
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT'#9#9
      '    GRAD_YR,'
      '    ADDR2,'
      '    ADDR,'
      '    HPHONE_NO,'
      '    PAGER_NO,'
      '    YR,'
      '    EXMNO,'
      '    SDEPT_CLS,'
      '    NM,'
      '    SSN,'
      '    SCHOOL,'
      '    ISNULL(MED_CLG_RSLT,0)'#9'MED_CLG_RSLT,'
      '    ISNULL(CONV_PTS,0)'#9'    CONV_PTS,'
      '    ISNULL(INTERN_RSLT,0)'#9'INTERN_RSLT,'
      '    ISNULL(SUBTPTS,0)'#9'    SUBTPTS,'
      '    ISNULL(INTERN_CONV_PTS,0) INTERN_CONV_PTS,'
      '    ISNULL(EXM_PTS,0)'#9'    EXM_PTS,'
      '    ISNULL(DOC_ADDPTS,0)'#9'DOC_ADDPTS,'
      '    ISNULL(INTV_RSLT,0)'#9'    INTV_RSLT,'
      '    ISNULL(REAL_PTS,0)'#9'    REAL_PTS,'
      '    ISNULL(T_PT,0)'#9'        T_PT,'
      '    MIL_CLS,'
      '    ISNULL(SDEPT_RKNG,0)'#9'SDEPT_RKNG,'
      '    ISNULL(TOTAL_RKNG,0)'#9'TOTAL_RKNG,'
      '    INTERN_HOSPI,'
      '    APPLY2,'
      '    ASSESS_RSLT'
      'FROM GARESAPT'#9#9)
    Left = 58
    Top = 185
    object CDSet7510RLu_DEPT_CD: TStringField
      FieldKind = fkLookup
      FieldName = 'Lu_DEPT_CD'
      LookupDataSet = GADMCOS.CDSet009
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'SDEPT_CLS'
      Size = 50
      Lookup = True
    end
    object CDSet7510RGRAD_YR: TStringField
      FieldName = 'GRAD_YR'
    end
    object CDSet7510RADDR2: TStringField
      FieldName = 'ADDR2'
    end
    object CDSet7510RADDR: TStringField
      FieldName = 'ADDR'
    end
    object CDSet7510RHPHONE_NO: TStringField
      FieldName = 'HPHONE_NO'
    end
    object CDSet7510RPAGER_NO: TStringField
      FieldName = 'PAGER_NO'
    end
    object CDSet7510RYR: TStringField
      FieldName = 'YR'
    end
    object CDSet7510REXMNO: TStringField
      FieldName = 'EXMNO'
    end
    object CDSet7510RSDEPT_CLS: TStringField
      FieldName = 'SDEPT_CLS'
    end
    object CDSet7510RNM: TStringField
      FieldName = 'NM'
    end
    object CDSet7510RSSN: TStringField
      FieldName = 'SSN'
    end
    object CDSet7510RSCHOOL: TStringField
      FieldName = 'SCHOOL'
    end
    object CDSet7510RMED_CLG_RSLT: TFloatField
      FieldName = 'MED_CLG_RSLT'
    end
    object CDSet7510RCONV_PTS: TFloatField
      FieldName = 'CONV_PTS'
    end
    object CDSet7510RINTERN_RSLT: TFloatField
      FieldName = 'INTERN_RSLT'
    end
    object CDSet7510RSUBTPTS: TFloatField
      FieldName = 'SUBTPTS'
    end
    object CDSet7510RINTERN_CONV_PTS: TFloatField
      FieldName = 'INTERN_CONV_PTS'
    end
    object CDSet7510REXM_PTS: TFloatField
      FieldName = 'EXM_PTS'
    end
    object CDSet7510RDOC_ADDPTS: TFloatField
      FieldName = 'DOC_ADDPTS'
    end
    object CDSet7510RINTV_RSLT: TFloatField
      FieldName = 'INTV_RSLT'
    end
    object CDSet7510RREAL_PTS: TFloatField
      FieldName = 'REAL_PTS'
    end
    object CDSet7510RT_PT: TFloatField
      FieldName = 'T_PT'
    end
    object CDSet7510RMIL_CLS: TStringField
      FieldName = 'MIL_CLS'
    end
    object CDSet7510RSDEPT_RKNG: TIntegerField
      FieldName = 'SDEPT_RKNG'
    end
    object CDSet7510RTOTAL_RKNG: TIntegerField
      FieldName = 'TOTAL_RKNG'
    end
    object CDSet7510RINTERN_HOSPI: TStringField
      FieldName = 'INTERN_HOSPI'
    end
    object CDSet7510RAPPLY2: TStringField
      FieldName = 'APPLY2'
    end
    object CDSet7510RASSESS_RSLT: TStringField
      FieldName = 'ASSESS_RSLT'
    end
  end
end
