object GC8500S: TGC8500S
  Left = 42
  Top = 73
  BorderStyle = bsNone
  Caption = 'GC8500S  '#47532#49828#49345#54872#45236#50669
  ClientHeight = 597
  ClientWidth = 968
  Color = clBtnFace
  DefaultMonitor = dmDesktop
  Font.Charset = HANGEUL_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = #44404#47548#52404
  Font.Style = []
  FormStyle = fsMDIChild
  OldCreateOrder = False
  Position = poScreenCenter
  Visible = True
  OnClose = FormClose
  OnCloseQuery = FormCloseQuery
  OnCreate = FormCreate
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 12
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 968
    Height = 35
    Align = alTop
    TabOrder = 0
    object Label1: TLabel
      Left = 34
      Top = 10
      Width = 48
      Height = 12
      Caption = #44228#50557#48264#54840
    end
    object Label2: TLabel
      Left = 251
      Top = 10
      Width = 60
      Height = 12
      Caption = #51648#52636#50696#51221#51068
    end
    object Label16: TLabel
      Left = 437
      Top = 11
      Width = 48
      Height = 12
      Caption = #49888#52397#48512#49436
    end
    object BitBtnSel: TBitBtn
      Left = 782
      Top = 4
      Width = 90
      Height = 27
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
      TabOrder = 2
      OnClick = BitBtnSelClick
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
    object Cbo_LedgerNo: TComboBox
      Left = 94
      Top = 7
      Width = 128
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      ItemHeight = 12
      Sorted = True
      TabOrder = 0
    end
    object DTP_FisDte: TDateTimePicker
      Left = 325
      Top = 7
      Width = 95
      Height = 20
      Date = 36311.398309606480000000
      Time = 36311.398309606480000000
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 1
      OnChange = DTP_FisDteChange
      OnKeyPress = EnterKeyPress
    end
    object BitBtnAllDel: TBitBtn
      Left = 872
      Top = 4
      Width = 90
      Height = 27
      Hint = #47532#49828#44228#51221' '#51204#54364#47484' '#49325#51228#54633#45768#45796'.'
      Caption = #49325#51228'(&A)'
      Enabled = False
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlue
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 3
      OnClick = BitBtnAllDelClick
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
    object Edt_CostUntCD: TEdit
      Left = 497
      Top = 7
      Width = 52
      Height = 20
      CharCase = ecUpperCase
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 5
      TabOrder = 4
      OnChange = Edt_CostUntCDChange
      OnKeyPress = EnterKeyPress
    end
    object DBLCBoxCU1: TDBLookupComboBox
      Left = 549
      Top = 7
      Width = 152
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'DEPT_CD'
      ListField = 'DEPT_NM'
      ListSource = GCCmnDMS.DSCU1
      TabOrder = 5
      OnClick = DBLCBoxCU1Click
      OnKeyPress = EnterKeyPress
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 35
    Width = 968
    Height = 258
    Align = alTop
    TabOrder = 1
    object Label3: TLabel
      Left = 401
      Top = 3
      Width = 171
      Height = 16
      Alignment = taCenter
      Caption = #47532#49828#49345#54872#45236#50669'('#44552#54924#52264')'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlue
      Font.Height = -16
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label12: TLabel
      Left = 890
      Top = 8
      Width = 66
      Height = 12
      Alignment = taCenter
      Caption = '('#45800#50948':'#50896',$)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object lbl_Date: TLabel
      Left = 7
      Top = 6
      Width = 87
      Height = 12
      Caption = '[ '#45225#51077#44592#44036': ]'
      Color = clInfoBk
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
    end
    object DBGrid3: TDBGrid
      Left = 1
      Top = 21
      Width = 966
      Height = 236
      Align = alBottom
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      Options = [dgEditing, dgTitles, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
      ParentFont = False
      TabOrder = 51
      TitleFont.Charset = HANGEUL_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -13
      TitleFont.Name = #44404#47548#52404
      TitleFont.Style = []
      Columns = <
        item
          Color = 14342874
          Expanded = False
          Title.Alignment = taCenter
          Title.Caption = #44228#50557#48264#54840
          Title.Font.Charset = HANGEUL_CHARSET
          Title.Font.Color = clWindowText
          Title.Font.Height = -12
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = []
          Width = 68
          Visible = True
        end
        item
          Color = 14342874
          Expanded = False
          Title.Alignment = taCenter
          Title.Caption = #44552#50997#44592#44288
          Title.Font.Charset = HANGEUL_CHARSET
          Title.Font.Color = clWindowText
          Title.Font.Height = -12
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = []
          Width = 154
          Visible = True
        end
        item
          Color = 14342874
          Expanded = False
          Title.Alignment = taCenter
          Title.Caption = #54924#52264
          Title.Font.Charset = HANGEUL_CHARSET
          Title.Font.Color = clWindowText
          Title.Font.Height = -12
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = []
          Width = 34
          Visible = True
        end
        item
          Expanded = False
          Title.Alignment = taCenter
          Title.Caption = #44208#49328#54872#50984
          Title.Font.Charset = HANGEUL_CHARSET
          Title.Font.Color = clWindowText
          Title.Font.Height = -12
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = []
          Width = 79
          Visible = True
        end
        item
          Color = 14342874
          Expanded = False
          Title.Alignment = taCenter
          Title.Caption = #51201#50857#54872#50984
          Title.Font.Charset = HANGEUL_CHARSET
          Title.Font.Color = clWindowText
          Title.Font.Height = -12
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = []
          Width = 77
          Visible = True
        end
        item
          Expanded = False
          Title.Alignment = taCenter
          Title.Caption = #44396'   '#48516
          Title.Font.Charset = HANGEUL_CHARSET
          Title.Font.Color = clWindowText
          Title.Font.Height = -12
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = []
          Width = 75
          Visible = True
        end
        item
          Color = 14342874
          Expanded = False
          Title.Alignment = taCenter
          Title.Caption = #50896'  '#44552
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
          Title.Alignment = taCenter
          Title.Caption = #51060'  '#51088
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
          Title.Alignment = taCenter
          Title.Caption = #48120#51648#44553#51060#51088#45824#52404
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
          Title.Alignment = taCenter
          Title.Caption = #54633'    '#44228
          Width = 120
          Visible = True
        end>
    end
    object Panel9: TPanel
      Left = 420
      Top = 41
      Width = 75
      Height = 16
      Alignment = taLeftJustify
      Caption = #50896'    '#54868'(\)'
      TabOrder = 0
    end
    object Panel10: TPanel
      Left = 420
      Top = 57
      Width = 75
      Height = 18
      Alignment = taLeftJustify
      Caption = #50808'    '#54868'($)'
      TabOrder = 1
    end
    object Panel41: TPanel
      Left = 420
      Top = 75
      Width = 75
      Height = 18
      Alignment = taLeftJustify
      Caption = #50896#54868#54872#49328'(\)'
      TabOrder = 2
    end
    object Panel42: TPanel
      Left = 420
      Top = 129
      Width = 75
      Height = 18
      Alignment = taLeftJustify
      Caption = #49548'      '#44228
      TabOrder = 3
    end
    object Panel43: TPanel
      Left = 420
      Top = 111
      Width = 75
      Height = 18
      Alignment = taLeftJustify
      Caption = #54872' '#52264' '#49552'(\)'
      TabOrder = 4
    end
    object Panel44: TPanel
      Left = 420
      Top = 93
      Width = 75
      Height = 18
      Alignment = taLeftJustify
      Caption = #54872' '#52264' '#51061'(\)'
      TabOrder = 5
    end
    object Panel45: TPanel
      Left = 261
      Top = 185
      Width = 234
      Height = 18
      Alignment = taLeftJustify
      TabOrder = 6
    end
    object Panel46: TPanel
      Left = 261
      Top = 166
      Width = 234
      Height = 19
      Alignment = taLeftJustify
      TabOrder = 7
    end
    object Panel47: TPanel
      Left = 261
      Top = 147
      Width = 234
      Height = 19
      Alignment = taLeftJustify
      TabOrder = 8
    end
    object Panel49: TPanel
      Left = 261
      Top = 221
      Width = 234
      Height = 18
      Caption = #54872'   '#52264'   '#49552' (\)'
      TabOrder = 9
    end
    object Panel50: TPanel
      Left = 261
      Top = 203
      Width = 234
      Height = 18
      Caption = #54872'   '#52264'   '#51061' (\)'
      TabOrder = 10
    end
    object pnl_ContactNo: TPanel
      Left = 2
      Top = 41
      Width = 70
      Height = 107
      TabOrder = 11
    end
    object pnl_BnkCd: TPanel
      Left = 72
      Top = 41
      Width = 155
      Height = 107
      Alignment = taLeftJustify
      TabOrder = 12
    end
    object Pnl_Cnt: TPanel
      Left = 227
      Top = 41
      Width = 34
      Height = 107
      TabOrder = 13
    end
    object Panel52: TPanel
      Left = 2
      Top = 148
      Width = 259
      Height = 18
      Caption = #51204#54924#52264' '#50896#54868'(\) '#44552#47532' '#51221#49328#44552#50529
      TabOrder = 14
    end
    object Panel53: TPanel
      Left = 2
      Top = 166
      Width = 259
      Height = 19
      Caption = #51204#54924#52264' '#50808#54868'($) '#44552#47532' '#51221#49328#44552#50529
      TabOrder = 15
    end
    object Panel54: TPanel
      Left = 2
      Top = 185
      Width = 259
      Height = 18
      Caption = #51204#54924#52264' '#50808#54868'($) '#51060#51088' '#51221#49328#44552#50529
      TabOrder = 16
    end
    object Panel55: TPanel
      Left = 2
      Top = 203
      Width = 259
      Height = 36
      Caption = #51204#54924#52264' '#50808#54868'($) '#50896#44552' '#51221#49328#44552#50529
      TabOrder = 17
    end
    object Panel56: TPanel
      Left = 2
      Top = 239
      Width = 493
      Height = 19
      Caption = #54633'                                                         '#44228
      TabOrder = 18
    end
    object Panel7: TPanel
      Left = 496
      Top = 148
      Width = 115
      Height = 18
      Alignment = taLeftJustify
      BevelOuter = bvLowered
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 19
    end
    object Panel8: TPanel
      Left = 496
      Top = 166
      Width = 115
      Height = 19
      Alignment = taLeftJustify
      BevelOuter = bvLowered
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 20
    end
    object Panel48: TPanel
      Left = 496
      Top = 185
      Width = 115
      Height = 18
      Alignment = taLeftJustify
      BevelOuter = bvLowered
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 21
    end
    object pnl_ConvMony: TPanel
      Left = 496
      Top = 76
      Width = 115
      Height = 18
      Alignment = taRightJustify
      BevelOuter = bvLowered
      Caption = '0'
      Color = 14342874
      TabOrder = 22
    end
    object pnl_ConvIja: TPanel
      Left = 611
      Top = 76
      Width = 116
      Height = 18
      Alignment = taRightJustify
      BevelOuter = bvLowered
      Caption = '0'
      Color = 14342874
      TabOrder = 23
    end
    object pnl_ConvTotal: TPanel
      Left = 843
      Top = 76
      Width = 123
      Height = 18
      Alignment = taRightJustify
      BevelOuter = bvLowered
      Caption = '0'
      Color = 14342874
      TabOrder = 24
    end
    object pnl_Mony: TPanel
      Left = 496
      Top = 42
      Width = 114
      Height = 16
      Alignment = taRightJustify
      BevelOuter = bvLowered
      Caption = '0'
      Color = 14342874
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 25
    end
    object pnl_Ija: TPanel
      Left = 611
      Top = 42
      Width = 116
      Height = 16
      Alignment = taRightJustify
      BevelOuter = bvLowered
      Caption = '0'
      Color = 14342874
      TabOrder = 26
    end
    object Pnl_Total: TPanel
      Left = 843
      Top = 42
      Width = 123
      Height = 16
      Alignment = taRightJustify
      BevelOuter = bvLowered
      Caption = '0'
      Color = 14342874
      TabOrder = 27
    end
    object pnl_F_Mony: TPanel
      Left = 496
      Top = 58
      Width = 115
      Height = 18
      Alignment = taRightJustify
      BevelOuter = bvLowered
      Caption = '0'
      Color = 14342874
      TabOrder = 28
    end
    object pnl_F_Ija: TPanel
      Left = 611
      Top = 58
      Width = 116
      Height = 18
      Alignment = taRightJustify
      BevelOuter = bvLowered
      Caption = '0'
      Color = 14342874
      TabOrder = 29
    end
    object Pnl_FTotal: TPanel
      Left = 843
      Top = 58
      Width = 123
      Height = 18
      Alignment = taRightJustify
      BevelOuter = bvLowered
      Caption = '0'
      Color = 14342874
      TabOrder = 30
    end
    object Pnl_SubMony: TPanel
      Left = 496
      Top = 130
      Width = 115
      Height = 18
      Alignment = taRightJustify
      BevelOuter = bvLowered
      Caption = '0'
      Color = 14342874
      TabOrder = 31
    end
    object pnl_SubTotal: TPanel
      Left = 843
      Top = 130
      Width = 123
      Height = 18
      Alignment = taRightJustify
      BevelOuter = bvLowered
      Caption = '0'
      Color = 14342874
      TabOrder = 32
    end
    object pnl_PluMony: TPanel
      Left = 496
      Top = 94
      Width = 115
      Height = 18
      Alignment = taRightJustify
      BevelOuter = bvLowered
      Caption = '0'
      Color = 14342874
      TabOrder = 33
    end
    object pnl_SubIja: TPanel
      Left = 611
      Top = 130
      Width = 116
      Height = 18
      Alignment = taRightJustify
      BevelOuter = bvLowered
      Caption = '0'
      Color = 14342874
      TabOrder = 34
    end
    object pnl_PluTotal: TPanel
      Left = 843
      Top = 94
      Width = 123
      Height = 18
      Alignment = taRightJustify
      BevelOuter = bvLowered
      Caption = '0'
      Color = 14342874
      TabOrder = 35
    end
    object pnl_MinMony: TPanel
      Left = 496
      Top = 112
      Width = 115
      Height = 18
      Alignment = taRightJustify
      BevelOuter = bvLowered
      Caption = '0'
      Color = 14342874
      TabOrder = 36
    end
    object pnl_MinTotal: TPanel
      Left = 843
      Top = 112
      Width = 123
      Height = 18
      Alignment = taRightJustify
      BevelOuter = bvLowered
      Caption = '0'
      Color = 14342874
      TabOrder = 37
    end
    object Pnl_TotMony: TPanel
      Left = 496
      Top = 239
      Width = 115
      Height = 18
      Alignment = taRightJustify
      BevelOuter = bvLowered
      Caption = '0'
      Color = 14342874
      TabOrder = 38
    end
    object pnl_TotIja: TPanel
      Left = 611
      Top = 239
      Width = 116
      Height = 18
      Alignment = taRightJustify
      BevelOuter = bvLowered
      Caption = '0'
      Color = 14342874
      TabOrder = 39
    end
    object pnl_TotTotal: TPanel
      Left = 843
      Top = 239
      Width = 123
      Height = 18
      Alignment = taRightJustify
      BevelOuter = bvLowered
      Caption = '0'
      Color = 14342874
      TabOrder = 40
    end
    object pnl_F_PluMony: TPanel
      Left = 496
      Top = 203
      Width = 115
      Height = 18
      Alignment = taRightJustify
      BevelOuter = bvLowered
      Caption = '0'
      Color = 14342874
      TabOrder = 41
    end
    object pnl_F_PluTotal: TPanel
      Left = 843
      Top = 203
      Width = 123
      Height = 18
      Alignment = taRightJustify
      BevelOuter = bvLowered
      Caption = '0'
      Color = 14342874
      TabOrder = 42
    end
    object pnl_F_MinMony: TPanel
      Left = 496
      Top = 221
      Width = 115
      Height = 18
      Alignment = taRightJustify
      BevelOuter = bvLowered
      Caption = '0'
      Color = 14342874
      TabOrder = 43
    end
    object pnl_F_MinTotal: TPanel
      Left = 843
      Top = 221
      Width = 123
      Height = 18
      Alignment = taRightJustify
      BevelOuter = bvLowered
      Caption = '0'
      Color = 14342874
      TabOrder = 44
    end
    object pnl_FIjaMony: TPanel
      Left = 611
      Top = 185
      Width = 116
      Height = 18
      Alignment = taRightJustify
      BevelOuter = bvLowered
      Caption = '0'
      Color = 14342874
      TabOrder = 45
    end
    object pnl_Total3: TPanel
      Left = 843
      Top = 185
      Width = 123
      Height = 18
      Alignment = taRightJustify
      BevelOuter = bvLowered
      Caption = '0'
      Color = 14342874
      TabOrder = 46
    end
    object Pnl_WIja: TPanel
      Left = 611
      Top = 148
      Width = 116
      Height = 18
      Alignment = taRightJustify
      BevelOuter = bvLowered
      Caption = '0'
      Color = 14342874
      TabOrder = 47
    end
    object pnl_Total1: TPanel
      Left = 843
      Top = 148
      Width = 123
      Height = 18
      Alignment = taRightJustify
      BevelOuter = bvLowered
      Caption = '0'
      Color = 14342874
      TabOrder = 48
    end
    object Pnl_FIja: TPanel
      Left = 611
      Top = 166
      Width = 116
      Height = 19
      Alignment = taRightJustify
      BevelOuter = bvLowered
      Caption = '0'
      Color = 14342874
      TabOrder = 49
    end
    object pnl_Total2: TPanel
      Left = 843
      Top = 166
      Width = 123
      Height = 19
      Alignment = taRightJustify
      BevelOuter = bvLowered
      Caption = '0'
      Color = 14342874
      TabOrder = 50
    end
    object Panel16: TPanel
      Left = 611
      Top = 94
      Width = 116
      Height = 18
      Alignment = taLeftJustify
      BevelOuter = bvLowered
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 52
    end
    object Panel18: TPanel
      Left = 611
      Top = 112
      Width = 116
      Height = 18
      Alignment = taLeftJustify
      BevelOuter = bvLowered
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 53
    end
    object Panel19: TPanel
      Left = 611
      Top = 221
      Width = 116
      Height = 18
      Alignment = taLeftJustify
      BevelOuter = bvLowered
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 54
    end
    object Panel20: TPanel
      Left = 611
      Top = 203
      Width = 116
      Height = 18
      Alignment = taLeftJustify
      BevelOuter = bvLowered
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 55
    end
    object Panel22: TPanel
      Left = 261
      Top = 41
      Width = 80
      Height = 106
      Color = clWhite
      TabOrder = 56
      object DBEdit16: TDBEdit
        Left = 1
        Top = 40
        Width = 77
        Height = 15
        AutoSize = False
        BorderStyle = bsNone
        Color = clWhite
        DataField = 'ACC_RATE'
        DataSource = ds1
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        ParentFont = False
        TabOrder = 0
        OnKeyPress = EnterKeyPress
      end
    end
    object Panel23: TPanel
      Left = 341
      Top = 41
      Width = 79
      Height = 106
      Color = clWhite
      TabOrder = 57
      object DBEdit17: TDBEdit
        Left = 1
        Top = 40
        Width = 74
        Height = 15
        AutoSize = False
        BorderStyle = bsNone
        Color = clWhite
        DataField = 'APL_RATE'
        DataSource = ds1
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        ParentFont = False
        TabOrder = 0
        OnKeyPress = EnterKeyPress
      end
    end
    object pnl_WonFir: TPanel
      Left = 727
      Top = 42
      Width = 116
      Height = 16
      Alignment = taRightJustify
      BevelOuter = bvLowered
      Caption = '0'
      Color = 14342874
      TabOrder = 58
    end
    object pnl_FWonFir: TPanel
      Left = 727
      Top = 58
      Width = 116
      Height = 18
      Alignment = taRightJustify
      BevelOuter = bvLowered
      Caption = '0'
      Color = 14342874
      TabOrder = 59
    end
    object Panel29: TPanel
      Left = 727
      Top = 76
      Width = 116
      Height = 18
      Alignment = taLeftJustify
      BevelOuter = bvNone
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 60
      object DBEdit18: TDBEdit
        Left = -1
        Top = -1
        Width = 118
        Height = 21
        AutoSize = False
        Color = clWhite
        DataField = 'NOPAY_IJA'
        DataSource = ds1
        ImeName = #54620#44397#50612'('#54620#44544')'
        TabOrder = 0
        OnKeyPress = EnterKeyPress
      end
    end
    object Panel30: TPanel
      Left = 727
      Top = 94
      Width = 116
      Height = 18
      Alignment = taLeftJustify
      BevelOuter = bvLowered
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 61
    end
    object Panel31: TPanel
      Left = 727
      Top = 112
      Width = 116
      Height = 18
      Alignment = taLeftJustify
      BevelOuter = bvLowered
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 62
    end
    object Panel33: TPanel
      Left = 727
      Top = 130
      Width = 116
      Height = 18
      Alignment = taLeftJustify
      BevelOuter = bvLowered
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 63
    end
    object Panel35: TPanel
      Left = 727
      Top = 148
      Width = 116
      Height = 18
      Alignment = taLeftJustify
      BevelOuter = bvLowered
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 64
    end
    object Panel36: TPanel
      Left = 727
      Top = 166
      Width = 116
      Height = 19
      Alignment = taLeftJustify
      BevelOuter = bvLowered
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 65
    end
    object Panel37: TPanel
      Left = 727
      Top = 185
      Width = 116
      Height = 18
      Alignment = taLeftJustify
      BevelOuter = bvLowered
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 66
    end
    object Panel38: TPanel
      Left = 727
      Top = 203
      Width = 116
      Height = 18
      Alignment = taLeftJustify
      BevelOuter = bvLowered
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 67
    end
    object Panel39: TPanel
      Left = 727
      Top = 221
      Width = 116
      Height = 18
      Alignment = taLeftJustify
      BevelOuter = bvLowered
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 68
    end
    object Panel51: TPanel
      Left = 727
      Top = 239
      Width = 116
      Height = 18
      Alignment = taLeftJustify
      BevelOuter = bvLowered
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 69
    end
  end
  object Panel3: TPanel
    Left = 0
    Top = 556
    Width = 968
    Height = 41
    Align = alBottom
    TabOrder = 2
    object BitBtnSav: TBitBtn
      Left = 767
      Top = 5
      Width = 96
      Height = 32
      Hint = #51077#47141','#49688#51221#54620' '#45236#50857#51012' '#51200#51109#54633#45768#45796'.'
      Caption = #51200#51109'(&S)'
      Enabled = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      OnClick = BitBtnSavClick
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
    object BitBtnEnd: TBitBtn
      Left = 863
      Top = 5
      Width = 96
      Height = 32
      Hint = #54868#47732#51012' '#51333#47308#54633#45768#45796'.'
      Caption = #51333#47308'(&X)'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 1
      OnClick = BitBtnEndClick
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
    object BitBtnNew: TBitBtn
      Left = 575
      Top = 5
      Width = 96
      Height = 32
      Hint = #51088#47308#47484' '#52628#44032' '#51077#47141#54633#45768#45796'.'
      Caption = #52628#44032'(&I)'
      Enabled = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 2
      OnClick = BitBtnNewClick
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000130B0000130B00001000000000000000000000000000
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
    object pnl_DSum: TPanel
      Left = 122
      Top = 12
      Width = 128
      Height = 20
      Alignment = taRightJustify
      BevelOuter = bvLowered
      Color = 14342874
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 3
    end
    object Pnl_CSum: TPanel
      Left = 250
      Top = 12
      Width = 120
      Height = 20
      Alignment = taRightJustify
      BevelOuter = bvLowered
      Color = 14342874
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 4
    end
    object Panel21: TPanel
      Left = 2
      Top = 12
      Width = 120
      Height = 21
      Caption = #52264'/'#45824#44552#50529#54633#44228
      Color = 56026
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 5
    end
    object BitBtnDel: TBitBtn
      Left = 671
      Top = 5
      Width = 96
      Height = 32
      Hint = #47532#49828#49345#54872#45236#50669' '#51088#47308#47484' '#49325#51228#54633#45768#45796'.'
      Caption = #49325#51228'(&D)'
      Enabled = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 6
      OnClick = BitBtnDelClick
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
    object Pnl_Result: TPanel
      Left = 432
      Top = 12
      Width = 120
      Height = 20
      Alignment = taRightJustify
      BevelOuter = bvLowered
      Color = 14342874
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 7
    end
    object Panel28: TPanel
      Left = 370
      Top = 12
      Width = 62
      Height = 21
      Caption = #48372#53685#50696#44552
      Color = 56026
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 8
    end
  end
  object Panel4: TPanel
    Left = 0
    Top = 380
    Width = 968
    Height = 76
    Align = alTop
    TabOrder = 3
    object Label6: TLabel
      Left = 71
      Top = 5
      Width = 211
      Height = 12
      Alignment = taCenter
      Caption = '('#48120#49345#54872#50896#44552#215#51060#53448#44552#47532')'#215#51068#49688'/360'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clTeal
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label10: TLabel
      Left = 5
      Top = 5
      Width = 60
      Height = 13
      Alignment = taCenter
      Caption = #50808#54868#51060#51088
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clRed
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label14: TLabel
      Left = 892
      Top = 5
      Width = 66
      Height = 12
      Alignment = taCenter
      Caption = '('#45800#50948':'#50896',$)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Bevel1: TBevel
      Left = 1
      Top = 1
      Width = 966
      Height = 19
      Align = alTop
    end
    object Bevel2: TBevel
      Left = 1
      Top = 56
      Width = 966
      Height = 19
      Align = alBottom
    end
    object DBG_FIja: TDBGrid
      Tag = 3
      Left = 1
      Top = 20
      Width = 966
      Height = 36
      Align = alClient
      DataSource = ds1
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      Options = [dgEditing, dgTitles, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
      ParentFont = False
      TabOrder = 3
      TitleFont.Charset = HANGEUL_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -13
      TitleFont.Name = #44404#47548#52404
      TitleFont.Style = []
      OnColExit = DBG_FIjaColExit
      OnKeyPress = DBG_FIjaKeyPress
      Columns = <
        item
          Color = 14342874
          Expanded = False
          FieldName = 'CaRPY_CNT'
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = []
          Title.Alignment = taCenter
          Title.Caption = #54924#52264
          Title.Font.Charset = HANGEUL_CHARSET
          Title.Font.Color = clWindowText
          Title.Font.Height = -12
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = []
          Width = 34
          Visible = True
        end
        item
          Color = 14342874
          Expanded = False
          FieldName = 'CaRPY_F_PRINCP'
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = []
          Title.Alignment = taCenter
          Title.Caption = #48120#49345#54872#50896#44552'($)'
          Title.Font.Charset = HANGEUL_CHARSET
          Title.Font.Color = clWindowText
          Title.Font.Height = -12
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = []
          Width = 120
          Visible = True
        end
        item
          Color = clWhite
          Expanded = False
          FieldName = 'F_IJA_SDTE'
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = []
          Title.Alignment = taCenter
          Title.Font.Charset = HANGEUL_CHARSET
          Title.Font.Color = clWindowText
          Title.Font.Height = -12
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = []
          Width = 90
          Visible = True
        end
        item
          Color = clWhite
          Expanded = False
          FieldName = 'F_IJA_EDTE'
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = []
          Title.Alignment = taCenter
          Title.Font.Charset = HANGEUL_CHARSET
          Title.Font.Color = clWindowText
          Title.Font.Height = -12
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = []
          Width = 90
          Visible = True
        end
        item
          Color = 14342874
          Expanded = False
          FieldName = 'CaF_Days'
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = []
          Title.Alignment = taCenter
          Title.Font.Charset = HANGEUL_CHARSET
          Title.Font.Color = clWindowText
          Title.Font.Height = -12
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = []
          Width = 28
          Visible = True
        end
        item
          Color = clWhite
          Expanded = False
          FieldName = 'F_IJA_STDRATE'
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = []
          Title.Alignment = taCenter
          Title.Caption = #44592#51456#44552#47532
          Title.Font.Charset = HANGEUL_CHARSET
          Title.Font.Color = clWindowText
          Title.Font.Height = -12
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = []
          Width = 100
          Visible = True
        end
        item
          Color = clWhite
          Expanded = False
          FieldName = 'F_IJA_CHGRATE'
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = []
          Title.Alignment = taCenter
          Title.Caption = #48320#44221#44552#47532
          Title.Font.Charset = HANGEUL_CHARSET
          Title.Font.Color = clWindowText
          Title.Font.Height = -12
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = []
          Width = 100
          Visible = True
        end
        item
          Color = clWhite
          Expanded = False
          FieldName = 'F_IJA_SEPRATE'
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = []
          Title.Alignment = taCenter
          Title.Caption = #51060#53448#44552#47532
          Title.Font.Charset = HANGEUL_CHARSET
          Title.Font.Color = clWindowText
          Title.Font.Height = -12
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = []
          Width = 119
          Visible = True
        end
        item
          Color = clWhite
          Expanded = False
          FieldName = 'F_IJA_CTRLMON'
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = []
          Title.Alignment = taCenter
          Title.Caption = #51312#51221#51060#51088#44552#50529'($)'
          Title.Font.Charset = HANGEUL_CHARSET
          Title.Font.Color = clWindowText
          Title.Font.Height = -12
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = []
          Width = 121
          Visible = True
        end
        item
          Color = clWhite
          Expanded = False
          FieldName = 'F_IJA_CALMONY'
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = []
          Title.Alignment = taCenter
          Title.Caption = #51221#49328#44552#50529'('#65510')'
          Title.Font.Charset = HANGEUL_CHARSET
          Title.Font.Color = clWindowText
          Title.Font.Height = -12
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = []
          Width = 137
          Visible = True
        end>
    end
    object Panel12: TPanel
      Left = 159
      Top = 22
      Width = 181
      Height = 17
      Caption = #45225#51077#44592#44036
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 0
    end
    object Panel15: TPanel
      Left = 2
      Top = 57
      Width = 35
      Height = 19
      Caption = #54633#44228
      Color = 56026
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 1
    end
    object Pnl_F_PRINCP: TPanel
      Left = 37
      Top = 57
      Width = 123
      Height = 19
      Alignment = taRightJustify
      Color = 56026
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 2
    end
    object Panel17: TPanel
      Left = 160
      Top = 57
      Width = 180
      Height = 19
      Alignment = taRightJustify
      Color = 56026
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 4
    end
    object Pnl_F_Days: TPanel
      Left = 340
      Top = 57
      Width = 30
      Height = 19
      Alignment = taRightJustify
      Color = 56026
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 5
    end
    object Pnl_F_StdRate: TPanel
      Left = 370
      Top = 57
      Width = 102
      Height = 19
      Alignment = taRightJustify
      Color = 56026
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 6
    end
    object Pnl_F_ChgRate: TPanel
      Left = 472
      Top = 57
      Width = 101
      Height = 19
      Alignment = taRightJustify
      Color = 56026
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 7
    end
    object Pnl_F_SepRate: TPanel
      Left = 573
      Top = 57
      Width = 119
      Height = 19
      Alignment = taRightJustify
      Color = 56026
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 8
    end
    object Pnl_F_CtrlMony: TPanel
      Left = 692
      Top = 57
      Width = 120
      Height = 19
      Alignment = taRightJustify
      Color = 56026
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 9
    end
    object Pnl_F_CalMony: TPanel
      Left = 812
      Top = 57
      Width = 154
      Height = 19
      Alignment = taRightJustify
      Color = 56026
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 10
    end
  end
  object Panel5: TPanel
    Left = 0
    Top = 293
    Width = 968
    Height = 87
    Align = alTop
    TabOrder = 4
    object Label4: TLabel
      Left = 401
      Top = 3
      Width = 171
      Height = 16
      Alignment = taCenter
      Caption = #47532#49828#51221#49328#45236#50669'('#51204#54924#52264')'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlue
      Font.Height = -16
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label5: TLabel
      Left = 5
      Top = 14
      Width = 60
      Height = 13
      Alignment = taCenter
      Caption = #50896#54868#51060#51088
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clRed
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label9: TLabel
      Left = 72
      Top = 15
      Width = 211
      Height = 12
      Alignment = taCenter
      Caption = '('#48120#49345#54872#50896#44552#215#51060#53448#44552#47532')'#215#51068#49688'/365'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clTeal
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label13: TLabel
      Left = 892
      Top = 14
      Width = 66
      Height = 12
      Alignment = taCenter
      Caption = '('#45800#50948':'#50896',$)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Bevel5: TBevel
      Left = 1
      Top = 67
      Width = 966
      Height = 19
      Align = alBottom
    end
    object DBGrid1: TDBGrid
      Left = 1
      Top = 29
      Width = 966
      Height = 38
      Align = alBottom
      DataSource = ds1
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      Options = [dgEditing, dgTitles, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
      ParentFont = False
      TabOrder = 2
      TitleFont.Charset = HANGEUL_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -13
      TitleFont.Name = #44404#47548#52404
      TitleFont.Style = []
      OnColExit = DBGrid1ColExit
      OnKeyPress = DBGrid1KeyPress
      Columns = <
        item
          Color = 14342874
          Expanded = False
          FieldName = 'CaRPY_CNT'
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = []
          Title.Alignment = taCenter
          Title.Caption = #54924#52264
          Title.Font.Charset = HANGEUL_CHARSET
          Title.Font.Color = clWindowText
          Title.Font.Height = -12
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = []
          Width = 34
          Visible = True
        end
        item
          Color = 14342874
          Expanded = False
          FieldName = 'CaRPY_PRINCP'
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = []
          Title.Alignment = taCenter
          Title.Caption = #48120#49345#54872#50896#44552'('#65510')'
          Title.Font.Charset = HANGEUL_CHARSET
          Title.Font.Color = clWindowText
          Title.Font.Height = -12
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = []
          Width = 120
          Visible = True
        end
        item
          Color = clWhite
          Expanded = False
          FieldName = 'IJA_SDTE'
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = []
          Title.Alignment = taCenter
          Title.Font.Charset = HANGEUL_CHARSET
          Title.Font.Color = clWindowText
          Title.Font.Height = -12
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = []
          Width = 90
          Visible = True
        end
        item
          Color = clWhite
          Expanded = False
          FieldName = 'IJA_EDTE'
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = []
          Title.Alignment = taCenter
          Title.Font.Charset = HANGEUL_CHARSET
          Title.Font.Color = clWindowText
          Title.Font.Height = -12
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = []
          Width = 90
          Visible = True
        end
        item
          Color = 14342874
          Expanded = False
          FieldName = 'CaDAYS'
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = []
          Title.Alignment = taCenter
          Title.Font.Charset = HANGEUL_CHARSET
          Title.Font.Color = clWindowText
          Title.Font.Height = -12
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = []
          Width = 28
          Visible = True
        end
        item
          Color = clWhite
          Expanded = False
          FieldName = 'IJA_BEGRATE'
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = []
          Title.Alignment = taCenter
          Title.Caption = #45817#52488#44552#47532
          Title.Font.Charset = HANGEUL_CHARSET
          Title.Font.Color = clWindowText
          Title.Font.Height = -12
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = []
          Width = 100
          Visible = True
        end
        item
          Color = clWhite
          Expanded = False
          FieldName = 'IJA_CHGRATE'
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = []
          Title.Alignment = taCenter
          Title.Caption = #48320#44221#44552#47532
          Title.Font.Charset = HANGEUL_CHARSET
          Title.Font.Color = clWindowText
          Title.Font.Height = -12
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = []
          Width = 100
          Visible = True
        end
        item
          Color = clWhite
          Expanded = False
          FieldName = 'IJA_SEPRATE'
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = []
          Title.Alignment = taCenter
          Title.Caption = #51060#53448#44552#47532
          Title.Font.Charset = HANGEUL_CHARSET
          Title.Font.Color = clWindowText
          Title.Font.Height = -12
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = []
          Width = 120
          Visible = True
        end
        item
          Color = clWhite
          Expanded = False
          FieldName = 'IJA_CALMONY'
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = []
          Title.Alignment = taCenter
          Title.Caption = #51221#49328#44552#50529
          Title.Font.Charset = HANGEUL_CHARSET
          Title.Font.Color = clWindowText
          Title.Font.Height = -12
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = []
          Width = 120
          Visible = True
        end
        item
          Color = clWhite
          Expanded = False
          FieldName = 'REMK1'
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = []
          Title.Alignment = taCenter
          Title.Caption = #48708'    '#44256
          Title.Font.Charset = HANGEUL_CHARSET
          Title.Font.Color = clWindowText
          Title.Font.Height = -12
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = []
          Width = 137
          Visible = True
        end>
    end
    object Panel11: TPanel
      Left = 159
      Top = 31
      Width = 181
      Height = 16
      Caption = #45225#51077#44592#44036
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 0
    end
    object Panel27: TPanel
      Left = 2
      Top = 68
      Width = 35
      Height = 19
      Caption = #54633#44228
      Color = 56026
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 1
    end
    object Pnl_RPY_PRINCP: TPanel
      Left = 37
      Top = 68
      Width = 123
      Height = 19
      Alignment = taRightJustify
      Color = 56026
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 3
    end
    object Panel34: TPanel
      Left = 160
      Top = 68
      Width = 180
      Height = 19
      Alignment = taRightJustify
      Color = 56026
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 4
    end
    object Pnl_Days: TPanel
      Left = 340
      Top = 68
      Width = 30
      Height = 19
      Alignment = taRightJustify
      Color = 56026
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 5
    end
    object Pnl_BegRate: TPanel
      Left = 370
      Top = 68
      Width = 102
      Height = 19
      Alignment = taRightJustify
      Color = 56026
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 6
    end
    object Pnl_ChgRate: TPanel
      Left = 472
      Top = 68
      Width = 101
      Height = 19
      Alignment = taRightJustify
      Color = 56026
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 7
    end
    object Pnl_SepRate: TPanel
      Left = 573
      Top = 68
      Width = 119
      Height = 19
      Alignment = taRightJustify
      Color = 56026
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 8
    end
    object Pnl_CalMony: TPanel
      Left = 692
      Top = 68
      Width = 120
      Height = 19
      Alignment = taRightJustify
      Color = 56026
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 9
    end
    object Panel40: TPanel
      Left = 812
      Top = 68
      Width = 154
      Height = 19
      Alignment = taRightJustify
      Color = 56026
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 10
    end
  end
  object Panel6: TPanel
    Left = 0
    Top = 456
    Width = 968
    Height = 100
    Align = alClient
    TabOrder = 5
    object Label7: TLabel
      Left = 80
      Top = 6
      Width = 250
      Height = 12
      Alignment = taCenter
      Caption = #45225#51077#47532#49828#47308#50896#44552'($)'#215'('#45225#48512#54872#50984'-'#51221#49328#54872#50984')'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clTeal
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label8: TLabel
      Left = 376
      Top = 7
      Width = 250
      Height = 12
      Alignment = taCenter
      Caption = #45225#51077#47532#49828#47308#51060#51088'($)'#215'('#45225#48512#54872#50984'-'#51221#49328#54872#50984')'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clTeal
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label11: TLabel
      Left = 5
      Top = 6
      Width = 60
      Height = 13
      Alignment = taCenter
      Caption = #50808#54868#50896#44552
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clRed
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label15: TLabel
      Left = 892
      Top = 8
      Width = 66
      Height = 12
      Alignment = taCenter
      Caption = '('#45800#50948':'#50896',$)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Bevel3: TBevel
      Left = 1
      Top = 1
      Width = 966
      Height = 23
      Align = alTop
    end
    object DBGrid2: TDBGrid
      Left = 1
      Top = 24
      Width = 966
      Height = 75
      Align = alClient
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      Options = [dgEditing, dgTitles, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
      ParentFont = False
      TabOrder = 0
      TitleFont.Charset = HANGEUL_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -13
      TitleFont.Name = #44404#47548#52404
      TitleFont.Style = []
      Columns = <
        item
          Color = 14342874
          Expanded = False
          Title.Alignment = taCenter
          Title.Caption = #54924#52264
          Title.Font.Charset = HANGEUL_CHARSET
          Title.Font.Color = clWindowText
          Title.Font.Height = -12
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = []
          Width = 32
          Visible = True
        end
        item
          Color = 14342874
          Expanded = False
          Title.Alignment = taCenter
          Title.Caption = #45225#51077#47532#49828#47308'($)'
          Title.Font.Charset = HANGEUL_CHARSET
          Title.Font.Color = clWindowText
          Title.Font.Height = -12
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = []
          Width = 213
          Visible = True
        end
        item
          Expanded = False
          Title.Alignment = taCenter
          Title.Caption = #45225#51077#51068
          Title.Font.Charset = HANGEUL_CHARSET
          Title.Font.Color = clWindowText
          Title.Font.Height = -12
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = []
          Width = 120
          Visible = True
        end
        item
          Color = 14342874
          Expanded = False
          Title.Alignment = taCenter
          Title.Caption = #45225#48512#54872#50984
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
          Title.Alignment = taCenter
          Title.Caption = #51221#49328#54872#50984
          Title.Font.Charset = HANGEUL_CHARSET
          Title.Font.Color = clWindowText
          Title.Font.Height = -12
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = []
          Width = 100
          Visible = True
        end
        item
          Color = 14342874
          Expanded = False
          Title.Alignment = taCenter
          Title.Caption = #54872#50984#52264'($)'
          Title.Font.Charset = HANGEUL_CHARSET
          Title.Font.Color = clWindowText
          Title.Font.Height = -12
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = []
          Width = 119
          Visible = True
        end
        item
          Expanded = False
          Title.Alignment = taCenter
          Title.Caption = #51221#49328#44552#50529'('#65510')'
          Title.Font.Charset = HANGEUL_CHARSET
          Title.Font.Color = clWindowText
          Title.Font.Height = -12
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = []
          Width = 119
          Visible = True
        end
        item
          Expanded = False
          Title.Alignment = taCenter
          Title.Caption = #48708'    '#44256
          Title.Font.Charset = HANGEUL_CHARSET
          Title.Font.Color = clWindowText
          Title.Font.Height = -12
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = []
          Width = 150
          Visible = True
        end>
    end
    object DBEdit1: TDBEdit
      Left = 1
      Top = 41
      Width = 34
      Height = 39
      AutoSize = False
      Color = 14342874
      DataField = 'BEF_RPY_CNT'
      DataSource = dsCnt
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      TabOrder = 1
    end
    object Panel13: TPanel
      Left = 35
      Top = 43
      Width = 86
      Height = 17
      Caption = #50896'     '#44552
      TabOrder = 2
    end
    object Panel14: TPanel
      Left = 35
      Top = 60
      Width = 86
      Height = 19
      Caption = #51060'     '#51088
      TabOrder = 3
    end
    object DBEdit2: TDBEdit
      Left = 120
      Top = 41
      Width = 130
      Height = 20
      AutoSize = False
      Color = 14342874
      DataField = 'BEF_F_PRINCP'
      DataSource = dsCnt
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      TabOrder = 14
    end
    object DBEdit3: TDBEdit
      Left = 120
      Top = 59
      Width = 130
      Height = 20
      AutoSize = False
      Color = 14342874
      DataField = 'BEF_F_IJA'
      DataSource = dsCnt
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      TabOrder = 15
    end
    object DBEdit4: TDBEdit
      Left = 248
      Top = 41
      Width = 122
      Height = 20
      AutoSize = False
      Color = clWhite
      DataField = 'F_PAYDTE1'
      DataSource = ds1
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      TabOrder = 4
      OnExit = DBEdit4Exit
      OnKeyPress = EnterKeyPress
    end
    object DBEdit5: TDBEdit
      Left = 248
      Top = 59
      Width = 122
      Height = 20
      AutoSize = False
      Color = clWhite
      DataField = 'F_PAYDTE2'
      DataSource = ds1
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      TabOrder = 9
      OnExit = DBEdit5Exit
      OnKeyPress = EnterKeyPress
    end
    object DBEdit6: TDBEdit
      Left = 369
      Top = 41
      Width = 102
      Height = 20
      AutoSize = False
      DataField = 'F_PAYRATE1'
      DataSource = ds1
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      TabOrder = 5
      OnKeyPress = EnterKeyPress
    end
    object DBEdit7: TDBEdit
      Left = 369
      Top = 59
      Width = 102
      Height = 20
      AutoSize = False
      DataField = 'F_PAYRATE2'
      DataSource = ds1
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      TabOrder = 10
      OnKeyPress = EnterKeyPress
    end
    object DBEdit8: TDBEdit
      Left = 470
      Top = 41
      Width = 102
      Height = 20
      AutoSize = False
      Color = clWhite
      DataField = 'F_CALRATE1'
      DataSource = ds1
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      TabOrder = 6
      OnKeyPress = EnterKeyPress
    end
    object DBEdit9: TDBEdit
      Left = 470
      Top = 59
      Width = 102
      Height = 20
      AutoSize = False
      Color = clWhite
      DataField = 'F_CALRATE2'
      DataSource = ds1
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      TabOrder = 11
      OnKeyPress = EnterKeyPress
    end
    object DBEdit10: TDBEdit
      Left = 571
      Top = 41
      Width = 120
      Height = 20
      AutoSize = False
      Color = 14342874
      DataField = 'CaDEF_RATE'
      DataSource = ds1
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      TabOrder = 16
    end
    object DBEdit11: TDBEdit
      Left = 571
      Top = 59
      Width = 120
      Height = 20
      AutoSize = False
      Color = 14342874
      DataField = 'CaDEF_RATE1'
      DataSource = ds1
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      TabOrder = 17
    end
    object DBEdit12: TDBEdit
      Left = 691
      Top = 41
      Width = 121
      Height = 20
      AutoSize = False
      Color = clWhite
      DataField = 'F_CALMONY1'
      DataSource = ds1
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      TabOrder = 7
      OnKeyPress = EnterKeyPress
    end
    object DBEdit13: TDBEdit
      Left = 691
      Top = 59
      Width = 121
      Height = 20
      AutoSize = False
      Color = clWhite
      DataField = 'F_CALMONY2'
      DataSource = ds1
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      TabOrder = 12
      OnKeyPress = EnterKeyPress
    end
    object DBEdit14: TDBEdit
      Left = 811
      Top = 41
      Width = 155
      Height = 20
      AutoSize = False
      Color = clWhite
      DataField = 'REMK2'
      DataSource = ds1
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      TabOrder = 8
      OnKeyPress = EnterKeyPress
    end
    object DBEdit15: TDBEdit
      Left = 811
      Top = 59
      Width = 155
      Height = 20
      AutoSize = False
      Color = clWhite
      DataField = 'REMK3'
      DataSource = ds1
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      TabOrder = 13
      OnKeyPress = EnterKeyPress
    end
    object Panel24: TPanel
      Left = 2
      Top = 79
      Width = 120
      Height = 19
      Caption = #54633'         '#44228
      Color = 56026
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 18
    end
    object Pnl_Sum: TPanel
      Left = 122
      Top = 79
      Width = 127
      Height = 19
      Alignment = taRightJustify
      Color = 56026
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 19
    end
    object Pnl_Rate: TPanel
      Left = 369
      Top = 79
      Width = 102
      Height = 19
      Alignment = taRightJustify
      Color = 56026
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 20
    end
    object Pnl_CalRate: TPanel
      Left = 471
      Top = 79
      Width = 101
      Height = 19
      Alignment = taRightJustify
      Color = 56026
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 21
    end
    object Pnl_BetRate: TPanel
      Left = 572
      Top = 79
      Width = 120
      Height = 19
      Alignment = taRightJustify
      Color = 56026
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 22
    end
    object Pnl_CalSum: TPanel
      Left = 692
      Top = 79
      Width = 120
      Height = 19
      Alignment = taRightJustify
      Color = 56026
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 23
    end
    object Panel32: TPanel
      Left = 812
      Top = 79
      Width = 154
      Height = 19
      Alignment = taRightJustify
      Color = 56026
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 24
    end
    object Panel25: TPanel
      Left = 249
      Top = 79
      Width = 120
      Height = 19
      Alignment = taRightJustify
      Color = 56026
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 25
    end
  end
  object ds1: TDataSource
    DataSet = CDSet1
    OnDataChange = ds1DataChange
    Left = 61
    Top = 71
  end
  object dsMgtNo: TDataSource
    DataSet = CDMgtNo
    Left = 58
    Top = 121
  end
  object dsCnt: TDataSource
    DataSet = CDSetCnt
    Left = 56
    Top = 166
  end
  object DsSum: TDataSource
    DataSet = CDSetSum
    Left = 135
    Top = 86
  end
  object DSRate: TDataSource
    DataSet = CDSetRate
    Left = 266
    Top = 83
  end
  object CDSet1: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    AfterEdit = CDSet1AfterEdit
    BeforePost = CDSet1BeforePost
    OnCalcFields = CDSet1CalcFields
    OnNewRecord = CDSet1NewRecord
    Parameters = <>
    SQL.Strings = (
      ' select b.REGDTE            REGDTE,'
      '        b.SLP_ACT_CD        SLP_ACT_CD,'
      '        ISNULL(b.SEQNO,'#39'000'#39')  SEQNO,'
      '        b.HOSPI             HOSPI,'
      '        a.CONTACT_NO        CONTACT_NO,'
      '        a.RPY_CNT           RPY_CNT,'
      '        a.FIS_DTE           FIS_DTE,'
      '        a.SEQ               SEQ,'
      '        a.SLP_NO            SLP_NO,'
      '        a.BNK_CD            BNK_CD,'
      '        a.COST_UNT          COST_UNT,'
      '        a.ACC_RATE          ACC_RATE,'
      '        a.APL_RATE          APL_RATE,'
      '        a.IJA_SDTE          IJA_SDTE,'
      '        a.IJA_EDTE          IJA_EDTE,'
      '        a.IJA_BEGRATE       IJA_BEGRATE,'
      '        a.IJA_CHGRATE       IJA_CHGRATE,'
      '        a.IJA_SEPRATE       IJA_SEPRATE,'
      '        a.IJA_CALMONY       IJA_CALMONY,'
      '        a.REMK1             REMK1,'
      '        a.F_IJA_SDTE        F_IJA_SDTE,'
      '        a.F_IJA_EDTE        F_IJA_EDTE,'
      '        a.F_IJA_STDRATE     F_IJA_STDRATE,'
      '        a.F_IJA_CHGRATE     F_IJA_CHGRATE,'
      '        a.F_IJA_SEPRATE     F_IJA_SEPRATE,'
      '        a.F_IJA_CTRLMON     F_IJA_CTRLMON,'
      '        a.F_IJA_CALMONY     F_IJA_CALMONY,'
      '        a.F_PAYDTE1         F_PAYDTE1,'
      '        a.F_CALRATE1        F_CALRATE1,'
      '        a.F_CALMONY1        F_CALMONY1,'
      '        a.REMK2             REMK2,'
      '        a.F_PAYDTE2         F_PAYDTE2,'
      '        a.F_CALRATE2        F_CALRATE2,'
      '        a.F_CALMONY2        F_CALMONY2,'
      '        a.REMK3             REMK3,'
      '        a.REG_USR           REG_USR,'
      '        '#39' '#39'                         FLAG,'
      '        a.NOPAY_IJA        NOPAY_IJA,'
      '        a.F_PAYRATE1     F_PAYRATE1,'
      '        a.F_PAYRATE2     F_PAYRATE2'
      '   from GCLEADEM a, GCPSLPFT b'
      '  where a.CONTACT_NO LIKE '#39'%'#39
      '    and a.COST_UNT   LIKE '#39'%'#39
      '    and a.FIS_DTE    LIKE '#39'%'#39
      '    and a.SLP_NO     = b.REGDTE + '#39'2'#39' + b.SEQNO'
      '    and a.FIS_DTE    = b.FIS_DTE'
      '    and b.SLP_CD     = '#39'2'#39
      '    and b.ROWNO      = 1'
      '  order by a.SEQ')
    Left = 19
    Top = 79
    object CDSet1LuSLP_ACT_CD: TStringField
      DisplayLabel = #52376#47532#45800#44228
      DisplayWidth = 8
      FieldKind = fkLookup
      FieldName = 'LuSLP_ACT_CD'
      LookupDataSet = GCCmnDMS.CDSet04
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'SLP_ACT_CD'
      LookupCache = True
      Lookup = True
    end
    object CDSet1CaF_PRINCP: TFloatField
      DisplayLabel = #51204#54924#52264#50808#54868#50896#44552
      FieldKind = fkCalculated
      FieldName = 'CaF_PRINCP'
      DisplayFormat = '#,##0'
      EditFormat = '0'
      Calculated = True
    end
    object CDSet1CaPRINCP: TFloatField
      DisplayLabel = #51204#54924#52264#50896#44552
      FieldKind = fkCalculated
      FieldName = 'CaPRINCP'
      DisplayFormat = '#,##0'
      EditFormat = '0'
      Calculated = True
    end
    object CDSet1CaRPY_F_PRINCP: TFloatField
      DisplayLabel = #51204#54924#52264#48120#49345#54872#50808#54868#50896#44552
      FieldKind = fkCalculated
      FieldName = 'CaRPY_F_PRINCP'
      DisplayFormat = '#,##0'
      EditFormat = '0'
      Calculated = True
    end
    object CDSet1CaRPY_PRINCP: TFloatField
      DisplayLabel = #51204#54924#52264#48120#49345#54872#50896#44552
      FieldKind = fkCalculated
      FieldName = 'CaRPY_PRINCP'
      DisplayFormat = '#,##0'
      EditFormat = '0'
      Calculated = True
    end
    object CDSet1CaDAYS: TIntegerField
      DisplayLabel = #51068#49688
      FieldKind = fkCalculated
      FieldName = 'CaDAYS'
      DisplayFormat = '#,##0'
      EditFormat = '0'
      Calculated = True
    end
    object CDSet1CaF_Days: TIntegerField
      DisplayLabel = #51068#49688
      FieldKind = fkCalculated
      FieldName = 'CaF_Days'
      DisplayFormat = '#,##0'
      EditFormat = '0'
      Calculated = True
    end
    object CDSet1CaCONV_MONY: TFloatField
      DisplayLabel = #50896#44552#50896#54868#54872#49328
      FieldKind = fkCalculated
      FieldName = 'CaCONV_MONY'
      DisplayFormat = '#,##0'
      EditFormat = '0'
      Calculated = True
    end
    object CDSet1CaCONV_IJA: TFloatField
      DisplayLabel = #51060#51088#50896#54868#54872#49328
      FieldKind = fkCalculated
      FieldName = 'CaCONV_IJA'
      DisplayFormat = '#,##0'
      EditFormat = '0'
      Calculated = True
    end
    object CDSet1CaCONV_MINUS: TFloatField
      DisplayLabel = #54872#52264#49552#50896#44552
      FieldKind = fkCalculated
      FieldName = 'CaCONV_MINUS'
      DisplayFormat = '#,##0'
      EditFormat = '0'
      Calculated = True
    end
    object CDSet1CaCONV_PLUS: TFloatField
      DisplayLabel = #54872#52264#51061#50896#44552
      FieldKind = fkCalculated
      FieldName = 'CaCONV_PLUS'
      DisplayFormat = '#,##0'
      EditFormat = '0'
      Calculated = True
    end
    object CDSet1CaCONV_MINUS_IJA: TFloatField
      DisplayLabel = #54872#52264#49552#51060#51088
      FieldKind = fkCalculated
      FieldName = 'CaCONV_MINUS_IJA'
      DisplayFormat = '#,##0'
      EditFormat = '0'
      Calculated = True
    end
    object CDSet1CaCONV_PLUS_IJA: TFloatField
      DisplayLabel = #54872#52264#51061#51060#51088
      FieldKind = fkCalculated
      FieldName = 'CaCONV_PLUS_IJA'
      DisplayFormat = '#,##0'
      EditFormat = '0'
      Calculated = True
    end
    object CDSet1CaSUBTOT: TFloatField
      DisplayLabel = #50896#44552#49548#44228
      FieldKind = fkCalculated
      FieldName = 'CaSUBTOT'
      DisplayFormat = '#,##0'
      EditFormat = '0'
      Calculated = True
    end
    object CDSet1CaSUBTOT_IJA: TFloatField
      DisplayLabel = #51060#51088#49548#44228
      FieldKind = fkCalculated
      FieldName = 'CaSUBTOT_IJA'
      DisplayFormat = '#,##0'
      EditFormat = '0'
      Calculated = True
    end
    object CDSet1CaCONV_SUM: TCurrencyField
      DisplayLabel = #50896#54868#54872#49328#54633#44228
      FieldKind = fkCalculated
      FieldName = 'CaCONV_SUM'
      DisplayFormat = '#,##0'
      EditFormat = '0'
      Calculated = True
    end
    object CDSet1CaCONV_PLUS_SUM: TCurrencyField
      DisplayLabel = #54872#52264#51061#54633#44228
      FieldKind = fkCalculated
      FieldName = 'CaCONV_PLUS_SUM'
      DisplayFormat = '#,##0'
      EditFormat = '0'
      Calculated = True
    end
    object CDSet1CaCONV_MINUS_SUM: TCurrencyField
      DisplayLabel = #54872#52264#49552#54633#44228
      FieldKind = fkCalculated
      FieldName = 'CaCONV_MINUS_SUM'
      DisplayFormat = '#,##0'
      EditFormat = '0'
      Calculated = True
    end
    object CDSet1CaSUB_SUM: TCurrencyField
      DisplayLabel = #49548#44228#54633#44228
      FieldKind = fkCalculated
      FieldName = 'CaSUB_SUM'
      DisplayFormat = '#,##0'
      EditFormat = '0'
      currency = False
      Calculated = True
    end
    object CDSet1CaCONV_PL_F_MONY: TFloatField
      DisplayLabel = #51221#49328#44552#50529#54872#52264#51061
      FieldKind = fkCalculated
      FieldName = 'CaCONV_PL_F_MONY'
      DisplayFormat = '#,##0'
      EditFormat = '0'
      Calculated = True
    end
    object CDSet1CaCONV_MI_F_MONY: TFloatField
      DisplayLabel = #51221#49328#44552#50529#54872#52264#49552
      FieldKind = fkCalculated
      FieldName = 'CaCONV_MI_F_MONY'
      DisplayFormat = '#,##0'
      EditFormat = '0'
      Calculated = True
    end
    object CDSet1CaCONV_F_SUM: TCurrencyField
      DisplayLabel = #51221#49328#44552#50529#54633#44228
      FieldKind = fkCalculated
      FieldName = 'CaCONV_F_SUM'
      DisplayFormat = '#,##0'
      EditFormat = '0'
      currency = False
      Calculated = True
    end
    object CDSet1CaCONV_PL_F_IJA: TFloatField
      DisplayLabel = #51221#49328#51060#51088#54872#52264#51061
      FieldKind = fkCalculated
      FieldName = 'CaCONV_PL_F_IJA'
      DisplayFormat = '#,##0'
      EditFormat = '0'
      Calculated = True
    end
    object CDSet1CaCONV_MI_F_IJA: TFloatField
      DisplayLabel = #51221#49328#51060#51088#54872#52264#49552
      FieldKind = fkCalculated
      FieldName = 'CaCONV_MI_F_IJA'
      DisplayFormat = '#,##0'
      EditFormat = '0'
      Calculated = True
    end
    object CDSet1CaCONV_PLUS_F_SUM: TFloatField
      DisplayLabel = #50808#54868#54872#52264#51061#54633#44228
      FieldKind = fkCalculated
      FieldName = 'CaCONV_PLUS_F_SUM'
      DisplayFormat = '#,##0'
      EditFormat = '0'
      Calculated = True
    end
    object CDSet1CaCONV_MINUS_F_SUM: TCurrencyField
      DisplayLabel = #50808#54868#54872#52264#49552#54633#44228
      FieldKind = fkCalculated
      FieldName = 'CaCONV_MINUS_F_SUM'
      DisplayFormat = '#,##0'
      EditFormat = '0'
      currency = False
      Calculated = True
    end
    object CDSet1CaSUM_MONY: TCurrencyField
      DisplayLabel = #50896#44552#54633#44228
      FieldKind = fkCalculated
      FieldName = 'CaSUM_MONY'
      DisplayFormat = '#,##0'
      EditFormat = '0'
      currency = False
      Calculated = True
    end
    object CDSet1CaSUM_IJA: TCurrencyField
      DisplayLabel = #51060#51088#54633#44228
      FieldKind = fkCalculated
      FieldName = 'CaSUM_IJA'
      DisplayFormat = '#,##0'
      EditFormat = '0'
      currency = False
      Calculated = True
    end
    object CDSet1CaSUM_TOTAL: TCurrencyField
      DisplayLabel = #52509#54633#44228
      FieldKind = fkCalculated
      FieldName = 'CaSUM_TOTAL'
      DisplayFormat = '#,##0'
      EditFormat = '0'
      currency = False
      Calculated = True
    end
    object CDSet1CaAPL_RATE: TFloatField
      FieldKind = fkCalculated
      FieldName = 'CaAPL_RATE'
      DisplayFormat = '#,##0.0'
      EditFormat = '0'
      Calculated = True
    end
    object CDSet1CaRPY_CNT: TIntegerField
      FieldKind = fkCalculated
      FieldName = 'CaRPY_CNT'
      EditFormat = '0'
      Calculated = True
    end
    object CDSet1CaDEF_RATE: TFloatField
      FieldKind = fkCalculated
      FieldName = 'CaDEF_RATE'
      DisplayFormat = '#,##0.0'
      EditFormat = '0'
      Calculated = True
    end
    object CDSet1CaDEF_RATE1: TFloatField
      FieldKind = fkCalculated
      FieldName = 'CaDEF_RATE1'
      DisplayFormat = '#,##0.0'
      EditFormat = '0'
      Calculated = True
    end
    object CDSet1REGDTE: TStringField
      FieldName = 'REGDTE'
      Size = 10
    end
    object CDSet1SLP_ACT_CD: TStringField
      FieldName = 'SLP_ACT_CD'
      Size = 2
    end
    object CDSet1SEQNO: TStringField
      FieldName = 'SEQNO'
      Size = 3
    end
    object CDSet1HOSPI: TStringField
      FieldName = 'HOSPI'
      Size = 1
    end
    object CDSet1CONTACT_NO: TStringField
      FieldName = 'CONTACT_NO'
      Size = 10
    end
    object CDSet1RPY_CNT: TIntegerField
      FieldName = 'RPY_CNT'
    end
    object CDSet1FIS_DTE: TStringField
      FieldName = 'FIS_DTE'
      Size = 8
    end
    object CDSet1SEQ: TIntegerField
      FieldName = 'SEQ'
    end
    object CDSet1SLP_NO: TStringField
      FieldName = 'SLP_NO'
      Size = 13
    end
    object CDSet1BNK_CD: TStringField
      FieldName = 'BNK_CD'
      Size = 2
    end
    object CDSet1COST_UNT: TStringField
      FieldName = 'COST_UNT'
      Size = 5
    end
    object CDSet1ACC_RATE: TBCDField
      FieldName = 'ACC_RATE'
      DisplayFormat = '#,##0.0'
      EditFormat = '0'
      Precision = 16
      Size = 2
    end
    object CDSet1APL_RATE: TBCDField
      FieldName = 'APL_RATE'
      DisplayFormat = '#,##0.0'
      EditFormat = '0'
      Precision = 16
      Size = 2
    end
    object CDSet1IJA_SDTE: TStringField
      FieldName = 'IJA_SDTE'
      EditMask = '9999-99-99;0;_'
      Size = 10
    end
    object CDSet1IJA_EDTE: TStringField
      FieldName = 'IJA_EDTE'
      EditMask = '9999-99-99;0;_'
      Size = 10
    end
    object CDSet1IJA_BEGRATE: TBCDField
      FieldName = 'IJA_BEGRATE'
      DisplayFormat = '#,##0.0'
      EditFormat = '0'
      Precision = 16
      Size = 2
    end
    object CDSet1IJA_CHGRATE: TBCDField
      FieldName = 'IJA_CHGRATE'
      DisplayFormat = '#,##0.0'
      EditFormat = '0'
      Precision = 16
      Size = 2
    end
    object CDSet1IJA_SEPRATE: TBCDField
      FieldName = 'IJA_SEPRATE'
      DisplayFormat = '#,##0.0'
      EditFormat = '0'
      Precision = 16
      Size = 2
    end
    object CDSet1IJA_CALMONY: TBCDField
      FieldName = 'IJA_CALMONY'
      DisplayFormat = '#,##0'
      EditFormat = '0'
      Precision = 16
      Size = 2
    end
    object CDSet1REMK1: TStringField
      FieldName = 'REMK1'
      Size = 50
    end
    object CDSet1F_IJA_SDTE: TStringField
      FieldName = 'F_IJA_SDTE'
      EditMask = '9999-99-99;0;_'
      Size = 10
    end
    object CDSet1F_IJA_EDTE: TStringField
      FieldName = 'F_IJA_EDTE'
      EditMask = '9999-99-99;0;_'
      Size = 10
    end
    object CDSet1F_IJA_STDRATE: TBCDField
      FieldName = 'F_IJA_STDRATE'
      DisplayFormat = '#,##0.0'
      EditFormat = '0'
      Precision = 16
      Size = 2
    end
    object CDSet1F_IJA_CHGRATE: TBCDField
      FieldName = 'F_IJA_CHGRATE'
      DisplayFormat = '#,##0.0'
      EditFormat = '0'
      Precision = 16
      Size = 2
    end
    object CDSet1F_IJA_SEPRATE: TBCDField
      FieldName = 'F_IJA_SEPRATE'
      DisplayFormat = '#,##0.0'
      EditFormat = '0'
      Precision = 16
      Size = 2
    end
    object CDSet1F_IJA_CTRLMON: TBCDField
      FieldName = 'F_IJA_CTRLMON'
      DisplayFormat = '#,##0'
      EditFormat = '0'
      Precision = 16
      Size = 2
    end
    object CDSet1F_IJA_CALMONY: TBCDField
      FieldName = 'F_IJA_CALMONY'
      DisplayFormat = '#,##0'
      EditFormat = '0'
      Precision = 16
      Size = 2
    end
    object CDSet1F_PAYDTE1: TStringField
      FieldName = 'F_PAYDTE1'
      EditMask = '9999-99-99;0;_'
      Size = 10
    end
    object CDSet1F_CALRATE1: TBCDField
      FieldName = 'F_CALRATE1'
      DisplayFormat = '#,##0.0'
      EditFormat = '0'
      Precision = 16
      Size = 2
    end
    object CDSet1F_CALMONY1: TBCDField
      FieldName = 'F_CALMONY1'
      DisplayFormat = '#,##0'
      EditFormat = '0'
      Precision = 16
      Size = 2
    end
    object CDSet1REMK2: TStringField
      FieldName = 'REMK2'
      Size = 50
    end
    object CDSet1F_PAYDTE2: TStringField
      FieldName = 'F_PAYDTE2'
      EditMask = '9999-99-99;0;_'
      Size = 10
    end
    object CDSet1F_CALRATE2: TBCDField
      FieldName = 'F_CALRATE2'
      DisplayFormat = '#,##0.0'
      EditFormat = '0'
      Precision = 16
      Size = 2
    end
    object CDSet1F_CALMONY2: TBCDField
      FieldName = 'F_CALMONY2'
      DisplayFormat = '#,##0'
      EditFormat = '0'
      Precision = 16
      Size = 2
    end
    object CDSet1REMK3: TStringField
      FieldName = 'REMK3'
      Size = 50
    end
    object CDSet1REG_USR: TStringField
      FieldName = 'REG_USR'
      Size = 5
    end
    object CDSet1FLAG: TStringField
      FieldName = 'FLAG'
      Size = 1
    end
    object CDSet1NOPAY_IJA: TBCDField
      FieldName = 'NOPAY_IJA'
      DisplayFormat = '#,##0'
      EditFormat = '0'
      Precision = 16
      Size = 2
    end
    object CDSet1F_PAYRATE1: TBCDField
      FieldName = 'F_PAYRATE1'
      DisplayFormat = '#,##0.0'
      EditFormat = '0'
      Precision = 16
      Size = 2
    end
    object CDSet1F_PAYRATE2: TBCDField
      FieldName = 'F_PAYRATE2'
      DisplayFormat = '#,##0.0'
      EditFormat = '0'
      Precision = 16
      Size = 2
    end
  end
  object CDMgtNo: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      ' select /* rule */'
      '            a.LEASE_MGTNO'#9#9#9'LEASE_MGTNO,'
      '    '#9'a.REG_USR'#9#9#9'     REG_USR,'
      ' '#9#9'a.REGDTE'#9#9#9'     REGDTE,'
      ' '#9#9'a.LEASE_CLS_CD'#9#9#9' LEASE_CLS_CD,'
      ' '#9#9'a.BNK_CD'#9#9#9'     BNK_CD,'
      #9#9'a.ACCNO'#9#9#9#9'     ACCNO,'
      #9#9'a.MGTNO'#9#9#9#9'     MGTNO,'
      ' '#9#9'a.LEDGER_NO'#9#9#9'     LEDGER_NO,'
      ' '#9#9'a.LEASE_NM'#9#9#9'     LEASE_NM,'
      ' '#9#9'a.ASSET_KND_CD'#9#9#9' ASSET_KND_CD,'
      ' '#9#9'a.FXASSET_MGTNO'#9#9#9' FXASSET_MGTNO,'
      ' '#9#9'a.SDTE'#9#9#9#9'     SDTE,'
      ' '#9#9'a.EDTE'#9#9#9#9'     EDTE,'
      ' '#9#9'ISNULL(a.RES_TERM,  0)'#9' RES_TERM,'
      ' '#9#9'ISNULL(a.RPY_TERM,  0)'#9' RPY_TERM,'
      ' '#9#9'a.RPY_PRD_CD'#9#9#9' RPY_PRD_CD,'
      ' '#9#9'ISNULL(a.T_RET_CNT, 0)'#9' T_RET_CNT,'
      ' '#9#9'a.CUR_CD'#9#9#9'     CUR_CD,'
      ' '#9#9'ISNULL(a.EXC_RAT,  0)'#9' EXC_RAT,'
      ' '#9#9'ISNULL(a.PRINCP,   0)'#9' PRINCP,'
      ' '#9#9'ISNULL(a.F_PRINCP, 0)'#9' F_PRINCP,'
      ' '#9#9'ISNULL(a.IJA_RAT,  0)'#9' IJA_RAT,'
      #9#9'a.BOR_GBN'#9#9#9'     BOR_GBN,'
      #9#9'a.HOSPI'#9#9#9#9'     HOSPI,'
      #9' '#9'ISNULL(a.IJA, 0)'#9'     IJA,'
      '        ISNULL(a.F_IJA,0)'#9#9' F_IJA,'
      #9#9'case ISNULL(b.COUNTS,0) WHEN 0 THEN '#39'N'#39' else '#39'Y'#39' END  FLAG,'
      '                         a.FRPY_DTE'
      ' '
      '   from'
      '  '#9'  ('
      '  '#9'    select MAX(LEASE_MGTNO)'#9#9' LEASE_MGTNO,'
      #9#9'  '#9'   ISNULL(COUNT(*),0)'#9' COUNTS'
      #9#9'  from GCLERPLT'
      #9#9' where LEASE_MGTNO = '#39'0'#39
      #9#9'   and (PRINCP > 0 or F_PRINCP > 0)'
      #9'  ) b, GCLEAMBT a'
      '  where a.LEASE_MGTNO LIKE  '#39'%'#39
      '')
    Left = 22
    Top = 127
    object CDMgtNoLEASE_MGTNO: TStringField
      FieldName = 'LEASE_MGTNO'
      Size = 8
    end
    object CDMgtNoREG_USR2: TStringField
      FieldName = 'REG_USR'
      Size = 5
    end
    object CDMgtNoREGDTE2: TStringField
      FieldName = 'REGDTE'
      Size = 10
    end
    object CDMgtNoLEASE_CLS_CD: TStringField
      FieldName = 'LEASE_CLS_CD'
      Size = 2
    end
    object CDMgtNoBNK_CD: TStringField
      FieldName = 'BNK_CD'
      Size = 2
    end
    object CDMgtNoACCNO: TStringField
      FieldName = 'ACCNO'
      Size = 22
    end
    object CDMgtNoMGTNO: TStringField
      FieldName = 'MGTNO'
      Size = 9
    end
    object CDMgtNoLEDGER_NO: TStringField
      FieldName = 'LEDGER_NO'
    end
    object CDMgtNoLEASE_NM: TStringField
      FieldName = 'LEASE_NM'
    end
    object CDMgtNoASSET_KND_CD: TStringField
      FieldName = 'ASSET_KND_CD'
      Size = 6
    end
    object CDMgtNoFXASSET_MGTNO: TStringField
      FieldName = 'FXASSET_MGTNO'
      Size = 8
    end
    object CDMgtNoSDTE: TStringField
      FieldName = 'SDTE'
      Size = 10
    end
    object CDMgtNoEDTE: TStringField
      FieldName = 'EDTE'
      Size = 10
    end
    object CDMgtNoRES_TERM: TIntegerField
      FieldName = 'RES_TERM'
    end
    object CDMgtNoRPY_TERM: TIntegerField
      FieldName = 'RPY_TERM'
    end
    object CDMgtNoRPY_PRD_CD: TStringField
      FieldName = 'RPY_PRD_CD'
      Size = 2
    end
    object CDMgtNoT_RET_CNT: TIntegerField
      FieldName = 'T_RET_CNT'
    end
    object CDMgtNoCUR_CD: TStringField
      FieldName = 'CUR_CD'
      Size = 2
    end
    object CDMgtNoEXC_RAT: TBCDField
      FieldName = 'EXC_RAT'
      Precision = 9
    end
    object CDMgtNoPRINCP: TBCDField
      FieldName = 'PRINCP'
      Precision = 16
      Size = 2
    end
    object CDMgtNoF_PRINCP: TBCDField
      FieldName = 'F_PRINCP'
      Precision = 16
      Size = 2
    end
    object CDMgtNoIJA_RAT: TBCDField
      FieldName = 'IJA_RAT'
      Precision = 7
    end
    object CDMgtNoBOR_GBN: TStringField
      FieldName = 'BOR_GBN'
      Size = 10
    end
    object CDMgtNoHOSPI: TStringField
      FieldName = 'HOSPI'
      Size = 1
    end
    object CDMgtNoIJA: TBCDField
      FieldName = 'IJA'
      Precision = 16
      Size = 2
    end
    object CDMgtNoF_IJA: TBCDField
      FieldName = 'F_IJA'
      Precision = 16
      Size = 2
    end
    object CDMgtNoFLAG: TStringField
      FieldName = 'FLAG'
      Size = 1
    end
    object CDMgtNoLuLEASE_CLS_CD: TStringField
      FieldKind = fkLookup
      FieldName = 'LuLEASE_CLS_CD'
      LookupDataSet = GCCmnDMS.CDSet16
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'LEASE_CLS_CD'
      LookupCache = True
      Lookup = True
    end
    object CDMgtNoLuBNK_CD: TStringField
      FieldKind = fkLookup
      FieldName = 'LuBNK_CD'
      LookupDataSet = GCCmnDMS.CDSet08
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'BNK_CD'
      LookupCache = True
      Size = 30
      Lookup = True
    end
    object CDMgtNoFRPY_DTE: TStringField
      FieldName = 'FRPY_DTE'
      Size = 10
    end
  end
  object CDSetSum: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    Parameters = <>
    Left = 159
    Top = 83
  end
  object CDSetRate: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      ' select DISTINCT APL_RATE'
      '      from GCLEADEM')
    Left = 239
    Top = 83
    object CDSetRateAPL_RATE: TBCDField
      FieldName = 'APL_RATE'
      Precision = 7
    end
  end
  object CDSetCnt: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    CursorType = ctStatic
    OnCalcFields = CDSetCntCalcFields
    Parameters = <>
    SQL.Strings = (
      'SELECT ISNULL(a.RPY_CNT, 1)          NOW_RPY_CNT,'
      
        '       ABS(DATEDIFF(day, CONVERT(DATE, b.PY_DTE), CONVERT(DATE, ' +
        'a.PY_DTE))-1) DAYS,'
      '       ISNULL(a.PRINCP, 0)           NOW_PRINCP,'
      '       ISNULL(a.F_PRINCP, 0)         NOW_F_PRINCP,'
      '       ISNULL(a.IJA,0)               NOW_IJA,'
      '       ISNULL(a.F_IJA,0)             NOW_F_IJA,'
      '       ISNULL(a.RPY_PRINCP,0)        NOW_RPY_PRINCP,'
      '       ISNULL(a.RPY_F_PRINCP,0)      NOW_RPY_F_PRINCP,'
      '       ISNULL(a.RPY_IJA,0)           NOW_RPY_IJA,'
      '       ISNULL(a.RPY_F_IJA,0)         NOW_RPY_F_IJA,'
      '       ISNULL(b.RPY_CNT, 1)          BEF_RPY_CNT,'
      '       ISNULL(b.PY_DTE, '#39'19960725'#39')  ST_DTE,'
      
        '       CONVERT(VARCHAR(8), DATEADD(DD, -1, CONVERT(DATE, a.PY_DT' +
        'E)), 112)     ED_DTE,'
      '       ISNULL(b.PRINCP, 0)           BEF_PRINCP,'
      '       ISNULL(b.F_PRINCP, 0)         BEF_F_PRINCP,'
      '       ISNULL(b.IJA,0)               BEF_IJA,'
      '       ISNULL(b.F_IJA,0)             BEF_F_IJA,'
      '       ISNULL(b.RPY_PRINCP,0)        BEF_RPY_PRINCP,'
      '       ISNULL(b.RPY_F_PRINCP,0)      BEF_RPY_F_PRINCP,'
      '       ISNULL(b.RPY_IJA,0)           BEF_RPY_IJA,'
      '       ISNULL(b.RPY_F_IJA,0)         BEF_RPY_F_IJA,'
      '       ISNULL(c.IJA_RAT,0)           IJA_RAT'
      '  from'
      '       ('
      '         select distinct'
      '                LEASE_MGTNO,'
      '                RPY_CNT,'
      '                PY_DTE,'
      '                ISNULL(PRINCP, 0)      PRINCP,'
      '                ISNULL(F_PRINCP, 0)    F_PRINCP,'
      '                ISNULL(IJA,0)          IJA,'
      '                ISNULL(F_IJA,0)        F_IJA,'
      '                ISNULL(RPY_PRINCP,0)   RPY_PRINCP,'
      '                ISNULL(RPY_F_PRINCP,0) RPY_F_PRINCP,'
      '                ISNULL(RPY_IJA,0)      RPY_IJA,'
      '                ISNULL(RPY_F_IJA,0)    RPY_F_IJA'
      '           from GCLERPLT'
      
        '          where ABS(DATEDIFF(day, CONVERT(DATE, PY_DTE), CONVERT' +
        '(DATE, '#39'19990101'#39'))) ='
      
        '                           ( SELECT distinct MIN(ABS(DATEDIFF(da' +
        'y, CONVERT(DATE, PY_DTE), CONVERT(DATE, '#39'19990101'#39'))))'
      '                               from GCLERPLT )'
      '            and LEASE_MGTNO = '#39'0'#39
      '       ) a,'
      '       ('
      '         select distinct'
      '                LEASE_MGTNO,'
      '                RPY_CNT,'
      '                PY_DTE,'
      '                ISNULL(PRINCP, 0)      PRINCP,'
      '                ISNULL(F_PRINCP, 0)    F_PRINCP,'
      '                ISNULL(IJA,0)      IJA,'
      '                ISNULL(F_IJA,0)        F_IJA,'
      '                ISNULL(RPY_PRINCP,0)   RPY_PRINCP,'
      '                ISNULL(RPY_F_PRINCP,0)     RPY_F_PRINCP,'
      '                ISNULL(RPY_IJA,0)      RPY_IJA,'
      '                ISNULL(RPY_F_IJA,0)    RPY_F_IJA'
      '           from GCLERPLT'
      '          where RPY_CNT = ( select distinct RPY_CNT - 1'
      '                              from GCLERPLT'
      
        '                             where ABS(DATEDIFF(day, CONVERT(DAT' +
        'E, PY_DTE), CONVERT(DATE, '#39'19990101'#39'))) ='
      
        '                                       ( SELECT distinct MIN(ABS' +
        '(DATEDIFF(day, CONVERT(DATE, PY_DTE), CONVERT(DATE,'#39'19990101'#39')))' +
        ')'
      '                                           from GCLERPLT )'
      '                               and LEASE_MGTNO = '#39'0'#39
      '                      )'
      '       ) b,'
      '       ('
      '         select LEASE_MGTNO,'
      '                ISNULL(IJA_RAT, 0)  IJA_RAT'
      '           from GCINTIJA'
      '          where LEASE_MGTNO = '#39'0'#39
      
        '            and UPDT_DTE    = (select MAX(UPDT_DTE) from GCINTIJ' +
        'A)'
      '       ) c'
      '  where a.LEASE_MGTNO *= b.LEASE_MGTNO'
      '    and a.LEASE_MGTNO *= c.LEASE_MGTNO')
    Left = 21
    Top = 173
    object CDSetCntDAYS: TIntegerField
      FieldName = 'DAYS'
    end
    object CDSetCntNOW_PRINCP: TBCDField
      FieldName = 'NOW_PRINCP'
      Precision = 16
      Size = 2
    end
    object CDSetCntNOW_F_PRINCP: TBCDField
      FieldName = 'NOW_F_PRINCP'
      Precision = 16
      Size = 2
    end
    object CDSetCntNOW_IJA: TBCDField
      FieldName = 'NOW_IJA'
      Precision = 16
      Size = 2
    end
    object CDSetCntNOW_F_IJA: TBCDField
      FieldName = 'NOW_F_IJA'
      Precision = 16
      Size = 2
    end
    object CDSetCntNOW_RPY_PRINCP: TBCDField
      FieldName = 'NOW_RPY_PRINCP'
      Precision = 16
      Size = 2
    end
    object CDSetCntNOW_RPY_F_PRINCP: TBCDField
      FieldName = 'NOW_RPY_F_PRINCP'
      Precision = 16
      Size = 2
    end
    object CDSetCntNOW_RPY_IJA: TBCDField
      FieldName = 'NOW_RPY_IJA'
      Precision = 16
      Size = 2
    end
    object CDSetCntNOW_RPY_F_IJA: TBCDField
      FieldName = 'NOW_RPY_F_IJA'
      Precision = 16
      Size = 2
    end
    object CDSetCntST_DTE: TStringField
      FieldName = 'ST_DTE'
      Size = 10
    end
    object CDSetCntED_DTE: TStringField
      FieldName = 'ED_DTE'
      Size = 8
    end
    object CDSetCntBEF_PRINCP: TBCDField
      FieldName = 'BEF_PRINCP'
      Precision = 16
      Size = 2
    end
    object CDSetCntBEF_F_PRINCP: TBCDField
      FieldName = 'BEF_F_PRINCP'
      Precision = 16
      Size = 2
    end
    object CDSetCntBEF_IJA: TBCDField
      FieldName = 'BEF_IJA'
      Precision = 16
      Size = 2
    end
    object CDSetCntBEF_F_IJA: TBCDField
      FieldName = 'BEF_F_IJA'
      Precision = 16
      Size = 2
    end
    object CDSetCntBEF_RPY_PRINCP: TBCDField
      FieldName = 'BEF_RPY_PRINCP'
      Precision = 16
      Size = 2
    end
    object CDSetCntBEF_RPY_F_PRINCP: TBCDField
      FieldName = 'BEF_RPY_F_PRINCP'
      Precision = 16
      Size = 2
    end
    object CDSetCntBEF_RPY_IJA: TBCDField
      FieldName = 'BEF_RPY_IJA'
      Precision = 16
      Size = 2
    end
    object CDSetCntIJA_RAT: TBCDField
      FieldName = 'IJA_RAT'
      Precision = 7
    end
    object CDSetCntBEF_RPY_F_IJA: TBCDField
      FieldName = 'BEF_RPY_F_IJA'
      Precision = 16
      Size = 2
    end
    object CDSetCntCaNOW_SUM: TFloatField
      FieldKind = fkCalculated
      FieldName = 'CaNOW_SUM'
      Calculated = True
    end
    object CDSetCntCaNOW_F_SUM: TFloatField
      FieldKind = fkCalculated
      FieldName = 'CaNOW_F_SUM'
      Calculated = True
    end
    object CDSetCntNOW_RPY_CNT: TBCDField
      FieldName = 'NOW_RPY_CNT'
      Precision = 5
      Size = 1
    end
    object CDSetCntBEF_RPY_CNT: TBCDField
      FieldName = 'BEF_RPY_CNT'
      Precision = 5
      Size = 1
    end
  end
end
