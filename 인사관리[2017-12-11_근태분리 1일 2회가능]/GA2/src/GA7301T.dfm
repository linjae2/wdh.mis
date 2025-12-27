object GA7301S: TGA7301S
  Left = 453
  Top = 256
  Width = 563
  Height = 287
  Caption = 'GA7301S 근무평가표인쇄'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object GroupBox2: TGroupBox
    Left = 7
    Top = 16
    Width = 538
    Height = 225
    Caption = '[근무평가표인쇄]'
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = '굴림'
    Font.Style = []
    ParentFont = False
    TabOrder = 0
    object Label1: TLabel
      Left = 16
      Top = 24
      Width = 30
      Height = 13
      Caption = '수신:'
    end
    object Label3: TLabel
      Left = 16
      Top = 56
      Width = 82
      Height = 13
      Caption = '기타특이사항:'
    end
    object Label4: TLabel
      Left = 248
      Top = 24
      Width = 30
      Height = 13
      Caption = '비고:'
    end
    object bbt_print2: TBitBtn
      Left = 392
      Top = 188
      Width = 129
      Height = 25
      Caption = '평가표 인쇄(&P)'
      TabOrder = 0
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
    object ed_org: TEdit
      Left = 69
      Top = 20
      Width = 140
      Height = 21
      ImeMode = imSHanguel
      ImeName = '한국어(한글)'
      TabOrder = 1
    end
    object Memo1: TMemo
      Left = 17
      Top = 80
      Width = 504
      Height = 89
      ImeMode = imSHanguel
      ImeName = '한국어(한글)'
      Lines.Strings = (
        'Memo1')
      TabOrder = 2
    end
    object ed_05: TEdit
      Left = 301
      Top = 20
      Width = 148
      Height = 21
      ImeMode = imSHanguel
      ImeName = '한국어(한글)'
      TabOrder = 3
    end
  end
end
