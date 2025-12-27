object GG1170S0: TGG1170S0
  Left = 262
  Top = 109
  Width = 552
  Height = 392
  Caption = 'GG1170S0-수리상세내역조회'
  Color = clBtnFace
  Font.Charset = HANGEUL_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = '굴림'
  Font.Style = []
  FormStyle = fsMDIChild
  OldCreateOrder = False
  Position = poScreenCenter
  Scaled = False
  Visible = True
  OnClose = FormClose
  PixelsPerInch = 96
  TextHeight = 13
  object Label1: TLabel
    Left = 38
    Top = 20
    Width = 65
    Height = 15
    Caption = '의뢰내용'
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clNavy
    Font.Height = -15
    Font.Name = '굴림'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Label2: TLabel
    Left = 38
    Top = 75
    Width = 65
    Height = 15
    Caption = '작업내용'
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clNavy
    Font.Height = -15
    Font.Name = '굴림'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Label3: TLabel
    Left = 306
    Top = 174
    Width = 52
    Height = 13
    Caption = '작업형태'
  end
  object Label4: TLabel
    Left = 306
    Top = 206
    Width = 52
    Height = 13
    Caption = '외주수리'
  end
  object Label5: TLabel
    Left = 306
    Top = 237
    Width = 52
    Height = 13
    Caption = '내부비용'
  end
  object Label6: TLabel
    Left = 306
    Top = 269
    Width = 52
    Height = 13
    Caption = '외부비용'
  end
  object Label10: TLabel
    Left = 420
    Top = 206
    Width = 13
    Height = 13
    Caption = '명'
  end
  object Label11: TLabel
    Left = 497
    Top = 206
    Width = 26
    Height = 13
    Caption = '시간'
  end
  object Label12: TLabel
    Left = 497
    Top = 237
    Width = 13
    Height = 13
    Caption = '원'
  end
  object Label13: TLabel
    Left = 497
    Top = 269
    Width = 13
    Height = 13
    Caption = '원'
  end
  object Panel1: TPanel
    Left = 0
    Top = 317
    Width = 544
    Height = 48
    Align = alBottom
    BevelInner = bvLowered
    TabOrder = 0
    object bbt_Exit: TBitBtn
      Left = 222
      Top = 6
      Width = 89
      Height = 37
      Caption = '종료(&X)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = '굴림'
      Font.Style = []
      ParentFont = False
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
      NumGlyphs = 2
      Spacing = 7
    end
  end
  object GroupBox1: TGroupBox
    Left = 17
    Top = 148
    Width = 249
    Height = 151
    Caption = '수리작업자'
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clNavy
    Font.Height = -15
    Font.Name = '굴림'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 1
    object Label7: TLabel
      Left = 12
      Top = 25
      Width = 52
      Height = 13
      Alignment = taCenter
      Caption = '사원번호'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clFuchsia
      Font.Height = -13
      Font.Name = '굴림'
      Font.Style = []
      ParentFont = False
    end
    object Label8: TLabel
      Left = 106
      Top = 25
      Width = 47
      Height = 13
      Alignment = taCenter
      Caption = '수 리 자'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clFuchsia
      Font.Height = -13
      Font.Name = '굴림'
      Font.Style = []
      ParentFont = False
    end
    object Label9: TLabel
      Left = 196
      Top = 25
      Width = 23
      Height = 13
      Alignment = taCenter
      Caption = '(분)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clFuchsia
      Font.Height = -13
      Font.Name = '굴림'
      Font.Style = []
      ParentFont = False
    end
    object StaticText1: TStaticText
      Left = 98
      Top = 50
      Width = 69
      Height = 20
      Alignment = taCenter
      AutoSize = False
      BorderStyle = sbsSunken
      Color = 14342874
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = '굴림'
      Font.Style = []
      ParentColor = False
      ParentFont = False
      TabOrder = 6
    end
    object StaticText2: TStaticText
      Left = 98
      Top = 82
      Width = 69
      Height = 20
      Alignment = taCenter
      AutoSize = False
      BorderStyle = sbsSunken
      Color = 14342874
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = '굴림'
      Font.Style = []
      ParentColor = False
      ParentFont = False
      TabOrder = 7
    end
    object StaticText3: TStaticText
      Left = 98
      Top = 114
      Width = 69
      Height = 20
      Alignment = taCenter
      AutoSize = False
      BorderStyle = sbsSunken
      Color = 14342874
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = '굴림'
      Font.Style = []
      ParentColor = False
      ParentFont = False
      TabOrder = 8
    end
    object Edit1: TEdit
      Left = 15
      Top = 50
      Width = 53
      Height = 21
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = '굴림'
      Font.Style = []
      ImeName = '한국어(한글)'
      ParentFont = False
      TabOrder = 0
    end
    object Edit2: TEdit
      Left = 15
      Top = 82
      Width = 53
      Height = 21
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = '굴림'
      Font.Style = []
      ImeName = '한국어(한글)'
      ParentFont = False
      TabOrder = 1
    end
    object Edit3: TEdit
      Left = 15
      Top = 114
      Width = 53
      Height = 21
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = '굴림'
      Font.Style = []
      ImeName = '한국어(한글)'
      ParentFont = False
      TabOrder = 2
    end
    object Edit6: TEdit
      Left = 191
      Top = 50
      Width = 42
      Height = 21
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = '굴림'
      Font.Style = []
      ImeName = '한국어(한글)'
      ParentFont = False
      TabOrder = 3
    end
    object Edit7: TEdit
      Left = 191
      Top = 82
      Width = 42
      Height = 21
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = '굴림'
      Font.Style = []
      ImeName = '한국어(한글)'
      ParentFont = False
      TabOrder = 4
    end
    object Edit8: TEdit
      Left = 191
      Top = 114
      Width = 42
      Height = 21
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = '굴림'
      Font.Style = []
      ImeName = '한국어(한글)'
      ParentFont = False
      TabOrder = 5
    end
  end
  object StaticText6: TStaticText
    Left = 371
    Top = 170
    Width = 150
    Height = 20
    Alignment = taCenter
    AutoSize = False
    BorderStyle = sbsSunken
    Color = 14342874
    ParentColor = False
    TabOrder = 2
  end
  object StaticText7: TStaticText
    Left = 371
    Top = 202
    Width = 42
    Height = 20
    Alignment = taCenter
    AutoSize = False
    BorderStyle = sbsSunken
    Color = 14342874
    ParentColor = False
    TabOrder = 3
  end
  object StaticText9: TStaticText
    Left = 371
    Top = 233
    Width = 118
    Height = 20
    Alignment = taCenter
    AutoSize = False
    BorderStyle = sbsSunken
    Color = 14342874
    ParentColor = False
    TabOrder = 4
  end
  object StaticText10: TStaticText
    Left = 371
    Top = 265
    Width = 118
    Height = 20
    Alignment = taCenter
    AutoSize = False
    BorderStyle = sbsSunken
    Color = 14342874
    ParentColor = False
    TabOrder = 5
  end
  object StaticText8: TStaticText
    Left = 449
    Top = 202
    Width = 40
    Height = 20
    Alignment = taCenter
    AutoSize = False
    BorderStyle = sbsSunken
    Color = 14342874
    ParentColor = False
    TabOrder = 6
  end
  object DBMemo1: TDBMemo
    Left = 116
    Top = 16
    Width = 325
    Height = 45
    Color = 12451839
    ImeName = '한국어(한글)'
    ScrollBars = ssVertical
    TabOrder = 7
  end
  object DBMemo2: TDBMemo
    Left = 116
    Top = 73
    Width = 325
    Height = 64
    Color = 12451839
    ImeName = '한국어(한글)'
    ScrollBars = ssVertical
    TabOrder = 8
  end
end
