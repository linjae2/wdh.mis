object GC7301S: TGC7301S
  Left = 142
  Top = 185
  Width = 1000
  Height = 598
  Caption = 'GC7301S-'#44256#51221#51088#49328' '#48512#49436#48324' '#51613#44032' '#54788#54889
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
    Width = 992
    Height = 58
    Align = alTop
    BorderWidth = 4
    TabOrder = 0
    object Label1: TLabel
      Left = 22
      Top = 10
      Width = 48
      Height = 12
      Caption = #44288#47532#48512#49436
    end
    object Label2: TLabel
      Left = 21
      Top = 35
      Width = 48
      Height = 12
      Caption = #44228#51221#44284#47785
    end
    object Label3: TLabel
      Left = 160
      Top = 34
      Width = 6
      Height = 12
      Caption = '~'
    end
    object Label4: TLabel
      Left = 263
      Top = 35
      Width = 48
      Height = 12
      Caption = #52712#46301#51068#51088
    end
    object Label5: TLabel
      Left = 426
      Top = 35
      Width = 6
      Height = 12
      Caption = '~'
    end
    object bbt_select: TBitBtn
      Left = 882
      Top = 9
      Width = 100
      Height = 35
      Caption = #51312#54924
      TabOrder = 0
      OnClick = bbt_selectClick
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
    object Combx_Acct_F: TComboBox
      Left = 84
      Top = 31
      Width = 69
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      ItemHeight = 12
      TabOrder = 1
      OnClick = Combx_Acct_FClick
    end
    object Combx_Acct_T: TComboBox
      Left = 174
      Top = 31
      Width = 65
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      ItemHeight = 12
      TabOrder = 2
    end
    object dtp_f: TDateTimePicker
      Left = 326
      Top = 30
      Width = 96
      Height = 20
      Date = 36423.393438773150000000
      Time = 36423.393438773150000000
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 3
    end
    object dtp_t: TDateTimePicker
      Left = 437
      Top = 30
      Width = 97
      Height = 20
      Date = 36423.393586226860000000
      Time = 36423.393586226860000000
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 4
    end
    object ed_dept: TEdit
      Left = 84
      Top = 8
      Width = 68
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 5
      OnExit = ed_deptExit
      OnKeyPress = ed_deptKeyPress
    end
    object DBLCBoxCUFA: TDBLookupComboBox
      Left = 153
      Top = 8
      Width = 148
      Height = 20
      DataField = 'COST_UNT'
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'COST_UNT'
      ListField = 'DEPT_NM'
      TabOrder = 6
      OnClick = DBLCBoxCUFAClick
      OnKeyDown = DBLCBoxCUFAKeyDown
    end
    object bbtnDateSelector: TBitBtn
      Left = 538
      Top = 30
      Width = 20
      Height = 20
      Caption = #9679#9679#9679
      Font.Charset = HANGEUL_CHARSET
      Font.Color = 4227327
      Font.Height = -4
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 7
      OnClick = bbtnDateSelectorClick
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 521
    Width = 992
    Height = 50
    Align = alBottom
    TabOrder = 1
    object BtnPrint: TBitBtn
      Left = 109
      Top = 8
      Width = 100
      Height = 35
      Caption = #52636#47141
      TabOrder = 0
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
    object bbt_close: TBitBtn
      Left = 882
      Top = 8
      Width = 100
      Height = 35
      Caption = #51333#47308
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
    object Bbt_Preview: TBitBtn
      Left = 8
      Top = 8
      Width = 100
      Height = 35
      Caption = #48120#47532#48372#44592
      TabOrder = 2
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
  end
  object DBGrid1: TDBGrid
    Left = 0
    Top = 58
    Width = 992
    Height = 463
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
        FieldName = 'B_ASSET_OPER_DEPT'
        Title.Alignment = taCenter
        Title.Caption = #48512#49436#53076#46300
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
        FieldName = 'D_DEPT_NM'
        Title.Alignment = taCenter
        Title.Caption = #48512#49436
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clWindowText
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = []
        Width = 100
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
        Title.Alignment = taRightJustify
        Title.Caption = #49692#48264
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clWindowText
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = []
        Width = 35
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
        Width = 160
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'A_SZ'
        Title.Alignment = taCenter
        Title.Caption = #44508#44201
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clWindowText
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = []
        Width = 90
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'B_ENDUYR'
        Title.Alignment = taCenter
        Title.Caption = #45380#49688
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clWindowText
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = []
        Width = 50
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'A_ACQ_DTE'
        Title.Alignment = taCenter
        Title.Caption = #52712#46301#51068#51088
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
        FieldName = 'A_ACQ_PRC'
        Title.Alignment = taCenter
        Title.Caption = #52712#46301#44552#50529
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clWindowText
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = []
        Width = 90
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'C_VENDOR_NM'
        Title.Alignment = taCenter
        Title.Caption = #52712#46301#54924#49324#47749
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clWindowText
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = []
        Width = 115
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'B_ASSET_FRCT_CD'
        Title.Alignment = taCenter
        Title.Caption = #48516#47448'NO'
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clWindowText
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = []
        Width = 90
        Visible = True
      end>
  end
  object DS1: TDataSource
    DataSet = CDSET1
    Left = 128
    Top = 120
  end
  object CDSET1: TADOQuery
    Connection = GC7DMS.ADOConnection1
    Parameters = <>
    Left = 88
    Top = 128
    object CDSET1B_ASSET_OPER_DEPT: TStringField
      FieldName = 'B_ASSET_OPER_DEPT'
    end
    object CDSET1A_MGTNO: TStringField
      FieldName = 'A_MGTNO'
    end
    object CDSET1A_MODEL_NM: TStringField
      FieldName = 'A_MODEL_NM'
      Size = 60
    end
    object CDSET1A_SZ: TStringField
      FieldName = 'A_SZ'
    end
    object CDSET1B_ENDUYR: TStringField
      FieldName = 'B_ENDUYR'
    end
    object CDSET1A_ACQ_DTE: TStringField
      FieldName = 'A_ACQ_DTE'
      EditMask = '####/##/##;0;_'
    end
    object CDSET1A_ACQ_PRC: TFloatField
      FieldName = 'A_ACQ_PRC'
      DisplayFormat = '#,##0'
    end
    object CDSET1A_VENDOR_CD: TStringField
      FieldName = 'A_VENDOR_CD'
    end
    object CDSET1B_ASSET_FRCT_CD: TStringField
      FieldName = 'B_ASSET_FRCT_CD'
    end
    object CDSET1C_VENDOR_NM: TStringField
      FieldName = 'C_VENDOR_NM'
    end
    object CDSET1D_DEPT_NM: TStringField
      FieldName = 'D_DEPT_NM'
    end
    object CDSET1B_ACCT_CD: TStringField
      FieldName = 'B_ACCT_CD'
    end
    object CDSET1A_SEQNO: TIntegerField
      FieldName = 'A_SEQNO'
    end
  end
end
