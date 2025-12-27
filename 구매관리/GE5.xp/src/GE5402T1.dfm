object GE5402S1: TGE5402S1
  Left = 233
  Top = 191
  BorderStyle = bsSingle
  Caption = 'GE5402S1   '#47932#54408#51116#44256#54788#54889
  ClientHeight = 570
  ClientWidth = 981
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
  OnCreate = FormCreate
  OnKeyDown = FormKeyDown
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Label7: TLabel
    Left = 20
    Top = 92
    Width = 68
    Height = 13
    Caption = #44288#47532' '#48512#49436
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clNavy
    Font.Height = -13
    Font.Name = #44404#47548#52404
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Panel5: TPanel
    Left = 0
    Top = 509
    Width = 981
    Height = 61
    Align = alBottom
    TabOrder = 10
    object RG_PFC: TRadioGroup
      Left = 368
      Top = 10
      Width = 185
      Height = 41
      Caption = #52636#47141#45824#49345' '#49440#53469
      Columns = 2
      ItemIndex = 0
      Items.Strings = (
        #54620' '#54408#47785#47564
        #51204#52404' '#54408#47785)
      TabOrder = 3
      Visible = False
    end
    object BitBtn3: TBitBtn
      Left = 872
      Top = 10
      Width = 89
      Height = 41
      Caption = #51333#47308'(&X)'
      TabOrder = 0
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
    object bbt_Preview: TBitBtn
      Left = 121
      Top = 10
      Width = 96
      Height = 41
      Caption = #48120#47532#48372#44592
      TabOrder = 1
      OnClick = bbt_PrintClick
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
    end
    object bbt_Print: TBitBtn
      Left = 21
      Top = 10
      Width = 96
      Height = 41
      Caption = #52636#47141'(&P)'
      TabOrder = 2
      OnClick = bbt_PrintClick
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
    object Bbt_Excel: TBitBtn
      Left = 223
      Top = 10
      Width = 96
      Height = 41
      Caption = #50641#49472
      TabOrder = 5
      OnClick = bbt_PrintClick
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
    object P_PFS: TPanel
      Left = 359
      Top = 5
      Width = 215
      Height = 51
      Ctl3D = True
      ParentCtl3D = False
      TabOrder = 4
      object CB0: TCheckBox
        Left = 10
        Top = 6
        Width = 195
        Height = 17
        Caption = #51116#44256#49688#47049' 0 '#51064' '#54408#47785#46020' '#52636#47141
        TabOrder = 0
      end
      object CB_Money: TCheckBox
        Left = 10
        Top = 28
        Width = 195
        Height = 17
        Hint = #51060#46041#54217#44512#45800#44032#50640' '#51032#54644' '#52636#47141#54624' '#46412#47560#45796' '#44552#50529#51060' '#45796#47484' '#49688#46020' '#51080#49845#45768#45796'.'
        Caption = #51116#44256#44552#50529' '#52636#47141
        TabOrder = 1
      end
    end
  end
  object pgeTab: TPageControl
    Left = 0
    Top = 0
    Width = 981
    Height = 509
    Cursor = crHandPoint
    ActivePage = TabSheet2
    Align = alClient
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clBlack
    Font.Height = -13
    Font.Name = #44404#47548#52404
    Font.Style = []
    MultiLine = True
    ParentFont = False
    TabOrder = 4
    OnChange = pgeTabChange
    object TabSheet3: TTabSheet
      Caption = #51077#44256#45236#50669
      object Splitter1: TSplitter
        Left = 457
        Top = 84
        Height = 397
        Beveled = True
        Color = clBlue
        ParentColor = False
      end
      object Panel2: TPanel
        Left = 0
        Top = 0
        Width = 973
        Height = 84
        Align = alTop
        BevelInner = bvLowered
        TabOrder = 0
        object Label9: TLabel
          Left = 381
          Top = 11
          Width = 68
          Height = 15
          Alignment = taRightJustify
          Caption = #51312#54924#44592#44036
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clNavy
          Font.Height = -15
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label12: TLabel
          Left = 21
          Top = 12
          Width = 68
          Height = 15
          Alignment = taRightJustify
          Caption = #49324#50857#48512#49436
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clNavy
          Font.Height = -15
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label20: TLabel
          Left = 106
          Top = 38
          Width = 11
          Height = 19
          Caption = '-'
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -19
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label21: TLabel
          Left = 169
          Top = 38
          Width = 11
          Height = 19
          Caption = '-'
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -19
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label22: TLabel
          Left = 226
          Top = 38
          Width = 11
          Height = 19
          Caption = '-'
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -19
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label17: TLabel
          Left = 21
          Top = 40
          Width = 68
          Height = 15
          Alignment = taRightJustify
          Caption = #51077#44256#48264#54840
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clNavy
          Font.Height = -15
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label26: TLabel
          Left = 555
          Top = 9
          Width = 11
          Height = 19
          Alignment = taRightJustify
          Caption = '~'
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -19
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
        end
        object stxDept: TStaticText
          Left = 118
          Top = 37
          Width = 50
          Height = 21
          AutoSize = False
          BorderStyle = sbsSingle
          Color = clInfoBk
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clWindowText
          Font.Height = -16
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentColor = False
          ParentFont = False
          TabOrder = 1
        end
        object stxType: TStaticText
          Left = 92
          Top = 37
          Width = 14
          Height = 21
          AutoSize = False
          BorderStyle = sbsSingle
          Caption = 'A'
          Color = clInfoBk
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clWindowText
          Font.Height = -16
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentColor = False
          ParentFont = False
          TabOrder = 0
        end
        object stxYr: TStaticText
          Left = 182
          Top = 37
          Width = 43
          Height = 21
          AutoSize = False
          BorderStyle = sbsSingle
          Caption = '2000'
          Color = clInfoBk
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clWindowText
          Font.Height = -16
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentColor = False
          ParentFont = False
          TabOrder = 2
        end
        object edtNum: TEdit
          Left = 237
          Top = 37
          Width = 45
          Height = 21
          ImeName = #54620#44397#50612'('#54620#44544')'
          MaxLength = 5
          TabOrder = 3
        end
        object dtp_From: TDateTimePicker
          Left = 453
          Top = 8
          Width = 95
          Height = 21
          Date = 36486.678085069440000000
          Time = 36486.678085069440000000
          ImeName = #54620#44397#50612'('#54620#44544')'
          TabOrder = 4
        end
        object dtp_To: TDateTimePicker
          Left = 570
          Top = 7
          Width = 95
          Height = 21
          Date = 36486.678085069440000000
          Time = 36486.678085069440000000
          ImeName = #54620#44397#50612'('#54620#44544')'
          TabOrder = 5
        end
      end
      object DBGrid1: TDBGrid
        Left = 0
        Top = 84
        Width = 457
        Height = 397
        Align = alLeft
        DataSource = DS4
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit]
        ParentFont = False
        ParentShowHint = False
        ShowHint = False
        TabOrder = 1
        TitleFont.Charset = HANGEUL_CHARSET
        TitleFont.Color = clBlack
        TitleFont.Height = -13
        TitleFont.Name = #44404#47548#52404
        TitleFont.Style = []
        Columns = <
          item
            Color = clInfoBk
            Expanded = False
            FieldName = 'PUTIN_DTE'
            Title.Alignment = taCenter
            Title.Caption = #51077#44256#51068#51088
            Width = 80
            Visible = True
          end
          item
            Color = clInfoBk
            Expanded = False
            FieldName = 'HHH'
            Title.Alignment = taCenter
            Title.Caption = #51077#44256#48264#54840
            Width = 137
            Visible = True
          end
          item
            Color = clInfoBk
            Expanded = False
            FieldName = 'DEPT_NM'
            Title.Alignment = taCenter
            Title.Caption = #48156#49888#48512#49436
            Width = 92
            Visible = True
          end
          item
            Alignment = taRightJustify
            Color = clInfoBk
            Expanded = False
            FieldName = 'MTR_CNT'
            Title.Alignment = taCenter
            Title.Caption = #44148#49688
            Width = 49
            Visible = True
          end
          item
            Color = clInfoBk
            Expanded = False
            FieldName = 'CODNAME'
            Title.Alignment = taCenter
            Title.Caption = #48152#45225#49324#50976
            Width = 61
            Visible = True
          end>
      end
      object DBGrid5: TDBGrid
        Left = 460
        Top = 84
        Width = 513
        Height = 397
        Align = alClient
        DataSource = DS5
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit]
        ParentFont = False
        ParentShowHint = False
        ShowHint = False
        TabOrder = 2
        TitleFont.Charset = HANGEUL_CHARSET
        TitleFont.Color = clBlack
        TitleFont.Height = -13
        TitleFont.Name = #44404#47548#52404
        TitleFont.Style = []
        Columns = <
          item
            Color = clInfoBk
            Expanded = False
            FieldName = 'MTR_CD'
            Title.Alignment = taCenter
            Title.Caption = #47932#54408#53076#46300
            Width = 59
            Visible = True
          end
          item
            Color = clInfoBk
            Expanded = False
            FieldName = 'MTR_SUBCD'
            Title.Caption = 'SUB'
            Width = 17
            Visible = True
          end
          item
            Color = clInfoBk
            Expanded = False
            FieldName = 'MTR_NM_KOR'
            Title.Alignment = taCenter
            Title.Caption = #47932#54408#47749
            Width = 170
            Visible = True
          end
          item
            Color = clInfoBk
            Expanded = False
            FieldName = 'SZ'
            Title.Alignment = taCenter
            Title.Caption = #44508#44201
            Width = 79
            Visible = True
          end
          item
            Color = clInfoBk
            Expanded = False
            FieldName = 'UNT'
            Title.Alignment = taCenter
            Title.Caption = #45800#50948
            Width = 36
            Visible = True
          end
          item
            Alignment = taRightJustify
            Color = clInfoBk
            Expanded = False
            FieldName = 'QTY'
            Title.Alignment = taCenter
            Title.Caption = #51077#44256#49688#47049
            Width = 65
            Visible = True
          end
          item
            Alignment = taRightJustify
            Color = clInfoBk
            Expanded = False
            FieldName = 'DMD_QTY'
            Title.Alignment = taCenter
            Title.Caption = #52397#44396#49688#47049
            Width = 66
            Visible = True
          end>
      end
    end
    object TabSheet1: TTabSheet
      Caption = #47932#54408#51116#44256#54788#54889
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      object Panel1: TPanel
        Left = 0
        Top = 0
        Width = 973
        Height = 89
        Align = alTop
        BevelInner = bvLowered
        TabOrder = 0
        object Label15: TLabel
          Left = 381
          Top = 13
          Width = 68
          Height = 15
          Caption = #51088#49328#48512#49436
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clNavy
          Font.Height = -15
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label16: TLabel
          Left = 381
          Top = 39
          Width = 68
          Height = 15
          Caption = #47932#54408#48516#47448
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clNavy
          Font.Height = -15
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label1: TLabel
          Left = 19
          Top = 61
          Width = 69
          Height = 15
          Alignment = taRightJustify
          Caption = #51312' '#54924' '#51068
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clNavy
          Font.Height = -15
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label3: TLabel
          Left = 21
          Top = 12
          Width = 68
          Height = 15
          Alignment = taRightJustify
          Caption = #49324#50857#48512#49436
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clNavy
          Font.Height = -15
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label4: TLabel
          Left = 20
          Top = 37
          Width = 68
          Height = 15
          Alignment = taRightJustify
          Caption = #44228#51221#44284#47785
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clNavy
          Font.Height = -15
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
        end
        object sbt: TSpeedButton
          Left = 380
          Top = 59
          Width = 72
          Height = 22
          Caption = #47932#54408#53076#46300
          Flat = True
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clNavy
          Font.Height = -15
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
          OnClick = sbtClick
        end
        object cboDept1: TComboBox
          Left = 455
          Top = 9
          Width = 71
          Height = 21
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ImeName = #54620#44397#50612'('#54620#44544')'
          ItemHeight = 13
          ParentFont = False
          TabOrder = 1
          OnChange = cboDept1Change
        end
        object stxTact1: TStaticText
          Left = 528
          Top = 9
          Width = 197
          Height = 21
          AutoSize = False
          BorderStyle = sbsSingle
          Color = clInfoBk
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clNavy
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          ParentColor = False
          ParentFont = False
          TabOrder = 0
        end
        object combx_MtrFrctCls1: TComboBox
          Left = 455
          Top = 34
          Width = 71
          Height = 21
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ImeName = #54620#44397#50612'('#54620#44544')'
          ItemHeight = 13
          MaxLength = 5
          ParentFont = False
          TabOrder = 2
          OnChange = combx_MtrFrctCls1Change
        end
        object stx_MtrFrcCls1: TStaticText
          Left = 528
          Top = 34
          Width = 197
          Height = 21
          AutoSize = False
          BorderStyle = sbsSingle
          Color = clInfoBk
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clNavy
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          ParentColor = False
          ParentFont = False
          TabOrder = 3
        end
        object cbxStock: TCheckBox
          Left = 579
          Top = 63
          Width = 207
          Height = 14
          Caption = #54788#51116#44256#44032' '#51080#45716' '#45236#50857#47564' '#54364#49884
          Checked = True
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clMaroon
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          ParentFont = False
          State = cbChecked
          TabOrder = 4
        end
      end
      object DBGrid2: TDBGrid
        Left = 0
        Top = 89
        Width = 973
        Height = 392
        Align = alClient
        DataSource = DS6
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit]
        ParentFont = False
        ParentShowHint = False
        ShowHint = False
        TabOrder = 1
        TitleFont.Charset = HANGEUL_CHARSET
        TitleFont.Color = clBlack
        TitleFont.Height = -13
        TitleFont.Name = #44404#47548#52404
        TitleFont.Style = []
        Columns = <
          item
            Color = clInfoBk
            Expanded = False
            FieldName = 'ACCT_CD'
            Title.Alignment = taCenter
            Title.Caption = #44228#51221
            Width = 57
            Visible = True
          end
          item
            Color = clInfoBk
            Expanded = False
            FieldName = 'MTR_CD'
            Title.Alignment = taCenter
            Title.Caption = #47932#54408#53076#46300
            Width = 61
            Visible = True
          end
          item
            Color = clInfoBk
            Expanded = False
            FieldName = 'MTR_SUBCD'
            Title.Caption = 'SUB'
            Width = 17
            Visible = True
          end
          item
            Color = clInfoBk
            Expanded = False
            FieldName = 'MTR_NM_KOR'
            Title.Alignment = taCenter
            Title.Caption = #47932#54408#47749
            Width = 282
            Visible = True
          end
          item
            Color = clInfoBk
            Expanded = False
            FieldName = 'SZ'
            Title.Alignment = taCenter
            Title.Caption = #44508#44201
            Width = 119
            Visible = True
          end
          item
            Color = clInfoBk
            Expanded = False
            FieldName = 'UNT'
            Title.Alignment = taCenter
            Title.Caption = #45800#50948
            Width = 38
            Visible = True
          end
          item
            Color = clInfoBk
            Expanded = False
            FieldName = 'MON_AVR_USE'
            Title.Alignment = taCenter
            Title.Caption = #50900#54217#44512#49548#47784#47049
            Width = 91
            Visible = True
          end
          item
            Color = clInfoBk
            Expanded = False
            FieldName = 'SOME_STCK'
            Title.Alignment = taCenter
            Title.Caption = #51201#51221#51116#44256#47049
            Width = 91
            Visible = True
          end
          item
            Color = clInfoBk
            Expanded = False
            FieldName = 'PROT_STCK'
            Title.Alignment = taCenter
            Title.Caption = #50504#51204#51116#44256#47049
            Width = 86
            Visible = True
          end
          item
            Color = clInfoBk
            Expanded = False
            FieldName = 'B_M_STCK_QTY'
            Title.Alignment = taCenter
            Title.Caption = #54788#51116#44256#47049
            Width = 79
            Visible = True
          end>
      end
      object Memo1: TMemo
        Left = 616
        Top = 256
        Width = 249
        Height = 89
        ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
        Lines.Strings = (
          'Memo1')
        TabOrder = 2
        Visible = False
      end
    end
    object TabSheet2: TTabSheet
      Caption = #44592#44036#48324' '#51077#52636#44256#54788#54889
      object Splitter2: TSplitter
        Left = 299
        Top = 89
        Height = 392
        Beveled = True
        Color = clBlue
        ParentColor = False
      end
      object Panel3: TPanel
        Left = 0
        Top = 0
        Width = 973
        Height = 89
        Align = alTop
        BevelInner = bvLowered
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clNavy
        Font.Height = -15
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 0
        object Label11: TLabel
          Left = 19
          Top = 61
          Width = 68
          Height = 15
          Alignment = taRightJustify
          Caption = #51312#54924#44592#44036
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clNavy
          Font.Height = -15
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label8: TLabel
          Left = 21
          Top = 12
          Width = 68
          Height = 15
          Alignment = taRightJustify
          Caption = #49324#50857#48512#49436
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clNavy
          Font.Height = -15
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label10: TLabel
          Left = 193
          Top = 61
          Width = 9
          Height = 16
          Alignment = taRightJustify
          Caption = '~'
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label2: TLabel
          Left = 20
          Top = 37
          Width = 68
          Height = 15
          Alignment = taRightJustify
          Caption = #44228#51221#44284#47785
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clNavy
          Font.Height = -15
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label13: TLabel
          Left = 381
          Top = 13
          Width = 68
          Height = 15
          Caption = #51088#49328#48512#49436
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clNavy
          Font.Height = -15
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label14: TLabel
          Left = 381
          Top = 39
          Width = 68
          Height = 15
          Caption = #47932#54408#48516#47448
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clNavy
          Font.Height = -15
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
        end
        object sbt2: TSpeedButton
          Left = 380
          Top = 60
          Width = 72
          Height = 22
          Caption = #47932#54408#53076#46300
          Flat = True
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clNavy
          Font.Height = -15
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
          OnClick = sbt2Click
        end
        object stxTact: TStaticText
          Left = 528
          Top = 9
          Width = 197
          Height = 21
          AutoSize = False
          BorderStyle = sbsSingle
          Color = clInfoBk
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clNavy
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          ParentColor = False
          ParentFont = False
          TabOrder = 0
        end
        object cboDept: TComboBox
          Left = 455
          Top = 9
          Width = 71
          Height = 21
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ImeName = #54620#44397#50612'('#54620#44544')'
          ItemHeight = 13
          ParentFont = False
          TabOrder = 1
          OnChange = cboDeptChange
        end
        object combx_MtrFrctCls: TComboBox
          Left = 455
          Top = 34
          Width = 71
          Height = 21
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ImeName = #54620#44397#50612'('#54620#44544')'
          ItemHeight = 13
          MaxLength = 5
          ParentFont = False
          TabOrder = 2
          OnChange = combx_MtrFrctClsChange
        end
        object stx_MtrFrcCls: TStaticText
          Left = 528
          Top = 34
          Width = 197
          Height = 21
          AutoSize = False
          BorderStyle = sbsSingle
          Color = clInfoBk
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clNavy
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          ParentColor = False
          ParentFont = False
          TabOrder = 3
        end
      end
      object DBGrid4: TDBGrid
        Left = 0
        Top = 89
        Width = 299
        Height = 392
        Align = alLeft
        DataSource = DS7
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit]
        ParentFont = False
        ParentShowHint = False
        ShowHint = False
        TabOrder = 1
        TitleFont.Charset = HANGEUL_CHARSET
        TitleFont.Color = clBlack
        TitleFont.Height = -13
        TitleFont.Name = #44404#47548#52404
        TitleFont.Style = []
        Columns = <
          item
            Color = clInfoBk
            Expanded = False
            FieldName = 'ACCT_CD'
            Title.Alignment = taCenter
            Title.Caption = #44228#51221
            Width = 52
            Visible = True
          end
          item
            Color = clInfoBk
            Expanded = False
            FieldName = 'MTR_CD'
            Title.Alignment = taCenter
            Title.Caption = #47932#54408#53076#46300
            Width = 62
            Visible = True
          end
          item
            Color = clInfoBk
            Expanded = False
            FieldName = 'MTR_SUBCD'
            Title.Caption = 'SUB'
            Width = 18
            Visible = True
          end
          item
            Color = clInfoBk
            Expanded = False
            FieldName = 'B_MTR_NM_KOR'
            Title.Alignment = taCenter
            Title.Caption = #47932#54408#47749
            Width = 248
            Visible = True
          end>
      end
      object Panel4: TPanel
        Left = 302
        Top = 89
        Width = 671
        Height = 392
        Align = alClient
        TabOrder = 2
        object Label23: TLabel
          Left = 13
          Top = 31
          Width = 90
          Height = 13
          Caption = #51204#51068#51116#44256#49688#47049
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label5: TLabel
          Left = 260
          Top = 31
          Width = 60
          Height = 13
          Alignment = taRightJustify
          Caption = #51077#44256#45572#44228
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label6: TLabel
          Left = 480
          Top = 31
          Width = 60
          Height = 13
          Alignment = taRightJustify
          Caption = #48520#52636#45572#44228
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
        end
        object DBGrid3: TDBGrid
          Left = 1
          Top = 56
          Width = 669
          Height = 335
          Align = alBottom
          Anchors = [akLeft, akTop, akRight, akBottom]
          DataSource = DS8
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          ImeName = #54620#44397#50612'('#54620#44544')'
          Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit]
          ParentFont = False
          ParentShowHint = False
          ShowHint = False
          TabOrder = 0
          TitleFont.Charset = HANGEUL_CHARSET
          TitleFont.Color = clBlack
          TitleFont.Height = -13
          TitleFont.Name = #44404#47548#52404
          TitleFont.Style = []
          Columns = <
            item
              Alignment = taCenter
              Color = clInfoBk
              Expanded = False
              FieldName = 'Dte'
              Title.Alignment = taCenter
              Title.Caption = #51068#51088
              Width = 86
              Visible = True
            end
            item
              Alignment = taCenter
              Color = clInfoBk
              Expanded = False
              FieldName = 'Num'
              Title.Alignment = taCenter
              Title.Caption = #51109#54364#48264#54840
              Width = 127
              Visible = True
            end
            item
              Alignment = taCenter
              Color = clInfoBk
              Expanded = False
              FieldName = 'DEPT_NM'
              Title.Alignment = taCenter
              Title.Caption = #51077#44256'/'#52636#44256#48512#49436
              Width = 143
              Visible = True
            end
            item
              Color = clInfoBk
              Expanded = False
              FieldName = 'inQty'
              Title.Alignment = taCenter
              Title.Caption = #51077#44256#49688#47049
              Width = 76
              Visible = True
            end
            item
              Color = clInfoBk
              Expanded = False
              FieldName = 'outQty'
              Title.Alignment = taCenter
              Title.Caption = #48520#52636#49688#47049
              Visible = True
            end
            item
              Color = clInfoBk
              Expanded = False
              FieldName = 'CurrQty'
              Title.Alignment = taCenter
              Title.Caption = #51116#44256#49688#47049
              Width = 85
              Visible = True
            end>
        end
        object stxQty: TStaticText
          Left = 108
          Top = 29
          Width = 103
          Height = 19
          Alignment = taRightJustify
          AutoSize = False
          BorderStyle = sbsSingle
          Color = clInfoBk
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentColor = False
          ParentFont = False
          TabOrder = 1
        end
        object meAcctNM: TMemo
          Left = 284
          Top = 144
          Width = 185
          Height = 89
          ImeName = #54620#44397#50612'('#54620#44544')'
          TabOrder = 2
          Visible = False
        end
        object stx_SumInQty: TStaticText
          Left = 320
          Top = 29
          Width = 103
          Height = 19
          Alignment = taRightJustify
          AutoSize = False
          BorderStyle = sbsSingle
          Color = clInfoBk
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentColor = False
          ParentFont = False
          TabOrder = 3
        end
        object stx_SumOutQty: TStaticText
          Left = 540
          Top = 29
          Width = 103
          Height = 19
          Alignment = taRightJustify
          AutoSize = False
          BorderStyle = sbsSingle
          Color = clInfoBk
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentColor = False
          ParentFont = False
          TabOrder = 4
        end
        object DBEdit1: TDBEdit
          Left = 11
          Top = 6
          Width = 354
          Height = 18
          BorderStyle = bsNone
          Color = clInfoBk
          DataField = 'B_MTR_NM_KOR'
          DataSource = DS7
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ImeName = #54620#44397#50612'('#54620#44544')'
          ParentFont = False
          TabOrder = 5
        end
      end
    end
  end
  object dtpTo: TDateTimePicker
    Left = 217
    Top = 83
    Width = 97
    Height = 21
    Date = 36116.429973148150000000
    Time = 36116.429973148150000000
    ImeName = #54620#44397#50612'('#54620#44544')'
    TabOrder = 1
    Visible = False
  end
  object stxAcct: TStaticText
    Left = 158
    Top = 58
    Width = 157
    Height = 21
    AutoSize = False
    BorderStyle = sbsSingle
    Color = clInfoBk
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clBlack
    Font.Height = -16
    Font.Name = #44404#47548#52404
    Font.Style = [fsBold]
    ParentColor = False
    ParentFont = False
    TabOrder = 8
    Visible = False
  end
  object cboAcct: TComboBox
    Left = 95
    Top = 58
    Width = 62
    Height = 21
    Style = csDropDownList
    ImeName = #54620#44397#50612'('#54620#44544')'
    ItemHeight = 13
    MaxLength = 5
    TabOrder = 7
    Visible = False
    OnChange = cboAcctChange
    OnEnter = cboAcctEnter
    Items.Strings = (
      'ALL')
  end
  object btnSearch: TBitBtn
    Left = 867
    Top = 35
    Width = 90
    Height = 54
    Hint = #44288#47532#48512#49436#47484' '#49440#53469#54616#49884#47732' '#51312#54924' '#49884#44036#51060' '#51687#50500#51665#45768#45796'!!'
    Caption = #51312#54924'(&F)'
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clRed
    Font.Height = -13
    Font.Name = #44404#47548#52404
    Font.Style = []
    ParentFont = False
    TabOrder = 3
    OnClick = btnSearchClick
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
  object dtpFrom: TDateTimePicker
    Left = 95
    Top = 83
    Width = 95
    Height = 21
    Date = 36116.429973148150000000
    Time = 36116.429973148150000000
    ImeName = #54620#44397#50612'('#54620#44544')'
    TabOrder = 0
    Visible = False
    OnChange = dtpFromChange
  end
  object edtFrom: TEdit
    Left = 459
    Top = 83
    Width = 70
    Height = 21
    ImeName = #54620#44397#50612'('#54620#44544')'
    MaxLength = 7
    TabOrder = 2
    Visible = False
    OnKeyDown = edtFromKeyDown
  end
  object stcDept: TStaticText
    Left = 158
    Top = 33
    Width = 157
    Height = 21
    AutoSize = False
    BorderStyle = sbsSingle
    Color = clInfoBk
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clBlack
    Font.Height = -13
    Font.Name = #44404#47548#52404
    Font.Style = [fsBold]
    ParentColor = False
    ParentFont = False
    TabOrder = 5
  end
  object edtDept: TEdit
    Left = 96
    Top = 33
    Width = 59
    Height = 19
    Color = clInfoBk
    Ctl3D = False
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clBlack
    Font.Height = -13
    Font.Name = #44404#47548#52404
    Font.Style = [fsBold]
    ImeMode = imSAlpha
    ImeName = #54620#44397#50612'('#54620#44544')'
    MaxLength = 5
    ParentCtl3D = False
    ParentFont = False
    TabOrder = 6
    OnChange = edtDeptChange
    OnExit = edtDeptExit
  end
  object btnGo: TBitBtn
    Left = 533
    Top = 83
    Width = 23
    Height = 22
    Hint = #47932#54408#53076#46300#47196' '#51060#46041
    ParentShowHint = False
    ShowHint = True
    TabOrder = 9
    Visible = False
    OnClick = btnGoClick
    Glyph.Data = {
      76010000424D7601000000000000760000002800000020000000100000000100
      04000000000000010000130B0000130B00001000000000000000000000000000
      800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
      FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
      333333333333333333FF33333333333330003FF3FFFFF3333777003000003333
      300077F777773F333777E00BFBFB033333337773333F7F33333FE0BFBF000333
      330077F3337773F33377E0FBFBFBF033330077F3333FF7FFF377E0BFBF000000
      333377F3337777773F3FE0FBFBFBFBFB039977F33FFFFFFF7377E0BF00000000
      339977FF777777773377000BFB03333333337773FF733333333F333000333333
      3300333777333333337733333333333333003333333333333377333333333333
      333333333333333333FF33333333333330003333333333333777333333333333
      3000333333333333377733333333333333333333333333333333}
    NumGlyphs = 2
  end
  object DS4: TDataSource
    DataSet = CDSet4
    OnDataChange = DS4DataChange
    Left = 20
    Top = 160
  end
  object DS5: TDataSource
    DataSet = CDSet5
    Left = 20
    Top = 221
  end
  object DS6: TDataSource
    DataSet = CDSet6
    Left = 19
    Top = 288
  end
  object DS7: TDataSource
    DataSet = CDSet7
    OnDataChange = DS7DataChange
    Left = 19
    Top = 360
  end
  object DS8: TDataSource
    DataSet = CDSet8
    Left = 114
    Top = 327
  end
  object CDSet4: TADOQuery
    Connection = DM0.ADOConnection1
    LockType = ltBatchOptimistic
    Parameters = <>
    Left = 56
    Top = 158
  end
  object CDSet5: TADOQuery
    Connection = DM0.ADOConnection1
    LockType = ltBatchOptimistic
    Parameters = <>
    Left = 56
    Top = 222
  end
  object CDSet6: TADOQuery
    Connection = DM0.ADOConnection1
    LockType = ltBatchOptimistic
    Parameters = <>
    Left = 56
    Top = 288
  end
  object CDSet7: TADOQuery
    Connection = DM0.ADOConnection1
    LockType = ltBatchOptimistic
    Parameters = <>
    Left = 56
    Top = 360
  end
  object CDSet3: TADOQuery
    Connection = DM0.ADOConnection1
    LockType = ltBatchOptimistic
    Parameters = <
      item
        Name = 'USE_DEPT_CD'
        DataType = ftString
        Size = -1
        Value = ''
      end
      item
        Name = 'MANA_DEPT_CD'
        DataType = ftString
        Size = -1
        Value = ''
      end
      item
        Name = 'ASSET_CLS'
        DataType = ftString
        Size = -1
        Value = ''
      end
      item
        Name = 'MTR_CD'
        DataType = ftString
        Size = -1
        Value = ''
      end
      item
        Name = 'MTR_SUBCD'
        DataType = ftString
        Size = -1
        Value = ''
      end
      item
        Name = 'DTE'
        DataType = ftString
        Size = -1
        Value = ''
      end>
    SQL.Strings = (
      '/* '#51060#50900#51116#44256#49688#47049' '#44396#54616#44592' */'
      'select'
      '    A.B_M_STCK_QTY'
      'from GEUSDLDT A'
      'where A.USE_DEPT_CD  = :USE_DEPT_CD'
      
        '  and A.MANA_DEPT_CD = isnull(RTRIM(:MANA_DEPT_CD), A.MANA_DEPT_' +
        'CD)'
      '  and A.ASSET_CLS    = :ASSET_CLS'
      '  and A.MTR_CD       = :MTR_CD'
      '  and A.MTR_SUBCD    = :MTR_SUBCD'
      '  and A.DTE          = (select max(AA.DTE)'
      #9#9'        from GEUSDLDT AA'
      #9#9'        where AA.USE_DEPT_CD  = A.USE_DEPT_CD'
      #9#9'          and AA.MANA_DEPT_CD = A.MANA_DEPT_CD'
      #9#9'          and AA.ASSET_CLS    = A.ASSET_CLS'
      #9#9'          and AA.MTR_CD       = A.MTR_CD'
      #9#9'          and AA.MTR_SUBCD    = A.MTR_SUBCD'
      #9#9'          and AA.DTE          < :DTE)')
    Left = 492
    Top = 217
  end
  object CDSet8: TADOQuery
    Connection = DM0.ADOConnection1
    LockType = ltBatchOptimistic
    AfterOpen = CDSet8AfterOpen
    Parameters = <
      item
        Name = 'I_DEPT_CD'
        Size = -1
        Value = Null
      end
      item
        Name = 'I_ASSET_CLS'
        Size = -1
        Value = Null
      end
      item
        Name = 'I_MTR_CD'
        Size = -1
        Value = Null
      end
      item
        Name = 'I_MTR_SUBCD'
        Size = -1
        Value = Null
      end
      item
        Name = 'I_DTE_F'
        Size = -1
        Value = Null
      end
      item
        Name = 'I_DTE_T'
        Size = -1
        Value = Null
      end
      item
        Name = 'II_DEPT_CD'
        Size = -1
        Value = Null
      end
      item
        Name = 'II_ASSET_CLS'
        Size = -1
        Value = Null
      end
      item
        Name = 'II_MTR_CD'
        Size = -1
        Value = Null
      end
      item
        Name = 'II_MTR_SUBCD'
        Size = -1
        Value = Null
      end
      item
        Name = 'II_DTE_F'
        Size = -1
        Value = Null
      end
      item
        Name = 'II_DTE_T'
        Size = -1
        Value = Null
      end>
    SQL.Strings = (
      'select'
      '     aa.Dte,'
      '     substring(aa.Dte, 1, 7) mon,'
      '     aa.Num,'
      '     aa.Dept,'
      '     aa.inQty,'
      '     aa.outQty,'
      '     bb.DEPT_NM,'
      '     CurrQty                  CurrQty'
      'from'
      '  (select'
      '     A.PUTIN_DTE                                        Dte,'
      
        '     A.PUTIN_CLS||'#39'-'#39'||A.DEPT_CD||'#39'-'#39'||A.YR||'#39'-'#39'||convert(char, ' +
        'A.SEQ) Num,'
      '     A.SEND_DEPT_CD                                     Dept,'
      '     B.QTY                                              inQty,'
      '     0                                                  outQty,'
      '     E.B_M_STCK_QTY                                     CurrQty'
      '   from GEUSDICT A, GEUSDIDT B, GEUSDLDT E'
      '   where B.DEPT_CD   = :I_DEPT_CD'
      '     and B.ASSET_CLS = :I_ASSET_CLS'
      '     and B.MTR_CD    = :I_MTR_CD'
      '     and B.MTR_SUBCD = :I_MTR_SUBCD'
      '     and A.PUTIN_DTE between :I_DTE_F and :I_DTE_T'
      '     and A.PUTIN_CLS = B.PUTIN_CLS'
      '     and A.PUTIN_CLS <> '#39'S'#39
      '     and A.DEPT_CD   = B.DEPT_CD'
      '     and A.YR        = B.YR'
      '     and A.SEQ       = B.SEQ'
      '     AND A.PUTIN_DTE = E.DTE'
      '     AND A.DEPT_CD = E.USE_DEPT_CD -- 2009.4.28 ADD'
      '     AND B.MTR_CD = E.MTR_CD'
      '     AND B.MTR_SUBCD = E.MTR_SUBCD'
      '     AND B.ASSET_CLS = E.ASSET_CLS'
      '   union all'
      '   select'
      '     C.TOUT_DTE                                        Dte,'
      
        '     C.TOUT_CLS||'#39'-'#39'||C.DEPT_CD||'#39'-'#39'||C.YR||'#39'-'#39'||convert(char, C' +
        '.SEQ) Num,'
      '     C.RECE_DEPT_CD                                    Dept,'
      '     0                                                 inQty,'
      
        '     D.QTY * (CASE WHEN C.TOUT_CLS = '#39'C'#39' THEN -1 ELSE 1 END) out' +
        'Qty,'
      '     E.B_M_STCK_QTY                                    CurrQty'
      '   from GEUSDOCT C, GEUSDODT D, GEUSDLDT E'
      '   where D.DEPT_CD   = :II_DEPT_CD'
      '     and D.ASSET_CLS = :II_ASSET_CLS'
      '     and D.MTR_CD    = :II_MTR_CD'
      '     and D.MTR_SUBCD = :II_MTR_SUBCD'
      '     and C.TOUT_DTE between :II_DTE_F and :II_DTE_T'
      '     and C.TOUT_CLS <> '#39'S'#39
      '     and C.TOUT_CLS  = D.TOUT_CLS'
      '     and C.DEPT_CD   = D.DEPT_CD'
      '     and C.YR        = D.YR'
      '     and C.SEQ       = D.SEQ'
      '     AND C.TOUT_DTE = E.DTE'
      '     AND C.DEPT_CD = E.USE_DEPT_CD -- 2009.4.28 ADD     '
      '     AND D.MTR_CD = E.MTR_CD'
      '     AND D.MTR_SUBCD = E.MTR_SUBCD'
      '     AND D.ASSET_CLS = E.ASSET_CLS'
      '     ) aa,'
      '  CCDEPART bb'
      'where bb.DEPT_CD =* aa.Dept'
      'order by aa.Dte'
      '')
    Left = 154
    Top = 327
  end
  object ADOQuery1: TADOQuery
    LockType = ltBatchOptimistic
    Parameters = <>
    Left = 492
    Top = 312
  end
  object CDS_QR: TADOQuery
    Connection = DM0.ADOConnection1
    LockType = ltBatchOptimistic
    Parameters = <>
    Left = 484
    Top = 350
  end
end
