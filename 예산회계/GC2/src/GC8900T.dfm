object GC8900S: TGC8900S
  Left = 132
  Top = 155
  BorderStyle = bsSingle
  Caption = 'GC8900S '#51204#46020#44552' '#51221#49328' '#48372#44256#49436
  ClientHeight = 683
  ClientWidth = 1011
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
    Width = 1011
    Height = 255
    Align = alTop
    TabOrder = 0
    object Label3: TLabel
      Left = 599
      Top = 15
      Width = 48
      Height = 12
      Caption = #49888#52397#48512#49436
    end
    object Label10: TLabel
      Left = 92
      Top = 41
      Width = 48
      Height = 12
      Caption = #51068#47144#48264#54840
    end
    object Label24: TLabel
      Left = 174
      Top = 41
      Width = 18
      Height = 12
      Caption = ' - '
    end
    object Label30: TLabel
      Left = 753
      Top = 41
      Width = 18
      Height = 12
      Caption = ' - '
    end
    object Label4: TLabel
      Left = 91
      Top = 15
      Width = 48
      Height = 12
      Caption = #51089#49457#48512#49436
    end
    object Label5: TLabel
      Left = 229
      Top = 42
      Width = 72
      Height = 12
      Caption = #54924#44228#52376#47532#45800#44228
    end
    object Label8: TLabel
      Left = 440
      Top = 15
      Width = 48
      Height = 12
      Caption = #44208#51032#44396#48516
    end
    object DBGrid3: TDBGrid
      Left = 1
      Top = 70
      Width = 1009
      Height = 184
      Align = alBottom
      DataSource = DS3
      ImeName = #54620#44397#50612'('#54620#44544')'
      Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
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
          FieldName = 'FIS_DTE'
          Title.Alignment = taCenter
          Title.Caption = #51648#52636#50696#51221#51068#51088
          Visible = True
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
          Title.Caption = #54408' '#47749
          Width = 538
          Visible = True
        end
        item
          Color = 14342874
          Expanded = False
          FieldName = 'D_SUM'
          Title.Alignment = taCenter
          Title.Caption = #44552#50529
          Width = 175
          Visible = True
        end>
    end
    object pnl_Hospi: TPanel
      Left = 724
      Top = 238
      Width = 78
      Height = 17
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
      Visible = False
    end
    object pnl_Dept: TPanel
      Left = 802
      Top = 238
      Width = 185
      Height = 17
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
      Visible = False
    end
    object Med_StNo: TMaskEdit
      Left = 151
      Top = 38
      Width = 30
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 3
      TabOrder = 4
      OnKeyPress = EnterKeyPress
    end
    object Med_EdNo: TMaskEdit
      Left = 190
      Top = 38
      Width = 30
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 3
      TabOrder = 5
      OnKeyPress = EnterKeyPress
    end
    object cbo_SlpActCd: TComboBox
      Left = 316
      Top = 38
      Width = 91
      Height = 20
      Style = csDropDownList
      ImeName = #54620#44397#50612'('#54620#44544')'
      ItemHeight = 12
      TabOrder = 6
      OnKeyDown = BackKeyDown
      OnKeyPress = EnterKeyPress
      Items.Strings = (
        #48512#49436#44208#51116
        #50696#49328#48152#47140
        #54924#44228#48152#47140
        #54924#44228#52376#47532
        #51204'    '#52404)
    end
    object Edt_SDept: TEdit
      Left = 658
      Top = 11
      Width = 56
      Height = 20
      CharCase = ecUpperCase
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 5
      TabOrder = 7
      OnChange = Edt_SDeptChange
      OnKeyPress = EnterKeyPress
    end
    object DBLCBoxCU: TDBLookupComboBox
      Left = 714
      Top = 11
      Width = 159
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'DEPT_CD'
      ListField = 'DEPT_NM'
      ListSource = DSCU
      TabOrder = 8
      OnClick = DBLCBoxCUClick
      OnKeyDown = BackKeyDown
      OnKeyPress = EnterKeyPress
    end
    object RBtnReg: TRadioButton
      Left = 473
      Top = 40
      Width = 81
      Height = 17
      Caption = #46321#47197#51068#51088
      Checked = True
      TabOrder = 9
      TabStop = True
      OnClick = RBtnRegClick
      OnKeyPress = EnterKeyPress
    end
    object RBtnFis: TRadioButton
      Left = 552
      Top = 40
      Width = 104
      Height = 17
      Caption = #51648#52636#50696#51221#51068#51088
      TabOrder = 10
      OnClick = RBtnRegClick
      OnKeyPress = EnterKeyPress
    end
    object Dtp_Start: TDateTimePicker
      Left = 658
      Top = 37
      Width = 101
      Height = 20
      Date = 36311.398309606480000000
      Time = 36311.398309606480000000
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 11
      OnChange = Dtp_StartChange
      OnKeyPress = EnterKeyPress
    end
    object Dtp_End: TDateTimePicker
      Left = 771
      Top = 37
      Width = 102
      Height = 20
      Date = 36311.400886805550000000
      Time = 36311.400886805550000000
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 12
      OnKeyPress = EnterKeyPress
    end
    object BitBtnSel: TBitBtn
      Left = 908
      Top = 3
      Width = 85
      Height = 32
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
      TabOrder = 13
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
    object pn_Dept: TPanel
      Left = 149
      Top = 3
      Width = 274
      Height = 32
      BevelOuter = bvNone
      Caption = ' '
      TabOrder = 14
      object dblcombx_Hospi: TDBLookupComboBox
        Left = 233
        Top = 9
        Width = 43
        Height = 20
        ImeName = #54620#44397#50612'('#54620#44544')'
        KeyField = 'DEPT_CD'
        ListField = 'HSP_CLS'
        ListSource = GCCmnDMS.DSCU
        TabOrder = 0
        Visible = False
        OnKeyDown = BackKeyDown
        OnKeyPress = EnterKeyPress
      end
      object dblcombx_Dept: TDBLookupComboBox
        Left = 59
        Top = 9
        Width = 199
        Height = 20
        ImeName = #54620#44397#50612'('#54620#44544')'
        KeyField = 'DEPT_CD'
        ListField = 'DEPT_NM'
        ListSource = GCCmnDMS.DSCU
        TabOrder = 1
        OnClick = dblcombx_DeptClick
        OnKeyDown = BackKeyDown
        OnKeyPress = EnterKeyPress
      end
      object Edt_Dept: TEdit
        Left = 2
        Top = 9
        Width = 56
        Height = 20
        CharCase = ecUpperCase
        ImeName = #54620#44397#50612'('#54620#44544')'
        MaxLength = 5
        TabOrder = 2
        OnChange = Edt_DeptChange
      end
    end
    object DBLCBox06: TDBLookupComboBox
      Left = 498
      Top = 11
      Width = 84
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'CCD'
      ListField = 'CODNAME'
      ListSource = GCCmnDMS.DS06
      TabOrder = 15
      OnKeyPress = EnterKeyPress
    end
    object bbtnDateSelector: TBitBtn
      Left = 874
      Top = 37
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
      TabOrder = 16
      OnClick = bbtnDateSelectorClick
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
      TabOrder = 17
    end
    object BitBtnAllDel: TBitBtn
      Left = 908
      Top = 34
      Width = 85
      Height = 32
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
      TabOrder = 1
      OnClick = BitBtnAllDelClick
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
  object Panel3: TPanel
    Left = 0
    Top = 640
    Width = 1011
    Height = 43
    Align = alBottom
    TabOrder = 1
    object BitBtnEnd: TBitBtn
      Left = 906
      Top = 4
      Width = 85
      Height = 35
      Hint = #54868#47732#51012' '#51333#47308#54633#45768#45796'.'
      Caption = #51333#47308'(&X)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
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
      Top = 4
      Width = 85
      Height = 35
      Hint = #44208#51032#49436#47484' '#45233#51109#51004#47196' '#52636#47141#54633#45768#45796'.'
      Caption = #52636#47141'(&P)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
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
      Left = 820
      Top = 4
      Width = 85
      Height = 35
      Hint = #51077#47141','#49688#51221#54620' '#45236#50857#51012' '#51200#51109#54633#45768#45796'.'
      Caption = #51200#51109'(&S)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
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
    object BitBtnNew: TBitBtn
      Left = 648
      Top = 4
      Width = 85
      Height = 35
      Hint = #51088#47308#47484' '#52628#44032' '#51077#47141#54633#45768#45796'.'
      Caption = #52628#44032'(&I)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 3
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
      Left = 734
      Top = 4
      Width = 85
      Height = 35
      Hint = #49440#53469#46108' '#51088#47308#47484' '#49325#51228#54633#45768#45796'.'
      Caption = #49325#51228'(&D)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 4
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
      Left = 531
      Top = 4
      Width = 117
      Height = 35
      Hint = #49888#44508#47196' '#51204#54364#47484' '#46321#47197#54633#45768#45796'.'
      Caption = #49888#44508#46321#47197
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 5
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
    object BitBtnDes: TBitBtn
      Left = 92
      Top = 4
      Width = 144
      Height = 35
      Caption = #47932#54408#47749#49464#49436#46321#47197
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clMaroon
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 6
      OnClick = BitBtnDesClick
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
      Left = 236
      Top = 4
      Width = 144
      Height = 35
      Caption = #51613#48729' '#50689#49688#51613' '#44288#47532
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
  end
  object Panel4: TPanel
    Left = 0
    Top = 291
    Width = 1011
    Height = 349
    Align = alClient
    BevelOuter = bvNone
    TabOrder = 2
    object DBGrid1: TDBGrid
      Left = 0
      Top = 0
      Width = 764
      Height = 349
      Align = alClient
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      Options = [dgEditing, dgAlwaysShowEditor, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit]
      TabOrder = 0
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -12
      TitleFont.Name = #44404#47548#52404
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
          Width = 24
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
          Width = 46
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
          Width = 47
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
          Width = 111
          Visible = True
        end
        item
          Color = clWhite
          Expanded = False
          FieldName = 'TITLE'
          ImeMode = imSHanguel
          Title.Alignment = taCenter
          Title.Caption = #54408' '#47749
          Title.Font.Charset = HANGEUL_CHARSET
          Title.Font.Color = clWindowText
          Title.Font.Height = -12
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = []
          Width = 270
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
          Width = 110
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
          Width = 113
          Visible = True
        end>
    end
    object Panel7: TPanel
      Left = 764
      Top = 0
      Width = 247
      Height = 349
      Align = alRight
      BevelInner = bvLowered
      BorderWidth = 4
      TabOrder = 1
      object Panel2: TPanel
        Left = 6
        Top = 6
        Width = 235
        Height = 112
        Align = alTop
        Enabled = False
        TabOrder = 0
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
          Top = 7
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
          Top = 71
          Width = 72
          Height = 12
          Alignment = taCenter
          Caption = #51089' '#49457'  '#48512' '#49436
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clNavy
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = []
          ParentFont = False
        end
        object Label23: TLabel
          Left = 6
          Top = 49
          Width = 72
          Height = 12
          Alignment = taCenter
          Caption = #49324'   '#50629'   '#51109
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clNavy
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = []
          ParentFont = False
        end
        object St_RegDte: TPanel
          Left = 101
          Top = 4
          Width = 129
          Height = 21
          BevelInner = bvLowered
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
        object PnlSEQNO: TPanel
          Left = 101
          Top = 25
          Width = 129
          Height = 21
          BevelInner = bvLowered
          BevelOuter = bvLowered
          Color = 14342874
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = []
          ParentFont = False
          TabOrder = 1
        end
        object DBE_DeptCd: TDBEdit
          Left = 101
          Top = 67
          Width = 129
          Height = 20
          CharCase = ecUpperCase
          Color = 14342874
          DataField = 'DEPT_CD'
          DataSource = DS1
          ImeMode = imSAlpha
          ImeName = #54620#44397#50612'('#54620#44544')'
          TabOrder = 2
          OnChange = Edt_IDeptChange
          OnKeyPress = EnterKeyPress
        end
        object DBLCDeptCd: TDBLookupComboBox
          Left = 101
          Top = 88
          Width = 129
          Height = 20
          Color = 14342874
          DataField = 'DEPT_CD'
          DataSource = DS1
          ImeName = #54620#44397#50612'('#54620#44544')'
          KeyField = 'DEPT_CD'
          ListField = 'DEPT_NM'
          ListSource = GCCmnDMS.DSCU
          TabOrder = 3
          OnClick = DBLCBoxCU0Click
          OnKeyPress = EnterKeyPress
        end
        object DBLC_IHospi: TDBLookupComboBox
          Left = 101
          Top = 46
          Width = 129
          Height = 20
          Color = 14342874
          DataField = 'HOSPI'
          DataSource = DS1
          ImeName = #54620#44397#50612'('#54620#44544')'
          KeyField = 'CCD'
          ListField = 'CODNAME'
          ListSource = GCCmnDMS.DS07
          TabOrder = 4
          OnKeyPress = EnterKeyPress
        end
      end
      object pnl_DataArea: TPanel
        Left = 6
        Top = 118
        Width = 235
        Height = 225
        Align = alClient
        TabOrder = 1
        object Label11: TLabel
          Left = 6
          Top = 159
          Width = 81
          Height = 12
          Alignment = taCenter
          Caption = #49345'   '#45824'   '#52376
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clNavy
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label22: TLabel
          Left = 6
          Top = 4
          Width = 78
          Height = 12
          Alignment = taCenter
          Caption = #51648#52636#50696#51221#51068#51088
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clNavy
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label25: TLabel
          Left = 6
          Top = 48
          Width = 80
          Height = 12
          Alignment = taCenter
          Caption = #49888' '#52397'  '#48512' '#49436
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clNavy
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Bevel1: TBevel
          Left = -6
          Top = 128
          Width = 262
          Height = 26
          Style = bsRaised
        end
        object Label7: TLabel
          Left = 6
          Top = 89
          Width = 80
          Height = 12
          Alignment = taCenter
          Caption = #44228' '#51340'  '#48264' '#54840
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clNavy
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label2: TLabel
          Left = 6
          Top = 204
          Width = 82
          Height = 12
          Alignment = taCenter
          Caption = #49457'        '#47749
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clNavy
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label9: TLabel
          Left = 6
          Top = 111
          Width = 80
          Height = 12
          Alignment = taCenter
          Caption = #44288' '#47532'  '#48264' '#54840
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clNavy
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label12: TLabel
          Left = 6
          Top = 25
          Width = 80
          Height = 12
          Alignment = taCenter
          Caption = #49688' '#47161'  '#51068' '#51088
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clNavy
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Dtp_FisDte: TDateTimePicker
          Left = 101
          Top = 1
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
        object Edt_IDept: TDBEdit
          Left = 101
          Top = 43
          Width = 129
          Height = 20
          CharCase = ecUpperCase
          Color = clWhite
          DataField = 'COST_UNT'
          DataSource = DS1
          ImeMode = imSAlpha
          ImeName = #54620#44397#50612'('#54620#44544')'
          TabOrder = 2
          OnChange = Edt_IDeptChange
          OnKeyPress = EnterKeyPress
        end
        object DBLCBoxCU0: TDBLookupComboBox
          Left = 101
          Top = 63
          Width = 129
          Height = 20
          Color = clWhite
          DataField = 'COST_UNT'
          DataSource = DS1
          ImeName = #54620#44397#50612'('#54620#44544')'
          KeyField = 'DEPT_CD'
          ListField = 'DEPT_NM'
          ListSource = DSCU
          TabOrder = 3
          OnClick = DBLCBoxCU0Click
          OnKeyPress = EnterKeyPress
        end
        object Dbe_Vendor: TDBEdit
          Left = 101
          Top = 156
          Width = 129
          Height = 20
          CharCase = ecUpperCase
          Color = clWhite
          DataField = 'VENDOR'
          DataSource = DS1
          ImeMode = imSAlpha
          ImeName = #54620#44397#50612'('#54620#44544')'
          TabOrder = 10
          OnChange = Dbe_VendorChange
          OnKeyPress = EnterKeyPress
        end
        object DBLCBoxVC: TDBLookupComboBox
          Left = 101
          Top = 178
          Width = 129
          Height = 20
          Color = clWhite
          DataField = 'VENDOR'
          DataSource = DS1
          ImeName = #54620#44397#50612'('#54620#44544')'
          TabOrder = 11
          OnClick = DBLCBoxVCClick
          OnKeyPress = EnterKeyPress
        end
        object RBtn2: TRadioButton
          Left = 7
          Top = 135
          Width = 51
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
          TabOrder = 6
          OnClick = RBtn1Click
          OnKeyPress = EnterKeyPress
        end
        object RBtn3: TRadioButton
          Left = 190
          Top = 135
          Width = 50
          Height = 13
          Caption = #44592#53440
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clNavy
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 9
          OnClick = RBtn1Click
          OnKeyPress = EnterKeyPress
        end
        object RBtn1: TRadioButton
          Left = 58
          Top = 135
          Width = 65
          Height = 14
          Caption = #44144#47000#52376
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clNavy
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 7
          OnClick = RBtn1Click
          OnKeyPress = EnterKeyPress
        end
        object RBtn4: TRadioButton
          Left = 125
          Top = 135
          Width = 51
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
          TabOrder = 8
          OnClick = RBtn1Click
          OnKeyPress = EnterKeyPress
        end
        object DBE_COMMENTS: TDBEdit
          Left = 101
          Top = 200
          Width = 128
          Height = 20
          DataField = 'COMMENTS'
          DataSource = DS1
          ImeMode = imSHanguel
          ImeName = #54620#44397#50612'('#54620#44544')'
          TabOrder = 12
          OnKeyPress = EnterKeyPress
        end
        object DBE_MGTNO: TDBEdit
          Left = 101
          Top = 106
          Width = 129
          Height = 20
          DataField = 'MGTNO'
          DataSource = DS1
          Enabled = False
          ImeName = #54620#44397#50612'('#54620#44544')'
          TabOrder = 5
          OnKeyPress = EnterKeyPress
        end
        object DBE_ACCNO: TDBEdit
          Left = 101
          Top = 85
          Width = 129
          Height = 20
          DataField = 'ACCNO'
          DataSource = DS1
          Enabled = False
          ImeName = #54620#44397#50612'('#54620#44544')'
          TabOrder = 4
        end
        object Dtp_AcceptDte: TDateTimePicker
          Left = 101
          Top = 22
          Width = 129
          Height = 20
          Date = 36304.452002430550000000
          Time = 36304.452002430550000000
          Color = clWhite
          ImeName = #54620#44397#50612'('#54620#44544')'
          TabOrder = 1
          OnClick = Dtp_AcceptDteChange
          OnChange = Dtp_AcceptDteChange
          OnKeyPress = EnterKeyPress
        end
      end
    end
  end
  object Panel5: TPanel
    Left = 0
    Top = 255
    Width = 1011
    Height = 36
    Align = alTop
    TabOrder = 3
    object Label6: TLabel
      Left = 457
      Top = 11
      Width = 52
      Height = 12
      Alignment = taRightJustify
      Caption = #54633#44228#44552#50529
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clPurple
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object pnl_Jjung: TPanel
      Left = 159
      Top = 8
      Width = 75
      Height = 21
      Alignment = taRightJustify
      BevelOuter = bvNone
      Color = clSilver
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clSilver
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 6
      Visible = False
    end
    object pnl_DSum: TPanel
      Left = 515
      Top = 7
      Width = 113
      Height = 21
      Alignment = taRightJustify
      BevelInner = bvLowered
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
    object Pnl_CSum: TPanel
      Left = 628
      Top = 7
      Width = 113
      Height = 21
      Alignment = taRightJustify
      BevelInner = bvLowered
      BevelOuter = bvLowered
      Color = 14342874
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 1
    end
    object BitBtn2: TBitBtn
      Left = 850
      Top = 3
      Width = 144
      Height = 29
      Hint = #44228#51221#44284#47785#53076#46300#47484' '#47784#47476#49892' '#44221#50864' '#49440#53469#54644#51452#49901#49884#50836
      Caption = #44228#51221#44284#47785#51312#54924
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clRed
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 2
      Visible = False
      OnClick = BitBtn1Click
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
    object Pnl_Ban: TPanel
      Left = 80
      Top = 9
      Width = 75
      Height = 21
      Alignment = taRightJustify
      BevelOuter = bvNone
      Color = clSilver
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clSilver
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 3
      Visible = False
    end
    object Pnl_Chung: TPanel
      Left = 2
      Top = 9
      Width = 75
      Height = 21
      Alignment = taRightJustify
      BevelOuter = bvNone
      Color = clSilver
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clSilver
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 4
      Visible = False
    end
    object Pnl_Kjung: TPanel
      Left = 238
      Top = 9
      Width = 75
      Height = 21
      Alignment = taRightJustify
      BevelOuter = bvNone
      Color = clSilver
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clSilver
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 5
      Visible = False
    end
    object Panel8: TPanel
      Left = 323
      Top = 1
      Width = 124
      Height = 29
      BevelOuter = bvNone
      Enabled = False
      TabOrder = 7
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
  end
  object DS3: TDataSource
    DataSet = CDSet3
    OnDataChange = DS3DataChange
    Left = 137
    Top = 97
  end
  object DS1: TDataSource
    DataSet = CDSet1
    OnDataChange = DS1DataChange
    Left = 89
    Top = 358
  end
  object DSCU: TDataSource
    DataSet = CDSetCU
    Left = 48
    Top = 512
  end
  object DSVC: TDataSource
    DataSet = CDSetVC
    Left = 48
    Top = 544
  end
  object Timer1: TTimer
    Enabled = False
    OnTimer = Timer1Timer
    Left = 24
    Top = 426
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
    Left = 20
    Top = 473
  end
  object CDSetDelta: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    Parameters = <>
    Left = 58
    Top = 474
  end
  object CDSetCU: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    Parameters = <>
    Left = 24
    Top = 513
  end
  object CDSet3: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    LockType = ltBatchOptimistic
    OnCalcFields = CDSet3CalcFields
    Parameters = <>
    SQL.Strings = (
      ' select /*+ index_asc(b PK_GCPSLPFT) */'
      '        a.DEPT_CD        DEPT_CD,'
      '        a.SLP_ACT_CD     SLP_ACT_CD,'
      '        b.FIS_DTE        FIS_DTE,'
      '        a.REGDTE         REGDTE,'
      '        a.SLP_CD         SLP_CD,'
      '        b.BIL_NO           BIL_NO,'
      '        a.SEQNO          SEQNO,'
      '        b.FUNDS_KND_CD   FUNDS_KND_CD,'
      
        '        (CASE a.COUNTS WHEN 0 THEN b.TITLE ELSE b.TITLE END) TIT' +
        'LE,'
      '        a.D_SUM          D_SUM,'
      '        a.C_SUM          C_SUM,'
      '        b.VENDOR         VENDOR'
      '   from ('
      '            select DEPT_CD,'
      '                   max(SLP_ACT_CD) SLP_ACT_CD,'
      '                   REGDTE  ,'
      '                   SLP_CD  ,'
      '                   SEQNO   ,'
      '                   max(ACCT_CD)    ACCT_CD,'
      '                   min(FIS_DTE)    FIS_DTE,'
      
        '                   SUM(CASE SLP_CD+'#39' '#39'+ACCT_CD WHEN '#39'1 11113'#39' TH' +
        'EN 0'
      
        '                                               WHEN '#39'1 11111'#39' TH' +
        'EN 0 ELSE 1 END) COUNTS,'
      '                   sum(D_MONY) D_SUM,'
      '                   sum(C_MONY) C_SUM'
      '              from GCPSLPFT'
      '             where FIS_DTE between '#39'0'#39' AND '#39'9'#39
      '               and SLP_CD = '#39'2'#39
      '               and SEQNO between '#39'0'#39' AND '#39'9'#39
      '               and SLP_ACT_CD between '#39'0'#39' AND '#39'9'#39
      '               and REGDTE between '#39'0'#39' AND '#39'9'#39
      
        '               and ( (COST_UNT IS NULL) OR (COST_UNT like '#39'%'#39' + ' +
        'rtrim('#39#39')) )'
      
        '               and ( (DEPT_CD  IS NULL) OR (DEPT_CD  like '#39'%'#39' + ' +
        'rtrim('#39#39'))  )'
      '               and HOSPI like rtrim('#39#39') + '#39'%'#39
      '             group by DEPT_CD, REGDTE, SLP_CD, SEQNO'
      '         ) a, GCPSLPFT b'
      '  where a.FIS_DTE = b.FIS_DTE'
      '    and a.SLP_CD  = b.SLP_CD'
      '    and a.SEQNO   = b.SEQNO'
      '    and a.REGDTE  = b.REGDTE'
      '    and b.EXENM   = '#39'GC2'#39
      '    and b.ACCT_CD = '#39'11291'#39
      '    and ( b.SEQNO   = (select MIN(SEQNO) from GCPSLPFT'
      '                       where FIS_DTE  = b.FIS_DTE'
      '                         and SLP_CD   = b.SLP_CD'
      '                         and SEQNO    = b.SEQNO'
      '                         and REGDTE   = b.REGDTE) )'
      '    and ( a.FIS_DTE+a.SLP_CD+a.SEQNO+a.REGDTE) not in'
      '        ( select aa.FIS_DTE+aa.SLP_CD+aa.SEQNO+aa.REGDTE'
      '            from GCPSLPFT  aa, GCCACCTT bb'
      '           where aa.FIS_DTE     = b.FIS_DTE'
      '             and aa.SLP_CD      = '#39'2'#39
      '             and aa.SEQNO       = b.SEQNO'
      '             and aa.REGDTE      = b.REGDTE'
      '             and aa.ACCT_CD     = bb.ACCT_CD'
      
        '             and ( bb.PASS_YN = '#39'Y'#39' or bb.LEASE_YN = '#39'Y'#39' or bb.R' +
        'ENT_YN = '#39'Y'#39') )'
      '  order by b.FIS_DTE, a.SLP_CD, a.SEQNO, a.SLP_ACT_CD')
    Left = 56
    Top = 96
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
    object CDSet3c_TITLE: TStringField
      FieldKind = fkCalculated
      FieldName = 'c_TITLE'
      Calculated = True
    end
    object CDSet3c_SheetNo: TStringField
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
    object CDSet3PRESI: TStringField
      FieldKind = fkLookup
      FieldName = 'PRESI'
      LookupDataSet = GCCmnDMS.CDSetVC
      LookupKeyFields = 'BIZSNO'
      LookupResultField = 'PRESI'
      KeyFields = 'VENDOR'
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
      Lookup = True
    end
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
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 2
    end
    object CDSet3C_SUM: TBCDField
      FieldName = 'C_SUM'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 2
    end
    object CDSet3VENDOR: TStringField
      FieldName = 'VENDOR'
    end
    object CDSet3BIL_NO: TStringField
      FieldName = 'BIL_NO'
    end
  end
  object CDSetVC: TADOQuery
    Parameters = <>
    Left = 24
    Top = 542
  end
  object CDSet1: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    CursorType = ctStatic
    LockType = ltReadOnly
    AfterClose = CDSet1AfterClose
    BeforePost = CDSet1BeforePost
    AfterScroll = CDSet1AfterScroll
    OnCalcFields = CDSet1CalcFields
    OnNewRecord = CDSet1NewRecord
    Parameters = <>
    SQL.Strings = (
      ' select FIS_DTE            FIS_DTE      ,'
      '        SLP_CD             SLP_CD       ,'
      '        SEQNO              SEQNO        ,'
      '        ROWNO              ROWNO        ,'
      '        HOSPI              HOSPI        ,'
      '        VALID              VALID        ,'
      '        DET_REQ_NO         DET_REQ_NO   ,'
      '        BUD_AGRE_NO        BUD_AGRE_NO  ,'
      '        ACCT_CD            ACCT_CD      ,'
      '        DEPT_CD            DEPT_CD      ,'
      '        COST_UNT           COST_UNT     ,'
      '        OCC_DTE            OCC_DTE      ,'
      '        REGDTE             REGDTE       ,'
      '        REG_USR            REG_USR      ,'
      '        UPDT_DTE           UPDT_DTE     ,'
      '        UPDTPS             UPDTPS       ,'
      '        FUNDS_KND_CD       FUNDS_KND_CD ,'
      '        ISNULL(D_MONY, 0)  D_MONY       ,'
      '        ISNULL(C_MONY, 0)  C_MONY       ,'
      '        FUNDS_CD           FUNDS_CD     ,'
      '        RPLC_SLPNO         RPLC_SLPNO   ,'
      '        SLP_ACT_CD         SLP_ACT_CD   ,'
      '        TITLE              TITLE        ,'
      '        VENDOR             VENDOR       ,'
      '        BNK_CD             BNK_CD       ,'
      '        ACCNO              ACCNO        ,'
      '        MGTNO              MGTNO        ,'
      '        BIL_CD             BIL_CD       ,'
      '        BIL_NO             BIL_NO       ,'
      '        CUR_CD             CUR_CD       ,'
      '        EXC_RAT            EXC_RAT      ,'
      '        SDTE               SDTE         ,'
      '        EDTE               EDTE         ,'
      '        COMMENTS           COMMENTS     ,'
      '        SVG_TRS_CD         SVG_TRS_CD   ,'
      '        MGTITEM1           MGTITEM1     ,'
      '        MGTITEM2           MGTITEM2     ,'
      '        MGTITEM3           MGTITEM3     ,'
      '        CHECK_NO           CHECK_NO     ,'
      '        ACCEPT_DTE       ACCEPT_DTE,'
      '        '#39' '#39'                FLAG'
      '   from GCPSLPFT'
      '  where FIS_DTE like '#39'%'#39
      '    and REGDTE  like '#39'%'#39
      '    and SEQNO like '#39'%'#39
      '    and SLP_CD   = '#39#39
      '    and DEPT_CD  = '#39#39
      '  order by FIS_DTE, SLP_CD, SEQNO, ROWNO')
    Left = 32
    Top = 358
    object CDSet1CaRowNo: TIntegerField
      DisplayLabel = #54665
      DisplayWidth = 3
      FieldKind = fkCalculated
      FieldName = 'CaRowNo'
      ReadOnly = True
      Calculated = True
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
      Size = 40
      Lookup = True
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
      DisplayFormat = '#,##0'
      EditFormat = '0'
      Precision = 16
      Size = 2
    end
    object CDSet1C_MONY: TBCDField
      FieldName = 'C_MONY'
      DisplayFormat = '#,##0'
      EditFormat = '0'
      Precision = 16
      Size = 2
    end
    object CDSet1FUNDS_CD: TStringField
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
    object CDSet1ACCEPT_DTE: TStringField
      FieldName = 'ACCEPT_DTE'
      Size = 8
    end
  end
  object qry_BudCheck: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    CursorType = ctStatic
    Parameters = <>
    Left = 256
    Top = 405
  end
end
