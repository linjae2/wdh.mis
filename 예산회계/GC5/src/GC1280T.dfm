object GC1280S: TGC1280S
  Left = 85
  Top = 125
  BorderStyle = bsSingle
  Caption = 'GC1280S '#44160#49688#51077#44256' '#44228#51221#48324#51665#44228'('#51077#44256#50900#44592#51456')'
  ClientHeight = 610
  ClientWidth = 973
  Color = clBtnFace
  Font.Charset = HANGEUL_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = #44404#47548#52404
  Font.Style = []
  FormStyle = fsMDIChild
  OldCreateOrder = False
  Position = poScreenCenter
  Visible = True
  OnClose = FormClose
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 973
    Height = 41
    Align = alTop
    Caption = '  '
    TabOrder = 0
    object Label1: TLabel
      Left = 69
      Top = 16
      Width = 56
      Height = 13
      Caption = #51077#44256#45380#50900
    end
    object Label2: TLabel
      Left = 184
      Top = 16
      Width = 21
      Height = 13
      Caption = #45380' '
    end
    object Label3: TLabel
      Left = 248
      Top = 16
      Width = 14
      Height = 13
      Caption = #50900
    end
    object Label4: TLabel
      Left = 326
      Top = 15
      Width = 119
      Height = 13
      Caption = '['#44160#49688#51077#44256' '#50900#44592#51456']'
    end
    object Spe_Mon: TSpinEdit
      Left = 205
      Top = 12
      Width = 42
      Height = 22
      MaxLength = 2
      MaxValue = 12
      MinValue = 1
      TabOrder = 1
      Value = 1
    end
    object Spe_Year: TSpinEdit
      Left = 129
      Top = 12
      Width = 54
      Height = 22
      MaxLength = 4
      MaxValue = 2020
      MinValue = 1995
      TabOrder = 0
      Value = 1999
    end
    object BitBtnSel: TBitBtn
      Left = 866
      Top = 7
      Width = 96
      Height = 29
      Hint = #51312#44148#50640' '#47582#45716' '#51088#47308#47484' '#51312#54924#54633#45768#45796'.'
      Caption = #51312#54924'(&F)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlue
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 3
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
    object RadioGroup1: TRadioGroup
      Left = 451
      Top = 3
      Width = 184
      Height = 31
      Columns = 2
      Items.Strings = (
        #44228#51221#48324
        #48512#49436#48324)
      TabOrder = 2
    end
  end
  object Panel3: TPanel
    Left = 0
    Top = 569
    Width = 973
    Height = 41
    Align = alBottom
    Caption = '  '
    TabOrder = 1
    object BitBtnEnd: TBitBtn
      Left = 866
      Top = 6
      Width = 96
      Height = 30
      Hint = #54868#47732#51012' '#51333#47308#54633#45768#45796'.'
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
      Left = 7
      Top = 5
      Width = 85
      Height = 30
      Hint = #44160#49688#51077#44256#45236#50669' '#44228#51221#48324#51665#44228#54364#47484' '#52636#47141#54633#45768#45796'.'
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
    object BitBtnAllPri: TBitBtn
      Left = 207
      Top = 5
      Width = 140
      Height = 30
      Hint = #44160#49688#51077#44256#45236#50669' '#49345#49464#45236#50669#51012' '#52636#47141#54633#45768#45796'.'
      Caption = #49345#49464#45236#50669' '#52636#47141'(&O)'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 2
      OnClick = BitBtnAllPriClick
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
    object bbt_Excel: TBitBtn
      Left = 93
      Top = 5
      Width = 113
      Height = 30
      Hint = #51312#54924#46108' '#51088#47308#47484' EXCEL'#47196' '#51200#51109#54633#45768#45796'.'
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
    object bbt_ExcelNot: TBitBtn
      Left = 348
      Top = 5
      Width = 140
      Height = 30
      Hint = #44160#49688#51077#44256' '#49345#49464#45236#50669#51012' EXCEL'#47196' '#51200#51109#54633#45768#45796'.'
      Caption = #49345#49464#45236#50669'(&N)'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 4
      OnClick = BitBtnAllPriClick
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
    object cbx_GUBUN: TComboBox
      Left = 687
      Top = 10
      Width = 145
      Height = 23
      Style = csDropDownList
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -15
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ItemHeight = 15
      ParentFont = False
      TabOrder = 5
      Items.Strings = (
        #51204#52404
        #51648#52636#45236#50669
        #48120#51648#52636#45236#50669)
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 41
    Width = 973
    Height = 528
    Align = alClient
    Caption = 'Panel2'
    TabOrder = 2
    object DBGrid2: TDBGrid
      Left = 1
      Top = 1
      Width = 971
      Height = 526
      DataSource = DS2
      ImeName = #54620#44397#50612'('#54620#44544')'
      Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit]
      TabOrder = 1
      TitleFont.Charset = HANGEUL_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -13
      TitleFont.Name = #44404#47548#52404
      TitleFont.Style = []
      Columns = <
        item
          Expanded = False
          FieldName = 'caACCT_CD'
          Title.Alignment = taCenter
          Width = 40
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'caACCT_NM'
          Title.Alignment = taCenter
          Width = 100
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'DEPT_CD'
          Title.Alignment = taCenter
          Title.Caption = #48512#49436
          Width = 40
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'DEPT_NM'
          Title.Alignment = taCenter
          Title.Caption = #48512#49436#47749
          Width = 130
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'JEGO_MONY'
          Title.Alignment = taCenter
          Title.Caption = #51077#44256#44552#50529'(A)'
          Width = 124
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'JEGO_CNT'
          Title.Alignment = taCenter
          Title.Caption = #44148#49688
          Width = 30
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'RPLC_MONY'
          Title.Alignment = taCenter
          Title.Caption = #45824#52404#44552#50529
          Width = 115
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'RPLC_CNT'
          Title.Alignment = taCenter
          Title.Caption = #44148#49688
          Width = 30
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'OG_MONY'
          Title.Alignment = taCenter
          Title.Caption = #51648#52636#44552#50529'(B)'
          Width = 118
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'OG_CNT'
          Title.Alignment = taCenter
          Title.Caption = #44148#49688
          Width = 30
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'NON_MONY'
          Title.Alignment = taCenter
          Title.Caption = #48120#51648#52636#44552#50529'(A-B)'
          Width = 115
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'NON_CNT'
          Title.Alignment = taCenter
          Title.Caption = #44148#49688
          Width = 30
          Visible = True
        end>
    end
    object DBGrid1: TDBGrid
      Left = 1
      Top = 1
      Width = 971
      Height = 526
      Align = alClient
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit]
      TabOrder = 0
      TitleFont.Charset = HANGEUL_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -13
      TitleFont.Name = #44404#47548#52404
      TitleFont.Style = []
      Columns = <
        item
          Expanded = False
          FieldName = 'caDEPT_CD'
          Title.Alignment = taCenter
          Width = 40
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'caDEPT_NM'
          Title.Alignment = taCenter
          Width = 130
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'ACCT_CD'
          Title.Alignment = taCenter
          Title.Caption = #44228#51221
          Width = 40
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'ACCT_NM'
          Title.Alignment = taCenter
          Title.Caption = #44228#51221#47749
          Width = 100
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'JEGO_MONY'
          Title.Alignment = taCenter
          Title.Caption = #51077#44256#44552#50529'(A)'
          Width = 124
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'JEGO_CNT'
          Title.Alignment = taCenter
          Title.Caption = #44148#49688
          Width = 30
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'RPLC_MONY'
          Title.Alignment = taCenter
          Title.Caption = #45824#52404#44552#50529
          Width = 115
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'RPLC_CNT'
          Title.Alignment = taCenter
          Title.Caption = #44148#49688
          Width = 30
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'OG_MONY'
          Title.Alignment = taCenter
          Title.Caption = #51648#52636#44552#50529'(B)'
          Width = 118
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'OG_CNT'
          Title.Alignment = taCenter
          Title.Caption = #44148#49688
          Width = 30
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'NON_MONY'
          Title.Alignment = taCenter
          Title.Caption = #48120#51648#52636#44552#50529'(A-B)'
          Width = 115
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'NON_CNT'
          Title.Caption = #44148#49688
          Width = 30
          Visible = True
        end>
    end
  end
  object DS1: TDataSource
    DataSet = CDSet1
    Left = 56
    Top = 105
  end
  object DS2: TDataSource
    DataSet = CDSet2
    Left = 60
    Top = 162
  end
  object CDSet1: TADOQuery
    Connection = GC7DMS.ADOConnection1
    CursorType = ctStatic
    OnCalcFields = CDSet1CalcFields
    Parameters = <
      item
        Name = 'iFIS_DTE1'
        DataType = ftString
        Size = -1
        Value = ''
      end
      item
        Name = 'iFIS_DTE2'
        DataType = ftString
        Size = -1
        Value = ''
      end
      item
        Name = 'iPUTIN_DTE1'
        DataType = ftString
        Size = -1
        Value = ''
      end
      item
        Name = 'iPUTIN_DTE2'
        DataType = ftString
        Size = -1
        Value = ''
      end>
    SQL.Strings = (
      'SELECT C.DEPT_CD                   DEPT_CD   ,'
      '       B.DEPT_NM                   DEPT_NM   ,'
      '       C.ACCT_CD                   ACCT_CD   ,'
      '       A.ACCT_NM                   ACCT_NM   ,'
      '       SUM(JEGO_CNT)               JEGO_CNT  ,'
      '       SUM(JEGO_MONY)              JEGO_MONY ,'
      '       SUM(RPLC_CNT)               RPLC_CNT  ,'
      '       SUM(RPLC_MONY)              RPLC_MONY ,'
      '       SUM(OG_CNT)                 OG_CNT    ,'
      '       SUM(OG_MONY)                OG_MONY   ,'
      '       SUM(JEGO_CNT -OG_CNT )      NON_CNT   ,'
      '       SUM(JEGO_MONY-OG_MONY)      NON_MONY'
      '  FROM GCCACCTT A ,'
      '       CCDEPART B ,'
      '     ('
      
        '            SELECT A.COST_UNT                                   ' +
        '       DEPT_CD    ,'
      
        '                   A.ACCT_CD                                    ' +
        '       ACCT_CD    ,'
      
        '                   0                                            ' +
        '       JEGO_CNT   ,'
      
        '                   0                                            ' +
        '       JEGO_MONY  ,'
      
        '                   A.MONY                                       ' +
        '       SAC_MONY   ,'
      
        '                   case A.RPLC_SLPNO WHEN NULL THEN 0 else 1 END' +
        '       RPLC_CNT   ,'
      
        '                   case A.RPLC_SLPNO WHEN NULL THEN 0 else A.MON' +
        'Y END  RPLC_MONY  ,'
      
        '                   case A.OG_DTE WHEN NULL THEN 0 else 1 END    ' +
        '       OG_CNT     ,'
      
        '                   case A.OG_DTE WHEN NULL THEN 0 else A.MONY EN' +
        'D      OG_MONY'
      '             FROM GCSLNPYT A'
      '            WHERE A.PUTIN_NO   LIKE '#39'A%'#39
      '              AND A.FIS_DTE  BETWEEN :iFIS_DTE1 AND :iFIS_DTE2'
      '     UNION ALL'
      '           SELECT B.DEPT_CD                             DEPT_CD,'
      '                  C.ACCT_CD                             ACCT_CD,'
      
        '                  1                                     JEGO_CNT' +
        ','
      
        '                  SUM(B.PUTIN_MONY)                     JEGO_MON' +
        'Y,'
      
        '                  0                                     SAC_MONY' +
        ','
      
        '                  0                                     RPLC_CNT' +
        ','
      
        '                  0                                     RPLC_MON' +
        'Y,'
      '                  0                                     OG_CNT,'
      '                  0                                     OG_MONY'
      '             FROM GEMDPICT A, GEMDPIDT B, GEMTCDIT C'
      
        '            WHERE A.PUTIN_DTE   BETWEEN  Str_replace(CONVERT(VAR' +
        'CHAR(10), CONVERT(DATE, :iPUTIN_DTE1), 102), '#39'.'#39', '#39'-'#39') '
      
        '                                                    AND  Str_rep' +
        'lace(CONVERT(VARCHAR(10), CONVERT(DATE, :iPUTIN_DTE2), 102), '#39'.'#39 +
        ', '#39'-'#39')'
      '              AND A.PUTIN_CLS   IN ('#39'A'#39')'
      '              AND B.PUTIN_CLS   = A.PUTIN_CLS'
      '              AND B.DEPT_CD     = A.DEPT_CD'
      '              AND B.YR          = A.YR'
      '              AND B.SEQ         = A.SEQ'
      '              AND C.ASSET_CLS   = B.ASSET_CLS'
      '              AND C.MTR_CD      = B.MTR_CD'
      '              AND C.MTR_SUBCD   = B.MTR_SUBCD'
      
        '           GROUP BY A.PUTIN_CLS, B.DEPT_CD, A.YR, A.SEQ, A.PUTIN' +
        '_DTE, C.ACCT_CD'
      '      )  C'
      'WHERE A.ACCT_CD = C.ACCT_CD'
      '  AND B.DEPT_CD = C.DEPT_CD'
      'GROUP BY C.DEPT_CD, B.DEPT_NM, C.ACCT_CD, A.ACCT_NM'
      'ORDER BY C.ACCT_CD, C.DEPT_CD')
    Left = 32
    Top = 105
    object CDSet1DEPT_CD: TStringField
      FieldName = 'DEPT_CD'
      Size = 5
    end
    object CDSet1DEPT_NM: TStringField
      FieldName = 'DEPT_NM'
    end
    object CDSet1ACCT_CD: TStringField
      FieldName = 'ACCT_CD'
      Size = 9
    end
    object CDSet1ACCT_NM: TStringField
      FieldName = 'ACCT_NM'
      Size = 30
    end
    object CDSet1JEGO_CNT: TIntegerField
      FieldName = 'JEGO_CNT'
      DisplayFormat = '##,##0'
    end
    object CDSet1JEGO_MONY: TBCDField
      FieldName = 'JEGO_MONY'
      DisplayFormat = '##,##0'
      Precision = 32
      Size = 2
    end
    object CDSet1RPLC_CNT: TIntegerField
      FieldName = 'RPLC_CNT'
      DisplayFormat = '##,##0'
    end
    object CDSet1RPLC_MONY: TBCDField
      FieldName = 'RPLC_MONY'
      DisplayFormat = '##,##0'
      Precision = 32
      Size = 2
    end
    object CDSet1OG_CNT: TIntegerField
      FieldName = 'OG_CNT'
      DisplayFormat = '##,##0'
    end
    object CDSet1OG_MONY: TBCDField
      FieldName = 'OG_MONY'
      DisplayFormat = '##,##0'
      Precision = 32
      Size = 2
    end
    object CDSet1NON_MONY: TBCDField
      FieldName = 'NON_MONY'
      DisplayFormat = '##,##0'
      Precision = 32
      Size = 2
    end
    object CDSet1NON_CNT: TIntegerField
      FieldName = 'NON_CNT'
      DisplayFormat = '##,##0'
    end
    object CDSet1Cadept_cd: TStringField
      DisplayLabel = #48512#49436
      FieldKind = fkCalculated
      FieldName = 'caDEPT_CD'
      Calculated = True
    end
    object CDSet1Cadept_nm: TStringField
      DisplayLabel = #48512#49436#47749
      DisplayWidth = 50
      FieldKind = fkCalculated
      FieldName = 'caDEPT_NM'
      Calculated = True
    end
  end
  object CDSet2: TADOQuery
    Connection = GC7DMS.ADOConnection1
    CursorType = ctStatic
    OnCalcFields = CDSet2CalcFields
    Parameters = <
      item
        Name = 'iFIS_DTE1'
        DataType = ftString
        Size = -1
        Value = ''
      end
      item
        Name = 'iFIS_DTE2'
        DataType = ftString
        Size = -1
        Value = ''
      end
      item
        Name = 'iPUTIN_DTE1'
        DataType = ftString
        Size = -1
        Value = ''
      end
      item
        Name = 'iPUTIN_DTE2'
        DataType = ftString
        Size = -1
        Value = ''
      end>
    SQL.Strings = (
      'SELECT C.DEPT_CD                   DEPT_CD   ,'
      '       B.DEPT_NM                   DEPT_NM   ,'
      '       C.ACCT_CD                   ACCT_CD   ,'
      '       A.ACCT_NM                   ACCT_NM   ,'
      '       SUM(JEGO_CNT)               JEGO_CNT  ,'
      '       SUM(JEGO_MONY)              JEGO_MONY ,'
      '       SUM(RPLC_CNT)               RPLC_CNT  ,'
      '       SUM(RPLC_MONY)              RPLC_MONY ,'
      '       SUM(OG_CNT)                 OG_CNT    ,'
      '       SUM(OG_MONY)                OG_MONY   ,'
      '       SUM(JEGO_CNT -OG_CNT )      NON_CNT   ,'
      '       SUM(JEGO_MONY-OG_MONY)      NON_MONY'
      '  FROM GCCACCTT A ,'
      '       CCDEPART B ,'
      '     ('
      
        '            SELECT A.COST_UNT                                   ' +
        '       DEPT_CD    ,'
      
        '                   A.ACCT_CD                                    ' +
        '       ACCT_CD    ,'
      
        '                   0                                            ' +
        '       JEGO_CNT   ,'
      
        '                   0                                            ' +
        '       JEGO_MONY  ,'
      
        '                   A.MONY                                       ' +
        '       SAC_MONY   ,'
      
        '                   case A.RPLC_SLPNO WHEN NULL THEN 0 else 1 END' +
        '       RPLC_CNT   ,'
      
        '                   case A.RPLC_SLPNO WHEN NULL THEN 0 else A.MON' +
        'Y END  RPLC_MONY  ,'
      
        '                   case A.OG_DTE WHEN NULL THEN 0 else 1 END    ' +
        '       OG_CNT     ,'
      
        '                   case A.OG_DTE WHEN NULL THEN 0 else A.MONY EN' +
        'D      OG_MONY'
      '             FROM GCSLNPYT A'
      '            WHERE A.PUTIN_NO   LIKE '#39'A%'#39
      '              AND A.FIS_DTE  BETWEEN :iFIS_DTE1 AND :iFIS_DTE2'
      '     UNION ALL'
      '           SELECT B.DEPT_CD                             DEPT_CD,'
      '                  C.ACCT_CD                             ACCT_CD,'
      
        '                  1                                     JEGO_CNT' +
        ','
      
        '                  SUM(B.PUTIN_MONY)                     JEGO_MON' +
        'Y,'
      
        '                  0                                     SAC_MONY' +
        ','
      
        '                  0                                     RPLC_CNT' +
        ','
      
        '                  0                                     RPLC_MON' +
        'Y,'
      '                  0                                     OG_CNT,'
      '                  0                                     OG_MONY'
      '             FROM GEMDPICT A, GEMDPIDT B, GEMTCDIT C'
      
        '            WHERE A.PUTIN_DTE   BETWEEN  Str_replace(CONVERT(VAR' +
        'CHAR(10), CONVERT(DATE, :iPUTIN_DTE1), 102), '#39'.'#39', '#39'-'#39') '
      
        '                                                    AND  Str_rep' +
        'lace(CONVERT(VARCHAR(10), CONVERT(DATE, :iPUTIN_DTE2), 102), '#39'.'#39 +
        ', '#39'-'#39')'
      '              AND A.PUTIN_CLS   IN ('#39'A'#39')'
      '              AND B.PUTIN_CLS   = A.PUTIN_CLS'
      '              AND B.DEPT_CD     = A.DEPT_CD'
      '              AND B.YR          = A.YR'
      '              AND B.SEQ         = A.SEQ'
      '              AND C.ASSET_CLS   = B.ASSET_CLS'
      '              AND C.MTR_CD      = B.MTR_CD'
      '              AND C.MTR_SUBCD   = B.MTR_SUBCD'
      
        '           GROUP BY A.PUTIN_CLS, B.DEPT_CD, A.YR, A.SEQ, A.PUTIN' +
        '_DTE, C.ACCT_CD'
      '      )  C'
      'WHERE A.ACCT_CD = C.ACCT_CD'
      '  AND B.DEPT_CD = C.DEPT_CD'
      'GROUP BY C.DEPT_CD, B.DEPT_NM, C.ACCT_CD, A.ACCT_NM'
      'ORDER BY C.ACCT_CD, C.DEPT_CD'
      '')
    Left = 32
    Top = 161
    object StringField1: TStringField
      FieldName = 'DEPT_CD'
      Size = 5
    end
    object StringField2: TStringField
      FieldName = 'DEPT_NM'
    end
    object StringField3: TStringField
      FieldName = 'ACCT_CD'
      Size = 9
    end
    object StringField4: TStringField
      FieldName = 'ACCT_NM'
      Size = 30
    end
    object IntegerField1: TIntegerField
      FieldName = 'JEGO_CNT'
      DisplayFormat = '##,##0'
    end
    object BCDField1: TBCDField
      FieldName = 'JEGO_MONY'
      DisplayFormat = '##,##0'
      Precision = 32
      Size = 2
    end
    object IntegerField2: TIntegerField
      FieldName = 'RPLC_CNT'
      DisplayFormat = '##,##0'
    end
    object BCDField2: TBCDField
      FieldName = 'RPLC_MONY'
      DisplayFormat = '##,##0'
      Precision = 32
      Size = 2
    end
    object IntegerField3: TIntegerField
      FieldName = 'OG_CNT'
      DisplayFormat = '##,##0'
    end
    object BCDField3: TBCDField
      FieldName = 'OG_MONY'
      DisplayFormat = '##,##0'
      Precision = 32
      Size = 2
    end
    object BCDField4: TBCDField
      FieldName = 'NON_MONY'
      DisplayFormat = '##,##0'
      Precision = 32
      Size = 2
    end
    object IntegerField4: TIntegerField
      FieldName = 'NON_CNT'
      DisplayFormat = '##,##0'
    end
    object StringField5: TStringField
      DisplayLabel = #44228#51221
      FieldKind = fkCalculated
      FieldName = 'caACCT_CD'
      Calculated = True
    end
    object StringField6: TStringField
      DisplayLabel = #44228#51221#47749
      DisplayWidth = 50
      FieldKind = fkCalculated
      FieldName = 'caACCT_NM'
      Calculated = True
    end
  end
end
