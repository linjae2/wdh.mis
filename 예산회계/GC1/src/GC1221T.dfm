object GC1221S: TGC1221S
  Left = 383
  Top = 334
  BorderStyle = bsSingle
  Caption = 'GC1221S  '#51648#52636#50756#47308#51312#54924
  ClientHeight = 578
  ClientWidth = 1000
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
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 12
  object DBGrid1: TDBGrid
    Left = 0
    Top = 41
    Width = 1000
    Height = 496
    Align = alClient
    DataSource = DS1
    ImeName = #54620#44397#50612'('#54620#44544')'
    Options = [dgEditing, dgAlwaysShowEditor, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
    TabOrder = 0
    TitleFont.Charset = HANGEUL_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -12
    TitleFont.Name = #44404#47548#52404
    TitleFont.Style = []
    OnKeyPress = DBGrid1KeyPress
    Columns = <
      item
        Alignment = taCenter
        Color = 14342874
        Expanded = False
        FieldName = 'OG_DTE'
        ReadOnly = True
        Title.Alignment = taCenter
        Title.Caption = #51648#52636#51068#51088
        Width = 79
        Visible = True
      end
      item
        ButtonStyle = cbsNone
        Color = 14342874
        Expanded = False
        FieldName = 'LuCOST_UNT'
        Title.Alignment = taCenter
        Width = 72
        Visible = True
      end
      item
        Color = 14342874
        Expanded = False
        FieldName = 'VENDOR_NM'
        ReadOnly = True
        Title.Alignment = taCenter
        Title.Caption = #51648#52636#52376
        Width = 188
        Visible = True
      end
      item
        Color = clWhite
        Expanded = False
        FieldName = 'MONY'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ReadOnly = True
        Title.Alignment = taCenter
        Title.Caption = #44552#50529
        Width = 106
        Visible = True
      end
      item
        Color = 14342874
        Expanded = False
        FieldName = 'TEXT'
        ReadOnly = True
        Title.Alignment = taCenter
        Title.Caption = #54408#47749
        Width = 254
        Visible = True
      end
      item
        Color = 14342874
        Expanded = False
        FieldName = 'SHEETNO'
        ReadOnly = True
        Title.Alignment = taCenter
        Title.Caption = #51204#54364#48264#54840
        Width = 107
        Visible = True
      end
      item
        Alignment = taCenter
        Color = clWhite
        Expanded = False
        FieldName = 'NEW_CHECK_NO'
        Title.Alignment = taCenter
        Title.Caption = #51648#52636#50756#47308
        Width = 73
        Visible = True
      end
      item
        Alignment = taCenter
        Color = clWhite
        Expanded = False
        FieldName = 'EXCG_DTE'
        Title.Alignment = taCenter
        Title.Caption = #54869#51064#51068#51088
        Width = 75
        Visible = True
      end>
  end
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 1000
    Height = 41
    Align = alTop
    TabOrder = 1
    object Label1: TLabel
      Left = 101
      Top = 13
      Width = 48
      Height = 12
      Caption = #51648#52636#51068#51088
    end
    object Label3: TLabel
      Left = 250
      Top = 14
      Width = 18
      Height = 12
      Caption = ' - '
    end
    object Label9: TLabel
      Left = 403
      Top = 13
      Width = 52
      Height = 12
      Caption = #54633#44228#44552#50529
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object DTP1: TDateTimePicker
      Left = 161
      Top = 10
      Width = 97
      Height = 20
      Date = 36172.737705208330000000
      Time = 36172.737705208330000000
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 0
      OnKeyPress = EnterKeyPress
    end
    object DTP2: TDateTimePicker
      Left = 266
      Top = 10
      Width = 97
      Height = 20
      Date = 36222.583224074070000000
      Time = 36222.583224074070000000
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 1
      OnKeyPress = EnterKeyPress
    end
    object BitBtnSel: TBitBtn
      Left = 897
      Top = 6
      Width = 95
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
      TabOrder = 2
      OnClick = BitBtnSelClick
      OnKeyPress = EnterKeyPress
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
    object Pnl_Mony: TPanel
      Left = 466
      Top = 10
      Width = 203
      Height = 21
      Alignment = taRightJustify
      BevelOuter = bvLowered
      Color = 14342874
      TabOrder = 3
    end
    object bbtnDateSelector: TBitBtn
      Left = 365
      Top = 9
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
      TabOrder = 4
      OnClick = bbtnDateSelectorClick
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 537
    Width = 1000
    Height = 41
    Align = alBottom
    TabOrder = 2
    object sbt_CheckNo: TSpeedButton
      Left = 660
      Top = 6
      Width = 159
      Height = 30
      Hint = #53364#47533#49884' '#49688#54364#48264#54840#44032' '#51068#44292#51201#51004#47196' '#49464#54021#46121#45768#45796'.'
      Caption = #51648#52636#50756#47308#51068#44292#52376#47532
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clMaroon
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000120B0000120B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00555555555555
        555555555555555555555555555555555555555555FF55555555555559055555
        55555555577FF5555555555599905555555555557777F5555555555599905555
        555555557777FF5555555559999905555555555777777F555555559999990555
        5555557777777FF5555557990599905555555777757777F55555790555599055
        55557775555777FF5555555555599905555555555557777F5555555555559905
        555555555555777FF5555555555559905555555555555777FF55555555555579
        05555555555555777FF5555555555557905555555555555777FF555555555555
        5990555555555555577755555555555555555555555555555555}
      NumGlyphs = 2
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      OnClick = sbt_CheckNoClick
    end
    object BitBtnEnd: TBitBtn
      Left = 906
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
      Left = 8
      Top = 6
      Width = 87
      Height = 30
      Hint = #49688#54364#48156#54665#48512#47484' '#52636#47141#54633#45768#45796'.'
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
      Left = 94
      Top = 6
      Width = 113
      Height = 30
      Hint = 'EXCEL'#47196' '#51200#51109#54633#45768#45796'.'
      Caption = #50641#49472#51200#51109'(&E)'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 3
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
    Left = 48
    Top = 120
  end
  object CDSet1: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    LockType = ltBatchOptimistic
    BeforeInsert = CDSet1BeforeInsert
    AfterEdit = CDSet1AfterEdit
    BeforePost = CDSet1BeforePost
    OnNewRecord = CDSet1NewRecord
    Parameters = <>
    SQL.Strings = (
      '       select a.CHECK_NO  '#9#9'OLD_CHECK_NO,'
      '              a.CHECK_NO      '#9'NEW_CHECK_NO,'
      '              a.OG_DTE'#9#9'    OG_DTE,'
      
        '              case a.BIL_CD WHEN '#39'1'#39' THEN (case a.COUNTS WHEN '#39'1' +
        #39' THEN b.VENDOR_NM else b.VENDOR_NM+'#39' '#50808' '#39'+CONVERT(VARCHAR(5), CO' +
        'NVERT(NUMERIC, a.COUNTS)-1)+'#39#44148#39' END)'
      
        '                            WHEN '#39'2'#39' THEN (case a.COUNTS WHEN '#39'1' +
        #39' THEN c.DEPT_NM   else c.DEPT_NM  +'#39' '#50808' '#39'+CONVERT(VARCHAR(5), CO' +
        'NVERT(NUMERIC, a.COUNTS)-1)+'#39#44148#39' END)'
      '                            WHEN '#39'3'#39' THEN a.VENDOR_CD'
      
        '                            WHEN '#39'4'#39' THEN d.CODNAME END  VENDOR_' +
        'NM,'
      '              a.MONY        '#9'MONY,'
      '              a.TEXT'#9#9'    TEXT,'
      '              a.EXCG_DTE'#9#9'EXCG_DTE,'
      '              a.SHEETNO         SHEETNO,'
      '              a.COMP_YN'#9'        COMP_YN,'
      '              a.SEQNO'#9#9'    SEQNO,'
      #9'          a.REGDTE'#9#9'    REGDTE,'
      '              a.VENDOR_CD'#9#9'VENDOR_CD,'
      '              a.COST_UNT'#9#9'COST_UNT,'
      '              '#39' '#39'                                FLAG'
      '        from ('
      '                select '#39#39#9#9'            REGDTE,'
      #9#9'               CHECK_NO             CHECK_NO,'
      '                       COMP_YN '#9'            COMP_YN,'
      '                       EXCG_DTE'#9'            EXCG_DTE,'
      '                       MAX(TEXT)'#9'        TEXT,'
      '                       OG_DTE               OG_DTE,'
      
        '                       SUM(ISNULL(MONY,0) - ISNULL(DELAY_MONY,0)' +
        ')  MONY,'
      '                       MAX(VENDOR_CD)       VENDOR_CD,'
      #9'                   '#39'1'#39'                  BIL_CD,'
      '                       CONVERT(VARCHAR(5), COUNT(*))    COUNTS,'
      '                       '#39#39#9'                SHEETNO,'
      '                       MAX(SEQNO)           SEQNO,'
      #9#9'               '#39#47932#44148#48708#39#9'            COST_UNT'
      '                  from GCSLNPYT'
      '                 where OG_DTE   between '#39'0'#39' and '#39'9'#39
      '                   and CHECK_NO between '#39'0'#39' and '#39'9'#39
      '                   and COMP_YN = '#39'M'#39
      '                 group by CHECK_NO, COMP_YN, EXCG_DTE, OG_DTE'
      '            UNION'
      '                select b.REGDTE'#9#9#9'    REGDTE,'
      #9#9'               b.CHECK_NO           CHECK_NO,'
      
        '                       case b.SLP_CD WHEN '#39'2'#39' THEN '#39'D'#39' else '#39'M'#39' ' +
        'END  COMP_YN,'
      '                       b.EXCG_DTE'#9'        EXCG_DTE,'
      '                       max(b.TITLE)         TEXT,'
      '                       b.FIS_DTE            OG_DTE,'
      '                       SUM(b.C_MONY)        MONY,'
      '                       b.VENDOR             VENDOR_CD,'
      '                       b.BIL_CD'#9'            BIL_CD,'
      '                       CONVERT(VARCHAR(5), COUNT(*))    COUNTS,'
      
        '                       b.FIS_DTE+'#39'-'#39'+b.SLP_CD+'#39'-'#39'+CASE b.BIL_NO ' +
        'WHEN NULL THEN '#39#39' ELSE b.BIL_NO END  SHEETNO,'
      '                       b.SEQNO'#9#9#9'    SEQNO,'
      #9#9'               max(b.COST_UNT)'#9#9'COST_UNT'
      '                  from GCPSLPFT a, GCSLIPFT b'
      '                 where a.FIS_DTE =* b.FIS_DTE'
      '                   and a.REGDTE  =* b.REGDTE'
      '                   and a.SEQNO   =* b.SEQNO'
      '                   and a.ROWNO   =* b.ROWNO'
      '                   and a.SLP_CD  =* b.SLP_CD'
      '                   and b.SLP_CD  in ('#39'2'#39', '#39'5'#39')'
      '                   and b.SLP_ACT_CD >= '#39'7'#39
      '                   and a.ACCT_CD =* b.ACCT_CD'
      '                   and b.ACCT_CD = '#39'11291'#39
      '                   and b.C_MONY > 0'
      '                   and b.FIS_DTE  between '#39'0'#39' and '#39'9'#39
      
        '                   and ( (b.CHECK_NO IS NULL) or ( (b.SLP_CD = '#39 +
        '2'#39') and (b.CHECK_NO between '#39'0'#39' and '#39'9'#39' ) ) )'
      
        '                 group by b.REGDTE, b.CHECK_NO, b.EXCG_DTE, b.FI' +
        'S_DTE, b.VENDOR, b.BIL_CD, b.SLP_CD,'
      
        '                       b.FIS_DTE+'#39'-'#39'+b.SLP_CD+'#39'-'#39'+CASE b.BIL_NO ' +
        'WHEN NULL THEN '#39#39' ELSE b.BIL_NO END,'
      '                       b.SEQNO'
      '             ) a,'
      '             ('
      '                select VENDOR_CD,'
      '                       VENDOR_NM,'
      '                       BIZSNO,'
      
        '                       Str_replace(b.CODNAME,'#39#51008#54665#39','#39#39') +'#39' '#39'+ACCNO' +
        '   ACCNO,'
      '                       PRESI,'
      '                       PHONE1'
      
        '                  from GEVNDIFT  a, (SELECT CCD, CODNAME FROM CC' +
        'CODEST WHERE CODEGUBN = '#39'107'#39') b'
      '                 where ISNULL(VALID, '#39'Y'#39') <> '#39'N'#39
      '                   and a.BNK_CD *= b.CCD'
      '             ) b, CCDEPART c,'
      '             ('
      '                select CCD, CODNAME'
      '                  from CCCODEST'
      '                 where CODEGUBN = '#39'107'#39
      '             ) d'
      '        where a.VENDOR_CD *= b.BIZSNO'
      '          and a.VENDOR_CD *= c.DEPT_CD'
      '          and a.VENDOR_CD *= d.CCD'
      '        order by a.COMP_YN DESC, a.OG_DTE, a.SEQNO, a.CHECK_NO')
    Left = 16
    Top = 120
    object CDSet1LuCOST_UNT: TStringField
      DisplayLabel = #49888#52397#48512#49436
      FieldKind = fkLookup
      FieldName = 'LuCOST_UNT'
      LookupDataSet = GCCmnDMS.CDSetCU
      LookupKeyFields = 'DEPT_CD'
      LookupResultField = 'DEPT_NM'
      KeyFields = 'COST_UNT'
      LookupCache = True
      Lookup = True
    end
    object CDSet1OLD_CHECK_NO: TStringField
      FieldName = 'OLD_CHECK_NO'
      Size = 8
    end
    object CDSet1NEW_CHECK_NO: TStringField
      FieldName = 'NEW_CHECK_NO'
      EditMask = '####-##-##;0;'
      Size = 8
    end
    object CDSet1OG_DTE: TStringField
      FieldName = 'OG_DTE'
      EditMask = '9999-99-99;0;_'
      Size = 10
    end
    object CDSet1VENDOR_NM: TStringField
      FieldName = 'VENDOR_NM'
      Size = 100
    end
    object CDSet1MONY: TBCDField
      FieldName = 'MONY'
      DisplayFormat = '\##,##0'
      EditFormat = '0'
      Precision = 32
      Size = 2
    end
    object CDSet1TEXT: TStringField
      FieldName = 'TEXT'
      Size = 100
    end
    object CDSet1EXCG_DTE: TStringField
      FieldName = 'EXCG_DTE'
      EditMask = '9999-99-99;0'
      Size = 8
    end
    object CDSet1SHEETNO: TStringField
      FieldName = 'SHEETNO'
      Size = 32
    end
    object CDSet1COMP_YN: TStringField
      FieldName = 'COMP_YN'
      Size = 1
    end
    object CDSet1SEQNO: TStringField
      FieldName = 'SEQNO'
      Size = 3
    end
    object CDSet1REGDTE: TStringField
      FieldName = 'REGDTE'
      EditMask = '9999-99-99;0'
      Size = 10
    end
    object CDSet1VENDOR_CD: TStringField
      FieldName = 'VENDOR_CD'
    end
    object CDSet1COST_UNT: TStringField
      FieldName = 'COST_UNT'
      Size = 6
    end
    object CDSet1FLAG: TStringField
      FieldName = 'FLAG'
      Size = 1
    end
  end
end
