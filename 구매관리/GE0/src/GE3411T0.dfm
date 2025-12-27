object GE3411S0: TGE3411S0
  Left = 164
  Top = 119
  Width = 997
  Height = 648
  Caption = 'GE3411S0 '#45236#51088'/'#50808#51088' '#51077#52272#50696#51221' '#44032#44201#51088#47308' '#51312#54924'('#51068#48152')'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = #44404#47548#52404
  Font.Style = []
  FormStyle = fsMDIChild
  OldCreateOrder = True
  Position = poScreenCenter
  Visible = True
  OnActivate = FormActivate
  OnClose = FormClose
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object Splitter1: TSplitter
    Left = 225
    Top = 65
    Height = 478
  end
  object Panel7: TPanel
    Left = 0
    Top = 0
    Width = 989
    Height = 65
    Align = alTop
    Caption = ' '
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clPurple
    Font.Height = -13
    Font.Name = #44404#47548#52404
    Font.Style = []
    ParentFont = False
    TabOrder = 0
    object Label8: TLabel
      Left = 758
      Top = 11
      Width = 63
      Height = 13
      Caption = #51089#50629' '#51068#51088
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clPurple
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label10: TLabel
      Left = 616
      Top = 11
      Width = 56
      Height = 13
      Caption = #51088#49328#44396#48516
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clPurple
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label9: TLabel
      Left = 59
      Top = 11
      Width = 68
      Height = 13
      Caption = #51077#52272' '#48264#54840
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label11: TLabel
      Left = 270
      Top = 11
      Width = 7
      Height = 13
      Caption = '-'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label15: TLabel
      Left = 205
      Top = 11
      Width = 7
      Height = 13
      Caption = '-'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label16: TLabel
      Left = 148
      Top = 11
      Width = 7
      Height = 13
      Caption = '-'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label2: TLabel
      Left = 758
      Top = 37
      Width = 63
      Height = 13
      Caption = #54633#44228' '#44552#50529
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clPurple
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label6: TLabel
      Left = 618
      Top = 42
      Width = 56
      Height = 13
      Caption = #52712#46301#44396#48516
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clPurple
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object stxAsset: TStaticText
      Left = 676
      Top = 7
      Width = 70
      Height = 21
      AutoSize = False
      BorderStyle = sbsSunken
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clPurple
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 0
    end
    object stxType: TStaticText
      Left = 134
      Top = 9
      Width = 11
      Height = 17
      AutoSize = False
      BorderStyle = sbsSunken
      Caption = 'O'
      Color = clInfoBk
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentColor = False
      ParentFont = False
      TabOrder = 1
    end
    object stxDept: TStaticText
      Left = 158
      Top = 7
      Width = 41
      Height = 21
      AutoSize = False
      BorderStyle = sbsSunken
      Caption = 'PU'
      Color = clBtnFace
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentColor = False
      ParentFont = False
      TabOrder = 2
    end
    object sedYear: TSpinEdit
      Left = 216
      Top = 6
      Width = 52
      Height = 22
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      MaxValue = 1
      MinValue = 1
      ParentFont = False
      TabOrder = 3
      Value = 1999
    end
    object edtStart: TNumEdit
      Left = 279
      Top = 7
      Width = 50
      Height = 21
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 5
      ParentFont = False
      TabOrder = 4
      Text = '     0'
      ErrorMessage = '[No Text]'
    end
    object edtEnd: TNumEdit
      Left = 279
      Top = 30
      Width = 50
      Height = 21
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 5
      ParentFont = False
      TabOrder = 5
      Text = ' 99999'
      Value = 99999.000000000000000000
      ErrorMessage = '[No Text]'
    end
    object bbtSearch: TBitBtn
      Left = 335
      Top = 7
      Width = 101
      Height = 46
      Caption = #51312#54924'(&F)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clRed
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 6
      OnClick = bbtSearchClick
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
    object DBEdit19: TDBEdit
      Left = 824
      Top = 7
      Width = 137
      Height = 21
      Cursor = crArrow
      TabStop = False
      Color = clSilver
      DataField = 'A_WRK_DTE'
      DataSource = dsr2
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clPurple
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      ReadOnly = True
      TabOrder = 7
    end
    object DBEdit20: TDBEdit
      Left = 824
      Top = 32
      Width = 137
      Height = 21
      Cursor = crArrow
      TabStop = False
      Color = clSilver
      DataField = 'A_TOT_MONY'
      DataSource = dsr2
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clPurple
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      ReadOnly = True
      TabOrder = 8
    end
    object dbed1: TDBEdit
      Left = 675
      Top = 36
      Width = 72
      Height = 21
      Color = clSilver
      DataField = 'W_NAT_NM'
      DataSource = dsr1
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 9
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 543
    Width = 989
    Height = 78
    Align = alBottom
    TabOrder = 1
    object spb5: TSpeedButton
      Left = 15
      Top = 11
      Width = 109
      Height = 31
      Caption = 'Title '#48320#44221
      Flat = True
      Glyph.Data = {
        66010000424D6601000000000000760000002800000014000000140000000100
        040000000000F000000000000000000000001000000010000000000000000000
        8000008000000080800080000000800080008080000080808000C0C0C0000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00888888888888
        8888888800008888888888888888888800008888888888888888888800008808
        88808880888088880000800000000000000000080000880880CCC0AAA0DDD088
        0000880880CCC0AAA0DDD0880000800880CCC0AAA0DDD0880000880880CCC0AA
        A0DDD0880000880880CCC0AAA0DDD08800008008800000AAA0DDD08800008808
        888880AAA0DDD088000088088888800000DDD088000080088888888880DDD088
        000088088888888880DDD0880000880888888888800000880000800888888888
        8888888800008888888888888888888800008888888888888888888800008888
        88888888888888880000}
      OnClick = spb5Click
    end
    object BitBtn1: TBitBtn
      Left = 872
      Top = 10
      Width = 96
      Height = 41
      Hint = #51333#47308
      Caption = #51333#47308'(&X)'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      OnClick = BitBtn1Click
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
    object bbtIntPrint: TBitBtn
      Tag = 3
      Left = 130
      Top = 11
      Width = 96
      Height = 33
      Hint = '2'
      Caption = #45236#51088#52636#47141
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlue
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 1
      OnClick = bbtIntPreviewClick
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
    object bbtForPrint: TBitBtn
      Tag = 5
      Left = 322
      Top = 11
      Width = 96
      Height = 33
      Hint = '4'
      Caption = #50808#51088#52636#47141
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlue
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 2
      OnClick = bbtForPreviewClick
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
    object bbtIntPreview: TBitBtn
      Tag = 4
      Left = 226
      Top = 11
      Width = 96
      Height = 33
      Hint = '2'
      Caption = #48120#47532#48372#44592
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlue
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 3
      OnClick = bbtIntPreviewClick
      Glyph.Data = {
        6E040000424D6E04000000000000360000002800000013000000120000000100
        18000000000038040000CE0E0000C40E00000000000000000000BFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBF000000BFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF00000000
        7F7F000000BFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000007F7F7F7F00BFBF
        BFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBF000000007F7F7F7F00BFBFBFBFBFBFBFBFBF
        BFBFBF000000BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBF000000007F7F7F7F00BFBFBFBFBFBFBFBFBFBFBFBFBFBFBF00
        0000BFBFBFBFBFBFBFBFBFBFBFBF0000000000000000000000007F7F7FBFBFBF
        000000FFFFFF7F7F00BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000BFBF
        BFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBF0000000000007F7F0000
        0000BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBF
        000000BFBFBFFFFF00FFFFFFFFFFFFFFFFFFFFFF00000000000000BFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBF000000BFBFBFFF
        FF00FFFF00BFBFBF7F7F007F7F00FFFFFFFFFF000000007F7F7FBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBF000000FFFF00FFFF00FFFF
        00FFFF00FFFF00BFBFBF7F7F00FFFFFFBFBFBF000000BFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBF000000BFBFBF000000FFFF00FFFFFFFFFF00FFFF00
        FFFF00FFFF007F7F00FFFFFFBFBFBF000000BFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBF000000BFBFBF000000FFFF00FFFFFFFFFF00FFFF00FFFFFFFF
        FF00BFBFBFFFFFFFBFBFBF000000BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBF000000BFBFBFBFBFBFBFBFBFFFFF00FFFFFFFFFF00FFFF00FFFF00FFFF
        00FFFF00000000000000BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF00
        0000BFBFBF000000000000BFBFBFFFFF00FFFFFFFFFFFFFFFFFFFFFF00BFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000BFBF
        BFBFBFBF000000000000BFBFBFFFFF00FFFF00BFBFBFBFBFBF000000BFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBF
        BFBFBF000000BFBFBF000000000000000000000000BFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000}
      NumGlyphs = 2
    end
    object bbtForPreview: TBitBtn
      Tag = 6
      Left = 418
      Top = 11
      Width = 96
      Height = 33
      Hint = '4'
      Caption = #48120#47532#48372#44592
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlue
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 4
      OnClick = bbtForPreviewClick
      Glyph.Data = {
        6E040000424D6E04000000000000360000002800000013000000120000000100
        18000000000038040000CE0E0000C40E00000000000000000000BFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBF000000BFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF00000000
        7F7F000000BFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000007F7F7F7F00BFBF
        BFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBF000000007F7F7F7F00BFBFBFBFBFBFBFBFBF
        BFBFBF000000BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBF000000007F7F7F7F00BFBFBFBFBFBFBFBFBFBFBFBFBFBFBF00
        0000BFBFBFBFBFBFBFBFBFBFBFBF0000000000000000000000007F7F7FBFBFBF
        000000FFFFFF7F7F00BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000BFBF
        BFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBF0000000000007F7F0000
        0000BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBF
        000000BFBFBFFFFF00FFFFFFFFFFFFFFFFFFFFFF00000000000000BFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBF000000BFBFBFFF
        FF00FFFF00BFBFBF7F7F007F7F00FFFFFFFFFF000000007F7F7FBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBF000000FFFF00FFFF00FFFF
        00FFFF00FFFF00BFBFBF7F7F00FFFFFFBFBFBF000000BFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBF000000BFBFBF000000FFFF00FFFFFFFFFF00FFFF00
        FFFF00FFFF007F7F00FFFFFFBFBFBF000000BFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBF000000BFBFBF000000FFFF00FFFFFFFFFF00FFFF00FFFFFFFF
        FF00BFBFBFFFFFFFBFBFBF000000BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBF000000BFBFBFBFBFBFBFBFBFFFFF00FFFFFFFFFF00FFFF00FFFF00FFFF
        00FFFF00000000000000BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF00
        0000BFBFBF000000000000BFBFBFFFFF00FFFFFFFFFFFFFFFFFFFFFF00BFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000BFBF
        BFBFBFBF000000000000BFBFBFFFFF00FFFF00BFBFBFBFBFBF000000BFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBF
        BFBFBF000000BFBFBF000000000000000000000000BFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000}
      NumGlyphs = 2
    end
    object gbx1: TGroupBox
      Left = 13
      Top = 44
      Width = 501
      Height = 30
      TabOrder = 5
      Visible = False
      object Label26: TLabel
        Left = 7
        Top = 10
        Width = 41
        Height = 13
        AutoSize = False
        Caption = 'TITLE'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold, fsUnderline]
        ParentFont = False
      end
      object edT_1: TEdit
        Left = 52
        Top = 7
        Width = 87
        Height = 21
        ImeMode = imSHanguel
        ImeName = #54620#44397#50612'('#54620#44544')'
        TabOrder = 0
        Text = #44204#51201#44032'1'
      end
      object edT_2: TEdit
        Left = 141
        Top = 7
        Width = 87
        Height = 21
        ImeMode = imSHanguel
        ImeName = #54620#44397#50612'('#54620#44544')'
        TabOrder = 1
        Text = #44204#51201#44032'2'
      end
      object edT_3: TEdit
        Left = 231
        Top = 7
        Width = 87
        Height = 21
        ImeMode = imSHanguel
        ImeName = #54620#44397#50612'('#54620#44544')'
        TabOrder = 2
        Text = #44204#51201#44032'3'
      end
      object edT_4: TEdit
        Left = 321
        Top = 7
        Width = 87
        Height = 21
        ImeMode = imSHanguel
        ImeName = #54620#44397#50612'('#54620#44544')'
        TabOrder = 3
        Text = #49892#47168#44032'1'
      end
      object edT_5: TEdit
        Left = 411
        Top = 7
        Width = 87
        Height = 21
        ImeMode = imSHanguel
        ImeName = #54620#44397#50612'('#54620#44544')'
        TabOrder = 4
        Text = #49892#47168#44032'2'
      end
    end
  end
  object DBGrid1: TDBGrid
    Left = 0
    Top = 65
    Width = 225
    Height = 478
    Align = alLeft
    DataSource = dsr1
    ImeName = #54620#44397#50612'('#54620#44544')'
    Options = [dgEditing, dgAlwaysShowEditor, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
    TabOrder = 2
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -13
    TitleFont.Name = #44404#47548#52404
    TitleFont.Style = []
    Columns = <
      item
        Alignment = taCenter
        Color = clInfoBk
        Expanded = False
        FieldName = 'BID_NO'
        Title.Alignment = taCenter
        Title.Caption = #51077#52272#48264#54840
        Width = 111
        Visible = True
      end
      item
        Alignment = taCenter
        Color = clInfoBk
        Expanded = False
        FieldName = 'WRK_DTE'
        Title.Alignment = taCenter
        Title.Caption = #51068#51088
        Width = 81
        Visible = True
      end>
  end
  object DBCtrlGrid1: TDBCtrlGrid
    Left = 228
    Top = 65
    Width = 761
    Height = 478
    Align = alClient
    DataSource = dsr2
    PanelHeight = 119
    PanelWidth = 745
    TabOrder = 3
    RowCount = 4
    object Label1: TLabel
      Left = 12
      Top = 12
      Width = 28
      Height = 13
      Caption = #50672#48264
      FocusControl = DBEdit1
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clMaroon
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label3: TLabel
      Left = 112
      Top = 12
      Width = 56
      Height = 13
      Caption = #51077#52272#44536#47353
      FocusControl = DBEdit2
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clMaroon
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label4: TLabel
      Left = 12
      Top = 60
      Width = 28
      Height = 13
      Caption = #44228#51221
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clMaroon
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label5: TLabel
      Left = 12
      Top = 80
      Width = 56
      Height = 13
      Caption = #47932#54408#53076#46300
      FocusControl = DBEdit3
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clMaroon
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label7: TLabel
      Left = 108
      Top = 80
      Width = 42
      Height = 13
      Caption = #47932#54408#47749
      FocusControl = DBEdit5
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clMaroon
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label12: TLabel
      Left = 492
      Top = 80
      Width = 28
      Height = 13
      Caption = #44508#44201
      FocusControl = DBEdit6
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clMaroon
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label13: TLabel
      Left = 688
      Top = 80
      Width = 28
      Height = 13
      Caption = #45800#50948
      FocusControl = DBEdit7
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clMaroon
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label14: TLabel
      Left = 12
      Top = 36
      Width = 28
      Height = 13
      Caption = #49688#47049
      FocusControl = DBEdit8
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clMaroon
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label17: TLabel
      Left = 384
      Top = 12
      Width = 49
      Height = 13
      Caption = #44204#51201#44032'1'
      FocusControl = DBEdit9
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clMaroon
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label18: TLabel
      Left = 384
      Top = 36
      Width = 49
      Height = 13
      Caption = #44204#51201#44032'2'
      FocusControl = DBEdit10
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clMaroon
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label19: TLabel
      Left = 384
      Top = 60
      Width = 49
      Height = 13
      Caption = #44204#51201#44032'3'
      FocusControl = DBEdit11
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clMaroon
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label20: TLabel
      Left = 568
      Top = 12
      Width = 49
      Height = 13
      Caption = #49892#50696#44032'1'
      FocusControl = DBEdit12
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clMaroon
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label21: TLabel
      Left = 568
      Top = 36
      Width = 49
      Height = 13
      Caption = #49892#50696#44032'2'
      FocusControl = DBEdit13
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clMaroon
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label22: TLabel
      Left = 208
      Top = 12
      Width = 42
      Height = 13
      Caption = #51333#51204#44032
      FocusControl = DBEdit14
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clMaroon
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label23: TLabel
      Left = 208
      Top = 36
      Width = 42
      Height = 13
      Caption = #51312#49324#44032
      FocusControl = DBEdit15
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clMaroon
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label24: TLabel
      Left = 222
      Top = 60
      Width = 28
      Height = 13
      Caption = #44552#50529
      FocusControl = DBEdit16
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clMaroon
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label25: TLabel
      Left = 561
      Top = 60
      Width = 56
      Height = 13
      Caption = #50756#47308#50668#48512
      FocusControl = DBEdit17
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clMaroon
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object DBEdit1: TDBEdit
      Left = 44
      Top = 8
      Width = 37
      Height = 21
      Cursor = crArrow
      TabStop = False
      Color = clInfoBk
      DataField = 'B_SEQ_NO'
      DataSource = dsr2
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlue
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      ReadOnly = True
      TabOrder = 0
    end
    object DBEdit2: TDBEdit
      Left = 172
      Top = 8
      Width = 29
      Height = 21
      Cursor = crArrow
      TabStop = False
      Color = clInfoBk
      DataField = 'B_BID_GRP_CD'
      DataSource = dsr2
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlue
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      ReadOnly = True
      TabOrder = 1
    end
    object DBEdit3: TDBEdit
      Left = 12
      Top = 96
      Width = 61
      Height = 21
      Cursor = crArrow
      TabStop = False
      Color = clInfoBk
      DataField = 'B_MTR_CD'
      DataSource = dsr2
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlue
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      ReadOnly = True
      TabOrder = 2
    end
    object DBEdit4: TDBEdit
      Left = 72
      Top = 96
      Width = 25
      Height = 21
      Cursor = crArrow
      TabStop = False
      Color = clInfoBk
      DataField = 'B_MTR_SUBCD'
      DataSource = dsr2
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlue
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      ReadOnly = True
      TabOrder = 3
    end
    object DBEdit5: TDBEdit
      Left = 108
      Top = 96
      Width = 365
      Height = 21
      Cursor = crArrow
      TabStop = False
      Color = clInfoBk
      DataField = 'C_MTR_NM_KOR'
      DataSource = dsr2
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlue
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      ReadOnly = True
      TabOrder = 4
    end
    object DBEdit6: TDBEdit
      Left = 488
      Top = 96
      Width = 189
      Height = 21
      Cursor = crArrow
      TabStop = False
      Color = clInfoBk
      DataField = 'C_SZ'
      DataSource = dsr2
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlue
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      ReadOnly = True
      TabOrder = 5
    end
    object DBEdit7: TDBEdit
      Left = 688
      Top = 96
      Width = 45
      Height = 21
      Cursor = crArrow
      TabStop = False
      Color = clInfoBk
      DataField = 'C_UNT'
      DataSource = dsr2
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlue
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      ReadOnly = True
      TabOrder = 6
    end
    object DBEdit8: TDBEdit
      Left = 44
      Top = 32
      Width = 74
      Height = 21
      Cursor = crArrow
      TabStop = False
      Color = clInfoBk
      DataField = 'B_QTY'
      DataSource = dsr2
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlue
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      ReadOnly = True
      TabOrder = 7
    end
    object DBEdit9: TDBEdit
      Left = 436
      Top = 8
      Width = 120
      Height = 21
      Cursor = crArrow
      TabStop = False
      Color = clInfoBk
      DataField = 'B_INS_M1'
      DataSource = dsr2
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlue
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      ReadOnly = True
      TabOrder = 8
    end
    object DBEdit10: TDBEdit
      Left = 436
      Top = 32
      Width = 120
      Height = 21
      Cursor = crArrow
      TabStop = False
      Color = clInfoBk
      DataField = 'B_INS_M2'
      DataSource = dsr2
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlue
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      ReadOnly = True
      TabOrder = 9
    end
    object DBEdit11: TDBEdit
      Left = 436
      Top = 56
      Width = 120
      Height = 21
      Cursor = crArrow
      TabStop = False
      Color = clInfoBk
      DataField = 'B_INS_M3'
      DataSource = dsr2
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlue
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      ReadOnly = True
      TabOrder = 10
    end
    object DBEdit12: TDBEdit
      Left = 620
      Top = 8
      Width = 120
      Height = 21
      Cursor = crArrow
      TabStop = False
      Color = clInfoBk
      DataField = 'B_INS_M4'
      DataSource = dsr2
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlue
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      ReadOnly = True
      TabOrder = 11
    end
    object DBEdit13: TDBEdit
      Left = 620
      Top = 32
      Width = 120
      Height = 21
      Cursor = crArrow
      TabStop = False
      Color = clInfoBk
      DataField = 'B_INS_M5'
      DataSource = dsr2
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlue
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      ReadOnly = True
      TabOrder = 12
    end
    object DBEdit14: TDBEdit
      Left = 256
      Top = 8
      Width = 120
      Height = 21
      Cursor = crArrow
      TabStop = False
      Color = clInfoBk
      DataField = 'B_BEF_PRC'
      DataSource = dsr2
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlue
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      ReadOnly = True
      TabOrder = 13
    end
    object DBEdit15: TDBEdit
      Left = 256
      Top = 32
      Width = 120
      Height = 21
      Cursor = crArrow
      TabStop = False
      Color = clInfoBk
      DataField = 'B_SER_PRC'
      DataSource = dsr2
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlue
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      ReadOnly = True
      TabOrder = 14
    end
    object DBEdit16: TDBEdit
      Left = 256
      Top = 56
      Width = 120
      Height = 21
      Cursor = crArrow
      TabStop = False
      Color = clInfoBk
      DataField = 'B_INS_MONY'
      DataSource = dsr2
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlue
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      ReadOnly = True
      TabOrder = 15
    end
    object DBEdit17: TDBEdit
      Left = 620
      Top = 56
      Width = 21
      Height = 21
      Cursor = crArrow
      TabStop = False
      Color = clInfoBk
      DataField = 'B_END_YN'
      DataSource = dsr2
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlue
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      ReadOnly = True
      TabOrder = 16
    end
    object DBEdit18: TDBEdit
      Left = 44
      Top = 56
      Width = 157
      Height = 21
      Cursor = crArrow
      TabStop = False
      Color = clInfoBk
      DataField = 'lupAcct'
      DataSource = dsr2
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlue
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      ReadOnly = True
      TabOrder = 17
    end
  end
  object dsr1: TDataSource
    DataSet = CDSet1
    Left = 157
    Top = 215
  end
  object dsr2: TDataSource
    OnDataChange = dsr2DataChange
    Left = 575
    Top = 397
  end
  object CDSet1: TADOQuery
    Connection = DM0.ADOConnection1
    LockType = ltReadOnly
    Parameters = <>
    Left = 128
    Top = 152
  end
  object CDGcc: TADOQuery
    Connection = DM0.ADOConnection1
    Parameters = <>
    Left = 96
    Top = 352
  end
  object CDSet2: TADOQuery
    Connection = DM0.ADOConnection1
    Parameters = <>
    Left = 528
    Top = 336
    object CDSet2lupAcct: TStringField
      FieldKind = fkLookup
      FieldName = 'lupAcct'
      LookupDataSet = CDGcc
      LookupKeyFields = 'ACCT_CD'
      LookupResultField = 'ACCT_NM'
      KeyFields = 'B_ACCT_CD'
      Lookup = True
    end
    object CDSet2A_BID_CLS: TStringField
      FieldName = 'A_BID_CLS'
    end
    object CDSet2A_DEPT_CD: TStringField
      FieldName = 'A_DEPT_CD'
    end
    object CDSet2A_YR: TStringField
      FieldName = 'A_YR'
    end
    object CDSet2A_SEQ: TStringField
      FieldName = 'A_SEQ'
    end
    object CDSet2A_WRK_DTE: TStringField
      FieldName = 'A_WRK_DTE'
    end
    object CDSet2A_TOT_MONY: TFloatField
      FieldName = 'A_TOT_MONY'
      DisplayFormat = '#,##0'
    end
    object CDSet2B_SEQ_NO: TStringField
      FieldName = 'B_SEQ_NO'
    end
    object CDSet2B_ACCT_CD: TStringField
      FieldName = 'B_ACCT_CD'
    end
    object CDSet2B_BID_CLS_CD: TStringField
      FieldName = 'B_BID_CLS_CD'
    end
    object CDSet2B_BID_GRP_CD: TStringField
      FieldName = 'B_BID_GRP_CD'
    end
    object CDSet2B_ASSET_CLS: TStringField
      FieldName = 'B_ASSET_CLS'
    end
    object CDSet2B_MTR_CD: TStringField
      FieldName = 'B_MTR_CD'
    end
    object CDSet2B_MTR_SUBCD: TStringField
      FieldName = 'B_MTR_SUBCD'
    end
    object CDSet2B_MAKER_CD_1: TStringField
      FieldName = 'B_MAKER_CD_1'
    end
    object CDSet2B_INS_M1: TFloatField
      FieldName = 'B_INS_M1'
      DisplayFormat = '#,##0'
    end
    object CDSet2B_MAKER_CD_2: TStringField
      FieldName = 'B_MAKER_CD_2'
    end
    object CDSet2B_INS_M2: TFloatField
      FieldName = 'B_INS_M2'
      DisplayFormat = '#,##0'
    end
    object CDSet2B_MAKER_CD_3: TStringField
      FieldName = 'B_MAKER_CD_3'
    end
    object CDSet2B_INS_M3: TFloatField
      FieldName = 'B_INS_M3'
      DisplayFormat = '#,##0'
    end
    object CDSet2B_MAKER_CD_4: TStringField
      FieldName = 'B_MAKER_CD_4'
    end
    object CDSet2B_INS_M4: TFloatField
      FieldName = 'B_INS_M4'
      DisplayFormat = '#,##0'
    end
    object CDSet2B_MAKER_CD_5: TStringField
      FieldName = 'B_MAKER_CD_5'
    end
    object CDSet2B_INS_M5: TFloatField
      FieldName = 'B_INS_M5'
      DisplayFormat = '#,##0'
    end
    object CDSet2B_INS_MONY: TFloatField
      FieldName = 'B_INS_MONY'
      DisplayFormat = '#,##0'
    end
    object CDSet2B_INS_PER: TFloatField
      FieldName = 'B_INS_PER'
      DisplayFormat = '#,##0'
    end
    object CDSet2B_BEF_PRC: TFloatField
      FieldName = 'B_BEF_PRC'
      DisplayFormat = '#,##0'
    end
    object CDSet2B_SER_PRC: TFloatField
      FieldName = 'B_SER_PRC'
      DisplayFormat = '#,##0'
    end
    object CDSet2B_SER_RAT: TFloatField
      FieldName = 'B_SER_RAT'
      DisplayFormat = '#,##0'
    end
    object CDSet2B_QTY: TFloatField
      FieldName = 'B_QTY'
      DisplayFormat = '#,##0'
    end
    object CDSet2C_MTR_NM_KOR: TStringField
      FieldName = 'C_MTR_NM_KOR'
    end
    object CDSet2C_SZ: TStringField
      FieldName = 'C_SZ'
    end
    object CDSet2C_UNT: TStringField
      FieldName = 'C_UNT'
    end
    object CDSet2B_INS_BO: TFloatField
      FieldName = 'B_INS_BO'
      DisplayFormat = '#,##0'
    end
    object CDSet2B_END_YN: TStringField
      FieldName = 'B_END_YN'
    end
  end
end
