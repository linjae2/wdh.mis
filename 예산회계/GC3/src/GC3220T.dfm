object GC3220S: TGC3220S
  Left = 82
  Top = 86
  BorderIcons = [biSystemMenu, biMaximize]
  BorderStyle = bsSingle
  Caption = 'GC3220S '#51068#48324#51088#44552#50868#50857#44228#54925
  ClientHeight = 572
  ClientWidth = 882
  Color = clBtnFace
  Font.Charset = HANGEUL_CHARSET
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
  object pn_input: TPanel
    Left = 0
    Top = 0
    Width = 882
    Height = 42
    Align = alTop
    TabOrder = 0
    object Label1: TLabel
      Left = 284
      Top = 13
      Width = 36
      Height = 12
      Caption = #44592#51456#51068
    end
    object Label10: TLabel
      Left = 33
      Top = 13
      Width = 36
      Height = 12
      Caption = #49324#50629#51109
    end
    object dtp_fisdte: TDateTimePicker
      Left = 328
      Top = 9
      Width = 102
      Height = 20
      Date = 36210.675337500000000000
      Time = 36210.675337500000000000
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentShowHint = False
      ShowHint = False
      TabOrder = 1
      OnChange = dtp_fisdteChange
    end
    object ed_hospi: TEdit
      Left = 80
      Top = 9
      Width = 20
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 2
      TabOrder = 0
      OnChange = ed_hospiChange
    end
    object bbt_select: TBitBtn
      Left = 789
      Top = 6
      Width = 85
      Height = 30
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
  end
  object Panel3: TPanel
    Left = 0
    Top = 524
    Width = 882
    Height = 48
    Align = alBottom
    TabOrder = 2
    object bbt_exit: TBitBtn
      Left = 787
      Top = 9
      Width = 85
      Height = 30
      Cursor = crHandPoint
      Caption = #51333#47308'(&X)'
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
      Left = 701
      Top = 9
      Width = 85
      Height = 30
      Cursor = crHandPoint
      Hint = #51312#54924#46108' '#45236#50857#51012' '#49325#51228#54633#45768#45796'.'
      Caption = #49325#51228'(&D)'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 2
      OnClick = bbt_deleteClick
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
      Left = 529
      Top = 9
      Width = 85
      Height = 30
      Cursor = crHandPoint
      Hint = #51312#54924#51312#44148#44284' '#51312#54924#45236#50857#51012'  Clear'#54633#45768#45796'. '
      Caption = 'Clear(&N)'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 1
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
    object bbt_save: TBitBtn
      Left = 615
      Top = 9
      Width = 85
      Height = 30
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
      Top = 10
      Width = 85
      Height = 30
      Caption = #52636#47141'(&P)'
      Enabled = False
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
  object pn_data: TPanel
    Left = 0
    Top = 42
    Width = 882
    Height = 482
    Align = alClient
    TabOrder = 1
    object Bevel9: TBevel
      Left = 441
      Top = 272
      Width = 424
      Height = 195
      Style = bsRaised
    end
    object Bevel7: TBevel
      Left = 16
      Top = 272
      Width = 416
      Height = 195
      Style = bsRaised
    end
    object Bevel5: TBevel
      Left = 16
      Top = 17
      Width = 416
      Height = 240
      Style = bsRaised
    end
    object Bevel1: TBevel
      Left = 44
      Top = 215
      Width = 373
      Height = 2
    end
    object Label2: TLabel
      Left = 42
      Top = 44
      Width = 138
      Height = 12
      Caption = #9312' '#45817#51340#50696#44552' '#48143' '#48372#53685#50696#44552
    end
    object Label3: TLabel
      Left = 42
      Top = 72
      Width = 138
      Height = 12
      Caption = #9313' '#44592#50629#51088#50976#50696#44552' '#48143' '#44592#53440
    end
    object Label4: TLabel
      Left = 42
      Top = 101
      Width = 138
      Height = 12
      Caption = #9314' '#51221#44592#50696#44552' '#48143' '#51221#44592#51201#44552
    end
    object Label5: TLabel
      Left = 42
      Top = 129
      Width = 138
      Height = 12
      Caption = #9315' '#44592#50629#44552#51204#49888#53441' '#48143' '#44592#53440
    end
    object Label6: TLabel
      Left = 42
      Top = 156
      Width = 114
      Height = 12
      Caption = #9316' '#53945#51221#50696#44552' '#48143' '#51613#44428
    end
    object Label7: TLabel
      Left = 42
      Top = 188
      Width = 186
      Height = 12
      Caption = #9317' '#45800#44592#47588#47588#51613#44428' '#48143' '#53804#51088#50976#44032#51613#44428
    end
    object Label16: TLabel
      Left = 63
      Top = 229
      Width = 48
      Height = 12
      Caption = #54633'    '#44228
    end
    object Label17: TLabel
      Left = 42
      Top = 304
      Width = 96
      Height = 12
      Caption = #9312' '#44592#50629#51088#50976#50696#44552' '
    end
    object Label18: TLabel
      Left = 42
      Top = 334
      Width = 66
      Height = 12
      Caption = #9313' '#51032#47308#49688#51077
    end
    object Label19: TLabel
      Left = 42
      Top = 366
      Width = 162
      Height = 12
      Caption = #9314' '#44592#53440#49688#51077'('#51060#51088' '#48143' '#44032#49688#44552')'
    end
    object Label20: TLabel
      Left = 42
      Top = 399
      Width = 132
      Height = 12
      Caption = #9315' '#47564#44592'('#54644#51648')'#50696#44552' '#50896#44552
    end
    object Bevel2: TBevel
      Left = 44
      Top = 424
      Width = 373
      Height = 2
    end
    object Label21: TLabel
      Left = 63
      Top = 439
      Width = 48
      Height = 12
      Caption = #54633'    '#44228
    end
    object Label24: TLabel
      Left = 470
      Top = 299
      Width = 138
      Height = 12
      Caption = #9312' '#44592#50629#51088#50976#50696#44552' '#48143' '#44592#53440
    end
    object Label25: TLabel
      Left = 470
      Top = 325
      Width = 138
      Height = 12
      Caption = #9313' '#51221#44592#50696#44552' '#48143' '#51221#44592#51201#44552
    end
    object Label28: TLabel
      Left = 470
      Top = 350
      Width = 138
      Height = 12
      Caption = #9314' '#44592#50629#44552#51204#49888#53441' '#48143' '#44592#53440
    end
    object Label29: TLabel
      Left = 470
      Top = 376
      Width = 66
      Height = 12
      Caption = #9315' '#53945#51221#50696#44552
    end
    object Bevel4: TBevel
      Left = 472
      Top = 426
      Width = 380
      Height = 2
    end
    object Label30: TLabel
      Left = 491
      Top = 439
      Width = 48
      Height = 12
      Caption = #54633'    '#44228
    end
    object Label11: TLabel
      Left = 34
      Top = 12
      Width = 99
      Height = 12
      Caption = '1. '#51088#44552#50696#52824#54788#54889
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlue
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label12: TLabel
      Left = 34
      Top = 266
      Width = 99
      Height = 12
      Caption = '2. '#50868#50689#45824#49345#50696#44552
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlue
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Bevel8: TBevel
      Left = 441
      Top = 212
      Width = 424
      Height = 44
      Style = bsRaised
    end
    object Label13: TLabel
      Left = 465
      Top = 267
      Width = 132
      Height = 12
      Caption = '5. '#50668#50976#51088#44552' '#50868#50857#48169#50504
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlue
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label14: TLabel
      Left = 465
      Top = 207
      Width = 108
      Height = 12
      Caption = '4. '#50668#50976#51088#44552'(2-3)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlue
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label27: TLabel
      Left = 491
      Top = 230
      Width = 48
      Height = 12
      Caption = #54633'    '#44228
    end
    object Bevel6: TBevel
      Left = 441
      Top = 16
      Width = 424
      Height = 181
      Style = bsRaised
    end
    object Label22: TLabel
      Left = 470
      Top = 44
      Width = 66
      Height = 12
      Caption = #9312' '#51068#48152#44221#48708
    end
    object Label23: TLabel
      Left = 470
      Top = 68
      Width = 54
      Height = 12
      Caption = #9313' '#51064#44148#48708
    end
    object Bevel3: TBevel
      Left = 472
      Top = 158
      Width = 380
      Height = 2
    end
    object Label26: TLabel
      Left = 491
      Top = 169
      Width = 48
      Height = 12
      Caption = #54633'    '#44228
    end
    object Label15: TLabel
      Left = 465
      Top = 12
      Width = 99
      Height = 12
      Caption = '3. '#51648#52636#50696#51221#51088#44552
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlue
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label31: TLabel
      Left = 470
      Top = 91
      Width = 66
      Height = 12
      Caption = #9314' '#44277#44277#50836#44552
    end
    object Label32: TLabel
      Left = 470
      Top = 114
      Width = 54
      Height = 12
      Caption = #9315' '#47932#44148#48708
    end
    object Label33: TLabel
      Left = 470
      Top = 137
      Width = 42
      Height = 12
      Caption = #9316' '#44592#53440
    end
    object Label8: TLabel
      Left = 471
      Top = 401
      Width = 186
      Height = 12
      Caption = #9316' '#45800#44592#47588#47588#51613#44428' '#48143' '#53804#51088#50976#44032#51613#44428
    end
    object DBEdit3: TDBEdit
      Left = 266
      Top = 68
      Width = 151
      Height = 20
      TabStop = False
      Color = 14342874
      DataField = 'SVG_MONY2'
      DataSource = DataSource1
      ImeName = #54620#44397#50612'('#54620#44544')'
      ReadOnly = True
      TabOrder = 13
    end
    object DBEdit4: TDBEdit
      Left = 266
      Top = 97
      Width = 151
      Height = 20
      TabStop = False
      Color = 14342874
      DataField = 'SVG_MONY3'
      DataSource = DataSource1
      ImeName = #54620#44397#50612'('#54620#44544')'
      ReadOnly = True
      TabOrder = 14
    end
    object DBEdit5: TDBEdit
      Left = 266
      Top = 126
      Width = 151
      Height = 20
      TabStop = False
      Color = 14342874
      DataField = 'SVG_MONY4'
      DataSource = DataSource1
      ImeName = #54620#44397#50612'('#54620#44544')'
      ReadOnly = True
      TabOrder = 15
    end
    object DBEdit6: TDBEdit
      Left = 266
      Top = 155
      Width = 151
      Height = 20
      TabStop = False
      Color = 14342874
      DataField = 'SVG_MONY5'
      DataSource = DataSource1
      ImeName = #54620#44397#50612'('#54620#44544')'
      ReadOnly = True
      TabOrder = 16
    end
    object DBEdit7: TDBEdit
      Left = 266
      Top = 185
      Width = 151
      Height = 20
      TabStop = False
      Color = 14342874
      DataField = 'SVG_MONY6'
      DataSource = DataSource1
      ImeName = #54620#44397#50612'('#54620#44544')'
      ReadOnly = True
      TabOrder = 17
    end
    object DBEdit10: TDBEdit
      Left = 266
      Top = 301
      Width = 151
      Height = 20
      TabStop = False
      Color = 14342874
      DataField = 'CASH_IN1'
      DataSource = DataSource1
      ImeName = #54620#44397#50612'('#54620#44544')'
      ReadOnly = True
      TabOrder = 18
      OnChange = DBEdit10Change
    end
    object DBEdit11: TDBEdit
      Left = 266
      Top = 331
      Width = 151
      Height = 20
      DataField = 'CASH_IN2'
      DataSource = DataSource1
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 0
      OnChange = DBEdit10Change
    end
    object DBEdit12: TDBEdit
      Left = 266
      Top = 361
      Width = 151
      Height = 20
      DataField = 'CASH_IN3'
      DataSource = DataSource1
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 1
      OnChange = DBEdit10Change
    end
    object DBEdit13: TDBEdit
      Left = 266
      Top = 393
      Width = 151
      Height = 20
      DataField = 'CASH_IN4'
      DataSource = DataSource1
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 2
      OnChange = DBEdit10Change
    end
    object DBEdit1: TDBEdit
      Left = 266
      Top = 41
      Width = 151
      Height = 20
      TabStop = False
      Color = 14342874
      DataField = 'SVG_MONY1'
      DataSource = DataSource1
      ImeName = #54620#44397#50612'('#54620#44544')'
      ReadOnly = True
      TabOrder = 19
    end
    object DBEdit2: TDBEdit
      Left = 266
      Top = 226
      Width = 151
      Height = 20
      TabStop = False
      Color = 14342874
      DataField = 'svg_tot'
      DataSource = DataSource1
      ImeName = #54620#44397#50612'('#54620#44544')'
      ReadOnly = True
      TabOrder = 20
    end
    object DBEdit20: TDBEdit
      Left = 266
      Top = 435
      Width = 151
      Height = 20
      TabStop = False
      Color = 14342874
      DataField = 'cash_tot'
      DataSource = DataSource1
      ImeName = #54620#44397#50612'('#54620#44544')'
      ReadOnly = True
      TabOrder = 21
    end
    object DBEdit23: TDBEdit
      Left = 700
      Top = 226
      Width = 151
      Height = 20
      TabStop = False
      Color = 14342874
      DataField = 'rslt_tot'
      DataSource = DataSource1
      ImeName = #54620#44397#50612'('#54620#44544')'
      ReadOnly = True
      TabOrder = 22
    end
    object DBEdit16: TDBEdit
      Left = 700
      Top = 294
      Width = 151
      Height = 20
      DataField = 'SVG_PLAN1'
      DataSource = DataSource1
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 8
    end
    object DBEdit17: TDBEdit
      Left = 700
      Top = 320
      Width = 151
      Height = 20
      DataField = 'SVG_PLAN2'
      DataSource = DataSource1
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 9
    end
    object DBEdit18: TDBEdit
      Left = 700
      Top = 345
      Width = 151
      Height = 20
      DataField = 'SVG_PLAN3'
      DataSource = DataSource1
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 10
    end
    object DBEdit19: TDBEdit
      Left = 700
      Top = 370
      Width = 151
      Height = 20
      DataField = 'SVG_PLAN4'
      DataSource = DataSource1
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 11
    end
    object DBEdit22: TDBEdit
      Left = 700
      Top = 435
      Width = 151
      Height = 20
      TabStop = False
      Color = 14342874
      DataField = 'plan_tot'
      DataSource = DataSource1
      ImeName = #54620#44397#50612'('#54620#44544')'
      ReadOnly = True
      TabOrder = 23
    end
    object DBEdit14: TDBEdit
      Left = 700
      Top = 36
      Width = 151
      Height = 20
      DataField = 'OG_SCHD_MONY1'
      DataSource = DataSource1
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 3
    end
    object DBEdit15: TDBEdit
      Left = 700
      Top = 60
      Width = 151
      Height = 20
      DataField = 'OG_SCHD_MONY2'
      DataSource = DataSource1
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 4
    end
    object DBEdit25: TDBEdit
      Left = 700
      Top = 83
      Width = 151
      Height = 20
      DataField = 'OG_SCHD_MONY3'
      DataSource = DataSource1
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 5
    end
    object DBEdit24: TDBEdit
      Left = 700
      Top = 106
      Width = 151
      Height = 20
      DataField = 'OG_SCHD_MONY4'
      DataSource = DataSource1
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 6
    end
    object DBEdit26: TDBEdit
      Left = 700
      Top = 129
      Width = 151
      Height = 20
      DataField = 'OG_SCHD_MONY5'
      DataSource = DataSource1
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 7
    end
    object DBEdit21: TDBEdit
      Left = 700
      Top = 167
      Width = 151
      Height = 20
      TabStop = False
      Color = 14342874
      DataField = 'schd_tot'
      DataSource = DataSource1
      ImeName = #54620#44397#50612'('#54620#44544')'
      ReadOnly = True
      TabOrder = 24
    end
    object DBEdit8: TDBEdit
      Left = 700
      Top = 396
      Width = 151
      Height = 20
      DataField = 'SVG_PLAN5'
      DataSource = DataSource1
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 12
    end
  end
  object dblcombx_hospi: TDBLookupComboBox
    Left = 100
    Top = 9
    Width = 166
    Height = 20
    ImeName = #54620#44397#50612'('#54620#44544')'
    KeyField = 'CCD'
    ListField = 'CODNAME'
    ListSource = GCCmnDMS.DS18
    TabOrder = 3
    OnClick = dblcombx_hospiClick
  end
  object DataSource1: TDataSource
    DataSet = CDSet1
    Left = 504
    Top = 8
  end
  object CDSet1: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    AfterClose = CDSet1AfterClose
    AfterEdit = CDSet1AfterEdit
    BeforePost = CDSet1BeforePost
    OnCalcFields = CDSet1CalcFields
    OnNewRecord = CDSet1NewRecord
    Parameters = <
      item
        Name = 'i_FIS_DTE'
        DataType = ftString
        Size = -1
        Value = ''
      end
      item
        Name = 'i_HOSPI'
        DataType = ftString
        Size = -1
        Value = ''
      end>
    SQL.Strings = (
      '     SELECT FIS_DTE'#9','#9'  '
      #9'        REGDTE  ,'
      #9'        REG_USR ,'
      #9'        UPDT_DTE,'
      #9'        UPDTPS  ,      '
      ' '#9#9#9'ISNULL(SVG_MONY1,0)     SVG_MONY1,'#9
      ' '#9#9#9'ISNULL(SVG_MONY2,0)     SVG_MONY2,'#9
      ' '#9#9#9'ISNULL(SVG_MONY3,0)     SVG_MONY3,'#9
      ' '#9#9#9'ISNULL(SVG_MONY4,0)     SVG_MONY4,'#9
      ' '#9#9#9'ISNULL(SVG_MONY5,0)     SVG_MONY5,'#9
      ' '#9#9#9'ISNULL(SVG_MONY6,0)     SVG_MONY6,'#9
      ' '#9#9#9'ISNULL(SVG_MONY7,0)     SVG_MONY7,'#9
      ' '#9#9#9'ISNULL(SVG_MONY8,0)     SVG_MONY8,'#9
      ' '#9#9#9'ISNULL(CASH_IN1,0)      CASH_IN1,'#9
      ' '#9#9#9'ISNULL(CASH_IN2,0)      CASH_IN2,'#9
      ' '#9#9#9'ISNULL(CASH_IN3,0)      CASH_IN3,'#9
      ' '#9#9#9'ISNULL(CASH_IN4,0)      CASH_IN4,'#9
      ' '#9#9#9'ISNULL(OG_SCHD_MONY1,0) OG_SCHD_MONY1,'#9
      ' '#9#9#9'ISNULL(OG_SCHD_MONY2,0) OG_SCHD_MONY2,'#9
      ' '#9#9#9'ISNULL(OG_SCHD_MONY3,0) OG_SCHD_MONY3,'#9
      ' '#9#9#9'ISNULL(OG_SCHD_MONY4,0) OG_SCHD_MONY4,'
      ' '#9#9#9'ISNULL(OG_SCHD_MONY5,0) OG_SCHD_MONY5, '#9#9
      ' '#9#9#9'ISNULL(SVG_PLAN1,0)     SVG_PLAN1,'#9
      ' '#9#9#9'ISNULL(SVG_PLAN2,0)     SVG_PLAN2,'#9
      ' '#9#9#9'ISNULL(SVG_PLAN3,0)     SVG_PLAN3,'#9
      ' '#9#9#9'ISNULL(SVG_PLAN4,0)     SVG_PLAN4,'
      ' '#9#9#9'ISNULL(SVG_PLAN5,0)     SVG_PLAN5,'
      ' '#9#9'    HOSPI,'
      ' '#39' '#39' FLAG'#9
      #9'   FROM GCMNOPPT'
      '      WHERE FIS_DTE = rtrim(:i_FIS_DTE)'
      '        AND HOSPI LIKE rtrim(:i_HOSPI) + '#39'%'#39' ')
    Left = 472
    Top = 7
    object CDSet1svg_tot: TFloatField
      FieldKind = fkCalculated
      FieldName = 'svg_tot'
      DisplayFormat = '#,##0'
      Calculated = True
    end
    object CDSet1cash_tot: TFloatField
      FieldKind = fkCalculated
      FieldName = 'cash_tot'
      DisplayFormat = '#,##0'
      Calculated = True
    end
    object CDSet1schd_tot: TFloatField
      FieldKind = fkCalculated
      FieldName = 'schd_tot'
      DisplayFormat = '#,##0'
      Calculated = True
    end
    object CDSet1plan_tot: TFloatField
      FieldKind = fkCalculated
      FieldName = 'plan_tot'
      DisplayFormat = '#,##0'
      Calculated = True
    end
    object CDSet1rslt_tot: TFloatField
      FieldKind = fkCalculated
      FieldName = 'rslt_tot'
      DisplayFormat = '#,##0'
      Calculated = True
    end
    object CDSet1FIS_DTE: TStringField
      FieldName = 'FIS_DTE'
      Size = 8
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
    object CDSet1SVG_MONY1: TBCDField
      FieldName = 'SVG_MONY1'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1SVG_MONY2: TBCDField
      FieldName = 'SVG_MONY2'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1SVG_MONY3: TBCDField
      FieldName = 'SVG_MONY3'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1SVG_MONY4: TBCDField
      FieldName = 'SVG_MONY4'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1SVG_MONY5: TBCDField
      FieldName = 'SVG_MONY5'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1SVG_MONY6: TBCDField
      FieldName = 'SVG_MONY6'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1SVG_MONY7: TBCDField
      FieldName = 'SVG_MONY7'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1SVG_MONY8: TBCDField
      FieldName = 'SVG_MONY8'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1CASH_IN1: TBCDField
      FieldName = 'CASH_IN1'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1CASH_IN2: TBCDField
      FieldName = 'CASH_IN2'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1CASH_IN3: TBCDField
      FieldName = 'CASH_IN3'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1CASH_IN4: TBCDField
      FieldName = 'CASH_IN4'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1OG_SCHD_MONY1: TBCDField
      FieldName = 'OG_SCHD_MONY1'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1OG_SCHD_MONY2: TBCDField
      FieldName = 'OG_SCHD_MONY2'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1OG_SCHD_MONY3: TBCDField
      FieldName = 'OG_SCHD_MONY3'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1OG_SCHD_MONY4: TBCDField
      FieldName = 'OG_SCHD_MONY4'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1OG_SCHD_MONY5: TBCDField
      FieldName = 'OG_SCHD_MONY5'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1SVG_PLAN1: TBCDField
      FieldName = 'SVG_PLAN1'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1SVG_PLAN2: TBCDField
      FieldName = 'SVG_PLAN2'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1SVG_PLAN3: TBCDField
      FieldName = 'SVG_PLAN3'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1SVG_PLAN4: TBCDField
      FieldName = 'SVG_PLAN4'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1SVG_PLAN5: TBCDField
      FieldName = 'SVG_PLAN5'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1HOSPI: TStringField
      FieldName = 'HOSPI'
      Size = 1
    end
    object CDSet1FLAG: TStringField
      FieldName = 'FLAG'
      Size = 1
    end
  end
end
