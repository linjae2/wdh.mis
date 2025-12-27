object GB6990S: TGB6990S
  Left = 334
  Top = 256
  BorderStyle = bsSingle
  Caption = 'GB6990S-'#53748#51649#44552' DATA '#51312#54924
  ClientHeight = 507
  ClientWidth = 838
  Color = clBtnFace
  Font.Charset = HANGEUL_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = #44404#47548#52404
  Font.Style = []
  FormStyle = fsMDIChild
  KeyPreview = True
  OldCreateOrder = True
  Position = poScreenCenter
  Visible = True
  OnClose = FormClose
  OnCloseQuery = FormCloseQuery
  OnKeyDown = FormKeyDown
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 838
    Height = 41
    Align = alTop
    BevelInner = bvLowered
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = #44404#47548#52404
    Font.Style = []
    ParentFont = False
    TabOrder = 0
    object Label2: TLabel
      Left = 30
      Top = 14
      Width = 56
      Height = 13
      Caption = #44060#51064#48264#54840
    end
    object Label55: TLabel
      Left = 180
      Top = 14
      Width = 28
      Height = 13
      Caption = #49457#47749
    end
    object bbt_Query: TBitBtn
      Left = 550
      Top = 3
      Width = 95
      Height = 35
      Caption = #51312#54924'(&F)'
      TabOrder = 3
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
    object ed_ID: TEdit
      Left = 96
      Top = 10
      Width = 49
      Height = 21
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 5
      TabOrder = 0
      OnChange = ed_IDChange
      OnKeyDown = ed_IDKeyDown
    end
    object bbt_Close: TBitBtn
      Left = 734
      Top = 3
      Width = 95
      Height = 35
      Caption = #51333#47308'(&X)'
      TabOrder = 4
      OnClick = bbt_CloseClick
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
    object rg_GB: TRadioGroup
      Left = 330
      Top = 2
      Width = 181
      Height = 34
      Columns = 2
      ItemIndex = 0
      Items.Strings = (
        #51221#44508#53748#51649
        #51473#44036#51221#49328)
      TabOrder = 2
    end
    object ed_NM: TEdit
      Left = 216
      Top = 10
      Width = 73
      Height = 21
      ImeMode = imSHanguel
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 10
      TabOrder = 1
      OnKeyDown = ed_NMKeyDown
    end
  end
  object grbx_Basic: TGroupBox
    Left = 0
    Top = 41
    Width = 838
    Height = 107
    Align = alTop
    Caption = #44592#48376#49324#54637
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = #44404#47548#52404
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 1
    object Label9: TLabel
      Left = 18
      Top = 84
      Width = 56
      Height = 13
      Caption = #53748' '#51649' '#51068
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label15: TLabel
      Left = 642
      Top = 84
      Width = 70
      Height = 13
      Caption = #50672'  '#46973'  '#52376
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label16: TLabel
      Left = 210
      Top = 84
      Width = 56
      Height = 13
      Caption = #53748#51649#49324#50976
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label81: TLabel
      Left = 18
      Top = 15
      Width = 56
      Height = 13
      Caption = #49457'    '#47749
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label84: TLabel
      Left = 210
      Top = 15
      Width = 56
      Height = 13
      Caption = #51452#48124#48264#54840
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label1: TLabel
      Left = 18
      Top = 38
      Width = 56
      Height = 13
      Caption = #51649'    '#51333
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label3: TLabel
      Left = 210
      Top = 38
      Width = 56
      Height = 13
      Caption = #51649'    '#44553
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label4: TLabel
      Left = 414
      Top = 38
      Width = 56
      Height = 13
      Caption = #48512'    '#49436
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label5: TLabel
      Left = 642
      Top = 38
      Width = 70
      Height = 13
      Caption = #54840'      '#48393
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label6: TLabel
      Left = 210
      Top = 61
      Width = 56
      Height = 13
      Caption = #51452'    '#49548
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label7: TLabel
      Left = 18
      Top = 61
      Width = 56
      Height = 13
      Caption = #51077#49324#51068#51088
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label8: TLabel
      Left = 642
      Top = 62
      Width = 70
      Height = 13
      Caption = #51473#44036#51221#49328#51068
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label54: TLabel
      Left = 642
      Top = 16
      Width = 70
      Height = 13
      Caption = #51089#50629'  '#51068#51088
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object dbed_NM: TDBEdit
      Left = 84
      Top = 12
      Width = 103
      Height = 21
      TabStop = False
      Color = 8421440
      DataField = 'NM'
      DataSource = DS1
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clAqua
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      ReadOnly = True
      TabOrder = 2
    end
    object dbed_SSN: TDBEdit
      Left = 276
      Top = 12
      Width = 115
      Height = 21
      TabStop = False
      Color = 8421440
      DataField = 'SSN'
      DataSource = DS1
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clAqua
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      ReadOnly = True
      TabOrder = 3
    end
    object dbed_Posrk: TDBEdit
      Left = 276
      Top = 35
      Width = 115
      Height = 21
      TabStop = False
      Color = 8421440
      DataField = 'POSRK_CD'
      DataSource = DS1
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clAqua
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      ReadOnly = True
      TabOrder = 4
    end
    object dbed_Jobtype: TDBEdit
      Left = 84
      Top = 35
      Width = 103
      Height = 21
      TabStop = False
      Color = 8421440
      DataField = 'JOBTYPE_CD'
      DataSource = DS1
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clAqua
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      ReadOnly = True
      TabOrder = 5
    end
    object dbed_CostUnt: TDBEdit
      Left = 480
      Top = 35
      Width = 139
      Height = 21
      TabStop = False
      Color = 8421440
      DataField = 'Dept_Name'
      DataSource = DS1
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clAqua
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      ReadOnly = True
      TabOrder = 6
    end
    object dbed_Pystep: TDBEdit
      Left = 720
      Top = 35
      Width = 109
      Height = 21
      TabStop = False
      Color = 8421440
      DataField = 'PYSTEP'
      DataSource = DS1
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clAqua
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      ReadOnly = True
      TabOrder = 7
    end
    object dbed_ADDR: TDBEdit
      Left = 276
      Top = 58
      Width = 343
      Height = 21
      TabStop = False
      Color = 8421440
      DataField = 'ADDR'
      DataSource = DS1
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clAqua
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeMode = imSHanguel
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      ReadOnly = True
      TabOrder = 8
    end
    object dbed_Indate: TDBEdit
      Left = 84
      Top = 58
      Width = 103
      Height = 21
      TabStop = False
      Color = 8421440
      DataField = 'IN_HOSPI_DT'
      DataSource = DS1
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clAqua
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      ReadOnly = True
      TabOrder = 9
    end
    object dbed_Phone: TDBEdit
      Left = 720
      Top = 80
      Width = 109
      Height = 21
      Color = 8421440
      DataField = 'TELEPHONE'
      DataSource = DS1
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clAqua
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 17
      ParentFont = False
      ReadOnly = True
      TabOrder = 1
    end
    object dbed_Ret_Rsn: TDBEdit
      Left = 276
      Top = 80
      Width = 343
      Height = 21
      Color = 8421440
      DataField = 'RET_RSN'
      DataSource = DS1
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clAqua
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeMode = imSHanguel
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      ReadOnly = True
      TabOrder = 0
    end
    object dbed_Mid_Ret: TDBEdit
      Left = 720
      Top = 58
      Width = 109
      Height = 21
      TabStop = False
      Color = 8421440
      DataField = 'MID_RET_DT'
      DataSource = DS1
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clYellow
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      ReadOnly = True
      TabOrder = 10
    end
    object dbed_Ret_Dt: TDBEdit
      Left = 84
      Top = 80
      Width = 103
      Height = 21
      TabStop = False
      Color = 8421440
      DataField = 'RET_DT'
      DataSource = DS1
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clAqua
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      ReadOnly = True
      TabOrder = 11
    end
    object dbed_Adjmt_dt: TDBEdit
      Left = 720
      Top = 12
      Width = 109
      Height = 21
      TabStop = False
      Color = 8421440
      DataField = 'ADJMT_DT'
      DataSource = DS1
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clLime
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      ReadOnly = True
      TabOrder = 12
    end
  end
  object GroupBox1: TGroupBox
    Left = 0
    Top = 148
    Width = 838
    Height = 340
    Align = alClient
    Caption = #49464#48512#45236#50669
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = #44404#47548#52404
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 2
    object Label39: TLabel
      Left = 312
      Top = 245
      Width = 98
      Height = 13
      Caption = #51204#54872#44552#65293#48376'  '#50896
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label40: TLabel
      Left = 606
      Top = 16
      Width = 98
      Height = 13
      Caption = #44553' '#49885' '#48708' '#54872' '#51077
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label44: TLabel
      Left = 312
      Top = 268
      Width = 98
      Height = 13
      Caption = #51204#54872#44552#65293#54028#44204#51648
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label45: TLabel
      Left = 606
      Top = 39
      Width = 98
      Height = 13
      Caption = #44368' '#53685' '#48708' '#54872' '#51077
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label46: TLabel
      Left = 606
      Top = 62
      Width = 98
      Height = 13
      Caption = #50900#52264' '#49688#45817' '#54872#51077
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label47: TLabel
      Left = 606
      Top = 85
      Width = 98
      Height = 13
      Caption = #51032' '#47308' '#48372' '#54744' '#47308
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label48: TLabel
      Left = 606
      Top = 108
      Width = 98
      Height = 13
      Caption = #44553'  '#50668'  '#54872'  '#51077
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label41: TLabel
      Left = 312
      Top = 222
      Width = 98
      Height = 13
      Caption = #53748#51649#50672#44552#48372#54744#44552
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label42: TLabel
      Left = 312
      Top = 108
      Width = 98
      Height = 13
      Caption = #50900'  '#52264'  '#49688'  '#45817
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label43: TLabel
      Left = 312
      Top = 130
      Width = 98
      Height = 13
      Caption = #49345'    '#50668'    '#44552
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label10: TLabel
      Left = 18
      Top = 39
      Width = 98
      Height = 13
      Caption = #54028'  '#44204'  '#50900'  '#49688
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label11: TLabel
      Left = 18
      Top = 153
      Width = 98
      Height = 13
      Caption = #53748#51649#44552'  '#51201#50857#50984
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label12: TLabel
      Left = 18
      Top = 62
      Width = 98
      Height = 13
      Caption = #45572'  '#51201'  '#50900'  '#49688
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label13: TLabel
      Left = 18
      Top = 108
      Width = 98
      Height = 13
      Caption = #45800#52404#53748#51649#48372#54744'NO'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label14: TLabel
      Left = 18
      Top = 176
      Width = 98
      Height = 13
      Caption = #53685'  '#49345'  '#51076'  '#44552
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label17: TLabel
      Left = 18
      Top = 199
      Width = 98
      Height = 13
      Caption = #54217'  '#44512'  '#51076'  '#44552
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label18: TLabel
      Left = 18
      Top = 268
      Width = 98
      Height = 13
      Caption = #53748'    '#51649'    '#44552
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label19: TLabel
      Left = 18
      Top = 245
      Width = 98
      Height = 13
      Caption = #47749#50696' '#53748#51649' '#49688#45817
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label20: TLabel
      Left = 18
      Top = 85
      Width = 98
      Height = 13
      Caption = #45572'  '#51201'  '#45380'  '#49688
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label21: TLabel
      Left = 18
      Top = 314
      Width = 98
      Height = 13
      Caption = #52509'  '#53748'  '#51649'  '#44552
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label22: TLabel
      Left = 606
      Top = 153
      Width = 98
      Height = 13
      Caption = #53748#51649' '#49548#46301' '#44277#51228
      Color = clBtnFace
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clPurple
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentColor = False
      ParentFont = False
    end
    object Label23: TLabel
      Left = 606
      Top = 268
      Width = 98
      Height = 13
      Caption = #49464'  '#50529'  '#44277'  '#51228
      Color = clBtnFace
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clPurple
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentColor = False
      ParentFont = False
    end
    object Label24: TLabel
      Left = 606
      Top = 176
      Width = 98
      Height = 13
      Caption = #53748#51649' '#44284#49464' '#54364#51456
      Color = clBtnFace
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clPurple
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentColor = False
      ParentFont = False
    end
    object Label25: TLabel
      Left = 606
      Top = 291
      Width = 98
      Height = 13
      Caption = #44049'    '#44540'    '#49464
      Color = clBtnFace
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clPurple
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentColor = False
      ParentFont = False
    end
    object Label26: TLabel
      Left = 606
      Top = 314
      Width = 98
      Height = 13
      Caption = #51452'    '#48124'    '#49464
      Color = clBtnFace
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clPurple
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentColor = False
      ParentFont = False
    end
    object Label27: TLabel
      Left = 606
      Top = 245
      Width = 98
      Height = 13
      Caption = #49328'  '#52636'  '#49464'  '#50529
      Color = clBtnFace
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clPurple
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentColor = False
      ParentFont = False
    end
    object Label28: TLabel
      Left = 312
      Top = 153
      Width = 98
      Height = 13
      Caption = #55092#51068' '#48324#46020' '#51648#44553
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label29: TLabel
      Left = 312
      Top = 176
      Width = 98
      Height = 13
      Caption = #49884#44036#50808#48324#46020#51648#44553
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label30: TLabel
      Left = 312
      Top = 199
      Width = 98
      Height = 13
      Caption = #50556#44036' '#48324#46020' '#51648#44553
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label32: TLabel
      Left = 18
      Top = 222
      Width = 98
      Height = 13
      Caption = #53748'  '#51649'  '#49688'  '#45817
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label33: TLabel
      Left = 606
      Top = 199
      Width = 98
      Height = 13
      Caption = #54217#44512' '#44284#49464' '#54364#51456
      Color = clBtnFace
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clPurple
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentColor = False
      ParentFont = False
    end
    object Label34: TLabel
      Left = 606
      Top = 222
      Width = 98
      Height = 13
      Caption = #50672#54217#44512#49328#52636#49464#50529
      Color = clBtnFace
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clPurple
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentColor = False
      ParentFont = False
    end
    object Label35: TLabel
      Left = 606
      Top = 130
      Width = 98
      Height = 13
      Caption = #49464'  '#50529'  '#44277'  '#51228
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label31: TLabel
      Left = 18
      Top = 130
      Width = 98
      Height = 13
      Caption = #53748' '#51649' '#50672' '#44552' NO'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label36: TLabel
      Left = 312
      Top = 291
      Width = 98
      Height = 13
      Caption = #52292' '#44428' '#50517' '#47448' '#44552
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label37: TLabel
      Left = 312
      Top = 314
      Width = 98
      Height = 13
      Caption = #44256' '#50857' '#48372' '#54744' '#47308
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label38: TLabel
      Left = 18
      Top = 16
      Width = 98
      Height = 13
      Caption = #44048'  '#50529'  '#50900'  '#49688
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label49: TLabel
      Left = 18
      Top = 291
      Width = 98
      Height = 13
      Caption = #44048'    '#50529'    '#44552
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label50: TLabel
      Left = 312
      Top = 16
      Width = 98
      Height = 13
      Caption = #48372#46972#47588#53748#51649#49688#45817
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label51: TLabel
      Left = 312
      Top = 39
      Width = 98
      Height = 13
      Caption = #48372#46972#47588#47749#53748#49688#45817
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label52: TLabel
      Left = 312
      Top = 62
      Width = 98
      Height = 13
      Caption = #48372#46972#47588'  '#53748#51649#44552
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label53: TLabel
      Left = 312
      Top = 85
      Width = 98
      Height = 13
      Caption = #48372#46972#47588#52509#48512#45812#44552
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object dbed_B3: TDBEdit
      Left = 714
      Top = 13
      Width = 115
      Height = 21
      Color = 8421440
      Ctl3D = True
      DataField = 'MEAL_SPRT_RET'
      DataSource = DS1
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clAqua
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 11
      ParentCtl3D = False
      ParentFont = False
      ReadOnly = True
      TabOrder = 0
    end
    object dbed_B4: TDBEdit
      Left = 714
      Top = 36
      Width = 115
      Height = 21
      Color = 8421440
      Ctl3D = True
      DataField = 'TRAF_SPRT_RET'
      DataSource = DS1
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clAqua
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 11
      ParentCtl3D = False
      ParentFont = False
      ReadOnly = True
      TabOrder = 1
    end
    object dbed_B5: TDBEdit
      Left = 714
      Top = 59
      Width = 115
      Height = 21
      Color = 8421440
      Ctl3D = True
      DataField = 'NOREST_RET'
      DataSource = DS1
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clAqua
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 11
      ParentCtl3D = False
      ParentFont = False
      ReadOnly = True
      TabOrder = 2
    end
    object dbed_B6: TDBEdit
      Left = 714
      Top = 82
      Width = 115
      Height = 21
      Color = 8421440
      Ctl3D = True
      DataField = 'CAREINS_MN'
      DataSource = DS1
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clAqua
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 11
      ParentCtl3D = False
      ParentFont = False
      ReadOnly = True
      TabOrder = 3
    end
    object dbed_B7: TDBEdit
      Left = 714
      Top = 105
      Width = 115
      Height = 21
      Color = 8421440
      Ctl3D = True
      DataField = 'PY_RET'
      DataSource = DS1
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clAqua
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 11
      ParentCtl3D = False
      ParentFont = False
      ReadOnly = True
      TabOrder = 4
    end
    object dbed_B1: TDBEdit
      Left = 420
      Top = 242
      Width = 115
      Height = 21
      Color = 8421440
      Ctl3D = True
      DataField = 'NPEN_BON'
      DataSource = DS1
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clAqua
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 11
      ParentCtl3D = False
      ParentFont = False
      ReadOnly = True
      TabOrder = 5
    end
    object dbed_B2: TDBEdit
      Left = 420
      Top = 265
      Width = 115
      Height = 21
      Color = 8421440
      Ctl3D = True
      DataField = 'NPEN_PA'
      DataSource = DS1
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clAqua
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 11
      ParentCtl3D = False
      ParentFont = False
      ReadOnly = True
      TabOrder = 6
    end
    object dbed_A1: TDBEdit
      Left = 420
      Top = 219
      Width = 115
      Height = 21
      Color = 8421440
      Ctl3D = True
      DataField = 'RINSU_MONY'
      DataSource = DS1
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clAqua
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 11
      ParentCtl3D = False
      ParentFont = False
      ReadOnly = True
      TabOrder = 7
    end
    object dbed_A2: TDBEdit
      Left = 420
      Top = 105
      Width = 115
      Height = 21
      Color = 8421440
      Ctl3D = True
      DataField = 'YMVAC'
      DataSource = DS1
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clAqua
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 11
      ParentCtl3D = False
      ParentFont = False
      ReadOnly = True
      TabOrder = 8
    end
    object dbed_A3: TDBEdit
      Left = 420
      Top = 127
      Width = 115
      Height = 21
      Color = 8421440
      Ctl3D = True
      DataField = 'B_OTH_PY'
      DataSource = DS1
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clAqua
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 11
      ParentCtl3D = False
      ParentFont = False
      ReadOnly = True
      TabOrder = 9
    end
    object DBEdit1: TDBEdit
      Left = 126
      Top = 36
      Width = 115
      Height = 21
      Color = 8421440
      Ctl3D = True
      DataField = 'PA_MON_CNT'
      DataSource = DS1
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clAqua
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 11
      ParentCtl3D = False
      ParentFont = False
      ReadOnly = True
      TabOrder = 10
    end
    object DBEdit2: TDBEdit
      Left = 126
      Top = 59
      Width = 115
      Height = 21
      Color = 8421440
      Ctl3D = True
      DataField = 'ACCU_MON'
      DataSource = DS1
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clAqua
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 11
      ParentCtl3D = False
      ParentFont = False
      ReadOnly = True
      TabOrder = 11
    end
    object DBEdit3: TDBEdit
      Left = 126
      Top = 82
      Width = 115
      Height = 21
      Color = 8421440
      Ctl3D = True
      DataField = 'ACCU_YR'
      DataSource = DS1
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clAqua
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 11
      ParentCtl3D = False
      ParentFont = False
      ReadOnly = True
      TabOrder = 12
    end
    object DBEdit4: TDBEdit
      Left = 126
      Top = 150
      Width = 115
      Height = 21
      Color = 8421440
      Ctl3D = True
      DataField = 'RETMN_APP'
      DataSource = DS1
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clAqua
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 11
      ParentCtl3D = False
      ParentFont = False
      ReadOnly = True
      TabOrder = 13
    end
    object DBEdit5: TDBEdit
      Left = 126
      Top = 105
      Width = 115
      Height = 21
      Color = 8421440
      Ctl3D = True
      DataField = 'RINSU_NO'
      DataSource = DS1
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clAqua
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 11
      ParentCtl3D = False
      ParentFont = False
      ReadOnly = True
      TabOrder = 14
    end
    object DBEdit6: TDBEdit
      Left = 126
      Top = 173
      Width = 115
      Height = 21
      Color = 8421440
      Ctl3D = True
      DataField = 'NORMAL_SAL'
      DataSource = DS1
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clAqua
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 11
      ParentCtl3D = False
      ParentFont = False
      ReadOnly = True
      TabOrder = 15
    end
    object DBEdit7: TDBEdit
      Left = 714
      Top = 150
      Width = 115
      Height = 21
      Color = 8421440
      Ctl3D = True
      DataField = 'RET_INCM_D'
      DataSource = DS1
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clAqua
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 11
      ParentCtl3D = False
      ParentFont = False
      ReadOnly = True
      TabOrder = 16
    end
    object DBEdit8: TDBEdit
      Left = 714
      Top = 173
      Width = 115
      Height = 21
      Color = 8421440
      Ctl3D = True
      DataField = 'RET_INCM_T'
      DataSource = DS1
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clAqua
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 11
      ParentCtl3D = False
      ParentFont = False
      ReadOnly = True
      TabOrder = 17
    end
    object DBEdit9: TDBEdit
      Left = 714
      Top = 242
      Width = 115
      Height = 21
      Color = 8421440
      Ctl3D = True
      DataField = 'COMPUT_TAX'
      DataSource = DS1
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clAqua
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 11
      ParentCtl3D = False
      ParentFont = False
      ReadOnly = True
      TabOrder = 18
    end
    object DBEdit10: TDBEdit
      Left = 714
      Top = 265
      Width = 115
      Height = 21
      Color = 8421440
      Ctl3D = True
      DataField = 'TAXD'
      DataSource = DS1
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clAqua
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 11
      ParentCtl3D = False
      ParentFont = False
      ReadOnly = True
      TabOrder = 19
    end
    object DBEdit11: TDBEdit
      Left = 714
      Top = 288
      Width = 115
      Height = 21
      Color = 8421440
      Ctl3D = True
      DataField = 'GATAX'
      DataSource = DS1
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clAqua
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 11
      ParentCtl3D = False
      ParentFont = False
      ReadOnly = True
      TabOrder = 20
    end
    object DBEdit12: TDBEdit
      Left = 714
      Top = 311
      Width = 115
      Height = 21
      Color = 8421440
      Ctl3D = True
      DataField = 'RES_TAX'
      DataSource = DS1
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clAqua
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 11
      ParentCtl3D = False
      ParentFont = False
      ReadOnly = True
      TabOrder = 21
    end
    object DBEdit13: TDBEdit
      Left = 420
      Top = 150
      Width = 115
      Height = 21
      Color = 8421440
      Ctl3D = True
      DataField = 'HOLI_PY'
      DataSource = DS1
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clAqua
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 11
      ParentCtl3D = False
      ParentFont = False
      ReadOnly = True
      TabOrder = 22
    end
    object DBEdit14: TDBEdit
      Left = 420
      Top = 173
      Width = 115
      Height = 21
      Color = 8421440
      Ctl3D = True
      DataField = 'OT_PY'
      DataSource = DS1
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clAqua
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 11
      ParentCtl3D = False
      ParentFont = False
      ReadOnly = True
      TabOrder = 23
    end
    object DBEdit15: TDBEdit
      Left = 420
      Top = 196
      Width = 115
      Height = 21
      Color = 8421440
      Ctl3D = True
      DataField = 'NGT_PY'
      DataSource = DS1
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clAqua
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 11
      ParentCtl3D = False
      ParentFont = False
      ReadOnly = True
      TabOrder = 24
    end
    object DBEdit17: TDBEdit
      Left = 126
      Top = 219
      Width = 115
      Height = 21
      Color = 8421440
      Ctl3D = True
      DataField = 'RET_ALW'
      DataSource = DS1
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clAqua
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 11
      ParentCtl3D = False
      ParentFont = False
      ReadOnly = True
      TabOrder = 25
    end
    object DBEdit19: TDBEdit
      Left = 714
      Top = 196
      Width = 115
      Height = 21
      Color = 8421440
      Ctl3D = True
      DataField = 'AVR_TAXST'
      DataSource = DS1
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clAqua
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 11
      ParentCtl3D = False
      ParentFont = False
      ReadOnly = True
      TabOrder = 26
    end
    object DBEdit20: TDBEdit
      Left = 714
      Top = 219
      Width = 115
      Height = 21
      Color = 8421440
      Ctl3D = True
      DataField = 'EXP_WORKAT'
      DataSource = DS1
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clAqua
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 11
      ParentCtl3D = False
      ParentFont = False
      ReadOnly = True
      TabOrder = 27
    end
    object DBEdit21: TDBEdit
      Left = 126
      Top = 196
      Width = 115
      Height = 21
      Color = 8421440
      Ctl3D = True
      DataField = 'AVR_SALARY'
      DataSource = DS1
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clAqua
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 11
      ParentCtl3D = False
      ParentFont = False
      ReadOnly = True
      TabOrder = 28
    end
    object DBEdit22: TDBEdit
      Left = 126
      Top = 265
      Width = 115
      Height = 21
      Color = 8421440
      Ctl3D = True
      DataField = 'RET_MONY'
      DataSource = DS1
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clAqua
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 11
      ParentCtl3D = False
      ParentFont = False
      ReadOnly = True
      TabOrder = 29
    end
    object DBEdit23: TDBEdit
      Left = 126
      Top = 311
      Width = 115
      Height = 21
      Color = 8421440
      Ctl3D = True
      DataField = 'RET_MN_TOT'
      DataSource = DS1
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clAqua
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 11
      ParentCtl3D = False
      ParentFont = False
      ReadOnly = True
      TabOrder = 30
    end
    object DBEdit24: TDBEdit
      Left = 126
      Top = 242
      Width = 115
      Height = 21
      Color = 8421440
      Ctl3D = True
      DataField = 'HRET_ALW'
      DataSource = DS1
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clAqua
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 11
      ParentCtl3D = False
      ParentFont = False
      ReadOnly = True
      TabOrder = 31
    end
    object DBEdit18: TDBEdit
      Left = 714
      Top = 127
      Width = 115
      Height = 21
      Color = 8421440
      Ctl3D = True
      DataField = 'TAX_RET'
      DataSource = DS1
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clAqua
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 11
      ParentCtl3D = False
      ParentFont = False
      ReadOnly = True
      TabOrder = 32
    end
    object DBEdit16: TDBEdit
      Left = 126
      Top = 127
      Width = 115
      Height = 21
      Color = 8421440
      Ctl3D = True
      DataField = 'RET_PNO'
      DataSource = DS1
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clAqua
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 11
      ParentCtl3D = False
      ParentFont = False
      ReadOnly = True
      TabOrder = 33
    end
    object DBEdit25: TDBEdit
      Left = 420
      Top = 288
      Width = 115
      Height = 21
      Color = 8421440
      Ctl3D = True
      DataField = 'CREDIT_ATTMONY'
      DataSource = DS1
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clAqua
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 11
      ParentCtl3D = False
      ParentFont = False
      ReadOnly = True
      TabOrder = 34
    end
    object DBEdit26: TDBEdit
      Left = 420
      Top = 311
      Width = 115
      Height = 21
      Color = 8421440
      Ctl3D = True
      DataField = 'EMP_INS'
      DataSource = DS1
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clAqua
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 11
      ParentCtl3D = False
      ParentFont = False
      ReadOnly = True
      TabOrder = 35
    end
    object DBEdit27: TDBEdit
      Left = 126
      Top = 13
      Width = 115
      Height = 21
      Color = 8421440
      Ctl3D = True
      DataField = 'DB_MON_CNT'
      DataSource = DS1
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clAqua
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 11
      ParentCtl3D = False
      ParentFont = False
      ReadOnly = True
      TabOrder = 36
    end
    object DBEdit28: TDBEdit
      Left = 126
      Top = 288
      Width = 115
      Height = 21
      Color = 8421440
      Ctl3D = True
      DataField = 'RPT_MINUS_MONY'
      DataSource = DS1
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clAqua
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 11
      ParentCtl3D = False
      ParentFont = False
      ReadOnly = True
      TabOrder = 37
    end
    object DBEdit29: TDBEdit
      Left = 420
      Top = 13
      Width = 115
      Height = 21
      Color = 8421440
      Ctl3D = True
      DataField = 'RPT_BORA_RET_ALW'
      DataSource = DS1
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clAqua
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 11
      ParentCtl3D = False
      ParentFont = False
      ReadOnly = True
      TabOrder = 38
    end
    object DBEdit30: TDBEdit
      Left = 420
      Top = 36
      Width = 115
      Height = 21
      Color = 8421440
      Ctl3D = True
      DataField = 'RPT_BORA_HRET_ALW'
      DataSource = DS1
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clAqua
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 11
      ParentCtl3D = False
      ParentFont = False
      ReadOnly = True
      TabOrder = 39
    end
    object DBEdit31: TDBEdit
      Left = 420
      Top = 59
      Width = 115
      Height = 21
      Color = 8421440
      Ctl3D = True
      DataField = 'RPT_BORA_RET_MONY'
      DataSource = DS1
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clAqua
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 11
      ParentCtl3D = False
      ParentFont = False
      ReadOnly = True
      TabOrder = 40
    end
    object DBEdit32: TDBEdit
      Left = 420
      Top = 82
      Width = 115
      Height = 21
      Color = 8421440
      Ctl3D = True
      DataField = 'BORA_RET_MN'
      DataSource = DS1
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clAqua
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 11
      ParentCtl3D = False
      ParentFont = False
      ReadOnly = True
      TabOrder = 41
    end
    object Memo1: TMemo
      Left = 144
      Top = 256
      Width = 553
      Height = 73
      ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
      Lines.Strings = (
        'Memo1')
      TabOrder = 42
      Visible = False
    end
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 488
    Width = 838
    Height = 19
    Panels = <>
  end
  object DS1: TDataSource
    DataSet = CDSet1
    Left = 712
    Top = 20
  end
  object CDSet1: TADOQuery
    Connection = GBDMS.ADOConnection1
    LockType = ltBatchOptimistic
    Parameters = <>
    SQL.Strings = (
      '  SELECT   A.ID'#9#9'     /*'#44060#51064#48264#54840'*/'#9#9#9'ID,               '
      '  '#9#9'A.RET_DT'#9#9'/*'#53748#51649#51068#51088'*/'#9#9#9'RET_DT,           '
      '  '#9#9'A.ADJMT_DT'#9'/*'#51089#50629#51068#51088'*/'#9#9#9'ADJMT_DT,         '
      '  '#9#9'A.MID_RET_DT'#9'/*'#51473#44036#53748#51649#51068#51088'*/'#9#9'MID_RET_DT,       '
      '  '#9#9'A.JOBTYPE_CD'#9'/*'#51649#51333#53076#46300'*/'#9#9#9'JOBTYPE_CD,       '
      '  '#9#9'A.NM'#9#9#9'/*'#49457#47749'*/'#9#9#9#9'NM,               '
      '  '#9#9'A.SSN'#9#9'/*'#51452#48124#46321#47197#48264#54840'*/'#9#9'SSN,              '
      '  '#9#9'A.JOBTYPE1_CD'#9'/*'#51649#51333#44396#48516'*/'#9#9#9'JOBTYPE1_CD,      '
      '  '#9#9'A.POSRK_CD'#9'/*'#51649#44553#53076#46300'*/'#9#9#9'POSRK_CD,         '
      '  '#9#9'A.COST_UNT_CD'#9'/*'#52293#51076#54924#44228#45800#50948#53076#46300'*/'#9'COST_UNT_CD,      '
      '  '#9#9'A.CU_DUTY_CD'#9'/*'#54788#51116#51649#52293#53076#46300'*/'#9#9'CU_DUTY_CD,       '
      '  '#9#9'A.PYSTEP'#9#9'/*'#54840#48393'*/'#9#9#9#9'PYSTEP,           '
      '  '#9#9'A.IN_HOSPI_DT'#9'/*'#51077#49324#51068#51088'*/'#9#9#9'IN_HOSPI_DT,       '
      '  '#9#9'A.TELEPHONE'#9'/*'#50672#46973#52376#51204#54868#48264#54840'*/'#9#9'TELEPHONE,         '
      '  '#9#9'A.ADDR'#9#9'/*'#51452#49548'*/'#9#9#9#9'ADDR,              '
      '  '#9#9'A.RET_RSN'#9#9'/*'#53748#51649#49324#50976'*/'#9#9#9'RET_RSN,           '
      '  '#9#9'B.RINSU_NO'#9'/*'#45800#52404#53748#51649#48372#54744#48264#54840'*/'#9'RINSU_NO,          '
      '  '#9#9'C.RET_PNO'#9#9'/*'#53748#51649#50672#44552#48264#54840'*/'#9#9'RET_PNO,           '
      '  '#9#9'B.PY_BOOK_1'#9'/*'#44228#51340#48264#54840'*/'#9#9#9'PY_BOOK_1,         '
      '  '#9#9'A.T_WK_DAYS'#9'/*'#52509#44540#47924#51068#49688'*/'#9#9#9'T_WK_DAYS,         '
      '  '#9#9'A.RET_ALW'#9#9'/*'#53748#51649#49688#45817'*/'#9#9#9'RET_ALW,           '
      '  '#9#9'A.RET_INCM_D'#9'/*'#53748#51649#49548#46301#44277#51228'*/'#9#9'RET_INCM_D,        '
      '  '#9#9'A.RET_INCM_T'#9'/*'#53748#51649#49548#46301#44284#49464#54364#51456'*/'#9'RET_INCM_T,        '
      '  '#9#9'A.AVR_TAXST'#9'/*'#54217#44512#44284#49464#54364#51456'*/'#9#9'AVR_TAXST,         '
      '  '#9#9'A.EXP_WORKAT'#9'/*'#50672#54217#44512#49328#52636#49464#50529'*/'#9#9'EXP_WORKAT,        '
      '  '#9#9'A.COMPUT_TAX'#9'/*'#49328#52636#49464#50529'*/'#9#9#9'COMPUT_TAX,        '
      '  '#9#9'A.TAXD'#9#9'/*'#49464#50529#44277#51228'*/'#9#9#9'TAXD,              '
      '  '#9#9'A.GATAX'#9#9'/*'#44049#44540#49464'*/'#9#9#9'GATAX,             '
      '  '#9#9'A.RES_TAX'#9#9'/*'#51452#48124#49464'*/'#9#9#9'RES_TAX,           '
      '  '#9#9'A.DB_MON_CNT'#9'/*'#44048#50529#50900#49688'*/'#9#9#9'DB_MON_CNT,        '
      '  '#9#9'A.PA_MON_CNT'#9'/*'#54028#44204#50900#49688'*/'#9#9#9'PA_MON_CNT,        '
      '  '#9#9'A.ACCU_MON'#9'/*'#45572#51201#50900#49688'*/'#9#9#9'ACCU_MON,          '
      '  '#9#9'A.ACCU_YR'#9#9'/*'#45572#51201#45380#49688'*/'#9#9#9'ACCU_YR,           '
      '  '#9#9'A.RETMN_APP'#9'/*'#53748#51649#44552#51201#50857#50984'*/'#9#9'RETMN_APP,         '
      '  '#9#9'A.YEAR_YN'#9#9'/*'#51092#50668#44060#50900#51012' 1'#45380#51004#47196'*/'#9'YEAR_YN,           '
      '  '#9#9'A.HRET_YN'#9#9'/*'#47749#50696#53748#51649#50668#48512'*/'#9#9'HRET_YN,           '
      '  '#9#9'A.HRET_ALW'#9'/*'#47749#50696#53748#51649#49688#45817'*/'#9#9'HRET_ALW,          '
      '  '#9#9'A.RINSU_MONY'#9'/*'#53748#51649#50672#44552#48372#54744#44552'*/'#9#9'RINSU_MONY,        '
      '  '#9#9'A.YMVAC'#9#9'/*'#45380#50900#52264'*/'#9#9#9'YMVAC,             '
      '  '#9#9'A.AVR_SALARY'#9'/*'#54217#44512#51076#44552'*/'#9#9#9'AVR_SALARY,        '
      '  '#9#9'A.RET_MONY'#9'/*'#53748#51649#44552'*/'#9#9#9'RET_MONY,          '
      '  '#9#9'A.B_OTH_PY'#9'/*'#49345#50668#44552#48324#46020#51648#44553'*/'#9#9'B_OTH_PY,          '
      '  '#9#9'CASE ( CASE A.JOBTYPE1_CD WHEN '#39'3'#39' THEN '#39'Y'#39'            '
      '  '#9#9'                          WHEN '#39'4'#39' THEN '#39'Y'#39'            '
      
        '  '#9#9'                          ELSE (CASE A.GB WHEN '#39'2'#39' THEN '#39'Y'#39' ' +
        'ELSE '#39'N'#39' END) END '
      '  '#9#9'      ) WHEN '#39'Y'#39' THEN 0  ELSE A.HOLI_PY END '#9'HOLI_PY , '
      '  '#9#9'CASE (CASE A.JOBTYPE1_CD WHEN '#39'3'#39' THEN '#39'Y'#39'             '
      '  '#9#9'                         WHEN '#39'4'#39' THEN '#39'Y'#39'         '
      
        '  '#9#9'                         ELSE  (CASE A.GB WHEN '#39'2'#39' THEN '#39'Y'#39' ' +
        'ELSE '#39'N'#39' END) END '
      '  '#9#9'      ) WHEN '#39'Y'#39' THEN 0 ELSE A.OT_PY END        OT_PY,   '
      '  '#9#9'CASE (CASE A.JOBTYPE1_CD WHEN '#39'3'#39' THEN '#39'Y'#39'             '
      '  '#9#9'                         WHEN '#39'4'#39' THEN '#39'Y'#39'             '
      
        '  '#9#9'                         ELSE  (CASE  A.GB WHEN '#39'2'#39' THEN '#39'Y'#39 +
        ' ELSE '#39'N'#39' END) END '
      '  '#9#9'      ) WHEN '#39'Y'#39' THEN 0 ELSE A.NGT_PY END       NGT_PY,   '
      '  '#9#9'A.NPEN_BON'#9' /*'#44397#48124#50672#44552#53748#51649#51204#54872#44552#48376#50896#48512#45812'*/     NPEN_BON,'
      '  '#9#9'A.NPEN_PA'#9#9' /*'#44397#48124#50672#44552#53748#51649#51204#54872#44552#54028#44204#48512#45812'*/'#9'NPEN_PA,  '
      '  '#9#9'A.MEAL_SPRT_RET /*'#44553#49885#48708' '#54872#51077'*/'#9#9'MEAL_SPRT_RET,      '
      '  '#9#9'A.TRAF_SPRT_RET /*'#44368#53685#48708' '#54872#51077'*/'#9#9'TRAF_SPRT_RET,      '
      '  '#9#9'A.NOREST_RET'#9' /*'#50900#52264#49688#45817' '#54872#51077'*/'#9#9'NOREST_RET,         '
      '  '#9#9'A.CAREINS_MN'#9'/*'#51032#47308#48372#54744#47308'*/'#9#9#9'CAREINS_MN,         '
      '  '#9#9'A.PY_RET'#9#9'/*'#44553#50668' '#54872#51077'*/'#9#9#9'PY_RET,             '
      '  '#9#9'A.TAX_RET'#9#9'/*'#49464#50529#44277#51228'('#54872#51077')*/'#9#9'TAX_RET,            '
      '  '#9#9'A.CREDIT_ATTMONY'#9'/*'#52292#44428#50517#47448#44552'*/'#9#9'CREDIT_ATTMONY,     '
      '  '#9#9'A.EMP_INS'#9#9'/*'#44256#50857#48372#54744#47308'*/'#9#9#9'EMP_INS,            '
      '  '#9#9'A.NORMAL_SAL'#9'/*'#53685#49345#51076#44552'*/'#9#9#9'NORMAL_SAL,         '
      '  '#9#9'A.REAL_RET_MN - A.CREDIT_ATTMONY /*'#53748#51649#44552#49892#51077#44552#50529'*/ REAL_RET_MN, '
      '  '#9#9'A.RPT_MINUS_MONY'#9'/*'#44048#50529#44552#50529'*/'#9#9#9#9'RPT_MINUS_MONY,'
      '  '#9#9'A.RPT_BORA_RET_MONY'#9'/*'#48372#46972#47588#48512#45812' '#53748#51649#44552'*/'#9#9'RPT_BORA_RET_MONY, '
      '  '#9#9'A.RPT_BORA_HRET_ALW'#9'/*'#48372#46972#47588#48512#45812' '#47749#50696#53748#51649#49688#45817'*/'#9'RPT_BORA_HRET_ALW, '
      '  '#9#9'A.RPT_BORA_RET_ALW'#9'/*'#48372#46972#47588#48512#45812' '#53748#51649#49688#45817'*/'#9#9'RPT_BORA_RET_ALW,  '
      '  '#9#9'((A.RET_MONY + A.HRET_ALW + A.RET_ALW) -                   '
      
        '  '#9#9' (A.RPT_BORA_RET_MONY + A.RPT_BORA_HRET_ALW + A.RPT_BORA_RET' +
        '_ALW))'#9'RET_MN_DEV, '
      
        '  '#9#9'(A.RPT_BORA_RET_MONY + A.RPT_BORA_HRET_ALW + A.RPT_BORA_RET_' +
        'ALW)'#9'BORA_RET_MN, '
      '  '#9#9'(A.RET_MONY + A.HRET_ALW + A.RET_ALW)'#9#9#9'RET_MN_TOT, '
      
        '  '#9#9'(A.RET_MONY + A.HRET_ALW + A.RET_ALW +                      ' +
        '  '
      
        '  '#9#9'  CASE (                                                    ' +
        '  '
      '  '#9#9'       CASE A.JOBTYPE1_CD WHEN'#9#39'3'#39' THEN  '#39'Y'#39'  '
      '  '#9#9#9'                     WHEN'#9#39'4'#39' THEN  '#39'Y'#39'    '
      
        '  '#9#9#9'                     ELSE (CASE A.GB WHEN '#39'2'#39' THEN '#39'Y'#39' ELSE' +
        ' '#39'N'#39' END) END ) '
      '  '#9#9'  WHEN  '#39'Y'#39' THEN 0 ELSE A.HOLI_PY + A.OT_PY + A.NGT_PY END  '
      '  '#9#9'+ A.YMVAC + A.B_OTH_PY )'#9'   RET_MN_TOT2,  '
      
        '  '#9#9'(A.GATAX + A.RES_TAX + A.NPEN_BON + A.NPEN_PA + A.CAREINS_MN' +
        ' +      '
      
        '  '#9#9' A.EMP_INS + A.TAX_RET + A.PY_RET + A.NOREST_RET + A.MEAL_SP' +
        'RT_RET + '
      
        '  '#9#9' A.TRAF_SPRT_RET + A.CREDIT_ATTMONY + A.RINSU_MONY)'#9#9#9'MINUS_' +
        'MN_TOT, '
      '  '#9#9'A.EDIT_DT'#9#9'/*'#49688#51221#51068'*/'#9#9#9#9'EDIT_DT,           '
      '  '#9#9'A.EDIT_ID'#9#9#9#9#9#9#9#9'EDIT_ID            '
      
        '   FROM GBSALBCT B, GBRETNPT C, (                               ' +
        '           '
      
        '  '#9'SELECT A.*,B.ADDR  ADDR                                      ' +
        '        '
      
        '  '#9'  FROM (                                                     ' +
        '        '
      
        '  '#9#9'  SELECT  '#39'2'#39#9'GB, ID, MID_RET_DT'#9'RET_DT, ADJMT_DT, MID_RET_D' +
        'T, JOBTYPE_CD, '
      
        '  '#9#9#9#9'NM, SSN, JOBTYPE1_CD, POSRK_CD, COST_UNT_CD, CU_DUTY_CD, P' +
        'YSTEP,        '
      
        '  '#9#9#9#9'IN_HOSPI_DT, TELEPHONE, ADDR'#9', RET_RSN, T_WK_DAYS, RET_ALW' +
        ',     '
      
        '  '#9#9#9#9'RET_INCM_D, RET_INCM_T, AVR_TAXST, EXP_WORKAT, COMPUT_TAX,' +
        ' TAXD, GATAX, '
      
        '  '#9#9#9#9'RES_TAX, DB_MON_CNT, PA_MON_CNT, ACCU_MON, ACCU_YR, RETMN_' +
        'APP, '#39#39#9'YEAR_YN, '
      
        '  '#9#9#9'     '#39#39#9' HRET_YN, 0 HRET_ALW, RINSU_MONY, YMVAC, AVR_SALARY' +
        ', RET_MONY, B_OTH_PY,  '
      
        '  '#9#9#9#9'HOLI_PY, OT_PY, NGT_PY, NPEN_BON, NPEN_PA, MEAL_SPRT_RET, ' +
        'TRAF_SPRT_RET, NOREST_RET, '
      
        '  '#9#9#9#9'CAREINS_MN, PY_RET, TAX_RET, CREDIT_ATTMONY, EMP_INS, NORM' +
        'AL_SAL, REAL_RET_MN, RPT_ACCU_MON,    '
      
        '  '#9#9#9#9'RPT_ACCU_YR, RPT_MON_MONY, RPT_MINUS_MONY, 0'#9'RPT_96_TERM, ' +
        '0'#9' RPT_HRET_RMD_MON, RPT_RET_ALW_APP, '
      
        '  '#9#9#9#9'RPT_BORA_RET_MONY, RPT_BORA_RET_ALW, 0'#9' RPT_BORA_HRET_ALW,' +
        ' EDIT_DT, EDIT_ID,                    '
      
        '  '#9#9#9#9#39#39' SPC_YN,0 RET_MONY1,0 RET_ALW1,0 SPC_MONY,'#39#39' MID_RET_DT2' +
        ',0 ACCU_RET_M1_YR,0 ACCU_RET_M1_MON,  '
      
        '  '#9#9#9#9'0 ACCU_RET_M2_YR,0 ACCU_RET_M2_MON,0 ACCU_RET_M3_YR,0 ACCU' +
        '_RET_M3_MON,0 RETNOT_ALW '
      
        '  '#9#9'   FROM  GBRETMIT                                           ' +
        ' '
      '  '#9#9'  WHERE  '#39'2'#39' = ISNULL('#39'1'#39','#39'2'#39') '
      '  '#9#9'    AND  ID    = ISNULL('#39'11111'#39', ID)  '
      
        '  '#9#9'  UNION                                                     ' +
        ' '
      '  '#9#9'  SELECT '#39'1'#39#9' GB, GBRETIRT.* FROM  GBRETIRT                '
      '  '#9#9'  WHERE  '#39'1'#39'  = ISNULL('#39'1'#39','#39'1'#39') '
      '  '#9#9'    AND  ID     = ISNULL('#39'11111'#39', ID) ) A,  '
      '  '#9#9' (  SELECT  ID, RTRIM(ADDR2)||'#39' '#39'||      '
      '  '#9#9#9'     RTRIM(ADDR)'#9#9'ADDR       '
      
        '  '#9#9'    FROM GBYRADJT                                           ' +
        '   '
      '  '#9#9'    WHERE ID  = ISNULL('#39'11111'#39', ID) ) B '
      '  '#9' WHERE A.ID = B.ID ) A           '
      '  WHERE A.ID *= B.ID                   '
      '    AND A.ID *= C.ID                   ')
    Left = 648
    Top = 16
    object CDSet1ID: TStringField
      FieldName = 'ID'
      Size = 5
    end
    object CDSet1RET_DT: TStringField
      FieldName = 'RET_DT'
      EditMask = '!9999-!99-!99;0;_'
      Size = 10
    end
    object CDSet1ADJMT_DT: TStringField
      FieldName = 'ADJMT_DT'
      EditMask = '!9999-!99-!99;0;_'
      Size = 10
    end
    object CDSet1MID_RET_DT: TStringField
      FieldName = 'MID_RET_DT'
      EditMask = '!9999-!99-!99;0;_'
      Size = 10
    end
    object CDSet1JOBTYPE_CD: TStringField
      FieldName = 'JOBTYPE_CD'
      Size = 4
    end
    object CDSet1NM: TStringField
      FieldName = 'NM'
    end
    object CDSet1SSN: TStringField
      FieldName = 'SSN'
      EditMask = '999999-9999999;0;_'
      Size = 13
    end
    object CDSet1JOBTYPE1_CD: TStringField
      FieldName = 'JOBTYPE1_CD'
      Size = 5
    end
    object CDSet1POSRK_CD: TStringField
      FieldName = 'POSRK_CD'
      Size = 4
    end
    object CDSet1COST_UNT_CD: TStringField
      FieldName = 'COST_UNT_CD'
      Size = 5
    end
    object CDSet1CU_DUTY_CD: TStringField
      FieldName = 'CU_DUTY_CD'
      Size = 4
    end
    object CDSet1PYSTEP: TStringField
      FieldName = 'PYSTEP'
      Size = 2
    end
    object CDSet1IN_HOSPI_DT: TStringField
      FieldName = 'IN_HOSPI_DT'
      EditMask = '!9999-!99-!99;0;_'
      Size = 8
    end
    object CDSet1TELEPHONE: TStringField
      FieldName = 'TELEPHONE'
    end
    object CDSet1ADDR: TStringField
      FieldName = 'ADDR'
      Size = 50
    end
    object CDSet1RET_RSN: TStringField
      FieldName = 'RET_RSN'
      Size = 100
    end
    object CDSet1RINSU_NO: TStringField
      FieldName = 'RINSU_NO'
      Size = 5
    end
    object CDSet1RET_PNO: TStringField
      FieldName = 'RET_PNO'
      Size = 10
    end
    object CDSet1PY_BOOK_1: TStringField
      FieldName = 'PY_BOOK_1'
    end
    object CDSet1T_WK_DAYS: TIntegerField
      FieldName = 'T_WK_DAYS'
    end
    object CDSet1RET_ALW: TBCDField
      FieldName = 'RET_ALW'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1RET_INCM_D: TBCDField
      FieldName = 'RET_INCM_D'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1RET_INCM_T: TBCDField
      FieldName = 'RET_INCM_T'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1AVR_TAXST: TBCDField
      FieldName = 'AVR_TAXST'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1EXP_WORKAT: TBCDField
      FieldName = 'EXP_WORKAT'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1COMPUT_TAX: TBCDField
      FieldName = 'COMPUT_TAX'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1TAXD: TBCDField
      FieldName = 'TAXD'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1GATAX: TBCDField
      FieldName = 'GATAX'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1RES_TAX: TBCDField
      FieldName = 'RES_TAX'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1DB_MON_CNT: TBCDField
      FieldName = 'DB_MON_CNT'
      DisplayFormat = '#,##0'
      Precision = 12
      Size = 0
    end
    object CDSet1PA_MON_CNT: TIntegerField
      FieldName = 'PA_MON_CNT'
      DisplayFormat = '#,##0'
    end
    object CDSet1ACCU_MON: TIntegerField
      FieldName = 'ACCU_MON'
      DisplayFormat = '#,##0'
    end
    object CDSet1ACCU_YR: TIntegerField
      FieldName = 'ACCU_YR'
      DisplayFormat = '#,##0'
    end
    object CDSet1RETMN_APP: TBCDField
      FieldName = 'RETMN_APP'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1YEAR_YN: TStringField
      FieldName = 'YEAR_YN'
      Size = 1
    end
    object CDSet1HRET_YN: TStringField
      FieldName = 'HRET_YN'
      Size = 1
    end
    object CDSet1HRET_ALW: TBCDField
      FieldName = 'HRET_ALW'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1RINSU_MONY: TBCDField
      FieldName = 'RINSU_MONY'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1YMVAC: TBCDField
      FieldName = 'YMVAC'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1AVR_SALARY: TBCDField
      FieldName = 'AVR_SALARY'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1RET_MONY: TBCDField
      FieldName = 'RET_MONY'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1B_OTH_PY: TBCDField
      FieldName = 'B_OTH_PY'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1HOLI_PY: TBCDField
      FieldName = 'HOLI_PY'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1OT_PY: TBCDField
      FieldName = 'OT_PY'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1NGT_PY: TBCDField
      FieldName = 'NGT_PY'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1NPEN_BON: TBCDField
      FieldName = 'NPEN_BON'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1NPEN_PA: TBCDField
      FieldName = 'NPEN_PA'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1MEAL_SPRT_RET: TBCDField
      FieldName = 'MEAL_SPRT_RET'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1TRAF_SPRT_RET: TBCDField
      FieldName = 'TRAF_SPRT_RET'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1NOREST_RET: TBCDField
      FieldName = 'NOREST_RET'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1CAREINS_MN: TBCDField
      FieldName = 'CAREINS_MN'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1PY_RET: TBCDField
      FieldName = 'PY_RET'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1TAX_RET: TBCDField
      FieldName = 'TAX_RET'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1CREDIT_ATTMONY: TBCDField
      FieldName = 'CREDIT_ATTMONY'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1EMP_INS: TBCDField
      FieldName = 'EMP_INS'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1NORMAL_SAL: TBCDField
      FieldName = 'NORMAL_SAL'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1REAL_RET_MN: TBCDField
      FieldName = 'REAL_RET_MN'
      DisplayFormat = '#,##0'
      Precision = 17
      Size = 2
    end
    object CDSet1RPT_MINUS_MONY: TBCDField
      FieldName = 'RPT_MINUS_MONY'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1RPT_BORA_RET_MONY: TBCDField
      FieldName = 'RPT_BORA_RET_MONY'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1RPT_BORA_HRET_ALW: TBCDField
      FieldName = 'RPT_BORA_HRET_ALW'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1RPT_BORA_RET_ALW: TBCDField
      FieldName = 'RPT_BORA_RET_ALW'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1RET_MN_DEV: TBCDField
      FieldName = 'RET_MN_DEV'
      DisplayFormat = '#,##0'
      Precision = 17
      Size = 2
    end
    object CDSet1BORA_RET_MN: TBCDField
      FieldName = 'BORA_RET_MN'
      DisplayFormat = '#,##0'
      Precision = 17
      Size = 2
    end
    object CDSet1RET_MN_TOT: TBCDField
      FieldName = 'RET_MN_TOT'
      DisplayFormat = '#,##0'
      Precision = 17
      Size = 2
    end
    object CDSet1RET_MN_TOT2: TBCDField
      FieldName = 'RET_MN_TOT2'
      DisplayFormat = '#,##0'
      Precision = 18
      Size = 2
    end
    object CDSet1MINUS_MN_TOT: TBCDField
      FieldName = 'MINUS_MN_TOT'
      DisplayFormat = '#,##0'
      Precision = 18
      Size = 2
    end
    object CDSet1EDIT_DT: TStringField
      FieldName = 'EDIT_DT'
      Size = 10
    end
    object CDSet1EDIT_ID: TStringField
      FieldName = 'EDIT_ID'
      Size = 5
    end
    object CDSet1Dept_Name: TStringField
      FieldKind = fkLookup
      FieldName = 'Dept_Name'
      LookupDataSet = GBDMS.Lockup_Query
      LookupKeyFields = 'ID'
      LookupResultField = 'DEPT_NAME'
      KeyFields = 'ID'
      Size = 30
      Lookup = True
    end
  end
end
