object GC5211S: TGC5211S
  Left = 38
  Top = 81
  BorderStyle = bsSingle
  Caption = 'GC5211S '#50696#49328#51204#50857' '#48143' '#45236#50669#48320#44221#51312#54924
  ClientHeight = 537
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
  OnKeyDown = FormKeyDown
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 12
  object DBCtrlGrid1: TDBCtrlGrid
    Left = 0
    Top = 97
    Width = 936
    Height = 397
    Hint = '1'
    Align = alClient
    AllowDelete = False
    AllowInsert = False
    DataSource = DS1
    PanelHeight = 33
    PanelWidth = 920
    TabOrder = 2
    RowCount = 12
    SelectedColor = 14603459
    OnKeyDown = DBCtrlGrid1KeyDown
    object dbed_trans_dte: TDBEdit
      Left = 0
      Top = 0
      Width = 76
      Height = 32
      AutoSize = False
      DataField = 'TRANS_DTE'
      DataSource = DS1
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentColor = True
      ParentFont = False
      ReadOnly = True
      TabOrder = 0
    end
    object dbed_cost_unt: TDBEdit
      Left = 77
      Top = 0
      Width = 58
      Height = 16
      AutoSize = False
      CharCase = ecUpperCase
      DataField = 'COST_UNT'
      DataSource = DS1
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentColor = True
      ParentFont = False
      ReadOnly = True
      TabOrder = 1
    end
    object DBEdit3: TDBEdit
      Left = 134
      Top = 0
      Width = 159
      Height = 16
      TabStop = False
      AutoSize = False
      DataField = 'LuCOST_UNT'
      DataSource = DS1
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentColor = True
      ParentFont = False
      ReadOnly = True
      TabOrder = 2
    end
    object dbed_acct_cd: TDBEdit
      Left = 293
      Top = 0
      Width = 57
      Height = 16
      AutoSize = False
      DataField = 'ACCT_CD'
      DataSource = DS1
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentColor = True
      ParentFont = False
      ReadOnly = True
      TabOrder = 3
    end
    object DBEdit9: TDBEdit
      Left = 349
      Top = 0
      Width = 159
      Height = 16
      TabStop = False
      AutoSize = False
      DataField = 'LuACCT_CD'
      DataSource = DS1
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentColor = True
      ParentFont = False
      ReadOnly = True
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
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentColor = True
      ParentFont = False
      ReadOnly = True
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
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentColor = True
      ParentFont = False
      ReadOnly = True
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
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentColor = True
      ParentFont = False
      ReadOnly = True
      TabOrder = 7
    end
    object DBEdit11: TDBEdit
      Left = 349
      Top = 16
      Width = 160
      Height = 16
      TabStop = False
      AutoSize = False
      DataField = 'LuTO_ACCT'
      DataSource = DS1
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentColor = True
      ParentFont = False
      ReadOnly = True
      TabOrder = 8
    end
    object dbed_trans_mony: TDBEdit
      Left = 508
      Top = 0
      Width = 136
      Height = 32
      AutoSize = False
      DataField = 'TRANS_MONY'
      DataSource = DS1
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentColor = True
      ParentFont = False
      ReadOnly = True
      TabOrder = 9
    end
    object dbme_rsn: TDBMemo
      Left = 674
      Top = 0
      Width = 244
      Height = 32
      DataField = 'TRANS_RSN'
      DataSource = DS1
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentColor = True
      ParentFont = False
      ReadOnly = True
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
    Top = 59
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
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
    end
    object Panel14: TPanel
      Left = 0
      Top = 1
      Width = 77
      Height = 36
      Caption = #51204#50857#51068#51088
      Color = 14342874
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 1
    end
    object Panel15: TPanel
      Left = 674
      Top = 1
      Width = 262
      Height = 36
      Caption = #51204#50857#49324#50976
      Color = 14342874
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 2
    end
    object Panel21: TPanel
      Left = 508
      Top = 1
      Width = 165
      Height = 36
      Caption = #51204#50857#44552#50529
      Color = 14342874
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 3
    end
    object Panel6: TPanel
      Left = 78
      Top = 1
      Width = 32
      Height = 19
      Caption = 'From'
      Color = 14342874
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 4
    end
    object Panel1: TPanel
      Left = 110
      Top = 1
      Width = 183
      Height = 36
      Caption = #48512'      '#49436'  '
      Color = 14342874
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 5
    end
    object Panel2: TPanel
      Left = 293
      Top = 1
      Width = 215
      Height = 36
      Caption = #44228' '#51221' '#44284' '#47785
      Color = 14342874
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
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
    Height = 59
    Align = alTop
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clWindowText
    Font.Height = -12
    Font.Name = #44404#47548#52404
    Font.Style = []
    ParentFont = False
    TabOrder = 1
    object Label3: TLabel
      Left = 559
      Top = 10
      Width = 24
      Height = 12
      Caption = #48512#49436
    end
    object Label5: TLabel
      Left = 308
      Top = 35
      Width = 24
      Height = 12
      Caption = #54200#49457
    end
    object Label4: TLabel
      Left = 531
      Top = 35
      Width = 48
      Height = 12
      Caption = #44228#51221#44284#47785
    end
    object Label2: TLabel
      Left = 18
      Top = 10
      Width = 48
      Height = 12
      Caption = #51204#50857#51068#51088
    end
    object Label7: TLabel
      Left = 164
      Top = 11
      Width = 18
      Height = 12
      Caption = ' - '
    end
    object Label8: TLabel
      Left = 308
      Top = 11
      Width = 24
      Height = 12
      Caption = #44396#48516
    end
    object dtp_From: TDateTimePicker
      Left = 76
      Top = 7
      Width = 86
      Height = 20
      Date = 36136.666351041700000000
      Time = 36136.666351041700000000
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 0
    end
    object dtp_To: TDateTimePicker
      Left = 183
      Top = 7
      Width = 85
      Height = 20
      Date = 36137.444003240700000000
      Time = 36137.444003240700000000
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 1
    end
    object ed_Dept: TEdit
      Left = 589
      Top = 7
      Width = 49
      Height = 20
      CharCase = ecUpperCase
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 3
      OnChange = ed_DeptChange
    end
    object dblcombx_dept: TDBLookupComboBox
      Left = 639
      Top = 7
      Width = 155
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'DEPT_CD'
      ListField = 'DEPT_NM'
      ListSource = GC7DMS.DSCU
      TabOrder = 4
      OnClick = dblcombx_deptClick
    end
    object dblcombx_Bud_Cd: TDBLookupComboBox
      Left = 338
      Top = 31
      Width = 147
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'CCD'
      ListField = 'CODNAME'
      ListSource = GC7DMS.DS03
      TabOrder = 5
    end
    object ed_Acct: TEdit
      Left = 589
      Top = 31
      Width = 49
      Height = 20
      CharCase = ecUpperCase
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 6
      OnChange = ed_AcctChange
    end
    object dblcombx_Acct_cd: TDBLookupComboBox
      Left = 639
      Top = 31
      Width = 155
      Height = 20
      BiDiMode = bdLeftToRight
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'BUD_ACCT_CD'
      ListField = 'ACCT_NM'
      ListSource = GC7DMS.DSACBUD
      ParentBiDiMode = False
      TabOrder = 7
      OnClick = dblcombx_Acct_cdClick
    end
    object bbt_select: TBitBtn
      Left = 847
      Top = 5
      Width = 85
      Height = 29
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
      TabOrder = 8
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
    object ComboBox2: TComboBox
      Left = 338
      Top = 7
      Width = 147
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      ItemHeight = 12
      TabOrder = 2
      Items.Strings = (
        #51204#52404
        #51204#50857
        #49464#47785#44036#45236#50669#48320#44221
        #48512#49436#44036#45236#50669#48320#44221)
    end
    object BitBtn2: TBitBtn
      Left = 795
      Top = 7
      Width = 24
      Height = 21
      TabOrder = 9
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
      Left = 795
      Top = 31
      Width = 24
      Height = 21
      TabOrder = 10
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
      TabOrder = 11
    end
    object bbtnDateSelector: TBitBtn
      Left = 270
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
      TabOrder = 12
      OnClick = bbtnDateSelectorClick
    end
  end
  object Panel3: TPanel
    Left = 0
    Top = 494
    Width = 936
    Height = 43
    Align = alBottom
    TabOrder = 3
    object bbt_Exit: TBitBtn
      Left = 841
      Top = 7
      Width = 85
      Height = 30
      Cursor = crHandPoint
      Caption = #51333#47308'(&X)'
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
    object bbt_Print1: TBitBtn
      Left = 9
      Top = 7
      Width = 85
      Height = 30
      Caption = #52636#47141'(&P)'
      Enabled = False
      TabOrder = 1
      OnClick = bbt_Print1Click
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
    object bbt_Excel: TBitBtn
      Left = 94
      Top = 7
      Width = 112
      Height = 30
      Hint = 'EXCEL'#47196' '#51200#51109#54633#45768#45796'.'
      Caption = #50641#49472#51200#51109'(&E)'
      Enabled = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 2
      OnClick = bbt_ExcelClick
      Glyph.Data = {
        B6050000424DB605000000000000360000002800000015000000160000000100
        18000000000080050000CE0E0000D80E00000000000000000000BFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF00BFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF00BFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BF0000FF0000FF7F7F007F7F007F7F007F7F007F7F007F7F00007F7F7F7F7F7F
        7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7FBFBF
        BF0000FF0000FFFFFF00FFFF00FFFF00FFFF00FFFFFFBFBFBF00FFFF007F7F00
        7F7F007F7F007F7F007F7F007F7F007F7F007F7F007F7F007F7F000000FF0000
        FF0000FF0000FF0000FF0000FFFFFF00FFFFFFBFBFBFBFBFBF00BFBFBFFFFF00
        7F7F007F7F007F7F007F7F007F7F007F7F007F7F007F7F00BFBFBF0000FF0000
        FF0000FF0000FF0000FF0000FFFFFFFFBFBFBFBFBFBFBFBFBF00BFBFBFBFBFBF
        FFFF007F7F007F7F007F7F007F7F007F7F007F7F00BFBFBF7F7F00FFFF00FFFF
        000000FF0000FFFFFF00FFFFFFBFBFBF7F7F00BFBFBFBFBFBF00BFBFBFBFBFBF
        BFBFBFFFFF007F7F007F7F007F7F007F7F00BFBFBF7F7F00FFFF00FFFF00FFFF
        000000FF0000FFFFFFFFBFBFBF7F7F007F7F007F7F00BFBFBF00BFBFBFBFBFBF
        BFBFBFBFBFBFFFFF007F7F007F7F00BFBFBF7F7F00FFFF00FFFF00FFFF00FFFF
        00FFFF00FFFFFFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF00BFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFFFFF00BFBFBF7F7F00FFFF00FFFF00FFFF00FFFF00FFFF
        00FFFFFFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF00BFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBF7F7F00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
        FFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF00BFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBF7F7F00FFFF00FFFF00FFFF00FFFF00FFFF00FFFFFFBFBF
        BF7F7F7FBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF00BFBFBFBFBFBF
        BFBFBFBFBFBF7F7F00FFFF00FFFF00FFFF00FFFF00FFFF00FFFFFFBFBFBF7F7F
        007F7F007F7F7FBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF00BFBFBFBFBFBF
        BFBFBF7F7F00FFFF00FFFF00FFFF00FFFF00FFFF00FFFFFFBFBFBF7F7F007F7F
        007F7F007F7F007F7F7FBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF00BFBFBFBFBFBF
        7F7F00FFFF00FFFF00FFFF00FFFF00FFFF00FFFFFFBFBFBFFFFF007F7F007F7F
        007F7F007F7F007F7F007F7F7FBFBFBFBFBFBFBFBFBFBFBFBF00BFBFBF7F7F00
        FFFF00FFFF00FFFF00FFFF00FFFF00FFFFFFBFBFBFBFBFBFBFBFBFFFFF007F7F
        007F7F007F7F007F7F007F7F007F7F7FBFBFBFBFBFBFBFBFBF007F7F00FFFF00
        FFFF00FFFF00FFFF00FFFF00FFFFFFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFFFFF
        007F7F007F7F007F7F007F7F007F7F007F7F7FBFBFBFBFBFBF00BFBFBFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFFFFF00FFFF00FFFF00FFFF00FFFF00FFFF007F7F7FBFBFBF00BFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF00BFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF00BFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF00BFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF00}
    end
  end
  object DS1: TDataSource
    DataSet = CDSet1
    Left = 392
    Top = 200
  end
  object CDSet1: TADOQuery
    Connection = GC7DMS.ADOConnection1
    LockType = ltBatchOptimistic
    Parameters = <>
    Left = 336
    Top = 200
    object CDSet1TRANS_DTE: TStringField
      DisplayLabel = #51204#50857#51068#51088
      FieldName = 'TRANS_DTE'
      EditMask = '####-##-##;0;'
    end
    object CDSet1COST_UNT: TStringField
      DisplayLabel = #48512#49436
      FieldName = 'COST_UNT'
    end
    object CDSet1LuCOST_UNT: TStringField
      DisplayLabel = #48512#49436#47749
      FieldKind = fkLookup
      FieldName = 'LuCOST_UNT'
      LookupDataSet = GC7DMS.CDSetCU
      LookupKeyFields = 'DEPT_CD'
      LookupResultField = 'DEPT_NM'
      KeyFields = 'COST_UNT'
      Size = 30
      Lookup = True
    end
    object CDSet1TO_COST_UNT: TStringField
      DisplayLabel = #49345#45824' '#48512#49436
      FieldName = 'TO_COST_UNT'
    end
    object CDSet1LuTO_COST_UNT: TStringField
      DisplayLabel = #49345#45824#48512#49436#47749
      FieldKind = fkLookup
      FieldName = 'LuTO_COST_UNT'
      LookupDataSet = GC7DMS.CDSetCU
      LookupKeyFields = 'DEPT_CD'
      LookupResultField = 'DEPT_NM'
      KeyFields = 'TO_COST_UNT'
      Size = 30
      Lookup = True
    end
    object CDSet1ACCT_CD: TStringField
      DisplayLabel = #44228#51221#44284#47785
      FieldName = 'ACCT_CD'
    end
    object CDSet1LuACCT_CD: TStringField
      DisplayLabel = #44228#51221#44284#47785#47749
      FieldKind = fkLookup
      FieldName = 'LuACCT_CD'
      LookupDataSet = GC7DMS.CDSET_ACBUD
      LookupKeyFields = 'BUD_ACCT_CD'
      LookupResultField = 'ACCT_NM'
      KeyFields = 'ACCT_CD'
      Size = 30
      Lookup = True
    end
    object CDSet1TO_ACCT_CD: TStringField
      DisplayLabel = #49345#45824' '#44228#51221
      FieldName = 'TO_ACCT_CD'
    end
    object CDSet1LuTO_ACCT: TStringField
      DisplayLabel = #49345#45824#44228#51221#44284#47785#47749
      FieldKind = fkLookup
      FieldName = 'LuTO_ACCT'
      LookupDataSet = GC7DMS.CDSET_ACBUD
      LookupKeyFields = 'BUD_ACCT_CD'
      LookupResultField = 'ACCT_NM'
      KeyFields = 'TO_ACCT_CD'
      Size = 30
      Lookup = True
    end
    object CDSet1TRANS_MONY: TFloatField
      DisplayLabel = #51204#50857#44552#50529
      FieldName = 'TRANS_MONY'
      DisplayFormat = '#,##0'
      currency = True
    end
    object CDSet1TRANS_RSN: TStringField
      DisplayLabel = #51204#50857#49324#50976
      FieldName = 'TRANS_RSN'
      Size = 100
    end
    object CDSet1LuBUD_CD: TStringField
      DisplayLabel = #54200#49457#44396#48516
      FieldKind = fkLookup
      FieldName = 'LuBUD_CD'
      LookupDataSet = GC7DMS.CDSet03
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'BUD_CD'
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
      Visible = False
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
      Visible = False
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
      Visible = False
      Size = 10
      Lookup = True
    end
    object CDSet1CaQUARTER: TStringField
      Alignment = taCenter
      DisplayLabel = #48516#44592
      FieldKind = fkCalculated
      FieldName = 'CaQUARTER'
      Visible = False
      Size = 10
      Calculated = True
    end
    object CDSet1FIS_YR: TStringField
      DisplayLabel = #54924#44228#45380#46020
      FieldName = 'FIS_YR'
    end
    object CDSet1FIS_MONTH: TStringField
      DisplayLabel = #54924#44228#50900
      FieldName = 'FIS_MONTH'
    end
    object CDSet1BUD_CD: TStringField
      DisplayLabel = #54200#49457#44396#48516
      FieldName = 'BUD_CD'
    end
    object CDSet1BUD_SEQNO: TStringField
      DisplayLabel = #50696#49328#54637#47785#48264#54840
      FieldName = 'BUD_SEQNO'
    end
    object CDSet1TRANS_SEQNO: TStringField
      DisplayLabel = #51204#50857#48264#54840
      FieldName = 'TRANS_SEQNO'
    end
    object CDSet1TO_BUD_CD: TStringField
      DisplayLabel = #49345#45824' '#54200#49457#44396#48516
      FieldName = 'TO_BUD_CD'
    end
    object CDSet1TO_BUD_SEQNO: TStringField
      DisplayLabel = #49345#45824' '#50696#49328#54637#47785#48264#54840
      FieldName = 'TO_BUD_SEQNO'
    end
    object CDSet1OLD_COST_UNT: TStringField
      FieldName = 'OLD_COST_UNT'
      Visible = False
    end
    object CDSet1OLD_BUD_CD: TStringField
      FieldName = 'OLD_BUD_CD'
      Visible = False
    end
    object CDSet1OLD_ACCT_CD: TStringField
      FieldName = 'OLD_ACCT_CD'
      Visible = False
    end
    object CDSet1OLD_BUD_SEQNO: TStringField
      FieldName = 'OLD_BUD_SEQNO'
      Visible = False
    end
    object CDSet1OLD_TRANS_MONY: TFloatField
      FieldName = 'OLD_TRANS_MONY'
      Visible = False
    end
    object CDSet1HOSPI: TStringField
      FieldName = 'HOSPI'
      Visible = False
    end
    object CDSet1LUHOSPI: TStringField
      FieldKind = fkLookup
      FieldName = 'LUHOSPI'
      LookupDataSet = GC7DMS.CDSet07
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'HOSPI'
      Visible = False
      Lookup = True
    end
  end
end
