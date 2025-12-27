object GC1101S: TGC1101S
  Left = 142
  Top = 109
  BorderStyle = bsSingle
  Caption = 'GC1101S  '#44208#51032#44288#47532
  ClientHeight = 657
  ClientWidth = 1016
  Color = clBtnFace
  Font.Charset = HANGEUL_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = #44404#47548#52404
  Font.Style = []
  FormStyle = fsMDIChild
  OldCreateOrder = True
  Position = poScreenCenter
  Scaled = False
  Visible = True
  OnClose = FormClose
  OnCloseQuery = FormCloseQuery
  OnCreate = FormCreate
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 12
  object Splitter2: TSplitter
    Left = 0
    Top = 268
    Width = 1016
    Height = 4
    Cursor = crVSplit
    Align = alTop
    Beveled = True
  end
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 1016
    Height = 58
    Align = alTop
    TabOrder = 0
    object Label2: TLabel
      Left = 17
      Top = 35
      Width = 48
      Height = 12
      Caption = #44208#51032#44396#48516
    end
    object Label3: TLabel
      Left = 231
      Top = 10
      Width = 48
      Height = 12
      Caption = #51089#49457#48512#49436
    end
    object Label10: TLabel
      Left = 231
      Top = 35
      Width = 48
      Height = 12
      Caption = #51068#47144#48264#54840
    end
    object Label8: TLabel
      Left = 16
      Top = 10
      Width = 48
      Height = 12
      Caption = #49324' '#50629' '#51109
    end
    object Label24: TLabel
      Left = 311
      Top = 34
      Width = 18
      Height = 12
      Caption = ' - '
    end
    object Label30: TLabel
      Left = 669
      Top = 35
      Width = 18
      Height = 12
      Caption = ' - '
    end
    object Label1: TLabel
      Left = 520
      Top = 10
      Width = 48
      Height = 12
      Caption = #49888#52397#48512#49436
    end
    object BitBtn2: TBitBtn
      Left = 903
      Top = 29
      Width = 83
      Height = 25
      Hint = #49688#51077#51204#54364' '#51473' '#48120#54869#51064#46108' '#45236#50669#51012' '#51312#54924#54633#45768#45796'.'
      Caption = #48120#54869#51064#45236#50669
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlue
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 0
      Visible = False
      WordWrap = True
      OnClick = BitBtn2Click
    end
    object BitBtnNot: TBitBtn
      Left = 820
      Top = 29
      Width = 83
      Height = 25
      Hint = #49688#51077#51204#54364' '#51473' '#48120#52376#47532#46108' '#45236#50669#51012' '#51312#54924#54633#45768#45796'.'
      Caption = #48120#52376#47532#45236#50669
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlue
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 1
      OnClick = BitBtnNotClick
    end
    object BBt_AllDelete: TBitBtn
      Left = 903
      Top = 4
      Width = 83
      Height = 25
      Hint = #49440#53469#54620' '#51204#54364#48264#54840#47484' '#49325#51228#54633#45768#45796'.'
      Caption = #49325#51228'(&D)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlue
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 2
      OnClick = BBt_AllDeleteClick
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        0400000000000001000000000000000000001000000010000000000000000000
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
    object DBLCBox07: TDBLookupComboBox
      Left = 75
      Top = 7
      Width = 139
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'CCD'
      ListField = 'CODNAME'
      ListSource = GCCmnDMS.DS07
      TabOrder = 3
      OnClick = DBLCBox07Click
      OnKeyDown = BackKeyDown
      OnKeyPress = EnterKeyPress
    end
    object Edt_Dept: TEdit
      Left = 288
      Top = 7
      Width = 49
      Height = 20
      CharCase = ecUpperCase
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 5
      TabOrder = 4
      OnChange = Edt_DeptChange
      OnKeyPress = EnterKeyPress
    end
    object DBLCBoxCU: TDBLookupComboBox
      Left = 337
      Top = 7
      Width = 148
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'DEPT_CD'
      ListField = 'DEPT_NM'
      ListSource = GCCmnDMS.DSCU
      TabOrder = 5
      OnClick = DBLCBoxCUClick
      OnKeyDown = BackKeyDown
      OnKeyPress = EnterKeyPress
    end
    object Edt_CostUntCD: TEdit
      Left = 578
      Top = 7
      Width = 52
      Height = 20
      CharCase = ecUpperCase
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 5
      TabOrder = 6
      OnChange = Edt_CostUntCDChange
      OnKeyPress = EnterKeyPress
    end
    object DBLCBoxCU1: TDBLookupComboBox
      Left = 630
      Top = 7
      Width = 152
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'DEPT_CD'
      ListField = 'DEPT_NM'
      ListSource = GCCmnDMS.DSCU
      TabOrder = 7
      OnClick = DBLCBoxCU1Click
      OnKeyDown = BackKeyDown
      OnKeyPress = EnterKeyPress
    end
    object DBLCBox06: TDBLookupComboBox
      Left = 75
      Top = 31
      Width = 139
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'CCD'
      ListField = 'CODNAME'
      ListSource = GCCmnDMS.DS06
      TabOrder = 8
      OnClick = DBLCBox06Click
      OnKeyDown = DBLCBox06KeyDown
      OnKeyPress = EnterKeyPress
    end
    object Med_SNo: TMaskEdit
      Left = 288
      Top = 31
      Width = 29
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 3
      TabOrder = 9
      OnKeyPress = EnterKeyPress
    end
    object MEd_ENo: TMaskEdit
      Left = 327
      Top = 31
      Width = 29
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 3
      TabOrder = 10
      OnKeyPress = EnterKeyPress
    end
    object RBtnReg: TRadioButton
      Left = 398
      Top = 34
      Width = 77
      Height = 17
      Caption = #46321#47197#51068#51088
      Checked = True
      TabOrder = 11
      TabStop = True
      OnKeyPress = EnterKeyPress
    end
    object RBtnFis: TRadioButton
      Left = 475
      Top = 34
      Width = 102
      Height = 17
      Caption = #51648#52636#50696#51221#51068#51088
      TabOrder = 12
      OnKeyPress = EnterKeyPress
    end
    object DTPR1: TDateTimePicker
      Left = 578
      Top = 31
      Width = 97
      Height = 20
      Date = 36311.398309606500000000
      Time = 36311.398309606500000000
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 13
      OnChange = DTPR1Change
      OnKeyPress = EnterKeyPress
    end
    object DTPR2: TDateTimePicker
      Left = 685
      Top = 31
      Width = 97
      Height = 20
      Date = 36311.400886805600000000
      Time = 36311.400886805600000000
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 14
      OnKeyPress = EnterKeyPress
    end
    object BitBtnSel: TBitBtn
      Left = 820
      Top = 4
      Width = 83
      Height = 25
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
      TabOrder = 15
      OnClick = BitBtnSelClick
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        0400000000000001000000000000000000001000000010000000000000000000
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
    object BitBtn1: TBitBtn
      Left = 487
      Top = 7
      Width = 24
      Height = 21
      TabOrder = 16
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
    object bbtnDateSelector: TBitBtn
      Left = 783
      Top = 31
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
      TabOrder = 17
      OnClick = bbtnDateSelectorClick
    end
  end
  object Panel3: TPanel
    Left = 0
    Top = 616
    Width = 1016
    Height = 41
    Align = alBottom
    TabOrder = 2
    object BitBtnEnd: TBitBtn
      Left = 931
      Top = 6
      Width = 85
      Height = 30
      Hint = #54868#47732#51012' '#51333#47308#54633#45768#45796'.'
      Caption = #51333#47308'(&X)'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      OnClick = BitBtnEndClick
      Glyph.Data = {
        6E040000424D6E04000000000000360000002800000013000000120000000100
        1800000000003804000000000000000000000000000000000000BFBFBFBFBFBF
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
    object BitBtnPri: TBitBtn
      Left = 7
      Top = 6
      Width = 85
      Height = 30
      Hint = #44144#47000#52376#51221#48372#47484' '#52636#47141#54633#45768#45796'.'
      Caption = #52636#47141'(&P)'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 1
      OnClick = BitBtnPriClick
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        0400000000000001000000000000000000001000000010000000000000000000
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
    object BitBtnSav: TBitBtn
      Left = 845
      Top = 6
      Width = 85
      Height = 30
      Hint = #51077#47141','#49688#51221#54620' '#45236#50857#51012' '#51200#51109#54633#45768#45796'.'
      Caption = #51200#51109'(&S)'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 2
      OnClick = BitBtnSavClick
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        0400000000000001000000000000000000001000000010000000000000000000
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
    object BitBtnAllPri: TBitBtn
      Left = 93
      Top = 6
      Width = 110
      Height = 30
      Hint = #44144#47000#52376#51221#48372#47484' '#52636#47141#54633#45768#45796'.'
      Caption = #51204#52404#52636#47141'(&M)'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 3
      OnClick = BitBtnAllPriClick
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        0400000000000001000000000000000000001000000010000000000000000000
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
    object BitBtnNew: TBitBtn
      Left = 674
      Top = 6
      Width = 85
      Height = 30
      Hint = #49888#44508#47196' '#51088#47308#47484' '#51077#47141#54633#45768#45796'.'
      Caption = #52628#44032'(&A)'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 4
      OnClick = BitBtnNewClick
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        0400000000000001000000000000000000001000000010000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
        33333333FF33333333FF333993333333300033377F3333333777333993333333
        300033F77FFF3333377739999993333333333777777F3333333F399999933333
        33003777777333333377333993333333330033377F3333333377333993333333
        3333333773333333333F333333333333330033333333F33333773333333C3333
        330033333337FF3333773333333CC333333333FFFFF77FFF3FF33CCCCCCCCCC3
        993337777777777F77F33CCCCCCCCCC3993337777777777377333333333CC333
        333333333337733333FF3333333C333330003333333733333777333333333333
        3000333333333333377733333333333333333333333333333333}
      NumGlyphs = 2
    end
    object BitBtnDel: TBitBtn
      Left = 760
      Top = 6
      Width = 85
      Height = 30
      Hint = #49440#53469#46108' '#54665#51012' '#49325#51228#54633#45768#45796'.'
      Caption = #49325#51228
      ParentShowHint = False
      ShowHint = True
      TabOrder = 5
      OnClick = BitBtnDelClick
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        0400000000000001000000000000000000001000000010000000000000000000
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
    object BitBtnReg: TBitBtn
      Left = 560
      Top = 6
      Width = 114
      Height = 30
      Hint = #49688#51221#54620' '#45236#50857#51012' '#51200#51109#54633#45768#45796'.'
      Caption = #49888#44508#46321#47197'(&I)'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 6
      OnClick = BitBtnRegClick
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        0400000000000001000000000000000000001000000010000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF0033333333B333
        333B33FF33337F3333F73BB3777BB7777BB3377FFFF77FFFF77333B000000000
        0B3333777777777777333330FFFFFFFF07333337F33333337F333330FFFFFFFF
        07333337F33333337F333330FFFFFFFF07333337F33333337F333330FFFFFFFF
        07333FF7F33333337FFFBBB0FFFFFFFF0BB37777F3333333777F3BB0FFFFFFFF
        0BBB3777F3333FFF77773330FFFF000003333337F333777773333330FFFF0FF0
        33333337F3337F37F3333330FFFF0F0B33333337F3337F77FF333330FFFF003B
        B3333337FFFF77377FF333B000000333BB33337777777F3377FF3BB3333BB333
        3BB33773333773333773B333333B3333333B7333333733333337}
      NumGlyphs = 2
    end
    object chk_Bujang: TCheckBox
      Left = 207
      Top = 14
      Width = 102
      Height = 17
      Caption = #44288#47532#48512#51109' '#44208#51116
      TabOrder = 7
      Visible = False
    end
    object bbtn_BillManager: TBitBtn
      Left = 308
      Top = 5
      Width = 130
      Height = 30
      Caption = #51613#48729' '#50689#49688#51613' '#44288#47532
      Enabled = False
      Font.Charset = HANGEUL_CHARSET
      Font.Color = 30186
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 8
      OnClick = bbtn_BillManagerClick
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
    object bbtn_TempSave: TBitBtn
      Left = 443
      Top = 6
      Width = 110
      Height = 30
      Hint = #51089#50629#51473' '#51200#51109#54620' '#51088#47308#47484' '#51200#51109#54616#44144#45208' '#48520#47084#50741#45768#45796'.'
      Caption = #51076#49884#51200#51109'/'#50676#44592
      ParentShowHint = False
      ShowHint = True
      TabOrder = 9
      OnClick = bbtn_TempSaveClick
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
  end
  object Panel2: TPanel
    Left = 0
    Top = 272
    Width = 1016
    Height = 344
    Align = alClient
    BevelOuter = bvNone
    Caption = 'Panel2'
    TabOrder = 1
    object Label4: TLabel
      Left = 8
      Top = 253
      Width = 42
      Height = 12
      Caption = #51201'   '#50836
    end
    object Panel5: TPanel
      Left = 0
      Top = 0
      Width = 761
      Height = 344
      Align = alClient
      BevelInner = bvLowered
      BorderWidth = 4
      TabOrder = 1
      object Splitter1: TSplitter
        Left = 6
        Top = 288
        Width = 749
        Height = 8
        Cursor = crVSplit
        Align = alBottom
        Beveled = True
      end
      object DBMemo1: TDBMemo
        Left = 6
        Top = 296
        Width = 749
        Height = 42
        Align = alBottom
        BorderStyle = bsNone
        DataField = 'COMMENTS'
        DataSource = DS1
        ImeName = #54620#44397#50612'('#54620#44544')'
        TabOrder = 0
        OnKeyPress = EnterKeyPress
      end
      object DBGrid1: TDBGrid
        Left = 6
        Top = 37
        Width = 749
        Height = 251
        Align = alClient
        BorderStyle = bsNone
        DataSource = DS1
        ImeName = #54620#44397#50612'('#54620#44544')'
        Options = [dgEditing, dgAlwaysShowEditor, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit]
        TabOrder = 1
        TitleFont.Charset = HANGEUL_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -12
        TitleFont.Name = #44404#47548#52404
        TitleFont.Style = []
        OnDrawColumnCell = DBGrid1DrawColumnCell
        OnEditButtonClick = DBGrid1EditButtonClick
        OnKeyPress = DBGrid1KeyPress
        Columns = <
          item
            Color = 14342874
            Expanded = False
            FieldName = 'CaRowNo'
            Title.Alignment = taCenter
            Width = 27
            Visible = True
          end
          item
            Color = 14342874
            Expanded = False
            FieldName = 'LuHOSPI'
            ReadOnly = True
            Title.Alignment = taCenter
            Title.Caption = #49324#50629#51109
            Width = 52
            Visible = True
          end
          item
            ButtonStyle = cbsEllipsis
            Expanded = False
            FieldName = 'ACCT_CD'
            Title.Alignment = taCenter
            Title.Caption = #44228#51221
            Width = 69
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'LuACCT_CD'
            Title.Alignment = taCenter
            Width = 123
            Visible = True
          end
          item
            ButtonStyle = cbsEllipsis
            Expanded = False
            FieldName = 'TITLE'
            Title.Alignment = taCenter
            Title.Caption = #54408'  '#47749
            Width = 223
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'D_MONY'
            Title.Alignment = taCenter
            Title.Caption = #52264#48320#44552#50529
            Width = 109
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'C_MONY'
            Title.Alignment = taCenter
            Title.Caption = #45824#48320#44552#50529
            Visible = True
          end
          item
            Color = 15987699
            Expanded = False
            FieldName = 'BUD_Money'
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clGreen
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = []
            Title.Alignment = taCenter
            Title.Font.Charset = HANGEUL_CHARSET
            Title.Font.Color = clGreen
            Title.Font.Height = -12
            Title.Font.Name = #44404#47548#52404
            Title.Font.Style = []
            Visible = False
          end>
      end
      object Panel4: TPanel
        Left = 6
        Top = 6
        Width = 749
        Height = 31
        Align = alTop
        Enabled = False
        TabOrder = 2
        object Label5: TLabel
          Left = 416
          Top = 8
          Width = 52
          Height = 12
          Caption = #54633#44228#44552#50529
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clPurple
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label31: TLabel
          Left = 175
          Top = 8
          Width = 52
          Height = 12
          Caption = #51068#47144#48264#54840
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clPurple
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label29: TLabel
          Left = 6
          Top = 8
          Width = 52
          Height = 12
          Caption = #46321#47197#51068#51088
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clPurple
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
        end
        object PnlD_MONY: TPanel
          Left = 475
          Top = 5
          Width = 113
          Height = 21
          Alignment = taRightJustify
          BevelOuter = bvLowered
          BorderWidth = 4
          Color = 14342874
          TabOrder = 0
        end
        object PnlC_MONY: TPanel
          Left = 589
          Top = 5
          Width = 115
          Height = 21
          Alignment = taRightJustify
          BevelOuter = bvLowered
          BorderWidth = 4
          Color = 14342874
          TabOrder = 1
        end
        object PnlSEQNO: TPanel
          Left = 230
          Top = 5
          Width = 45
          Height = 21
          BevelOuter = bvLowered
          BorderWidth = 4
          Color = 14342874
          TabOrder = 2
        end
        object StaticText1: TPanel
          Left = 62
          Top = 5
          Width = 105
          Height = 21
          BevelOuter = bvLowered
          BorderWidth = 4
          Color = 14342874
          TabOrder = 3
        end
        object cbx_AttachDocs: TCheckBox
          Left = 299
          Top = 7
          Width = 94
          Height = 17
          Caption = #51613#48729#50689#49688#51613
          Font.Charset = HANGEUL_CHARSET
          Font.Color = 31735
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 4
        end
      end
      object dbg_help: TDBGrid
        Left = 150
        Top = 70
        Width = 236
        Height = 267
        Color = 15004156
        Ctl3D = False
        DataSource = DSAC
        FixedColor = 13294591
        ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
        Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit]
        ParentCtl3D = False
        TabOrder = 3
        TitleFont.Charset = HANGEUL_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -12
        TitleFont.Name = #44404#47548#52404
        TitleFont.Style = []
        Visible = False
        OnDblClick = dbg_helpDblClick
        OnExit = dbg_helpExit
        OnKeyDown = dbg_helpKeyDown
        OnTitleClick = dbg_helpTitleClick
        Columns = <
          item
            Expanded = False
            FieldName = 'ACCT_CD'
            Title.Alignment = taCenter
            Title.Caption = #53076#46300
            Title.Font.Charset = HANGEUL_CHARSET
            Title.Font.Color = 26574
            Title.Font.Height = -12
            Title.Font.Name = #44404#47548#52404
            Title.Font.Style = []
            Width = 41
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'ACCT_NM'
            Title.Alignment = taCenter
            Title.Caption = #47749#52845
            Title.Font.Charset = HANGEUL_CHARSET
            Title.Font.Color = 26574
            Title.Font.Height = -12
            Title.Font.Name = #44404#47548#52404
            Title.Font.Style = []
            Width = 127
            Visible = True
          end
          item
            Alignment = taCenter
            Expanded = False
            FieldName = 'ACCMODIFY'
            Title.Alignment = taCenter
            Title.Caption = #49688#51221
            Title.Font.Charset = HANGEUL_CHARSET
            Title.Font.Color = 26574
            Title.Font.Height = -12
            Title.Font.Name = #44404#47548#52404
            Title.Font.Style = []
            Width = 33
            Visible = True
          end>
      end
      object dbg_Title: TDBGrid
        Left = 398
        Top = 69
        Width = 307
        Height = 267
        Color = 15988979
        Ctl3D = False
        DataSource = DTitle
        FixedColor = 14544093
        ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
        Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit]
        ParentCtl3D = False
        TabOrder = 4
        TitleFont.Charset = HANGEUL_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -12
        TitleFont.Name = #44404#47548#52404
        TitleFont.Style = []
        Visible = False
        OnDblClick = dbg_TitleDblClick
        OnExit = dbg_helpExit
        OnKeyDown = dbg_helpKeyDown
        OnTitleClick = dbg_helpTitleClick
        Columns = <
          item
            Expanded = False
            FieldName = 'CODNAME'
            Title.Alignment = taCenter
            Title.Caption = #54408#47749
            Title.Font.Charset = DEFAULT_CHARSET
            Title.Font.Color = 4949835
            Title.Font.Height = -12
            Title.Font.Name = #44404#47548#52404
            Title.Font.Style = []
            Width = 274
            Visible = True
          end>
      end
    end
    object Pnl_DataArea: TPanel
      Left = 761
      Top = 0
      Width = 255
      Height = 344
      Align = alRight
      TabOrder = 0
      object Label11: TLabel
        Left = 12
        Top = 147
        Width = 60
        Height = 12
        Caption = #49345'  '#45824'  '#52376
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clNavy
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object Label12: TLabel
        Left = 12
        Top = 189
        Width = 60
        Height = 12
        Caption = #51008'      '#54665
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clNavy
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object Label13: TLabel
        Left = 12
        Top = 212
        Width = 60
        Height = 12
        Caption = #44228'      '#51340
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clNavy
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object Label14: TLabel
        Left = 12
        Top = 233
        Width = 60
        Height = 12
        Caption = #44288#47532'  '#48264#54840
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clNavy
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object lbl_FundsCd: TLabel
        Left = 12
        Top = 255
        Width = 60
        Height = 12
        Caption = #45824#49345'  '#44228#51221
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clNavy
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        Visible = False
      end
      object lbl_Contactno: TLabel
        Left = 12
        Top = 298
        Width = 60
        Height = 12
        Caption = #44228#50557'  '#48264#54840
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clNavy
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        Visible = False
      end
      object lbl_SubmDte: TLabel
        Left = 12
        Top = 317
        Width = 60
        Height = 12
        Alignment = taRightJustify
        Caption = #45225#51077'  '#44592#44036
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clNavy
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        Visible = False
      end
      object Label15: TLabel
        Left = 7
        Top = 54
        Width = 66
        Height = 12
        Caption = #51088#44552'  '#51333#47448
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clNavy
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label16: TLabel
        Left = 7
        Top = 32
        Width = 66
        Height = 12
        Caption = #44208#51032'  '#44396#48516
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clNavy
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label22: TLabel
        Left = 7
        Top = 8
        Width = 65
        Height = 12
        Alignment = taRightJustify
        Caption = #51648#52636#50696#51221#51068
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clNavy
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label18: TLabel
        Left = 7
        Top = 77
        Width = 65
        Height = 12
        Caption = #49324#50629#51109#44396#48516
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clNavy
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label19: TLabel
        Left = 7
        Top = 99
        Width = 66
        Height = 12
        Caption = #49888#52397'  '#48512#49436
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clNavy
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Bevel1: TBevel
        Left = 5
        Top = 120
        Width = 246
        Height = 9
        Shape = bsTopLine
      end
      object DBE_FundsCd: TDBEdit
        Left = 78
        Top = 251
        Width = 173
        Height = 20
        CharCase = ecUpperCase
        DataField = 'FUNDS_CD'
        DataSource = DS1
        Enabled = False
        ImeName = #54620#44397#50612'('#54620#44544')'
        MaxLength = 6
        TabOrder = 15
        Visible = False
        OnChange = DBE_FundsCdChange
        OnKeyPress = EnterKeyPress
      end
      object DBE_ContactNo: TDBEdit
        Left = 78
        Top = 294
        Width = 173
        Height = 20
        CharCase = ecUpperCase
        Color = 14342874
        DataField = 'CONTACT_NO'
        DataSource = DSRplcot
        ImeName = #54620#44397#50612'('#54620#44544')'
        TabOrder = 14
        Visible = False
        OnChange = DBEdit1Change
        OnKeyPress = EnterKeyPress
      end
      object RBtn1: TRadioButton
        Left = 3
        Top = 126
        Width = 61
        Height = 15
        Caption = #44144#47000#52376
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clNavy
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        TabOrder = 6
        OnClick = RBtn1Click
        OnKeyPress = EnterKeyPress
      end
      object RBtn2: TRadioButton
        Left = 70
        Top = 126
        Width = 61
        Height = 13
        Caption = #48512' '#49436
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clNavy
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        TabOrder = 7
        OnClick = RBtn1Click
        OnKeyPress = EnterKeyPress
      end
      object RBtn3: TRadioButton
        Left = 195
        Top = 126
        Width = 54
        Height = 15
        Caption = #44592' '#53440
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clNavy
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        TabOrder = 8
        OnClick = RBtn1Click
        OnKeyPress = EnterKeyPress
      end
      object DBEdit1: TDBEdit
        Left = 78
        Top = 143
        Width = 173
        Height = 20
        CharCase = ecUpperCase
        DataField = 'VENDOR'
        DataSource = DS1
        ImeName = #54620#44397#50612'('#54620#44544')'
        TabOrder = 9
        OnChange = DBEdit1Change
        OnKeyPress = EnterKeyPress
      end
      object DBLCBoxVC: TDBLookupComboBox
        Left = 78
        Top = 164
        Width = 173
        Height = 20
        DataField = 'VENDOR'
        DataSource = DS1
        ImeName = #54620#44397#50612'('#54620#44544')'
        ListSource = DSVC
        TabOrder = 10
        OnKeyPress = EnterKeyPress
      end
      object DBLCBox08: TDBLookupComboBox
        Left = 78
        Top = 185
        Width = 173
        Height = 20
        DataField = 'BNK_CD'
        DataSource = DS1
        ImeName = #54620#44397#50612'('#54620#44544')'
        KeyField = 'CCD'
        ListField = 'CODNAME'
        ListSource = GCCmnDMS.DS08
        TabOrder = 11
        OnClick = DBLCBox08Click
        OnKeyDown = BackKeyDown
        OnKeyPress = EnterKeyPress
      end
      object DBCBox1: TDBComboBox
        Left = 78
        Top = 207
        Width = 173
        Height = 20
        DataField = 'ACCNO'
        DataSource = DS1
        ImeName = #54620#44397#50612'('#54620#44544')'
        ItemHeight = 12
        Sorted = True
        TabOrder = 12
        OnChange = DBCBox1Change
        OnClick = DBCBox1Click
        OnKeyPress = EnterKeyPress
      end
      object DBCBoxMgtNo: TDBComboBox
        Left = 78
        Top = 229
        Width = 173
        Height = 20
        DataField = 'MGTNO'
        DataSource = DS1
        Enabled = False
        ImeName = #54620#44397#50612'('#54620#44544')'
        ItemHeight = 12
        Sorted = True
        TabOrder = 13
        OnKeyPress = EnterKeyPress
      end
      object DBLC_FundsCd: TDBLookupComboBox
        Left = 78
        Top = 271
        Width = 173
        Height = 20
        DataField = 'LuFUNDS_CD'
        DataSource = DS1
        Enabled = False
        ImeName = #54620#44397#50612'('#54620#44544')'
        ListField = 'ACCT_NM'
        TabOrder = 16
        Visible = False
        OnClick = DBLC_FundsCdClick
        OnKeyPress = EnterKeyPress
      end
      object DBE_SubmDte: TDBEdit
        Left = 78
        Top = 315
        Width = 173
        Height = 20
        CharCase = ecUpperCase
        Color = 14342874
        DataField = 'SUBM_DTE'
        DataSource = DSRplcot
        ImeName = #54620#44397#50612'('#54620#44544')'
        TabOrder = 17
        Visible = False
        OnChange = DBEdit1Change
        OnKeyPress = EnterKeyPress
      end
      object DTP6: TDateTimePicker
        Left = 78
        Top = 5
        Width = 173
        Height = 20
        Date = 36304.452002430600000000
        Time = 36304.452002430600000000
        ImeName = #54620#44397#50612'('#54620#44544')'
        TabOrder = 0
        OnChange = DTP6Change
        OnKeyPress = EnterKeyPress
      end
      object DBLCBoxHOSPI: TDBLookupComboBox
        Left = 78
        Top = 73
        Width = 173
        Height = 20
        DataField = 'HOSPI'
        DataSource = DS1
        ImeName = #54620#44397#50612'('#54620#44544')'
        KeyField = 'CCD'
        ListField = 'CODNAME'
        ListSource = GCCmnDMS.DS07
        TabOrder = 3
        OnClick = DBLCBoxHOSPIClick
        OnKeyPress = EnterKeyPress
      end
      object DBLCBox01: TDBLookupComboBox
        Left = 78
        Top = 51
        Width = 173
        Height = 20
        DataField = 'FUNDS_KND_CD'
        DataSource = DS1
        ImeName = #54620#44397#50612'('#54620#44544')'
        KeyField = 'CCD'
        ListField = 'CODNAME'
        ListSource = GCCmnDMS.DS01
        TabOrder = 2
        OnClick = DBLCBox01Click
        OnKeyPress = EnterKeyPress
      end
      object DBLCBoxSLP_CD: TDBLookupComboBox
        Left = 78
        Top = 28
        Width = 173
        Height = 20
        DataField = 'SLP_CD'
        DataSource = DS1
        ImeName = #54620#44397#50612'('#54620#44544')'
        KeyField = 'CCD'
        ListField = 'CODNAME'
        ListSource = GCCmnDMS.DS06
        TabOrder = 1
        OnClick = DBLCBoxSLP_CDClick
        OnKeyPress = EnterKeyPress
      end
      object Edt_CostUnt: TDBEdit
        Left = 78
        Top = 95
        Width = 43
        Height = 20
        CharCase = ecUpperCase
        DataField = 'COST_UNT'
        DataSource = DS1
        ImeName = #54620#44397#50612'('#54620#44544')'
        TabOrder = 4
        OnChange = Edt_CostUntChange
        OnKeyPress = EnterKeyPress
      end
      object DBLCBoxCU0: TDBLookupComboBox
        Left = 121
        Top = 95
        Width = 131
        Height = 20
        DataField = 'COST_UNT'
        DataSource = DS1
        ImeName = #54620#44397#50612'('#54620#44544')'
        KeyField = 'DEPT_CD'
        ListField = 'DEPT_NM'
        ListSource = GCCmnDMS.DSCU
        TabOrder = 5
        OnClick = DBLCBoxCU0Click
        OnKeyDown = BackKeyDown
        OnKeyPress = EnterKeyPress
      end
      object rbtn4: TRadioButton
        Left = 132
        Top = 126
        Width = 61
        Height = 13
        Caption = #44060' '#51064
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clNavy
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        TabOrder = 18
        OnClick = RBtn1Click
        OnKeyPress = EnterKeyPress
      end
    end
  end
  object Panel6: TPanel
    Left = 0
    Top = 58
    Width = 1016
    Height = 210
    Align = alTop
    BevelInner = bvLowered
    BorderWidth = 4
    TabOrder = 3
    object DBGrid3: TDBGrid
      Left = 6
      Top = 6
      Width = 785
      Height = 198
      Align = alClient
      BorderStyle = bsNone
      DataSource = DS3
      ImeName = #54620#44397#50612'('#54620#44544')'
      Options = [dgEditing, dgAlwaysShowEditor, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit]
      ReadOnly = True
      TabOrder = 0
      TitleFont.Charset = HANGEUL_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -12
      TitleFont.Name = #44404#47548#52404
      TitleFont.Style = []
      OnDblClick = DBGrid3DblClick
      Columns = <
        item
          Expanded = False
          FieldName = 'LuSLP_CD'
          Title.Alignment = taCenter
          Visible = True
        end
        item
          Alignment = taCenter
          Color = clWhite
          Expanded = False
          FieldName = 'CaSAC'
          Title.Alignment = taCenter
          Visible = True
        end
        item
          Alignment = taCenter
          Expanded = False
          FieldName = 'FIS_DTE'
          Title.Alignment = taCenter
          Visible = True
        end
        item
          Alignment = taCenter
          Expanded = False
          FieldName = 'BIL_NO'
          Title.Alignment = taCenter
          Title.Caption = #48264#54840
          Width = 30
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'LuFKC'
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'LuDEPT_CD'
          Title.Alignment = taCenter
          Title.Caption = #51089#49457#48512#49436
          Width = 89
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'TITLE'
          Title.Alignment = taCenter
          Width = 269
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'D_SUM'
          Title.Alignment = taCenter
          Width = 147
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'CaExeNM'
          Visible = False
        end>
    end
    object Panel7: TPanel
      Left = 791
      Top = 6
      Width = 219
      Height = 198
      Align = alRight
      BorderWidth = 8
      TabOrder = 1
      object lbl_Income: TLabel
        Left = 9
        Top = 9
        Width = 60
        Height = 12
        Caption = #44148#48324#44208#51032#50529
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clPurple
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object Label26: TLabel
        Left = 9
        Top = 45
        Width = 60
        Height = 12
        Caption = #49688'  '#51077'  '#50529
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clPurple
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        Visible = False
      end
      object Label27: TLabel
        Left = 9
        Top = 81
        Width = 60
        Height = 12
        Caption = #44208'  '#51032'  '#50529
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clPurple
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        Visible = False
      end
      object Label28: TLabel
        Left = 9
        Top = 117
        Width = 60
        Height = 12
        Caption = #48120'  '#54869#51064#50529
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clPurple
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        Visible = False
      end
      object Label9: TLabel
        Left = 9
        Top = 153
        Width = 60
        Height = 12
        Caption = #48120'  '#52376#47532#50529
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clPurple
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        Visible = False
      end
      object pnl_Mony: TPanel
        Left = 9
        Top = 21
        Width = 201
        Height = 20
        Alignment = taRightJustify
        BevelOuter = bvLowered
        BorderWidth = 4
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentColor = True
        ParentFont = False
        TabOrder = 0
      end
      object pnl_Income: TPanel
        Left = 9
        Top = 57
        Width = 201
        Height = 20
        Alignment = taRightJustify
        BevelOuter = bvLowered
        BorderWidth = 4
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentColor = True
        ParentFont = False
        TabOrder = 1
        Visible = False
      end
      object Pnl_ProcMony: TPanel
        Left = 9
        Top = 93
        Width = 201
        Height = 20
        Alignment = taRightJustify
        BevelOuter = bvLowered
        BorderWidth = 4
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentColor = True
        ParentFont = False
        TabOrder = 2
        Visible = False
      end
      object Pnl_NotConfMony: TPanel
        Left = 9
        Top = 129
        Width = 201
        Height = 20
        Alignment = taRightJustify
        BevelOuter = bvLowered
        BorderWidth = 4
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentColor = True
        ParentFont = False
        TabOrder = 3
        Visible = False
      end
      object Pnl_NotProcMony: TPanel
        Left = 9
        Top = 165
        Width = 201
        Height = 20
        Alignment = taRightJustify
        BevelOuter = bvLowered
        BorderWidth = 4
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentColor = True
        ParentFont = False
        TabOrder = 4
        Visible = False
      end
    end
  end
  object DS1: TDataSource
    DataSet = CDSet1
    OnStateChange = DS1StateChange
    OnDataChange = DS1DataChange
    Left = 79
    Top = 324
  end
  object DS3: TDataSource
    DataSet = CDSet3
    OnDataChange = DS3DataChange
    Left = 94
    Top = 87
  end
  object DSVC: TDataSource
    DataSet = CDSetVC
    Left = 217
    Top = 327
  end
  object DSCU: TDataSource
    DataSet = CDSetCU
    Left = 79
    Top = 435
  end
  object DSDelta: TDataSource
    DataSet = CDSetDelta
    Left = 217
    Top = 379
  end
  object Timer1: TTimer
    Enabled = False
    OnTimer = Timer1Timer
    Left = 289
    Top = 380
  end
  object DSAC: TDataSource
    DataSet = CDSetAC
    Left = 79
    Top = 379
  end
  object DSRplcot: TDataSource
    DataSet = CDSet_Rplcot
    Left = 217
    Top = 436
  end
  object CDSet3: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    BeforeInsert = CDSet3BeforeInsert
    OnCalcFields = CDSet3CalcFields
    Parameters = <>
    SQL.Strings = (
      'select  /*+ index_asc(b PK_GCPSLPFT) */'
      '                a.DEPT_CD           DEPT_CD,'
      '                a.SLP_ACT_CD    SLP_ACT_CD,'
      '                a.FIS_DTE           FIS_DTE,'
      '                a.REGDTE            REGDTE,'
      '                a.SLP_CD            SLP_CD,'
      '                c.BIL_NO            BIL_NO,'
      '                a.SEQNO             SEQNO,'
      '                b.FUNDS_KND_CD  FUNDS_KND_CD,'
      
        '                ISNULL(CASE a.COUNTS WHEN 0 THEN b.TITLE WHEN 1 ' +
        'THEN b.TITLE else b.TITLE+'#39' '#50808' '#39'+CONVERT(VARCHAR(5), a.COUNTS - 1' +
        ')+'#39' '#44148#39' END, b.COMMENTS) TITLE,'
      '                a.D_SUM             D_SUM,'
      '                a.C_SUM             C_SUM,'
      '                c.VENDOR            VENDOR,'
      '                a.EXENM         EXENM,'
      '                a.BUD_SEQNO     BUD_SEQNO,'
      '                a.GUBUN         GUBUN,'
      '                a.GUBUN1        GUBUN1,'
      
        '                b.FIS_DTE + '#39'-'#39' + b.SLP_CD + '#39'-'#39' + ISNULL(b.BIL_' +
        'NO,b.SEQNO) AS REQ_NO'
      '   from ('
      '                 select DEPT_CD,'
      '                            MAX(SLP_ACT_CD)     SLP_ACT_CD,'
      '                            REGDTE,'
      '                            SLP_CD,'
      '                            SEQNO,'
      '                            MIN(FIS_DTE)            FIS_DTE,'
      '                            COUNT(DISTINCT TITLE)   COUNTS,'
      '                            SUM(D_MONY)             D_SUM,'
      '                            SUM(C_MONY)             C_SUM,'
      '                            EXENM                   EXENM,'
      '                BUD_SEQNO               BUD_SEQNO,'
      '                GUBUN                   GUBUN,'
      '                GUBUN1                  GUBUN1'
      '                  from GCPSLPFT'
      '                 where FIS_DTE BETWEEN '#39'20040119'#39' AND '#39'20040419'#39
      '                   and SLP_CD LIKE '#39'1'#39' + '#39'%'#39
      '                   and SEQNO BETWEEN '#39'000'#39'  and '#39'999'#39
      '                   and SLP_ACT_CD < '#39'9'#39
      '                   and REGDTE BETWEEN '#39'0'#39' AND '#39'9'#39
      
        '                   and ((COST_UNT IS NULL) OR (COST_UNT LIKE RTR' +
        'IM('#39#39') + '#39'%'#39'))'
      
        '                   and ((DEPT_CD IS NULL) OR (DEPT_CD LIKE RTRIM' +
        '('#39#39') + '#39'%'#39'))'
      '                   and HOSPI LIKE RTRIM('#39'1'#39') + '#39'%'#39
      
        '             group by DEPT_CD, REGDTE, SLP_CD,SEQNO, EXENM, BUD_' +
        'SEQNO, GUBUN, GUBUN1'
      '                ) a, GCPSLPFT b, GCSLIPFT c'
      '  where a.FIS_DTE       = b.FIS_DTE'
      '        and     a.SLP_CD        = b.SLP_CD'
      '        and     a.SEQNO = b.SEQNO'
      '        and     a.REGDTE        = b.REGDTE'
      '        and b.ROWNO = (select MIN(ROWNO) from GCPSLPFT'
      '                      where FIS_DTE = b.FIS_DTE'
      '                        and SLP_CD  = b.SLP_CD'
      '                        and SEQNO   = b.SEQNO'
      '                        and REGDTE  = b.REGDTE )'
      '        and     b.REGDTE        *= c.REGDTE'
      '        and     b.SLP_CD        *= c.SLP_CD'
      '        and     b.SEQNO *= c.SEQNO'
      '        and     b.ROWNO *= c.ROWNO'
      '        and (a.FIS_DTE+a.SLP_CD+a.SEQNO+a.REGDTE) not in'
      
        '                      (select aa.FIS_DTE+aa.SLP_CD+aa.SEQNO+aa.R' +
        'EGDTE'
      '                         from GCPSLPFT aa, GCCACCTT bb'
      
        '                        where aa.FIS_DTE BETWEEN '#39'20040119'#39' AND ' +
        #39'20040419'#39
      
        '                          and ( aa.SLP_CD      = '#39'2'#39' OR aa.GUBUN' +
        ' = '#39'2'#39')'
      '                          and aa.SEQNO BETWEEN '#39'000'#39' and '#39'999'#39
      '                          and aa.REGDTE BETWEEN '#39'0'#39' AND '#39'9'#39
      '                          and aa.SLP_ACT_CD  < '#39'3'#39
      '                          and aa.EXENM       = '#39'GC2'#39
      '                          and aa.ACCT_CD     = bb.ACCT_CD'
      '                          and bb.BUD_AGRE_YN = '#39'Y'#39
      '                        )'
      '  order by a.FIS_DTE, a.SLP_CD, c.BIL_NO'
      '')
    Left = 33
    Top = 91
    object CDSet3SLP_ACT_CD: TStringField
      DisplayLabel = #52376#47532#45800#44228
      DisplayWidth = 8
      FieldName = 'SLP_ACT_CD'
      Visible = False
    end
    object CDSet3LuSAC: TStringField
      DisplayLabel = #52376#47532#45800#44228
      DisplayWidth = 8
      FieldKind = fkLookup
      FieldName = 'LuSAC'
      LookupDataSet = GCCmnDMS.CDSet04
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'SLP_ACT_CD'
      LookupCache = True
      Lookup = True
    end
    object CDSet3CaSAC: TStringField
      DisplayLabel = #52376#47532#45800#44228
      DisplayWidth = 8
      FieldKind = fkCalculated
      FieldName = 'CaSAC'
      Calculated = True
    end
    object CDSet3FIS_DTE: TStringField
      DisplayLabel = #51648#52636#50696#51221#51068#51088
      DisplayWidth = 10
      FieldName = 'FIS_DTE'
      EditMask = '9999-99-99;0;_'
    end
    object CDSet3SLP_CD: TStringField
      DisplayLabel = #44208#51032#44396#48516
      DisplayWidth = 8
      FieldName = 'SLP_CD'
      Visible = False
    end
    object CDSet3LuSLP_CD: TStringField
      DisplayLabel = #44396#48516
      DisplayWidth = 4
      FieldKind = fkLookup
      FieldName = 'LuSLP_CD'
      LookupDataSet = GCCmnDMS.CDSet06
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'SLP_CD'
      LookupCache = True
      ReadOnly = True
      Lookup = True
    end
    object CDSet3FUNDS_KND_CD: TStringField
      DisplayLabel = #51088#44552#51333#47448
      DisplayWidth = 4
      FieldName = 'FUNDS_KND_CD'
      Visible = False
    end
    object CDSet3LuFKC: TStringField
      DisplayLabel = #51088#44552#51333#47448
      DisplayWidth = 8
      FieldKind = fkLookup
      FieldName = 'LuFKC'
      LookupDataSet = GCCmnDMS.CDSet01
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'FUNDS_KND_CD'
      LookupCache = True
      ReadOnly = True
      Lookup = True
    end
    object CDSet3TITLE: TStringField
      DisplayLabel = #54408#47749
      DisplayWidth = 35
      FieldName = 'TITLE'
      ReadOnly = True
      Size = 70
    end
    object CDSet3D_SUM: TFloatField
      DisplayLabel = #44552#50529
      DisplayWidth = 25
      FieldName = 'D_SUM'
      ReadOnly = True
      OnGetText = CDSet1D_MONYGetText
      currency = True
    end
    object CDSet3C_SUM: TFloatField
      DisplayLabel = #45824#48320#44552#50529
      DisplayWidth = 20
      FieldName = 'C_SUM'
      ReadOnly = True
      OnGetText = CDSet1D_MONYGetText
      currency = True
    end
    object CDSet3REGDTE: TStringField
      FieldName = 'REGDTE'
    end
    object CDSet3SEQNO: TStringField
      FieldName = 'SEQNO'
    end
    object CDSet3c_MONEY: TStringField
      FieldKind = fkCalculated
      FieldName = 'c_MONEY'
      Size = 60
      Calculated = True
    end
    object CDSet3c_TITLE: TStringField
      FieldKind = fkCalculated
      FieldName = 'c_TITLE'
      Calculated = True
    end
    object CDSet3c_DEPT: TStringField
      FieldKind = fkCalculated
      FieldName = 'c_DEPT'
      Calculated = True
    end
    object CDSet3VENDOR_NM: TStringField
      FieldKind = fkLookup
      FieldName = 'VENDOR_NM'
      LookupDataSet = GCCmnDMS.CDSetVC
      LookupKeyFields = 'BIZSNO'
      LookupResultField = 'VENDOR_NM'
      KeyFields = 'VENDOR'
      Lookup = True
    end
    object CDSet3PRESI: TStringField
      FieldKind = fkLookup
      FieldName = 'PRESI'
      LookupDataSet = GCCmnDMS.CDSetVC
      LookupKeyFields = 'BIZSNO'
      LookupResultField = 'PRESI'
      KeyFields = 'VENDOR'
      Lookup = True
    end
    object CDSet3c_SheetNo: TStringField
      FieldKind = fkCalculated
      FieldName = 'c_SheetNo'
      Calculated = True
    end
    object CDSet3VENDOR: TStringField
      FieldName = 'VENDOR'
    end
    object CDSet3DEPT_CD: TStringField
      FieldName = 'DEPT_CD'
    end
    object CDSet3LuDEPT_CD: TStringField
      FieldKind = fkLookup
      FieldName = 'LuDEPT_CD'
      LookupDataSet = GCCmnDMS.CDSetCU
      LookupKeyFields = 'DEPT_CD'
      LookupResultField = 'DEPT_NM'
      KeyFields = 'DEPT_CD'
      LookupCache = True
      Lookup = True
    end
    object CDSet3EXENM: TStringField
      DisplayLabel = #46321#47197
      FieldName = 'EXENM'
    end
    object CDSet3CaExeNM: TStringField
      DisplayLabel = 'EXE'
      FieldKind = fkCalculated
      FieldName = 'CaExeNM'
      Size = 30
      Calculated = True
    end
    object CDSet3GUBUN: TStringField
      FieldName = 'GUBUN'
    end
    object CDSet3GUBUN1: TStringField
      FieldName = 'GUBUN1'
    end
    object CDSet3BUD_SEQNO: TIntegerField
      FieldName = 'BUD_SEQNO'
    end
    object CDSet3BIL_NO: TStringField
      FieldName = 'BIL_NO'
    end
    object CDSet3REQ_NO: TStringField
      FieldName = 'REQ_NO'
      Size = 32
    end
  end
  object CDSetAC: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT * '
      '  FROM GCCACCTT'
      'WHERE IN_ACCT_YN = '#39'Y'#39
      'ORDER BY ACCT_BLN, ACCT_CD, LEVL, IN_ACCT_YN')
    Left = 22
    Top = 379
  end
  object CDSetCU: TADOQuery
    Parameters = <>
    Left = 23
    Top = 438
  end
  object CDSetVC: TADOQuery
    Parameters = <>
    Left = 179
    Top = 327
  end
  object CDSet_Income: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      
        'select ISNULL(a.PROC_MONY,0)+ISNULL(b.NOT_PROC_MONY,0)+ISNULL(c.' +
        'NOT_CONF_MONY,0)'#9'INCOME_MONY,'
      '       ISNULL(a.PROC_MONY,0)'#9#9'    PROC_MONY,        '
      '       ISNULL(b.NOT_PROC_MONY,0)'#9'    NOT_PROC_MONY,    '
      '       ISNULL(c.NOT_CONF_MONY,0)  '#9'    NOT_CONF_MONY     '
      '  from ( select '#39'11'#39' aa,                                  '
      '            '#9'ISNULL(sum(D_MONY),0)  '#9'PROC_MONY         '
      #9'       from GCPSLPFT                                  '
      '          where HOSPI LIKE RTRIM('#39#39') + '#39'%'#39'                '
      '            and FIS_DTE BETWEEN '#39'0'#39' AND '#39'9'#39'               '
      '            and REGDTE  BETWEEN '#39'0'#39' AND '#39'9'#39'               '
      '            and SEQNO   BETWEEN '#39'000'#39' AND '#39'999'#39'           '
      '            and SLP_CD = '#39'1'#39'                              '
      '            and SLP_ACT_CD >= '#39'7'#39'                         '
      '            and DEPT_CD LIKE RTRIM('#39#39') + '#39'%'#39'              '
      '            and COST_UNT LIKE RTRIM('#39#39') + '#39'%'#39'             '
      '            and ACCT_CD IN ('#39'1113'#39', '#39'1111'#39', '#39'1124'#39')       '
      '            and D_MONY > 0                                '
      '       ) a,                                               '
      '       ( select '#39'11'#39' aa,                                  '
      '           '#9'    ISNULL(sum(D_MONY),0) NOT_PROC_MONY       '
      #9'       from GCPSLPFT                                  '
      '          where HOSPI LIKE RTRIM('#39#39') + '#39'%'#39'                  '
      '            and FIS_DTE BETWEEN '#39'0'#39' AND '#39'9'#39'               '
      '            and REGDTE  BETWEEN '#39'0'#39' AND '#39'9'#39'               '
      '            and SEQNO   BETWEEN '#39'000'#39' AND '#39'999'#39'           '
      '            and SLP_CD = '#39'1'#39'                              '
      '            and SLP_ACT_CD < '#39'7'#39'                          '
      '            and DEPT_CD LIKE RTRIM('#39#39') + '#39'%'#39'              '
      '            and COST_UNT LIKE RTRIM('#39#39') + '#39'%'#39'             '
      '            and ACCT_CD IN ('#39'1113'#39', '#39'1111'#39', '#39'1124'#39')       '
      '            and D_MONY > 0                                '
      '       ) b,                                               '
      '       ( select '#39'11'#39' aa,                                  '
      #9'            ISNULL(sum(MONY),0) '#9'NOT_CONF_MONY     '
      '           from GCSLNFIT                                  '
      '          where IDTE BETWEEN '#39'0'#39' AND '#39'9'#39'                  '
      '            and SEQNO > 0                                 '
      '            and CONF_DTE is NULL                          '
      '       ) c                                                '
      ' where a.aa = b.aa                                        '
      '   and b.aa = c.aa                                        '
      '')
    Left = 33
    Top = 149
  end
  object CDSetDelta: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    Parameters = <>
    Left = 142
    Top = 373
  end
  object CDSetACCNO: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    Parameters = <
      item
        Name = 'iBNK_CD'
        Size = -1
        Value = Null
      end
      item
        Name = 'iFUNDS_KND_CD'
        Size = -1
        Value = Null
      end
      item
        Name = 'iACCT_CD'
        Size = -1
        Value = Null
      end
      item
        Name = 'iACCNO'
        Size = -1
        Value = Null
      end>
    SQL.Strings = (
      ' select DISTINCT ACCNO,'
      ' '#9'    BNK_CD,'
      ' '#9'    SEQNO'#9
      '   from GCMSVMBT'
      '  where BNK_CD LIKE :iBNK_CD + '#39'%'#39
      #9'and FUNDS_KND_CD LIKE :iFUNDS_KND_CD + '#39'%'#39
      #9'and ACCT_CD LIKE :iACCT_CD + '#39'%'#39
      #9'and ACCNO LIKE :iACCNO + '#39'%'#39)
    Left = 287
    Top = 434
  end
  object CDSet_Rplcot: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    CursorType = ctStatic
    Parameters = <
      item
        Name = 'iDET_REQ_NO'
        DataType = ftString
        Size = -1
        Value = ''
      end>
    SQL.Strings = (
      '    select CONTACT_NO, '
      
        '           Str_replace(CONVERT(VARCHAR(10), CONVERT(DATE, SUBM_S' +
        'DTE), 102), '#39'.'#39', '#39'-'#39')+'#39'~'#39'+'
      
        '           Str_replace(CONVERT(VARCHAR(10), CONVERT(DATE, SUBM_E' +
        'DTE), 102), '#39'.'#39', '#39'-'#39') SUBM_DTE'
      '      from GCRPLCOT'
      #9' where DET_REQ_NO = :iDET_REQ_NO'
      #9' ')
    Left = 144
    Top = 437
  end
  object CDSet1: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    CursorType = ctStatic
    LockType = ltReadOnly
    AfterEdit = CDSet1AfterEdit
    BeforePost = CDSet1BeforePost
    AfterScroll = CDSet1AfterScroll
    OnCalcFields = CDSet1CalcFields
    OnNewRecord = CDSet1NewRecord
    Parameters = <>
    SQL.Strings = (
      'select '#9'FIS_DTE'#9','#9#9
      ' '#9#9'SLP_CD'#9','#9
      ' '#9#9'SEQNO,'#9
      ' '#9#9'ROWNO,'#9#9
      ' '#9#9'HOSPI,'
      ' '#9#9'VALID,'
      ' '#9#9'DET_REQ_NO'#9','#9
      ' '#9#9'BUD_AGRE_NO'#9','#9
      ' '#9#9'ACCT_CD'#9','#9
      #9#9'DEPT_CD'#9','
      ' '#9#9'COST_UNT,'#9
      ' '#9#9'OCC_DTE'#9','#9
      ' '#9#9'REGDTE'#9','#9
      ' '#9#9'REG_USR'#9','#9
      ' '#9#9'UPDT_DTE'#9','#9
      ' '#9#9'UPDTPS'#9','#9
      ' '#9#9'FUNDS_KND_CD'#9','#9
      ' '#9#9'ISNULL(D_MONY,0)  D_MONY,'#9
      ' '#9#9'ISNULL(C_MONY,0)  C_MONY,'#9
      ' '#9#9'FUNDS_CD,'
      ' '#9#9'RPLC_SLPNO'#9','#9
      ' '#9#9'SLP_ACT_CD'#9','
      ' '#9#9'TITLE'#9','
      ' '#9#9'VENDOR'#9','
      ' '#9#9'BNK_CD'#9','
      ' '#9#9'ACCNO'#9','
      ' '#9#9'MGTNO'#9','
      ' '#9#9'BIL_CD'#9','
      ' '#9#9'BIL_NO'#9','
      ' '#9#9'CUR_CD'#9','
      ' '#9#9'EXC_RAT'#9','
      ' '#9#9'SDTE'#9','
      ' '#9#9'EDTE'#9','
      ' '#9#9'COMMENTS,'
      ' '#9#9'SVG_TRS_CD,'
      ' '#9#9'MGTITEM1,'#9
      ' '#9#9'MGTITEM2,'
      ' '#9#9'MGTITEM3,'
      '        CHECK_NO,'
      ' '#9#9#39' '#39' '#9'FLAG'
      '   from GCPSLPFT'
      '  where FIS_DTE = '#39'20040420'#39
      '    and REGDTE  = '#39'20040420'#39
      #9'and'#9'SLP_CD  = '#39'2'#39
      #9'and'#9'SEQNO   = '#39'1'#39
      #9'and'#9'DEPT_CD LIKE '#39'%'#39
      '  order by FIS_DTE, SLP_CD, HOSPI, SEQNO, ROWNO')
    Left = 19
    Top = 324
    object CDSet1BUD_Money: TCurrencyField
      DisplayLabel = #48176#51221#51092#50529
      FieldKind = fkCalculated
      FieldName = 'BUD_Money'
      ReadOnly = True
      DisplayFormat = '\###,##0'
      currency = False
      Calculated = True
    end
    object CDSet1LuHOSPI1: TStringField
      FieldKind = fkLookup
      FieldName = 'LuHOSPI1'
      LookupDataSet = GCCmnDMS.CDSetCU
      LookupKeyFields = 'DEPT_CD'
      LookupResultField = 'HSP_CLS'
      KeyFields = 'COST_UNT'
      LookupCache = True
      Lookup = True
    end
    object CDSet1LuHOSPI: TStringField
      DisplayLabel = #49324#50629#51109#44396#48516
      DisplayWidth = 10
      FieldKind = fkLookup
      FieldName = 'LuHOSPI'
      LookupDataSet = GCCmnDMS.CDSet07
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'HOSPI'
      LookupCache = True
      Lookup = True
    end
    object CDSet1LuFUNDS_CD: TStringField
      FieldKind = fkLookup
      FieldName = 'LuFUNDS_CD'
      LookupDataSet = CDSetAC
      LookupKeyFields = 'ACCT_CD'
      LookupResultField = 'ACCT_NM'
      KeyFields = 'FUNDS_CD'
      LookupCache = True
      Size = 30
      Lookup = True
    end
    object CDSet1LuACCT_CD: TStringField
      DisplayLabel = #44228#51221#47749
      DisplayWidth = 18
      FieldKind = fkLookup
      FieldName = 'LuACCT_CD'
      LookupDataSet = CDSetAC
      LookupKeyFields = 'ACCT_CD'
      LookupResultField = 'ACCT_NM'
      KeyFields = 'ACCT_CD'
      LookupCache = True
      Visible = False
      Size = 30
      Lookup = True
    end
    object CDSet1CaRowNo: TIntegerField
      DisplayLabel = #54665
      DisplayWidth = 3
      FieldKind = fkCalculated
      FieldName = 'CaRowNo'
      LookupCache = True
      ReadOnly = True
      Calculated = True
    end
    object CDSet1FIS_DTE: TStringField
      FieldName = 'FIS_DTE'
      Size = 8
    end
    object CDSet1SLP_CD: TStringField
      FieldName = 'SLP_CD'
      Size = 2
    end
    object CDSet1SEQNO: TStringField
      FieldName = 'SEQNO'
      Size = 3
    end
    object CDSet1ROWNO: TIntegerField
      FieldName = 'ROWNO'
    end
    object CDSet1HOSPI: TStringField
      FieldName = 'HOSPI'
      Size = 1
    end
    object CDSet1VALID: TStringField
      FieldName = 'VALID'
      Size = 1
    end
    object CDSet1DET_REQ_NO: TStringField
      FieldName = 'DET_REQ_NO'
      Size = 25
    end
    object CDSet1BUD_AGRE_NO: TStringField
      FieldName = 'BUD_AGRE_NO'
      Size = 12
    end
    object CDSet1ACCT_CD: TStringField
      DisplayWidth = 9
      FieldName = 'ACCT_CD'
      Size = 9
    end
    object CDSet1DEPT_CD: TStringField
      FieldName = 'DEPT_CD'
      Size = 5
    end
    object CDSet1COST_UNT: TStringField
      FieldName = 'COST_UNT'
      Size = 5
    end
    object CDSet1OCC_DTE: TStringField
      FieldName = 'OCC_DTE'
      Size = 10
    end
    object CDSet1REGDTE: TStringField
      FieldName = 'REGDTE'
      Size = 10
    end
    object CDSet1REG_USR: TStringField
      FieldName = 'REG_USR'
      Size = 5
    end
    object CDSet1UPDT_DTE: TStringField
      FieldName = 'UPDT_DTE'
      Size = 10
    end
    object CDSet1UPDTPS: TStringField
      FieldName = 'UPDTPS'
      Size = 5
    end
    object CDSet1FUNDS_KND_CD: TStringField
      FieldName = 'FUNDS_KND_CD'
      Size = 2
    end
    object CDSet1D_MONY: TBCDField
      FieldName = 'D_MONY'
      DisplayFormat = '\###,##0'
      EditFormat = '0'
      Precision = 16
      Size = 2
    end
    object CDSet1C_MONY: TBCDField
      FieldName = 'C_MONY'
      DisplayFormat = '\###,##0'
      EditFormat = '0'
      Precision = 16
      Size = 2
    end
    object CDSet1FUNDS_CD: TStringField
      DisplayWidth = 9
      FieldName = 'FUNDS_CD'
      Size = 9
    end
    object CDSet1RPLC_SLPNO: TStringField
      FieldName = 'RPLC_SLPNO'
      Size = 13
    end
    object CDSet1SLP_ACT_CD: TStringField
      FieldName = 'SLP_ACT_CD'
      Size = 2
    end
    object CDSet1TITLE: TStringField
      FieldName = 'TITLE'
      Size = 100
    end
    object CDSet1VENDOR: TStringField
      FieldName = 'VENDOR'
    end
    object CDSet1BNK_CD: TStringField
      FieldName = 'BNK_CD'
      Size = 2
    end
    object CDSet1ACCNO: TStringField
      FieldName = 'ACCNO'
      Size = 22
    end
    object CDSet1MGTNO: TStringField
      FieldName = 'MGTNO'
      Size = 9
    end
    object CDSet1BIL_CD: TStringField
      FieldName = 'BIL_CD'
      Size = 1
    end
    object CDSet1BIL_NO: TStringField
      FieldName = 'BIL_NO'
    end
    object CDSet1CUR_CD: TStringField
      FieldName = 'CUR_CD'
      Size = 2
    end
    object CDSet1EXC_RAT: TBCDField
      FieldName = 'EXC_RAT'
      Precision = 9
    end
    object CDSet1SDTE: TStringField
      FieldName = 'SDTE'
      Size = 10
    end
    object CDSet1EDTE: TStringField
      FieldName = 'EDTE'
      Size = 10
    end
    object CDSet1COMMENTS: TStringField
      FieldName = 'COMMENTS'
      Size = 200
    end
    object CDSet1SVG_TRS_CD: TStringField
      FieldName = 'SVG_TRS_CD'
      Size = 2
    end
    object CDSet1MGTITEM1: TStringField
      FieldName = 'MGTITEM1'
      Size = 22
    end
    object CDSet1MGTITEM2: TStringField
      FieldName = 'MGTITEM2'
      Size = 22
    end
    object CDSet1MGTITEM3: TStringField
      FieldName = 'MGTITEM3'
      Size = 22
    end
    object CDSet1CHECK_NO: TStringField
      FieldName = 'CHECK_NO'
      Size = 8
    end
    object CDSet1FLAG: TStringField
      FieldName = 'FLAG'
      Size = 1
    end
  end
  object ADOQuery1: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    Parameters = <>
    Left = 192
    Top = 552
  end
  object CDSet_Title: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    Parameters = <>
    SQL.Strings = (
      'SELECT CODNAME'
      '  FROM CCCODEST'
      ' WHERE CODEGUBN = '#39'915'#39
      '')
    Left = 643
    Top = 423
    object CDSet_TitleCODNAME: TStringField
      FieldName = 'CODNAME'
      Size = 100
    end
  end
  object DTitle: TDataSource
    DataSet = CDSet_Title
    Left = 681
    Top = 423
  end
end
