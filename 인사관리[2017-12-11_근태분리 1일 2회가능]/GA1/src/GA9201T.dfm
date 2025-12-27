object GA9201S: TGA9201S
  Left = 103
  Top = 192
  BorderStyle = bsDialog
  Caption = 'GA9201S_근무자 선택'
  ClientHeight = 374
  ClientWidth = 678
  Color = clBtnFace
  Font.Charset = HANGEUL_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = '굴림체'
  Font.Style = []
  FormStyle = fsStayOnTop
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object Label1: TLabel
    Left = 14
    Top = 12
    Width = 205
    Height = 13
    Caption = '응급실근무자를 선택하세요 !'
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clNavy
    Font.Height = -13
    Font.Name = '굴림체'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Label2: TLabel
    Left = 234
    Top = 8
    Width = 91
    Height = 13
    Caption = '일괄입력날짜'
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clNavy
    Font.Height = -13
    Font.Name = '굴림체'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object CheckListBox1: TCheckListBox
    Left = 16
    Top = 38
    Width = 215
    Height = 225
    ImeName = '한국어(한글)'
    ItemHeight = 13
    TabOrder = 0
  end
  object BitBtn1: TBitBtn
    Left = 28
    Top = 300
    Width = 75
    Height = 25
    Caption = '확인'
    TabOrder = 1
  end
  object BitBtn2: TBitBtn
    Left = 114
    Top = 300
    Width = 75
    Height = 25
    Caption = '취소'
    TabOrder = 2
  end
  object bbt_delete: TBitBtn
    Left = 58
    Top = 330
    Width = 75
    Height = 25
    Caption = '삭제(&D)'
    TabOrder = 3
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
  object CheckListBox2: TCheckListBox
    Left = 258
    Top = 78
    Width = 246
    Height = 21
    Columns = 7
    ImeName = '한국어(한글)'
    ItemHeight = 13
    Items.Strings = (
      '1'
      '2'
      '3'
      '4'
      '5'
      '6')
    TabOrder = 4
  end
end
