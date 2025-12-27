object GC7303S: TGC7303S
  Left = 160
  Top = 227
  Width = 1004
  Height = 618
  Caption = 'GC7303S- '#50900#47568#48520#50857#52376#48516#44048#44032#49345#44033#52649#45817#47749#49464
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = #44404#47548#52404
  Font.Style = []
  FormStyle = fsMDIChild
  OldCreateOrder = False
  Position = poScreenCenter
  Visible = True
  OnClose = FormClose
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 12
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 988
    Height = 81
    Align = alTop
    BevelInner = bvLowered
    TabOrder = 0
    object Label1: TLabel
      Left = 8
      Top = 16
      Width = 48
      Height = 12
      Caption = #44288#47532#48512#49436
    end
    object Label2: TLabel
      Left = 7
      Top = 44
      Width = 48
      Height = 12
      Caption = #44228#51221#44284#47785
    end
    object Label3: TLabel
      Left = 141
      Top = 44
      Width = 6
      Height = 12
      Caption = '~'
    end
    object Label7: TLabel
      Left = 562
      Top = 47
      Width = 204
      Height = 12
      Caption = '('#52376#48516#45380#50900#51008' '#44057#51008' '#54644' '#45236#50640#49436#47564' '#44032#45733')'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = 4210816
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      Visible = False
    end
    object Panel3: TPanel
      Left = 291
      Top = 30
      Width = 153
      Height = 42
      BevelOuter = bvNone
      TabOrder = 4
      Visible = False
      object Label6: TLabel
        Left = 7
        Top = 17
        Width = 48
        Height = 12
        Caption = #54924#44228#45380#46020
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlue
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object ed_year: TEdit
        Left = 72
        Top = 12
        Width = 41
        Height = 21
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        ParentFont = False
        TabOrder = 0
        Text = '1999'
      end
      object UpDown2: TUpDown
        Left = 113
        Top = 12
        Width = 15
        Height = 21
        Associate = ed_year
        Min = 1900
        Max = 2100
        Position = 1999
        TabOrder = 1
        Thousands = False
      end
    end
    object Panel4: TPanel
      Left = 285
      Top = 32
      Width = 278
      Height = 41
      BevelOuter = bvNone
      TabOrder = 5
      Visible = False
      object Label4: TLabel
        Left = 13
        Top = 15
        Width = 48
        Height = 12
        Caption = #52376#48516#45380#50900
      end
      object Label5: TLabel
        Left = 152
        Top = 14
        Width = 6
        Height = 12
        Caption = '~'
      end
      object dtp_f: TDateTimePicker
        Left = 78
        Top = 12
        Width = 69
        Height = 20
        Date = 36423.393438773150000000
        Format = 'yyyy-MM'
        Time = 36423.393438773150000000
        DateMode = dmUpDown
        ImeName = #54620#44397#50612'('#54620#44544')'
        TabOrder = 0
      end
      object dtp_t: TDateTimePicker
        Left = 166
        Top = 12
        Width = 68
        Height = 20
        Date = 36423.393586226860000000
        Format = 'yyyy-MM'
        Time = 36423.393586226860000000
        DateMode = dmUpDown
        ImeName = #54620#44397#50612'('#54620#44544')'
        TabOrder = 1
      end
      object bbtnDateSelector: TBitBtn
        Left = 239
        Top = 12
        Width = 20
        Height = 20
        Caption = #9679#9679#9679
        Font.Charset = HANGEUL_CHARSET
        Font.Color = 4227327
        Font.Height = -4
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        TabOrder = 2
        OnClick = bbtnDateSelectorClick
      end
    end
    object BitBtn1: TBitBtn
      Left = 891
      Top = 17
      Width = 95
      Height = 39
      Caption = #51312#54924
      TabOrder = 0
      OnClick = BitBtn1Click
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
    object Combx_Acct_T: TComboBox
      Left = 156
      Top = 41
      Width = 61
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      ItemHeight = 12
      TabOrder = 1
    end
    object Combx_Acct_F: TComboBox
      Left = 71
      Top = 40
      Width = 62
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      ItemHeight = 12
      TabOrder = 2
      OnClick = Combx_Acct_FClick
    end
    object CheckBox1: TCheckBox
      Left = 299
      Top = 13
      Width = 97
      Height = 17
      Caption = #45380#47568#51089#50629
      Font.Charset = HANGEUL_CHARSET
      Font.Color = 10485760
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 3
      Visible = False
      OnClick = CheckBox1Click
    end
    object ed_dept: TEdit
      Left = 70
      Top = 14
      Width = 68
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 6
      OnKeyPress = ed_deptKeyPress
    end
    object DBLCBoxCUFA: TDBLookupComboBox
      Left = 139
      Top = 14
      Width = 148
      Height = 20
      DataField = 'COST_UNT'
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'COST_UNT'
      ListField = 'DEPT_NM'
      TabOrder = 7
      OnClick = DBLCBoxCUFAClick
      OnKeyDown = DBLCBoxCUFAKeyDown
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 518
    Width = 988
    Height = 62
    Align = alBottom
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = #44404#47548#52404
    Font.Style = []
    ParentFont = False
    TabOrder = 1
    object BitBtn3: TBitBtn
      Left = 891
      Top = 8
      Width = 93
      Height = 38
      Caption = #51333#47308
      TabOrder = 0
      OnClick = BitBtn3Click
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
    object Bbt_Preview: TBitBtn
      Left = 15
      Top = 8
      Width = 95
      Height = 38
      Caption = #48120#47532#48372#44592
      TabOrder = 1
      OnClick = Bbt_PreviewClick
      Glyph.Data = {
        4E010000424D4E01000000000000760000002800000012000000120000000100
        040000000000D800000000000000000000001000000010000000000000000000
        BF0000BF000000BFBF00BF000000BF00BF00BFBF0000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00DDDDDDDDDDDD
        DDDDDD000000DDDDDDDDDDDDDDDDDD000000D000000000000DD00D000000D0FF
        FFFFFFFF0D000D000000D0FFFFFFF0000800DD000000D0FFFFFF0877808DDD00
        0000D0FFFFF0877E880DDD000000D0FFFFF07777870DDD000000D0FFFFF07E77
        870DDD000000D0FFFFF08EE7880DDD000000D0FFFFFF087780DDDD000000D0FF
        FFFFF0000DDDDD000000D0FFFFFFFFFF0DDDDD000000D0FFFFFFF0000DDDDD00
        0000D0FFFFFFF070DDDDDD000000D0FFFFFFF00DDDDDDD000000DD00000000DD
        DDDDDD000000DDDDDDDDDDDDDDDDDD000000}
    end
    object Bbt_Print: TBitBtn
      Left = 110
      Top = 9
      Width = 92
      Height = 37
      Caption = #52636#47141
      TabOrder = 2
      OnClick = Bbt_PreviewClick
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
  end
  object DBGrid1: TDBGrid
    Left = 0
    Top = 81
    Width = 988
    Height = 437
    Align = alClient
    DataSource = DS1
    ImeName = #54620#44397#50612'('#54620#44544')'
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
    TabOrder = 2
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -12
    TitleFont.Name = #44404#47548#52404
    TitleFont.Style = []
    Columns = <
      item
        Expanded = False
        FieldName = 'B_ACCT_CD'
        Title.Alignment = taCenter
        Title.Caption = #44228#51221
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clWindowText
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = []
        Width = 60
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'A_MGTNO'
        Title.Alignment = taCenter
        Title.Caption = #44288#47532#48264#54840
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clWindowText
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = []
        Width = 80
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'A_SEQNO'
        Title.Caption = #49692#48264
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clWindowText
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = []
        Width = 40
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'A_MODEL_NM'
        Title.Alignment = taCenter
        Title.Caption = #47932#54408#47749
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clWindowText
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = []
        Width = 150
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'A_DEAL_DTE'
        Title.Alignment = taCenter
        Title.Caption = #52376#48516#51068#51088
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clWindowText
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = []
        Width = 80
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'A_DEAL_MONY'
        Title.Alignment = taCenter
        Title.Caption = #52376#48516#44552#50529
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clWindowText
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = []
        Width = 84
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'A_ACQ_PRC'
        Title.Alignment = taCenter
        Title.Caption = #52712#46301#44552#50529
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clWindowText
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = []
        Width = 84
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'C_PRE_DPRC_SUM'
        Title.Alignment = taCenter
        Title.Caption = #44592#52488#49345#44033#48708
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clWindowText
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = []
        Width = 84
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'DSUM'
        Title.Alignment = taCenter
        Title.Caption = #45817#44592#49345#44033#48708
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clWindowText
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = []
        Width = 84
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'canowdprc'
        Title.Alignment = taCenter
        Title.Caption = #44592#47568#49345#44033#48708
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clWindowText
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = []
        Width = 84
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'caprofit'
        Title.Alignment = taCenter
        Title.Caption = #52376#48516#49552#51061
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clWindowText
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = []
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'D_CODNAME'
        Title.Alignment = taCenter
        Title.Caption = #45236#50669
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clWindowText
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = []
        Width = 50
        Visible = True
      end>
  end
  object DS1: TDataSource
    DataSet = CDSET1
    Left = 216
    Top = 152
  end
  object CDSET1: TADOQuery
    Connection = GC7DMS.ADOConnection1
    OnCalcFields = CDSET1CalcFields
    Parameters = <>
    Left = 176
    Top = 160
    object CDSET1canowdprc: TFloatField
      FieldKind = fkCalculated
      FieldName = 'canowdprc'
      DisplayFormat = '#,##0'
      Calculated = True
    end
    object CDSET1caprofit: TFloatField
      FieldKind = fkCalculated
      FieldName = 'caprofit'
      DisplayFormat = '#,##0'
      Calculated = True
    end
    object CDSET1A_MGTNO: TStringField
      FieldName = 'A_MGTNO'
    end
    object CDSET1A_SEQNO: TIntegerField
      FieldName = 'A_SEQNO'
    end
    object CDSET1A_MODEL_NM: TStringField
      FieldName = 'A_MODEL_NM'
      Size = 60
    end
    object CDSET1A_DEAL_DTE: TStringField
      FieldName = 'A_DEAL_DTE'
      EditMask = '####/##/##;0;_'
    end
    object CDSET1A_DEAL_MONY: TFloatField
      FieldName = 'A_DEAL_MONY'
      DisplayFormat = '#,##0'
    end
    object CDSET1A_ACQ_PRC: TFloatField
      FieldName = 'A_ACQ_PRC'
      DisplayFormat = '#,##0'
    end
    object CDSET1C_PRE_DPRC_SUM: TFloatField
      FieldName = 'C_PRE_DPRC_SUM'
      DisplayFormat = '#,##0'
    end
    object CDSET1A_DEAL_CTNT_CD: TStringField
      FieldName = 'A_DEAL_CTNT_CD'
    end
    object CDSET1D_CODNAME: TStringField
      FieldName = 'D_CODNAME'
    end
    object CDSET1B_ACCT_CD: TStringField
      FieldName = 'B_ACCT_CD'
    end
    object CDSET1E_ACCT_NM: TStringField
      FieldName = 'E_ACCT_NM'
    end
    object CDSET1DSUM: TFloatField
      FieldName = 'DSUM'
      DisplayFormat = '#,##0'
    end
    object CDSET1pchk: TStringField
      FieldName = 'pchk'
    end
  end
end
