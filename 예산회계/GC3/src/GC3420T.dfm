object GC3420S: TGC3420S
  Left = 13
  Top = 63
  BorderStyle = bsSingle
  Caption = 'GC3420S  '#47532#49828#49345#54872#44228#54925#46321#47197
  ClientHeight = 534
  ClientWidth = 984
  Color = clBtnFace
  Font.Charset = HANGEUL_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = #44404#47548#52404
  Font.Style = []
  FormStyle = fsMDIChild
  OldCreateOrder = True
  Position = poDesktopCenter
  Visible = True
  OnClose = FormClose
  OnCloseQuery = FormCloseQuery
  OnCreate = FormCreate
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 12
  object Panel2: TPanel
    Left = 0
    Top = 41
    Width = 984
    Height = 431
    Align = alClient
    TabOrder = 0
    object DBGrid1: TDBGrid
      Left = 1
      Top = 1
      Width = 982
      Height = 429
      Align = alClient
      DataSource = DS1
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      Options = [dgEditing, dgTitles, dgColLines, dgRowLines, dgTabs, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit]
      ParentFont = False
      TabOrder = 0
      TitleFont.Charset = HANGEUL_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -60
      TitleFont.Name = #44404#47548#52404
      TitleFont.Style = []
      OnColEnter = DBGrid1ColEnter
      OnColExit = DBGrid1ColExit
      OnKeyPress = DBGrid1KeyPress
      Columns = <
        item
          Color = 14342874
          Expanded = False
          FieldName = 'RPY_CNT'
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = []
          ReadOnly = True
          Width = 30
          Visible = True
        end
        item
          Alignment = taCenter
          Color = 14342874
          Expanded = False
          FieldName = 'CaPY_DTE'
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = []
          ReadOnly = True
          Width = 103
          Visible = True
        end
        item
          Color = 14342874
          Expanded = False
          FieldName = 'RPY_F_PRINCP'
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = []
          ReadOnly = True
          Width = 105
          Visible = True
        end
        item
          Color = clWhite
          Expanded = False
          FieldName = 'F_PRINCP'
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = []
          Width = 100
          Visible = True
        end
        item
          Color = 14342874
          Expanded = False
          FieldName = 'RPY_F_IJA'
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = []
          Width = 105
          Visible = True
        end
        item
          Color = clWhite
          Expanded = False
          FieldName = 'F_IJA'
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = []
          Width = 100
          Visible = True
        end
        item
          Color = 14342874
          Expanded = False
          FieldName = 'RPY_PRINCP'
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = []
          ReadOnly = True
          Width = 105
          Visible = True
        end
        item
          Color = clWhite
          Expanded = False
          FieldName = 'PRINCP'
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = []
          Width = 100
          Visible = True
        end
        item
          Color = 14342874
          Expanded = False
          FieldName = 'RPY_IJA'
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = []
          Width = 105
          Visible = True
        end
        item
          Color = clWhite
          Expanded = False
          FieldName = 'IJA'
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = []
          Width = 99
          Visible = True
        end
        item
          Expanded = False
          Visible = False
        end>
    end
    object Panel4: TPanel
      Left = 138
      Top = 3
      Width = 413
      Height = 21
      Caption = #50808'                                           '#54868
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 1
    end
    object Panel8: TPanel
      Left = 138
      Top = 24
      Width = 105
      Height = 43
      Caption = #48120#49345#54872' '#44552#50529
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 2
    end
    object Panel6: TPanel
      Left = 244
      Top = 24
      Width = 100
      Height = 43
      Caption = #50896'        '#44552
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 3
    end
    object Panel7: TPanel
      Left = 451
      Top = 24
      Width = 100
      Height = 43
      Caption = #51060'       '#51088
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 4
    end
    object Panel9: TPanel
      Left = 552
      Top = 3
      Width = 413
      Height = 21
      Caption = #50896'                                           '#54868
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 5
    end
    object Panel24: TPanel
      Left = 3
      Top = 3
      Width = 30
      Height = 64
      Caption = #54924#52264
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 6
    end
    object Panel25: TPanel
      Left = 34
      Top = 3
      Width = 103
      Height = 64
      Caption = #45225' '#51077' '#51068' '#51088
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 7
    end
    object Panel14: TPanel
      Left = 345
      Top = 24
      Width = 105
      Height = 43
      Caption = #48120#49345#54872' '#51060#51088
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 8
    end
    object Panel5: TPanel
      Left = 552
      Top = 24
      Width = 105
      Height = 43
      Caption = #48120#49345#54872' '#44552#50529
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 9
    end
    object Panel10: TPanel
      Left = 658
      Top = 24
      Width = 100
      Height = 43
      Caption = #50896'        '#44552
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 10
    end
    object Panel11: TPanel
      Left = 759
      Top = 24
      Width = 105
      Height = 43
      Caption = #48120#49345#54872' '#51060#51088
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 11
    end
    object Panel12: TPanel
      Left = 865
      Top = 24
      Width = 100
      Height = 43
      Caption = #51060'       '#51088
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 12
    end
  end
  object Panel3: TPanel
    Left = 0
    Top = 493
    Width = 984
    Height = 41
    Align = alBottom
    TabOrder = 1
    object BitBtnDel: TBitBtn
      Left = 719
      Top = 6
      Width = 85
      Height = 30
      Hint = #49440#53469#54620' '#51088#47308#47484' '#49325#51228#54633#45768#45796'.'
      Caption = #49325#51228'(&D)'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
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
      Left = 805
      Top = 6
      Width = 85
      Height = 30
      Hint = #51077#47141'/'#49688#51221#54620' '#45236#50857#51012' '#51200#51109#54633#45768#45796'.'
      Caption = #51200#51109'(&S)'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 1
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
      Left = 891
      Top = 6
      Width = 85
      Height = 30
      Hint = #51089#50629#51012' '#51333#47308#54633#45768#45796'.'
      Caption = #51333#47308'(&X)'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 2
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
    object btnPrint: TBitBtn
      Left = 7
      Top = 6
      Width = 85
      Height = 30
      Hint = #47588#51077#52376#50896#51109#51012' '#52636#47141#54633#45768#45796'.'
      Caption = #52636#47141'(&P)'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 3
      OnClick = btnPrintClick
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
  end
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 984
    Height = 41
    Align = alTop
    TabOrder = 2
    object Label16: TLabel
      Left = 349
      Top = 14
      Width = 48
      Height = 12
      Caption = #47532#49828#44396#48516
    end
    object Label5: TLabel
      Left = 47
      Top = 14
      Width = 72
      Height = 12
      Caption = #47532#49828#44288#47532#48264#54840
    end
    object Label2: TLabel
      Left = 594
      Top = 14
      Width = 48
      Height = 12
      Caption = #44552#50997#44592#44288
    end
    object BitBtnSel: TBitBtn
      Left = 891
      Top = 7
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
      TabOrder = 1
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
    object DBC_MgtNo: TComboBox
      Left = 138
      Top = 10
      Width = 151
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      ItemHeight = 12
      MaxLength = 8
      TabOrder = 0
      OnChange = DBC_MgtNoChange
    end
    object pnl_LeaseCls: TPanel
      Left = 410
      Top = 10
      Width = 141
      Height = 21
      BevelOuter = bvLowered
      Color = 14342874
      TabOrder = 2
    end
    object pnl_BnkCd: TPanel
      Left = 654
      Top = 10
      Width = 157
      Height = 21
      BevelOuter = bvLowered
      Color = 14342874
      TabOrder = 3
    end
  end
  object Panel16: TPanel
    Left = 0
    Top = 472
    Width = 984
    Height = 21
    Align = alBottom
    Caption = 'Panel16'
    TabOrder = 3
    object Panel22: TPanel
      Left = 1
      Top = 0
      Width = 136
      Height = 21
      Caption = #54633'          '#44228
      Color = 56026
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
    end
    object pnl_F_Sum: TPanel
      Left = 137
      Top = 0
      Width = 208
      Height = 21
      Alignment = taRightJustify
      Color = 56026
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 1
    end
    object pnl_FI_Sum: TPanel
      Left = 345
      Top = 0
      Width = 208
      Height = 21
      Alignment = taRightJustify
      Color = 56026
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 2
    end
    object pnl_Sum: TPanel
      Left = 553
      Top = 0
      Width = 206
      Height = 21
      Alignment = taRightJustify
      Color = 56026
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 3
    end
    object pnl_I_Sum: TPanel
      Left = 759
      Top = 0
      Width = 207
      Height = 21
      Alignment = taRightJustify
      Color = 56026
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 4
    end
  end
  object DS1: TDataSource
    DataSet = CDSet1
    OnDataChange = DS1DataChange
    Left = 72
    Top = 145
  end
  object CDSet1: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    BeforeInsert = CDSet1BeforeInsert
    AfterEdit = CDSet1AfterEdit
    BeforePost = CDSet1BeforePost
    OnCalcFields = CDSet1CalcFields
    OnNewRecord = CDSet1NewRecord
    Parameters = <>
    SQL.Strings = (
      'select '#9'LEASE_MGTNO'#9','
      ' '#9#9'RPY_CNT'#9','#9
      ' '#9#9'PY_DTE'#9','#9
      ' '#9#9'ISNULL(IJA_RAT, 0) '#9'    IJA_RAT,'
      ' '#9#9'CUR_CD'#9','#9
      ' '#9#9'ISNULL(PRINCP, 0)  '#9'    PRINCP, '#9
      ' '#9#9'ISNULL(F_PRINCP, 0)'#9'    F_PRINCP,'#9
      #9#9'ISNULL(RPY_PRINCP, 0)'#9'RPY_PRINCP,'
      #9#9'ISNULL(RPY_F_PRINCP, 0)'#9'RPY_F_PRINCP,'
      '        ISNULL(RPY_IJA, 0)'#9'    RPY_IJA,'
      '        ISNULL(RPY_F_IJA, 0)'#9'RPY_F_IJA,'
      ' '#9#9'ISNULL(IJA, 0)'#9#9'    IJA,'
      ' '#9#9'ISNULL(F_IJA, 0)'#9#9'F_IJA,'
      ' '#9#9'ISNULL(REMAINDER, 0)'#9'REMAINDER,'
      #9#9'REG_USR,'
      #9#9'REGDTE,'
      '                       '#39' '#39' FLAG'#9#9
      '   from GCLERPLT '
      '  where LEASE_MGTNO ='#39'0'#39
      '  order by RPY_CNT, PY_DTE')
    Left = 48
    Top = 145
    object CDSet1FLAG: TStringField
      FieldName = 'FLAG'
      Size = 1
    end
    object CDSet1LEASE_MGTNO: TStringField
      FieldName = 'LEASE_MGTNO'
      Size = 8
    end
    object CDSet1PY_DTE: TStringField
      FieldName = 'PY_DTE'
      Size = 10
    end
    object CDSet1IJA_RAT: TBCDField
      FieldName = 'IJA_RAT'
      DisplayFormat = '#,##0'
      Precision = 7
    end
    object CDSet1CUR_CD: TStringField
      FieldName = 'CUR_CD'
      Size = 2
    end
    object CDSet1PRINCP: TBCDField
      FieldName = 'PRINCP'
      DisplayFormat = '\#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1F_PRINCP: TBCDField
      FieldName = 'F_PRINCP'
      DisplayFormat = '\#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1RPY_PRINCP: TBCDField
      FieldName = 'RPY_PRINCP'
      DisplayFormat = '\#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1RPY_F_PRINCP: TBCDField
      FieldName = 'RPY_F_PRINCP'
      DisplayFormat = '\#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1RPY_IJA: TBCDField
      FieldName = 'RPY_IJA'
      DisplayFormat = '\#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1RPY_F_IJA: TBCDField
      FieldName = 'RPY_F_IJA'
      DisplayFormat = '\#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1IJA: TBCDField
      FieldName = 'IJA'
      DisplayFormat = '\#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1F_IJA: TBCDField
      FieldName = 'F_IJA'
      DisplayFormat = '\#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1REMAINDER: TBCDField
      FieldName = 'REMAINDER'
      DisplayFormat = '\#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1REGDTE: TStringField
      FieldName = 'REGDTE'
      Size = 10
    end
    object CDSet1REG_USR: TStringField
      FieldName = 'REG_USR'
      Size = 5
    end
    object CDSet1CaPY_DTE: TStringField
      FieldKind = fkCalculated
      FieldName = 'CaPY_DTE'
      Calculated = True
    end
    object CDSet1CaRPY_CNT: TStringField
      FieldKind = fkCalculated
      FieldName = 'CaRPY_CNT'
      Size = 10
      Calculated = True
    end
    object CDSet1RPY_CNT: TBCDField
      FieldName = 'RPY_CNT'
      Precision = 5
      Size = 1
    end
  end
  object CDSetLea: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT CODEGUBN, CCD'#9', CODNAME, ETC'
      '  FROM CCCODEST'
      'WHERE CODEGUBN = '#39'115'#39
      '   AND CCD < '#39'5'#39
      'ORDER BY CCD')
    Left = 48
    Top = 184
  end
  object CDMgtNo: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    Parameters = <>
    SQL.Strings = (
      #9'select LEASE_MGTNO,'
      #9'       LEASE_CLS_CD,'
      #9'       BNK_CD,'
      #9'       ACCNO,'
      #9'       MGTNO,'
      #9'       LEDGER_NO,'
      '           LEASE_NM,'
      #9'       CUR_CD,'
      '           BOR_GBN,'
      '           HOSPI,'
      #9'       SDTE,'
      '           EDTE,'
      #9'       ISNULL(EXC_RAT, 0)'#9'  EXC_RAT,'#9
      #9'       ISNULL(IJA_RAT, 0)'#9'  IJA_RAT,'
      #9'       ISNULL(PRINCP, 0)'#9'  PRINCP,'
      '           ISNULL(F_PRINCP, 0)'#9'  F_PRINCP,'
      #9'       ISNULL(IJA, 0)'#9#9'  IJA,'
      '           ISNULL(F_IJA, 0) '#9'  F_IJA,'
      '           RPY_PRD_CD,'
      '           ISNULL(RES_TERM, 0)'#9'  RES_TERM,'
      '           ISNULL(RPY_TERM, 0)'#9'  RPY_TERM,'
      '            FRPY_DTE '
      #9'  from GCLEAMBT'
      'WHERE LEASE_CLS_CD < '#39'5'#39
      '     order by LEASE_MGTNO')
    Left = 48
    Top = 225
    object CDMgtNoLEASE_MGTNO: TStringField
      FieldName = 'LEASE_MGTNO'
      Size = 8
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
    object CDMgtNoCUR_CD: TStringField
      FieldName = 'CUR_CD'
      Size = 2
    end
    object CDMgtNoBOR_GBN: TStringField
      FieldName = 'BOR_GBN'
      Size = 10
    end
    object CDMgtNoHOSPI: TStringField
      FieldName = 'HOSPI'
      Size = 1
    end
    object CDMgtNoSDTE: TStringField
      FieldName = 'SDTE'
      Size = 10
    end
    object CDMgtNoEDTE: TStringField
      FieldName = 'EDTE'
      Size = 10
    end
    object CDMgtNoEXC_RAT: TBCDField
      FieldName = 'EXC_RAT'
      Precision = 9
    end
    object CDMgtNoIJA_RAT: TBCDField
      FieldName = 'IJA_RAT'
      Precision = 7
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
    object CDMgtNoRPY_PRD_CD: TStringField
      FieldName = 'RPY_PRD_CD'
      Size = 2
    end
    object CDMgtNoRES_TERM: TIntegerField
      FieldName = 'RES_TERM'
    end
    object CDMgtNoRPY_TERM: TIntegerField
      FieldName = 'RPY_TERM'
    end
    object CDMgtNoLuBNK_CD: TStringField
      FieldKind = fkLookup
      FieldName = 'LuBNK_CD'
      LookupDataSet = GCCmnDMS.CDSet08
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'BNK_CD'
      Size = 30
      Lookup = True
    end
    object CDMgtNoLuLEASE_CLS_CD: TStringField
      FieldKind = fkLookup
      FieldName = 'LuLEASE_CLS_CD'
      LookupDataSet = CDSetLea
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'LEASE_CLS_CD'
      Lookup = True
    end
    object CDMgtNoFRPY_DTE: TStringField
      FieldName = 'FRPY_DTE'
      Size = 10
    end
    object CDMgtNoLuCUR_CD: TStringField
      FieldKind = fkLookup
      FieldName = 'LuCUR_CD'
      LookupDataSet = GCCmnDMS.CDSet02
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'CUR_CD'
      LookupCache = True
      Size = 10
      Lookup = True
    end
  end
end
