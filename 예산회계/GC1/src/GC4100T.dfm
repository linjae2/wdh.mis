object GC4100S: TGC4100S
  Left = 184
  Top = 149
  BorderStyle = bsSingle
  Caption = 'GC4100S  '#49464#44552#44228#49328#49436#46321#47197
  ClientHeight = 677
  ClientWidth = 1037
  Color = clBtnFace
  Font.Charset = HANGEUL_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = #44404#47548#52404
  Font.Style = []
  FormStyle = fsMDIChild
  OldCreateOrder = True
  Position = poScreenCenter
  Visible = True
  OnClose = FormClose
  OnCloseQuery = FormCloseQuery
  OnCreate = FormCreate
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 12
  object Panel2: TPanel
    Left = 0
    Top = 73
    Width = 1037
    Height = 524
    Align = alClient
    TabOrder = 0
    object DBGrid1: TDBGrid
      Left = 1
      Top = 1
      Width = 1035
      Height = 522
      Align = alClient
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      Options = [dgEditing, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit, dgMultiSelect]
      TabOrder = 0
      TitleFont.Charset = HANGEUL_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -12
      TitleFont.Name = #44404#47548#52404
      TitleFont.Style = []
      OnColExit = DBGrid1ColExit
      OnKeyPress = EnterKeyPress
      Columns = <
        item
          Color = 14342874
          Expanded = False
          FieldName = 'SEQNO'
          ReadOnly = True
          Title.Alignment = taCenter
          Title.Caption = #48264#54840
          Width = 32
          Visible = True
        end
        item
          Alignment = taCenter
          Expanded = False
          FieldName = 'MTR_CLS_CD'
          Title.Alignment = taCenter
          Title.Caption = #44396#48516#53076#46300
          Width = 56
          Visible = True
        end
        item
          Alignment = taCenter
          Expanded = False
          FieldName = 'LuMTR_CLS_CD'
          Title.Alignment = taCenter
          Title.Caption = #51088#47308#44396#48516#47749
          Visible = True
        end
        item
          Alignment = taCenter
          Expanded = False
          FieldName = 'VENDOR_CD'
          Title.Alignment = taCenter
          Title.Caption = #49324#50629#51088#46321#47197#48264#54840'('#44060#51064#51452#48124#48264#54840')'
          Width = 173
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'LuVENDOR_CD'
          Title.Alignment = taCenter
          Width = 156
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'ACCT_CD'
          Title.Alignment = taCenter
          Title.Caption = #44228#51221
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'LuACCT_CD'
          Title.Alignment = taCenter
          Title.Caption = #44228#51221#47749
          Width = 103
          Visible = True
        end
        item
          Alignment = taCenter
          Expanded = False
          FieldName = 'ISSUE_DTE'
          Title.Alignment = taCenter
          Title.Caption = #44160#49688#51068#51088
          Width = 79
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'TEXT'
          Title.Alignment = taCenter
          Title.Caption = #54408'  '#47749' ('#44060#51064#49457#47749')'
          Width = 251
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'MONY'
          Title.Alignment = taCenter
          Title.Caption = #44552#50529
          Width = 115
          Visible = True
        end
        item
          Alignment = taCenter
          Expanded = False
          FieldName = 'LuELECTTAX_DIV'
          Title.Alignment = taCenter
          Title.Font.Charset = HANGEUL_CHARSET
          Title.Font.Color = clPurple
          Title.Font.Height = -12
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = []
          Width = 130
          Visible = True
        end
        item
          Color = 14342874
          Expanded = False
          FieldName = 'CaSPACE'
          ReadOnly = True
          Title.Alignment = taCenter
          Title.Caption = #44277#46976
          Width = 30
          Visible = True
        end
        item
          Color = 14342874
          Expanded = False
          FieldName = 'COST_UNT'
          ReadOnly = True
          Title.Alignment = taCenter
          Title.Caption = #51077#44256#48512#49436
          Width = 67
          Visible = True
        end
        item
          Color = 14342874
          Expanded = False
          FieldName = 'LuDEPT_CD'
          ReadOnly = True
          Title.Alignment = taCenter
          Title.Caption = #48512#49436#47749
          Width = 93
          Visible = True
        end
        item
          Alignment = taCenter
          Expanded = False
          FieldName = 'REGDTE'
          Title.Alignment = taCenter
          Title.Caption = #46321#47197#51068#51088
          Width = 83
          Visible = True
        end
        item
          Alignment = taCenter
          Color = 14342874
          Expanded = False
          FieldName = 'PSLPFT_NO'
          ReadOnly = True
          Title.Alignment = taCenter
          Visible = True
        end
        item
          Alignment = taCenter
          Color = 14342874
          Expanded = False
          FieldName = 'SLIPFT_NO'
          ReadOnly = True
          Title.Alignment = taCenter
          Visible = True
        end
        item
          Alignment = taCenter
          Color = 14342874
          Expanded = False
          FieldName = 'OLD_HOSPI'
          ReadOnly = True
          Title.Alignment = taCenter
          Visible = True
        end>
    end
  end
  object Panel3: TPanel
    Left = 0
    Top = 636
    Width = 1037
    Height = 41
    Align = alBottom
    TabOrder = 1
    object BitBtnEnd: TBitBtn
      Left = 912
      Top = 6
      Width = 85
      Height = 30
      Hint = #51089#50629#51012' '#51333#47308#54633#45768#45796'.'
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
    object BitBtnSav: TBitBtn
      Left = 826
      Top = 6
      Width = 85
      Height = 30
      Hint = #49688#51221#54620' '#45236#50857#51012' '#51200#51109#54633#45768#45796'.'
      Caption = #51200#51109'(&S)'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 1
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
    object BitBtnNew: TBitBtn
      Left = 654
      Top = 6
      Width = 85
      Height = 30
      Hint = #49688#51221#54620' '#45236#50857#51012' '#51200#51109#54633#45768#45796'.'
      Caption = #52628#44032'(&A)'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 2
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
      Left = 740
      Top = 6
      Width = 85
      Height = 30
      Hint = #49688#51221#54620' '#45236#50857#51012' '#51200#51109#54633#45768#45796'.'
      Caption = #49325#51228'(&D)'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 3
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
  end
  object Panel4: TPanel
    Left = 0
    Top = 597
    Width = 1037
    Height = 39
    Align = alBottom
    TabOrder = 2
    object Label5: TLabel
      Left = 680
      Top = 13
      Width = 39
      Height = 12
      Caption = #50629#52404#49688
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label7: TLabel
      Left = 538
      Top = 13
      Width = 46
      Height = 12
      Caption = #52509' '#44148#49688
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label9: TLabel
      Left = 804
      Top = 13
      Width = 40
      Height = 12
      Caption = #44552'  '#50529
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label11: TLabel
      Left = 10
      Top = 13
      Width = 48
      Height = 12
      Caption = #51221#47148#49692#49436
    end
    object Pnl_Vendor: TPanel
      Left = 726
      Top = 10
      Width = 57
      Height = 21
      Alignment = taRightJustify
      BevelOuter = bvLowered
      Color = 14342874
      TabOrder = 0
    end
    object Pnl_Mony: TPanel
      Left = 851
      Top = 10
      Width = 145
      Height = 21
      Alignment = taRightJustify
      BevelOuter = bvLowered
      Color = 14342874
      TabOrder = 1
    end
    object pnl_Count: TPanel
      Left = 593
      Top = 10
      Width = 57
      Height = 21
      Alignment = taRightJustify
      BevelOuter = bvLowered
      Color = 14342874
      TabOrder = 2
    end
    object cbo_Sort1: TComboBox
      Tag = 1
      Left = 69
      Top = 10
      Width = 102
      Height = 20
      Color = clWhite
      ImeName = #54620#44397#50612'('#54620#44544')'
      ItemHeight = 12
      TabOrder = 3
      OnChange = cbo_SortChange
      OnKeyPress = EnterKeyPress
      Items.Strings = (
        #44160#49688'  '#51068#51088
        #44552'      '#50529
        #49324#50629#51088#48264#54840
        #51077#44256'  '#48512#49436)
    end
    object cbo_Sort2: TComboBox
      Tag = 2
      Left = 171
      Top = 10
      Width = 102
      Height = 20
      Color = clWhite
      ImeName = #54620#44397#50612'('#54620#44544')'
      ItemHeight = 12
      TabOrder = 4
      OnChange = cbo_SortChange
      OnKeyPress = EnterKeyPress
      Items.Strings = (
        #44160#49688'  '#51068#51088
        #44552'      '#50529
        #49324#50629#51088#48264#54840
        #51077#44256'  '#48512#49436)
    end
    object cbo_Sort3: TComboBox
      Tag = 3
      Left = 272
      Top = 10
      Width = 102
      Height = 20
      Color = clWhite
      ImeName = #54620#44397#50612'('#54620#44544')'
      ItemHeight = 12
      TabOrder = 5
      OnChange = cbo_SortChange
      OnKeyPress = EnterKeyPress
      Items.Strings = (
        #44160#49688'  '#51068#51088
        #44552'      '#50529
        #49324#50629#51088#48264#54840
        #51077#44256'  '#48512#49436)
    end
    object cbo_Sort4: TComboBox
      Tag = 4
      Left = 373
      Top = 10
      Width = 102
      Height = 20
      Color = clWhite
      ImeName = #54620#44397#50612'('#54620#44544')'
      ItemHeight = 12
      TabOrder = 6
      OnChange = cbo_SortChange
      OnKeyPress = EnterKeyPress
      Items.Strings = (
        #44160#49688'  '#51068#51088
        #44552'      '#50529
        #49324#50629#51088#48264#54840
        #51077#44256'  '#48512#49436)
    end
  end
  object TPanel
    Left = 0
    Top = 0
    Width = 1037
    Height = 41
    Align = alTop
    TabOrder = 3
    object Label6: TLabel
      Left = 456
      Top = 14
      Width = 48
      Height = 12
      Caption = #44160#49688#44592#44036
    end
    object Label8: TLabel
      Left = 24
      Top = 10
      Width = 84
      Height = 12
      AutoSize = False
      Caption = #49324#50629#51088#46321#47197#48264#54840
    end
    object Label10: TLabel
      Left = 613
      Top = 11
      Width = 10
      Height = 19
      Caption = '~'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -19
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label12: TLabel
      Left = 24
      Top = 22
      Width = 84
      Height = 12
      AutoSize = False
      Caption = '('#44060#51064#51452#48124#48264#54840')'
    end
    object Med_Vendor: TMaskEdit
      Left = 126
      Top = 11
      Width = 94
      Height = 20
      EditMask = '9999999999999;0;_'
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 13
      TabOrder = 0
      OnChange = Med_VendorChange
      OnKeyPress = EnterKeyPress
    end
    object DBLCBoxVC: TDBLookupComboBox
      Left = 222
      Top = 11
      Width = 140
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'BIZSNO'
      ListField = 'VENDOR_NM'
      ListSource = GCCmnDMS.DSVC
      TabOrder = 1
      OnClick = DBLCBoxVCClick
      OnKeyDown = BackKeyDown
      OnKeyPress = EnterKeyPress
    end
    object Dtp_FromDte: TDateTimePicker
      Left = 515
      Top = 11
      Width = 97
      Height = 20
      Date = 36089.437927083330000000
      Time = 36089.437927083330000000
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 2
      OnChange = Dtp_FromDteChange
      OnKeyPress = EnterKeyPress
    end
    object BitBtnSel: TBitBtn
      Left = 947
      Top = 6
      Width = 85
      Height = 30
      Hint = #51312#44148#50640' '#47582#45716' '#51088#47308#47484' '#51312#54924#54616#44256' '#50630#51004#47732' '#49888#44508#46321#47197#54624#49688' '#51080#49845#45768#45796'.'
      Caption = #51312#54924'(&F)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlue
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 4
      OnClick = BitBtnSelClick
      OnKeyPress = EnterKeyPress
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
    object Dtp_ToDte: TDateTimePicker
      Left = 625
      Top = 11
      Width = 97
      Height = 20
      Date = 36089.437927083330000000
      Time = 36089.437927083330000000
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 3
      OnKeyPress = EnterKeyPress
    end
    object bbtnDateSelector: TBitBtn
      Left = 724
      Top = 11
      Width = 20
      Height = 20
      Caption = #9679#9679#9679
      Font.Charset = HANGEUL_CHARSET
      Font.Color = 4227327
      Font.Height = -4
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 5
      OnClick = bbtnDateSelectorClick
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 41
    Width = 1037
    Height = 32
    Align = alTop
    TabOrder = 4
    object Label1: TLabel
      Left = 176
      Top = 10
      Width = 36
      Height = 12
      Caption = #49324#50629#51109
    end
    object Label2: TLabel
      Left = 456
      Top = 9
      Width = 48
      Height = 12
      Caption = #54924#44228#45380#46020
    end
    object Label4: TLabel
      Left = 740
      Top = 9
      Width = 60
      Height = 12
      Caption = #44228#49328#49436#44396#48516
    end
    object Label3: TLabel
      Left = 590
      Top = 9
      Width = 24
      Height = 12
      Caption = #48516#44592
    end
    object UpDown1: TUpDown
      Left = 573
      Top = 6
      Width = 12
      Height = 20
      Associate = Med_Quarter
      Min = 1
      Max = 4
      Position = 1
      TabOrder = 0
    end
    object DBCHospi: TDBLookupComboBox
      Left = 222
      Top = 6
      Width = 140
      Height = 20
      Color = clWhite
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'CCD'
      ListField = 'CODNAME'
      ListSource = GCCmnDMS.DS07
      TabOrder = 1
      OnKeyDown = BackKeyDown
      OnKeyPress = EnterKeyPress
    end
    object Med_FisYr: TMaskEdit
      Left = 515
      Top = 6
      Width = 41
      Height = 20
      Color = clWhite
      EditMask = '9999;0;_'
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 4
      TabOrder = 2
      OnKeyPress = EnterKeyPress
    end
    object Med_Quarter: TEdit
      Left = 556
      Top = 6
      Width = 17
      Height = 20
      Color = clWhite
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 1
      TabOrder = 3
      Text = '1'
      OnKeyPress = EnterKeyPress
    end
    object Cbo_BuyYn: TComboBox
      Left = 813
      Top = 6
      Width = 74
      Height = 20
      Style = csDropDownList
      Color = clWhite
      ImeName = #54620#44397#50612'('#54620#44544')'
      ItemHeight = 12
      TabOrder = 4
      OnChange = Cbo_BuyYnClick
      OnClick = Cbo_BuyYnClick
      OnKeyPress = EnterKeyPress
      Items.Strings = (
        #47588#52636
        #47588#51077)
    end
  end
  object DS1: TDataSource
    DataSet = CDSet1
    Left = 112
    Top = 136
  end
  object CDSet1: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    AfterEdit = CDSet1AfterEdit
    BeforePost = CDSet1BeforePost
    AfterScroll = CDSet1AfterScroll
    OnCalcFields = CDSet1CalcFields
    OnNewRecord = CDSet1NewRecord
    Parameters = <>
    SQL.Strings = (
      ' select '#39#39'       FLAG,'
      '        a.HOSPI      OLD_HOSPI,'
      '        a.FIS_YR     OLD_FIS_YR,'
      '        a.QUARTER    OLD_QUARTER,'
      '        a.BUY_YN     OLD_BUY_YN,'
      '        a.BOOK_NO     OLD_BOOK_NO,'
      '        a.HOSPI      NEW_HOSPI,'
      '        a.FIS_YR     NEW_FIS_YR,'
      '        a.QUARTER    NEW_QUARTER,'
      '        a.BUY_YN     NEW_BUY_YN,'
      '        a.SEQ        SEQ,'
      '        a.ISSUE_DTE      ISSUE_DTE,'
      '        a.REGDTE     REGDTE,'
      '        a.VALID          VALID,'
      '        a.BOOK_NO    BOOK_NO,'
      '        a.SEQNO      SEQNO,'
      '        a.MTR_CLS_CD     MTR_CLS_CD,'
      '        a.TAXBIL_CD      TAXBIL_CD,'
      '        a.VENDOR_CD      VENDOR_CD,'
      '        a.MONY       MONY,'
      '        a.SUP_MONY       SUP_MONY,'
      '        a.TAX        TAX,'
      '        a.TEXT       TEXT,'
      '        a.COST_UNT   COST_UNT,'
      '        b.VENDOR_NM      VENDOR_NM,'
      '        a.PSLPFT_NO      PSLPFT_NO,'
      '        a.SLIPFT_NO      SLIPFT_NO,'
      '        a.ACCT_CD        ACCT_CD,'
      '        c.ACCT_NM        ACCT_NM'
      '   from GCTAXBLT a,'
      '       ('
      
        '            select VENDOR_CD, VENDOR_NM, BIZSNO, ACCNO, PRESI, P' +
        'HONE1'
      '              from GEVNDIFT'
      '             where ISNULL(VALID, '#39'Y'#39') != '#39'N'#39
      '       ) b,'
      '       ('
      '            select ACCT_CD, ACCT_NM'
      '              from GCCACCTT'
      '             where IN_ACCT_YN = '#39'Y'#39
      '       ) c'
      
        '  where (a.VENDOR_CD IS NULL or a.VENDOR_CD like rtrim('#39#39') + '#39'%'#39 +
        ')'
      '    and a.ISSUE_DTE between '#39'0'#39' AND '#39'9'#39
      '    and a.VENDOR_CD *= b.BIZSNO'
      '    and a.ACCT_CD *= c.ACCT_CD'
      '    and ( (a.MTR_CLS_CD IS NULL) or (a.MTR_CLS_CD = '#39'9'#39') )'
      
        '  order by a.HOSPI, a.FIS_YR, a.QUARTER, a.SEQ, a.ISSUE_DTE, a.V' +
        'ENDOR_CD')
    Left = 30
    Top = 129
    object CDSet1CaSPACE: TIntegerField
      FieldKind = fkCalculated
      FieldName = 'CaSPACE'
      Calculated = True
    end
    object CDSet1LuVENDOR_CD: TStringField
      DisplayLabel = #49345'  '#54840
      DisplayWidth = 20
      FieldKind = fkLookup
      FieldName = 'LuVENDOR_CD'
      LookupDataSet = GCCmnDMS.CDSetVC
      LookupKeyFields = 'BIZSNO'
      LookupResultField = 'VENDOR_NM'
      KeyFields = 'VENDOR_CD'
      LookupCache = True
      Size = 50
      Lookup = True
    end
    object CDSet1LuDEPT_CD: TStringField
      DisplayWidth = 15
      FieldKind = fkLookup
      FieldName = 'LuDEPT_CD'
      LookupDataSet = GCCmnDMS.CDSetCU
      LookupKeyFields = 'DEPT_CD'
      LookupResultField = 'DEPT_NM'
      KeyFields = 'COST_UNT'
      LookupCache = True
      Lookup = True
    end
    object CDSet1LuMTR_CLS_CD: TStringField
      DisplayWidth = 8
      FieldKind = fkLookup
      FieldName = 'LuMTR_CLS_CD'
      LookupDataSet = GCCmnDMS.CDSet15
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'MTR_CLS_CD'
      LookupCache = True
      Size = 10
      Lookup = True
    end
    object CDSet1ACCT_CD: TStringField
      FieldName = 'ACCT_CD'
      Size = 9
    end
    object CDSet1ACCT_NM: TStringField
      FieldKind = fkLookup
      FieldName = 'LuACCT_CD'
      LookupDataSet = GCCmnDMS.CDSetAC
      LookupKeyFields = 'ACCT_CD'
      LookupResultField = 'ACCT_NM'
      KeyFields = 'ACCT_CD'
      Size = 100
      Lookup = True
    end
    object CDSet1FLAG: TStringField
      FieldName = 'FLAG'
      Size = 1
    end
    object CDSet1OLD_HOSPI: TStringField
      DisplayLabel = #49324#50629#51109
      FieldName = 'OLD_HOSPI'
      Size = 1
    end
    object CDSet1OLD_FIS_YR: TStringField
      FieldName = 'OLD_FIS_YR'
      Size = 4
    end
    object CDSet1OLD_QUARTER: TStringField
      FieldName = 'OLD_QUARTER'
      Size = 1
    end
    object CDSet1OLD_BUY_YN: TStringField
      FieldName = 'OLD_BUY_YN'
      Size = 1
    end
    object CDSet1NEW_HOSPI: TStringField
      FieldName = 'NEW_HOSPI'
      Size = 1
    end
    object CDSet1NEW_FIS_YR: TStringField
      FieldName = 'NEW_FIS_YR'
      Size = 4
    end
    object CDSet1NEW_QUARTER: TStringField
      FieldName = 'NEW_QUARTER'
      Size = 1
    end
    object CDSet1NEW_BUY_YN: TStringField
      FieldName = 'NEW_BUY_YN'
      Size = 1
    end
    object CDSet1SEQ: TIntegerField
      FieldName = 'SEQ'
    end
    object CDSet1ISSUE_DTE: TStringField
      FieldName = 'ISSUE_DTE'
      EditMask = '9999-99-99;0;_'
      Size = 10
    end
    object CDSet1REGDTE: TStringField
      FieldName = 'REGDTE'
      EditMask = '9999-99-99;0;_'
      Size = 10
    end
    object CDSet1VALID: TStringField
      FieldName = 'VALID'
      Size = 1
    end
    object CDSet1BOOK_NO: TIntegerField
      FieldName = 'BOOK_NO'
    end
    object CDSet1SEQNO: TIntegerField
      FieldName = 'SEQNO'
    end
    object CDSet1MTR_CLS_CD: TStringField
      FieldName = 'MTR_CLS_CD'
      Size = 2
    end
    object CDSet1TAXBIL_CD: TStringField
      FieldName = 'TAXBIL_CD'
      Size = 2
    end
    object CDSet1VENDOR_CD: TStringField
      FieldName = 'VENDOR_CD'
      EditMask = '9999999999999;0;_'
      Size = 13
    end
    object CDSet1MONY: TBCDField
      FieldName = 'MONY'
      DisplayFormat = '#,##0'
      EditFormat = '0'
      Precision = 16
      Size = 2
    end
    object CDSet1SUP_MONY: TBCDField
      FieldName = 'SUP_MONY'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1TAX: TBCDField
      FieldName = 'TAX'
      Precision = 16
      Size = 2
    end
    object CDSet1TEXT: TStringField
      FieldName = 'TEXT'
      Size = 70
    end
    object CDSet1COST_UNT: TStringField
      FieldName = 'COST_UNT'
      Size = 5
    end
    object CDSet1VENDOR_NM: TStringField
      FieldName = 'VENDOR_NM'
      Size = 40
    end
    object CDSet1OLD_BOOK_NO: TIntegerField
      FieldName = 'OLD_BOOK_NO'
    end
    object CDSet1PSLPFT_NO: TStringField
      DisplayLabel = #44208#51032#50836#52397#49436
      FieldName = 'PSLPFT_NO'
      Size = 14
    end
    object CDSet1SLIPFT_NO: TStringField
      DisplayLabel = #44208#51032#49436
      FieldName = 'SLIPFT_NO'
      Size = 14
    end
    object CDSet1ACCT_NM2: TStringField
      FieldName = 'ACCT_NM'
      Size = 100
    end
    object CDSet1ELECTTAX_DIV: TStringField
      FieldName = 'ELECTTAX_DIV'
      Size = 1
    end
    object CDSet1LuELECTTAX_DIV: TStringField
      DisplayLabel = #51204#51088#49464#44552#44228#49328#49436#44396#48516
      FieldKind = fkLookup
      FieldName = 'LuELECTTAX_DIV'
      LookupDataSet = GCCmnDMS.qry_124
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'ELECTTAX_DIV'
      Size = 14
      Lookup = True
    end
  end
  object CDSetVendor: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    Parameters = <>
    Left = 32
    Top = 337
  end
  object CDInsert: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    Parameters = <>
    SQL.Strings = (
      '  SELECT '#39#39'         MTR_CLS_CD,'
      '         AA.PUTIN_DTE           ISSUE_DTE,'
      '         DD.BIZSNO              VENDOR_CD,'
      '         DD.VENDOR_NM           VENDOR_NM ,'
      
        '         CASE AA.MTR_CNT WHEN 1 THEN ISNULL(CC.MTR_NM_KOR, CC.MT' +
        'R_NM_ENG2)'
      
        '                              ELSE ISNULL(CC.MTR_NM_KOR, CC.MTR_' +
        'NM_ENG2) || '#39' ('#50808' '#39'|| CONVERT(VARCHAR, (AA.MTR_CNT - 1)) ||'#39' '#44148')'#39' ' +
        ' END TEXT ,'
      '         AA.TOT_MONY            MONY,'
      '         AA.DEPT_CD             COST_UNT,'
      '         AA.USER_DATE       REGDTE'
      '    FROM'
      '        ('
      '           SELECT A.USER_DATE           USER_DATE,'
      '                  A.PUTIN_DTE           PUTIN_DTE,'
      '                  B.PUTIN_CLS           PUTIN_CLS,'
      '                  B.DEPT_CD             DEPT_CD,'
      '                  B.YR                  YR,'
      '                  B.SEQ                 SEQ,'
      '                  C.ACCT_CD             ACCT_CD,'
      
        '                 (B.PUTIN_CLS||'#39'-'#39'||B.DEPT_CD||'#39'-'#39'||B.YR||'#39'-'#39'||C' +
        'ONVERT(VARCHAR, B.SEQ))   PUTIN_NUM,'
      '                  A.SUB_DOC_NO          SUB_DOC_NO,'
      '                  A.VENDOR_CD           VENDOR_CD,'
      '                  SUM(B.PUTIN_MONY)     TOT_MONY,'
      '                  MAX(A.DELAY_DAYS)     DELAY_DAY,'
      '                  MAX(A.PLACE)          DELAY_MONY,'
      '                  COUNT(B.MTR_CD)       MTR_CNT'
      '             FROM GEMDPICT A,'
      '                  GEMDPIDT B,'
      '                  GEMTCDIT C,'
      '               ('
      
        '                 SELECT Str_replace(CONVERT(VARCHAR(10), CONVERT' +
        '(DATE, MAX(ISSUE_DTE)), 102), '#39'.'#39', '#39'-'#39')  ISSUE_DTE'
      '                   FROM GCTAXBLT'
      '               ) D'
      '            WHERE A.USER_DATE   >  D.ISSUE_DTE'
      
        '              AND A.USER_DATE   <= Str_replace(CONVERT(VARCHAR(1' +
        '0), GETDATE(), 102), '#39'.'#39', '#39'-'#39')'
      '              AND B.PUTIN_CLS   = A.PUTIN_CLS'
      '              AND B.DEPT_CD     = A.DEPT_CD'
      '              AND B.YR          = A.YR'
      '              AND B.SEQ         = A.SEQ'
      '              AND C.ASSET_CLS   = B.ASSET_CLS'
      '              AND C.MTR_CD      = B.MTR_CD'
      '              AND C.MTR_SUBCD   = B.MTR_SUBCD'
      
        '            GROUP BY A.PUTIN_DTE, B.PUTIN_CLS, B.DEPT_CD, B.YR, ' +
        'B.SEQ,C.ACCT_CD, A.VENDOR_CD, A.SUB_DOC_NO, A.USER_DATE'
      '         ) AA,'
      '           GEMDPIDT  BB ,'
      '           GEMTCDIT  CC,'
      
        '          ( SELECT VENDOR_CD, VENDOR_NM, BIZSNO, ACCNO, PRESI, P' +
        'HONE1'
      '              FROM GEVNDIFT'
      '             WHERE ISNULL(VALID, '#39'Y'#39') != '#39'N'#39')  DD,'
      '           GCCACCTT  EE,'
      '           GECDCMNT  FF'
      '     WHERE AA.PUTIN_CLS  = BB.PUTIN_CLS'
      '       AND AA.DEPT_CD    = BB.DEPT_CD'
      '       AND AA.YR         = BB.YR'
      '       AND AA.SEQ        = BB.SEQ'
      '       AND BB.LINE_NO    = ( SELECT MIN(F.LINE_NO)'
      '                               FROM GEMDPIDT F'
      '                              WHERE F.PUTIN_CLS = BB.PUTIN_CLS'
      '                                AND F.DEPT_CD   = BB.DEPT_CD'
      '                                AND F.YR        = BB.YR'
      '                                AND F.SEQ       = BB.SEQ)'
      '       AND CC.ASSET_CLS       = BB.ASSET_CLS'
      '       AND CC.MTR_CD          = BB.MTR_CD'
      '       AND CC.MTR_SUBCD       = BB.MTR_SUBCD'
      '       AND AA.VENDOR_CD      *= DD.VENDOR_CD'
      '       AND AA.ACCT_CD        *= EE.ACCT_CD'
      '       AND FF.CONT_SEND_CD    =* SUBSTRING(AA.SUB_DOC_NO, 1,1)'
      
        '       AND FF.DEPT_CD         =* Str_Replace(SUBSTRING(AA.SUB_DO' +
        'C_NO, 2,5), '#39'-'#39', '#39#39')'
      '       AND FF.YR              =* SUBSTRING(AA.SUB_DOC_NO, 7,4)'
      
        '      AND  FF.SEQ             =* CONVERT(NUMERIC,SUBSTRING(AA.SU' +
        'B_DOC_NO,11,5))'
      '')
    Left = 32
    Top = 185
    object CDInsertMTR_CLS_CD: TStringField
      FieldName = 'MTR_CLS_CD'
      Size = 1
    end
    object CDInsertISSUE_DTE: TStringField
      FieldName = 'ISSUE_DTE'
      Size = 10
    end
    object CDInsertVENDOR_CD: TStringField
      FieldName = 'VENDOR_CD'
      Size = 13
    end
    object CDInsertVENDOR_NM: TStringField
      FieldName = 'VENDOR_NM'
      Size = 40
    end
    object CDInsertTEXT: TStringField
      FieldName = 'TEXT'
      Size = 89
    end
    object CDInsertMONY: TBCDField
      FieldName = 'MONY'
      EditFormat = '0'
      Precision = 32
      Size = 2
    end
    object CDInsertCOST_UNT: TStringField
      FieldName = 'COST_UNT'
      Size = 5
    end
    object CDInsertREGDTE: TStringField
      FieldName = 'REGDTE'
      Size = 10
    end
  end
end
