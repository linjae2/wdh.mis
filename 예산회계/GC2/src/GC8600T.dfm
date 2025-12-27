object GC8600S: TGC8600S
  Left = 26
  Top = 78
  BorderStyle = bsNone
  Caption = 'GC8600S  '#52264#51077#44552' '#49345#54872#45236#50669
  ClientHeight = 570
  ClientWidth = 967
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
    Width = 967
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
      Left = 243
      Top = 10
      Width = 60
      Height = 12
      Caption = #51648#52636#50696#51221#51068
    end
    object Label16: TLabel
      Left = 437
      Top = 10
      Width = 48
      Height = 12
      Caption = #49888#52397#48512#49436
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
      Left = 317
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
    object BitBtnSel: TBitBtn
      Left = 776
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
      TabOrder = 4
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
    object BitBtnAllDel: TBitBtn
      Left = 866
      Top = 4
      Width = 90
      Height = 27
      Hint = #49440#53469#46108' '#51088#47308#47484' '#49325#51228#54633#45768#45796'.'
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
      TabOrder = 5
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
      TabOrder = 2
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
      TabOrder = 3
      OnClick = DBLCBoxCU1Click
      OnKeyPress = EnterKeyPress
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 35
    Width = 967
    Height = 270
    Align = alTop
    TabOrder = 1
    object Label12: TLabel
      Left = 890
      Top = 19
      Width = 72
      Height = 12
      Alignment = taCenter
      Caption = '('#45800#50948':'#50896','#65509')'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object lbl_Date: TLabel
      Left = 5
      Top = 15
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
    object Label3: TLabel
      Left = 313
      Top = 4
      Width = 243
      Height = 19
      Alignment = taCenter
      Caption = #52264#51077#44552' '#49345#54872#45236#50669'('#44552#54924#52264')'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlue
      Font.Height = -19
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object z: TDBGrid
      Left = 1
      Top = 31
      Width = 965
      Height = 238
      Align = alBottom
      ImeName = #54620#44397#50612'('#54620#44544')'
      Options = [dgEditing, dgTitles, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
      TabOrder = 15
      TitleFont.Charset = HANGEUL_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -12
      TitleFont.Name = #44404#47548#52404
      TitleFont.Style = []
      Columns = <
        item
          Color = 14342874
          Expanded = False
          Title.Alignment = taCenter
          Title.Caption = #52264#44288#51333#47448
          Width = 69
          Visible = True
        end
        item
          Color = 14342874
          Expanded = False
          Title.Alignment = taCenter
          Title.Caption = #44552#50997#44592#44288
          Width = 147
          Visible = True
        end
        item
          Color = 14342874
          Expanded = False
          Title.Alignment = taCenter
          Title.Caption = #54924#52264
          Width = 60
          Visible = True
        end
        item
          Expanded = False
          Title.Alignment = taCenter
          Title.Caption = #44208#49328#54872#50984
          Width = 79
          Visible = True
        end
        item
          Color = 14342874
          Expanded = False
          Title.Alignment = taCenter
          Title.Caption = #45225#51077#54872#50984
          Width = 77
          Visible = True
        end
        item
          Expanded = False
          Title.Alignment = taCenter
          Title.Caption = #44396'             '#48516
          Width = 133
          Visible = True
        end
        item
          Color = 14342874
          Expanded = False
          Title.Alignment = taCenter
          Title.Caption = #50808#54868#44552#50529
          Width = 195
          Visible = True
        end
        item
          Expanded = False
          Title.Alignment = taCenter
          Title.Caption = #50896#54868#44552#50529
          Width = 194
          Visible = True
        end>
    end
    object Panel9: TPanel
      Left = 441
      Top = 50
      Width = 132
      Height = 17
      Caption = #50896'             '#44552
      TabOrder = 0
    end
    object Panel10: TPanel
      Left = 441
      Top = 67
      Width = 132
      Height = 18
      Caption = #51060'             '#51088
      TabOrder = 1
    end
    object Panel41: TPanel
      Left = 441
      Top = 85
      Width = 132
      Height = 18
      Caption = #48120' '#51648' '#44553' '#51060' '#51088'(\)'
      TabOrder = 2
    end
    object Panel42: TPanel
      Left = 441
      Top = 139
      Width = 132
      Height = 19
      Caption = #49548'             '#44228
      TabOrder = 3
    end
    object Panel43: TPanel
      Left = 441
      Top = 121
      Width = 132
      Height = 18
      Caption = #44288' '#47532' '#49688' '#49688' '#47308'(\)'
      TabOrder = 4
    end
    object Panel44: TPanel
      Left = 441
      Top = 103
      Width = 132
      Height = 18
      Caption = #48120#51648#44553#51060#51088#51221#49328'(\)'
      TabOrder = 5
    end
    object Panel45: TPanel
      Left = 441
      Top = 195
      Width = 328
      Height = 18
      Alignment = taLeftJustify
      TabOrder = 6
    end
    object Panel49: TPanel
      Left = 441
      Top = 231
      Width = 328
      Height = 18
      Caption = #54872'                 '#52264'                 '#49552' (\)'
      TabOrder = 7
    end
    object Panel50: TPanel
      Left = 363
      Top = 485
      Width = 234
      Height = 18
      Caption = #54872'   '#52264'   '#51061' (\)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 8
    end
    object pnl_BorGbn: TPanel
      Left = 3
      Top = 50
      Width = 69
      Height = 145
      TabOrder = 9
    end
    object pnl_BnkCd: TPanel
      Left = 72
      Top = 50
      Width = 148
      Height = 145
      TabOrder = 10
    end
    object Pnl_Cnt: TPanel
      Left = 220
      Top = 50
      Width = 61
      Height = 145
      TabOrder = 11
    end
    object Panel54: TPanel
      Left = 3
      Top = 195
      Width = 438
      Height = 18
      Caption = #51204#54924#52264' '#50808#54868'('#65509')'#51060#51088' '#51221#49328#44552#50529
      TabOrder = 12
    end
    object Panel55: TPanel
      Left = 3
      Top = 213
      Width = 438
      Height = 36
      Caption = #51204#54924#52264' '#50808#54868'('#65509')'#50896#44552' '#51221#49328#44552#50529
      TabOrder = 13
    end
    object Panel56: TPanel
      Left = 3
      Top = 249
      Width = 766
      Height = 21
      Alignment = taLeftJustify
      Caption = 
        '                 '#54633'                                              ' +
        '                                     '#44228' '
      TabOrder = 14
    end
    object Panel22: TPanel
      Left = 280
      Top = 49
      Width = 83
      Height = 147
      BorderStyle = bsSingle
      Color = clWhite
      TabOrder = 16
      object DBE_AccRate: TDBEdit
        Left = 1
        Top = 65
        Width = 74
        Height = 14
        AutoSize = False
        BorderStyle = bsNone
        Color = clWhite
        DataField = 'ACC_RATE'
        DataSource = ds1
        ImeName = #54620#44397#50612'('#54620#44544')'
        TabOrder = 0
        OnKeyPress = EnterKeyPress
      end
    end
    object Panel23: TPanel
      Left = 360
      Top = 49
      Width = 82
      Height = 147
      BorderStyle = bsSingle
      Color = clWhite
      TabOrder = 17
      object DBE_PayRate: TDBEdit
        Left = 2
        Top = 65
        Width = 74
        Height = 16
        AutoSize = False
        BorderStyle = bsNone
        Color = clWhite
        DataField = 'PAY_RATE'
        DataSource = ds1
        ImeName = #54620#44397#50612'('#54620#44544')'
        TabOrder = 0
        OnKeyPress = EnterKeyPress
      end
    end
    object Panel7: TPanel
      Left = 441
      Top = 158
      Width = 328
      Height = 19
      Caption = #54872'                 '#52264'                 '#51061' (\)'
      TabOrder = 18
    end
    object Panel8: TPanel
      Left = 441
      Top = 177
      Width = 328
      Height = 18
      Caption = #54872'                 '#52264'                 '#49552' (\)'
      TabOrder = 19
    end
    object DBEdit6: TDBEdit
      Left = 572
      Top = 138
      Width = 197
      Height = 21
      TabStop = False
      AutoSize = False
      Color = 14342874
      DataField = 'CaF_SUM'
      DataSource = dsDET
      ImeName = #54620#44397#50612'('#54620#44544')'
      ReadOnly = True
      TabOrder = 20
    end
    object DBEdit20: TDBEdit
      Left = 768
      Top = 138
      Width = 199
      Height = 21
      TabStop = False
      AutoSize = False
      Color = 14342874
      DataField = 'CaSUM'
      DataSource = dsDET
      ImeName = #54620#44397#50612'('#54620#44544')'
      ReadOnly = True
      TabOrder = 21
    end
    object DBEdit21: TDBEdit
      Left = 768
      Top = 157
      Width = 199
      Height = 21
      TabStop = False
      AutoSize = False
      Color = 14342874
      DataField = 'CaCAL_PLU'
      DataSource = dsDET
      ImeName = #54620#44397#50612'('#54620#44544')'
      ReadOnly = True
      TabOrder = 22
      OnKeyPress = EnterKeyPress
    end
    object DBEdit22: TDBEdit
      Left = 768
      Top = 176
      Width = 199
      Height = 21
      TabStop = False
      AutoSize = False
      Color = 14342874
      DataField = 'CaCAL_MIN'
      DataSource = dsDET
      ImeName = #54620#44397#50612'('#54620#44544')'
      ReadOnly = True
      TabOrder = 23
      OnKeyPress = EnterKeyPress
    end
    object DBEdit23: TDBEdit
      Left = 768
      Top = 194
      Width = 199
      Height = 20
      TabStop = False
      AutoSize = False
      Color = 14342874
      DataField = 'IJA_MONY'
      DataSource = dsDET
      ImeName = #54620#44397#50612'('#54620#44544')'
      ReadOnly = True
      TabOrder = 24
      OnKeyPress = EnterKeyPress
    end
    object DBEdit24: TDBEdit
      Left = 768
      Top = 212
      Width = 199
      Height = 21
      TabStop = False
      AutoSize = False
      Color = 14342874
      DataField = 'CaCAL_PLU1'
      DataSource = dsDET
      ImeName = #54620#44397#50612'('#54620#44544')'
      ReadOnly = True
      TabOrder = 25
      OnKeyPress = EnterKeyPress
    end
    object DBEdit25: TDBEdit
      Left = 768
      Top = 230
      Width = 199
      Height = 20
      TabStop = False
      AutoSize = False
      Color = 14342874
      DataField = 'CaCAL_MIN1'
      DataSource = dsDET
      ImeName = #54620#44397#50612'('#54620#44544')'
      ReadOnly = True
      TabOrder = 26
      OnKeyPress = EnterKeyPress
    end
    object DBEdit26: TDBEdit
      Left = 768
      Top = 248
      Width = 199
      Height = 23
      TabStop = False
      AutoSize = False
      Color = 14342874
      DataField = 'CaTOTAL'
      DataSource = dsDET
      ImeName = #54620#44397#50612'('#54620#44544')'
      ReadOnly = True
      TabOrder = 27
    end
    object Panel18: TPanel
      Left = 441
      Top = 213
      Width = 328
      Height = 18
      Caption = #54872'                 '#52264'                 '#51061' (\)'
      TabOrder = 28
    end
    object DBEdit1: TDBEdit
      Left = 572
      Top = 49
      Width = 197
      Height = 19
      AutoSize = False
      Color = clWhite
      DataField = 'NOW_F_PRINCP'
      DataSource = dsCnt
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 29
      OnExit = DBEdit1Exit
      OnKeyPress = EnterKeyPress
    end
    object DBEdit2: TDBEdit
      Left = 572
      Top = 66
      Width = 197
      Height = 20
      AutoSize = False
      Color = clWhite
      DataField = 'NOW_F_IJA'
      DataSource = dsCnt
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 30
      OnExit = DBEdit2Exit
      OnKeyPress = EnterKeyPress
    end
    object DBEdit3: TDBEdit
      Left = 572
      Top = 84
      Width = 197
      Height = 20
      AutoSize = False
      Color = clWhite
      DataField = 'NPAY_F_IJA'
      DataSource = dsDET
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 31
      OnExit = DBEdit3Exit
      OnKeyPress = EnterKeyPress
    end
    object DBEdit4: TDBEdit
      Left = 572
      Top = 102
      Width = 197
      Height = 20
      AutoSize = False
      Color = clWhite
      DataField = 'CPAY_F_IJA'
      DataSource = dsDET
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 32
      OnExit = DBEdit4Exit
      OnKeyPress = EnterKeyPress
    end
    object DBEdit13: TDBEdit
      Left = 768
      Top = 49
      Width = 199
      Height = 19
      AutoSize = False
      Color = clWhite
      DataField = 'NOW_PRINCP'
      DataSource = dsCnt
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 34
      OnKeyPress = EnterKeyPress
    end
    object DBEdit14: TDBEdit
      Left = 768
      Top = 66
      Width = 199
      Height = 20
      AutoSize = False
      Color = clWhite
      DataField = 'NOW_IJA'
      DataSource = dsCnt
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 35
      OnKeyPress = EnterKeyPress
    end
    object DBEdit15: TDBEdit
      Left = 768
      Top = 84
      Width = 199
      Height = 20
      AutoSize = False
      Color = clWhite
      DataField = 'NPAY_IJA'
      DataSource = dsDET
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 36
      OnKeyPress = EnterKeyPress
    end
    object DBEdit18: TDBEdit
      Left = 768
      Top = 102
      Width = 199
      Height = 20
      AutoSize = False
      Color = clWhite
      DataField = 'CPAY_IJA'
      DataSource = dsDET
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 37
      OnKeyPress = EnterKeyPress
    end
    object DBEdit19: TDBEdit
      Left = 768
      Top = 120
      Width = 199
      Height = 20
      AutoSize = False
      Color = clWhite
      DataField = 'CHG_MONY'
      DataSource = dsDET
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 38
      OnKeyPress = EnterKeyPress
    end
    object DBEdit5: TDBEdit
      Left = 572
      Top = 120
      Width = 196
      Height = 20
      AutoSize = False
      Color = clWhite
      DataField = 'CHG_F_MONY'
      DataSource = dsDET
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 33
      OnExit = DBEdit5Exit
      OnKeyPress = EnterKeyPress
    end
  end
  object Panel3: TPanel
    Left = 0
    Top = 529
    Width = 967
    Height = 41
    Align = alBottom
    TabOrder = 2
    object BitBtnSav: TBitBtn
      Left = 770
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
      Left = 866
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
      Left = 578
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
      Left = 144
      Top = 12
      Width = 120
      Height = 21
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
      Left = 265
      Top = 12
      Width = 120
      Height = 21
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
      Width = 142
      Height = 21
      Caption = #54633'          '#44228
      Color = 56026
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 5
    end
    object BitBtnDel: TBitBtn
      Left = 674
      Top = 5
      Width = 96
      Height = 32
      Hint = #49440#53469#46108' '#51088#47308#47484' '#49325#51228#54633#45768#45796'.'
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
    object Panel28: TPanel
      Left = 385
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
      TabOrder = 7
    end
    object Pnl_Result: TPanel
      Left = 447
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
      TabOrder = 8
    end
  end
  object Panel5: TPanel
    Left = 0
    Top = 305
    Width = 967
    Height = 120
    Align = alTop
    TabOrder = 3
    object Label4: TLabel
      Left = 313
      Top = 3
      Width = 243
      Height = 19
      Alignment = taCenter
      Caption = #52264#51077#44552' '#51221#49328#45236#50669'('#51204#54924#52264')'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlue
      Font.Height = -19
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label5: TLabel
      Left = 5
      Top = 25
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
    object Label9: TLabel
      Left = 74
      Top = 27
      Width = 256
      Height = 12
      Alignment = taCenter
      Caption = #51204#54924#52264#49345#54872#51060#51088'('#65509')'#215'('#45225#51077#54872#50984'-'#51221#49328#54872#50984')'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clTeal
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label13: TLabel
      Left = 890
      Top = 28
      Width = 72
      Height = 12
      Alignment = taCenter
      Caption = '('#45800#50948':'#50896','#65509')'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Bevel5: TBevel
      Left = 1
      Top = 100
      Width = 965
      Height = 19
      Align = alBottom
    end
    object DBGrid1: TDBGrid
      Left = 1
      Top = 41
      Width = 965
      Height = 59
      Align = alBottom
      DataSource = ds1
      ImeName = #54620#44397#50612'('#54620#44544')'
      Options = [dgEditing, dgTitles, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
      TabOrder = 6
      TitleFont.Charset = HANGEUL_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -12
      TitleFont.Name = #44404#47548#52404
      TitleFont.Style = []
      OnColExit = DBGrid1ColExit
      OnKeyPress = DBGrid1KeyPress
      Columns = <
        item
          Alignment = taRightJustify
          Color = 14342874
          Expanded = False
          FieldName = 'CaRPY_CNT'
          Title.Alignment = taCenter
          Title.Caption = #54924#52264
          Width = 59
          Visible = True
        end
        item
          Alignment = taCenter
          Color = clWhite
          Expanded = False
          FieldName = 'PY_DTE'
          Title.Alignment = taCenter
          Title.Caption = #45225#51077#51068#51088
          Width = 81
          Visible = True
        end
        item
          Color = 14342874
          Expanded = False
          FieldName = 'CaRPY_IJA'
          Title.Alignment = taCenter
          Title.Caption = #51204#54924#52264#49345#54872#51060#51088'('#65509')'
          Width = 170
          Visible = True
        end
        item
          Color = 14342874
          Expanded = False
          FieldName = 'CaPAY_RATE'
          Title.Alignment = taCenter
          Title.Caption = #45225#51077#54872#50984'('#65509')'
          Width = 170
          Visible = True
        end
        item
          Color = clWhite
          Expanded = False
          FieldName = 'CAL_RATE'
          Title.Alignment = taCenter
          Title.Caption = #51221#49328#54872#50984
          Width = 170
          Visible = True
        end
        item
          Color = 14342874
          Expanded = False
          FieldName = 'CaDif1'
          Title.Alignment = taCenter
          Title.Caption = #54872#50984#52264'('#65509')'
          Width = 120
          Visible = True
        end
        item
          Color = clWhite
          Expanded = False
          FieldName = 'CAL_MONY'
          Title.Alignment = taCenter
          Title.Caption = #51221#49328#44552#50529
          Width = 170
          Visible = True
        end>
    end
    object Panel27: TPanel
      Left = 2
      Top = 101
      Width = 142
      Height = 19
      Caption = #54633'          '#44228
      Color = 56026
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
    end
    object pnl_RpyIja: TPanel
      Left = 144
      Top = 101
      Width = 171
      Height = 19
      Alignment = taRightJustify
      Color = 56026
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 1
    end
    object pnl_PayRate: TPanel
      Left = 315
      Top = 101
      Width = 171
      Height = 19
      Alignment = taRightJustify
      Color = 56026
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 2
    end
    object pnl_CalRate: TPanel
      Left = 486
      Top = 101
      Width = 172
      Height = 19
      Alignment = taRightJustify
      Color = 56026
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 3
    end
    object pnl_RateDiff: TPanel
      Left = 658
      Top = 101
      Width = 121
      Height = 19
      Alignment = taRightJustify
      Color = 56026
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 4
    end
    object Pnl_CalMony: TPanel
      Left = 779
      Top = 101
      Width = 171
      Height = 19
      Alignment = taRightJustify
      Color = 56026
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 5
    end
  end
  object Panel6: TPanel
    Left = 0
    Top = 425
    Width = 967
    Height = 104
    Align = alClient
    TabOrder = 4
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
      Left = 890
      Top = 10
      Width = 72
      Height = 12
      Alignment = taCenter
      Caption = '('#45800#50948':'#50896','#65509')'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label6: TLabel
      Left = 74
      Top = 8
      Width = 256
      Height = 12
      Alignment = taCenter
      Caption = #51204#54924#52264#49345#54872#50896#44552'('#65509')'#215'('#45225#51077#54872#50984'-'#51221#49328#54872#50984')'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clTeal
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Bevel1: TBevel
      Left = 1
      Top = 84
      Width = 965
      Height = 19
      Align = alBottom
    end
    object DBGrid2: TDBGrid
      Left = 1
      Top = 23
      Width = 965
      Height = 61
      Align = alBottom
      DataSource = ds1
      ImeName = #54620#44397#50612'('#54620#44544')'
      Options = [dgEditing, dgTitles, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
      TabOrder = 6
      TitleFont.Charset = HANGEUL_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -12
      TitleFont.Name = #44404#47548#52404
      TitleFont.Style = []
      OnColExit = DBGrid2ColExit
      OnKeyPress = DBGrid2KeyPress
      Columns = <
        item
          Alignment = taRightJustify
          Color = 14342874
          Expanded = False
          FieldName = 'CaRPY_CNT'
          Title.Alignment = taCenter
          Title.Caption = #54924#52264
          Width = 59
          Visible = True
        end
        item
          Alignment = taCenter
          Color = clWhite
          Expanded = False
          FieldName = 'PY_DTE1'
          Title.Alignment = taCenter
          Title.Caption = #45225#51077#51068#51088
          Width = 81
          Visible = True
        end
        item
          Color = 14342874
          Expanded = False
          FieldName = 'CaRPY_MONY'
          Title.Alignment = taCenter
          Title.Caption = #49345#54872#50808#54868#50896#44552'('#65509')'
          Width = 170
          Visible = True
        end
        item
          Color = 14342874
          Expanded = False
          FieldName = 'CaPAY_RATE'
          Title.Alignment = taCenter
          Title.Caption = #45225#51077#54872#50984'('#65509')'
          Width = 170
          Visible = True
        end
        item
          Color = clWhite
          Expanded = False
          FieldName = 'CAL_RATE1'
          Title.Alignment = taCenter
          Title.Caption = #51221#49328#54872#50984
          Width = 170
          Visible = True
        end
        item
          Color = 14342874
          Expanded = False
          FieldName = 'CaDif2'
          Title.Alignment = taCenter
          Title.Caption = #54872#50984#52264'('#65509')'
          Width = 120
          Visible = True
        end
        item
          Color = clWhite
          Expanded = False
          FieldName = 'CAL_MONY1'
          Title.Alignment = taCenter
          Title.Caption = #51221#49328#44552#50529
          Width = 170
          Visible = True
        end>
    end
    object Panel4: TPanel
      Left = 2
      Top = 84
      Width = 142
      Height = 19
      Caption = #54633'          '#44228
      Color = 56026
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
    end
    object pnl_RpyMony: TPanel
      Left = 144
      Top = 84
      Width = 171
      Height = 19
      Alignment = taRightJustify
      Color = 56026
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 1
    end
    object pnl_PayRate1: TPanel
      Left = 315
      Top = 84
      Width = 171
      Height = 19
      Alignment = taRightJustify
      Color = 56026
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 2
    end
    object pnl_CalRate1: TPanel
      Left = 486
      Top = 84
      Width = 172
      Height = 19
      Alignment = taRightJustify
      Color = 56026
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 3
    end
    object pnl_RateDiff1: TPanel
      Left = 658
      Top = 84
      Width = 121
      Height = 19
      Alignment = taRightJustify
      Color = 56026
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 4
    end
    object pnl_CalMony1: TPanel
      Left = 779
      Top = 84
      Width = 171
      Height = 19
      Alignment = taRightJustify
      Color = 56026
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 5
    end
  end
  object ds1: TDataSource
    DataSet = CDSet1
    OnDataChange = ds1DataChange
    Left = 57
    Top = 94
  end
  object dsMgtNo: TDataSource
    DataSet = CDMgtNo
    Left = 56
    Top = 129
  end
  object dsCnt: TDataSource
    DataSet = CDSetCnt
    Left = 55
    Top = 169
  end
  object DSRate: TDataSource
    DataSet = CDSetRate
    Left = 50
    Top = 203
  end
  object dsDET: TDataSource
    DataSet = CDSetDET
    Left = 146
    Top = 99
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
      ' select b.REGDTE                REGDTE, '
      '        b.SLP_ACT_CD            SLP_ACT_CD,'
      '        ISNULL(b.SEQNO,'#39'000'#39')   SEQNO,'
      '        ISNULL(b.ROWNO,0)  ROWNO,'
      '        b.HOSPI                 HOSPI,'
      '        a.CONTACT_NO            CONTACT_NO,'
      '        a.RPY_CNT               RPY_CNT,'
      '        a.FIS_DTE               FIS_DTE,'
      '        a.SEQ                   SEQ,'
      '        a.SLP_NO                SLP_NO,'
      '        a.BNK_CD                BNK_CD,'
      '        a.COST_UNT              COST_UNT,'
      '        ISNULL(a.ACC_RATE, 0)   ACC_RATE,'
      '        ISNULL(a.PAY_RATE, 0)   PAY_RATE,'
      '        a.PY_DTE                PY_DTE,'
      '        ISNULL(a.RPY_IJA, 0)    RPY_IJA,'
      '        ISNULL(a.CAL_RATE, 0)   CAL_RATE,'
      '        ISNULL(a.CAL_MONY, 0)   CAL_MONY,'
      '        a.REMK                  REMK,'
      '        a.PY_DTE1               PY_DTE1,'
      '        ISNULL(a.RPY_MONY, 0)   RPY_MONY,'
      '        ISNULL(a.CAL_RATE1, 0)  CAL_RATE1,'
      '        ISNULL(a.CAL_MONY1, 0)  CAL_MONY1,'
      '        a.REMK1                 REMK1,'
      '        a.REG_USR               REG_USR,'
      '        '#39' '#39'                              FLAG'
      '   from GCOECDEM a, GCPSLPFT b'
      '  where a.CONTACT_NO = '#39'0'#39
      '    and a.RPY_CNT    = 1'
      '    and a.COST_UNT   = '#39'AC'#39
      '    and a.FIS_DTE    = '#39'20040510'#39
      '    and a.SLP_NO     = '#39'20040510'#39' + '#39'2'#39' + '#39'001'#39
      '    and a.FIS_DTE    = b.FIS_DTE'
      '    and b.SLP_CD     = '#39'2'#39
      '    and b.ROWNO      = 1'
      '  order by a.SEQ')
    Left = 35
    Top = 94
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
    object CDSet1CaPAY_RATE: TFloatField
      FieldKind = fkCalculated
      FieldName = 'CaPAY_RATE'
      DisplayFormat = '#,##0.0'
      EditFormat = '0'
      Calculated = True
    end
    object CDSet1CaRPY_IJA: TFloatField
      FieldKind = fkCalculated
      FieldName = 'CaRPY_IJA'
      DisplayFormat = '#,##0'
      EditFormat = '0'
      Calculated = True
    end
    object CDSet1CaRPY_MONY: TFloatField
      FieldKind = fkCalculated
      FieldName = 'CaRPY_MONY'
      DisplayFormat = '#,##0'
      EditFormat = '0'
      Calculated = True
    end
    object CDSet1CaDif1: TFloatField
      FieldKind = fkCalculated
      FieldName = 'CaDif1'
      DisplayFormat = '#,##0'
      EditFormat = '0'
      Calculated = True
    end
    object CDSet1CaDif2: TFloatField
      FieldKind = fkCalculated
      FieldName = 'CaDif2'
      DisplayFormat = '#,##0'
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
    object CDSet1PAY_RATE: TBCDField
      FieldName = 'PAY_RATE'
      DisplayFormat = '#,##0.0'
      EditFormat = '0'
      Precision = 16
      Size = 2
    end
    object CDSet1PY_DTE: TStringField
      FieldName = 'PY_DTE'
      EditMask = '9999-99-99;0;_'
      Size = 10
    end
    object CDSet1RPY_IJA: TBCDField
      FieldName = 'RPY_IJA'
      DisplayFormat = '#,##0'
      EditFormat = '0'
      Precision = 16
      Size = 2
    end
    object CDSet1CAL_RATE: TBCDField
      FieldName = 'CAL_RATE'
      DisplayFormat = '#,##0.0'
      EditFormat = '0'
      Precision = 16
      Size = 2
    end
    object CDSet1CAL_MONY: TBCDField
      FieldName = 'CAL_MONY'
      DisplayFormat = '#,##0'
      EditFormat = '0'
      Precision = 16
      Size = 2
    end
    object CDSet1REMK: TStringField
      FieldName = 'REMK'
      Size = 200
    end
    object CDSet1PY_DTE1: TStringField
      FieldName = 'PY_DTE1'
      EditMask = '9999-99-99;0;_'
      Size = 10
    end
    object CDSet1RPY_MONY: TBCDField
      FieldName = 'RPY_MONY'
      DisplayFormat = '#,##0'
      EditFormat = '0'
      Precision = 16
      Size = 2
    end
    object CDSet1CAL_RATE1: TBCDField
      FieldName = 'CAL_RATE1'
      DisplayFormat = '#,##0.0'
      EditFormat = '0'
      Precision = 16
      Size = 2
    end
    object CDSet1CAL_MONY1: TBCDField
      FieldName = 'CAL_MONY1'
      DisplayFormat = '#,##0'
      EditFormat = '0'
      Precision = 16
      Size = 2
    end
    object CDSet1REMK1: TStringField
      FieldName = 'REMK1'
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
    object CDSet1RPY_CNT: TBCDField
      FieldName = 'RPY_CNT'
      Precision = 5
      Size = 1
    end
    object CDSet1CaRPY_CNT: TStringField
      FieldKind = fkCalculated
      FieldName = 'CaRPY_CNT'
      Calculated = True
    end
  end
  object CDMgtNo: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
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
      #9#9'case ISNULL(b.COUNTS,0) WHEN 0 THEN '#39'N'#39' else '#39'Y'#39' END  FLAG'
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
    Left = 32
    Top = 131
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
  end
  object CDSetCnt: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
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
    Left = 31
    Top = 171
    object CDSetCntDAYS: TIntegerField
      FieldName = 'DAYS'
      DisplayFormat = '#,##0'
    end
    object CDSetCntNOW_PRINCP: TBCDField
      FieldName = 'NOW_PRINCP'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSetCntNOW_F_PRINCP: TBCDField
      FieldName = 'NOW_F_PRINCP'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSetCntNOW_IJA: TBCDField
      FieldName = 'NOW_IJA'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSetCntNOW_F_IJA: TBCDField
      FieldName = 'NOW_F_IJA'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSetCntNOW_RPY_PRINCP: TBCDField
      FieldName = 'NOW_RPY_PRINCP'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSetCntNOW_RPY_F_PRINCP: TBCDField
      FieldName = 'NOW_RPY_F_PRINCP'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSetCntNOW_RPY_IJA: TBCDField
      FieldName = 'NOW_RPY_IJA'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSetCntNOW_RPY_F_IJA: TBCDField
      FieldName = 'NOW_RPY_F_IJA'
      DisplayFormat = '#,##0'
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
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSetCntBEF_F_PRINCP: TBCDField
      FieldName = 'BEF_F_PRINCP'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSetCntBEF_IJA: TBCDField
      FieldName = 'BEF_IJA'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSetCntBEF_F_IJA: TBCDField
      FieldName = 'BEF_F_IJA'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSetCntBEF_RPY_PRINCP: TBCDField
      FieldName = 'BEF_RPY_PRINCP'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSetCntBEF_RPY_F_PRINCP: TBCDField
      FieldName = 'BEF_RPY_F_PRINCP'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSetCntBEF_RPY_IJA: TBCDField
      FieldName = 'BEF_RPY_IJA'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSetCntIJA_RAT: TBCDField
      FieldName = 'IJA_RAT'
      DisplayFormat = '#,##0'
      Precision = 7
    end
    object CDSetCntBEF_RPY_F_IJA: TBCDField
      FieldName = 'BEF_RPY_F_IJA'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSetCntCaNOW_SUM: TFloatField
      FieldKind = fkCalculated
      FieldName = 'CaNOW_SUM'
      DisplayFormat = '#,##0'
      Calculated = True
    end
    object CDSetCntCaNOW_F_SUM: TFloatField
      FieldKind = fkCalculated
      FieldName = 'CaNOW_F_SUM'
      DisplayFormat = '#,##0'
      Calculated = True
    end
    object CDSetCntNOW_RPY_CNT: TBCDField
      FieldName = 'NOW_RPY_CNT'
      DisplayFormat = '#,##0'
      Precision = 5
      Size = 1
    end
    object CDSetCntBEF_RPY_CNT: TBCDField
      FieldName = 'BEF_RPY_CNT'
      DisplayFormat = '#,##0'
      Precision = 5
      Size = 1
    end
  end
  object CDSetRate: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    Parameters = <>
    SQL.Strings = (
      ' select DISTINCT PAY_RATE'
      '      from GCOECDEM')
    Left = 31
    Top = 203
    object CDSetRatePAY_RATE: TBCDField
      FieldName = 'PAY_RATE'
      Precision = 7
    end
  end
  object CDSetDET: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    LockType = ltBatchOptimistic
    AfterEdit = CDSetDETAfterEdit
    OnCalcFields = CDSetDETCalcFields
    OnNewRecord = CDSetDETNewRecord
    Parameters = <>
    SQL.Strings = (
      ' select CONTACT_NO,'
      '        RPY_CNT,'
      '        ISNULL(MONY, 0)           MONY,'
      '        ISNULL(F_MONY,0)          F_MONY,    '
      '        ISNULL(IJA,0)             IJA,       '
      '        ISNULL(F_IJA,0)           F_IJA,     '
      '        ISNULL(NPAY_IJA,0)        NPAY_IJA,  '
      '        ISNULL(NPAY_F_IJA,0)      NPAY_F_IJA,'
      '        ISNULL(CPAY_IJA,0)        CPAY_IJA,  '
      '        ISNULL(CPAY_F_IJA,0)      CPAY_F_IJA,'
      '        ISNULL(CHG_MONY,0)        CHG_MONY,  '
      '        ISNULL(CHG_F_MONY,0)      CHG_F_MONY,'
      '        ISNULL(CAL_MONY,0)        CAL_MONY,  '
      '        ISNULL(IJA_MONY,0)        IJA_MONY,  '
      '        ISNULL(CAL_MONY1,0)       CAL_MONY1, '
      '        REG_USR,   '
      '        REGDTE,'
      '        '#39' '#39' FLAG'
      '   from GCOECDET')
    Left = 120
    Top = 101
    object CDSetDETCONTACT_NO: TStringField
      FieldName = 'CONTACT_NO'
      Size = 10
    end
    object CDSetDETMONY: TBCDField
      FieldName = 'MONY'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSetDETF_MONY: TBCDField
      FieldName = 'F_MONY'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSetDETIJA: TBCDField
      FieldName = 'IJA'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSetDETF_IJA: TBCDField
      FieldName = 'F_IJA'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSetDETNPAY_IJA: TBCDField
      FieldName = 'NPAY_IJA'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSetDETNPAY_F_IJA: TBCDField
      FieldName = 'NPAY_F_IJA'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSetDETCPAY_IJA: TBCDField
      FieldName = 'CPAY_IJA'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSetDETCPAY_F_IJA: TBCDField
      FieldName = 'CPAY_F_IJA'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSetDETCHG_MONY: TBCDField
      FieldName = 'CHG_MONY'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSetDETCHG_F_MONY: TBCDField
      FieldName = 'CHG_F_MONY'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSetDETCAL_MONY: TBCDField
      FieldName = 'CAL_MONY'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSetDETIJA_MONY: TBCDField
      FieldName = 'IJA_MONY'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSetDETCAL_MONY1: TBCDField
      FieldName = 'CAL_MONY1'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSetDETREG_USR2: TStringField
      FieldName = 'REG_USR'
      Size = 5
    end
    object CDSetDETREGDTE2: TStringField
      FieldName = 'REGDTE'
      Size = 10
    end
    object CDSetDETFLAG: TStringField
      FieldName = 'FLAG'
      Size = 1
    end
    object CDSetDETCaF_SUM: TFloatField
      FieldKind = fkCalculated
      FieldName = 'CaF_SUM'
      DisplayFormat = '#,##0'
      Calculated = True
    end
    object CDSetDETCaSUM: TFloatField
      FieldKind = fkCalculated
      FieldName = 'CaSUM'
      DisplayFormat = '#,##0'
      Calculated = True
    end
    object CDSetDETCaTOTAL: TFloatField
      FieldKind = fkCalculated
      FieldName = 'CaTOTAL'
      DisplayFormat = '#,##0'
      Calculated = True
    end
    object CDSetDETCaCAL_PLU: TFloatField
      FieldKind = fkCalculated
      FieldName = 'CaCAL_PLU'
      DisplayFormat = '#,##0'
      Calculated = True
    end
    object CDSetDETCaCAL_MIN: TFloatField
      FieldKind = fkCalculated
      FieldName = 'CaCAL_MIN'
      DisplayFormat = '#,##0'
      Calculated = True
    end
    object CDSetDETCaCAL_PLU1: TFloatField
      FieldKind = fkCalculated
      FieldName = 'CaCAL_PLU1'
      DisplayFormat = '#,##0'
      Calculated = True
    end
    object CDSetDETCaCAL_MIN1: TFloatField
      FieldKind = fkCalculated
      FieldName = 'CaCAL_MIN1'
      DisplayFormat = '#,##0'
      Calculated = True
    end
    object CDSetDETRPY_CNT: TBCDField
      FieldName = 'RPY_CNT'
      Precision = 5
      Size = 1
    end
  end
end
