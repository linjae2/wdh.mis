object GE4507S0: TGE4507S0
  Left = 230
  Top = 154
  BorderStyle = bsSingle
  Caption = #47932#54408#48324' '#52397#44396#54788#54889' (GE4507S0)'
  ClientHeight = 557
  ClientWidth = 1032
  Color = clBtnFace
  Font.Charset = ANSI_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = #44404#47548#52404
  Font.Style = []
  FormStyle = fsMDIChild
  KeyPreview = True
  OldCreateOrder = False
  Position = poScreenCenter
  Visible = True
  OnClose = FormClose
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  OnKeyDown = FormKeyDown
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 1032
    Height = 79
    Align = alTop
    Caption = '   '
    TabOrder = 0
    object Label1: TLabel
      Left = 526
      Top = 36
      Width = 7
      Height = 13
      Caption = '~'
    end
    object Label11: TLabel
      Left = 351
      Top = 41
      Width = 56
      Height = 13
      Caption = #52636#47141#44592#44036
    end
    object Label28: TLabel
      Left = 33
      Top = 10
      Width = 63
      Height = 13
      Caption = #44288#47532' '#48512#49436
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label41: TLabel
      Left = 345
      Top = 11
      Width = 63
      Height = 13
      Caption = #44228#51221' '#44284#47785
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label2: TLabel
      Left = 33
      Top = 42
      Width = 63
      Height = 13
      Caption = #47932#54408' '#53076#46300
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object DTP1: TDateTimePicker
      Left = 413
      Top = 37
      Width = 105
      Height = 21
      Date = 38231.428685763880000000
      Time = 38231.428685763880000000
      Checked = False
      ImeName = #54620#44397#50612'('#54620#44544')'
      MinDate = 38231.000000000000000000
      TabOrder = 0
    end
    object DTP2: TDateTimePicker
      Left = 541
      Top = 37
      Width = 105
      Height = 21
      Date = 36117.428685763880000000
      Time = 36117.428685763880000000
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 1
    end
    object cboAcctCd: TComboBox
      Left = 413
      Top = 6
      Width = 233
      Height = 21
      Style = csDropDownList
      ImeName = #54620#44397#50612'('#54620#44544')'
      ItemHeight = 13
      MaxLength = 5
      Sorted = True
      TabOrder = 2
      OnChange = cboAcctCdChange
    end
    object Bbt_Search: TBitBtn
      Left = 660
      Top = 7
      Width = 90
      Height = 35
      Caption = #51312#54924'(&F)'
      TabOrder = 3
      OnClick = Bbt_SearchClick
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
    object cboMgtDept: TComboBox
      Left = 101
      Top = 7
      Width = 233
      Height = 21
      Style = csDropDownList
      ImeName = #54620#44397#50612'('#54620#44544')'
      ItemHeight = 13
      TabOrder = 4
      OnClick = cboMgtDeptClick
    end
    object EditMgtMgtCd: TEdit
      Left = 101
      Top = 39
      Width = 233
      Height = 21
      AutoSize = False
      ImeName = 'Microsoft IME 2010'
      MaxLength = 7
      TabOrder = 5
      OnKeyPress = EditMgtMgtCdKeyPress
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 516
    Width = 1032
    Height = 41
    Align = alBottom
    TabOrder = 1
    object BitBtn1: TBitBtn
      Left = 930
      Top = 3
      Width = 90
      Height = 35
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
    object BB_Print: TBitBtn
      Left = 9
      Top = 3
      Width = 90
      Height = 35
      Caption = #52636#47141'(&P)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548
      Font.Style = []
      ParentFont = False
      TabOrder = 1
      OnClick = bbt_PreviewClick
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
      Spacing = 7
    end
    object bbt_Preview: TBitBtn
      Left = 100
      Top = 3
      Width = 90
      Height = 35
      Caption = #48120#47532#48372#44592
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548
      Font.Style = []
      ParentFont = False
      TabOrder = 2
      OnClick = bbt_PreviewClick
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
      Spacing = 7
    end
    object Bbt_Excel2: TBitBtn
      Left = 191
      Top = 3
      Width = 90
      Height = 35
      Caption = #50641#49472
      TabOrder = 3
      OnClick = bbt_PreviewClick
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
  object DBGrid1: TDBGrid
    Left = 0
    Top = 79
    Width = 1032
    Height = 437
    Align = alClient
    DataSource = DataSource1
    FixedColor = 12176070
    ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
    Options = [dgTitles, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit]
    TabOrder = 2
    TitleFont.Charset = ANSI_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -13
    TitleFont.Name = #44404#47548#52404
    TitleFont.Style = []
    Columns = <
      item
        Expanded = False
        FieldName = 'ACCT_NM'
        Title.Alignment = taCenter
        Width = 116
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'KBN'
        ReadOnly = True
        Title.Font.Charset = ANSI_CHARSET
        Title.Font.Color = clBlack
        Title.Font.Height = -13
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = []
        Visible = False
      end
      item
        Alignment = taCenter
        Expanded = False
        FieldName = 'ca_col01'
        ReadOnly = True
        Title.Alignment = taCenter
        Title.Font.Charset = ANSI_CHARSET
        Title.Font.Color = clBlack
        Title.Font.Height = -13
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = []
        Width = 68
        Visible = True
      end
      item
        Alignment = taCenter
        Expanded = False
        FieldName = 'ca_col02'
        ReadOnly = True
        Title.Alignment = taCenter
        Title.Font.Charset = ANSI_CHARSET
        Title.Font.Color = clBlack
        Title.Font.Height = -13
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = []
        Width = 27
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'ca_col03'
        ReadOnly = True
        Title.Alignment = taCenter
        Title.Font.Charset = ANSI_CHARSET
        Title.Font.Color = clBlack
        Title.Font.Height = -13
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = []
        Width = 156
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'ca_col04'
        ReadOnly = True
        Title.Alignment = taCenter
        Title.Font.Charset = ANSI_CHARSET
        Title.Font.Color = clBlack
        Title.Font.Height = -13
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = []
        Width = 78
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'ca_col05'
        ReadOnly = True
        Title.Alignment = taCenter
        Title.Font.Charset = ANSI_CHARSET
        Title.Font.Color = clBlack
        Title.Font.Height = -13
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = []
        Width = 36
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'caDEPT_CD'
        ReadOnly = True
        Title.Alignment = taCenter
        Title.Font.Charset = ANSI_CHARSET
        Title.Font.Color = clBlack
        Title.Font.Height = -13
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = []
        Width = 158
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'DEPT_NM'
        ReadOnly = True
        Title.Font.Charset = ANSI_CHARSET
        Title.Font.Color = clBlack
        Title.Font.Height = -13
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = []
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'DMD_QTY'
        ReadOnly = True
        Title.Alignment = taCenter
        Title.Font.Charset = ANSI_CHARSET
        Title.Font.Color = clBlack
        Title.Font.Height = -13
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = []
        Width = 50
        Visible = True
      end
      item
        Alignment = taRightJustify
        Expanded = False
        FieldName = 'caB_M_STCK_QTY'
        Title.Alignment = taCenter
        Title.Caption = #51116#44256#47049
        Title.Font.Charset = ANSI_CHARSET
        Title.Font.Color = clBlack
        Title.Font.Height = -13
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = []
        Width = 44
        Visible = True
      end
      item
        Alignment = taRightJustify
        Expanded = False
        FieldName = 'caLST_PRC'
        ReadOnly = True
        Title.Alignment = taCenter
        Title.Caption = #45800#44032
        Title.Font.Charset = ANSI_CHARSET
        Title.Font.Color = clBlack
        Title.Font.Height = -13
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = []
        Width = 81
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'caPRC_CONT_YN'
        ReadOnly = True
        Title.Alignment = taCenter
        Title.Caption = #45800#44032#50668#48512
        Title.Font.Charset = ANSI_CHARSET
        Title.Font.Color = clBlack
        Title.Font.Height = -13
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = []
        Width = 57
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'caVENDOR_CD'
        ReadOnly = True
        Title.Alignment = taCenter
        Title.Font.Charset = ANSI_CHARSET
        Title.Font.Color = clBlack
        Title.Font.Height = -13
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = []
        Width = 163
        Visible = True
      end>
  end
  object Memo1: TMemo
    Left = 216
    Top = 150
    Width = 609
    Height = 267
    ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
    Lines.Strings = (
      'Memo1')
    TabOrder = 3
    Visible = False
  end
  object CDSet_Req: TADOQuery
    Connection = DM0.ADOConnection1
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    OnCalcFields = CDSet_ReqCalcFields
    Parameters = <>
    SQL.Strings = (
      ' SELECT B.KBN            KBN'
      '       ,C.ACCT_CD       ACCT_CD'
      '       ,F.ACCT_NM       ACCT_NM'
      '       ,B.ASSET_CLS     ASSET_CLS'
      '       ,B.MTR_CD        MTR_CD'
      '       ,B.MTR_SUBCD     MTR_SUBCD'
      '       ,C.MTR_NM_KOR    MTR_NM_KOR'
      '       ,C.SZ            SZ'
      '       ,C.UNT           UNT'
      '       ,C.LST_PRC       LST_PRC'
      '       ,C.VENDOR_CD     VENDOR_CD'
      '       ,E.VENDOR_NM     VENDOR_NM'
      '       ,C.PRC_CONT_YN   PRC_CONT_YN'
      '       ,B.DEPT_CD       DEPT_CD'
      '       ,D.DEPT_NM       DEPT_NM'
      '       ,B.DMD_QTY       DMD_QTY'
      '       ,G.B_M_STCK_QTY  B_M_STCK_QTY'
      '   from ('
      
        '   SELECT '#39'1'#39'  KBN, A.ASSET_CLS,A.MTR_CD,A.MTR_SUBCD,A.DEPT_CD, ' +
        'SUM(A.DMD_QTY) DMD_QTY FROM GEREQDET A,GEREQCMT B'
      '   WHERE 1 = 1'
      '   AND A.DEPT_CD = B.DEPT_CD'
      '   AND A.SEQ = B.SEQ'
      '   AND A.YR = B.YR'
      '   AND A.DMD_CLS = B.DMD_CLS'
      '   AND A.DMD_CLS = '#39'E'#39
      '   AND B.RECE_DEPT_CD  LIKE ISNULL(RTRIM(LTRIM('#39'22BB'#39')),'#39'%'#39')'
      '   AND B.DMD_DTE BETWEEN '#39'2005-06-20'#39
      '                     AND '#39'2005-06-30'#39
      '   GROUP BY A.ASSET_CLS,A.MTR_CD,A.MTR_SUBCD,A.DEPT_CD'
      '   UNION ALL'
      
        '   SELECT '#39'9'#39'  KBN, A.ASSET_CLS,A.MTR_CD,A.MTR_SUBCD,'#39#49548#44228#39' DEPT_C' +
        'D, SUM(A.DMD_QTY) DMD_QTY FROM GEREQDET A,GEREQCMT B'
      '   WHERE 1 = 1'
      '   AND A.DEPT_CD = B.DEPT_CD'
      '   AND A.SEQ = B.SEQ'
      '   AND A.YR = B.YR'
      '   AND A.DMD_CLS = B.DMD_CLS'
      '   AND A.DMD_CLS = '#39'E'#39
      '   AND B.RECE_DEPT_CD LIKE ISNULL(RTRIM(LTRIM('#39'22BB'#39')),'#39'%'#39')'
      '   AND B.DMD_DTE BETWEEN '#39'2005-06-20'#39
      '                     AND '#39'2005-06-30'#39
      '   GROUP BY A.ASSET_CLS,A.MTR_CD,A.MTR_SUBCD'
      '       )  B ,'
      '       GEMTCDIT C , CCDEPART D,'
      '       GEVNDIFT E , GCCACCTT F, GEMTSTDT G'
      '  where C.ASSET_CLS = B.ASSET_CLS'
      '    AND C.MTR_CD    = B.MTR_CD'
      '    AND C.MTR_SUBCD = B.MTR_SUBCD'
      '    AND C.VENDOR_CD *= E.VENDOR_CD'
      '    AND B.DEPT_CD   *= D.DEPT_CD'
      '    AND C.ACCT_CD   *= F.ACCT_CD'
      '    AND C.ACCT_CD  LIKE ISNULL(RTRIM(LTRIM('#39'11324'#39')),'#39'%'#39')'
      '    AND B.ASSET_CLS *= G.ASSET_CLS'
      '    AND B.MTR_CD    *= G.MTR_CD'
      '    AND B.MTR_SUBCD *= G.MTR_SUBCD'
      '    AND G.DTE = (SELECT MAX(H.DTE) FROM GEMTSTDT H'
      '                  WHERE H.ASSET_CLS = G.ASSET_CLS'
      '                    AND H.MTR_CD    = G.MTR_CD'
      '                    AND H.MTR_SUBCD = G.MTR_SUBCD)'
      ' order by ACCT_CD, ASSET_CLS, MTR_CD, MTR_SUBCD, KBN, DEPT_CD'
      ' SELECT B.KBN            KBN'
      '       ,C.ACCT_CD       ACCT_CD'
      '       ,F.ACCT_NM       ACCT_NM'
      '       ,B.ASSET_CLS     ASSET_CLS'
      '       ,B.MTR_CD        MTR_CD'
      '       ,B.MTR_SUBCD     MTR_SUBCD'
      '       ,C.MTR_NM_KOR    MTR_NM_KOR'
      '       ,C.SZ            SZ'
      '       ,C.UNT           UNT'
      '       ,C.LST_PRC       LST_PRC'
      '       ,C.VENDOR_CD     VENDOR_CD'
      '       ,E.VENDOR_NM     VENDOR_NM'
      '       ,C.PRC_CONT_YN   PRC_CONT_YN'
      '       ,B.DEPT_CD       DEPT_CD'
      '       ,D.DEPT_NM       DEPT_NM'
      '       ,B.DMD_QTY       DMD_QTY'
      '       ,G.B_M_STCK_QTY  B_M_STCK_QTY'
      '   from ('
      
        '   SELECT '#39'1'#39'  KBN, A.ASSET_CLS,A.MTR_CD,A.MTR_SUBCD,A.DEPT_CD, ' +
        'SUM(A.DMD_QTY) DMD_QTY FROM GEREQDET A,GEREQCMT B'
      '   WHERE 1 = 1'
      '   AND A.DEPT_CD = B.DEPT_CD'
      '   AND A.SEQ = B.SEQ'
      '   AND A.YR = B.YR'
      '   AND A.DMD_CLS = B.DMD_CLS'
      '   AND A.DMD_CLS = '#39'E'#39
      '   AND B.RECE_DEPT_CD  LIKE ISNULL(RTRIM(LTRIM('#39'22BB'#39')),'#39'%'#39')'
      '   AND B.DMD_DTE BETWEEN '#39'2005-06-20'#39
      '                     AND '#39'2005-06-30'#39
      '   GROUP BY A.ASSET_CLS,A.MTR_CD,A.MTR_SUBCD,A.DEPT_CD'
      '   UNION ALL'
      
        '   SELECT '#39'9'#39'  KBN, A.ASSET_CLS,A.MTR_CD,A.MTR_SUBCD,'#39#49548#44228#39' DEPT_C' +
        'D, SUM(A.DMD_QTY) DMD_QTY FROM GEREQDET A,GEREQCMT B'
      '   WHERE 1 = 1'
      '   AND A.DEPT_CD = B.DEPT_CD'
      '   AND A.SEQ = B.SEQ'
      '   AND A.YR = B.YR'
      '   AND A.DMD_CLS = B.DMD_CLS'
      '   AND A.DMD_CLS = '#39'E'#39
      '   AND B.RECE_DEPT_CD LIKE ISNULL(RTRIM(LTRIM('#39'22BB'#39')),'#39'%'#39')'
      '   AND B.DMD_DTE BETWEEN '#39'2005-06-20'#39
      '                     AND '#39'2005-06-30'#39
      '   GROUP BY A.ASSET_CLS,A.MTR_CD,A.MTR_SUBCD'
      '       )  B ,'
      '       GEMTCDIT C , CCDEPART D,'
      '       GEVNDIFT E , GCCACCTT F, GEMTSTDT G'
      '  where C.ASSET_CLS = B.ASSET_CLS'
      '    AND C.MTR_CD    = B.MTR_CD'
      '    AND C.MTR_SUBCD = B.MTR_SUBCD'
      '    AND C.VENDOR_CD *= E.VENDOR_CD'
      '    AND B.DEPT_CD   *= D.DEPT_CD'
      '    AND C.ACCT_CD   *= F.ACCT_CD'
      '    AND C.ACCT_CD  LIKE ISNULL(RTRIM(LTRIM('#39'11324'#39')),'#39'%'#39')'
      '    AND B.ASSET_CLS *= G.ASSET_CLS'
      '    AND B.MTR_CD    *= G.MTR_CD'
      '    AND B.MTR_SUBCD *= G.MTR_SUBCD'
      '    AND G.DTE = (SELECT MAX(H.DTE) FROM GEMTSTDT H'
      '                  WHERE H.ASSET_CLS = G.ASSET_CLS'
      '                    AND H.MTR_CD    = G.MTR_CD'
      '                    AND H.MTR_SUBCD = G.MTR_SUBCD)'
      ' order by ACCT_CD, ASSET_CLS, MTR_CD, MTR_SUBCD, KBN, DEPT_CD')
    Left = 123
    Top = 112
    object CDSet_ReqKBN: TStringField
      FieldName = 'KBN'
      Size = 1
    end
    object CDSet_ReqACCT_CD: TStringField
      DisplayLabel = #44228#51221#53076#46300
      FieldName = 'ACCT_CD'
      Size = 9
    end
    object CDSet_ReqACCT_NM: TStringField
      DisplayLabel = #44228#51221#47749
      FieldName = 'ACCT_NM'
      Size = 100
    end
    object CDSet_ReqASSET_CLS: TStringField
      DisplayLabel = #51088#49328#44396#48516
      FieldName = 'ASSET_CLS'
      Size = 1
    end
    object CDSet_ReqMTR_CD: TStringField
      DisplayLabel = #47932#54408#53076#46300
      FieldName = 'MTR_CD'
      Size = 7
    end
    object CDSet_ReqMTR_SUBCD: TStringField
      DisplayLabel = 'SUB'
      FieldName = 'MTR_SUBCD'
      Size = 2
    end
    object CDSet_ReqMTR_NM_KOR: TStringField
      DisplayLabel = #47932#54408#47749'('#54620#44544')'
      FieldName = 'MTR_NM_KOR'
      Size = 50
    end
    object CDSet_ReqSZ: TStringField
      DisplayLabel = #44508#44201
      FieldName = 'SZ'
      Size = 40
    end
    object CDSet_ReqUNT: TStringField
      DisplayLabel = #45800#50948
      FieldName = 'UNT'
      Size = 4
    end
    object CDSet_ReqVENDOR_CD: TStringField
      DisplayLabel = #44144#47000#52376#53076#46300
      FieldName = 'VENDOR_CD'
      Visible = False
      Size = 5
    end
    object CDSet_ReqVENDOR_NM: TStringField
      DisplayLabel = #44144#47000#52376#47749
      FieldName = 'VENDOR_NM'
      Visible = False
      Size = 40
    end
    object CDSet_ReqDEPT_CD: TStringField
      DisplayLabel = #49888#52397#48512#49436#53076#46300
      FieldName = 'DEPT_CD'
      Visible = False
      Size = 5
    end
    object CDSet_ReqDEPT_NM: TStringField
      DisplayLabel = #49888#52397#48512#49436#47749
      FieldName = 'DEPT_NM'
      Visible = False
      Size = 50
    end
    object CDSet_ReqcaDEPT_CD: TStringField
      DisplayLabel = #50836#44396#48512#49436
      FieldKind = fkCalculated
      FieldName = 'caDEPT_CD'
      Size = 100
      Calculated = True
    end
    object CDSet_ReqDMD_QTY: TBCDField
      DisplayLabel = #49688#47049
      FieldName = 'DMD_QTY'
      DisplayFormat = '#,##0.##'
      Precision = 32
      Size = 2
    end
    object CDSet_ReqLST_PRC: TBCDField
      DisplayLabel = #45800#44032
      FieldName = 'LST_PRC'
      DisplayFormat = '#,##0.##'
      Precision = 16
      Size = 2
    end
    object CDSet_ReqcaVENDOR_CD: TStringField
      DisplayLabel = #44228#50557#50629#52404
      FieldKind = fkCalculated
      FieldName = 'caVENDOR_CD'
      Size = 100
      Calculated = True
    end
    object CDSet_Reqca_Col01: TStringField
      DisplayLabel = #47932#54408#53076#46300
      FieldKind = fkCalculated
      FieldName = 'ca_col01'
      Size = 15
      Calculated = True
    end
    object CDSet_Reqca_col02: TStringField
      DisplayLabel = 'SUB'
      FieldKind = fkCalculated
      FieldName = 'ca_col02'
      Calculated = True
    end
    object CDSet_Reqca_col03: TStringField
      DisplayLabel = #47932#54408#47749'('#54620#44544')'
      FieldKind = fkCalculated
      FieldName = 'ca_col03'
      Calculated = True
    end
    object CDSet_Reqca_col4: TStringField
      DisplayLabel = #44508#44201
      FieldKind = fkCalculated
      FieldName = 'ca_col04'
      Calculated = True
    end
    object CDSet_Reqca_col05: TStringField
      DisplayLabel = #45800#50948
      FieldKind = fkCalculated
      FieldName = 'ca_col05'
      Calculated = True
    end
    object CDSet_ReqcaLST_PRC: TStringField
      FieldKind = fkCalculated
      FieldName = 'caLST_PRC'
      Calculated = True
    end
    object CDSet_ReqcaPRC_CONT_YN: TStringField
      Alignment = taCenter
      FieldKind = fkCalculated
      FieldName = 'caPRC_CONT_YN'
      Calculated = True
    end
    object CDSet_ReqcaB_M_STCK_QTY: TStringField
      Alignment = taCenter
      FieldKind = fkCalculated
      FieldName = 'caB_M_STCK_QTY'
      Calculated = True
    end
    object CDSet_ReqB_M_STCK_QTY: TBCDField
      FieldName = 'B_M_STCK_QTY'
      Precision = 12
      Size = 2
    end
    object CDSet_ReqPRC_CONT_YN: TStringField
      FieldName = 'PRC_CONT_YN'
      Size = 1
    end
  end
  object DataSource1: TDataSource
    DataSet = CDSet_Req
    Left = 200
    Top = 111
  end
end
