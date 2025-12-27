object GC4700S: TGC4700S
  Left = 93
  Top = 57
  BorderStyle = bsSingle
  Caption = 'GC4700S '#48512#44032#44032#52824#49464#49888#44256#49436#44288#47532
  ClientHeight = 606
  ClientWidth = 875
  Color = clBtnFace
  Font.Charset = ANSI_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = #44404#47548#52404
  Font.Style = []
  FormStyle = fsMDIChild
  OldCreateOrder = False
  Position = poScreenCenter
  Visible = True
  OnClose = FormClose
  OnCreate = FormCreate
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object pn_input: TPanel
    Left = 0
    Top = 0
    Width = 875
    Height = 41
    Align = alTop
    TabOrder = 0
    object Label1: TLabel
      Left = 46
      Top = 14
      Width = 56
      Height = 13
      Caption = #54924#44228#45380#46020
    end
    object Label69: TLabel
      Left = 180
      Top = 14
      Width = 28
      Height = 13
      Caption = #48516#44592
    end
    object bbt_select: TBitBtn
      Left = 778
      Top = 6
      Width = 85
      Height = 29
      Hint = #51312#44148#50640' '#47582#45716' '#51088#47308#47484' '#51312#54924#54616#44256' '#50630#51004#47732' '#49888#44508#46321#47197#54624#49688' '#51080#49845#45768#45796'.'
      Caption = #51312#54924'(&F)'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 2
      OnClick = bbt_selectClick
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
    object Med_FisYr: TMaskEdit
      Left = 105
      Top = 10
      Width = 41
      Height = 21
      Color = clWhite
      EditMask = '9999;0;_'
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 4
      TabOrder = 0
      OnChange = Med_FisYrChange
      OnKeyPress = DBEdit3KeyPress
    end
    object Med_Quarter: TEdit
      Left = 146
      Top = 10
      Width = 17
      Height = 21
      Color = clWhite
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 1
      TabOrder = 1
      Text = '1'
      OnChange = Med_FisYrChange
      OnKeyPress = DBEdit3KeyPress
    end
    object UpDown1: TUpDown
      Left = 163
      Top = 10
      Width = 15
      Height = 21
      Associate = Med_Quarter
      Min = 1
      Max = 4
      Position = 1
      TabOrder = 3
    end
  end
  object pn_data: TPanel
    Left = 0
    Top = 41
    Width = 875
    Height = 524
    Align = alClient
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -12
    Font.Name = #44404#47548#52404
    Font.Style = []
    ParentFont = False
    TabOrder = 1
    object Bevel9: TBevel
      Left = 13
      Top = 455
      Width = 416
      Height = 55
      Style = bsRaised
    end
    object Bevel7: TBevel
      Left = 445
      Top = 422
      Width = 416
      Height = 88
      Style = bsRaised
    end
    object Bevel5: TBevel
      Left = 12
      Top = 87
      Width = 416
      Height = 79
      Style = bsRaised
    end
    object Label2: TLabel
      Left = 46
      Top = 98
      Width = 98
      Height = 13
      Caption = #44284#49464' '#44592#53440' '#44552#50529
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label3: TLabel
      Left = 46
      Top = 120
      Width = 98
      Height = 13
      Caption = #44284#49464' '#44592#53440' '#49464#50529
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label4: TLabel
      Left = 46
      Top = 142
      Width = 161
      Height = 13
      Caption = #50696#51221#49888#44256#48120#54872#44553#49464#50529' '#49464#50529
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label17: TLabel
      Left = 482
      Top = 442
      Width = 56
      Height = 13
      Caption = #44144#47000#51008#54665
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label18: TLabel
      Left = 482
      Top = 463
      Width = 56
      Height = 13
      Caption = #44144#47000#51648#51216
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label19: TLabel
      Left = 482
      Top = 485
      Width = 56
      Height = 13
      Caption = #44228#51340#48264#54840
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label24: TLabel
      Left = 47
      Top = 464
      Width = 189
      Height = 13
      Caption = #53469#49884#50868#49569#49324#50629#51088#44221#44048#49464#50529' '#49464#50529
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label25: TLabel
      Left = 47
      Top = 487
      Width = 189
      Height = 13
      Caption = #49457#49892#49888#44256#49324#50629#51088#44221#44048#49464#50529' '#49464#50529
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label11: TLabel
      Left = 22
      Top = 80
      Width = 175
      Height = 13
      Caption = '1. '#44284#49464#54364#51456' '#48143' '#47588#52636#49464#50529
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label12: TLabel
      Left = 458
      Top = 417
      Width = 159
      Height = 13
      Caption = '8. '#44397#49464#54872#44553#44552#44228#51340#49888#44256
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label13: TLabel
      Left = 23
      Top = 449
      Width = 168
      Height = 13
      Caption = '4. '#44592#53440' '#44221#44048'.'#44277#51228' '#49464#50529
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Bevel6: TBevel
      Left = 12
      Top = 246
      Width = 416
      Height = 197
      Style = bsRaised
    end
    object Label22: TLabel
      Left = 46
      Top = 258
      Width = 147
      Height = 13
      Caption = #49888#50857#52852#46300#47588#52636#51204#54364' '#44552#50529
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label23: TLabel
      Left = 46
      Top = 281
      Width = 147
      Height = 13
      Caption = #49888#50857#52852#46300#47588#52636#51204#54364' '#49464#50529
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label26: TLabel
      Left = 46
      Top = 373
      Width = 189
      Height = 13
      Caption = #51116#54876#50857#54224#51088#50896#46321#47588#51077#49464#50529' '#49464#50529
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label15: TLabel
      Left = 22
      Top = 240
      Width = 182
      Height = 13
      Caption = '3. '#44592#53440#44277#51228#47588#51077#49464#50529' '#47749#49464
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label31: TLabel
      Left = 46
      Top = 303
      Width = 119
      Height = 13
      Caption = #51032#51228#47588#51077#49464#50529' '#44552#50529
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label32: TLabel
      Left = 46
      Top = 325
      Width = 119
      Height = 13
      Caption = #51032#51228#47588#51077#49464#50529' '#49464#50529
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label33: TLabel
      Left = 46
      Top = 350
      Width = 189
      Height = 13
      Caption = #51116#54876#50857#54224#51088#50896#46321#47588#51077#49464#50529' '#44552#50529
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Bevel1: TBevel
      Left = 12
      Top = 180
      Width = 416
      Height = 55
      Style = bsRaised
    end
    object Label5: TLabel
      Left = 46
      Top = 191
      Width = 77
      Height = 13
      Caption = #51076#45824#50629' '#44552#50529
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label6: TLabel
      Left = 46
      Top = 212
      Width = 77
      Height = 13
      Caption = #51452#52264#51109' '#44552#50529
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label7: TLabel
      Left = 22
      Top = 171
      Width = 114
      Height = 13
      Caption = '2. '#44284#49464#54364#51456#47749#49464
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label9: TLabel
      Left = 46
      Top = 396
      Width = 119
      Height = 13
      Caption = #51116#44256#47588#51077#49464#50529' '#49464#50529
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label14: TLabel
      Left = 46
      Top = 419
      Width = 119
      Height = 13
      Caption = #48320#51228#45824#49552#49464#50529' '#49464#50529
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Bevel2: TBevel
      Left = 445
      Top = 15
      Width = 416
      Height = 252
      Style = bsRaised
    end
    object Label8: TLabel
      Left = 482
      Top = 36
      Width = 119
      Height = 13
      Caption = #49324#50629#51088#48120#46321#47197' '#44552#50529
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label16: TLabel
      Left = 482
      Top = 58
      Width = 119
      Height = 13
      Caption = #49324#50629#51088#48120#46321#47197' '#49464#50529
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label20: TLabel
      Left = 482
      Top = 147
      Width = 105
      Height = 13
      Caption = #49888#44256#48520#49457#49892' '#49464#50529
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label21: TLabel
      Left = 458
      Top = 10
      Width = 107
      Height = 13
      Caption = '5. '#44032#49328#49464' '#47749#49464
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label27: TLabel
      Left = 482
      Top = 80
      Width = 217
      Height = 13
      Caption = #49464#44552#44228#49328#49436#54633#44228#54364#51228#52636#48520#49457#49892' '#44552#50529
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label28: TLabel
      Left = 482
      Top = 102
      Width = 217
      Height = 13
      Caption = #49464#44552#44228#49328#49436#54633#44228#54364#51228#52636#48520#49457#49892' '#49464#50529
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label29: TLabel
      Left = 482
      Top = 125
      Width = 105
      Height = 13
      Caption = #49888#44256#48520#49457#49892' '#44552#50529
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label30: TLabel
      Left = 482
      Top = 170
      Width = 105
      Height = 13
      Caption = #45225#48512#48520#49457#49892' '#44552#50529
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label34: TLabel
      Left = 482
      Top = 193
      Width = 105
      Height = 13
      Caption = #45225#48512#48520#49457#49892' '#49464#50529
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label35: TLabel
      Left = 482
      Top = 216
      Width = 203
      Height = 13
      Caption = #50689#49464#50984#44284#49464#54364#51456#49888#44256#48520#49457#49892' '#44552#50529
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label36: TLabel
      Left = 482
      Top = 239
      Width = 203
      Height = 13
      Caption = #50689#49464#50984#44284#49464#54364#51456#49888#44256#48520#49457#49892' '#49464#50529
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Bevel3: TBevel
      Left = 445
      Top = 282
      Width = 416
      Height = 45
      Style = bsRaised
    end
    object Label37: TLabel
      Left = 482
      Top = 302
      Width = 77
      Height = 13
      Caption = #48372#44148#50629' '#44552#50529
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label40: TLabel
      Left = 458
      Top = 277
      Width = 152
      Height = 13
      Caption = '6. '#47732#49464#49324#50629' '#49688#51077#44552#50529
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Bevel4: TBevel
      Left = 445
      Top = 341
      Width = 416
      Height = 68
      Style = bsRaised
    end
    object Label38: TLabel
      Left = 482
      Top = 362
      Width = 105
      Height = 13
      Caption = #44228#49328#49436' '#44368#48512#44552#50529
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label39: TLabel
      Left = 458
      Top = 336
      Width = 198
      Height = 13
      Caption = '7. '#44228#49328#49436' '#44368#48512' '#48143' '#49688#52712#45236#50669
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label41: TLabel
      Left = 482
      Top = 384
      Width = 105
      Height = 13
      Caption = #44228#49328#49436' '#49688#52712#44552#50529
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Bevel8: TBevel
      Left = 12
      Top = 15
      Width = 416
      Height = 59
      Style = bsRaised
    end
    object Label10: TLabel
      Left = 46
      Top = 26
      Width = 112
      Height = 13
      Caption = #44277#51228#45824#49345#47588#51077#44552#50529
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clRed
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label42: TLabel
      Left = 46
      Top = 47
      Width = 112
      Height = 13
      Caption = #44277#51228#45824#49345#47588#51077#49464#50529
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clRed
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label43: TLabel
      Left = 22
      Top = 8
      Width = 60
      Height = 13
      Caption = #44277#51228#45824#49345
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clRed
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object DBEdit3: TDBEdit
      Left = 270
      Top = 117
      Width = 151
      Height = 21
      Color = clWhite
      DataField = 'STD_MONY2'
      DataSource = DataSource1
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      TabOrder = 3
      OnKeyPress = DBEdit3KeyPress
    end
    object DBEdit4: TDBEdit
      Left = 270
      Top = 139
      Width = 151
      Height = 21
      Color = clWhite
      DataField = 'STD_MONY3'
      DataSource = DataSource1
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      TabOrder = 4
      OnKeyPress = DBEdit3KeyPress
    end
    object DBEdit10: TDBEdit
      Left = 704
      Top = 438
      Width = 151
      Height = 21
      Color = clWhite
      DataField = 'TRA_BANK'
      DataSource = DataSource1
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      TabOrder = 30
      OnKeyPress = DBEdit3KeyPress
    end
    object DBEdit11: TDBEdit
      Left = 704
      Top = 460
      Width = 151
      Height = 21
      Color = clWhite
      DataField = 'TRA_AGENT'
      DataSource = DataSource1
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      TabOrder = 31
      OnKeyPress = DBEdit3KeyPress
    end
    object DBEdit12: TDBEdit
      Left = 704
      Top = 482
      Width = 151
      Height = 21
      Color = clWhite
      DataField = 'TRA_ACCNO'
      DataSource = DataSource1
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      TabOrder = 32
      OnKeyPress = DBEdit3KeyPress
    end
    object DBEdit1: TDBEdit
      Left = 270
      Top = 95
      Width = 151
      Height = 21
      Color = clWhite
      DataField = 'STD_MONY1'
      DataSource = DataSource1
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      TabOrder = 2
      OnKeyPress = DBEdit3KeyPress
    end
    object DBEdit16: TDBEdit
      Left = 271
      Top = 461
      Width = 151
      Height = 21
      Color = clWhite
      DataField = 'ETC_MONY9'
      DataSource = DataSource1
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      TabOrder = 15
      OnKeyPress = DBEdit3KeyPress
    end
    object DBEdit17: TDBEdit
      Left = 271
      Top = 483
      Width = 151
      Height = 21
      Color = clWhite
      DataField = 'ETC_MONY10'
      DataSource = DataSource1
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      TabOrder = 16
      OnKeyPress = DBEdit3KeyPress
    end
    object DBEdit14: TDBEdit
      Left = 270
      Top = 255
      Width = 151
      Height = 21
      Color = clWhite
      DataField = 'ETC_MONY1'
      DataSource = DataSource1
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      TabOrder = 7
      OnKeyPress = DBEdit3KeyPress
    end
    object DBEdit15: TDBEdit
      Left = 270
      Top = 277
      Width = 151
      Height = 21
      Color = clWhite
      DataField = 'ETC_MONY2'
      DataSource = DataSource1
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      TabOrder = 8
      OnKeyPress = DBEdit3KeyPress
    end
    object DBEdit25: TDBEdit
      Left = 270
      Top = 300
      Width = 151
      Height = 21
      Color = clWhite
      DataField = 'ETC_MONY3'
      DataSource = DataSource1
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      TabOrder = 9
      OnKeyPress = DBEdit3KeyPress
    end
    object DBEdit24: TDBEdit
      Left = 270
      Top = 323
      Width = 151
      Height = 21
      Color = clWhite
      DataField = 'ETC_MONY4'
      DataSource = DataSource1
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      TabOrder = 10
      OnKeyPress = DBEdit3KeyPress
    end
    object DBEdit26: TDBEdit
      Left = 270
      Top = 346
      Width = 151
      Height = 21
      Color = clWhite
      DataField = 'ETC_MONY5'
      DataSource = DataSource1
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      TabOrder = 11
      OnKeyPress = DBEdit3KeyPress
    end
    object DBEdit21: TDBEdit
      Left = 270
      Top = 369
      Width = 151
      Height = 21
      Color = clWhite
      DataField = 'ETC_MONY6'
      DataSource = DataSource1
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      TabOrder = 12
      OnKeyPress = DBEdit3KeyPress
    end
    object DBEdit6: TDBEdit
      Left = 270
      Top = 208
      Width = 151
      Height = 21
      Color = clWhite
      DataField = 'STD_MONY5'
      DataSource = DataSource1
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      TabOrder = 6
      OnKeyPress = DBEdit3KeyPress
    end
    object DBEdit5: TDBEdit
      Left = 270
      Top = 186
      Width = 151
      Height = 21
      Color = clWhite
      DataField = 'STD_MONY4'
      DataSource = DataSource1
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      TabOrder = 5
      OnKeyPress = DBEdit3KeyPress
    end
    object DBEdit2: TDBEdit
      Left = 704
      Top = 33
      Width = 151
      Height = 21
      Color = clWhite
      DataField = 'ADD_MONY1'
      DataSource = DataSource1
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      TabOrder = 17
      OnKeyPress = DBEdit3KeyPress
    end
    object DBEdit7: TDBEdit
      Left = 704
      Top = 55
      Width = 151
      Height = 21
      Color = clWhite
      DataField = 'ADD_MONY2'
      DataSource = DataSource1
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      TabOrder = 18
      OnKeyPress = DBEdit3KeyPress
    end
    object DBEdit8: TDBEdit
      Left = 704
      Top = 77
      Width = 151
      Height = 21
      Color = clWhite
      DataField = 'ADD_MONY3'
      DataSource = DataSource1
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      TabOrder = 19
      OnKeyPress = DBEdit3KeyPress
    end
    object DBEdit9: TDBEdit
      Left = 704
      Top = 99
      Width = 151
      Height = 21
      Color = clWhite
      DataField = 'ADD_MONY4'
      DataSource = DataSource1
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      TabOrder = 20
      OnKeyPress = DBEdit3KeyPress
    end
    object DBEdit13: TDBEdit
      Left = 704
      Top = 122
      Width = 151
      Height = 21
      Color = clWhite
      DataField = 'ADD_MONY5'
      DataSource = DataSource1
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      TabOrder = 21
      OnKeyPress = DBEdit3KeyPress
    end
    object DBEdit18: TDBEdit
      Left = 704
      Top = 144
      Width = 151
      Height = 21
      Color = clWhite
      DataField = 'ADD_MONY6'
      DataSource = DataSource1
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      TabOrder = 22
      OnKeyPress = DBEdit3KeyPress
    end
    object DBEdit19: TDBEdit
      Left = 270
      Top = 392
      Width = 151
      Height = 21
      Color = clWhite
      DataField = 'ETC_MONY7'
      DataSource = DataSource1
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      TabOrder = 13
      OnKeyPress = DBEdit3KeyPress
    end
    object DBEdit20: TDBEdit
      Left = 270
      Top = 415
      Width = 151
      Height = 21
      Color = clWhite
      DataField = 'ETC_MONY8'
      DataSource = DataSource1
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      TabOrder = 14
      OnKeyPress = DBEdit3KeyPress
    end
    object DBEdit22: TDBEdit
      Left = 704
      Top = 235
      Width = 151
      Height = 21
      Color = clWhite
      DataField = 'ADD_MONY10'
      DataSource = DataSource1
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      TabOrder = 26
      OnKeyPress = DBEdit3KeyPress
    end
    object DBEdit23: TDBEdit
      Left = 704
      Top = 213
      Width = 151
      Height = 21
      Color = clWhite
      DataField = 'ADD_MONY9'
      DataSource = DataSource1
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      TabOrder = 25
      OnKeyPress = DBEdit3KeyPress
    end
    object DBEdit27: TDBEdit
      Left = 704
      Top = 167
      Width = 151
      Height = 21
      Color = clWhite
      DataField = 'ADD_MONY7'
      DataSource = DataSource1
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      TabOrder = 23
      OnKeyPress = DBEdit3KeyPress
    end
    object DBEdit28: TDBEdit
      Left = 704
      Top = 190
      Width = 151
      Height = 21
      Color = clWhite
      DataField = 'ADD_MONY8'
      DataSource = DataSource1
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      TabOrder = 24
      OnKeyPress = DBEdit3KeyPress
    end
    object DBEdit29: TDBEdit
      Left = 704
      Top = 299
      Width = 151
      Height = 21
      Color = clWhite
      DataField = 'FRE_MONY1'
      DataSource = DataSource1
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      TabOrder = 27
      OnKeyPress = DBEdit3KeyPress
    end
    object DBEdit30: TDBEdit
      Left = 704
      Top = 359
      Width = 151
      Height = 21
      Color = clWhite
      DataField = 'BIL_MONY1'
      DataSource = DataSource1
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      TabOrder = 28
      OnKeyPress = DBEdit3KeyPress
    end
    object DBEdit31: TDBEdit
      Left = 704
      Top = 381
      Width = 151
      Height = 21
      Color = clWhite
      DataField = 'BIL_MONY2'
      DataSource = DataSource1
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      TabOrder = 29
      OnKeyPress = DBEdit3KeyPress
    end
    object DBEdit32: TDBEdit
      Left = 270
      Top = 45
      Width = 151
      Height = 21
      Color = clWhite
      DataField = 'SUB_MONY2'
      DataSource = DataSource1
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      TabOrder = 1
      OnKeyPress = DBEdit3KeyPress
    end
    object DBEdit33: TDBEdit
      Left = 270
      Top = 23
      Width = 151
      Height = 21
      Color = clWhite
      DataField = 'SUB_MONY1'
      DataSource = DataSource1
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      TabOrder = 0
      OnKeyPress = DBEdit3KeyPress
    end
  end
  object Panel3: TPanel
    Left = 0
    Top = 565
    Width = 875
    Height = 41
    Align = alBottom
    TabOrder = 2
    object bbt_exit: TBitBtn
      Left = 781
      Top = 6
      Width = 85
      Height = 29
      Cursor = crHandPoint
      Caption = #51333#47308'(&X)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 3
      OnClick = bbt_exitClick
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
    object bbt_Delete: TBitBtn
      Left = 695
      Top = 6
      Width = 85
      Height = 29
      Cursor = crHandPoint
      Hint = #51312#54924#46108' '#45236#50857#51012' '#49325#51228#54633#45768#45796'.'
      Caption = #49325#51228'(&D)'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 2
      OnClick = bbt_DeleteClick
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
    object bbt_New: TBitBtn
      Left = 523
      Top = 6
      Width = 85
      Height = 29
      Cursor = crHandPoint
      Hint = #51312#54924#51312#44148#44284' '#51312#54924#45236#50857#51012'  Clear'#54633#45768#45796'. '
      Caption = 'Clear(&N)'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 1
      OnClick = bbt_NewClick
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
    object bbt_save: TBitBtn
      Left = 609
      Top = 6
      Width = 85
      Height = 29
      Cursor = crHandPoint
      Hint = #49888#44508'/'#49688#51221#54620' '#45236#50857#51012' '#51200#51109#54633#45768#45796'.'
      Caption = #51200#51109'(&S)'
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
    object bbt_print: TBitBtn
      Left = 11
      Top = 6
      Width = 85
      Height = 29
      Caption = #52636#47141'(&P)'
      TabOrder = 4
      OnClick = bbt_printClick
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000120B0000120B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00300000000000
        0003377777777777777308888888888888807F33333333333337088888888888
        88807FFFFFFFFFFFFFF7000000000000000077777777777777770F8F8F8F8F8F
        8F807F333333333333F708F8F8F8F8F8F9F07F333333333337370F8F8F8F8F8F
        8F807FFFFFFFFFFFFFF7000000000000000077777777777777773330FFFFFFFF
        03333337F3FFFF3F7F333330F0000F0F03333337F77773737F333330FFFFFFFF
        03333337F3FF3FFF7F333330F00F000003333337F773777773333330FFFF0FF0
        33333337F3F37F3733333330F08F0F0333333337F7337F7333333330FFFF0033
        33333337FFFF7733333333300000033333333337777773333333}
      NumGlyphs = 2
    end
  end
  object CDSet1: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    AfterEdit = CDSet1AfterEdit
    OnNewRecord = CDSet1NewRecord
    Parameters = <>
    SQL.Strings = (
      'SELECT *, '#39' '#39' FLAG'
      ' FROM GCTAXAMT')
    Left = 217
    Top = 45
    object CDSet1FIS_YR: TStringField
      FieldName = 'FIS_YR'
      Size = 4
    end
    object CDSet1QUARTER: TStringField
      FieldName = 'QUARTER'
      Size = 1
    end
    object CDSet1STD_MONY1: TBCDField
      FieldName = 'STD_MONY1'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1STD_MONY2: TBCDField
      FieldName = 'STD_MONY2'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1STD_MONY3: TBCDField
      FieldName = 'STD_MONY3'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1STD_MONY4: TBCDField
      FieldName = 'STD_MONY4'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1STD_MONY5: TBCDField
      FieldName = 'STD_MONY5'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1ETC_MONY1: TBCDField
      FieldName = 'ETC_MONY1'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1ETC_MONY2: TBCDField
      FieldName = 'ETC_MONY2'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1ETC_MONY3: TBCDField
      FieldName = 'ETC_MONY3'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1ETC_MONY4: TBCDField
      FieldName = 'ETC_MONY4'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1ETC_MONY5: TBCDField
      FieldName = 'ETC_MONY5'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1ETC_MONY6: TBCDField
      FieldName = 'ETC_MONY6'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1ETC_MONY7: TBCDField
      FieldName = 'ETC_MONY7'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1ETC_MONY8: TBCDField
      FieldName = 'ETC_MONY8'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1ETC_MONY9: TBCDField
      FieldName = 'ETC_MONY9'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1ETC_MONY10: TBCDField
      FieldName = 'ETC_MONY10'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1ADD_MONY1: TBCDField
      FieldName = 'ADD_MONY1'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1ADD_MONY2: TBCDField
      FieldName = 'ADD_MONY2'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1ADD_MONY3: TBCDField
      FieldName = 'ADD_MONY3'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1ADD_MONY4: TBCDField
      FieldName = 'ADD_MONY4'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1ADD_MONY5: TBCDField
      FieldName = 'ADD_MONY5'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1ADD_MONY6: TBCDField
      FieldName = 'ADD_MONY6'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1ADD_MONY7: TBCDField
      FieldName = 'ADD_MONY7'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1ADD_MONY8: TBCDField
      FieldName = 'ADD_MONY8'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1ADD_MONY9: TBCDField
      FieldName = 'ADD_MONY9'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1ADD_MONY10: TBCDField
      FieldName = 'ADD_MONY10'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1FRE_MONY1: TBCDField
      FieldName = 'FRE_MONY1'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1BIL_MONY1: TBCDField
      FieldName = 'BIL_MONY1'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1BIL_MONY2: TBCDField
      FieldName = 'BIL_MONY2'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1TRA_BANK: TStringField
      FieldName = 'TRA_BANK'
    end
    object CDSet1TRA_AGENT: TStringField
      FieldName = 'TRA_AGENT'
    end
    object CDSet1TRA_ACCNO: TStringField
      FieldName = 'TRA_ACCNO'
    end
    object CDSet1FLAG: TStringField
      FieldName = 'FLAG'
      Size = 1
    end
    object CDSet1SUB_MONY2: TBCDField
      FieldName = 'SUB_MONY2'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1SUB_MONY1: TBCDField
      FieldName = 'SUB_MONY1'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
  end
  object DataSource1: TDataSource
    DataSet = CDSet1
    Left = 240
    Top = 49
  end
  object QRCompositeReport1: TQRCompositeReport
    OnAddReports = QRCompositeReport1AddReports
    Options = []
    PrinterSettings.Copies = 1
    PrinterSettings.OutputBin = Auto
    PrinterSettings.Duplex = True
    PrinterSettings.FirstPage = 0
    PrinterSettings.LastPage = 0
    PrinterSettings.ExtendedDuplex = 0
    PrinterSettings.UseStandardprinter = False
    PrinterSettings.UseCustomBinCode = False
    PrinterSettings.CustomBinCode = 0
    PrinterSettings.UseCustomPaperCode = False
    PrinterSettings.CustomPaperCode = 0
    PrinterSettings.PrintMetaFile = False
    PrinterSettings.Orientation = poPortrait
    PrinterSettings.PaperSize = A4
    Left = 104
    Top = 568
  end
  object CDSetReport: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    Parameters = <>
    Left = 208
    Top = 89
  end
end
