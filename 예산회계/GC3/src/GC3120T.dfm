object GC3120S: TGC3120S
  Left = 79
  Top = 128
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsSingle
  Caption = 'GC3120S '#50696#44552#54644#51648#44288#47532
  ClientHeight = 486
  ClientWidth = 857
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = #44404#47548#52404
  Font.Style = []
  FormStyle = fsMDIChild
  KeyPreview = True
  OldCreateOrder = True
  Position = poScreenCenter
  Visible = True
  OnClose = FormClose
  OnCloseQuery = FormCloseQuery
  OnCreate = FormCreate
  OnKeyDown = FormKeyDown
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 12
  object sgd_accnolist: TStringGrid
    Left = 199
    Top = 141
    Width = 508
    Height = 120
    TabStop = False
    ColCount = 6
    DefaultColWidth = 60
    DefaultRowHeight = 18
    RowCount = 6
    Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRowSelect]
    TabOrder = 3
    Visible = False
    OnDblClick = sgd_accnolistDblClick
    OnExit = sgd_accnolistExit
    OnKeyDown = sgd_accnolistKeyDown
    ColWidths = (
      8
      76
      134
      120
      87
      57)
  end
  object pn_data: TPanel
    Left = 0
    Top = 96
    Width = 857
    Height = 341
    Align = alClient
    TabOrder = 1
    object Label21: TLabel
      Left = 313
      Top = 233
      Width = 392
      Height = 15
      Caption = '[                                               ]'
      Color = clBtnFace
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -15
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentColor = False
      ParentFont = False
    end
    object Bevel4: TBevel
      Left = 24
      Top = 293
      Width = 780
      Height = 38
      Style = bsRaised
    end
    object Bevel3: TBevel
      Left = 24
      Top = 170
      Width = 780
      Height = 118
      Style = bsRaised
    end
    object Bevel2: TBevel
      Left = 24
      Top = 131
      Width = 780
      Height = 38
      Style = bsRaised
    end
    object Label20: TLabel
      Left = 313
      Top = 206
      Width = 392
      Height = 15
      Caption = '[                                               ]'
      Color = clBtnFace
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -15
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentColor = False
      ParentFont = False
    end
    object Label19: TLabel
      Left = 314
      Top = 179
      Width = 392
      Height = 15
      Caption = '[                                               ]'
      Color = clBtnFace
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -15
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentColor = False
      ParentFont = False
    end
    object Label1: TLabel
      Left = 43
      Top = 144
      Width = 96
      Height = 12
      Caption = #50896#44552' '#51064#52636#44552#50529'(1)'
    end
    object Label3: TLabel
      Left = 42
      Top = 179
      Width = 60
      Height = 12
      Caption = #52509#49688#51077#51060#51088
    end
    object Label5: TLabel
      Left = 88
      Top = 208
      Width = 60
      Height = 12
      Caption = '-)'#48277' '#51064' '#49464
    end
    object Label6: TLabel
      Left = 88
      Top = 232
      Width = 60
      Height = 12
      Caption = '-)'#44592#53440#44277#51228
    end
    object Label8: TLabel
      Left = 381
      Top = 234
      Width = 48
      Height = 12
      Alignment = taRightJustify
      Caption = #44277#51228#51201#50836
    end
    object Label9: TLabel
      Left = 357
      Top = 207
      Width = 72
      Height = 12
      Alignment = taRightJustify
      Caption = #44284#49464#54364#51456#44552#50529
    end
    object Label10: TLabel
      Left = 43
      Top = 260
      Width = 102
      Height = 12
      Caption = #44277#51228#54980#49688#51077#51060#51088'(2)'
    end
    object Label11: TLabel
      Left = 43
      Top = 307
      Width = 96
      Height = 12
      Caption = #49892' '#51064#52636#44552#50529'(1+2)'
    end
    object Label13: TLabel
      Left = 294
      Top = 143
      Width = 12
      Height = 12
      Caption = #8594
    end
    object Label14: TLabel
      Left = 330
      Top = 144
      Width = 96
      Height = 12
      Alignment = taRightJustify
      Caption = #45824#52404#50696#44552#44228#51340#48264#54840
    end
    object Label15: TLabel
      Left = 295
      Top = 259
      Width = 12
      Height = 12
      Caption = #8594
    end
    object Label16: TLabel
      Left = 330
      Top = 261
      Width = 96
      Height = 12
      Alignment = taRightJustify
      Caption = #45824#52404#50696#44552#44228#51340#48264#54840
    end
    object Label12: TLabel
      Left = 339
      Top = 180
      Width = 90
      Height = 12
      Alignment = taRightJustify
      Caption = #48120#49688' + '#49688#51077#51060#51088
    end
    object Label18: TLabel
      Left = 558
      Top = 179
      Width = 9
      Height = 15
      Caption = '+'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -15
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label22: TLabel
      Left = 40
      Top = 14
      Width = 48
      Height = 12
      Caption = #51204#54364#48264#54840
    end
    object Label23: TLabel
      Left = 40
      Top = 49
      Width = 48
      Height = 12
      Caption = #54644#51648#51068#51088
    end
    object Label24: TLabel
      Left = 15
      Top = 76
      Width = 72
      Height = 12
      Caption = #50696#44552#52376#47532#44396#48516
    end
    object Label25: TLabel
      Left = 40
      Top = 101
      Width = 48
      Height = 12
      Caption = #54644#51648#51201#50836
    end
    object Label26: TLabel
      Left = 368
      Top = 75
      Width = 48
      Height = 12
      Caption = #44228#51221#44284#47785
    end
    object Panel1: TPanel
      Left = 615
      Top = 6
      Width = 235
      Height = 150
      TabOrder = 1
      Visible = False
      object Label27: TLabel
        Left = 84
        Top = 26
        Width = 48
        Height = 12
        Caption = #51088#44552#51333#47448
      end
      object Label29: TLabel
        Left = 84
        Top = 50
        Width = 48
        Height = 12
        Caption = #50696#44552#51333#47785
      end
      object Label30: TLabel
        Left = 84
        Top = 74
        Width = 48
        Height = 12
        Caption = #44552#50997#44592#44288
      end
      object Label31: TLabel
        Left = 83
        Top = 98
        Width = 48
        Height = 12
        Caption = #51068#47144#48264#54840
      end
      object Label28: TLabel
        Left = 8
        Top = 8
        Width = 24
        Height = 12
        Caption = #50896#44552
      end
      object Label32: TLabel
        Left = 186
        Top = 8
        Width = 24
        Height = 12
        Caption = #51060#51088
      end
      object Label33: TLabel
        Left = 47
        Top = 8
        Width = 108
        Height = 12
        Caption = #45824#52404#44228#51340#51221#48372'(hide)'
      end
      object Label34: TLabel
        Left = 83
        Top = 122
        Width = 48
        Height = 12
        Caption = #44228#51221#44284#47785
      end
      object dbed_trans_kind: TDBEdit
        Left = 8
        Top = 26
        Width = 49
        Height = 20
        TabStop = False
        Color = clSilver
        DataField = 'TRANS_FUNDS_KND'
        DataSource = DS1
        ImeName = #54620#44397#50612'('#54620#44544')'
        TabOrder = 0
      end
      object dbed_trans_svg: TDBEdit
        Left = 8
        Top = 48
        Width = 49
        Height = 20
        TabStop = False
        Color = clSilver
        DataField = 'TRANS_SVG_CD'
        DataSource = DS1
        ImeName = #54620#44397#50612'('#54620#44544')'
        TabOrder = 1
      end
      object dbed_trans_bnk: TDBEdit
        Left = 8
        Top = 72
        Width = 49
        Height = 20
        TabStop = False
        Color = clSilver
        DataField = 'TRANS_BNK_CD'
        DataSource = DS1
        ImeName = #54620#44397#50612'('#54620#44544')'
        TabOrder = 2
      end
      object dbed_trans_seqno: TDBEdit
        Left = 8
        Top = 96
        Width = 49
        Height = 20
        TabStop = False
        Color = clSilver
        DataField = 'TRANS_SEQNO'
        DataSource = DS1
        ImeName = #54620#44397#50612'('#54620#44544')'
        TabOrder = 3
      end
      object dbed_ija_kind: TDBEdit
        Left = 170
        Top = 24
        Width = 49
        Height = 20
        TabStop = False
        Color = clSilver
        DataField = 'IJA_FUNDS_KND'
        DataSource = DS1
        ImeName = #54620#44397#50612'('#54620#44544')'
        TabOrder = 4
      end
      object dbed_ija_svg: TDBEdit
        Left = 170
        Top = 48
        Width = 49
        Height = 20
        TabStop = False
        Color = clSilver
        DataField = 'IJA_SVG_CD'
        DataSource = DS1
        ImeName = #54620#44397#50612'('#54620#44544')'
        TabOrder = 5
      end
      object dbed_ija_bnk: TDBEdit
        Left = 170
        Top = 72
        Width = 49
        Height = 20
        TabStop = False
        Color = clSilver
        DataField = 'IJA_BNK_CD'
        DataSource = DS1
        ImeName = #54620#44397#50612'('#54620#44544')'
        TabOrder = 6
      end
      object dbed_ija_seqno: TDBEdit
        Left = 170
        Top = 96
        Width = 49
        Height = 20
        TabStop = False
        Color = clSilver
        DataField = 'IJA_SEQNO'
        DataSource = DS1
        ImeName = #54620#44397#50612'('#54620#44544')'
        TabOrder = 7
      end
      object dbed_trans_acct: TDBEdit
        Left = 8
        Top = 120
        Width = 49
        Height = 20
        Color = clSilver
        DataField = 'TRANS_ACCT_CD'
        DataSource = DS1
        ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
        TabOrder = 8
      end
      object dbed_ija_acct: TDBEdit
        Left = 170
        Top = 120
        Width = 49
        Height = 20
        Color = clSilver
        DataField = 'IJA_ACCT_CD'
        DataSource = DS1
        ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
        TabOrder = 9
      end
    end
    object dbed_slpno: TDBEdit
      Left = 102
      Top = 13
      Width = 179
      Height = 16
      TabStop = False
      BorderStyle = bsNone
      Color = clBtnFace
      DataField = 'SLPNO_1'
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      ReadOnly = True
      TabOrder = 0
      OnChange = dbed_slpnoChange
    end
    object dtp_fis_dte: TDateTimePicker
      Left = 103
      Top = 44
      Width = 98
      Height = 20
      Date = 36128.444900925930000000
      Time = 36128.444900925930000000
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 2
    end
    object DBEdit1: TDBEdit
      Left = 104
      Top = 72
      Width = 32
      Height = 20
      DataField = 'SVG_TRS_CD'
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 3
    end
    object DBLCBox10: TDBLookupComboBox
      Left = 136
      Top = 72
      Width = 119
      Height = 20
      DataField = 'SVG_TRS_CD'
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'CCD'
      ListField = 'CODNAME'
      ListSource = GCCmnDMS.DS10
      TabOrder = 4
    end
    object ed_close_acct: TEdit
      Left = 424
      Top = 71
      Width = 48
      Height = 20
      TabStop = False
      Color = clSilver
      ImeName = #54620#44397#50612'('#54620#44544')'
      ReadOnly = True
      TabOrder = 5
      OnChange = ed_close_acctChange
    end
    object dblk_acct_nm: TDBLookupComboBox
      Left = 471
      Top = 71
      Width = 139
      Height = 20
      Color = clSilver
      DataField = 'acct_cd'
      DataSource = DS1
      Enabled = False
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'ACCT_CD'
      ListField = 'ACCT_NM'
      ListSource = GCCmnDMS.DSAC
      ReadOnly = True
      TabOrder = 6
      TabStop = False
      OnClick = dblk_acct_nmClick
      OnEnter = dblk_acct_nmEnter
    end
    object DBE13: TDBEdit
      Left = 103
      Top = 98
      Width = 507
      Height = 20
      DataField = 'CLS_COMMENT'
      DataSource = DS1
      ImeMode = imSHanguel
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 7
    end
    object DBE1: TDBEdit
      Left = 164
      Top = 140
      Width = 121
      Height = 20
      DataField = 'GET_MONY'
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 8
      OnExit = DBE8Exit
    end
    object DBE2: TDBEdit
      Left = 433
      Top = 140
      Width = 173
      Height = 20
      DataField = 'TRANS_ACCNO'
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 9
      OnChange = DBE2Change
    end
    object DBE3: TDBEdit
      Left = 164
      Top = 176
      Width = 121
      Height = 20
      DataField = 'T_INCOME_IJA'
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 10
      OnChange = DBE3Change
      OnExit = DBE8Exit
    end
    object ed_misu: TEdit
      Left = 432
      Top = 176
      Width = 123
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 11
      OnChange = ed_misuChange
      OnExit = ed_misuExit
    end
    object pn_ija: TPanel
      Left = 569
      Top = 176
      Width = 121
      Height = 21
      Alignment = taRightJustify
      BevelOuter = bvLowered
      TabOrder = 12
    end
    object pn_misu: TPanel
      Left = 721
      Top = 177
      Width = 121
      Height = 21
      Alignment = taRightJustify
      BevelOuter = bvLowered
      TabOrder = 13
      Visible = False
    end
    object DBE6: TDBEdit
      Left = 164
      Top = 203
      Width = 121
      Height = 20
      DataField = 'COTAX'
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 14
      OnExit = DBE8Exit
    end
    object DBE7: TDBEdit
      Left = 433
      Top = 203
      Width = 121
      Height = 20
      DataField = 'TAXST'
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 15
      OnExit = DBE8Exit
    end
    object DBE8: TDBEdit
      Left = 164
      Top = 228
      Width = 121
      Height = 20
      DataField = 'EDUCT_MONY'
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 16
      OnExit = DBE8Exit
    end
    object DBE9: TDBEdit
      Left = 433
      Top = 229
      Width = 260
      Height = 20
      DataField = 'EDUCT_COMMENT'
      DataSource = DS1
      ImeMode = imSHanguel
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 17
    end
    object DBE10: TDBEdit
      Left = 164
      Top = 255
      Width = 121
      Height = 20
      TabStop = False
      Color = clSilver
      DataField = 'Ca_After_IJA'
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      ReadOnly = True
      TabOrder = 18
    end
    object DBE11: TDBEdit
      Left = 433
      Top = 259
      Width = 172
      Height = 20
      DataField = 'IJA_TRANS_ACCNO'
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 19
      OnChange = DBE11Change
    end
    object DBE12: TDBEdit
      Left = 164
      Top = 302
      Width = 121
      Height = 20
      TabStop = False
      Color = clSilver
      DataField = 'Ca_Real_Get_Mony'
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      ReadOnly = True
      TabOrder = 20
    end
  end
  object pn_input: TPanel
    Left = 0
    Top = 0
    Width = 857
    Height = 96
    Align = alTop
    TabOrder = 0
    object Bevel1: TBevel
      Left = 1
      Top = 48
      Width = 855
      Height = 47
      Align = alBottom
      Style = bsRaised
    end
    object lbl_cap: TLabel
      Left = 415
      Top = 63
      Width = 8
      Height = 13
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object TLabel
      Left = 17
      Top = 19
      Width = 52
      Height = 12
      Caption = #44228#51340#48264#54840
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label17: TLabel
      Left = 17
      Top = 66
      Width = 48
      Height = 12
      Caption = #51088#44552#51333#47448
    end
    object Label2: TLabel
      Left = 230
      Top = 66
      Width = 48
      Height = 12
      Caption = #50696#44552#51333#47785
    end
    object Label4: TLabel
      Left = 413
      Top = 65
      Width = 48
      Height = 12
      Caption = #50696#52824#44592#44288
    end
    object Label7: TLabel
      Left = 605
      Top = 64
      Width = 48
      Height = 12
      Caption = #51068#47144#48264#54840
    end
    object Label35: TLabel
      Left = 483
      Top = 66
      Width = 48
      Height = 12
      Caption = #50696#52824#44592#44288
    end
    object Label36: TLabel
      Left = 721
      Top = 66
      Width = 48
      Height = 12
      Caption = #51068#47144#48264#54840
    end
    object bbt_sel: TBitBtn
      Left = 750
      Top = 7
      Width = 100
      Height = 35
      Hint = #51312#44148#50640' '#47582#45716' '#51088#47308#47484' '#51312#54924#54616#44256' '#50630#51004#47732' '#49888#44508#46321#47197#54624#49688' '#51080#49845#45768#45796'.'
      Caption = #51312#54924'(&F)'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 5
      OnClick = bbt_selClick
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
    object combx_accno: TComboBox
      Left = 78
      Top = 14
      Width = 212
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      ItemHeight = 12
      Sorted = True
      TabOrder = 0
      OnChange = combx_accnoChange
      OnDropDown = combx_accnoDropDown
      OnKeyDown = combx_accnoKeyDown
    end
    object ed_Kind: TEdit
      Left = 79
      Top = 62
      Width = 25
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 2
      TabOrder = 1
      OnChange = ed_kindChange
    end
    object ed_Save: TEdit
      Left = 292
      Top = 62
      Width = 23
      Height = 20
      CharCase = ecUpperCase
      ImeMode = imSAlpha
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 2
      TabOrder = 2
      OnChange = ed_SaveChange
    end
    object ed_Bank: TEdit
      Left = 543
      Top = 62
      Width = 23
      Height = 20
      CharCase = ecUpperCase
      ImeMode = imSAlpha
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 2
      TabOrder = 3
      OnChange = ed_BankChange
    end
    object ed_Seqno: TEdit
      Left = 780
      Top = 62
      Width = 48
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 5
      TabOrder = 4
    end
    object dblcombx_funds_knd: TDBLookupComboBox
      Left = 105
      Top = 62
      Width = 116
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'CCD'
      ListField = 'CODNAME'
      ListSource = GCCmnDMS.DS01
      TabOrder = 6
      OnClick = dblcombx_funds_kndClick
    end
    object dblcombx_save: TDBLookupComboBox
      Left = 314
      Top = 62
      Width = 154
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'CCD'
      ListField = 'CODNAME'
      ListSource = GCCmnDMS.DS09
      TabOrder = 7
      OnClick = dblcombx_saveClick
    end
    object dblcombx_Bank: TDBLookupComboBox
      Left = 564
      Top = 62
      Width = 144
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'CCD'
      ListField = 'CODNAME'
      ListSource = GCCmnDMS.DS08
      TabOrder = 8
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 437
    Width = 857
    Height = 49
    Align = alBottom
    TabOrder = 2
    object bbt_trs: TBitBtn
      Left = 7
      Top = 7
      Width = 125
      Height = 35
      Hint = #54644#51648#45236#50669#50640' '#45824#54620' '#50696#44552#45824#52404' '#44208#51032#49436' '#44288#47532#54868#47732#51004#47196' '#51060#46041#54633#45768#45796'.'
      Caption = #54644#51648' '#45824#52404#44208#51032
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 1
      OnClick = bbt_trsClick
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000130B0000130B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
        33333333333FFFFFFFFF333333000000000033333377777777773333330FFFFF
        FFF03333337F333333373333330FFFFFFFF03333337F3FF3FFF73333330F00F0
        00F03333F37F773777373330330FFFFFFFF03337FF7F3F3FF3F73339030F0800
        F0F033377F7F737737373339900FFFFFFFF03FF7777F3FF3FFF70999990F00F0
        00007777777F7737777709999990FFF0FF0377777777FF37F3730999999908F0
        F033777777777337F73309999990FFF0033377777777FFF77333099999000000
        3333777777777777333333399033333333333337773333333333333903333333
        3333333773333333333333303333333333333337333333333333}
      NumGlyphs = 2
    end
    object bbt_New: TBitBtn
      Left = 452
      Top = 7
      Width = 100
      Height = 35
      Cursor = crHandPoint
      Hint = #51312#54924#51312#44148#44284' '#51312#54924#45236#50857#51012'  Clear'#54633#45768#45796'. '
      Caption = 'Clear(&N)'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 2
      OnClick = bbt_newClick
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000120B0000120B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00330000000000
        033333777777777773333330777777703333333773F333773333333330888033
        33333FFFF7FFF7FFFFFF0000000000000003777777777777777F0FFFFFFFFFF9
        FF037F3333333337337F0F78888888887F037F33FFFFFFFFF37F0F7000000000
        8F037F3777777777F37F0F70AAAAAAA08F037F37F3333337F37F0F70ADDDDDA0
        8F037F37F3333337F37F0F70A99A99A08F037F37F3333337F37F0F70A99A99A0
        8F037F37F3333337F37F0F70AAAAAAA08F037F37FFFFFFF7F37F0F7000000000
        8F037F3777777777337F0F77777777777F037F3333333333337F0FFFFFFFFFFF
        FF037FFFFFFFFFFFFF7F00000000000000037777777777777773}
      NumGlyphs = 2
    end
    object bbt_CloseSet: TBitBtn
      Left = 131
      Top = 7
      Width = 125
      Height = 35
      Hint = #44208#51032#45824#52404#51204#54364#48156#49373#50630#51060' '#44592#48376#51221#48372#50640' '#54644#51648#47484' '#54869#51221#54633#45768#45796'.'
      Caption = #44228#51340#54644#51648#54869#51221
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 5
      OnClick = bbt_CloseSetClick
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000120B0000120B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333000003
        333333333F777773FF333333008888800333333377333F3773F3333077870787
        7033333733337F33373F3308888707888803337F33337F33337F330777880887
        7703337F33337FF3337F3308888000888803337F333777F3337F330777700077
        7703337F33377733337F33088888888888033373FFFFFFFFFF73333000000000
        00333337777777777733333308033308033333337F7F337F7F33333308033308
        033333337F7F337F7F33333308033308033333337F73FF737F33333377800087
        7333333373F77733733333333088888033333333373FFFF73333333333000003
        3333333333777773333333333333333333333333333333333333}
      NumGlyphs = 2
    end
    object bbt_CloseNul: TBitBtn
      Left = 255
      Top = 7
      Width = 125
      Height = 35
      Hint = #44592#48376#51221#48372' '#54644#51648#51068#51088#47484' '#52712#49548#54633#45768#45796
      Caption = #44228#51340#54644#51648#52712#49548
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 6
      OnClick = bbt_CloseSetClick
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000120B0000120B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333000003
        333333333F777773FF333333008888800333333377333F3773F3333077870787
        7033333733337F33373F3308888707888803337F33337F33337F330777880887
        7703337F33337FF3337F3308888000888803337F333777F3337F330777700077
        7703337F33377733337FB3088888888888033373FFFFFFFFFF733B3000000000
        0033333777777777773333BBBB3333080333333333F3337F7F33BBBB707BB308
        03333333373F337F7F3333BB08033308033333337F7F337F7F333B3B08033308
        033333337F73FF737F33B33B778000877333333373F777337333333B30888880
        33333333373FFFF73333333B3300000333333333337777733333}
      NumGlyphs = 2
    end
    object bbt_save: TBitBtn
      Left = 551
      Top = 7
      Width = 100
      Height = 35
      Cursor = crHandPoint
      Hint = #49888#44508'/'#49688#51221#54620' '#45236#50857#51012' '#51200#51109#54633#45768#45796'.'
      Caption = #51200#51109'(&S)'
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      OnClick = bbt_saveClick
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
    object bbt_del: TBitBtn
      Left = 650
      Top = 7
      Width = 100
      Height = 35
      Hint = #51312#54924#46108' '#45236#50857#51012' '#49325#51228#54633#45768#45796'.'
      Caption = #49325#51228'(&D)'
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 3
      OnClick = bbt_delClick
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
    object bbt_end: TBitBtn
      Left = 749
      Top = 7
      Width = 100
      Height = 35
      Cursor = crHandPoint
      Caption = #51333#47308'(&X)'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 4
      OnClick = bbt_endClick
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
  object DS1: TDataSource
    DataSet = CDSet1
    Left = 374
    Top = 10
  end
  object CDSet1: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    LockType = ltBatchOptimistic
    AfterOpen = CDSet1AfterOpen
    AfterClose = CDSet1AfterClose
    AfterEdit = CDSet1AfterEdit
    BeforePost = CDSet1BeforePost
    OnCalcFields = CDSet1CalcFields
    OnNewRecord = CDSet1NewRecord
    Parameters = <>
    SQL.Strings = (
      '  SELECT B.FUNDS_KND_CD              FUNDS_KND_CD,'
      ' '#9'     B.ACCT_CD'#9'                 ACCT_CD,'
      ' '#9'     B.SVG_CD'#9'                 SVG_CD,'
      ' '#9'     B.BNK_CD'#9'                 BNK_CD,'
      ' '#9'     B.SEQNO                     SEQNO,'
      ' '#9'     B.ACCNO'#9'                 ACCNO,'
      ' '#9'     A.FIS_DTE'#9'                 FIS_DTE,'
      ' '#9'     A.REG_USR'#9'                 REG_USR,'
      ' '#9'     A.REGDTE'#9'                 REGDTE,'
      ' '#9'     A.UPDTPS'#9'                 UPDTPS,'
      ' '#9'     A.UPDT_DTE                  UPDT_DTE,'
      '         ISNULL(A.GET_MONY, 0)       GET_MONY,'
      #9'     A.SVG_TRS_CD                SVG_TRS_CD,'
      #9'     A.TRANS_FUNDS_KND           TRANS_FUNDS_KND,'
      #9'     A.TRANS_SVG_CD              TRANS_SVG_CD,'
      #9'     A.TRANS_BNK_CD              TRANS_BNK_CD,'
      #9'     A.TRANS_SEQNO               TRANS_SEQNO,'
      #9'     C.ACCT_CD                     TRANS_ACCT_CD,'
      ' '#9'     C.ACCNO                     TRANS_ACCNO,'
      ' '#9'     A.IJA_FUNDS_KND             IJA_FUNDS_KND,'
      ' '#9'     A.IJA_SVG_CD                IJA_SVG_CD,'
      ' '#9'     A.IJA_BNK_CD                IJA_BNK_CD,'
      ' '#9'     A.IJA_SEQNO                 IJA_SEQNO,'
      #9'     D.ACCT_CD                   IJA_ACCT_CD,'
      ' '#9'     D.ACCNO                     IJA_TRANS_ACCNO,'
      ' '#9'     ISNULL(A.T_INCOME_IJA, 0)   T_INCOME_IJA,'
      ' '#9'     ISNULL(A.TAXST, 0)          TAXST,'
      ' '#9'     ISNULL(A.COTAX, 0)          COTAX,'
      ' '#9'     ISNULL(A.EDUCT_MONY,0)      EDUCT_MONY,'
      '         A.SLPNO_1                   SLPNO_1,'
      '         A.SLPNO_2                   SLPNO_2,'
      '         A.SLPNO_3                   SLPNO_3,'
      '         A.CLS_COMMENT               CLS_COMMENT,'
      ' '#9'     A.EDUCT_COMMENT             EDUCT_COMMENT,'
      ' '#9'     B.HOSPI                     HOSPI,'
      '                 '#39' '#39'                              FLAG'
      #9' FROM GCMSVEXT A, GCMSVMBT B, GCMSVMBT C, GCMSVMBT D'
      '        WHERE B.SEQNO        =  A.SEQNO'
      '          AND B.FUNDS_KND_CD =  A.FUNDS_KND_CD'
      '          AND B.SVG_CD       =  A.SVG_CD'
      '          AND B.BNK_CD       =  A.BNK_CD'
      '          AND C.FUNDS_KND_CD =* A.TRANS_FUNDS_KND'
      '          AND C.SVG_CD       =* A.TRANS_SVG_CD'
      '          AND C.BNK_CD       =* A.TRANS_BNK_CD'
      '          AND C.SEQNO        =* A.TRANS_SEQNO'
      '          AND D.FUNDS_KND_CD =* A.IJA_FUNDS_KND'
      '          AND D.SVG_CD       =* A.IJA_SVG_CD'
      '          AND D.BNK_CD       =* A.IJA_BNK_CD'
      '          AND D.SEQNO        =* A.IJA_SEQNO'
      '          AND A.FUNDS_KND_CD LIKE '#39'%'#39
      '          AND A.SVG_CD       LIKE '#39'%'#39
      '          AND A.BNK_CD       LIKE '#39'%'#39
      '          AND A.SEQNO        LIKE '#39'%'#39)
    Left = 344
    Top = 8
    object CDSet1FUNDS_KND_CD: TStringField
      FieldName = 'FUNDS_KND_CD'
      OnChange = CDSet1FUNDS_KND_CDChange
      Size = 2
    end
    object CDSet1ACCT_CD: TStringField
      DisplayWidth = 9
      FieldName = 'ACCT_CD'
      Size = 9
    end
    object CDSet1SVG_CD: TStringField
      FieldName = 'SVG_CD'
      Size = 2
    end
    object CDSet1BNK_CD: TStringField
      FieldName = 'BNK_CD'
      Size = 2
    end
    object CDSet1SEQNO: TStringField
      FieldName = 'SEQNO'
      Size = 5
    end
    object CDSet1ACCNO: TStringField
      FieldName = 'ACCNO'
      Size = 22
    end
    object CDSet1FIS_DTE: TStringField
      FieldName = 'FIS_DTE'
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
    object CDSet1UPDTPS: TStringField
      FieldName = 'UPDTPS'
      Size = 5
    end
    object CDSet1UPDT_DTE: TStringField
      FieldName = 'UPDT_DTE'
      Size = 10
    end
    object CDSet1GET_MONY: TBCDField
      FieldName = 'GET_MONY'
      DisplayFormat = '##,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1SVG_TRS_CD: TStringField
      FieldName = 'SVG_TRS_CD'
      Size = 2
    end
    object CDSet1TRANS_FUNDS_KND: TStringField
      FieldName = 'TRANS_FUNDS_KND'
      Size = 2
    end
    object CDSet1TRANS_SVG_CD: TStringField
      FieldName = 'TRANS_SVG_CD'
      Size = 2
    end
    object CDSet1TRANS_BNK_CD: TStringField
      FieldName = 'TRANS_BNK_CD'
      Size = 2
    end
    object CDSet1TRANS_SEQNO: TStringField
      FieldName = 'TRANS_SEQNO'
      Size = 5
    end
    object CDSet1TRANS_ACCNO: TStringField
      FieldName = 'TRANS_ACCNO'
      Size = 22
    end
    object CDSet1IJA_FUNDS_KND: TStringField
      FieldName = 'IJA_FUNDS_KND'
      Size = 2
    end
    object CDSet1IJA_SVG_CD: TStringField
      FieldName = 'IJA_SVG_CD'
      Size = 2
    end
    object CDSet1IJA_BNK_CD: TStringField
      FieldName = 'IJA_BNK_CD'
      Size = 2
    end
    object CDSet1IJA_SEQNO: TStringField
      FieldName = 'IJA_SEQNO'
      Size = 5
    end
    object CDSet1IJA_TRANS_ACCNO: TStringField
      FieldName = 'IJA_TRANS_ACCNO'
      Size = 22
    end
    object CDSet1T_INCOME_IJA: TBCDField
      FieldName = 'T_INCOME_IJA'
      DisplayFormat = '##,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1TAXST: TBCDField
      FieldName = 'TAXST'
      DisplayFormat = '##,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1COTAX: TBCDField
      FieldName = 'COTAX'
      DisplayFormat = '##,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1EDUCT_MONY: TBCDField
      FieldName = 'EDUCT_MONY'
      DisplayFormat = '##,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1SLPNO_1: TStringField
      FieldName = 'SLPNO_1'
      Size = 15
    end
    object CDSet1SLPNO_2: TStringField
      FieldName = 'SLPNO_2'
      Size = 15
    end
    object CDSet1SLPNO_3: TStringField
      FieldName = 'SLPNO_3'
      Size = 15
    end
    object CDSet1CLS_COMMENT: TStringField
      FieldName = 'CLS_COMMENT'
      Size = 100
    end
    object CDSet1HOSPI: TStringField
      FieldName = 'HOSPI'
      Size = 1
    end
    object CDSet1EDUCT_COMMENT: TStringField
      FieldName = 'EDUCT_COMMENT'
      Size = 100
    end
    object CDSet1FLAG: TStringField
      FieldName = 'FLAG'
      Size = 1
    end
    object CDSet1Ca_After_IJA: TFloatField
      FieldKind = fkCalculated
      FieldName = 'Ca_After_IJA'
      OnChange = CDSet1FUNDS_KND_CDChange
      DisplayFormat = '#,##0'
      currency = True
      Calculated = True
    end
    object CDSet1Ca_Real_Get_Mony: TFloatField
      FieldKind = fkCalculated
      FieldName = 'Ca_Real_Get_Mony'
      OnChange = CDSet1FUNDS_KND_CDChange
      DisplayFormat = '#,##0'
      currency = True
      Calculated = True
    end
    object CDSet1acct_cd_lk: TStringField
      FieldKind = fkLookup
      FieldName = 'acct_cd_lk'
      LookupDataSet = GCCmnDMS.CDSetAC
      LookupKeyFields = 'ACCT_CD'
      LookupResultField = 'ACCT_NM'
      KeyFields = 'acct_cd'
      LookupCache = True
      Size = 30
      Lookup = True
    end
    object CDSet1TRANS_ACCT_CD: TStringField
      FieldName = 'TRANS_ACCT_CD'
      Size = 5
    end
    object CDSet1IJA_ACCT_CD: TStringField
      FieldName = 'IJA_ACCT_CD'
      Size = 5
    end
  end
end
