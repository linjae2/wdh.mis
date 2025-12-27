object GB5440S: TGB5440S
  Left = 275
  Top = 34
  BorderStyle = bsSingle
  Caption = 'GB5440S-'#50672#47568#51221#49328' DATA '#51312#54924
  ClientHeight = 684
  ClientWidth = 812
  Color = clBtnFace
  Font.Charset = HANGEUL_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = #44404#47548#52404
  Font.Style = []
  FormStyle = fsMDIChild
  KeyPreview = True
  OldCreateOrder = True
  Position = poScreenCenter
  Visible = True
  OnClose = FormClose
  OnKeyDown = FormKeyDown
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 812
    Height = 58
    Align = alTop
    BevelInner = bvLowered
    TabOrder = 0
    object Label5: TLabel
      Left = 9
      Top = 5
      Width = 66
      Height = 22
      Alignment = taCenter
      AutoSize = False
      Caption = #51221#49328#51068#51088
      Color = clNavy
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Layout = tlCenter
    end
    object lb_Id: TLabel
      Left = 185
      Top = 5
      Width = 66
      Height = 22
      Alignment = taCenter
      AutoSize = False
      Caption = #44060#51064#48264#54840
      Color = clNavy
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Layout = tlCenter
    end
    object Label6: TLabel
      Left = 374
      Top = 5
      Width = 66
      Height = 22
      Alignment = taCenter
      AutoSize = False
      Caption = #49457'   '#47749
      Color = clNavy
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Layout = tlCenter
    end
    object Label11: TLabel
      Left = 374
      Top = 30
      Width = 66
      Height = 22
      Alignment = taCenter
      AutoSize = False
      Caption = #51452#48124#48264#54840
      Color = clNavy
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Layout = tlCenter
    end
    object Label45: TLabel
      Left = 185
      Top = 30
      Width = 66
      Height = 22
      Alignment = taCenter
      AutoSize = False
      Caption = #49457'   '#47749
      Color = clNavy
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Layout = tlCenter
    end
    object bbt_Query: TBitBtn
      Left = 610
      Top = 12
      Width = 82
      Height = 34
      Caption = #51312#54924'(&F)'
      TabOrder = 2
      OnClick = bbt_QueryClick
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
    object dtp_Adj_Dt: TDateTimePicker
      Left = 77
      Top = 6
      Width = 97
      Height = 21
      Date = 36076.659805787040000000
      Time = 36076.659805787040000000
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 3
    end
    object ed_Id: TEdit
      Left = 255
      Top = 6
      Width = 49
      Height = 21
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 5
      TabOrder = 0
      OnChange = ed_IdChange
      OnKeyDown = ed_IdKeyDown
    end
    object ed_Nm: TEdit
      Left = 445
      Top = 6
      Width = 95
      Height = 21
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 1
      OnKeyPress = ed_NmKeyPress
    end
    object bbt_Exit: TBitBtn
      Left = 715
      Top = 11
      Width = 82
      Height = 34
      Caption = #51333#47308'(&X)'
      TabOrder = 4
      OnClick = bbt_ExitClick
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
    object dbed_SSN: TDBEdit
      Left = 445
      Top = 31
      Width = 121
      Height = 21
      TabStop = False
      Color = clTeal
      DataField = 'SSN'
      DataSource = DS1
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clAqua
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      ReadOnly = True
      TabOrder = 5
    end
    object dbed_Nm: TDBEdit
      Left = 255
      Top = 31
      Width = 98
      Height = 21
      TabStop = False
      Color = clTeal
      DataField = 'NM'
      DataSource = DS1
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clAqua
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      ReadOnly = True
      TabOrder = 6
    end
  end
  object GroupBox1: TGroupBox
    Left = 0
    Top = 58
    Width = 812
    Height = 606
    Align = alClient
    TabOrder = 1
    object Label1: TLabel
      Left = 293
      Top = 21
      Width = 84
      Height = 13
      Caption = '(15)'#49345#50668#52509#50529
    end
    object Label2: TLabel
      Left = 29
      Top = 42
      Width = 91
      Height = 13
      Caption = '(111)  '#51452'('#54788')'
    end
    object Label4: TLabel
      Left = 146
      Top = 21
      Width = 84
      Height = 13
      Caption = '(14)'#44553#50668#52509#50529
    end
    object Label12: TLabel
      Left = 29
      Top = 63
      Width = 98
      Height = 13
      Caption = '(112)  '#51333'('#51204')1'
    end
    object Label13: TLabel
      Left = 441
      Top = 21
      Width = 84
      Height = 13
      Caption = '(16)  '#44228'(22)'
    end
    object Label3: TLabel
      Left = 570
      Top = 42
      Width = 112
      Height = 13
      Caption = '(19)'#44592#53440'  '#48708#44284#49464
    end
    object Label15: TLabel
      Left = 27
      Top = 206
      Width = 112
      Height = 13
      Caption = '(26) '#44592' '#52488' '#44277' '#51228
    end
    object Label20: TLabel
      Left = 27
      Top = 162
      Width = 112
      Height = 13
      Caption = '(24)'#44540#47196#49548#46301#44277#51228
    end
    object Label21: TLabel
      Left = 27
      Top = 184
      Width = 112
      Height = 13
      Caption = '(25)'#44540#47196#49548#46301#44552#50529
    end
    object Label22: TLabel
      Left = 27
      Top = 228
      Width = 112
      Height = 13
      Caption = '(27) '#48176#50864#51088' '#44277#51228
    end
    object Label23: TLabel
      Left = 27
      Top = 250
      Width = 112
      Height = 13
      Caption = '(28)'#48512#50577#44032#51313#44277#51228
    end
    object Label24: TLabel
      Left = 27
      Top = 272
      Width = 112
      Height = 13
      Caption = '(29)'#44221#47196#50864#45824#44277#51228
    end
    object Label7: TLabel
      Left = 27
      Top = 316
      Width = 112
      Height = 13
      Caption = '(31) '#48512#45376#51088' '#44277#51228
    end
    object Label8: TLabel
      Left = 27
      Top = 338
      Width = 112
      Height = 13
      Caption = '(32)'#51088#45376#50577#50977#44277#51228
    end
    object Label9: TLabel
      Left = 27
      Top = 294
      Width = 112
      Height = 13
      Caption = '(30) '#51109#50528#51088' '#44277#51228
    end
    object Label14: TLabel
      Left = 27
      Top = 404
      Width = 112
      Height = 13
      Caption = '(35)'#51032#47308#48708#44277#51228#50529
    end
    object Label17: TLabel
      Left = 27
      Top = 360
      Width = 112
      Height = 13
      Caption = '(33)'#49548#49688#52628#44032#44277#51228
    end
    object Label18: TLabel
      Left = 27
      Top = 382
      Width = 112
      Height = 13
      Caption = '(34)'#48372#54744#47308#44277#51228#50529
    end
    object Label19: TLabel
      Left = 27
      Top = 449
      Width = 112
      Height = 13
      Caption = '(36)'#44368#50977#48708#44277#51228#50529
    end
    object Label25: TLabel
      Left = 27
      Top = 493
      Width = 112
      Height = 13
      Caption = '(38)'#44592'   '#48512'   '#44552
    end
    object Label26: TLabel
      Left = 27
      Top = 536
      Width = 112
      Height = 13
      Caption = '(39)'#44228'. '#54364#51456#44277#51228
    end
    object Label27: TLabel
      Left = 27
      Top = 471
      Width = 112
      Height = 13
      Caption = '(37)'#51452' '#53469'  '#51088' '#44552
    end
    object Label28: TLabel
      Left = 570
      Top = 259
      Width = 112
      Height = 13
      Caption = '(46)'#44284#49464#54364#51456#44552#50529
    end
    object Label29: TLabel
      Left = 570
      Top = 183
      Width = 112
      Height = 13
      Caption = '(40)'#52264#44048#49548#46301#44277#51228
    end
    object Label30: TLabel
      Left = 570
      Top = 207
      Width = 112
      Height = 13
      Caption = '(41)'#50672#44552#51200#52629#44277#51228
    end
    object Label31: TLabel
      Left = 570
      Top = 282
      Width = 112
      Height = 13
      Caption = '(47)'#49328' '#52636'  '#49464' '#50529
    end
    object Label32: TLabel
      Left = 570
      Top = 306
      Width = 112
      Height = 13
      Caption = '(48)'#44540#47196#49548#46301#49464#50529
    end
    object Label33: TLabel
      Left = 570
      Top = 330
      Width = 112
      Height = 13
      Caption = '(49)'#51200#52629#49464#50529#44277#51228
    end
    object Label34: TLabel
      Left = 570
      Top = 377
      Width = 112
      Height = 13
      Caption = '(51)'#50808' '#44397'  '#45225' '#48512
    end
    object Label35: TLabel
      Left = 570
      Top = 401
      Width = 112
      Height = 13
      Caption = '(52)'#51452' '#49885'  '#51200' '#52629
    end
    object Label36: TLabel
      Left = 570
      Top = 353
      Width = 112
      Height = 13
      Caption = '(50)'#51452#53469'  '#52264#51077#44552
    end
    object Label37: TLabel
      Left = 502
      Top = 487
      Width = 97
      Height = 19
      Alignment = taCenter
      AutoSize = False
      Caption = #45453'  '#53945'  '#49464
      Color = clBlue
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clLime
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Layout = tlCenter
    end
    object Label38: TLabel
      Left = 570
      Top = 425
      Width = 112
      Height = 13
      Caption = '(55)'#49464#50529'  '#44277#51228#44228
    end
    object Label39: TLabel
      Left = 402
      Top = 487
      Width = 97
      Height = 19
      Alignment = taCenter
      AutoSize = False
      Caption = #49548'  '#46301'  '#49464
      Color = clBlue
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clLime
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Layout = tlCenter
    end
    object Label40: TLabel
      Left = 602
      Top = 487
      Width = 97
      Height = 19
      Alignment = taCenter
      AutoSize = False
      Caption = #51452'  '#48124'  '#49464
      Color = clBlue
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clLime
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Layout = tlCenter
    end
    object Label50: TLabel
      Left = 570
      Top = 65
      Width = 112
      Height = 13
      Caption = '(21)'#52572#51333#50900#51221#44553#50668
    end
    object Label51: TLabel
      Left = 54
      Top = 424
      Width = 85
      Height = 13
      Caption = #51032' '#47308' '#48708' 3%'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clRed
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label52: TLabel
      Left = 54
      Top = 513
      Width = 85
      Height = 13
      Caption = #44592' '#48512' '#44552' 5%'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clRed
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label53: TLabel
      Left = 29
      Top = 108
      Width = 91
      Height = 13
      Caption = '(114)  '#54633'  '#44228
    end
    object Label54: TLabel
      Left = 27
      Top = 140
      Width = 112
      Height = 13
      Caption = '(23) '#44540' '#47196' '#49548' '#46301
    end
    object Label41: TLabel
      Left = 280
      Top = 511
      Width = 112
      Height = 13
      Caption = '(60) '#44208' '#51221' '#49464' '#50529
    end
    object Label42: TLabel
      Left = 280
      Top = 535
      Width = 112
      Height = 13
      Caption = '(61)'#51333'('#51204')'#44540#47924#51648
    end
    object Label43: TLabel
      Left = 280
      Top = 559
      Width = 112
      Height = 13
      Caption = '(62)'#51452'('#54788')'#44540#47924#51648
    end
    object Label44: TLabel
      Left = 280
      Top = 583
      Width = 112
      Height = 13
      Caption = '(63)'#52264#44048#51669#49688#49464#50529
    end
    object Label46: TLabel
      Left = 29
      Top = 85
      Width = 98
      Height = 13
      Caption = '(113)  '#51333'('#51204')2'
    end
    object Label62: TLabel
      Left = 702
      Top = 487
      Width = 97
      Height = 19
      Alignment = taCenter
      AutoSize = False
      Caption = #44228
      Color = clBlue
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clLime
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Layout = tlCenter
    end
    object Label63: TLabel
      Left = 570
      Top = 231
      Width = 112
      Height = 13
      Caption = '(41)'#49888#50857#52852#46300#44277#51228
    end
    object Label66: TLabel
      Left = 47
      Top = 564
      Width = 90
      Height = 13
      Caption = #49888#50857#52852#46300#44277#51228
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clRed
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object dbed_Now_Py_Sum: TDBEdit
      Left = 146
      Top = 38
      Width = 119
      Height = 21
      DataField = 'NOW_PY_SUM'
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      ReadOnly = True
      TabOrder = 0
    end
    object dbed_Now_B_Sum: TDBEdit
      Left = 291
      Top = 38
      Width = 119
      Height = 21
      DataField = 'NOW_B_SUM'
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      ReadOnly = True
      TabOrder = 1
    end
    object dbed_Ca_Now_Sum: TDBEdit
      Left = 439
      Top = 38
      Width = 119
      Height = 21
      DataField = 'Ca_Now_Sum'
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      ReadOnly = True
      TabOrder = 2
    end
    object dbed_Rare_D: TDBEdit
      Left = 146
      Top = 356
      Width = 100
      Height = 21
      DataField = 'RARE_D'
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      ReadOnly = True
      TabOrder = 3
    end
    object dbed_Insmony_D: TDBEdit
      Left = 146
      Top = 378
      Width = 100
      Height = 21
      DataField = 'INSMONY_D'
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      ReadOnly = True
      TabOrder = 4
    end
    object dbed_Woman_D: TDBEdit
      Left = 146
      Top = 312
      Width = 100
      Height = 21
      DataField = 'WOMAN_D'
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      ReadOnly = True
      TabOrder = 5
    end
    object dbed_Brngup_D: TDBEdit
      Left = 146
      Top = 334
      Width = 100
      Height = 21
      DataField = 'BRNGUP_D'
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      ReadOnly = True
      TabOrder = 6
    end
    object dbed_House_Fund: TDBEdit
      Left = 146
      Top = 467
      Width = 100
      Height = 21
      DataField = 'HOUSE_FUND'
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      ReadOnly = True
      TabOrder = 7
    end
    object dbed_Outgo_D: TDBEdit
      Left = 146
      Top = 489
      Width = 100
      Height = 21
      DataField = 'OUTGO_D'
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      ReadOnly = True
      TabOrder = 8
    end
    object dbed_Medmony_D: TDBEdit
      Left = 146
      Top = 400
      Width = 100
      Height = 21
      DataField = 'MEDMONY_D'
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      ReadOnly = True
      TabOrder = 9
    end
    object dbed_Edumony_D: TDBEdit
      Left = 146
      Top = 445
      Width = 100
      Height = 21
      DataField = 'EDUMONY_D'
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      ReadOnly = True
      TabOrder = 10
    end
    object dbed_Pre_Py_Sum: TDBEdit
      Left = 146
      Top = 59
      Width = 119
      Height = 21
      DataField = 'PRE_PY_SUM'
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      ReadOnly = True
      TabOrder = 11
    end
    object dbed_Pre_B_Sum: TDBEdit
      Left = 291
      Top = 59
      Width = 119
      Height = 21
      DataField = 'PRE_B_SUM'
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      ReadOnly = True
      TabOrder = 12
    end
    object dbed_Ca_Pre_Sum1: TDBEdit
      Left = 439
      Top = 59
      Width = 119
      Height = 21
      DataField = 'Ca_Pre_Sum1'
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      ReadOnly = True
      TabOrder = 13
    end
    object dbed_Ca_Py_Sum: TDBEdit
      Left = 146
      Top = 104
      Width = 119
      Height = 21
      DataField = 'Ca_Py_Sum'
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      ReadOnly = True
      TabOrder = 14
    end
    object dbed_Ca_Bns_Sum: TDBEdit
      Left = 291
      Top = 104
      Width = 119
      Height = 21
      DataField = 'Ca_Bns_Sum'
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      ReadOnly = True
      TabOrder = 15
    end
    object dbed_Ca_Sum_Sum: TDBEdit
      Left = 439
      Top = 104
      Width = 119
      Height = 21
      DataField = 'Ca_Sum_Sum'
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      ReadOnly = True
      TabOrder = 16
    end
    object dbed_Wkincm_Mn: TDBEdit
      Left = 146
      Top = 180
      Width = 100
      Height = 21
      DataField = 'WKINCM_MN'
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      ReadOnly = True
      TabOrder = 17
    end
    object dbed_Base_D: TDBEdit
      Left = 146
      Top = 202
      Width = 100
      Height = 21
      DataField = 'BASE_D'
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      ReadOnly = True
      TabOrder = 18
    end
    object dbed_Wkincm: TDBEdit
      Left = 146
      Top = 136
      Width = 100
      Height = 21
      DataField = 'WKINCM'
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      ReadOnly = True
      TabOrder = 19
    end
    object dbed_Wkincm_D: TDBEdit
      Left = 146
      Top = 158
      Width = 100
      Height = 21
      DataField = 'WKINCM_D'
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      ReadOnly = True
      TabOrder = 20
    end
    object dbed_Rold_D: TDBEdit
      Left = 146
      Top = 268
      Width = 100
      Height = 21
      DataField = 'ROLD_D'
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      ReadOnly = True
      TabOrder = 21
    end
    object dbed_Hdc_D: TDBEdit
      Left = 146
      Top = 290
      Width = 100
      Height = 21
      DataField = 'HDC_D'
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      ReadOnly = True
      TabOrder = 22
    end
    object dbed_Spse_D: TDBEdit
      Left = 146
      Top = 224
      Width = 100
      Height = 21
      DataField = 'SPSE_D'
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      ReadOnly = True
      TabOrder = 23
    end
    object dbed_Family_D: TDBEdit
      Left = 146
      Top = 246
      Width = 100
      Height = 21
      DataField = 'FAMILY_D'
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      ReadOnly = True
      TabOrder = 24
    end
    object dbed_Sum_St_D: TDBEdit
      Left = 146
      Top = 532
      Width = 100
      Height = 21
      DataField = 'SUM_ST_D'
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      ReadOnly = True
      TabOrder = 25
    end
    object dbed_Gap_In_Mn: TDBEdit
      Left = 688
      Top = 179
      Width = 110
      Height = 21
      DataField = 'GAP_IC_MN'
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      ReadOnly = True
      TabOrder = 26
    end
    object dbed_Pen_Svg_D: TDBEdit
      Left = 688
      Top = 203
      Width = 110
      Height = 21
      DataField = 'PEN_SVG_D'
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      ReadOnly = True
      TabOrder = 27
    end
    object dbed_Taxst_Mn: TDBEdit
      Left = 688
      Top = 254
      Width = 110
      Height = 21
      DataField = 'TAXST_MN'
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      ReadOnly = True
      TabOrder = 28
    end
    object dbed_Comput_Tax: TDBEdit
      Left = 688
      Top = 278
      Width = 110
      Height = 21
      DataField = 'COMPUT_TAX'
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      ReadOnly = True
      TabOrder = 29
    end
    object dbed_Wk_Tax_D: TDBEdit
      Left = 688
      Top = 302
      Width = 110
      Height = 21
      DataField = 'WK_TAX_D'
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      ReadOnly = True
      TabOrder = 30
    end
    object dbed_Svg_Tax_Dm: TDBEdit
      Left = 688
      Top = 326
      Width = 110
      Height = 21
      DataField = 'SVG_TAX_DM'
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      ReadOnly = True
      TabOrder = 31
    end
    object dbed_House_Loan: TDBEdit
      Left = 688
      Top = 349
      Width = 110
      Height = 21
      DataField = 'HOUSE_LOAN'
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      ReadOnly = True
      TabOrder = 32
    end
    object dbed_Fr_Py_Tax: TDBEdit
      Left = 688
      Top = 373
      Width = 110
      Height = 21
      DataField = 'FR_PY_TAX'
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      ReadOnly = True
      TabOrder = 33
    end
    object dbed_Stosvg_D: TDBEdit
      Left = 688
      Top = 397
      Width = 110
      Height = 21
      DataField = 'STOSVG_D'
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      ReadOnly = True
      TabOrder = 34
    end
    object dbed_Tax_D_Sum: TDBEdit
      Left = 688
      Top = 421
      Width = 110
      Height = 21
      DataField = 'TAX_D_SUM'
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      ReadOnly = True
      TabOrder = 35
    end
    object dbed_Incm_Dcsn: TDBEdit
      Left = 401
      Top = 507
      Width = 98
      Height = 21
      DataField = 'INCM_DCSN'
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      ReadOnly = True
      TabOrder = 36
    end
    object dbed_Dc_Spc_Tax: TDBEdit
      Left = 501
      Top = 507
      Width = 98
      Height = 21
      DataField = 'DC_SPC_TAX'
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      ReadOnly = True
      TabOrder = 37
    end
    object dbed_Dc_R_Tax: TDBEdit
      Left = 601
      Top = 507
      Width = 98
      Height = 21
      DataField = 'DC_R_TAX'
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      ReadOnly = True
      TabOrder = 38
    end
    object dbed_Pre_Jitax: TDBEdit
      Left = 401
      Top = 531
      Width = 98
      Height = 21
      DataField = 'PRE_JITAX'
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      ReadOnly = True
      TabOrder = 39
    end
    object dbed_Pre_Jstax: TDBEdit
      Left = 501
      Top = 531
      Width = 98
      Height = 21
      DataField = 'PRE_JSTAX'
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      ReadOnly = True
      TabOrder = 40
    end
    object dbed_Pre_Jrtax: TDBEdit
      Left = 601
      Top = 531
      Width = 98
      Height = 21
      DataField = 'PRE_JRTAX'
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      ReadOnly = True
      TabOrder = 41
    end
    object dbed_Now_Jitax: TDBEdit
      Left = 401
      Top = 555
      Width = 98
      Height = 21
      DataField = 'NOW_JITAX'
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      ReadOnly = True
      TabOrder = 42
    end
    object dbed_Now_Jstax: TDBEdit
      Left = 501
      Top = 555
      Width = 98
      Height = 21
      DataField = 'NOW_JSTAX'
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      ReadOnly = True
      TabOrder = 43
    end
    object dbed_Now_Jrtax: TDBEdit
      Left = 601
      Top = 555
      Width = 98
      Height = 21
      DataField = 'NOW_JRTAX'
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      ReadOnly = True
      TabOrder = 44
    end
    object dbed_Gap_Jitax: TDBEdit
      Left = 401
      Top = 579
      Width = 98
      Height = 21
      DataField = 'GAP_JITAX'
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      ReadOnly = True
      TabOrder = 45
    end
    object dbed_Gap_Jstax: TDBEdit
      Left = 501
      Top = 579
      Width = 98
      Height = 21
      DataField = 'GAP_JSTAX'
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      ReadOnly = True
      TabOrder = 46
    end
    object dbed_Gap_Jrtax: TDBEdit
      Left = 601
      Top = 579
      Width = 98
      Height = 21
      DataField = 'GAP_JRTAX'
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      ReadOnly = True
      TabOrder = 47
    end
    object dbed_Oth_Ntax: TDBEdit
      Left = 688
      Top = 38
      Width = 110
      Height = 21
      DataField = 'OTH_NTAX'
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      ReadOnly = True
      TabOrder = 48
    end
    object dbed_Lst_Sal: TDBEdit
      Left = 688
      Top = 61
      Width = 110
      Height = 21
      DataField = 'LST_SAL'
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      ReadOnly = True
      TabOrder = 49
    end
    object dbed_Pre_Py_Sum1: TDBEdit
      Left = 146
      Top = 81
      Width = 119
      Height = 21
      DataField = 'PRE_PY_SUM1'
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      ReadOnly = True
      TabOrder = 50
    end
    object dbed_Pre_B_Sum2: TDBEdit
      Left = 291
      Top = 81
      Width = 119
      Height = 21
      DataField = 'PRE_B_SUM2'
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      ReadOnly = True
      TabOrder = 51
    end
    object dbed_Ca_Pre_Sum2: TDBEdit
      Left = 439
      Top = 81
      Width = 119
      Height = 21
      DataField = 'Ca_Pre_Sum2'
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      ReadOnly = True
      TabOrder = 52
    end
    object grbx_Human: TGroupBox
      Left = 263
      Top = 206
      Width = 71
      Height = 159
      Caption = #51064#51201#44277#51228
      Color = clBtnFace
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentColor = False
      ParentFont = False
      TabOrder = 53
      object dbed_A1: TDBEdit
        Left = 25
        Top = 17
        Width = 22
        Height = 21
        Color = clAqua
        DataField = 'SPSE'
        DataSource = DS1
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        ParentFont = False
        ReadOnly = True
        TabOrder = 0
      end
      object dbed_A2: TDBEdit
        Left = 25
        Top = 39
        Width = 22
        Height = 21
        Color = clAqua
        DataField = 'DTAX_SPRT'
        DataSource = DS1
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        MaxLength = 2
        ParentFont = False
        ReadOnly = True
        TabOrder = 1
      end
      object dbed_A3: TDBEdit
        Left = 25
        Top = 83
        Width = 22
        Height = 21
        Color = clAqua
        DataField = 'CRIPPLE'
        DataSource = DS1
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        MaxLength = 2
        ParentFont = False
        ReadOnly = True
        TabOrder = 2
      end
      object dbed_A4: TDBEdit
        Left = 25
        Top = 61
        Width = 22
        Height = 21
        Color = clAqua
        DataField = 'ROLD_SPRT'
        DataSource = DS1
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        MaxLength = 2
        ParentFont = False
        ReadOnly = True
        TabOrder = 3
      end
      object dbed_A5: TDBEdit
        Left = 10
        Top = 106
        Width = 22
        Height = 21
        Color = clAqua
        DataField = 'F_HUSEH'
        DataSource = DS1
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        ParentFont = False
        ReadOnly = True
        TabOrder = 4
      end
      object dbed_A6: TDBEdit
        Left = 36
        Top = 105
        Width = 22
        Height = 21
        Color = clAqua
        DataField = 'WOMAN_D_CLS'
        DataSource = DS1
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        ParentFont = False
        ReadOnly = True
        TabOrder = 5
      end
      object dbed_A7: TDBEdit
        Left = 25
        Top = 129
        Width = 22
        Height = 21
        Color = clAqua
        DataField = 'BRNGUP'
        DataSource = DS1
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        ParentFont = False
        ReadOnly = True
        TabOrder = 6
      end
    end
    object GroupBox2: TGroupBox
      Left = 349
      Top = 141
      Width = 207
      Height = 332
      Caption = #53945#48324#44277#51228'/'#49464#50529#44277#51228
      TabOrder = 54
      object Label10: TLabel
        Left = 18
        Top = 71
        Width = 70
        Height = 13
        Caption = #44221#47196#51032#47308#48708
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object Label16: TLabel
        Left = 18
        Top = 92
        Width = 70
        Height = 13
        Caption = #44368'  '#50977'  '#48708
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object Label47: TLabel
        Left = 18
        Top = 29
        Width = 70
        Height = 13
        Caption = #48372'  '#54744'  '#47308
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object Label48: TLabel
        Left = 18
        Top = 50
        Width = 70
        Height = 13
        Caption = #51032'  '#47308'  '#48708
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object Label49: TLabel
        Left = 18
        Top = 113
        Width = 70
        Height = 13
        Caption = #51452#53469'  '#51088#44552
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object Label55: TLabel
        Left = 18
        Top = 134
        Width = 70
        Height = 13
        Caption = #44592'  '#48512'  '#44552
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object Label56: TLabel
        Left = 19
        Top = 156
        Width = 70
        Height = 13
        Caption = #49324#47549#44592#48512#44552
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object Label57: TLabel
        Left = 19
        Top = 177
        Width = 70
        Height = 13
        Caption = #51204#50529#44592#48512#44552
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object Label58: TLabel
        Left = 19
        Top = 240
        Width = 70
        Height = 13
        Caption = #51452#49885'  '#51200#52629
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object Label59: TLabel
        Left = 19
        Top = 261
        Width = 70
        Height = 13
        Caption = #48120#48516#50577#51452#53469
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object Label60: TLabel
        Left = 19
        Top = 198
        Width = 70
        Height = 13
        Caption = #44060#51064'  '#50672#44552
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object Label61: TLabel
        Left = 19
        Top = 219
        Width = 70
        Height = 13
        Caption = #44592#44552#52636#50672#44552
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object Label65: TLabel
        Left = 23
        Top = 283
        Width = 63
        Height = 13
        Caption = #49888#50857' '#52852#46300
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object Label64: TLabel
        Left = 17
        Top = 306
        Width = 70
        Height = 13
        Caption = #51649#44228#51316#48708#49549
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object dbed_Gjins_Mony: TDBEdit
        Left = 93
        Top = 25
        Width = 100
        Height = 21
        Color = clAqua
        DataField = 'GJINS_MONY'
        DataSource = DS1
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        ParentFont = False
        ReadOnly = True
        TabOrder = 0
      end
      object dbed_Gjcare_Cost: TDBEdit
        Left = 93
        Top = 46
        Width = 100
        Height = 21
        Color = clAqua
        DataField = 'GJCARE_COST'
        DataSource = DS1
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        ParentFont = False
        ReadOnly = True
        TabOrder = 1
      end
      object dbed_Gjedu_Cost: TDBEdit
        Left = 93
        Top = 88
        Width = 100
        Height = 21
        Color = clAqua
        DataField = 'GJEDU_COST'
        DataSource = DS1
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        ParentFont = False
        ReadOnly = True
        TabOrder = 2
      end
      object dbed_Gjhouse_Fund: TDBEdit
        Left = 93
        Top = 109
        Width = 100
        Height = 21
        Color = clAqua
        DataField = 'GJHOUSE_FUND'
        DataSource = DS1
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        ParentFont = False
        ReadOnly = True
        TabOrder = 3
      end
      object dbed_Gjdonat_Mony: TDBEdit
        Left = 93
        Top = 130
        Width = 100
        Height = 21
        Color = clAqua
        DataField = 'GJDONAT_MONY'
        DataSource = DS1
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        ParentFont = False
        ReadOnly = True
        TabOrder = 4
      end
      object dbed_Gjrold_Care: TDBEdit
        Left = 93
        Top = 67
        Width = 100
        Height = 21
        Color = clAqua
        DataField = 'GJROLD_CARE'
        DataSource = DS1
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        ParentFont = False
        ReadOnly = True
        TabOrder = 5
      end
      object dbed_Gjprivt_Dona: TDBEdit
        Left = 93
        Top = 151
        Width = 100
        Height = 21
        Color = clAqua
        DataField = 'GJPRIVT_DONA'
        DataSource = DS1
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        ParentFont = False
        ReadOnly = True
        TabOrder = 6
      end
      object dbed_Gjall_Dona: TDBEdit
        Left = 93
        Top = 172
        Width = 100
        Height = 21
        Color = clAqua
        DataField = 'GJALL_DONA'
        DataSource = DS1
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        ParentFont = False
        ReadOnly = True
        TabOrder = 7
      end
      object dbed_Gjfund_Outgo: TDBEdit
        Left = 93
        Top = 214
        Width = 100
        Height = 21
        Color = clAqua
        DataField = 'GJFUND_OUTGO'
        DataSource = DS1
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        ParentFont = False
        ReadOnly = True
        TabOrder = 8
      end
      object dbed_Gjstock_Svg: TDBEdit
        Left = 93
        Top = 235
        Width = 100
        Height = 21
        Color = clAqua
        DataField = 'GJSTOCK_SVG'
        DataSource = DS1
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        ParentFont = False
        ReadOnly = True
        TabOrder = 9
      end
      object dbed_Gjnotsld_Hse: TDBEdit
        Left = 93
        Top = 257
        Width = 100
        Height = 21
        Color = clAqua
        DataField = 'GJNOTSLD_HSE'
        DataSource = DS1
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        ParentFont = False
        ReadOnly = True
        TabOrder = 10
      end
      object dbed_Gjpsn_Pen: TDBEdit
        Left = 93
        Top = 193
        Width = 100
        Height = 21
        Color = clAqua
        DataField = 'GJPSN_PEN'
        DataSource = DS1
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        ParentFont = False
        ReadOnly = True
        TabOrder = 11
      end
      object dbed_CreditCard: TDBEdit
        Left = 93
        Top = 279
        Width = 100
        Height = 21
        Color = clAqua
        DataField = 'CREDITCARD'
        DataSource = DS1
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        ParentFont = False
        ReadOnly = True
        TabOrder = 12
      end
      object DBEdit1: TDBEdit
        Left = 93
        Top = 302
        Width = 100
        Height = 21
        Color = clAqua
        DataField = 'CREDITCARD'
        DataSource = DS1
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        ParentFont = False
        ReadOnly = True
        TabOrder = 13
      end
    end
    object dbed_Ca_Medmony: TDBEdit
      Left = 146
      Top = 421
      Width = 100
      Height = 21
      Color = clTeal
      DataField = 'Ca_Medmony'
      DataSource = DS1
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clYellow
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      ReadOnly = True
      TabOrder = 55
    end
    object dbed_Ca_Outgo: TDBEdit
      Left = 146
      Top = 510
      Width = 100
      Height = 21
      Color = clTeal
      DataField = 'Ca_Outgo'
      DataSource = DS1
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clYellow
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      ReadOnly = True
      TabOrder = 56
    end
    object dbed_Ca_Dc_Tax: TDBEdit
      Left = 701
      Top = 507
      Width = 98
      Height = 21
      DataField = 'Ca_Dc_Tax'
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      ReadOnly = True
      TabOrder = 57
    end
    object dbed_Ca_Pre_Tax: TDBEdit
      Left = 701
      Top = 530
      Width = 98
      Height = 21
      DataField = 'Ca_Pre_Tax'
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      ReadOnly = True
      TabOrder = 58
    end
    object dbed_Ca_Gap_Tax: TDBEdit
      Left = 701
      Top = 579
      Width = 98
      Height = 21
      DataField = 'Ca_Gap_Tax'
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      ReadOnly = True
      TabOrder = 59
    end
    object dbed_Ca_Now_Tax: TDBEdit
      Left = 701
      Top = 554
      Width = 98
      Height = 21
      DataField = 'Ca_Now_Tax'
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      ReadOnly = True
      TabOrder = 60
    end
    object dbed_Credit_D: TDBEdit
      Left = 688
      Top = 227
      Width = 110
      Height = 21
      DataField = 'CREDITCARD'
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      ReadOnly = True
      TabOrder = 61
    end
    object dbed_Credit5: TDBEdit
      Left = 146
      Top = 560
      Width = 100
      Height = 21
      Color = clTeal
      DataField = 'CREDITCARD'
      DataSource = DS1
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clYellow
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      ReadOnly = True
      TabOrder = 62
    end
    object dbed_Ca_Credit: TDBEdit
      Left = 146
      Top = 581
      Width = 100
      Height = 21
      Color = clTeal
      DataField = 'Ca_Credit'
      DataSource = DS1
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clYellow
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      ReadOnly = True
      TabOrder = 63
      Visible = False
    end
    object Memo1: TMemo
      Left = 704
      Top = -112
      Width = 713
      Height = 249
      ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
      Lines.Strings = (
        'Memo1')
      TabOrder = 64
      Visible = False
    end
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 664
    Width = 812
    Height = 20
    Panels = <>
    SimplePanel = True
    SimpleText = '  F4 : '#54868#47732' Clear,  F5 : ID Focus'
  end
  object DS1: TDataSource
    DataSet = CDSet1
    Left = 96
    Top = 31
  end
  object CDSet1: TADOQuery
    Connection = GBDMS.ADOConnection1
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    OnCalcFields = CDSet1CalcFields
    Parameters = <>
    SQL.Strings = (
      
        '   SELECT     /*'#44060#51064#48264#54840'*/                  A.ID             ID     ' +
        '     ,'
      
        '              /*'#51221#49328#51068#51088'*/                  A.ADJMT_DT       ADJMT_D' +
        'T    ,'
      
        '              /*'#51649#51333#53076#46300'*/                  A.JOBTYPE_CD     JOBTYPE' +
        '_CD  ,'
      
        '              /*'#49457#47749'*/                      A.NM             NM   ' +
        '       ,'
      
        '              /*'#51452#48124#46321#47197#48264#54840'*/              A.SSN            SSN      ' +
        '   ,'
      
        '              /*'#51649#51333#44396#48516'*/                  A.JOBTYPE1_CD    JOBTYPE' +
        '1_CD ,'
      
        '              /*'#51649#44553#53076#46300'*/                  A.POSRK_CD       POSRK_C' +
        'D    ,'
      
        '              /*'#52572#49888#54840#48393'*/                  A.NEW_PYSTEP     NEW_PYS' +
        'TEP  ,'
      
        '              /*'#44396#54840#48393'*/                    A.OLD_PYSTEP     OLD_PY' +
        'STEP  ,'
      
        '              /*'#54788#51116#51649#52293#53076#46300'*/              A.CU_DUTY_CD     CU_DUTY_C' +
        'D  ,'
      
        '              /*'#52293#51076#54924#44228#45800#50948#53076#46300'*/          A.COST_UNT_CD    COST_UNT_CD' +
        ' ,'
      
        '              /*'#51452#49548#50864#54200#48264#54840'*/              A.ADDR_ZIP       ADDR_ZIP ' +
        '   ,'
      
        '              /*'#51452#49548#49884#44396#46041'*/                A.ADDR2          ADDR2   ' +
        '    ,'
      
        '              /*'#51452#49548#48264#51648'*/                  A.ADDR           ADDR   ' +
        '     ,'
      
        '              /*'#51077#49324#51068#51088'*/                  A.IN_HOSPI_DT    IN_HOSP' +
        'I_DT ,'
      
        '              /*'#48176#50864#51088'*/                    A.SPSE           SPSE  ' +
        '      ,'
      
        '              /*'#49464#44277#51228#48512#50577#44032#51313'*/            A.DTAX_SPRT      DTAX_SPRT ' +
        '  ,'
      
        '              /*'#48512#50577#44032#51313'*/                  A.SPRT           SPRT   ' +
        '     ,'
      
        '              /*'#44221#47196#48512#50577'*/                  A.ROLD_SPRT      ROLD_SP' +
        'RT   ,'
      
        '              /*'#51109#50528#51088'*/                    A.CRIPPLE        CRIPPL' +
        'E     ,'
      
        '              /*'#50668#51088#49464#45824#51452'*/                A.F_HUSEH        F_HUSEH ' +
        '    ,'
      
        '              /*'#51088#45376#50577#50977'*/                  A.BRNGUP         BRNGUP ' +
        '     ,'
      
        '              /*'#48512#45376#51088#44277#51228'*/                A.WOMAN_D_CLS    WOMAN_D_' +
        'CLS ,'
      
        '              /*'#50696#48708'1*/                     A.SPARE_1        SPARE' +
        '_1     ,'
      
        '              /*'#50696#48708'2*/                     A.SPARE_2        SPARE' +
        '_2     ,'
      
        '              /*'#54788#44540#47924#51648#44553#50668#52509#50529'*/          A.NOW_PY_SUM     NOW_PY_SUM ' +
        ' ,'
      
        '              /*'#54788#44540#47924#51648#49345#50668#52509#50529'*/          A.NOW_B_SUM      NOW_B_SUM  ' +
        ' ,'
      
        '              /*'#51204#44540#47924#51648#44553#50668#52509#50529'*/          A.PRE_PY_SUM     PRE_PY_SUM ' +
        ' ,'
      
        '              /*'#51204#44540#47924#51648#49345#50668#52509#50529'*/          A.PRE_B_SUM      PRE_B_SUM  ' +
        ' ,'
      
        '              /*'#51204#44540#47924#51648#44553#50668#52509#50529'*/          A.PRE_PY_SUM1    PRE_PY_SUM1' +
        ' ,'
      
        '              /*'#51204#44540#47924#51648#49345#50668#52509#50529'*/          A.PRE_B_SUM2     PRE_B_SUM2 ' +
        ' ,'
      
        '              /*'#45380#50900#52264#48143#55092#51068#49688#45817'*/          A.YMVAC_ALW      YMVAC_ALW  ' +
        ' ,'
      
        '              /*'#51221#44540#49688#45817'*/                  A.ATT_ALW        ATT_ALW' +
        '     ,'
      
        '              /*'#44592#53440#48708#44284#49464'*/                A.OTH_NTAX       OTH_NTAX' +
        '    ,'
      
        '              /*'#44540#47196#49548#46301'*/                  A.WKINCM         WKINCM ' +
        '     ,'
      
        '              /*'#48372#54744#47308#44277#51228#50529'*/              A.INSMONY_D      INSMONY_D' +
        '   ,'
      
        '              /*'#51032#47308#48708#44277#51228#50529'*/              A.MEDMONY_D      MEDMONY_D' +
        '   ,'
      
        '              /*'#44368#50977#48708#44277#51228#50529'*/              A.EDUMONY_D      EDUMONY_D' +
        '   ,'
      
        '              /*'#51452#53469#51088#44552'*/                  A.HOUSE_FUND     HOUSE_F' +
        'UND  ,'
      
        '              /*'#44540#47196#49548#46301#44277#51228'*/              A.WKINCM_D       WKINCM_D ' +
        '   ,'
      
        '              /*'#44592#48512#44552'*/                    A.OUTGO_D        OUTGO_' +
        'D     ,'
      
        '              /*'#44221#48708#50696#48708'2*/                 A.SPARE2_D       SPARE2_' +
        'D    ,'
      
        '              /*'#44540#47196#49548#46301#44552#50529'*/              A.WKINCM_MN      WKINCM_MN' +
        '   ,'
      
        '              /*'#44228#54364#51456#44277#51228'*/                A.SUM_ST_D       SUM_ST_D' +
        '    ,'
      
        '              /*'#44277#46976'*/                      A.SPACE          SPACE' +
        '       ,'
      
        '              /*'#44592#52488#44277#51228'*/                  A.BASE_D         BASE_D ' +
        '     ,'
      
        '              /*'#48176#50864#51088#44277#51228'*/                A.SPSE_D         SPSE_D  ' +
        '    ,'
      
        '              /*'#48512#50577#44032#51313#44277#51228'*/              A.FAMILY_D       FAMILY_D ' +
        '   ,'
      
        '              /*'#51109#50528#51088#44277#51228'*/                A.HDC_D          HDC_D   ' +
        '    ,'
      
        '              /*'#44277#46976'2*/                     A.SPACE2         SPACE' +
        '2      ,'
      
        '              /*'#44277#46976'3*/                     A.SPACE3         SPACE' +
        '3      ,'
      
        '              /*'#44221#47196#50864#45824#44277#51228'*/              A.ROLD_D         ROLD_D   ' +
        '   ,'
      
        '              /*'#48512#45376#51088#44277#51228'*/                A.WOMAN_D        WOMAN_D ' +
        '    ,'
      
        '              /*'#51088#45376#50577#50977#44277#51228'*/              A.BRNGUP_D       BRNGUP_D ' +
        '   ,'
      
        '              /*'#49548#49688#44277#51228'*/                  A.RARE_D         RARE_D ' +
        '     ,'
      
        '              /*'#50672#44552#51200#52629#49548#46301#44277#51228'*/          A.PEN_SVG_D      PEN_SVG_D  ' +
        ' ,'
      
        '              /*'#52264#44048#49548#46301#44552#50529'*/              A.GAP_IC_MN      GAP_IC_MN' +
        '   ,'
      
        '              /*'#44284#49464#54364#51456#44552#50529'*/              A.TAXST_MN       TAXST_MN ' +
        '   ,'
      
        '              /*'#49328#52636#49464#50529'*/                  A.COMPUT_TAX     COMPUT_' +
        'TAX  ,'
      
        '              /*'#50808#44397#45225#48512#49464#50529'*/              A.FR_PY_TAX      FR_PY_TAX' +
        '   ,'
      
        '              /*'#44540#47196#49548#46301#49464#50529#44277#51228'*/          A.WK_TAX_D       WK_TAX_D   ' +
        ' ,'
      
        '              /*'#51200#52629#49464#50529#44277#51228#44592#44552'*/          A.SVG_TAX_DM     SVG_TAX_DM ' +
        ' ,'
      
        '              /*'#51452#53469#52264#51077#44552#48120#48516#50577'*/          A.HOUSE_LOAN     HOUSE_LOAN ' +
        ' ,'
      
        '              /*'#44397#50808#44540#47196#49548#46301#44277#51228'*/          A.FR_WK_D        FR_WK_D    ' +
        ' ,'
      
        '              /*'#51452#49885#51200#52629#44277#51228'*/              A.STOSVG_D       STOSVG_D ' +
        '   ,'
      
        '              /*'#49464#50529#44048#47732'*/                  A.TAX_DCNT       TAX_DCN' +
        'T    ,'
      
        '              /*'#49464#50529#44277#51228#50696#48708#65297'*/            A.TAX_S1         TAX_S1    ' +
        '  ,'
      
        '              /*'#49464#50529#44277#51228#50696#48708#65298'*/            A.TAX_S2         TAX_S2    ' +
        '  ,'
      
        '              /*'#44592#53440#49464#50529#44277#51228'*/              A.OTH_TAX_D      OTH_TAX_D' +
        '   ,'
      
        '              /*'#49464#50529#44277#51228#48143#44048#47732#44228'*/          A.TAX_D_SUM      TAX_D_SUM  ' +
        ' ,'
      
        '              /*'#49548#46301#44208#51221#49464#50529'*/              A.INCM_DCSN      INCM_DCSN' +
        '   ,'
      
        '              /*'#44208#51221#45453#50612#52492#53945#48324#49464'*/          A.DC_SPC_TAX     DC_SPC_TAX ' +
        ' ,'
      
        '              /*'#44208#51221#51452#48124#49464'*/                A.DC_R_TAX       DC_R_TAX' +
        '    ,'
      
        '              /*'#54788#44540#47924#51648#51669#49688#49548#46301#49464'*/        A.NOW_JITAX      NOW_JITAX   ' +
        ','
      '              /*'#54788#44540#47924#51648#51669#49688#45453#50612#52492#53945#48324#49464'*/  A.NOW_JSTAX      NOW_JSTAX   ,'
      
        '              /*'#54788#44540#47924#51648#51669#49688#51452#48124#49464'*/        A.NOW_JRTAX      NOW_JRTAX   ' +
        ','
      
        '              /*'#51204#44540#47924#51648#51669#49688#49548#46301#49464'*/        A.PRE_JITAX      PRE_JITAX   ' +
        ','
      '              /*'#51204#44540#47924#51648#51669#49688#45453#50612#52492#53945#48324#49464'*/  A.PRE_JSTAX      PRE_JSTAX   ,'
      
        '              /*'#51204#44540#47924#51648#51669#49688#51452#48124#49464'*/        A.PRE_JRTAX      PRE_JRTAX   ' +
        ','
      
        '              /*'#52264#44048#51669#49688#49548#46301#49464'*/            A.GAP_JITAX      GAP_JITAX ' +
        '  ,'
      '              /*'#52264#44048#51669#49688#45453#50612#52492#53945#48324#49464'*/      A.GAP_JSTAX      GAP_JSTAX   ,'
      
        '              /*'#52264#44048#51669#49688#51452#48124#49464'*/            A.GAP_JRTAX      GAP_JRTAX ' +
        '  ,'
      
        '              /*'#52572#51333#50900#51221#44553#50668'*/              A.LST_SAL        LST_SAL  ' +
        '   ,'
      
        '              /*'#50696#48708'1*/                     A.SPARE1         SPARE' +
        '1      ,'
      
        '              /*'#50696#48708'2*/                     A.SPARE2         SPARE' +
        '2      ,'
      
        '              /*'#49688#51221#51068'*/                    A.EDIT_DT        EDIT_D' +
        'T     ,'
      
        '                                            A.EDIT_ID        EDI' +
        'T_ID     ,'
      
        '              /* '#48372#54744#47308'        1  */        B.INS_MONY       GJINS_' +
        'MONY    ,'
      
        '              /* '#51032#47308#48708'        2  */        B.CARE_COST      GJCARE' +
        '_COST   ,'
      
        '              /* '#44221#47196#51032#47308#48708'    3  */        B.ROLD_CARE      GJROLD_C' +
        'ARE   ,'
      
        '              /* '#44368#50977#48708'        4  */        B.EDU_COST       GJEDU_' +
        'COST    ,'
      
        '              /* '#51452#53469#51088#44552'      5  */        B.HOUSE_FUND     GJHOUSE' +
        '_FUND  ,'
      
        '              /* '#44592#48512#44552'        6  */        B.DONAT_MONY     GJDONA' +
        'T_MONY  ,'
      
        '              /* '#49324#47549#44592#48512#44552'    7  */        B.PRIVT_DONA     GJPRIVT_' +
        'DONA  ,'
      
        '              /* '#51204#50529#44592#48512#44552'    8  */        B.ALL_DONA       GJALL_DO' +
        'NA    ,'
      
        '              /* '#44060#51064#50672#44552'      9  */        B.PSN_PEN        GJPSN_P' +
        'EN     ,'
      
        '              /* '#44592#44552#52636#50672#44552'   10  */        B.FUND_OUTGO     GJFUND_O' +
        'UTGO  ,'
      
        '              /* '#51452#49885#51200#52629'     11  */        B.STOCK_SVG      GJSTOCK' +
        '_SVG   ,'
      
        '              /* '#48120#48516#50577#51452#53469'   12  */        B.NOTSLD_HSE     GJNOTSLD' +
        '_HSE  ,'
      
        '              /* '#49888#50857#52852#46300'     13  */        B.CREDITCARD     CREDITC' +
        'ARD'
      '     FROM GBYRADJT A, GBYRGJDT B'
      '    WHERE A.ADJMT_DT = '#39'20040531'#39
      '      AND A.ID = ISNULL('#39'12242'#39',A.ID)'
      '      AND SUBSTRING( A.ADJMT_DT, 1, 4 ) *= B.ADJMT_YR'
      '      AND A.ID *= B.ID')
    Left = 48
    Top = 34
    object CDSet1ID: TStringField
      FieldName = 'ID'
    end
    object CDSet1ADJMT_DT: TStringField
      FieldName = 'ADJMT_DT'
    end
    object CDSet1JOBTYPE_CD: TStringField
      FieldName = 'JOBTYPE_CD'
    end
    object CDSet1NM: TStringField
      FieldName = 'NM'
    end
    object CDSet1SSN: TStringField
      FieldName = 'SSN'
      EditMask = '000000-0000000;0;_'
    end
    object CDSet1JOBTYPE1_CD: TStringField
      FieldName = 'JOBTYPE1_CD'
    end
    object CDSet1POSRK_CD: TStringField
      FieldName = 'POSRK_CD'
    end
    object CDSet1NEW_PYSTEP: TStringField
      FieldName = 'NEW_PYSTEP'
    end
    object CDSet1OLD_PYSTEP: TStringField
      FieldName = 'OLD_PYSTEP'
    end
    object CDSet1CU_DUTY_CD: TStringField
      FieldName = 'CU_DUTY_CD'
    end
    object CDSet1COST_UNT_CD: TStringField
      FieldName = 'COST_UNT_CD'
    end
    object CDSet1ADDR_ZIP: TStringField
      FieldName = 'ADDR_ZIP'
    end
    object CDSet1ADDR2: TStringField
      FieldName = 'ADDR2'
    end
    object CDSet1ADDR: TStringField
      FieldName = 'ADDR'
    end
    object CDSet1IN_HOSPI_DT: TStringField
      FieldName = 'IN_HOSPI_DT'
    end
    object CDSet1SPSE: TStringField
      Alignment = taRightJustify
      FieldName = 'SPSE'
    end
    object CDSet1DTAX_SPRT: TIntegerField
      FieldName = 'DTAX_SPRT'
    end
    object CDSet1SPRT: TIntegerField
      FieldName = 'SPRT'
    end
    object CDSet1ROLD_SPRT: TIntegerField
      FieldName = 'ROLD_SPRT'
    end
    object CDSet1CRIPPLE: TIntegerField
      FieldName = 'CRIPPLE'
    end
    object CDSet1F_HUSEH: TStringField
      Alignment = taRightJustify
      FieldName = 'F_HUSEH'
    end
    object CDSet1BRNGUP: TStringField
      Alignment = taRightJustify
      FieldName = 'BRNGUP'
    end
    object CDSet1WOMAN_D_CLS: TStringField
      Alignment = taRightJustify
      FieldName = 'WOMAN_D_CLS'
    end
    object CDSet1SPARE_1: TFloatField
      FieldName = 'SPARE_1'
      DisplayFormat = '#,###'
    end
    object CDSet1SPARE_2: TFloatField
      FieldName = 'SPARE_2'
      DisplayFormat = '#,###'
    end
    object CDSet1NOW_PY_SUM: TFloatField
      FieldName = 'NOW_PY_SUM'
      DisplayFormat = '#,##0'
    end
    object CDSet1NOW_B_SUM: TFloatField
      FieldName = 'NOW_B_SUM'
      DisplayFormat = '#,##0'
    end
    object CDSet1PRE_PY_SUM: TFloatField
      FieldName = 'PRE_PY_SUM'
      DisplayFormat = '#,##0'
    end
    object CDSet1PRE_B_SUM: TFloatField
      FieldName = 'PRE_B_SUM'
      DisplayFormat = '#,##0'
    end
    object CDSet1PRE_PY_SUM1: TFloatField
      FieldName = 'PRE_PY_SUM1'
      DisplayFormat = '#,##0'
    end
    object CDSet1PRE_B_SUM2: TFloatField
      FieldName = 'PRE_B_SUM2'
      DisplayFormat = '#,##0'
    end
    object CDSet1YMVAC_ALW: TFloatField
      FieldName = 'YMVAC_ALW'
      DisplayFormat = '#,##0'
    end
    object CDSet1ATT_ALW: TFloatField
      FieldName = 'ATT_ALW'
      DisplayFormat = '#,##0'
    end
    object CDSet1OTH_NTAX: TFloatField
      FieldName = 'OTH_NTAX'
      DisplayFormat = '#,##0'
    end
    object CDSet1WKINCM: TFloatField
      FieldName = 'WKINCM'
      DisplayFormat = '#,##0'
    end
    object CDSet1INSMONY_D: TFloatField
      FieldName = 'INSMONY_D'
      DisplayFormat = '#,##0'
    end
    object CDSet1MEDMONY_D: TFloatField
      FieldName = 'MEDMONY_D'
      DisplayFormat = '#,##0'
    end
    object CDSet1EDUMONY_D: TFloatField
      FieldName = 'EDUMONY_D'
      DisplayFormat = '#,##0'
    end
    object CDSet1HOUSE_FUND: TFloatField
      FieldName = 'HOUSE_FUND'
      DisplayFormat = '#,##0'
    end
    object CDSet1WKINCM_D: TFloatField
      FieldName = 'WKINCM_D'
      DisplayFormat = '#,##0'
    end
    object CDSet1OUTGO_D: TFloatField
      FieldName = 'OUTGO_D'
      DisplayFormat = '#,##0'
    end
    object CDSet1SPARE2_D: TFloatField
      FieldName = 'SPARE2_D'
      DisplayFormat = '#,##0'
    end
    object CDSet1WKINCM_MN: TFloatField
      FieldName = 'WKINCM_MN'
      DisplayFormat = '#,##0'
    end
    object CDSet1SUM_ST_D: TFloatField
      FieldName = 'SUM_ST_D'
      DisplayFormat = '#,##0'
    end
    object CDSet1SPACE: TFloatField
      FieldName = 'SPACE'
      DisplayFormat = '#,##0'
    end
    object CDSet1BASE_D: TFloatField
      FieldName = 'BASE_D'
      DisplayFormat = '#,##0'
    end
    object CDSet1SPSE_D: TFloatField
      FieldName = 'SPSE_D'
      DisplayFormat = '#,##0'
    end
    object CDSet1FAMILY_D: TFloatField
      FieldName = 'FAMILY_D'
      DisplayFormat = '#,##0'
    end
    object CDSet1HDC_D: TFloatField
      FieldName = 'HDC_D'
      DisplayFormat = '#,##0'
    end
    object CDSet1SPACE2: TFloatField
      FieldName = 'SPACE2'
      DisplayFormat = '#,##0'
    end
    object CDSet1SPACE3: TFloatField
      FieldName = 'SPACE3'
      DisplayFormat = '#,##0'
    end
    object CDSet1ROLD_D: TFloatField
      FieldName = 'ROLD_D'
      DisplayFormat = '#,##0'
    end
    object CDSet1WOMAN_D: TFloatField
      FieldName = 'WOMAN_D'
      DisplayFormat = '#,##0'
    end
    object CDSet1BRNGUP_D: TFloatField
      FieldName = 'BRNGUP_D'
      DisplayFormat = '#,##0'
    end
    object CDSet1RARE_D: TFloatField
      FieldName = 'RARE_D'
      DisplayFormat = '#,##0'
    end
    object CDSet1PEN_SVG_D: TFloatField
      FieldName = 'PEN_SVG_D'
      DisplayFormat = '#,##0'
    end
    object CDSet1GAP_IC_MN: TFloatField
      FieldName = 'GAP_IC_MN'
      DisplayFormat = '#,##0'
    end
    object CDSet1TAXST_MN: TFloatField
      FieldName = 'TAXST_MN'
      DisplayFormat = '#,##0'
    end
    object CDSet1COMPUT_TAX: TFloatField
      FieldName = 'COMPUT_TAX'
      DisplayFormat = '#,##0'
    end
    object CDSet1FR_PY_TAX: TFloatField
      FieldName = 'FR_PY_TAX'
      DisplayFormat = '#,##0'
    end
    object CDSet1WK_TAX_D: TFloatField
      FieldName = 'WK_TAX_D'
      DisplayFormat = '#,##0'
    end
    object CDSet1SVG_TAX_DM: TFloatField
      FieldName = 'SVG_TAX_DM'
      DisplayFormat = '#,##0'
    end
    object CDSet1HOUSE_LOAN: TFloatField
      FieldName = 'HOUSE_LOAN'
      DisplayFormat = '#,##0'
    end
    object CDSet1FR_WK_D: TFloatField
      FieldName = 'FR_WK_D'
      DisplayFormat = '#,##0'
    end
    object CDSet1STOSVG_D: TFloatField
      FieldName = 'STOSVG_D'
      DisplayFormat = '#,##0'
    end
    object CDSet1TAX_DCNT: TFloatField
      FieldName = 'TAX_DCNT'
      DisplayFormat = '#,##0'
    end
    object CDSet1TAX_S1: TFloatField
      FieldName = 'TAX_S1'
      DisplayFormat = '#,##0'
    end
    object CDSet1TAX_S2: TFloatField
      FieldName = 'TAX_S2'
      DisplayFormat = '#,##0'
    end
    object CDSet1OTH_TAX_D: TFloatField
      FieldName = 'OTH_TAX_D'
      DisplayFormat = '#,##0'
    end
    object CDSet1TAX_D_SUM: TFloatField
      FieldName = 'TAX_D_SUM'
      DisplayFormat = '#,##0'
    end
    object CDSet1INCM_DCSN: TFloatField
      FieldName = 'INCM_DCSN'
      DisplayFormat = '#,##0'
    end
    object CDSet1DC_SPC_TAX: TFloatField
      FieldName = 'DC_SPC_TAX'
      DisplayFormat = '#,##0'
    end
    object CDSet1DC_R_TAX: TFloatField
      FieldName = 'DC_R_TAX'
      DisplayFormat = '#,##0'
    end
    object CDSet1NOW_JITAX: TFloatField
      FieldName = 'NOW_JITAX'
      DisplayFormat = '#,##0'
    end
    object CDSet1NOW_JSTAX: TFloatField
      FieldName = 'NOW_JSTAX'
      DisplayFormat = '#,##0'
    end
    object CDSet1NOW_JRTAX: TFloatField
      FieldName = 'NOW_JRTAX'
      DisplayFormat = '#,##0'
    end
    object CDSet1PRE_JITAX: TFloatField
      FieldName = 'PRE_JITAX'
      DisplayFormat = '#,##0'
    end
    object CDSet1PRE_JSTAX: TFloatField
      FieldName = 'PRE_JSTAX'
      DisplayFormat = '#,##0'
    end
    object CDSet1PRE_JRTAX: TFloatField
      FieldName = 'PRE_JRTAX'
      DisplayFormat = '#,##0'
    end
    object CDSet1GAP_JITAX: TFloatField
      FieldName = 'GAP_JITAX'
      DisplayFormat = '#,##0'
    end
    object CDSet1GAP_JSTAX: TFloatField
      FieldName = 'GAP_JSTAX'
      DisplayFormat = '#,##0'
    end
    object CDSet1GAP_JRTAX: TFloatField
      FieldName = 'GAP_JRTAX'
      DisplayFormat = '#,##0'
    end
    object CDSet1LST_SAL: TFloatField
      FieldName = 'LST_SAL'
      DisplayFormat = '#,##0'
    end
    object CDSet1SPARE1: TFloatField
      FieldName = 'SPARE1'
      DisplayFormat = '#,###'
    end
    object CDSet1SPARE2: TFloatField
      FieldName = 'SPARE2'
      DisplayFormat = '#,###'
    end
    object CDSet1EDIT_DT: TStringField
      FieldName = 'EDIT_DT'
    end
    object CDSet1EDIT_ID: TStringField
      FieldName = 'EDIT_ID'
    end
    object CDSet1Ca_Py_Sum: TFloatField
      FieldKind = fkCalculated
      FieldName = 'Ca_Py_Sum'
      DisplayFormat = '#,##0'
      Calculated = True
    end
    object CDSet1Ca_Bns_Sum: TFloatField
      FieldKind = fkCalculated
      FieldName = 'Ca_Bns_Sum'
      DisplayFormat = '#,##0'
      Calculated = True
    end
    object CDSet1Ca_Now_Sum: TFloatField
      FieldKind = fkCalculated
      FieldName = 'Ca_Now_Sum'
      DisplayFormat = '#,##0'
      Calculated = True
    end
    object CDSet1Ca_Pre_Sum1: TFloatField
      FieldKind = fkCalculated
      FieldName = 'Ca_Pre_Sum1'
      DisplayFormat = '#,##0'
      Calculated = True
    end
    object CDSet1Ca_Pre_Sum2: TFloatField
      FieldKind = fkCalculated
      FieldName = 'Ca_Pre_Sum2'
      DisplayFormat = '#,##0'
      Calculated = True
    end
    object CDSet1Ca_Sum_Sum: TFloatField
      FieldKind = fkCalculated
      FieldName = 'Ca_Sum_Sum'
      DisplayFormat = '#,##0'
      Calculated = True
    end
    object CDSet1GJINS_MONY: TFloatField
      FieldName = 'GJINS_MONY'
      DisplayFormat = '#,##0'
    end
    object CDSet1GJCARE_COST: TFloatField
      FieldName = 'GJCARE_COST'
      DisplayFormat = '#,##0'
    end
    object CDSet1GJROLD_CARE: TFloatField
      FieldName = 'GJROLD_CARE'
      DisplayFormat = '#,##0'
    end
    object CDSet1GJEDU_COST: TFloatField
      FieldName = 'GJEDU_COST'
      DisplayFormat = '#,##0'
    end
    object CDSet1GJHOUSE_FUND: TFloatField
      FieldName = 'GJHOUSE_FUND'
      DisplayFormat = '#,##0'
    end
    object CDSet1GJDONAT_MONY: TFloatField
      FieldName = 'GJDONAT_MONY'
      DisplayFormat = '#,##0'
    end
    object CDSet1GJPRIVT_DONA: TFloatField
      FieldName = 'GJPRIVT_DONA'
      DisplayFormat = '#,##0'
    end
    object CDSet1GJALL_DONA: TFloatField
      FieldName = 'GJALL_DONA'
      DisplayFormat = '#,##0'
    end
    object CDSet1GJPSN_PEN: TFloatField
      FieldName = 'GJPSN_PEN'
      DisplayFormat = '#,##0'
    end
    object CDSet1GJFUND_OUTGO: TFloatField
      FieldName = 'GJFUND_OUTGO'
      DisplayFormat = '#,##0'
    end
    object CDSet1GJSTOCK_SVG: TFloatField
      FieldName = 'GJSTOCK_SVG'
      DisplayFormat = '#,##0'
    end
    object CDSet1GJNOTSLD_HSE: TFloatField
      FieldName = 'GJNOTSLD_HSE'
      DisplayFormat = '#,##0'
    end
    object CDSet1CREDITCARD: TFloatField
      FieldName = 'CREDITCARD'
      DisplayFormat = '#,##0'
    end
    object CDSet1Ca_Medmony: TFloatField
      FieldKind = fkCalculated
      FieldName = 'Ca_Medmony'
      DisplayFormat = '#,###'
      Calculated = True
    end
    object CDSet1Ca_Outgo: TFloatField
      FieldKind = fkCalculated
      FieldName = 'Ca_Outgo'
      DisplayFormat = '#,###'
      Calculated = True
    end
    object CDSet1Ca_Dc_Tax: TFloatField
      FieldKind = fkCalculated
      FieldName = 'Ca_Dc_Tax'
      DisplayFormat = '#,##0'
      Calculated = True
    end
    object CDSet1Ca_Pre_Tax: TFloatField
      FieldKind = fkCalculated
      FieldName = 'Ca_Pre_Tax'
      DisplayFormat = '#,##0'
      Calculated = True
    end
    object CDSet1Ca_Now_Tax: TFloatField
      FieldKind = fkCalculated
      FieldName = 'Ca_Now_Tax'
      DisplayFormat = '#,##0'
      Calculated = True
    end
    object CDSet1Ca_Gap_Tax: TFloatField
      FieldKind = fkCalculated
      FieldName = 'Ca_Gap_Tax'
      DisplayFormat = '#,##0'
      Calculated = True
    end
    object CDSet1Ca_Credit: TFloatField
      FieldKind = fkCalculated
      FieldName = 'Ca_Credit'
      DisplayFormat = '#,###'
      Calculated = True
    end
  end
end
