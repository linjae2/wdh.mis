object GC5210S: TGC5210S
  Left = 260
  Top = 235
  BorderStyle = bsSingle
  Caption = 'GC5210S '#50696#49328#51204#50857' '#48143' '#45236#50669#48320#44221#44288#47532
  ClientHeight = 536
  ClientWidth = 936
  Color = clBtnFace
  Font.Charset = HANGEUL_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = #44404#47548#52404
  Font.Style = []
  FormStyle = fsMDIChild
  KeyPreview = True
  OldCreateOrder = False
  Position = poScreenCenter
  Visible = True
  OnClose = FormClose
  OnCloseQuery = FormCloseQuery
  OnKeyDown = FormKeyDown
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 12
  object Panel3: TPanel
    Left = 0
    Top = 496
    Width = 936
    Height = 40
    Align = alBottom
    TabOrder = 3
    object Label1: TLabel
      Left = 14
      Top = 14
      Width = 234
      Height = 12
      Caption = #8251' Excel'#51200#51109#51008' '#51312#54924#54868#47732#51012' '#51060#50857#54616#49901#49884#50724'.'
    end
    object bbt_New: TBitBtn
      Left = 504
      Top = 5
      Width = 85
      Height = 31
      Cursor = crHandPoint
      Hint = #49352#47196#50868' '#51088#47308#47484' '#46321#47197#54633#45768#45796'.'
      Caption = #49888#44508'(&N)'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      OnClick = bbt_NewClick
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000120B0000120B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00330000000000
        033333777777777773333330777777703333333773F333773333333330888033
        33333FFFF7FFF7FFFFFF0000000000000003777777777777777F0FFFFFFFFFF9
        FF037F3333333337337F0F78888888887F037F33FFFFFFFFF37F0F7000000000
        8F037F3777777777F37F0F70AAAAAAA08F037F37F3333337F37F0F70ADDDDDA0
        8F037F37F3333337F37F0F70A99A99A08F037F37F3333337F37F0F70A99A99A0
        8F037F37F3333337F37F0F70AAAAAAA08F037F37FFFFFFF7F37F0F7000000000
        8F037F3777777777337F0F77777777777F037F3333333333337F0FFFFFFFFFFF
        FF037FFFFFFFFFFFFF7F00000000000000037777777777777773}
      NumGlyphs = 2
    end
    object BitBtnUnd: TBitBtn
      Left = 590
      Top = 5
      Width = 85
      Height = 31
      Hint = #54788#51116' '#49440#53469#46108' '#51088#47308#50640' '#45824#54620' '#49688#51221#51012' '#52712#49548#54633#45768#45796'.'
      Caption = #52712#49548'(&C)'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 1
      OnClick = BitBtnUndClick
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000130B0000130B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
        3333333333FFFFF3333333333999993333333333F77777FFF333333999999999
        3333333777333777FF3333993333339993333377FF3333377FF3399993333339
        993337777FF3333377F3393999333333993337F777FF333337FF993399933333
        399377F3777FF333377F993339993333399377F33777FF33377F993333999333
        399377F333777FF3377F993333399933399377F3333777FF377F993333339993
        399377FF3333777FF7733993333339993933373FF3333777F7F3399933333399
        99333773FF3333777733339993333339933333773FFFFFF77333333999999999
        3333333777333777333333333999993333333333377777333333}
      NumGlyphs = 2
    end
    object bbt_save: TBitBtn
      Left = 676
      Top = 5
      Width = 85
      Height = 31
      Hint = #49688#51221'.'#46321#47197#54620' '#45236#50857#51012' '#51200#51109#54633#45768#45796'.'
      Caption = #51200#51109'(&S)'
      Enabled = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 2
      OnClick = bbt_saveClick
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000120B0000120B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
        333333FFFFFFFFFFFFF33000077777770033377777777777773F000007888888
        00037F3337F3FF37F37F00000780088800037F3337F77F37F37F000007800888
        00037F3337F77FF7F37F00000788888800037F3337777777337F000000000000
        00037F3FFFFFFFFFFF7F00000000000000037F77777777777F7F000FFFFFFFFF
        00037F7F333333337F7F000FFFFFFFFF00037F7F333333337F7F000FFFFFFFFF
        00037F7F333333337F7F000FFFFFFFFF00037F7F333333337F7F000FFFFFFFFF
        00037F7F333333337F7F000FFFFFFFFF07037F7F33333333777F000FFFFFFFFF
        0003737FFFFFFFFF7F7330099999999900333777777777777733}
      NumGlyphs = 2
    end
    object bbt_delete: TBitBtn
      Left = 761
      Top = 5
      Width = 85
      Height = 31
      Hint = #49440#53469#46108' '#51088#47308#47484' '#49325#51228#54633#45768#45796'.'
      Caption = #49325#51228'(&D)'
      Enabled = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 3
      OnClick = bbt_deleteClick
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
    object bbt_Exit: TBitBtn
      Left = 846
      Top = 5
      Width = 85
      Height = 31
      Cursor = crHandPoint
      Caption = #51333#47308'(&X)'
      TabOrder = 4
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
  end
  object DBCtrlGrid1: TDBCtrlGrid
    Left = 0
    Top = 98
    Width = 936
    Height = 398
    Hint = '1'
    Align = alClient
    AllowDelete = False
    AllowInsert = False
    DataSource = DS1
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clWindowText
    Font.Height = -12
    Font.Name = #44404#47548#52404
    Font.Style = []
    PanelHeight = 33
    PanelWidth = 919
    ParentFont = False
    TabOrder = 2
    RowCount = 12
    SelectedColor = 14603459
    OnKeyDown = DBCtrlGrid1KeyDown
    object dbed_trans_dte: TDBEdit
      Left = 0
      Top = -1
      Width = 77
      Height = 33
      AutoSize = False
      DataField = 'TRANS_DTE'
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentColor = True
      TabOrder = 0
    end
    object dbed_cost_unt: TDBEdit
      Left = 77
      Top = -1
      Width = 58
      Height = 17
      AutoSize = False
      CharCase = ecUpperCase
      DataField = 'COST_UNT'
      DataSource = DS1
      ImeMode = imSAlpha
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentColor = True
      TabOrder = 1
    end
    object DBEdit3: TDBEdit
      Left = 134
      Top = -1
      Width = 159
      Height = 17
      TabStop = False
      AutoSize = False
      DataField = 'LuCOST_UNT'
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentColor = True
      TabOrder = 2
    end
    object dbed_acct_cd: TDBEdit
      Left = 293
      Top = -1
      Width = 57
      Height = 17
      AutoSize = False
      DataField = 'ACCT_CD'
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentColor = True
      TabOrder = 3
    end
    object DBEdit9: TDBEdit
      Left = 349
      Top = -1
      Width = 169
      Height = 17
      TabStop = False
      AutoSize = False
      DataField = 'LuACCT_CD'
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentColor = True
      TabOrder = 4
    end
    object dbed_to_cost: TDBEdit
      Left = 77
      Top = 16
      Width = 58
      Height = 16
      AutoSize = False
      CharCase = ecUpperCase
      DataField = 'TO_COST_UNT'
      DataSource = DS1
      ImeMode = imSAlpha
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentColor = True
      TabOrder = 5
    end
    object DBEdit4: TDBEdit
      Left = 134
      Top = 16
      Width = 159
      Height = 16
      TabStop = False
      AutoSize = False
      DataField = 'LuTO_COST_UNT'
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentColor = True
      TabOrder = 6
    end
    object dbed_to_acct: TDBEdit
      Left = 293
      Top = 16
      Width = 57
      Height = 16
      AutoSize = False
      DataField = 'TO_ACCT_CD'
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentColor = True
      TabOrder = 7
    end
    object DBEdit11: TDBEdit
      Left = 349
      Top = 16
      Width = 169
      Height = 16
      TabStop = False
      AutoSize = False
      DataField = 'LuTO_ACCT'
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentColor = True
      TabOrder = 8
    end
    object dbed_trans_mony: TDBEdit
      Left = 518
      Top = -1
      Width = 126
      Height = 33
      AutoSize = False
      DataField = 'TRANS_MONY'
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentColor = True
      TabOrder = 9
    end
    object dbme_rsn: TDBMemo
      Left = 674
      Top = -1
      Width = 245
      Height = 33
      DataField = 'TRANS_RSN'
      DataSource = DS1
      ImeMode = imSHanguel
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 200
      ParentColor = True
      TabOrder = 10
    end
    object StaticText2: TStaticText
      Left = 646
      Top = 9
      Width = 28
      Height = 16
      Caption = #52380#50896
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clRed
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 11
    end
  end
  object Panel5: TPanel
    Left = 0
    Top = 60
    Width = 936
    Height = 38
    Align = alTop
    BevelOuter = bvNone
    TabOrder = 0
    object Panel8: TPanel
      Left = 78
      Top = 20
      Width = 32
      Height = 17
      Caption = 'To'
      Color = 14342874
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
    end
    object Panel14: TPanel
      Left = 0
      Top = 2
      Width = 78
      Height = 35
      Caption = #51204#50857#51068#51088
      Color = 14342874
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 1
    end
    object Panel15: TPanel
      Left = 674
      Top = 2
      Width = 261
      Height = 35
      Caption = #51204#50857#49324#50976
      Color = 14342874
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 2
    end
    object Panel21: TPanel
      Left = 518
      Top = 2
      Width = 156
      Height = 35
      Caption = #51204#50857#44552#50529
      Color = 14342874
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 3
    end
    object Panel6: TPanel
      Left = 78
      Top = 2
      Width = 32
      Height = 18
      Caption = 'From'
      Color = 14342874
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 4
    end
    object Panel1: TPanel
      Left = 110
      Top = 2
      Width = 183
      Height = 35
      Caption = #48512'      '#49436'  '
      Color = 14342874
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 5
    end
    object Panel2: TPanel
      Left = 293
      Top = 2
      Width = 225
      Height = 35
      Caption = #44228' '#51221' '#44284' '#47785
      Color = 14342874
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 6
    end
  end
  object pn_cond: TPanel
    Left = 0
    Top = 0
    Width = 936
    Height = 60
    Align = alTop
    TabOrder = 1
    object Label3: TLabel
      Left = 337
      Top = 10
      Width = 24
      Height = 12
      Caption = #48512#49436
    end
    object Label5: TLabel
      Left = 667
      Top = 10
      Width = 24
      Height = 12
      Caption = #54200#49457
    end
    object Label4: TLabel
      Left = 309
      Top = 36
      Width = 48
      Height = 12
      Caption = #44228#51221#44284#47785
    end
    object Label2: TLabel
      Left = 17
      Top = 10
      Width = 48
      Height = 12
      Caption = #51204#50857#51068#51088
    end
    object Label7: TLabel
      Left = 165
      Top = 11
      Width = 18
      Height = 12
      Caption = ' - '
    end
    object dtp_From: TDateTimePicker
      Left = 75
      Top = 7
      Width = 97
      Height = 20
      Date = 36136.666351041700000000
      Time = 36136.666351041700000000
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 0
    end
    object dtp_To: TDateTimePicker
      Left = 182
      Top = 7
      Width = 97
      Height = 20
      Date = 36137.444003240700000000
      Time = 36137.444003240700000000
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 1
    end
    object ed_Dept: TEdit
      Left = 366
      Top = 7
      Width = 50
      Height = 20
      CharCase = ecUpperCase
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 2
      OnChange = ed_DeptChange
    end
    object dblcombx_dept: TDBLookupComboBox
      Left = 416
      Top = 7
      Width = 176
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'DEPT_CD'
      ListField = 'DEPT_NM'
      ListSource = GC7DMS.DSCU
      TabOrder = 3
      OnClick = dblcombx_deptClick
    end
    object dblcombx_Bud_Cd: TDBLookupComboBox
      Left = 697
      Top = 7
      Width = 97
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'CCD'
      ListField = 'CODNAME'
      ListSource = GC7DMS.DS03
      TabOrder = 4
    end
    object ed_Acct: TEdit
      Left = 366
      Top = 32
      Width = 49
      Height = 20
      CharCase = ecUpperCase
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 5
      OnChange = ed_AcctChange
    end
    object dblcombx_Acct_cd: TDBLookupComboBox
      Left = 416
      Top = 32
      Width = 176
      Height = 20
      BiDiMode = bdLeftToRight
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'BUD_ACCT_CD'
      ListField = 'ACCT_NM'
      ListSource = GC7DMS.DSACBUD
      ParentBiDiMode = False
      TabOrder = 6
      OnClick = dblcombx_Acct_cdClick
    end
    object bbt_select: TBitBtn
      Left = 846
      Top = 6
      Width = 82
      Height = 26
      Hint = #51312#44148#50640' '#47582#45716' '#51088#47308#47484' '#51312#54924#54633#45768#45796'.'
      Caption = #51312#54924'(&F)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlue
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 7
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
    object BitBtn2: TBitBtn
      Left = 594
      Top = 7
      Width = 24
      Height = 21
      TabOrder = 8
      OnClick = BitBtn2Click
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
    object BitBtn1: TBitBtn
      Left = 594
      Top = 31
      Width = 24
      Height = 21
      TabOrder = 9
      OnClick = BitBtn1Click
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
    object StaticText1: TStaticText
      Left = 865
      Top = 42
      Width = 70
      Height = 16
      Caption = '('#45800#50948':'#52380#50896')'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clRed
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 10
    end
    object bbtnDateSelector: TBitBtn
      Left = 281
      Top = 7
      Width = 20
      Height = 20
      Hint = 'getSearchDateRange(DTPR1, DTPR2);'
      Caption = #9679#9679#9679
      Font.Charset = HANGEUL_CHARSET
      Font.Color = 4227327
      Font.Height = -4
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 11
      OnClick = bbtnDateSelectorClick
    end
  end
  object DS1: TDataSource
    DataSet = CDSet1
    OnDataChange = DS1DataChange
    Left = 168
    Top = 264
  end
  object CDSet1: TADOQuery
    Connection = GC7DMS.ADOConnection1
    LockType = ltBatchOptimistic
    AfterEdit = CDSet1AfterEdit
    BeforePost = CDSet1BeforePost
    AfterScroll = CDSet1AfterScroll
    OnNewRecord = CDSet1NewRecord
    Parameters = <>
    SQL.Strings = (
      'SELECT '#9'FIS_YR'#9'        ,                                   '
      '        HOSPI          ,                                    '
      '        FIS_MONTH'#9',                                         '
      '        BUD_CD'#9'        ,                                   '
      '        COST_UNT'#9',                                         '
      '        ACCT_CD'#9',                                           '
      '        CONVERT(VARCHAR(10), BUD_SEQNO) BUD_SEQNO'#9',         '
      '        TRANS_DTE      ,                                    '
      '        TRANS_SEQNO'#9',                                       '
      '        FLOOR(TRANS_MONY / 1000) '#9'TRANS_MONY,'
      '        TRANS_RSN'#9',                                         '
      '        TO_COST_UNT  ,                                      '
      '        TO_BUD_CD    ,                                      '
      '        TO_ACCT_CD   ,                                      '
      '        TO_BUD_SEQNO ,                                      '
      '        TO_COST_UNT  OLD_COST_UNT,                          '
      '        TO_BUD_CD    OLD_BUD_CD  ,                          '
      '        TO_ACCT_CD   OLD_ACCT_CD ,                          '
      '        TO_BUD_SEQNO OLD_BUD_SEQNO,                         '
      '        TRANS_MONY   OLD_TRANS_MONY,                        '
      '        GUBUN,                                              '
      '        '#39'Q'#39'        NEWUP                                  '
      '   FROM GCBGTRDT                                            ')
    Left = 136
    Top = 264
    object CDSet1FIS_YR: TStringField
      FieldName = 'FIS_YR'
      Size = 4
    end
    object CDSet1LuACCT_CD: TStringField
      DisplayLabel = #44228#51221#44284#47785#47749
      FieldKind = fkLookup
      FieldName = 'LuACCT_CD'
      LookupDataSet = GC7DMS.CDSET_ACBUD
      LookupKeyFields = 'BUD_ACCT_CD'
      LookupResultField = 'ACCT_NM'
      KeyFields = 'ACCT_CD'
      LookupCache = True
      Size = 30
      Lookup = True
    end
    object CDSet1LuTO_ACCT: TStringField
      DisplayLabel = #49345#45824#44228#51221#44284#47785#47749
      FieldKind = fkLookup
      FieldName = 'LuTO_ACCT'
      LookupDataSet = GC7DMS.CDSET_ACBUD
      LookupKeyFields = 'BUD_ACCT_CD'
      LookupResultField = 'ACCT_NM'
      KeyFields = 'TO_ACCT_CD'
      LookupCache = True
      Size = 30
      Lookup = True
    end
    object CDSet1LuBUD_CD: TStringField
      DisplayLabel = #54200#49457#44396#48516
      FieldKind = fkLookup
      FieldName = 'LuBUD_CD'
      LookupDataSet = GC7DMS.CDSet03
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'BUD_CD'
      LookupCache = True
      Size = 30
      Lookup = True
    end
    object CDSet1LuTO_BUD_CD: TStringField
      DisplayLabel = #49345#45824#54200#49457#44396#48516
      FieldKind = fkLookup
      FieldName = 'LuTO_BUD_CD'
      LookupDataSet = GC7DMS.CDSet03
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'TO_BUD_CD'
      LookupCache = True
      Size = 30
      Lookup = True
    end
    object CDSet1LuCOST_UNT: TStringField
      DisplayLabel = #48512#49436#47749
      FieldKind = fkLookup
      FieldName = 'LuCOST_UNT'
      LookupDataSet = GC7DMS.CDSetCU
      LookupKeyFields = 'DEPT_CD'
      LookupResultField = 'DEPT_NM'
      KeyFields = 'COST_UNT'
      LookupCache = True
      Size = 30
      Lookup = True
    end
    object CDSet1LuTO_COST_UNT: TStringField
      DisplayLabel = #49345#45824#48512#49436#47749
      FieldKind = fkLookup
      FieldName = 'LuTO_COST_UNT'
      LookupDataSet = GC7DMS.CDSetCU
      LookupKeyFields = 'DEPT_CD'
      LookupResultField = 'DEPT_NM'
      KeyFields = 'TO_COST_UNT'
      LookupCache = True
      Size = 30
      Lookup = True
    end
    object CDSet1LuBUD_KBN: TStringField
      FieldKind = fkLookup
      FieldName = 'LuBUD_KBN'
      LookupDataSet = GC7DMS.CDSET_ACBUD
      LookupKeyFields = 'ACCT_CD'
      LookupResultField = 'BUD_CD'
      KeyFields = 'ACCT_CD'
      LookupCache = True
      Size = 10
      Lookup = True
    end
    object CDSet1LuOld_BUD_KBN: TStringField
      FieldKind = fkLookup
      FieldName = 'LuOld_BUD_KBN'
      LookupDataSet = GC7DMS.CDSET_ACBUD
      LookupKeyFields = 'ACCT_CD'
      LookupResultField = 'BUD_CD'
      KeyFields = 'OLD_ACCT_CD'
      LookupCache = True
      Size = 10
      Lookup = True
    end
    object CDSet1LuTO_BUD_KBN: TStringField
      FieldKind = fkLookup
      FieldName = 'LuTO_BUD_KBN'
      LookupDataSet = GC7DMS.CDSET_ACBUD
      LookupKeyFields = 'ACCT_CD'
      LookupResultField = 'BUD_CD'
      KeyFields = 'ACCT_CD'
      LookupCache = True
      Size = 10
      Lookup = True
    end
    object CDSet1CaQUARTER: TStringField
      Alignment = taCenter
      DisplayLabel = #48516#44592
      FieldKind = fkCalculated
      FieldName = 'CaQUARTER'
      Size = 10
      Calculated = True
    end
    object CDSet1HOSPI: TStringField
      FieldName = 'HOSPI'
      Size = 1
    end
    object CDSet1FIS_MONTH: TStringField
      FieldName = 'FIS_MONTH'
      Size = 2
    end
    object CDSet1BUD_CD: TStringField
      FieldName = 'BUD_CD'
      Size = 1
    end
    object CDSet1COST_UNT: TStringField
      FieldName = 'COST_UNT'
      Size = 5
    end
    object CDSet1ACCT_CD: TStringField
      FieldName = 'ACCT_CD'
      EditMask = '######;0;'
      Size = 9
    end
    object CDSet1BUD_SEQNO: TStringField
      FieldName = 'BUD_SEQNO'
      Size = 10
    end
    object CDSet1TRANS_DTE: TStringField
      FieldName = 'TRANS_DTE'
      EditMask = '9999-99-99;0;_'
      Size = 10
    end
    object CDSet1TRANS_SEQNO: TStringField
      FieldName = 'TRANS_SEQNO'
      Size = 5
    end
    object CDSet1TRANS_MONY: TBCDField
      FieldName = 'TRANS_MONY'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1TRANS_RSN: TStringField
      FieldName = 'TRANS_RSN'
      Size = 100
    end
    object CDSet1TO_COST_UNT: TStringField
      FieldName = 'TO_COST_UNT'
      Size = 5
    end
    object CDSet1TO_BUD_CD: TStringField
      FieldName = 'TO_BUD_CD'
      Size = 2
    end
    object CDSet1TO_ACCT_CD: TStringField
      FieldName = 'TO_ACCT_CD'
      EditMask = '######;0;'
      Size = 9
    end
    object CDSet1TO_BUD_SEQNO: TStringField
      FieldName = 'TO_BUD_SEQNO'
      Size = 5
    end
    object CDSet1OLD_COST_UNT: TStringField
      FieldName = 'OLD_COST_UNT'
      Size = 5
    end
    object CDSet1OLD_BUD_CD: TStringField
      FieldName = 'OLD_BUD_CD'
      Size = 2
    end
    object CDSet1OLD_ACCT_CD: TStringField
      FieldName = 'OLD_ACCT_CD'
      Size = 9
    end
    object CDSet1OLD_BUD_SEQNO: TStringField
      FieldName = 'OLD_BUD_SEQNO'
      Size = 5
    end
    object CDSet1OLD_TRANS_MONY: TBCDField
      FieldName = 'OLD_TRANS_MONY'
      Precision = 16
      Size = 2
    end
    object CDSet1GUBUN: TStringField
      FieldName = 'GUBUN'
      Size = 2
    end
    object CDSet1NEWUP: TStringField
      FieldName = 'NEWUP'
      Size = 1
    end
  end
end
