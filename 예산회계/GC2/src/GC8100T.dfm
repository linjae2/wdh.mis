object GC8100S: TGC8100S
  Left = 0
  Top = 97
  ActiveControl = Edt_COSTUNT
  BorderStyle = bsSingle
  Caption = 'GC8100S  '#51648#52636#44208#51032#44288#47532
  ClientHeight = 785
  ClientWidth = 1016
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
  OnCloseQuery = FormCloseQuery
  OnCreate = FormCreate
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 12
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 1016
    Height = 69
    Align = alTop
    BevelOuter = bvNone
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -12
    Font.Name = #44404#47548#52404
    Font.Style = []
    ParentFont = False
    TabOrder = 0
    object Label10: TLabel
      Left = 470
      Top = 14
      Width = 48
      Height = 12
      Caption = #51068#47144#48264#54840
    end
    object Label24: TLabel
      Left = 558
      Top = 14
      Width = 18
      Height = 12
      Caption = ' - '
    end
    object Label30: TLabel
      Left = 726
      Top = 43
      Width = 18
      Height = 12
      Caption = ' - '
    end
    object Label4: TLabel
      Left = 103
      Top = 14
      Width = 48
      Height = 12
      Caption = #51089#49457#48512#49436
    end
    object Label5: TLabel
      Left = 652
      Top = 14
      Width = 72
      Height = 12
      Caption = #54924#44228#52376#47532#45800#44228
    end
    object Label3: TLabel
      Left = 103
      Top = 43
      Width = 48
      Height = 12
      Caption = #49888#52397#48512#49436
    end
    object BitBtnAllDel: TBitBtn
      Left = 888
      Top = 36
      Width = 100
      Height = 27
      Hint = #49440#53469#46108' '#51648#52636#51204#54364#47484' '#49325#51228#54633#45768#45796'.'
      Caption = #49325#51228'(&A)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlue
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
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
    object Med_StNo: TMaskEdit
      Left = 529
      Top = 11
      Width = 34
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 3
      TabOrder = 1
      OnKeyPress = EnterKeyPress
    end
    object Med_EdNo: TMaskEdit
      Left = 574
      Top = 11
      Width = 34
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 3
      TabOrder = 2
      OnKeyPress = EnterKeyPress
    end
    object cbo_SlpActCd: TComboBox
      Left = 740
      Top = 10
      Width = 97
      Height = 20
      Style = csDropDownList
      ImeName = #54620#44397#50612'('#54620#44544')'
      ItemHeight = 12
      TabOrder = 3
      OnKeyDown = BackKeyDown
      OnKeyPress = EnterKeyPress
      Items.Strings = (
        #48512#49436#44208#51116
        #50696#49328#48152#47140
        #54924#44228#48152#47140
        #54924#44228#52376#47532
        #51204'    '#52404)
    end
    object Dtp_Start: TDateTimePicker
      Left = 636
      Top = 39
      Width = 97
      Height = 20
      Date = 36311.398309606480000000
      Time = 36311.398309606480000000
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 4
      OnChange = Dtp_StartChange
      OnKeyPress = EnterKeyPress
    end
    object Dtp_End: TDateTimePicker
      Left = 741
      Top = 39
      Width = 97
      Height = 20
      Date = 36311.400886805560000000
      Time = 36311.400886805560000000
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 5
      OnKeyPress = EnterKeyPress
    end
    object BitBtnSel: TBitBtn
      Left = 888
      Top = 8
      Width = 100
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
      TabOrder = 6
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
    object pn_Dept: TPanel
      Left = 159
      Top = 3
      Width = 258
      Height = 34
      BevelOuter = bvNone
      Caption = ' '
      TabOrder = 7
      object dblcombx_Dept: TDBLookupComboBox
        Left = 61
        Top = 7
        Width = 180
        Height = 20
        ImeName = #54620#44397#50612'('#54620#44544')'
        KeyField = 'DEPT_CD'
        ListField = 'DEPT_NM'
        ListSource = GCCmnDMS.DSCU
        TabOrder = 0
        OnClick = dblcombx_DeptClick
        OnKeyDown = BackKeyDown
        OnKeyPress = EnterKeyPress
      end
      object Edt_Dept: TEdit
        Left = 4
        Top = 7
        Width = 56
        Height = 20
        CharCase = ecUpperCase
        ImeName = #54620#44397#50612'('#54620#44544')'
        MaxLength = 5
        TabOrder = 1
        OnChange = Edt_DeptChange
      end
    end
    object Panel6: TPanel
      Left = 6
      Top = 7
      Width = 74
      Height = 54
      BevelOuter = bvLowered
      BorderWidth = 6
      Caption = #51312#12288#54924
      Color = 15793117
      Enabled = False
      Font.Charset = HANGEUL_CHARSET
      Font.Color = 10485760
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 8
    end
    object Edt_COSTUNT: TEdit
      Left = 162
      Top = 39
      Width = 56
      Height = 20
      CharCase = ecUpperCase
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 5
      TabOrder = 9
      OnChange = Edt_COSTUNTChange
      OnKeyPress = EnterKeyPress
    end
    object DBLCCU: TDBLookupComboBox
      Left = 219
      Top = 39
      Width = 180
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'DEPT_CD'
      ListField = 'DEPT_NM'
      ListSource = DSCU
      TabOrder = 10
      OnClick = DBLCCUClick
      OnKeyDown = BackKeyDown
      OnKeyPress = EnterKeyPress
    end
    object RBtnReg: TRadioButton
      Left = 452
      Top = 41
      Width = 77
      Height = 17
      Caption = #46321#47197#51068#51088
      Checked = True
      TabOrder = 11
      TabStop = True
      OnKeyPress = EnterKeyPress
    end
    object RBtnFis: TRadioButton
      Left = 529
      Top = 41
      Width = 102
      Height = 17
      Caption = #51648#52636#50696#51221#51068#51088
      TabOrder = 12
      OnKeyPress = EnterKeyPress
    end
    object bbtnDateSelector: TBitBtn
      Left = 839
      Top = 39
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
      TabOrder = 13
      OnClick = bbtnDateSelectorClick
    end
  end
  object Panel3: TPanel
    Left = 0
    Top = 742
    Width = 1016
    Height = 43
    Align = alBottom
    BevelOuter = bvNone
    TabOrder = 1
    object BitBtnEnd: TBitBtn
      Left = 906
      Top = 5
      Width = 85
      Height = 35
      Hint = #54868#47732#51012' '#51333#47308#54633#45768#45796'.'
      Caption = #51333#47308'(&X)'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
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
    object BitBtnPri: TBitBtn
      Left = 7
      Top = 5
      Width = 85
      Height = 35
      Hint = #44208#51032#49436#47484' '#45233#51109#51004#47196' '#52636#47141#54633#45768#45796'.'
      Caption = #52636#47141'(&P)'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 1
      OnClick = BitBtnPriClick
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
    object BitBtnSav: TBitBtn
      Left = 820
      Top = 5
      Width = 85
      Height = 35
      Hint = #51077#47141','#49688#51221#54620' '#45236#50857#51012' '#51200#51109#54633#45768#45796'.'
      Caption = #51200#51109'(&S)'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 2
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
    object BitBtnNew: TBitBtn
      Left = 648
      Top = 5
      Width = 85
      Height = 35
      Hint = #51088#47308#47484' '#52628#44032' '#51077#47141#54633#45768#45796'.'
      Caption = #52628#44032'(&I)'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 3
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
    object BitBtnDel: TBitBtn
      Left = 734
      Top = 5
      Width = 85
      Height = 35
      Hint = #49440#53469#46108' '#51088#47308#47484' '#49325#51228#54633#45768#45796'.'
      Caption = #49325#51228'(&D)'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 4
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
    object BitBtnReg: TBitBtn
      Left = 530
      Top = 5
      Width = 117
      Height = 35
      Hint = #49888#44508#47196' '#51204#54364#47484' '#46321#47197#54633#45768#45796'.'
      Caption = #49888#44508#46321#47197
      ParentShowHint = False
      ShowHint = True
      TabOrder = 5
      OnClick = BitBtnRegClick
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000130B0000130B00001000000000000000000000000000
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
    object BitBtnDes: TBitBtn
      Left = 92
      Top = 5
      Width = 119
      Height = 35
      Caption = #47932#54408#47749#49464#49436#46321#47197
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clMaroon
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 6
      OnClick = BitBtndesClick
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
    object bbtn_BillManager: TBitBtn
      Left = 212
      Top = 5
      Width = 118
      Height = 35
      Caption = #51613#48729#50689#49688#51613#44288#47532
      Enabled = False
      Font.Charset = HANGEUL_CHARSET
      Font.Color = 30186
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 7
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
      Left = 960
      Top = 5
      Width = 50
      Height = 35
      Hint = #51089#50629#51473' '#51200#51109#54620' '#51088#47308#47484' '#51200#51109#54616#44144#45208' '#48520#47084#50741#45768#45796'.'
      Caption = #51076#49884#51200#51109'/'#50676#44592
      ParentShowHint = False
      ShowHint = True
      TabOrder = 8
      Visible = False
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
    object bbt_Excel: TBitBtn
      Left = 429
      Top = 5
      Width = 100
      Height = 35
      Hint = 'EXCEL'#47196' '#51200#51109#54633#45768#45796'.'
      Caption = #50641#49472#51200#51109'(&E)'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 9
      Visible = False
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
    object btn_ACCOUNT: TBitBtn
      Left = 330
      Top = 5
      Width = 113
      Height = 35
      Caption = #51077#44552#44228#51340
      Enabled = False
      Font.Charset = HANGEUL_CHARSET
      Font.Color = 30186
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 10
      OnClick = btn_ACCOUNTClick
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
  end
  object Panel4: TPanel
    Left = 0
    Top = 341
    Width = 1016
    Height = 401
    Align = alBottom
    BevelInner = bvLowered
    BorderWidth = 4
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -12
    Font.Name = #44404#47548#52404
    Font.Style = []
    ParentFont = False
    TabOrder = 2
    object DBGrid1: TDBGrid
      Left = 6
      Top = 6
      Width = 776
      Height = 389
      Align = alClient
      BorderStyle = bsNone
      DataSource = DS1
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      Options = [dgEditing, dgAlwaysShowEditor, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit]
      ParentFont = False
      TabOrder = 0
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -11
      TitleFont.Name = 'MS Sans Serif'
      TitleFont.Style = []
      OnCellClick = DBGrid1CellClick
      OnColExit = DBGrid1ColExit
      OnDrawColumnCell = DBGrid1DrawColumnCell
      OnEditButtonClick = DBGrid1EditButtonClick
      OnKeyPress = DBGrid1KeyPress
      Columns = <
        item
          Color = 14342874
          Expanded = False
          FieldName = 'CaRowNo'
          Title.Alignment = taCenter
          Title.Font.Charset = HANGEUL_CHARSET
          Title.Font.Color = clWindowText
          Title.Font.Height = -12
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = []
          Width = 25
          Visible = True
        end
        item
          Color = 14342874
          Expanded = False
          FieldName = 'LuHOSPI'
          ReadOnly = True
          Title.Alignment = taCenter
          Title.Caption = #49324#50629#51109
          Title.Font.Charset = HANGEUL_CHARSET
          Title.Font.Color = clWindowText
          Title.Font.Height = -12
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = []
          Width = 37
          Visible = True
        end
        item
          ButtonStyle = cbsEllipsis
          Color = clWhite
          Expanded = False
          FieldName = 'ACCT_CD'
          Title.Alignment = taCenter
          Title.Caption = #44228#51221
          Title.Font.Charset = HANGEUL_CHARSET
          Title.Font.Color = clWindowText
          Title.Font.Height = -12
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = []
          Width = 56
          Visible = True
        end
        item
          Color = clWhite
          Expanded = False
          FieldName = 'LuACCT_CD'
          Title.Alignment = taCenter
          Title.Font.Charset = HANGEUL_CHARSET
          Title.Font.Color = clWindowText
          Title.Font.Height = -12
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = []
          Width = 109
          Visible = True
        end
        item
          Color = clWhite
          Expanded = False
          FieldName = 'TITLE'
          ImeMode = imSHanguel
          Title.Alignment = taCenter
          Title.Caption = #51201#50836
          Title.Font.Charset = HANGEUL_CHARSET
          Title.Font.Color = clWindowText
          Title.Font.Height = -12
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = []
          Width = 288
          Visible = True
        end
        item
          Color = clWhite
          Expanded = False
          FieldName = 'D_MONY'
          Title.Alignment = taCenter
          Title.Caption = #52264#48320#44552#50529
          Title.Font.Charset = HANGEUL_CHARSET
          Title.Font.Color = clWindowText
          Title.Font.Height = -12
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = []
          Width = 70
          Visible = True
        end
        item
          Color = clWhite
          Expanded = False
          FieldName = 'C_MONY'
          Title.Alignment = taCenter
          Title.Caption = #45824#48320#44552#50529
          Title.Font.Charset = HANGEUL_CHARSET
          Title.Font.Color = clWindowText
          Title.Font.Height = -12
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = []
          Width = 65
          Visible = True
        end
        item
          Color = 14342874
          Expanded = False
          FieldName = 'BUD_Money'
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clGreen
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = []
          Title.Alignment = taCenter
          Title.Font.Charset = DEFAULT_CHARSET
          Title.Font.Color = clGreen
          Title.Font.Height = -11
          Title.Font.Name = 'MS Sans Serif'
          Title.Font.Style = [fsBold]
          Width = 86
          Visible = True
        end>
    end
    object Panel7: TPanel
      Left = 782
      Top = 6
      Width = 228
      Height = 389
      Align = alRight
      BevelOuter = bvNone
      BorderWidth = 4
      TabOrder = 1
      object Panel2: TPanel
        Left = 4
        Top = 4
        Width = 220
        Height = 92
        Align = alTop
        Enabled = False
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        TabOrder = 0
        TabStop = True
        object Label31: TLabel
          Left = 6
          Top = 29
          Width = 72
          Height = 12
          Alignment = taCenter
          Caption = #51068' '#47144'  '#48264' '#54840
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clNavy
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = []
          ParentFont = False
        end
        object Label29: TLabel
          Left = 6
          Top = 8
          Width = 72
          Height = 12
          Alignment = taCenter
          Caption = #46321' '#47197'  '#51068' '#51088
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clNavy
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = []
          ParentFont = False
        end
        object Label1: TLabel
          Left = 6
          Top = 50
          Width = 75
          Height = 12
          Alignment = taCenter
          AutoSize = False
          Caption = #51089' '#49457'  '#48512' '#49436
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clNavy
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = []
          ParentFont = False
        end
        object St_RegDte: TPanel
          Left = 85
          Top = 4
          Width = 129
          Height = 21
          BevelInner = bvLowered
          BevelOuter = bvLowered
          Color = 14342874
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          ParentFont = False
          TabOrder = 2
        end
        object PnlSEQNO: TPanel
          Left = 85
          Top = 25
          Width = 129
          Height = 21
          BevelInner = bvLowered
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
        object DBE_DeptCd: TDBEdit
          Left = 85
          Top = 46
          Width = 129
          Height = 20
          CharCase = ecUpperCase
          Color = 14342874
          DataField = 'DEPT_CD'
          DataSource = DS1
          ImeMode = imSAlpha
          ImeName = #54620#44397#50612'('#54620#44544')'
          TabOrder = 0
          OnChange = Edt_IDeptChange
          OnKeyPress = EnterKeyPress
        end
        object DBLCDeptCd: TDBLookupComboBox
          Left = 85
          Top = 67
          Width = 129
          Height = 20
          Color = 14342874
          DataField = 'DEPT_CD'
          DataSource = DS1
          ImeName = #54620#44397#50612'('#54620#44544')'
          KeyField = 'DEPT_CD'
          ListField = 'DEPT_NM'
          ListSource = GCCmnDMS.DSCU
          TabOrder = 1
          OnClick = DBLCBoxCU0Click
          OnKeyPress = EnterKeyPress
        end
      end
      object Pn_Hospi: TPanel
        Left = 4
        Top = 96
        Width = 220
        Height = 28
        Align = alTop
        TabOrder = 1
        object Label9: TLabel
          Left = 6
          Top = 7
          Width = 75
          Height = 12
          Alignment = taCenter
          AutoSize = False
          Caption = #49324'  '#50629'  '#51109
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clNavy
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
        end
        object DBLC_IHospi: TDBLookupComboBox
          Left = 85
          Top = 3
          Width = 129
          Height = 20
          Color = clWhite
          DataField = 'HOSPI'
          DataSource = DS1
          ImeName = #54620#44397#50612'('#54620#44544')'
          KeyField = 'CCD'
          ListField = 'CODNAME'
          ListSource = GCCmnDMS.DS07
          TabOrder = 0
          OnKeyPress = EnterKeyPress
        end
      end
      object pnl_DataArea: TPanel
        Left = 4
        Top = 124
        Width = 220
        Height = 261
        Align = alClient
        TabOrder = 2
        object Label11: TLabel
          Left = 6
          Top = 128
          Width = 75
          Height = 12
          Alignment = taCenter
          AutoSize = False
          Caption = #49345'  '#45824'  '#52376
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clNavy
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label25: TLabel
          Left = 6
          Top = 30
          Width = 75
          Height = 12
          Alignment = taCenter
          AutoSize = False
          Caption = #49888' '#52397' '#48512' '#49436
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clNavy
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label7: TLabel
          Left = 6
          Top = 72
          Width = 75
          Height = 12
          Alignment = taCenter
          AutoSize = False
          Caption = #44228' '#50557' '#48264' '#54840
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clNavy
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label2: TLabel
          Left = 6
          Top = 170
          Width = 75
          Height = 12
          Alignment = taCenter
          AutoSize = False
          Caption = #49457'      '#47749
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clNavy
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label22: TLabel
          Left = 6
          Top = 8
          Width = 75
          Height = 12
          Alignment = taCenter
          AutoSize = False
          Caption = #51648#52636#50696#51221#51068#51088
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clNavy
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
        end
        object GroupBox1: TGroupBox
          Left = 3
          Top = 88
          Width = 213
          Height = 33
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = []
          ParentFont = False
          TabOrder = 7
          object RBtn2: TRadioButton
            Left = 114
            Top = 13
            Width = 46
            Height = 13
            Caption = #48512#49436
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clNavy
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = [fsBold]
            ParentFont = False
            ParentShowHint = False
            ShowHint = True
            TabOrder = 0
            Visible = False
            OnClick = RBtn1Click
            OnKeyPress = EnterKeyPress
          end
          object RBtn3: TRadioButton
            Left = 66
            Top = 13
            Width = 45
            Height = 13
            Caption = #44592#53440
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clNavy
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 1
            OnClick = RBtn1Click
            OnKeyPress = EnterKeyPress
          end
          object RBtn1: TRadioButton
            Left = 4
            Top = 13
            Width = 59
            Height = 14
            Caption = #44144#47000#52376
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clNavy
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 2
            OnClick = RBtn1Click
            OnKeyPress = EnterKeyPress
          end
          object RBtn4: TRadioButton
            Left = 163
            Top = 13
            Width = 46
            Height = 13
            Caption = #44060#51064
            Color = clBtnFace
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clNavy
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = [fsBold]
            ParentColor = False
            ParentFont = False
            TabOrder = 3
            Visible = False
            OnClick = RBtn1Click
            OnKeyPress = EnterKeyPress
          end
        end
        object Edt_IDept: TDBEdit
          Left = 93
          Top = 26
          Width = 129
          Height = 20
          CharCase = ecUpperCase
          Color = clWhite
          DataField = 'COST_UNT'
          DataSource = DS1
          ImeMode = imSAlpha
          ImeName = #54620#44397#50612'('#54620#44544')'
          TabOrder = 1
          OnChange = Edt_IDeptChange
          OnKeyPress = EnterKeyPress
        end
        object DBLCBoxCU0: TDBLookupComboBox
          Left = 85
          Top = 47
          Width = 129
          Height = 20
          Color = clWhite
          DataField = 'COST_UNT'
          DataSource = DS1
          ImeName = #54620#44397#50612'('#54620#44544')'
          KeyField = 'DEPT_CD'
          ListField = 'DEPT_NM'
          ListSource = DSCU
          TabOrder = 2
          OnClick = DBLCBoxCU0Click
          OnKeyPress = EnterKeyPress
        end
        object Dbe_Vendor: TDBEdit
          Left = 85
          Top = 124
          Width = 128
          Height = 20
          CharCase = ecUpperCase
          Color = clWhite
          DataField = 'VENDOR'
          DataSource = DS1
          ImeMode = imSAlpha
          ImeName = #54620#44397#50612'('#54620#44544')'
          TabOrder = 4
          OnChange = Dbe_VendorChange
          OnKeyPress = EnterKeyPress
        end
        object DBLCBoxVC: TDBLookupComboBox
          Left = 85
          Top = 145
          Width = 129
          Height = 20
          Color = clWhite
          DataField = 'VENDOR'
          DataSource = DS1
          ImeName = #54620#44397#50612'('#54620#44544')'
          TabOrder = 5
          OnClick = DBLCBoxVCClick
          OnKeyPress = EnterKeyPress
        end
        object DBE_GAEYAK: TDBEdit
          Left = 85
          Top = 68
          Width = 129
          Height = 20
          DataField = 'DET_REQ_NO'
          DataSource = DS1
          ImeName = #54620#44397#50612'('#54620#44544')'
          TabOrder = 3
          OnKeyPress = EnterKeyPress
        end
        object DBE_COMMENTS: TDBEdit
          Left = 85
          Top = 166
          Width = 129
          Height = 20
          DataField = 'COMMENTS'
          DataSource = DS1
          ImeMode = imSHanguel
          ImeName = #54620#44397#50612'('#54620#44544')'
          TabOrder = 6
          OnKeyPress = EnterKeyPress
        end
        object Dtp_FisDte: TDateTimePicker
          Left = 85
          Top = 4
          Width = 129
          Height = 20
          Date = 36304.452002430550000000
          Time = 36304.452002430550000000
          Color = clWhite
          ImeName = #54620#44397#50612'('#54620#44544')'
          TabOrder = 0
          OnClick = Dtp_FisDteChange
          OnChange = Dtp_FisDteChange
          OnKeyPress = EnterKeyPress
        end
        object GroupBox2: TGroupBox
          Left = 4
          Top = 188
          Width = 214
          Height = 71
          Color = clMoneyGreen
          ParentColor = False
          TabOrder = 8
          object Label8: TLabel
            Left = 5
            Top = 13
            Width = 77
            Height = 12
            Alignment = taCenter
            AutoSize = False
            Caption = #45824#54364#51088'('#52280#44256')'
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clNavy
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = [fsBold]
            ParentFont = False
          end
          object Label12: TLabel
            Left = 6
            Top = 37
            Width = 207
            Height = 12
            AutoSize = False
            Caption = #44144#47000#52376' '#51221#48372#44032' '#48320#44221#46104#45716' '#44221#50864#45716
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clRed
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = [fsBold]
            ParentFont = False
          end
          object Label13: TLabel
            Left = 6
            Top = 54
            Width = 207
            Height = 12
            AutoSize = False
            Caption = #50896#47924#54016#51004#47196' '#50672#46973#51452#49884#44592' '#48148#46989#45768#45796'. '
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clRed
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = [fsBold]
            ParentFont = False
          end
          object DBLCBoxPRESI: TDBLookupComboBox
            Left = 84
            Top = 8
            Width = 126
            Height = 20
            Color = clWhite
            DataField = 'VENDOR'
            DataSource = DS1
            Enabled = False
            ImeName = #54620#44397#50612'('#54620#44544')'
            TabOrder = 0
          end
        end
      end
    end
  end
  object pl_info: TPanel
    Left = 0
    Top = 302
    Width = 1016
    Height = 39
    Align = alBottom
    Alignment = taLeftJustify
    BevelOuter = bvNone
    BiDiMode = bdLeftToRight
    BorderWidth = 8
    Font.Charset = DEFAULT_CHARSET
    Font.Color = 16711808
    Font.Height = -12
    Font.Name = #44404#47548#52404
    Font.Style = []
    ParentBiDiMode = False
    ParentFont = False
    TabOrder = 3
    object Label6: TLabel
      Left = 490
      Top = 9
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
    object pnl_CSum: TPanel
      Left = 649
      Top = 5
      Width = 94
      Height = 21
      Alignment = taRightJustify
      BevelOuter = bvLowered
      Color = 14342874
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 0
    end
    object BitBtn2: TBitBtn
      Left = 843
      Top = 5
      Width = 149
      Height = 29
      Hint = #44228#51221#44284#47785#53076#46300#47484' '#47784#47476#49892' '#44221#50864' '#49440#53469#54644#51452#49901#49884#50836
      Caption = #44228#51221#44284#47785#51312#54924
      Enabled = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 1
      Visible = False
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
    object pnl_DSum: TPanel
      Left = 554
      Top = 5
      Width = 94
      Height = 21
      Alignment = taRightJustify
      BevelOuter = bvLowered
      Color = 14342874
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 2
    end
    object pnl_Hospi: TPanel
      Left = 40
      Top = 10
      Width = 78
      Height = 17
      BevelOuter = bvLowered
      Color = 14342874
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 3
      Visible = False
    end
    object pnl_Dept: TPanel
      Left = 118
      Top = 10
      Width = 185
      Height = 17
      BevelOuter = bvLowered
      Color = 14342874
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 4
      Visible = False
    end
    object Panel8: TPanel
      Left = 339
      Top = 3
      Width = 146
      Height = 31
      BevelOuter = bvNone
      Enabled = False
      TabOrder = 5
      object cbx_AttachDocs: TCheckBox
        Left = 3
        Top = 0
        Width = 100
        Height = 31
        Caption = #51613#48729#50689#49688#51613' '#46321#47197#44148' '#50668#48512
        Font.Charset = HANGEUL_CHARSET
        Font.Color = 31735
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        ParentShowHint = False
        ShowHint = False
        TabOrder = 0
        WordWrap = True
      end
    end
    object RzCheckBox1: TRzCheckBox
      Left = 752
      Top = 8
      Width = 97
      Height = 17
      AlignmentVertical = avBottom
      Caption = #44284#44144#50696#49328#51201#50857
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      HotTrack = True
      ParentFont = False
      State = cbUnchecked
      TabOrder = 6
      Visible = False
    end
    object pnl_CASHDSum: TPanel
      Left = 554
      Top = 17
      Width = 94
      Height = 21
      Alignment = taRightJustify
      BevelOuter = bvLowered
      Color = 14342874
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 7
      Visible = False
    end
    object pnl_CASHCSum: TPanel
      Left = 649
      Top = 17
      Width = 94
      Height = 21
      Alignment = taRightJustify
      BevelOuter = bvLowered
      Color = 14342874
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 8
      Visible = False
    end
  end
  object Panel5: TPanel
    Left = 0
    Top = 69
    Width = 1016
    Height = 233
    Align = alClient
    BevelInner = bvLowered
    BorderWidth = 4
    TabOrder = 4
    object DBGrid3: TDBGrid
      Left = 6
      Top = 6
      Width = 1004
      Height = 221
      Align = alClient
      BorderStyle = bsNone
      DataSource = DS3
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
      ParentFont = False
      ReadOnly = True
      TabOrder = 0
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -12
      TitleFont.Name = #44404#47548#52404
      TitleFont.Style = []
      Columns = <
        item
          Alignment = taCenter
          Color = 14342874
          Expanded = False
          FieldName = 'REGDTE'
          Title.Alignment = taCenter
          Title.Caption = #46321#47197#51068#51088
          Width = 95
          Visible = True
        end
        item
          Alignment = taCenter
          Color = 14342874
          Expanded = False
          FieldName = 'FIS_DTE'
          Title.Alignment = taCenter
          Visible = False
        end
        item
          Alignment = taCenter
          Color = 14342874
          Expanded = False
          FieldName = 'SEQNO'
          Title.Alignment = taCenter
          Title.Caption = #51068#47144#48264#54840
          Width = 62
          Visible = True
        end
        item
          Alignment = taCenter
          Color = 14342874
          Expanded = False
          FieldName = 'CaSAC'
          Title.Alignment = taCenter
          Title.Caption = #54924#44228#52376#47532#45800#44228
          Width = 93
          Visible = True
        end
        item
          Color = 14342874
          Expanded = False
          FieldName = 'TITLE'
          Title.Alignment = taCenter
          Title.Caption = #51201#50836
          Width = 442
          Visible = True
        end
        item
          Color = 14342874
          Expanded = False
          FieldName = 'D_SUM'
          Title.Alignment = taCenter
          Title.Caption = #44552#50529
          Width = 161
          Visible = True
        end
        item
          Color = 15794160
          Expanded = False
          FieldName = 'c_SheetNo'
          Title.Alignment = taCenter
          Width = 110
          Visible = True
        end>
    end
  end
  object DS3: TDataSource
    DataSet = CDSet3
    OnDataChange = DS3DataChange
    Left = 64
    Top = 322
  end
  object DSCU: TDataSource
    DataSet = CDSetCU
    Left = 64
    Top = 385
  end
  object DSVC: TDataSource
    DataSet = CDSetVC
    Left = 64
    Top = 417
  end
  object Timer1: TTimer
    Enabled = False
    OnTimer = Timer1Timer
    Left = 16
    Top = 514
  end
  object CDSetAC: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT *'
      '  FROM GCCACCTT'
      'WHERE IN_ACCT_YN = '#39'Y'#39
      'AND ISNULL(PASS_YN,'#39'N'#39') <> '#39'Y'#39
      'AND ISNULL(LEASE_YN, '#39'N'#39') <> '#39'Y'#39
      'AND ISNULL(RENT_YN, '#39'N'#39') <> '#39'Y'#39
      'ORDER BY ACCT_BLN, ACCT_CD, LEVL, IN_ACCT_YN')
    Left = 16
    Top = 453
  end
  object CDSetCU: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    CursorType = ctStatic
    Parameters = <>
    Left = 16
    Top = 385
  end
  object CDSetVC: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    AfterCancel = CDSet1AfterClose
    Parameters = <>
    Left = 16
    Top = 417
  end
  object CDSet3: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    OnCalcFields = CDSet3CalcFields
    Parameters = <>
    SQL.Strings = (
      ' select /*+ index_asc(b PK_GCPSLPFT) */'
      #9#9'a.DEPT_CD'#9'DEPT_CD,'
      #9#9'a.SLP_ACT_CD'#9'SLP_ACT_CD,'
      #9#9'b.FIS_DTE'#9'FIS_DTE,'
      #9#9'a.REGDTE'#9'REGDTE,'
      ' '#9#9'a.SLP_CD'#9'SLP_CD,'
      '                        b.BIL_NO'#9'      BIL_NO,'
      ' '#9#9'a.SEQNO'#9#9'SEQNO,'
      ' '#9#9'b.FUNDS_KND_CD'#9'FUNDS_KND_CD,'
      ' '#9#9'case a.COUNTS WHEN 0 THEN b.TITLE else b.TITLE END TITLE,'
      ' '#9#9'a.D_SUM'#9#9'D_SUM,'
      ' '#9#9'a.C_SUM'#9#9'C_SUM,'
      ' '#9#9'b.VENDOR'#9'VENDOR'
      '  from ('
      #9#9' select DEPT_CD,'
      #9#9'        max(SLP_ACT_CD)'#9'SLP_ACT_CD,'
      #9#9'        REGDTE'#9','
      ' '#9' '#9'        SLP_CD'#9','
      ' '#9' '#9'        SEQNO'#9','
      '                max(ACCT_CD)    ACCT_CD,'
      ' '#9' '#9'        min(FIS_DTE)'#9'FIS_DTE,'
      ' '#9' '#9'        SUM(case SLP_CD + '#39' '#39' + ACCT_CD WHEN '#39'1 1113'#39' THEN 0'
      
        '                                                WHEN '#39'1 1111'#39' TH' +
        'EN 0 else 1 END)   COUNTS,'
      ' '#9' '#9'        sum(D_MONY)'#9'D_SUM,'
      ' '#9#9'        sum(C_MONY)'#9'C_SUM'
      ' '#9#9'   from GCPSLPFT'
      ' '#9#9'  where'#9'FIS_DTE between '#39'0'#39' and '#39'9'#39
      ' '#9#9'   and SLP_CD = '#39'2'#39
      ' '#9#9'    and'#9'SEQNO between '#39'0'#39' and '#39'9'#39
      '            and SLP_ACT_CD between  '#39'0'#39' and '#39'9'#39
      ' '#9#9'    and REGDTE between  '#39'0'#39' and '#39'9'#39
      
        ' '#9#9'    and ( (COST_UNT IS NULL) OR (COST_UNT like rtrim('#39#39') + '#39'%' +
        #39') )'
      
        '            and ( (DEPT_CD IS NULL)  OR (DEPT_CD  like rtrim('#39#39')' +
        '  + '#39'%'#39') )'
      '            and HOSPI like rtrim('#39#39') + '#39'%'#39
      '            and BUD_SEQNO = 0'
      '        and ISNULL(GUBUN, '#39'1'#39') <> '#39'2'#39
      #9'  '#9'  group by DEPT_CD, REGDTE, SLP_CD, SEQNO'
      #9'  '#9') a, GCPSLPFT b'
      '  where'#9'a.FIS_DTE'#9'= b.FIS_DTE'
      '    and'#9'a.SLP_CD'#9'= b.SLP_CD'
      '    and'#9'a.SEQNO'#9'    = b.SEQNO'
      '    and'#9'a.REGDTE'#9'= b.REGDTE'
      '    and b.EXENM     = '#39'GC2'#39
      '    and'#9'b.ROWNO'#9'= (select MIN(ROWNO) from GCPSLPFT'
      '                    where FIS_DTE  = b.FIS_DTE'
      '                      and SLP_CD   = b.SLP_CD'
      '                      and SEQNO    = b.SEQNO'
      '                      and REGDTE   = b.REGDTE)'
      '    and (a.FIS_DTE + a.SLP_CD + a.SEQNO + a.REGDTE) not in'
      '        (select aa.FIS_DTE + aa.SLP_CD + aa.SEQNO + aa.REGDTE'
      '           from GCPSLPFT  aa, GCCACCTT bb'
      '           where aa.FIS_DTE  = b.FIS_DTE'
      '             and aa.SLP_CD      = '#39'2'#39
      '             and aa.SEQNO  = b.SEQNO'
      '             and aa.REGDTE  = b.REGDTE'
      '             and aa.ACCT_CD     = bb.ACCT_CD'
      
        '             and ( bb.PASS_YN = '#39'Y'#39' or bb.LEASE_YN = '#39'Y'#39' or bb.R' +
        'ENT_YN = '#39'Y'#39'))'
      '  order by b.FIS_DTE, a.SLP_CD, a.SEQNO, a.SLP_ACT_CD')
    Left = 16
    Top = 322
    object CDSet3DEPT_CD: TStringField
      FieldName = 'DEPT_CD'
      Size = 5
    end
    object CDSet3SLP_ACT_CD: TStringField
      FieldName = 'SLP_ACT_CD'
      Size = 2
    end
    object CDSet3FIS_DTE: TStringField
      FieldName = 'FIS_DTE'
      EditMask = '9999-99-99;0;_'
      Size = 8
    end
    object CDSet3REGDTE: TStringField
      FieldName = 'REGDTE'
      EditMask = '9999-99-99;0;_'
      Size = 10
    end
    object CDSet3SLP_CD: TStringField
      FieldName = 'SLP_CD'
      Size = 2
    end
    object CDSet3SEQNO: TStringField
      FieldName = 'SEQNO'
      Size = 3
    end
    object CDSet3FUNDS_KND_CD: TStringField
      FieldName = 'FUNDS_KND_CD'
      Size = 2
    end
    object CDSet3TITLE: TStringField
      FieldName = 'TITLE'
      Size = 100
    end
    object CDSet3D_SUM: TBCDField
      FieldName = 'D_SUM'
      DisplayFormat = '\#,##0'
      Precision = 32
      Size = 2
    end
    object CDSet3C_SUM: TBCDField
      FieldName = 'C_SUM'
      DisplayFormat = '\#,##0'
      Precision = 32
      Size = 2
    end
    object CDSet3VENDOR: TStringField
      FieldName = 'VENDOR'
    end
    object CDSet3CaSAC: TStringField
      DisplayLabel = #52376#47532#45800#44228
      DisplayWidth = 8
      FieldKind = fkCalculated
      FieldName = 'CaSAC'
      Calculated = True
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
      FixedChar = True
      Lookup = True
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
      FixedChar = True
      Lookup = True
    end
    object CDSet3LuDEPT_CD: TStringField
      FieldKind = fkLookup
      FieldName = 'LuDEPT_CD'
      LookupDataSet = GCCmnDMS.CDSetCU
      LookupKeyFields = 'DEPT_CD'
      LookupResultField = 'DEPT_NM'
      KeyFields = 'DEPT_CD'
      LookupCache = True
      FixedChar = True
      Lookup = True
    end
    object CDSet3c_TITLE: TStringField
      FieldKind = fkCalculated
      FieldName = 'c_TITLE'
      Calculated = True
    end
    object CDSet3c_SheetNo: TStringField
      DisplayLabel = #44208#51032#50836#52397#48264#54840
      FieldKind = fkCalculated
      FieldName = 'c_SheetNo'
      Calculated = True
    end
    object CDSet3c_MONEY: TStringField
      FieldKind = fkCalculated
      FieldName = 'c_MONEY'
      Size = 60
      Calculated = True
    end
    object CDSet3c_DEPT: TStringField
      FieldKind = fkCalculated
      FieldName = 'c_DEPT'
      Calculated = True
    end
    object CDSet3BIL_NO: TStringField
      FieldName = 'BIL_NO'
    end
  end
  object CDSetDelta: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    Parameters = <>
    Left = 64
    Top = 453
  end
  object CDSet1: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    CursorType = ctStatic
    LockType = ltReadOnly
    AfterOpen = CDSet1AfterOpen
    BeforeClose = CDSet1BeforeClose
    AfterClose = CDSet1AfterClose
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
      '                                P_VENDOR_CD,'
      '        CHECK_NO,'
      ' '#9#9#39' '#39' '#9'FLAG'
      '   from GCPSLPFT'
      '  where FIS_DTE = '#39'20040420'#39
      '    and REGDTE  = '#39'20040420'#39
      #9'and'#9'SLP_CD  = '#39'2'#39
      #9'and'#9'SEQNO   = '#39'1'#39
      #9'and'#9'DEPT_CD LIKE '#39'%'#39
      '  order by FIS_DTE, SLP_CD, HOSPI, SEQNO, ROWNO')
    Left = 16
    Top = 354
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
      EditMask = '9999-99-99;0;_'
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
    object CDSet1COST_UNT: TStringField
      FieldName = 'COST_UNT'
      Size = 5
    end
    object CDSet1DEPT_CD: TStringField
      FieldName = 'DEPT_CD'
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
      EditFormat = '#0'
      Precision = 16
      Size = 2
    end
    object CDSet1C_MONY: TBCDField
      FieldName = 'C_MONY'
      DisplayFormat = '\###,##0'
      EditFormat = '#0'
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
    object CDSet1BUD_Money: TCurrencyField
      DisplayLabel = #48176#51221#51092#50529
      FieldKind = fkCalculated
      FieldName = 'BUD_Money'
      ReadOnly = True
      DisplayFormat = '\###,##0'
      currency = False
      Calculated = True
    end
    object CDSet1P_VENDOR_CD: TStringField
      FieldName = 'P_VENDOR_CD'
      Size = 5
    end
    object CDSet1LuP_Vendor_CD: TStringField
      DisplayLabel = #44144#47000#52376#47749'('#50896#51109#50857')'
      FieldKind = fkLookup
      FieldName = 'LuP_Vendor_CD'
      LookupDataSet = CDSetVendor_P
      LookupKeyFields = 'VENDOR_CD'
      LookupResultField = 'VENDOR_NM'
      KeyFields = 'P_VENDOR_CD'
      Lookup = True
    end
  end
  object DS1: TDataSource
    DataSet = CDSet1
    OnDataChange = DS1DataChange
    Left = 64
    Top = 354
  end
  object qry_BudCheck: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    CursorType = ctStatic
    Parameters = <>
    Left = 16
    Top = 485
  end
  object CDSetVendor_P: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    Parameters = <>
    SQL.Strings = (
      'SELECT VENDOR_CD,'
      '              VENDOR_NM '
      '  FROM  GEVNDIFTP')
    Left = 64
    Top = 485
    object CDSetVendor_PVENDOR_CD: TStringField
      FieldName = 'VENDOR_CD'
      Size = 5
    end
    object CDSetVendor_PVENDOR_NM: TStringField
      FieldName = 'VENDOR_NM'
      Size = 40
    end
  end
end
