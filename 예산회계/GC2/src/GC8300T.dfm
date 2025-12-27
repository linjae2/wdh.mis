object GC8300S: TGC8300S
  Left = 251
  Top = 71
  BorderStyle = bsSingle
  Caption = 'GC8300S  '#49688#51077#44552' '#48120#54869#51064' '#45236#50669
  ClientHeight = 661
  ClientWidth = 999
  Color = clBtnFace
  DefaultMonitor = dmDesktop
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
  object Splitter1: TSplitter
    Left = 0
    Top = 285
    Width = 999
    Height = 6
    Cursor = crVSplit
    Align = alBottom
    Beveled = True
  end
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 999
    Height = 42
    Align = alTop
    TabOrder = 0
    object Label1: TLabel
      Left = 590
      Top = 14
      Width = 48
      Height = 12
      Caption = #51077#44552#51068#51088
    end
    object Label2: TLabel
      Left = 740
      Top = 14
      Width = 18
      Height = 12
      Caption = ' - '
    end
    object Label4: TLabel
      Left = 8
      Top = 14
      Width = 48
      Height = 12
      Caption = #51089#49457#48512#49436
    end
    object DTP1: TDateTimePicker
      Left = 651
      Top = 10
      Width = 88
      Height = 20
      Date = 36173.569006481480000000
      Time = 36173.569006481480000000
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 1
    end
    object DTP2: TDateTimePicker
      Left = 759
      Top = 10
      Width = 88
      Height = 20
      Date = 36173.569006481480000000
      Time = 36173.569006481480000000
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 2
    end
    object BitBtnSel: TBitBtn
      Left = 906
      Top = 6
      Width = 85
      Height = 30
      Hint = #51312#44148#50640' '#47582#45716' '#51088#47308#47484' '#51312#54924#54616#44256' '#50630#51004#47732' '#49888#44508#46321#47197#54624#49688' '#51080#49845#45768#45796'.'
      Caption = #51312#54924'(&F)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlue
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 3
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
    object rg_ConfYn: TRadioGroup
      Left = 322
      Top = 2
      Width = 250
      Height = 32
      Columns = 2
      ItemIndex = 1
      Items.Strings = (
        #44032#49688#44552#45236#50669
        #51068#48152#48120#54869#51064#45236#50669)
      TabOrder = 0
      OnClick = rg_ConfYnClick
    end
    object pnl_Hospi: TPanel
      Left = 66
      Top = 10
      Width = 69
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
      TabOrder = 4
    end
    object pnl_Dept: TPanel
      Left = 135
      Top = 10
      Width = 162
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
      TabOrder = 5
    end
    object bbtnDateSelector: TBitBtn
      Left = 849
      Top = 10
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
      TabOrder = 6
      OnClick = bbtnDateSelectorClick
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 616
    Width = 999
    Height = 45
    Align = alBottom
    TabOrder = 1
    object BitBtnIncome: TBitBtn
      Left = 7
      Top = 6
      Width = 169
      Height = 35
      Hint = #49688#51077#44208#51032#44288#47532' '#54868#47732#51012' '#46916#50881#45768#45796'.'
      Caption = #49688#51077#44208#51032#49436#51312#54924'(&S)'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      OnClick = BitBtnIncomeClick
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
      Left = 596
      Top = 5
      Width = 100
      Height = 35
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
    object BitBtnDel: TBitBtn
      Left = 695
      Top = 5
      Width = 100
      Height = 35
      Hint = #49440#53469#46108' '#51088#47308#47484' '#49325#51228#54633#45768#45796'.'
      Caption = #49325#51228'(&D)'
      Enabled = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 3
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
    object BitBtnSav: TBitBtn
      Left = 794
      Top = 5
      Width = 100
      Height = 35
      Hint = #51077#47141','#49688#51221#54620' '#45236#50857#51012' '#51200#51109#54633#45768#45796'.'
      Caption = #51200#51109'(&S)'
      Enabled = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 4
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
    object BitBtn2: TBitBtn
      Left = 176
      Top = 6
      Width = 169
      Height = 35
      Hint = #44228#51221#44284#47785#53076#46300#47484' '#47784#47476#49892' '#44221#50864' '#49440#53469#54644#51452#49901#49884#50836
      Caption = #44228#51221#44284#47785#51312#54924'/'#49341#51077
      Enabled = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 5
      Visible = False
      OnClick = BitBtn2Click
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
    object BitBtnEnd: TBitBtn
      Left = 893
      Top = 5
      Width = 100
      Height = 35
      Hint = #51089#50629#51012' '#51333#47308#54633#45768#45796'.'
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
  end
  object Panel5: TPanel
    Left = 0
    Top = 291
    Width = 999
    Height = 35
    Align = alBottom
    TabOrder = 2
    object Label5: TLabel
      Left = 420
      Top = 12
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
    object Label6: TLabel
      Left = 41
      Top = 12
      Width = 94
      Height = 12
      Caption = '11113 '#44228#51221#44552#50529
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clPurple
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label8: TLabel
      Left = 8
      Top = 8
      Width = 48
      Height = 12
      Caption = 'COST_UNT'
      FocusControl = DBEdit1
      Visible = False
    end
    object Pnl_DSum: TPanel
      Left = 485
      Top = 9
      Width = 124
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
    object pnl_CSum: TPanel
      Left = 609
      Top = 9
      Width = 124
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
    object BitBtnGa: TBitBtn
      Left = 840
      Top = 5
      Width = 151
      Height = 26
      Hint = #51312#44148#50640' '#47582#45716' '#51088#47308#47484' '#51312#54924#54616#44256' '#50630#51004#47732' '#49888#44508#46321#47197#54624#49688' '#51080#49845#45768#45796'.'
      Caption = #49688#51077#44208#51032#46321#47197'(&I)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clMaroon
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 2
      Visible = False
      OnClick = BitBtnGaClick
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
    object pnl_Mony: TPanel
      Left = 152
      Top = 9
      Width = 122
      Height = 21
      Alignment = taRightJustify
      BevelInner = bvLowered
      BevelOuter = bvLowered
      Color = 14342874
      TabOrder = 3
    end
    object DBEdit1: TDBEdit
      Left = 8
      Top = 24
      Width = 64
      Height = 20
      DataField = 'COST_UNT'
      DataSource = DS1
      ImeName = 'Microsoft IME 2003'
      TabOrder = 4
      Visible = False
    end
  end
  object Panel3: TPanel
    Left = 0
    Top = 326
    Width = 999
    Height = 290
    Align = alBottom
    TabOrder = 3
    object DBGrid1: TDBGrid
      Left = 1
      Top = 1
      Width = 739
      Height = 288
      Align = alClient
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      Options = [dgEditing, dgAlwaysShowEditor, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit]
      TabOrder = 0
      TitleFont.Charset = HANGEUL_CHARSET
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
          Width = 31
          Visible = True
        end
        item
          Color = 14342874
          Expanded = False
          FieldName = 'LuHOSPI'
          ReadOnly = True
          Title.Alignment = taCenter
          Title.Caption = #49324#50629#51109
          Width = 53
          Visible = True
        end
        item
          ButtonStyle = cbsEllipsis
          Color = clWhite
          Expanded = False
          FieldName = 'ACCT_CD'
          Title.Alignment = taCenter
          Title.Caption = #44228#51221
          Width = 52
          Visible = True
        end
        item
          Color = clWhite
          Expanded = False
          FieldName = 'LuACCT_CD'
          Title.Alignment = taCenter
          Width = 120
          Visible = True
        end
        item
          Color = clWhite
          Expanded = False
          FieldName = 'TITLE'
          ImeMode = imSHanguel
          Title.Alignment = taCenter
          Title.Caption = #54408#47749
          Width = 210
          Visible = True
        end
        item
          Color = clWhite
          Expanded = False
          FieldName = 'D_MONY'
          Title.Alignment = taCenter
          Title.Caption = #52264#48320#44552#50529
          Width = 122
          Visible = True
        end
        item
          Color = clWhite
          Expanded = False
          FieldName = 'C_MONY'
          Title.Alignment = taCenter
          Title.Caption = #45824#48320#44552#50529
          Width = 122
          Visible = True
        end>
    end
    object Panel6: TPanel
      Left = 740
      Top = 1
      Width = 258
      Height = 288
      Align = alRight
      BevelOuter = bvNone
      BorderWidth = 4
      TabOrder = 1
      object Panel4: TPanel
        Left = 4
        Top = 4
        Width = 250
        Height = 139
        Align = alTop
        Enabled = False
        TabOrder = 0
        object Label31: TLabel
          Left = 11
          Top = 30
          Width = 72
          Height = 12
          Caption = #51068' '#47144'  '#48264' '#54840
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clNavy
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = []
          ParentFont = False
        end
        object Label29: TLabel
          Left = 11
          Top = 7
          Width = 72
          Height = 12
          Caption = #46321' '#47197'  '#51068' '#51088
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clNavy
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = []
          ParentFont = False
        end
        object Label7: TLabel
          Left = 11
          Top = 74
          Width = 72
          Height = 12
          Caption = #51089' '#49457'  '#48512' '#49436
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clNavy
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = []
          ParentFont = False
        end
        object Label23: TLabel
          Left = 11
          Top = 51
          Width = 72
          Height = 12
          Caption = #49324'   '#50629'   '#51109
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clNavy
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = []
          ParentFont = False
        end
        object Label22: TLabel
          Left = 11
          Top = 118
          Width = 72
          Height = 12
          Alignment = taRightJustify
          Caption = #49688' '#51077'  '#51068' '#51088
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clNavy
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = []
          ParentFont = False
        end
        object St_RegDte: TPanel
          Left = 90
          Top = 4
          Width = 153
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
          TabOrder = 0
        end
        object PnlSEQNO: TPanel
          Left = 90
          Top = 26
          Width = 153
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
          TabOrder = 1
        end
        object DBE_DeptCd: TDBEdit
          Left = 90
          Top = 70
          Width = 153
          Height = 20
          CharCase = ecUpperCase
          Color = 14342874
          DataField = 'DEPT_CD'
          DataSource = DS1
          ImeMode = imSAlpha
          ImeName = #54620#44397#50612'('#54620#44544')'
          ReadOnly = True
          TabOrder = 2
        end
        object DBLCDeptCd: TDBLookupComboBox
          Left = 90
          Top = 92
          Width = 153
          Height = 20
          Color = 14342874
          DataField = 'DEPT_CD'
          DataSource = DS1
          ImeName = #54620#44397#50612'('#54620#44544')'
          KeyField = 'DEPT_CD'
          ListField = 'DEPT_NM'
          ListSource = DSCU
          ReadOnly = True
          TabOrder = 3
        end
        object DBLC_IHospi: TDBLookupComboBox
          Left = 90
          Top = 48
          Width = 153
          Height = 20
          Color = 14342874
          DataField = 'HOSPI'
          DataSource = DS1
          ImeName = #54620#44397#50612'('#54620#44544')'
          KeyField = 'CCD'
          ListField = 'CODNAME'
          ListSource = GCCmnDMS.DS07
          ReadOnly = True
          TabOrder = 4
        end
        object Dtp_FisDte: TDateTimePicker
          Left = 90
          Top = 115
          Width = 154
          Height = 20
          Date = 36304.452002430550000000
          Time = 36304.452002430550000000
          Color = 14342874
          ImeName = #54620#44397#50612'('#54620#44544')'
          TabOrder = 5
          OnKeyPress = EnterKeyPress
        end
      end
      object Pnl_DataArea: TPanel
        Left = 4
        Top = 143
        Width = 250
        Height = 150
        Align = alTop
        Enabled = False
        TabOrder = 1
        object Label11: TLabel
          Left = 11
          Top = 81
          Width = 67
          Height = 12
          Caption = #49345'  '#45824'  '#52376
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clNavy
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label25: TLabel
          Left = 11
          Top = 5
          Width = 73
          Height = 12
          Caption = #49888' '#52397' '#48512' '#49436
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clNavy
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label3: TLabel
          Left = 11
          Top = 126
          Width = 68
          Height = 12
          Caption = #49457'      '#47749
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clNavy
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Bevel1: TBevel
          Left = 5
          Top = 47
          Width = 243
          Height = 30
          Style = bsRaised
        end
        object Edt_IDept: TDBEdit
          Left = 90
          Top = 2
          Width = 155
          Height = 20
          CharCase = ecUpperCase
          Color = clWhite
          DataField = 'COST_UNT'
          DataSource = DS1
          ImeMode = imSAlpha
          ImeName = #54620#44397#50612'('#54620#44544')'
          TabOrder = 0
          OnChange = Edt_IDeptChange
          OnKeyPress = EnterKeyPress
        end
        object DBLCBoxCU0: TDBLookupComboBox
          Left = 90
          Top = 24
          Width = 155
          Height = 20
          Color = clWhite
          DataField = 'COST_UNT'
          DataSource = DS1
          ImeName = #54620#44397#50612'('#54620#44544')'
          KeyField = 'DEPT_CD'
          ListField = 'DEPT_NM'
          ListSource = DSCU
          TabOrder = 1
          OnClick = DBLCBoxCU0Click
          OnKeyPress = EnterKeyPress
        end
        object Dbe_Vendor: TDBEdit
          Left = 90
          Top = 78
          Width = 155
          Height = 20
          CharCase = ecUpperCase
          Color = clWhite
          DataField = 'VENDOR'
          DataSource = DS1
          ImeMode = imSAlpha
          ImeName = #54620#44397#50612'('#54620#44544')'
          TabOrder = 2
          OnChange = Dbe_VendorChange
          OnKeyPress = EnterKeyPress
        end
        object DBLCBoxVC: TDBLookupComboBox
          Left = 90
          Top = 100
          Width = 155
          Height = 20
          Color = clWhite
          DataField = 'VENDOR'
          DataSource = DS1
          ImeName = #54620#44397#50612'('#54620#44544')'
          TabOrder = 3
          OnClick = DBLCBoxVCClick
          OnKeyPress = EnterKeyPress
        end
        object DBE_COMMENTS: TDBEdit
          Left = 90
          Top = 122
          Width = 155
          Height = 20
          DataField = 'COMMENTS'
          DataSource = DS1
          ImeMode = imSHanguel
          ImeName = #54620#44397#50612'('#54620#44544')'
          TabOrder = 4
          OnKeyPress = EnterKeyPress
        end
        object RBtn2: TRadioButton
          Left = 12
          Top = 55
          Width = 51
          Height = 15
          Caption = #48512#49436
          Checked = True
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clNavy
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 5
          TabStop = True
          OnClick = RBtn1Click
          OnKeyPress = EnterKeyPress
        end
        object RBtn1: TRadioButton
          Left = 62
          Top = 55
          Width = 65
          Height = 16
          Caption = #44144#47000#52376
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clNavy
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 6
          OnClick = RBtn1Click
          OnKeyPress = EnterKeyPress
        end
        object RBtn4: TRadioButton
          Left = 132
          Top = 55
          Width = 50
          Height = 17
          Caption = #44060#51064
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
        object RBtn3: TRadioButton
          Left = 185
          Top = 55
          Width = 52
          Height = 15
          Caption = #44592#53440
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clNavy
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 8
          OnClick = RBtn1Click
          OnKeyPress = EnterKeyPress
        end
      end
    end
  end
  object Panel7: TPanel
    Left = 0
    Top = 42
    Width = 999
    Height = 243
    Align = alClient
    BevelInner = bvLowered
    BorderWidth = 4
    TabOrder = 4
    object DBGrid: TDBGrid
      Left = 6
      Top = 6
      Width = 987
      Height = 231
      Align = alClient
      BorderStyle = bsNone
      DataSource = DS2
      ImeName = #54620#44397#50612'('#54620#44544')'
      Options = [dgEditing, dgAlwaysShowEditor, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
      TabOrder = 0
      TitleFont.Charset = HANGEUL_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -12
      TitleFont.Name = #44404#47548#52404
      TitleFont.Style = []
      OnKeyPress = DBGridKeyPress
      Columns = <
        item
          Color = 14342874
          Expanded = False
          FieldName = 'CaSeqNo'
          ReadOnly = True
          Title.Alignment = taCenter
          Width = 31
          Visible = True
        end
        item
          Alignment = taCenter
          Color = 14342874
          Expanded = False
          FieldName = 'IDTE'
          ReadOnly = True
          Title.Alignment = taCenter
          Title.Caption = #51077#44552#51068#51088
          Width = 88
          Visible = True
        end
        item
          Color = 14342874
          Expanded = False
          FieldName = 'INNAME'
          ReadOnly = True
          Title.Alignment = taCenter
          Title.Caption = #51077#44552#52376
          Width = 161
          Visible = True
        end
        item
          Color = 14342874
          Expanded = False
          FieldName = 'MONY'
          ReadOnly = True
          Title.Alignment = taCenter
          Title.Caption = #44552#50529
          Width = 152
          Visible = True
        end
        item
          Color = 14342874
          Expanded = False
          FieldName = 'LuBNK_CD'
          ReadOnly = True
          Title.Alignment = taCenter
          Width = 120
          Visible = True
        end
        item
          Alignment = taCenter
          Color = 14342874
          Expanded = False
          FieldName = 'ACCNO'
          ReadOnly = True
          Title.Alignment = taCenter
          Title.Caption = #44228#51340#48264#54840
          Width = 129
          Visible = True
        end
        item
          Alignment = taCenter
          Color = 14342874
          Expanded = False
          FieldName = 'CaHOSPI'
          ReadOnly = True
          Title.Alignment = taCenter
          Title.Caption = #49324#50629#51109
          Width = 84
          Visible = True
        end
        item
          Alignment = taCenter
          Color = 14342874
          Expanded = False
          FieldName = 'CaDEPT'
          ReadOnly = True
          Title.Alignment = taCenter
          Title.Caption = #54869#51064#48512#49436
          Width = 95
          Visible = True
        end
        item
          Alignment = taCenter
          Color = clWhite
          Expanded = False
          FieldName = 'CONF_DTE'
          Title.Alignment = taCenter
          Title.Caption = #54869#51064#51068#51088
          Width = 91
          Visible = True
        end>
    end
  end
  object DS2: TDataSource
    DataSet = CDSet2
    Left = 39
    Top = 232
  end
  object Timer1: TTimer
    Enabled = False
    OnTimer = Timer1Timer
    Left = 12
    Top = 509
  end
  object CDSet2: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    BeforeInsert = CDSet2BeforeInsert
    BeforePost = CDSet2BeforePost
    AfterPost = CDSet2AfterPost
    OnCalcFields = CDSet2CalcFields
    Parameters = <
      item
        Name = 'iIDTE1'
        DataType = ftString
        Size = -1
        Value = ''
      end
      item
        Name = 'iIDTE2'
        DataType = ftString
        Size = -1
        Value = ''
      end
      item
        Name = 'iCONF_YN'
        DataType = ftString
        Size = -1
        Value = ''
      end>
    SQL.Strings = (
      'select IDTE'#9','
      '       SEQNO'#9','
      '       ACCNO'#9','
      '       MONY'#9','
      '       INNAME'#9','
      '       IN_BNK'#9','
      '       FIS_DTE'#9','
      '       CONF_DTE,'
      '       CONF_YN,'
      '       CONF_DEPT,'
      '       SLP_NO,'
      '       REG_USR'
      '  from GCSLNFIT'
      ' where IDTE between :iIDTE1 and :iIDTE2'
      '   and CONF_YN = :iCONF_YN'
      '   and CONF_DTE IS NULL'
      ' order by IDTE')
    Left = 8
    Top = 232
    object CDSet2IDTE: TStringField
      FieldName = 'IDTE'
      EditMask = '9999-99-99;0;'
      Size = 10
    end
    object CDSet2SEQNO: TIntegerField
      FieldName = 'SEQNO'
    end
    object CDSet2ACCNO: TStringField
      FieldName = 'ACCNO'
      Size = 22
    end
    object CDSet2MONY: TBCDField
      FieldName = 'MONY'
      DisplayFormat = '\#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet2INNAME: TStringField
      FieldName = 'INNAME'
    end
    object CDSet2IN_BNK: TStringField
      FieldName = 'IN_BNK'
      Size = 2
    end
    object CDSet2FIS_DTE: TStringField
      FieldName = 'FIS_DTE'
      EditMask = '9999-99-99;0;'
      Size = 8
    end
    object CDSet2CONF_DTE: TStringField
      FieldName = 'CONF_DTE'
      EditMask = '9999-99-99;0;_'
      Size = 10
    end
    object CDSet2CONF_YN: TStringField
      FieldName = 'CONF_YN'
      Size = 1
    end
    object CDSet2CONF_DEPT: TStringField
      FieldName = 'CONF_DEPT'
      Size = 5
    end
    object CDSet2SLP_NO: TStringField
      FieldName = 'SLP_NO'
      Size = 13
    end
    object CDSet2REG_USR: TStringField
      FieldName = 'REG_USR'
      Size = 5
    end
    object CDSet2CaSeqNo: TIntegerField
      DisplayLabel = #48264#54840
      FieldKind = fkCalculated
      FieldName = 'CaSeqNo'
      Calculated = True
    end
    object CDSet2LuBNK_CD: TStringField
      DisplayLabel = #51077#44552#51008#54665
      FieldKind = fkLookup
      FieldName = 'LuBNK_CD'
      LookupDataSet = GCCmnDMS.CDSet08
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'IN_BNK'
      LookupCache = True
      Lookup = True
    end
    object CDSet2CaDEPT: TStringField
      FieldKind = fkCalculated
      FieldName = 'CaDEPT'
      Size = 50
      Calculated = True
    end
    object CDSet2CaHOSPI: TStringField
      FieldKind = fkCalculated
      FieldName = 'CaHOSPI'
      Calculated = True
    end
  end
  object CDSet1: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    CursorType = ctStatic
    LockType = ltBatchOptimistic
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
      '                                P_VENDOR_CD,'
      ' '#9#9#39' '#39' '#9'FLAG'
      '   from GCPSLPFT'
      '  where FIS_DTE = '#39'20040420'#39
      '    and REGDTE  = '#39'20040420'#39
      #9'and'#9'SLP_CD  = '#39'2'#39
      #9'and'#9'SEQNO   = '#39'1'#39
      #9'and'#9'DEPT_CD LIKE '#39'%'#39
      '  order by FIS_DTE, SLP_CD, HOSPI, SEQNO, ROWNO')
    Left = 8
    Top = 355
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
      Precision = 16
      Size = 2
    end
    object CDSet1C_MONY: TBCDField
      FieldName = 'C_MONY'
      DisplayFormat = '\###,##0'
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
  object DS1: TDataSource
    DataSet = CDSet1
    OnDataChange = DS1DataChange
    Left = 39
    Top = 355
  end
  object CDSetDelta: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    Parameters = <>
    Left = 39
    Top = 442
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
    Left = 8
    Top = 442
  end
  object CDSetCU: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    Parameters = <>
    Left = 8
    Top = 385
  end
  object DSCU: TDataSource
    DataSet = CDSetCU
    Left = 39
    Top = 385
  end
  object DSVC: TDataSource
    DataSet = CDSetVC
    Left = 39
    Top = 409
  end
  object CDSetVC: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    Parameters = <>
    SQL.Strings = (
      'SELECT VENDOR_CD, VENDOR_NM, BIZSNO,'
      ' '#9'ACCNO, BNK_CD, PRESI'#9
      '   FROM GEVNDIFT'
      'WHERE ISNULL(VALID, '#39'Y'#39') <> '#39'N'#39' '
      'ORDER BY BIZSNO')
    Left = 8
    Top = 409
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
    Left = 8
    Top = 475
  end
  object CDSetVendor_P: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    Parameters = <>
    SQL.Strings = (
      'SELECT VENDOR_CD,'
      '              VENDOR_NM '
      '  FROM  GEVNDIFTP')
    Left = 39
    Top = 475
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
