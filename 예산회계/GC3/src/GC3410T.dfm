object GC3410S: TGC3410S
  Left = 227
  Top = 136
  BorderStyle = bsNone
  Caption = 'GC3410S  '#47532#49828#44592#48376#51221#48372#44288#47532
  ClientHeight = 351
  ClientWidth = 918
  Color = clBtnFace
  Font.Charset = HANGEUL_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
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
  TextHeight = 13
  object Panel3: TPanel
    Left = 0
    Top = 310
    Width = 918
    Height = 41
    Align = alBottom
    TabOrder = 0
    object BitBtnIns: TBitBtn
      Left = 566
      Top = 6
      Width = 85
      Height = 30
      Hint = #49888#44508' '#46321#47197#51012' '#54616#49901#49884#50724'.'
      Caption = #52628#44032'(&I)'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 1
      OnClick = BitBtnInsClick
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
      Left = 652
      Top = 6
      Width = 85
      Height = 30
      Hint = #49440#53469#54620'  '#51088#47308#47484' '#49325#51228#54633#45768#45796'.'
      Caption = #49325#51228'(&D)'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 2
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
      Left = 738
      Top = 6
      Width = 85
      Height = 30
      Hint = #51077#47141'/'#49688#51221#54620' '#45236#50857#51012' '#51200#51109#54633#45768#45796'.'
      Caption = #51200#51109'(&S)'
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
      Left = 824
      Top = 6
      Width = 85
      Height = 30
      Hint = #51089#50629#51012' '#51333#47308#54633#45768#45796'.'
      Caption = #51333#47308'(&X)'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 3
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
  object Panel2: TPanel
    Left = 0
    Top = 0
    Width = 918
    Height = 41
    Align = alTop
    TabOrder = 1
    object Label5: TLabel
      Left = 20
      Top = 12
      Width = 77
      Height = 15
      Caption = #44288#47532' '#48264#54840
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clMaroon
      Font.Height = -15
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object BitBtnSel: TBitBtn
      Left = 824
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
      Left = 101
      Top = 10
      Width = 193
      Height = 21
      ImeName = #54620#44397#50612'('#54620#44544')'
      ItemHeight = 13
      MaxLength = 8
      TabOrder = 0
      Text = 'DBC_MgtNo'
      OnChange = DBC_MgtNoChange
      OnClick = BitBtnSelClick
      OnKeyPress = DBC_MgtNoKeyPress
    end
  end
  object Pnl_DataArea: TPanel
    Left = 0
    Top = 41
    Width = 918
    Height = 269
    Align = alClient
    TabOrder = 2
    object Label1: TLabel
      Left = 19
      Top = 55
      Width = 77
      Height = 13
      Caption = #44552' '#50997' '#44592' '#44288
    end
    object Label2: TLabel
      Left = 649
      Top = 26
      Width = 77
      Height = 13
      Caption = #44228' '#50557' '#48264' '#54840
    end
    object Label4: TLabel
      Left = 19
      Top = 209
      Width = 77
      Height = 13
      Caption = #51088' '#49328' '#51333' '#47448
    end
    object Label3: TLabel
      Left = 324
      Top = 26
      Width = 77
      Height = 13
      Caption = #44148'       '#47749
    end
    object Label16: TLabel
      Left = 324
      Top = 209
      Width = 77
      Height = 13
      Caption = #51088' '#49328' '#48264' '#54840
    end
    object Label17: TLabel
      Left = 19
      Top = 26
      Width = 77
      Height = 13
      Caption = #47532' '#49828' '#44396' '#48516
    end
    object Label6: TLabel
      Left = 13
      Top = 86
      Width = 84
      Height = 13
      Caption = #44228#50557#49884#51089#51068#51088
    end
    object Label8: TLabel
      Left = 649
      Top = 209
      Width = 77
      Height = 13
      Caption = #44144' '#52824' '#44592' '#44036
    end
    object Label9: TLabel
      Left = 19
      Top = 116
      Width = 77
      Height = 13
      Caption = #49345' '#54872' '#44592' '#44036
    end
    object Label10: TLabel
      Left = 324
      Top = 116
      Width = 77
      Height = 13
      Caption = #49345' '#54872' '#51452' '#44592
    end
    object Label11: TLabel
      Left = 649
      Top = 116
      Width = 77
      Height = 13
      Alignment = taCenter
      Caption = #52509#49345#54872' '#54943#49688
    end
    object Label12: TLabel
      Left = 649
      Top = 177
      Width = 77
      Height = 13
      Alignment = taCenter
      Caption = #54868' '#54224' '#53076' '#46300
    end
    object Label13: TLabel
      Left = 649
      Top = 86
      Width = 77
      Height = 13
      Alignment = taCenter
      Caption = #44228' '#50557' '#54872' '#50984
    end
    object Label14: TLabel
      Left = 19
      Top = 147
      Width = 77
      Height = 13
      Alignment = taCenter
      Caption = #50896' '#54868' '#50896' '#44552
    end
    object Label15: TLabel
      Left = 649
      Top = 147
      Width = 77
      Height = 13
      Alignment = taCenter
      Caption = #51060'   '#51088'  '#50984
    end
    object Label18: TLabel
      Left = 871
      Top = 144
      Width = 30
      Height = 19
      Caption = ' % '
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -19
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label19: TLabel
      Left = 19
      Top = 177
      Width = 77
      Height = 13
      Alignment = taCenter
      Caption = #50808' '#54868' '#50896' '#44552
    end
    object Label20: TLabel
      Left = 324
      Top = 55
      Width = 77
      Height = 13
      Caption = #44228'       '#51340
    end
    object Label21: TLabel
      Left = 649
      Top = 55
      Width = 77
      Height = 13
      Caption = #44288' '#47532' '#48264' '#54840
    end
    object Label7: TLabel
      Left = 318
      Top = 86
      Width = 84
      Height = 13
      Caption = #44228#50557#51333#47308#51068#51088
    end
    object Label22: TLabel
      Left = 324
      Top = 177
      Width = 77
      Height = 13
      Alignment = taCenter
      Caption = #50808' '#54868' '#51060' '#51088
    end
    object Label23: TLabel
      Left = 324
      Top = 147
      Width = 77
      Height = 13
      Alignment = taCenter
      Caption = #51060'       '#51088
    end
    object Label24: TLabel
      Left = 267
      Top = 116
      Width = 28
      Height = 13
      Caption = #44060#50900
    end
    object Label25: TLabel
      Left = 863
      Top = 209
      Width = 28
      Height = 13
      Caption = #44060#50900
    end
    object Label26: TLabel
      Left = 9
      Top = 238
      Width = 90
      Height = 13
      Caption = #52572#52488#49345#54872#51068#51088
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlue
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label28: TLabel
      Left = 314
      Top = 238
      Width = 90
      Height = 13
      Caption = #52572#51333#49345#54872#51068#51088
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlue
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object DBLC_LeaCls: TDBLookupComboBox
      Left = 101
      Top = 23
      Width = 193
      Height = 21
      DataField = 'LEASE_CLS_CD'
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'CCD'
      ListField = 'CODNAME'
      ListSource = dsLea
      TabOrder = 0
      OnKeyPress = EnterKeyPress
    end
    object DBLC_BNKCD: TDBLookupComboBox
      Left = 101
      Top = 52
      Width = 193
      Height = 21
      DataField = 'BNK_CD'
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'CCD'
      ListField = 'CODNAME'
      ListSource = GCCmnDMS.DS08
      TabOrder = 3
      OnClick = DBLC_BNKCDClick
      OnKeyDown = BackKeyDown
      OnKeyPress = EnterKeyPress
    end
    object Dbe_LedNo: TDBEdit
      Left = 730
      Top = 23
      Width = 163
      Height = 21
      DataField = 'LEDGER_NO'
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 10
      TabOrder = 2
      OnKeyPress = EnterKeyPress
    end
    object DTP_SDte: TDateTimePicker
      Left = 101
      Top = 83
      Width = 193
      Height = 21
      Date = 36075.476696064810000000
      Time = 36075.476696064810000000
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 6
      OnClick = DTP_SDteChange
      OnChange = DTP_SDteChange
      OnKeyPress = EnterKeyPress
    end
    object DTP_EDte: TDateTimePicker
      Left = 407
      Top = 83
      Width = 213
      Height = 21
      Date = 36075.476800925930000000
      Time = 36075.476800925930000000
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 7
      OnClick = DTP_SDteChange
      OnChange = DTP_SDteChange
      OnKeyPress = EnterKeyPress
    end
    object DBE_ResTerm: TDBEdit
      Left = 730
      Top = 206
      Width = 129
      Height = 21
      DataField = 'RES_TERM'
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 3
      TabOrder = 20
      OnKeyPress = EnterKeyPress
    end
    object DBE_RpyTerm: TDBEdit
      Left = 101
      Top = 113
      Width = 161
      Height = 21
      TabStop = False
      Color = 14342874
      DataField = 'RPY_TERM'
      DataSource = DS1
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 3
      ParentFont = False
      ReadOnly = True
      TabOrder = 9
      OnKeyPress = EnterKeyPress
    end
    object CBO_RpyCd: TComboBox
      Left = 407
      Top = 113
      Width = 213
      Height = 21
      Style = csDropDownList
      ImeName = #54620#44397#50612'('#54620#44544')'
      ItemHeight = 13
      MaxLength = 2
      TabOrder = 10
      OnChange = CBO_RpyCdChange
      OnKeyPress = EnterKeyPress
      Items.Strings = (
        #45380
        #48152#44592
        #48516#44592
        #50900)
    end
    object DBE_RetCnt: TDBEdit
      Left = 730
      Top = 113
      Width = 163
      Height = 21
      DataField = 'T_RET_CNT'
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 3
      TabOrder = 11
      OnKeyPress = EnterKeyPress
    end
    object DBLC_CurCd: TDBLookupComboBox
      Left = 730
      Top = 174
      Width = 163
      Height = 21
      DataField = 'CUR_CD'
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'CCD'
      ListField = 'CODNAME'
      ListSource = GCCmnDMS.DS02
      TabOrder = 17
      OnKeyPress = EnterKeyPress
    end
    object DBE_ExcRat: TDBEdit
      Left = 730
      Top = 83
      Width = 163
      Height = 21
      DataField = 'EXC_RAT'
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 9
      TabOrder = 8
      OnKeyPress = EnterKeyPress
    end
    object DBE_Princp: TDBEdit
      Left = 101
      Top = 143
      Width = 193
      Height = 21
      DataField = 'PRINCP'
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 14
      TabOrder = 12
      OnKeyPress = EnterKeyPress
    end
    object DBE_IjaRate: TDBEdit
      Left = 730
      Top = 143
      Width = 147
      Height = 21
      DataField = 'IJA_RAT'
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 5
      TabOrder = 14
      OnExit = DBE_IjaRateExit
      OnKeyPress = EnterKeyPress
    end
    object Dbe_FisMgtNo: TDBEdit
      Left = 407
      Top = 206
      Width = 213
      Height = 21
      DataField = 'FXASSET_MGTNO'
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 19
      OnKeyPress = EnterKeyPress
    end
    object DBC_LeaNm: TComboBox
      Left = 407
      Top = 23
      Width = 213
      Height = 21
      ImeName = #54620#44397#50612'('#54620#44544')'
      ItemHeight = 13
      MaxLength = 20
      TabOrder = 1
      OnKeyPress = EnterKeyPress
    end
    object DBLC_AssetCd: TDBLookupComboBox
      Left = 101
      Top = 206
      Width = 193
      Height = 21
      DataField = 'ASSET_KND_CD'
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'ACCT_CD'
      ListField = 'ACCT_NM'
      ListSource = dsAC
      TabOrder = 18
      OnKeyPress = EnterKeyPress
    end
    object DBE_FPrintCp: TDBEdit
      Left = 101
      Top = 174
      Width = 193
      Height = 21
      DataField = 'F_PRINCP'
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 14
      TabOrder = 15
      OnKeyPress = EnterKeyPress
    end
    object DBCAccNo: TDBComboBox
      Left = 407
      Top = 52
      Width = 213
      Height = 21
      DataField = 'ACCNO'
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      ItemHeight = 13
      Sorted = True
      TabOrder = 4
      OnChange = DBCAccNoChange
      OnClick = DBCAccNoClick
      OnKeyPress = EnterKeyPress
    end
    object DBCMgtNo: TDBComboBox
      Left = 730
      Top = 52
      Width = 163
      Height = 21
      DataField = 'MGTNO'
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      ItemHeight = 13
      Sorted = True
      TabOrder = 5
      OnKeyPress = EnterKeyPress
    end
    object DBEdit1: TDBEdit
      Left = 407
      Top = 174
      Width = 213
      Height = 21
      DataField = 'F_IJA'
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 14
      TabOrder = 16
      OnKeyPress = EnterKeyPress
    end
    object DBEdit2: TDBEdit
      Left = 407
      Top = 143
      Width = 213
      Height = 21
      DataField = 'IJA'
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 14
      TabOrder = 13
      OnKeyPress = EnterKeyPress
    end
    object DTP_FRpy_Dte: TDateTimePicker
      Left = 101
      Top = 235
      Width = 193
      Height = 21
      Date = 36075.476696064810000000
      Time = 36075.476696064810000000
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 21
      OnClick = DTP_SDteChange
      OnChange = DTP_SDteChange
      OnKeyPress = EnterKeyPress
    end
    object DTP_FRpy_EDte: TDateTimePicker
      Left = 407
      Top = 235
      Width = 192
      Height = 21
      Date = 36075.476696064810000000
      Time = 36075.476696064810000000
      Enabled = False
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 22
      TabStop = False
      OnKeyPress = EnterKeyPress
    end
  end
  object DS1: TDataSource
    DataSet = CDSet1
    Left = 416
    Top = 9
  end
  object dsAC: TDataSource
    DataSet = CDSetAC
    Left = 768
    Top = 8
  end
  object dsLea: TDataSource
    DataSet = CDSetLea
    Left = 512
    Top = 8
  end
  object CDSet1: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    AfterEdit = CDSet1AfterEdit
    BeforePost = CDSet1BeforePost
    OnNewRecord = CDSet1NewRecord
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
      '      a.FRPY_DTE    FRPY_DTE,'
      #9#9'case ISNULL(b.COUNTS,0) WHEN 0 THEN '#39'N'#39' else '#39'Y'#39' END  FLAG'
      '   from'
      '  '#9'  ('
      '  '#9'    select MAX(LEASE_MGTNO)'#9#9' LEASE_MGTNO,'
      #9#9'  '#9'   ISNULL(COUNT(*),0)'#9' COUNTS'
      #9#9'  from GCLERPLT'
      #9#9' where LEASE_MGTNO = '#39'0'#39
      #9#9'   and (PRINCP > 0 or F_PRINCP > 0)'
      #9'  ) b, GCLEAMBT a'
      '  where a.LEASE_MGTNO LIKE  '#39'%'#39)
    Left = 392
    Top = 8
    object CDSet1LEASE_MGTNO: TStringField
      FieldName = 'LEASE_MGTNO'
      Size = 8
    end
    object CDSet1REG_USR: TStringField
      FieldName = 'REG_USR'
      Size = 5
    end
    object CDSet1REGDTE: TStringField
      FieldName = 'REGDTE'
      Size = 10
    end
    object CDSet1LEASE_CLS_CD: TStringField
      FieldName = 'LEASE_CLS_CD'
      Size = 2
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
    object CDSet1LEDGER_NO: TStringField
      FieldName = 'LEDGER_NO'
    end
    object CDSet1LEASE_NM: TStringField
      FieldName = 'LEASE_NM'
    end
    object CDSet1ASSET_KND_CD: TStringField
      FieldName = 'ASSET_KND_CD'
      Size = 6
    end
    object CDSet1FXASSET_MGTNO: TStringField
      FieldName = 'FXASSET_MGTNO'
      Size = 8
    end
    object CDSet1SDTE: TStringField
      FieldName = 'SDTE'
      Size = 10
    end
    object CDSet1EDTE: TStringField
      FieldName = 'EDTE'
      Size = 10
    end
    object CDSet1RES_TERM: TIntegerField
      FieldName = 'RES_TERM'
      DisplayFormat = '#,##0'
    end
    object CDSet1RPY_TERM: TIntegerField
      FieldName = 'RPY_TERM'
      DisplayFormat = '#,##0'
    end
    object CDSet1RPY_PRD_CD: TStringField
      FieldName = 'RPY_PRD_CD'
      Size = 2
    end
    object CDSet1T_RET_CNT: TIntegerField
      FieldName = 'T_RET_CNT'
      DisplayFormat = '#,##0'
    end
    object CDSet1CUR_CD: TStringField
      FieldName = 'CUR_CD'
      Size = 2
    end
    object CDSet1EXC_RAT: TBCDField
      FieldName = 'EXC_RAT'
      DisplayFormat = '#,##0.####'
      Precision = 9
    end
    object CDSet1PRINCP: TBCDField
      FieldName = 'PRINCP'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1F_PRINCP: TBCDField
      FieldName = 'F_PRINCP'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1IJA_RAT: TBCDField
      FieldName = 'IJA_RAT'
      DisplayFormat = '#,##0.##'
      Precision = 7
    end
    object CDSet1BOR_GBN: TStringField
      FieldName = 'BOR_GBN'
      Size = 10
    end
    object CDSet1HOSPI: TStringField
      FieldName = 'HOSPI'
      Size = 1
    end
    object CDSet1IJA: TBCDField
      FieldName = 'IJA'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1F_IJA: TBCDField
      FieldName = 'F_IJA'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1FLAG: TStringField
      FieldName = 'FLAG'
      Size = 1
    end
    object CDSet1FRPY_DTE: TStringField
      FieldName = 'FRPY_DTE'
      Size = 10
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
    Left = 496
    Top = 8
  end
  object CDSetAC: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    Parameters = <>
    SQL.Strings = (
      'SELECT AA.ACCT_CD, CC.ACCT_NM'
      'FROM GCCACCTT_CON AA,'
      '(SELECT ACCT_CD, LEVL'
      '  FROM GCCACCTT'
      ' WHERE ACCT_CD = '#39'12300'#39
      ' ) BB, GCCACCTT CC'
      'WHERE BB.ACCT_CD = (CASE BB.LEVL WHEN 0 THEN AA.ACCT0'
      '                                 WHEN 1 THEN AA.ACCT1'
      '                                 WHEN 2 THEN AA.ACCT2'
      '                                 WHEN 3 THEN AA.ACCT3'
      '                                 WHEN 4 THEN AA.ACCT4'
      '                                 WHEN 5 THEN AA.ACCT5'
      '                     END)'
      'and AA.ACCT_CD != '#39'12300'#39
      'and AA.ACCT_CD = CC.ACCT_CD')
    Left = 744
    Top = 8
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
      'select distinct ACCNO,'
      ' '#9'   BNK_CD,'
      ' '#9'   SEQNO'#9
      '  from GCMSVMBT'
      ' where BNK_CD like rtrim(:iBNK_CD) + '#39'%'#39
      '   and FUNDS_KND_CD like rtrim(:iFUNDS_KND_CD) + '#39'%'#39
      '   and ACCT_CD like rtrim(:iACCT_CD) + '#39'%'#39
      '   and ACCNO like rtrim(:iACCNO) + '#39'%'#39)
    Left = 576
    Top = 8
  end
end
