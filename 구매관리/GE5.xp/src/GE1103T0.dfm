object GE1103S0: TGE1103S0
  Left = 307
  Top = 140
  BorderStyle = bsSingle
  Caption = #52397#44396#45236#50669' '#51312#54924'/ '#52636#47141' (GE1103S0)'
  ClientHeight = 547
  ClientWidth = 943
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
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
  OnDestroy = FormDestroy
  OnKeyDown = FormKeyDown
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Splitter1: TSplitter
    Left = 273
    Top = 88
    Height = 403
    Beveled = True
    Color = clBlue
    ParentColor = False
  end
  object Panel1: TPanel
    Left = 0
    Top = 491
    Width = 943
    Height = 56
    Align = alBottom
    TabOrder = 0
    object BitBtn9: TBitBtn
      Left = 839
      Top = 13
      Width = 90
      Height = 30
      Hint = #51333#47308
      Caption = #51333#47308'(&X)'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 2
      OnClick = BitBtn9Click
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
    object Bbt_Print: TBitBtn
      Left = 224
      Top = 13
      Width = 90
      Height = 30
      Caption = #52636#47141'(&P)'
      TabOrder = 0
      OnClick = Bbt_PreviewClick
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
    object Bbt_Preview: TBitBtn
      Left = 315
      Top = 13
      Width = 90
      Height = 30
      Caption = #48120#47532#48372#44592
      TabOrder = 1
      OnClick = Bbt_PreviewClick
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
    object RGp_as: TRadioGroup
      Left = 12
      Top = 8
      Width = 185
      Height = 35
      Columns = 2
      ItemIndex = 0
      Items.Strings = (
        #45800#51068#52636#47141
        #51204#52404#52636#47141)
      TabOrder = 3
    end
    object Bbt_Excel: TBitBtn
      Left = 406
      Top = 13
      Width = 90
      Height = 30
      Caption = #50641#49472
      TabOrder = 4
      OnClick = Bbt_PreviewClick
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
  object Panel2: TPanel
    Left = 0
    Top = 0
    Width = 943
    Height = 88
    Align = alTop
    BevelInner = bvLowered
    Caption = #12620' 0'
    TabOrder = 1
    object Label2: TLabel
      Left = 140
      Top = 21
      Width = 68
      Height = 13
      Caption = #52397#44396#48512#49436' '
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object gbox_RqPrd: TGroupBox
      Left = 126
      Top = 37
      Width = 401
      Height = 41
      TabOrder = 2
      object Label4: TLabel
        Left = 34
        Top = 16
        Width = 60
        Height = 13
        Caption = #52397#44396#44592#44036
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlue
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label5: TLabel
        Left = 212
        Top = 17
        Width = 7
        Height = 13
        Caption = '~'
      end
      object DTP_F: TDateTimePicker
        Left = 109
        Top = 12
        Width = 97
        Height = 21
        Date = 36193.428685763880000000
        Time = 36193.428685763880000000
        ImeName = #54620#44397#50612'('#54620#44544')'
        TabOrder = 0
      end
      object DTP_T: TDateTimePicker
        Left = 226
        Top = 12
        Width = 95
        Height = 21
        Date = 36193.428685763880000000
        Time = 36193.428685763880000000
        ImeName = #54620#44397#50612'('#54620#44544')'
        TabOrder = 1
      end
    end
    object gbox_Rqno: TGroupBox
      Left = 126
      Top = 37
      Width = 400
      Height = 41
      TabOrder = 3
      Visible = False
      object Label7: TLabel
        Left = 15
        Top = 17
        Width = 60
        Height = 13
        Caption = #52397#44396#48264#54840
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlue
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label10: TLabel
        Left = 185
        Top = 14
        Width = 9
        Height = 16
        Caption = '-'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label12: TLabel
        Left = 119
        Top = 15
        Width = 9
        Height = 16
        Caption = '-'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label13: TLabel
        Left = 248
        Top = 15
        Width = 9
        Height = 16
        Caption = '-'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label14: TLabel
        Left = 316
        Top = 16
        Width = 9
        Height = 16
        Caption = '~'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
      end
      object cbDMD_CLS: TComboBox
        Left = 82
        Top = 13
        Width = 35
        Height = 21
        BevelInner = bvSpace
        BevelKind = bkFlat
        Style = csDropDownList
        Ctl3D = False
        ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
        ItemHeight = 13
        ItemIndex = 0
        ParentCtl3D = False
        TabOrder = 0
        Text = 'E'
        Items.Strings = (
          'E'
          'C')
      end
      object stc_dept: TStaticText
        Left = 132
        Top = 13
        Width = 49
        Height = 21
        AutoSize = False
        BorderStyle = sbsSingle
        Color = clInfoBk
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentColor = False
        ParentFont = False
        TabOrder = 1
      end
      object stc_sys: TEdit
        Left = 198
        Top = 12
        Width = 49
        Height = 22
        AutoSize = False
        Color = clInfoBk
        Ctl3D = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ImeName = #54620#44397#50612'('#54620#44544')'
        MaxLength = 4
        ParentCtl3D = False
        ParentFont = False
        TabOrder = 2
      end
      object Edit_seq_f: TEdit
        Left = 262
        Top = 13
        Width = 49
        Height = 21
        ImeName = #54620#44397#50612'('#54620#44544')'
        MaxLength = 5
        TabOrder = 3
      end
      object Edit_seq_t: TEdit
        Left = 330
        Top = 13
        Width = 49
        Height = 21
        ImeName = #54620#44397#50612'('#54620#44544')'
        MaxLength = 5
        TabOrder = 4
      end
    end
    object RGp_work: TRadioGroup
      Left = 18
      Top = 15
      Width = 89
      Height = 64
      Caption = #51089#50629#49440#53469
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ItemIndex = 0
      Items.Strings = (
        #44592#44036' '#48324
        #48264#54840' '#48324)
      ParentFont = False
      TabOrder = 0
      OnClick = RGp_workClick
    end
    object Bbt_Query: TBitBtn
      Left = 841
      Top = 45
      Width = 90
      Height = 30
      Caption = #51312#54924'(&F)'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clRed
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 4
      OnClick = Bbt_QueryClick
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
    object StaticText1: TStaticText
      Left = 300
      Top = 17
      Width = 177
      Height = 21
      AutoSize = False
      BorderStyle = sbsSingle
      Color = clInfoBk
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      TabOrder = 5
    end
    object ed_dept: TEdit
      Left = 208
      Top = 17
      Width = 89
      Height = 21
      Color = clInfoBk
      Ctl3D = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -15
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 5
      ParentCtl3D = False
      ParentFont = False
      TabOrder = 1
      OnChange = ed_deptChange
      OnExit = ed_deptExit
      OnKeyDown = ed_deptKeyDown
    end
  end
  object n: TDBGrid
    Left = 0
    Top = 88
    Width = 273
    Height = 403
    Align = alLeft
    DataSource = DS_Cd
    FixedColor = 11184727
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = #44404#47548#52404
    Font.Style = []
    ImeName = #54620#44397#50612'('#54620#44544')'
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
    ParentFont = False
    TabOrder = 2
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWhite
    TitleFont.Height = -13
    TitleFont.Name = #44404#47548#52404
    TitleFont.Style = []
    Columns = <
      item
        Color = clInfoBk
        Expanded = False
        FieldName = 'DMD_DTE'
        Title.Alignment = taCenter
        Title.Caption = #52397#44396#51068#51088
        Width = 77
        Visible = True
      end
      item
        Color = clInfoBk
        Expanded = False
        FieldName = 'DMD_NUM'
        Title.Alignment = taCenter
        Title.Caption = #52397#44396#48264#54840
        Width = 123
        Visible = True
      end
      item
        Color = clInfoBk
        Expanded = False
        FieldName = 'MTR_CNT'
        Title.Alignment = taCenter
        Title.Caption = #44148#49688
        Width = 38
        Visible = True
      end>
  end
  object DBGrid1: TDBGrid
    Left = 276
    Top = 88
    Width = 667
    Height = 403
    Align = alClient
    DataSource = DS_Prd
    FixedColor = 11184727
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = #44404#47548#52404
    Font.Style = []
    ImeName = #54620#44397#50612'('#54620#44544')'
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit]
    ParentFont = False
    TabOrder = 3
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWhite
    TitleFont.Height = -13
    TitleFont.Name = #44404#47548#52404
    TitleFont.Style = []
    Columns = <
      item
        Color = clInfoBk
        Expanded = False
        FieldName = 'MTR_CD'
        Title.Alignment = taCenter
        Width = 62
        Visible = True
      end
      item
        Color = clInfoBk
        Expanded = False
        FieldName = 'MTR_SUBCD'
        Title.Alignment = taCenter
        Width = 26
        Visible = True
      end
      item
        Color = clInfoBk
        Expanded = False
        FieldName = 'MTR_NM_KOR'
        Title.Alignment = taCenter
        Width = 226
        Visible = True
      end
      item
        Color = clInfoBk
        Expanded = False
        FieldName = 'SZ'
        Title.Alignment = taCenter
        Width = 116
        Visible = True
      end
      item
        Alignment = taCenter
        Color = clInfoBk
        Expanded = False
        FieldName = 'UNT'
        Title.Alignment = taCenter
        Width = 36
        Visible = True
      end
      item
        Color = clInfoBk
        Expanded = False
        FieldName = 'DMD_QTY'
        Title.Alignment = taCenter
        Width = 83
        Visible = True
      end
      item
        Color = clInfoBk
        Expanded = False
        FieldName = 'TOUT_ACCU_QTY'
        Title.Alignment = taCenter
        Width = 80
        Visible = True
      end>
  end
  object DS_Prd: TDataSource
    DataSet = CDSet_Prd
    Left = 400
    Top = 148
  end
  object DS_Cd: TDataSource
    DataSet = CDSet_Cd
    OnDataChange = DS_CdDataChange
    Left = 132
    Top = 144
  end
  object CDSet_Cd: TADOQuery
    Connection = DM0.ADOConnection1
    LockType = ltReadOnly
    Parameters = <>
    Left = 80
    Top = 224
  end
  object CDSet_Prd: TADOQuery
    Connection = DM0.ADOConnection1
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    AfterOpen = CDSet_Prd_backupAfterOpen
    Parameters = <>
    SQL.Strings = (
      '               SELECT   A.DMD_CLS           DMD_CLS,'
      '                        A.DEPT_CD           DEPT_CD,'
      '                        A.ASSET_CLS         ASSET_CLS,'
      '                        A.YR                YR,'
      '                        A.SEQ               SEQ,'
      '                        A.MTR_CD            MTR_CD,'
      '                        A.MTR_SUBCD         MTR_SUBCD,'
      '                        B.MTR_NM_KOR        MTR_NM_KOR,'
      '                        B.SZ                SZ,'
      '                        B.UNT               UNT,'
      '                       A.DMD_QTY           DMD_QTY,'
      '                        A.TOUT_ACCU_QTY     TOUT_ACCU_QTY'
      '                 FROM GEREQDET A, GEMTCDIT B'
      '                WHERE A.ASSET_CLS    = B.ASSET_CLS'
      '                  AND A.MTR_CD       = B.MTR_CD'
      '                  AND A.MTR_SUBCD    = B.MTR_SUBCD'
      '                  AND A.DMD_CLS      = '#39'E'#39
      '                  AND A.DEPT_CD      = '#39'14AA'#39
      '                  AND A.YR           = '#39'2005'#39
      '                  AND A.SEQ          > 1')
    Left = 344
    Top = 216
    object CDSet_PrdDMD_CLS: TStringField
      DisplayLabel = #44396#48516
      FieldName = 'DMD_CLS'
      Size = 1
    end
    object CDSet_PrdDEPT_CD: TStringField
      DisplayLabel = #52397#44396#48512#49436
      FieldName = 'DEPT_CD'
      Size = 5
    end
    object CDSet_PrdASSET_CLS: TStringField
      DisplayLabel = #51088#49328#44396#48516
      FieldName = 'ASSET_CLS'
      Size = 1
    end
    object CDSet_PrdYR: TStringField
      DisplayLabel = #50672#46020
      FieldName = 'YR'
      Size = 4
    end
    object CDSet_PrdSEQ: TIntegerField
      DisplayLabel = #49692#48264
      FieldName = 'SEQ'
    end
    object CDSet_PrdMTR_CD: TStringField
      DisplayLabel = #47932#54408#48264#54840
      FieldName = 'MTR_CD'
      Size = 7
    end
    object CDSet_PrdMTR_SUBCD: TStringField
      DisplayLabel = 'SUBCD'
      FieldName = 'MTR_SUBCD'
      Size = 2
    end
    object CDSet_PrdMTR_NM_KOR: TStringField
      DisplayLabel = #47932#54408#47749
      FieldName = 'MTR_NM_KOR'
      Size = 50
    end
    object CDSet_PrdSZ: TStringField
      DisplayLabel = #44508#44201
      FieldName = 'SZ'
      Size = 40
    end
    object CDSet_PrdUNT: TStringField
      DisplayLabel = #45800#50948
      FieldName = 'UNT'
      Size = 4
    end
    object CDSet_PrdDMD_QTY: TBCDField
      DisplayLabel = #52397#44396#47049
      FieldName = 'DMD_QTY'
      Precision = 12
      Size = 2
    end
    object CDSet_PrdTOUT_ACCU_QTY: TBCDField
      DisplayLabel = #48520#52636#47049
      FieldName = 'TOUT_ACCU_QTY'
      Precision = 12
      Size = 2
    end
  end
end
