object GA9500S: TGA9500S
  Left = 247
  Top = 132
  ActiveControl = dbed_ID
  BorderStyle = bsSingle
  Caption = 'GA9500S_민방위관리'
  ClientHeight = 495
  ClientWidth = 623
  Color = clBtnFace
  Font.Charset = HANGEUL_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = '굴림체'
  Font.Style = []
  FormStyle = fsMDIChild
  OldCreateOrder = True
  Position = poScreenCenter
  Visible = True
  OnClose = FormClose
  OnCreate = FormCreate
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 623
    Height = 44
    Align = alTop
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = '굴림체'
    Font.Style = []
    ParentFont = False
    TabOrder = 0
    object bbt_close: TBitBtn
      Left = 338
      Top = 10
      Width = 100
      Height = 25
      Caption = '종료(&X)'
      TabOrder = 3
      OnClick = bbt_closeClick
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
    object bbt_save: TBitBtn
      Left = 227
      Top = 10
      Width = 100
      Height = 25
      Caption = '저장(&S)'
      TabOrder = 2
      OnClick = bbt_saveClick
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000130B0000130B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333330070
        7700333333337777777733333333008088003333333377F73377333333330088
        88003333333377FFFF7733333333000000003FFFFFFF77777777000000000000
        000077777777777777770FFFFFFF0FFFFFF07F3333337F3333370FFFFFFF0FFF
        FFF07F3FF3FF7FFFFFF70F00F0080CCC9CC07F773773777777770FFFFFFFF039
        99337F3FFFF3F7F777F30F0000F0F09999937F7777373777777F0FFFFFFFF999
        99997F3FF3FFF77777770F00F000003999337F773777773777F30FFFF0FF0339
        99337F3FF7F3733777F30F08F0F0337999337F7737F73F7777330FFFF0039999
        93337FFFF7737777733300000033333333337777773333333333}
      NumGlyphs = 2
    end
    object BitBtn1: TBitBtn
      Left = 514
      Top = 9
      Width = 86
      Height = 24
      Caption = '직원조회'
      TabOrder = 4
      Visible = False
      OnClick = BitBtn1Click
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
    object bbt_find: TBitBtn
      Left = 15
      Top = 10
      Width = 100
      Height = 25
      Caption = '조회(&F)'
      TabOrder = 0
      OnClick = bbt_findClick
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
    object bbt_delete: TBitBtn
      Left = 126
      Top = 10
      Width = 100
      Height = 25
      Caption = 'CLEAR(&C)'
      TabOrder = 1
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
  end
  object Panel2: TPanel
    Left = 0
    Top = 44
    Width = 623
    Height = 451
    Align = alClient
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = '굴림체'
    Font.Style = []
    ParentFont = False
    TabOrder = 1
    object Bevel2: TBevel
      Left = 16
      Top = 21
      Width = 593
      Height = 222
      Shape = bsFrame
    end
    object Bevel1: TBevel
      Left = 16
      Top = 267
      Width = 593
      Height = 170
      Shape = bsFrame
    end
    object Label1: TLabel
      Left = 38
      Top = 333
      Width = 76
      Height = 13
      Caption = '편성제대명'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = '굴림체'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label6: TLabel
      Left = 251
      Top = 376
      Width = 61
      Height = 13
      Caption = '전입일자'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = '굴림체'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label2: TLabel
      Left = 38
      Top = 292
      Width = 46
      Height = 13
      Caption = '행정동'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = '굴림체'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label3: TLabel
      Left = 38
      Top = 376
      Width = 91
      Height = 13
      Caption = '신규편성일자'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = '굴림체'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label8: TLabel
      Left = 434
      Top = 376
      Width = 61
      Height = 13
      Caption = '전출일자'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = '굴림체'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label57: TLabel
      Left = 284
      Top = 333
      Width = 76
      Height = 13
      Caption = '병과주특기'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = '굴림체'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label4: TLabel
      Left = 375
      Top = 83
      Width = 61
      Height = 13
      Caption = '연차구분'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = '굴림체'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label85: TLabel
      Left = 38
      Top = 43
      Width = 61
      Height = 13
      Caption = '개인번호'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = '굴림체'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label81: TLabel
      Left = 210
      Top = 43
      Width = 47
      Height = 13
      Caption = '성  명'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = '굴림체'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label84: TLabel
      Left = 375
      Top = 43
      Width = 91
      Height = 13
      Caption = '주민등록번호'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = '굴림체'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label16: TLabel
      Left = 38
      Top = 83
      Width = 61
      Height = 13
      Caption = '소속부서'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = '굴림체'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label39: TLabel
      Left = 38
      Top = 147
      Width = 61
      Height = 13
      Caption = '현주소지'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = '굴림체'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label38: TLabel
      Left = 357
      Top = 182
      Width = 61
      Height = 13
      Caption = '전화번호'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = '굴림체'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label40: TLabel
      Left = 38
      Top = 115
      Width = 61
      Height = 13
      Caption = '우편번호'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = '굴림체'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label41: TLabel
      Left = 38
      Top = 213
      Width = 76
      Height = 13
      Caption = '호출기번호'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = '굴림체'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label42: TLabel
      Left = 357
      Top = 213
      Width = 76
      Height = 13
      Caption = '휴대폰번호'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = '굴림체'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label7: TLabel
      Left = 38
      Top = 180
      Width = 91
      Height = 13
      Caption = '원내전화번호'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = '굴림체'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label5: TLabel
      Left = 568
      Top = 333
      Width = 31
      Height = 13
      Caption = '년차'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = '굴림체'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object DTP3: TDateTimePicker
      Left = 501
      Top = 372
      Width = 99
      Height = 21
      CalAlignment = dtaLeft
      Date = 36420.000000000000000000
      Time = 36420.000000000000000000
      DateFormat = dfShort
      DateMode = dmComboBox
      ImeName = '한국어(한글)'
      Kind = dtkDate
      ParseInput = False
      TabOrder = 26
      OnCloseUp = DTP3CloseUp
      OnEnter = DTP3Enter
    end
    object DTP2: TDateTimePicker
      Left = 317
      Top = 372
      Width = 99
      Height = 21
      CalAlignment = dtaLeft
      Date = 36420.000000000000000000
      Time = 36420.000000000000000000
      DateFormat = dfShort
      DateMode = dmComboBox
      ImeName = '한국어(한글)'
      Kind = dtkDate
      ParseInput = False
      TabOrder = 25
      OnCloseUp = DTP2CloseUp
      OnEnter = DTP2Enter
    end
    object DTP1: TDateTimePicker
      Left = 133
      Top = 372
      Width = 99
      Height = 21
      CalAlignment = dtaLeft
      Date = 36420.000000000000000000
      Time = 36420.000000000000000000
      DateFormat = dfShort
      DateMode = dmComboBox
      ImeName = '한국어(한글)'
      Kind = dtkDate
      ParseInput = False
      TabOrder = 24
      OnCloseUp = DTP1CloseUp
      OnEnter = DTP1Enter
    end
    object DBCheckBox1: TDBCheckBox
      Left = 46
      Top = 410
      Width = 73
      Height = 17
      AllowGrayed = True
      Caption = '지원자'
      DataField = 'MIN_APP_YN'
      DataSource = DS2
      TabOrder = 8
      ValueChecked = '1'
      ValueUnchecked = 'False'
    end
    object DBCheckBox2: TDBCheckBox
      Left = 133
      Top = 410
      Width = 97
      Height = 17
      AllowGrayed = True
      Caption = '화생방요원'
      DataField = 'MIN_CHEM_YN'
      DataSource = DS2
      TabOrder = 9
      ValueChecked = '1'
      ValueUnchecked = 'False'
    end
    object DBLCBoxLu_MIL_OJT_CD: TDBLookupComboBox
      Left = 362
      Top = 329
      Width = 150
      Height = 21
      DataField = 'MIL_OJT_CD'
      DataSource = DS2
      ImeName = '한국어(한글)'
      KeyField = 'CCD'
      ListField = 'CODNAME'
      ListSource = GADMCOS.DS014
      TabOrder = 4
    end
    object DBLookupComboBox2: TDBLookupComboBox
      Left = 133
      Top = 329
      Width = 138
      Height = 21
      DataField = 'Lu_MIN_UNIT_CD'
      DataSource = DS2
      ImeName = '한국어(한글)'
      KeyField = 'CCD'
      ListField = 'CODNAME'
      ListSource = GADMCOS.DS036
      TabOrder = 3
    end
    object dbed_MIN_NEW_DTE: TDBEdit
      Left = 133
      Top = 372
      Width = 81
      Height = 21
      DataField = 'MIN_NEW_DTE'
      DataSource = DS2
      ImeName = '한국어(한글)'
      TabOrder = 5
    end
    object dbed_MIN_IN_DTE: TDBEdit
      Left = 317
      Top = 372
      Width = 81
      Height = 21
      DataField = 'MIN_IN_DTE'
      DataSource = DS2
      ImeName = '한국어(한글)'
      TabOrder = 6
    end
    object dbed_MIN_OUT_DTE: TDBEdit
      Left = 501
      Top = 372
      Width = 81
      Height = 21
      DataField = 'MIN_OUT_DTE'
      DataSource = DS2
      ImeName = '한국어(한글)'
      TabOrder = 7
    end
    object ed_dong: TEdit
      Left = 133
      Top = 285
      Width = 81
      Height = 21
      ImeMode = imSHanguel
      ImeName = '한국어(한글)'
      TabOrder = 0
      OnKeyDown = ed_dongKeyDown
    end
    object bbt_zip: TBitBtn
      Left = 220
      Top = 285
      Width = 61
      Height = 23
      Caption = '동찾기'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = '굴림체'
      Font.Style = []
      ParentFont = False
      TabOrder = 1
      OnClick = bbt_zipClick
    end
    object DBEdit2: TDBEdit
      Left = 288
      Top = 287
      Width = 308
      Height = 21
      TabStop = False
      Color = clSilver
      DataField = 'Lu_ADDR_ZIP'
      DataSource = DS2
      ImeMode = imSHanguel
      ImeName = '한국어(한글)'
      ReadOnly = True
      TabOrder = 2
    end
    object EditYearCount: TEdit
      Left = 471
      Top = 79
      Width = 46
      Height = 21
      TabStop = False
      Color = clSilver
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = '굴림체'
      Font.Style = []
      ImeName = '한국어(한글)'
      MaxLength = 10
      ParentFont = False
      ReadOnly = True
      TabOrder = 10
      Text = 'EditYearCount'
    end
    object dbed_ID: TDBEdit
      Left = 134
      Top = 39
      Width = 57
      Height = 21
      DataField = 'ID'
      DataSource = DSnm
      ImeName = '한국어(한글)'
      MaxLength = 5
      TabOrder = 11
      OnChange = dbed_IDChange
      OnKeyPress = dbed_IDKeyPress
    end
    object dbed_NM: TDBEdit
      Left = 258
      Top = 39
      Width = 100
      Height = 21
      TabStop = False
      Color = clSilver
      DataField = 'NM'
      DataSource = DSnm
      ImeName = '한국어(한글)'
      ReadOnly = True
      TabOrder = 12
    end
    object dbed_SSN: TDBEdit
      Left = 471
      Top = 39
      Width = 113
      Height = 21
      TabStop = False
      Color = clSilver
      DataField = 'SSN'
      DataSource = DSnm
      ImeName = '한국어(한글)'
      ReadOnly = True
      TabOrder = 13
    end
    object dbed_DEPT_CD: TDBEdit
      Left = 134
      Top = 79
      Width = 161
      Height = 21
      TabStop = False
      Color = clSilver
      DataField = 'Lu_DEPT_CD'
      DataSource = DSnm
      ImeName = '한국어(한글)'
      ReadOnly = True
      TabOrder = 14
    end
    object dbed_ADDR: TDBEdit
      Left = 387
      Top = 143
      Width = 194
      Height = 21
      TabStop = False
      Color = clSilver
      DataField = 'ADDR'
      DataSource = DSnm
      ImeName = '한국어(한글)'
      ReadOnly = True
      TabOrder = 15
    end
    object dbed_TEL1: TDBEdit
      Left = 134
      Top = 176
      Width = 89
      Height = 21
      TabStop = False
      Color = clSilver
      DataField = 'INTEL'
      DataSource = DSnm
      ImeName = '한국어(한글)'
      ReadOnly = True
      TabOrder = 16
    end
    object dbed_TEL3: TDBEdit
      Left = 134
      Top = 209
      Width = 144
      Height = 21
      TabStop = False
      Color = clSilver
      DataField = 'PAGER_NO'
      DataSource = DSnm
      ImeName = '한국어(한글)'
      ReadOnly = True
      TabOrder = 17
    end
    object dbed_TEL4: TDBEdit
      Left = 438
      Top = 209
      Width = 144
      Height = 21
      TabStop = False
      Color = clSilver
      DataField = 'HPHONE_NO'
      DataSource = DSnm
      ImeName = '한국어(한글)'
      ReadOnly = True
      TabOrder = 18
    end
    object dbed_TEL2: TDBEdit
      Left = 438
      Top = 178
      Width = 144
      Height = 21
      TabStop = False
      Color = clSilver
      DataField = 'HOUSE_TEL'
      DataSource = DSnm
      ImeName = '한국어(한글)'
      ReadOnly = True
      TabOrder = 19
    end
    object dbed_ADDR_ZIP: TDBEdit
      Left = 134
      Top = 111
      Width = 89
      Height = 21
      TabStop = False
      Color = clSilver
      DataField = 'ADDR_ZIP'
      DataSource = DSnm
      ImeName = '한국어(한글)'
      ReadOnly = True
      TabOrder = 20
    end
    object dbed_ADDRZIP: TDBEdit
      Left = 134
      Top = 143
      Width = 253
      Height = 21
      TabStop = False
      Color = clSilver
      DataField = 'Lu_ADDR_ZIP'
      DataSource = DSnm
      ImeName = '한국어(한글)'
      ReadOnly = True
      TabOrder = 21
    end
    object Panel12: TPanel
      Left = 25
      Top = 14
      Width = 97
      Height = 19
      BevelOuter = bvNone
      Caption = '인적사항'
      Color = clNavy
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = '굴림체'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 22
    end
    object Panel3: TPanel
      Left = 25
      Top = 257
      Width = 97
      Height = 19
      BevelOuter = bvNone
      Caption = '병적사항'
      Color = clNavy
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = '굴림체'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 23
    end
    object dbed_MIN_YR: TDBEdit
      Left = 531
      Top = 329
      Width = 30
      Height = 21
      DataField = 'MIN_YR'
      DataSource = DS2
      ImeName = '한국어(한글)'
      MaxLength = 1
      TabOrder = 27
    end
  end
  object EPnm: TEnteraProvider
    DeleteRPC.Index = 213
    DeleteRPC.Params = <
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'ID'
        ParamType = ptOldValue
      end>
    InsertRPC.Index = 92
    InsertRPC.Params = <
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'ID'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'NM'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'ENG_NM'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'HANMUN_NM'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'SSN'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'BRTH'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'SEX_CLS'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'JOBTYPE_CD'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'POSRK_CD'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'PYSTEP'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'DUTY_CD1'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'POS_DTE1'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'DUTY_CD2'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'POS_DTE2'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'DUTY_CD3'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'POS_DTE3'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'DUTY_CD4'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'POS_DTE4'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'DUTY_CD5'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'POS_DTE5'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'JOB_CD'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'JIK_CD'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'BRANCH_CD'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'COST_UNT_CD'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'ENTR_CLS_CD'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'PYSTEP_DTE'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'IN_DTE'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'BLN_DTE'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'POSRK_DTE'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'BOHUN_CD'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'BOHUN_NO'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'BOHUN_ORG'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'HDC_CD'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'HDC_TYPE'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'OFFI_SDTE'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'OFFI_EDTE'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'RET_DTE'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'ADDR1_CD'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'HOUSE_HNM'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'RELA_HCD'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'HOUSEH_NAM'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'BONKWAN'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'RLIGN_NM'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'HOBBY_CD'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'HOUSING_YN'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'MRY'
        ParamType = ptNewValue
      end
      item
        DataType = dtInteger
        FieldType = ftInteger
        ParamName = 'HGHT'
        ParamType = ptNewValue
      end
      item
        DataType = dtInteger
        FieldType = ftInteger
        ParamName = 'BWT'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'ABO'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'ADDR'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'ADDR_ZIP'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'HOUSE_TEL'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'HOUSEH_YN'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'DEPT_CD'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'PA_DUTY_YN'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'PA_PLACE_CD'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'PA_FROM'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'PA_TO'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'SUSPN_YN'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'SUSPN_FROM'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'SUSPN_TO'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'PPTIME_FROM'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'PPTIME_TO'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'INTEL'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'PAGER_NO'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'HPHONE_NO'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'ADDR2'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'PREV_ID'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'UNION_YN'
        ParamType = ptNewValue
      end
      item
        DataType = dtInteger
        FieldType = ftInteger
        ParamName = 'PTM_WKTM'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'LICNO'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'REGIT_NO'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'EMAIL_ADDR'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'BLN_DP'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'BLN_DP1'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'BLN_DP2'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'BLN_DP3'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'PTR_ACT_YN'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'CLNC_ACT_YN'
        ParamType = ptNewValue
      end>
    SelectRPC.Attributes = [raIdempotent]
    SelectRPC.Index = 18
    SelectRPC.Name = 'gaa_sel_GAINSAMT'
    SelectRPC.Params = <
      item
        DataType = dtString
        FieldName = 'ID'
        FieldSize = 20
        FieldType = ftString
        ParamName = 'iID'
        ParamType = ptInput
      end
      item
        DataType = dtInteger
        FieldType = ftInteger
        ParamName = 'Rows'
        ParamType = ptOutput
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'ID'
        ParamType = ptColumn
      end
      item
        FieldSize = 20
        FieldType = ftString
        ParamName = 'NM'
        ParamType = ptColumn
      end
      item
        FieldSize = 20
        FieldType = ftString
        ParamName = 'ENG_NM'
        ParamType = ptColumn
      end
      item
        FieldSize = 20
        FieldType = ftString
        ParamName = 'HANMUN_NM'
        ParamType = ptColumn
      end
      item
        FieldSize = 20
        FieldType = ftString
        ParamName = 'SSN'
        ParamType = ptColumn
      end
      item
        FieldSize = 20
        FieldType = ftString
        ParamName = 'BRTH'
        ParamType = ptColumn
      end
      item
        FieldSize = 20
        FieldType = ftString
        ParamName = 'BRTH_CLS'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'SEX_CLS'
        ParamType = ptColumn
      end
      item
        FieldSize = 20
        FieldType = ftString
        ParamName = 'JOBTYPE_CD'
        ParamType = ptColumn
      end
      item
        FieldSize = 20
        FieldType = ftString
        ParamName = 'POSRK_CD'
        ParamType = ptColumn
      end
      item
        FieldSize = 20
        FieldType = ftString
        ParamName = 'PYSTEP'
        ParamType = ptColumn
      end
      item
        FieldSize = 20
        FieldType = ftString
        ParamName = 'DUTY_CD1'
        ParamType = ptColumn
      end
      item
        FieldSize = 20
        FieldType = ftString
        ParamName = 'POS_DTE1'
        ParamType = ptColumn
      end
      item
        FieldSize = 20
        FieldType = ftString
        ParamName = 'POS_EDTE1'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'DUTY_CD2'
        ParamType = ptColumn
      end
      item
        FieldSize = 20
        FieldType = ftString
        ParamName = 'POS_DTE2'
        ParamType = ptColumn
      end
      item
        FieldSize = 20
        FieldType = ftString
        ParamName = 'POS_EDTE2'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'DUTY_CD3'
        ParamType = ptColumn
      end
      item
        FieldSize = 20
        FieldType = ftString
        ParamName = 'POS_DTE3'
        ParamType = ptColumn
      end
      item
        FieldSize = 20
        FieldType = ftString
        ParamName = 'POS_EDTE3'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'DUTY_CD4'
        ParamType = ptColumn
      end
      item
        FieldSize = 20
        FieldType = ftString
        ParamName = 'POS_DTE4'
        ParamType = ptColumn
      end
      item
        FieldSize = 20
        FieldType = ftString
        ParamName = 'POS_EDTE4'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'DUTY_CD5'
        ParamType = ptColumn
      end
      item
        FieldSize = 20
        FieldType = ftString
        ParamName = 'POS_DTE5'
        ParamType = ptColumn
      end
      item
        FieldSize = 20
        FieldType = ftString
        ParamName = 'POS_EDTE5'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'JOB_CD'
        ParamType = ptColumn
      end
      item
        FieldSize = 20
        FieldType = ftString
        ParamName = 'JIK_CD'
        ParamType = ptColumn
      end
      item
        FieldSize = 20
        FieldType = ftString
        ParamName = 'BRANCH_CD'
        ParamType = ptColumn
      end
      item
        FieldSize = 20
        FieldType = ftString
        ParamName = 'COST_UNT_CD'
        ParamType = ptColumn
      end
      item
        FieldSize = 20
        FieldType = ftString
        ParamName = 'ENTR_CLS_CD'
        ParamType = ptColumn
      end
      item
        FieldSize = 20
        FieldType = ftString
        ParamName = 'PYSTEP_DTE'
        ParamType = ptColumn
      end
      item
        FieldSize = 20
        FieldType = ftString
        ParamName = 'IN_DTE'
        ParamType = ptColumn
      end
      item
        FieldSize = 20
        FieldType = ftString
        ParamName = 'BLN_DTE'
        ParamType = ptColumn
      end
      item
        FieldSize = 20
        FieldType = ftString
        ParamName = 'POSRK_DTE'
        ParamType = ptColumn
      end
      item
        FieldSize = 20
        FieldType = ftString
        ParamName = 'BOHUN_CD'
        ParamType = ptColumn
      end
      item
        FieldSize = 20
        FieldType = ftString
        ParamName = 'BOHUN_NO'
        ParamType = ptColumn
      end
      item
        FieldSize = 20
        FieldType = ftString
        ParamName = 'BOHUN_ORG'
        ParamType = ptColumn
      end
      item
        FieldSize = 20
        FieldType = ftString
        ParamName = 'HDC_CD'
        ParamType = ptColumn
      end
      item
        FieldSize = 20
        FieldType = ftString
        ParamName = 'HDC_TYPE'
        ParamType = ptColumn
      end
      item
        FieldSize = 20
        FieldType = ftString
        ParamName = 'RET_DTE'
        ParamType = ptColumn
      end
      item
        FieldSize = 20
        FieldType = ftString
        ParamName = 'ADDR1_CD'
        ParamType = ptColumn
      end
      item
        FieldSize = 20
        FieldType = ftString
        ParamName = 'HOUSE_HNM'
        ParamType = ptColumn
      end
      item
        FieldSize = 20
        FieldType = ftString
        ParamName = 'RELA_HCD'
        ParamType = ptColumn
      end
      item
        FieldSize = 20
        FieldType = ftString
        ParamName = 'HOUSEH_NAM'
        ParamType = ptColumn
      end
      item
        FieldSize = 20
        FieldType = ftString
        ParamName = 'BONKWAN'
        ParamType = ptColumn
      end
      item
        FieldSize = 20
        FieldType = ftString
        ParamName = 'RLIGN_NM'
        ParamType = ptColumn
      end
      item
        FieldSize = 20
        FieldType = ftString
        ParamName = 'HOBBY_CD'
        ParamType = ptColumn
      end
      item
        FieldSize = 20
        FieldType = ftString
        ParamName = 'HOUSING_YN'
        ParamType = ptColumn
      end
      item
        FieldSize = 20
        FieldType = ftString
        ParamName = 'MRY'
        ParamType = ptColumn
      end
      item
        DataType = dtInteger
        FieldType = ftInteger
        ParamName = 'HGHT'
        ParamType = ptColumn
      end
      item
        DataType = dtInteger
        FieldType = ftInteger
        ParamName = 'BWT'
        ParamType = ptColumn
      end
      item
        FieldSize = 20
        FieldType = ftString
        ParamName = 'ABO'
        ParamType = ptColumn
      end
      item
        FieldSize = 20
        FieldType = ftString
        ParamName = 'ADDR'
        ParamType = ptColumn
      end
      item
        FieldSize = 20
        FieldType = ftString
        ParamName = 'ADDR_ZIP'
        ParamType = ptColumn
      end
      item
        FieldSize = 20
        FieldType = ftString
        ParamName = 'HOUSE_TEL'
        ParamType = ptColumn
      end
      item
        FieldSize = 20
        FieldType = ftString
        ParamName = 'DEPT_CD'
        ParamType = ptColumn
      end
      item
        FieldSize = 20
        FieldType = ftString
        ParamName = 'PA_DUTY_YN'
        ParamType = ptColumn
      end
      item
        FieldSize = 20
        FieldType = ftString
        ParamName = 'PA_PLACE_CD'
        ParamType = ptColumn
      end
      item
        FieldSize = 20
        FieldType = ftString
        ParamName = 'PA_FROM'
        ParamType = ptColumn
      end
      item
        FieldSize = 20
        FieldType = ftString
        ParamName = 'PA_TO'
        ParamType = ptColumn
      end
      item
        FieldSize = 20
        FieldType = ftString
        ParamName = 'SUSPN_YN'
        ParamType = ptColumn
      end
      item
        FieldSize = 20
        FieldType = ftString
        ParamName = 'SUSPN_FROM'
        ParamType = ptColumn
      end
      item
        FieldSize = 20
        FieldType = ftString
        ParamName = 'SUSPN_TO'
        ParamType = ptColumn
      end
      item
        FieldSize = 20
        FieldType = ftString
        ParamName = 'PPTIME_FROM'
        ParamType = ptColumn
      end
      item
        FieldSize = 20
        FieldType = ftString
        ParamName = 'PPTIME_TO'
        ParamType = ptColumn
      end
      item
        FieldSize = 20
        FieldType = ftString
        ParamName = 'INTEL'
        ParamType = ptColumn
      end
      item
        FieldSize = 20
        FieldType = ftString
        ParamName = 'PAGER_NO'
        ParamType = ptColumn
      end
      item
        FieldSize = 20
        FieldType = ftString
        ParamName = 'HPHONE_NO'
        ParamType = ptColumn
      end
      item
        FieldSize = 20
        FieldType = ftString
        ParamName = 'ADDR2'
        ParamType = ptColumn
      end
      item
        FieldSize = 20
        FieldType = ftString
        ParamName = 'PREV_ID'
        ParamType = ptColumn
      end
      item
        FieldSize = 20
        FieldType = ftString
        ParamName = 'UNION_YN'
        ParamType = ptColumn
      end
      item
        DataType = dtInteger
        FieldType = ftInteger
        ParamName = 'PTM_WKTM'
        ParamType = ptColumn
      end
      item
        FieldSize = 20
        FieldType = ftString
        ParamName = 'LICNO'
        ParamType = ptColumn
      end
      item
        FieldSize = 20
        FieldType = ftString
        ParamName = 'REGIT_NO'
        ParamType = ptColumn
      end
      item
        FieldSize = 20
        FieldType = ftString
        ParamName = 'EMAIL_ADDR'
        ParamType = ptColumn
      end>
    Server = GADMCOS.EC01
    UpdateRPC.Index = 153
    UpdateRPC.Params = <
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'NM'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'ENG_NM'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'HANMUN_NM'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'SSN'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'BRTH'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'SEX_CLS'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'JOBTYPE_CD'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'POSRK_CD'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'PYSTEP'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'DUTY_CD1'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'POS_DTE1'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'DUTY_CD2'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'POS_DTE2'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'DUTY_CD3'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'POS_DTE3'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'DUTY_CD4'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'POS_DTE4'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'DUTY_CD5'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'POS_DTE5'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'JOB_CD'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'JIK_CD'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'BRANCH_CD'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'COST_UNT_CD'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'ENTR_CLS_CD'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'PYSTEP_DTE'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'IN_DTE'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'BLN_DTE'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'POSRK_DTE'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'BOHUN_CD'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'BOHUN_NO'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'BOHUN_ORG'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'HDC_CD'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'HDC_TYPE'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'OFFI_SDTE'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'OFFI_EDTE'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'RET_DTE'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'ADDR1_CD'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'HOUSE_HNM'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'RELA_HCD'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'HOUSEH_NAM'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'BONKWAN'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'RLIGN_NM'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'HOBBY_CD'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'HOUSING_YN'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'MRY'
        ParamType = ptNewValue
      end
      item
        DataType = dtInteger
        FieldType = ftInteger
        ParamName = 'HGHT'
        ParamType = ptNewValue
      end
      item
        DataType = dtInteger
        FieldType = ftInteger
        ParamName = 'BWT'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'ABO'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'ADDR'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'ADDR_ZIP'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'HOUSE_TEL'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'HOUSEH_YN'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'DEPT_CD'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'PA_DUTY_YN'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'PA_PLACE_CD'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'PA_FROM'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'PA_TO'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'SUSPN_YN'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'SUSPN_FROM'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'SUSPN_TO'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'PPTIME_FROM'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'PPTIME_TO'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'INTEL'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'PAGER_NO'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'HPHONE_NO'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'ADDR2'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'PREV_ID'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'UNION_YN'
        ParamType = ptNewValue
      end
      item
        DataType = dtInteger
        FieldType = ftInteger
        ParamName = 'PTM_WKTM'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'LICNO'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'REGIT_NO'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'EMAIL_ADDR'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'BLN_DP'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'BLN_DP1'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'BLN_DP2'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'BLN_DP3'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'PTR_ACT_YN'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'CLNC_ACT_YN'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'ID'
        ParamType = ptOldValue
      end>
    Left = 458
    Top = 46
  end
  object CDSetnm: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'EPnm'
    Left = 506
    Top = 46
    object CDSetnmField: TStringField
      FieldKind = fkLookup
      FieldName = 'Lu_JOBTYPE_CD'
      LookupDataSet = GADMCOS.CDSet005
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'JOBTYPE_CD'
      Lookup = True
    end
    object CDSetnmField2: TStringField
      FieldKind = fkLookup
      FieldName = 'Lu_POSRK_CD'
      LookupDataSet = GADMCOS.CDSet007
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'POSRK_CD'
      Lookup = True
    end
    object CDSetnmField3: TStringField
      FieldKind = fkLookup
      FieldName = 'Lu_JOB_CD'
      LookupDataSet = GADMCOS.CDSet009
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'JOB_CD'
      Lookup = True
    end
    object CDSetnmID: TStringField
      FieldName = 'ID'
    end
    object CDSetnmNM: TStringField
      FieldName = 'NM'
    end
    object CDSetnmENG_NM: TStringField
      FieldName = 'ENG_NM'
    end
    object CDSetnmHANMUN_NM: TStringField
      FieldName = 'HANMUN_NM'
    end
    object CDSetnmSSN: TStringField
      FieldName = 'SSN'
      EditMask = '999999-9999999;0;_'
    end
    object CDSetnmBRTH: TStringField
      FieldName = 'BRTH'
    end
    object CDSetnmSEX_CLS: TStringField
      FieldName = 'SEX_CLS'
    end
    object CDSetnmJOBTYPE_CD: TStringField
      FieldName = 'JOBTYPE_CD'
    end
    object CDSetnmPOSRK_CD: TStringField
      FieldName = 'POSRK_CD'
    end
    object CDSetnmPYSTEP: TStringField
      FieldName = 'PYSTEP'
    end
    object CDSetnmDUTY_CD1: TStringField
      FieldName = 'DUTY_CD1'
    end
    object CDSetnmPOS_DTE1: TStringField
      FieldName = 'POS_DTE1'
    end
    object CDSetnmDUTY_CD2: TStringField
      FieldName = 'DUTY_CD2'
    end
    object CDSetnmPOS_DTE2: TStringField
      FieldName = 'POS_DTE2'
    end
    object CDSetnmDUTY_CD3: TStringField
      FieldName = 'DUTY_CD3'
    end
    object CDSetnmPOS_DTE3: TStringField
      FieldName = 'POS_DTE3'
    end
    object CDSetnmDUTY_CD4: TStringField
      FieldName = 'DUTY_CD4'
    end
    object CDSetnmPOS_DTE4: TStringField
      FieldName = 'POS_DTE4'
    end
    object CDSetnmDUTY_CD5: TStringField
      FieldName = 'DUTY_CD5'
    end
    object CDSetnmPOS_DTE5: TStringField
      FieldName = 'POS_DTE5'
    end
    object CDSetnmJOB_CD: TStringField
      FieldName = 'JOB_CD'
    end
    object CDSetnmBRANCH_CD: TStringField
      FieldName = 'BRANCH_CD'
    end
    object CDSetnmCOST_UNT_CD: TStringField
      FieldName = 'COST_UNT_CD'
    end
    object CDSetnmENTR_CLS_CD: TStringField
      FieldName = 'ENTR_CLS_CD'
    end
    object CDSetnmPYSTEP_DTE: TStringField
      FieldName = 'PYSTEP_DTE'
      EditMask = '9999-99;0;_'
    end
    object CDSetnmIN_DTE: TStringField
      FieldName = 'IN_DTE'
      EditMask = '9999-99-99;0;_'
    end
    object CDSetnmBLN_DTE: TStringField
      FieldName = 'BLN_DTE'
      EditMask = '9999-99-99;0;_'
    end
    object CDSetnmPOSRK_DTE: TStringField
      FieldName = 'POSRK_DTE'
      EditMask = '9999-99-99;0;_'
    end
    object CDSetnmBOHUN_CD: TStringField
      FieldName = 'BOHUN_CD'
    end
    object CDSetnmBOHUN_NO: TStringField
      FieldName = 'BOHUN_NO'
    end
    object CDSetnmHDC_CD: TStringField
      FieldName = 'HDC_CD'
    end
    object CDSetnmHDC_TYPE: TStringField
      FieldName = 'HDC_TYPE'
    end
    object CDSetnmRET_DTE: TStringField
      FieldName = 'RET_DTE'
      EditMask = '9999-99-99;0;_'
    end
    object CDSetnmADDR1_CD: TStringField
      FieldName = 'ADDR1_CD'
    end
    object CDSetnmHOUSE_HNM: TStringField
      FieldName = 'HOUSE_HNM'
    end
    object CDSetnmRELA_HCD: TStringField
      FieldName = 'RELA_HCD'
    end
    object CDSetnmHOUSEH_NAM: TStringField
      FieldName = 'HOUSEH_NAM'
    end
    object CDSetnmBONKWAN: TStringField
      FieldName = 'BONKWAN'
    end
    object CDSetnmRLIGN_NM: TStringField
      FieldName = 'RLIGN_NM'
    end
    object CDSetnmHOBBY_CD: TStringField
      FieldName = 'HOBBY_CD'
    end
    object CDSetnmHOUSING_YN: TStringField
      FieldName = 'HOUSING_YN'
    end
    object CDSetnmMRY: TStringField
      FieldName = 'MRY'
    end
    object CDSetnmHGHT: TIntegerField
      FieldName = 'HGHT'
    end
    object CDSetnmBWT: TIntegerField
      FieldName = 'BWT'
    end
    object CDSetnmABO: TStringField
      FieldName = 'ABO'
    end
    object CDSetnmADDR: TStringField
      FieldName = 'ADDR'
    end
    object CDSetnmADDR_ZIP: TStringField
      FieldName = 'ADDR_ZIP'
      EditMask = '999-999;0;_'
    end
    object CDSetnmHOUSE_TEL: TStringField
      FieldName = 'HOUSE_TEL'
    end
    object CDSetnmDEPT_CD: TStringField
      FieldName = 'DEPT_CD'
    end
    object CDSetnmPA_DUTY_YN: TStringField
      FieldName = 'PA_DUTY_YN'
    end
    object CDSetnmPA_PLACE_CD: TStringField
      FieldName = 'PA_PLACE_CD'
    end
    object CDSetnmPA_FROM: TStringField
      FieldName = 'PA_FROM'
      EditMask = '9999-99-99;0;_'
    end
    object CDSetnmPA_TO: TStringField
      FieldName = 'PA_TO'
      EditMask = '9999-99-99;0;_'
    end
    object CDSetnmSUSPN_YN: TStringField
      FieldName = 'SUSPN_YN'
    end
    object CDSetnmSUSPN_FROM: TStringField
      FieldName = 'SUSPN_FROM'
      EditMask = '9999-99-99;0;_'
    end
    object CDSetnmSUSPN_TO: TStringField
      FieldName = 'SUSPN_TO'
      EditMask = '9999-99-99;0;_'
    end
    object CDSetnmPPTIME_FROM: TStringField
      FieldName = 'PPTIME_FROM'
      EditMask = '9999-99-99;0;_'
    end
    object CDSetnmPPTIME_TO: TStringField
      FieldName = 'PPTIME_TO'
      EditMask = '9999-99-99;0;_'
    end
    object CDSetnmINTEL: TStringField
      FieldName = 'INTEL'
    end
    object CDSetnmPAGER_NO: TStringField
      FieldName = 'PAGER_NO'
    end
    object CDSetnmHPHONE_NO: TStringField
      FieldName = 'HPHONE_NO'
    end
    object CDSetnmADDR2: TStringField
      FieldName = 'ADDR2'
    end
    object CDSetnmPREV_ID: TStringField
      FieldName = 'PREV_ID'
    end
    object CDSetnmUNION_YN: TStringField
      FieldName = 'UNION_YN'
    end
    object CDSetnmPTM_WKTM: TIntegerField
      FieldName = 'PTM_WKTM'
    end
    object CDSetnmLICNO: TStringField
      FieldName = 'LICNO'
    end
    object CDSetnmREGIT_NO: TStringField
      FieldName = 'REGIT_NO'
    end
    object CDSetnmEMAIL_ADDR: TStringField
      FieldName = 'EMAIL_ADDR'
    end
    object CDSetnmBOHUN_ORG: TStringField
      FieldName = 'BOHUN_ORG'
    end
    object CDSetnmJIK_CD: TStringField
      FieldName = 'JIK_CD'
    end
    object CDSetnmLu_ADDR_ZIP: TStringField
      DisplayWidth = 100
      FieldKind = fkLookup
      FieldName = 'Lu_ADDR_ZIP'
      LookupDataSet = GADMCOS.CDSetZIP
      LookupKeyFields = 'ZIPCODE'
      LookupResultField = 'ZIPNM'
      KeyFields = 'ADDR_ZIP'
      Size = 100
      Lookup = True
    end
    object CDSetnmLu_DEPT_CD: TStringField
      FieldKind = fkLookup
      FieldName = 'Lu_DEPT_CD'
      LookupDataSet = GADMCOS.CDSet099
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'DEPT_CD'
      Size = 50
      Lookup = True
    end
  end
  object DSnm: TDataSource
    DataSet = CDSetnm
    Left = 546
    Top = 46
  end
  object EP2: TEnteraProvider
    DeleteRPC.Index = 220
    DeleteRPC.Name = 'gaa_del_GAMILSET'
    DeleteRPC.Params = <
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'ID'
        ParamType = ptOldValue
      end>
    InsertRPC.Index = 10
    InsertRPC.Name = 'gaa_ins_GAMILSET'
    InsertRPC.Params = <
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'ID'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'MILSERVE_SDTE'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'MILSERVE_EDTE'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'MIL_CLS_CD'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'MIL_OJT_CD'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'RK_CD'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'MIL_NO'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'MILDIS_CLS_CD'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'MIL_NO_CD'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'SRVCECLS_CD'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'EXEMP_GRD'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'EXEMP_DTE'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'VET_CLS'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'CALL_UNT_NM'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'MIL_DIS_UNT'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'MIL_DIS_ORD'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'MIL_DIS_DUTY'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'MIN_JOB_CD'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'MIN_UNIT_CD'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'MIN_APP_YN'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'MIN_CHEM_YN'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'DTL_DEPT_NM'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'DONG_CD'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'APP_JOBTYPE_CD'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'APP_LIC_CD'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'APP_LIC_ORG'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'APP_LIC_YR'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'VET_IN_DTE'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'VET_OUT_DTE'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'MIN_NEW_DTE'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'MIN_IN_DTE'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'MIN_OUT_DTE'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'CALL_MAN_IDTE'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'CALL_MAN_ODTE'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'TEL'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'APP_LIC_NO'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'APP_CLS'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'FLAG'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'EDIT_ID'
        ParamType = ptNewValue
      end
      item
        DataType = dtInteger
        FieldType = ftInteger
        ParamName = 'MIN_YR'
        ParamType = ptNewValue
      end>
    SelectRPC.Attributes = [raIdempotent]
    SelectRPC.Index = 3
    SelectRPC.Name = 'gaa_sel_GAMILSET'
    SelectRPC.Params = <
      item
        DataType = dtString
        FieldName = 'ID'
        FieldSize = 20
        FieldType = ftString
        ParamName = 'iID'
        ParamType = ptInput
      end
      item
        DataType = dtInteger
        FieldType = ftInteger
        ParamName = 'Rows'
        ParamType = ptOutput
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'ID'
        ParamType = ptColumn
      end
      item
        FieldSize = 20
        FieldType = ftString
        ParamName = 'MILSERVE_SDTE'
        ParamType = ptColumn
      end
      item
        FieldSize = 20
        FieldType = ftString
        ParamName = 'MILSERVE_EDTE'
        ParamType = ptColumn
      end
      item
        FieldSize = 20
        FieldType = ftString
        ParamName = 'MIL_CLS_CD'
        ParamType = ptColumn
      end
      item
        FieldSize = 20
        FieldType = ftString
        ParamName = 'MIL_OJT_CD'
        ParamType = ptColumn
      end
      item
        FieldSize = 20
        FieldType = ftString
        ParamName = 'RK_CD'
        ParamType = ptColumn
      end
      item
        FieldSize = 20
        FieldType = ftString
        ParamName = 'MIL_NO'
        ParamType = ptColumn
      end
      item
        FieldSize = 20
        FieldType = ftString
        ParamName = 'MILDIS_CLS_CD'
        ParamType = ptColumn
      end
      item
        FieldSize = 20
        FieldType = ftString
        ParamName = 'MIL_NO_CD'
        ParamType = ptColumn
      end
      item
        FieldSize = 20
        FieldType = ftString
        ParamName = 'SRVCECLS_CD'
        ParamType = ptColumn
      end
      item
        FieldSize = 20
        FieldType = ftString
        ParamName = 'EXEMP_GRD'
        ParamType = ptColumn
      end
      item
        FieldSize = 20
        FieldType = ftString
        ParamName = 'EXEMP_DTE'
        ParamType = ptColumn
      end
      item
        FieldSize = 20
        FieldType = ftString
        ParamName = 'VET_CLS'
        ParamType = ptColumn
      end
      item
        FieldSize = 20
        FieldType = ftString
        ParamName = 'CALL_UNT_NM'
        ParamType = ptColumn
      end
      item
        FieldSize = 20
        FieldType = ftString
        ParamName = 'MIL_DIS_UNT'
        ParamType = ptColumn
      end
      item
        FieldSize = 20
        FieldType = ftString
        ParamName = 'MIL_DIS_ORD'
        ParamType = ptColumn
      end
      item
        FieldSize = 20
        FieldType = ftString
        ParamName = 'MIL_DIS_DUTY'
        ParamType = ptColumn
      end
      item
        FieldSize = 20
        FieldType = ftString
        ParamName = 'MIN_JOB_CD'
        ParamType = ptColumn
      end
      item
        FieldSize = 20
        FieldType = ftString
        ParamName = 'MIN_UNIT_CD'
        ParamType = ptColumn
      end
      item
        FieldSize = 20
        FieldType = ftString
        ParamName = 'MIN_APP_YN'
        ParamType = ptColumn
      end
      item
        FieldSize = 20
        FieldType = ftString
        ParamName = 'MIN_CHEM_YN'
        ParamType = ptColumn
      end
      item
        FieldSize = 20
        FieldType = ftString
        ParamName = 'DTL_DEPT_NM'
        ParamType = ptColumn
      end
      item
        FieldSize = 20
        FieldType = ftString
        ParamName = 'DONG_CD'
        ParamType = ptColumn
      end
      item
        FieldSize = 20
        FieldType = ftString
        ParamName = 'APP_JOBTYPE_CD'
        ParamType = ptColumn
      end
      item
        FieldSize = 20
        FieldType = ftString
        ParamName = 'APP_LIC_CD'
        ParamType = ptColumn
      end
      item
        FieldSize = 20
        FieldType = ftString
        ParamName = 'APP_LIC_ORG'
        ParamType = ptColumn
      end
      item
        FieldSize = 20
        FieldType = ftString
        ParamName = 'APP_LIC_YR'
        ParamType = ptColumn
      end
      item
        FieldSize = 20
        FieldType = ftString
        ParamName = 'VET_IN_DTE'
        ParamType = ptColumn
      end
      item
        FieldSize = 20
        FieldType = ftString
        ParamName = 'VET_OUT_DTE'
        ParamType = ptColumn
      end
      item
        FieldSize = 20
        FieldType = ftString
        ParamName = 'MIN_NEW_DTE'
        ParamType = ptColumn
      end
      item
        FieldSize = 20
        FieldType = ftString
        ParamName = 'MIN_IN_DTE'
        ParamType = ptColumn
      end
      item
        FieldSize = 20
        FieldType = ftString
        ParamName = 'MIN_OUT_DTE'
        ParamType = ptColumn
      end
      item
        FieldSize = 20
        FieldType = ftString
        ParamName = 'CALL_MAN_IDTE'
        ParamType = ptColumn
      end
      item
        FieldSize = 20
        FieldType = ftString
        ParamName = 'CALL_MAN_ODTE'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'TEL'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'APP_LIC_NO'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'APP_CLS'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'MIN_YR'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'EDIT_ID'
        ParamType = ptColumn
      end>
    Server = GADMCOS.EC31
    UpdateRPC.Index = 11
    UpdateRPC.Name = 'gaa_upd_GAMILSET'
    UpdateRPC.Params = <
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'MILSERVE_SDTE'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'MILSERVE_EDTE'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'MIL_CLS_CD'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'MIL_OJT_CD'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'RK_CD'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'MIL_NO'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'MILDIS_CLS_CD'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'MIL_NO_CD'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'SRVCECLS_CD'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'EXEMP_GRD'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'EXEMP_DTE'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'VET_CLS'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'CALL_UNT_NM'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'MIL_DIS_UNT'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'MIL_DIS_ORD'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'MIL_DIS_DUTY'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'MIN_JOB_CD'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'MIN_UNIT_CD'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'MIN_APP_YN'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'MIN_CHEM_YN'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'DTL_DEPT_NM'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'DONG_CD'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'APP_JOBTYPE_CD'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'APP_LIC_CD'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'APP_LIC_ORG'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'APP_LIC_YR'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'VET_IN_DTE'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'VET_OUT_DTE'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'MIN_NEW_DTE'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'MIN_IN_DTE'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'MIN_OUT_DTE'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'CALL_MAN_IDTE'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'CALL_MAN_ODTE'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'TEL'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'APP_LIC_NO'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'APP_CLS'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'FLAG'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'EDIT_ID'
        ParamType = ptNewValue
      end
      item
        DataType = dtInteger
        FieldType = ftInteger
        ParamName = 'MIN_YR'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'ID'
        ParamType = ptOldValue
      end>
    Left = 508
    Top = 122
  end
  object CDSet2: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'EP2'
    BeforeInsert = CDSet2BeforeInsert
    OnNewRecord = CDSet2NewRecord
    OnReconcileError = CDSet2ReconcileError
    Left = 548
    Top = 122
    object CDSet2ID: TStringField
      FieldName = 'ID'
    end
    object CDSet2MILSERVE_SDTE: TStringField
      FieldName = 'MILSERVE_SDTE'
      EditMask = '!9999-99-99;0; '
    end
    object CDSet2MILSERVE_EDTE: TStringField
      FieldName = 'MILSERVE_EDTE'
      EditMask = '!9999-99-99;0; '
    end
    object CDSet2MIL_CLS_CD: TStringField
      FieldName = 'MIL_CLS_CD'
    end
    object CDSet2MIL_OJT_CD: TStringField
      FieldName = 'MIL_OJT_CD'
    end
    object CDSet2RK_CD: TStringField
      FieldName = 'RK_CD'
    end
    object CDSet2MIL_NO: TStringField
      FieldName = 'MIL_NO'
    end
    object CDSet2MILDIS_CLS_CD: TStringField
      FieldName = 'MILDIS_CLS_CD'
    end
    object CDSet2MIL_NO_CD: TStringField
      FieldName = 'MIL_NO_CD'
    end
    object CDSet2SRVCECLS_CD: TStringField
      FieldName = 'SRVCECLS_CD'
    end
    object CDSet2Field: TStringField
      FieldKind = fkLookup
      FieldName = 'Lu_MIL_CLS_CD'
      LookupDataSet = GADMCOS.CDSet013
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'MIL_CLS_CD'
      Lookup = True
    end
    object CDSet2Field2: TStringField
      FieldKind = fkLookup
      FieldName = 'Lu_MIL_OJT_CD'
      LookupDataSet = GADMCOS.CDSet014
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'MIL_OJT_CD'
      Lookup = True
    end
    object CDSet2Field3: TStringField
      FieldKind = fkLookup
      FieldName = 'Lu_RK_CD'
      LookupDataSet = GADMCOS.CDSet015
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'RK_CD'
      Lookup = True
    end
    object CDSet2Field4: TStringField
      FieldKind = fkLookup
      FieldName = 'Lu_MILDIS_CLS_CD'
      LookupDataSet = GADMCOS.CDSet016
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'MILDIS_CLS_CD'
      Lookup = True
    end
    object CDSet2Field5: TStringField
      FieldKind = fkLookup
      FieldName = 'Lu_MIL_NO_CD'
      LookupDataSet = GADMCOS.CDSet018
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'MIL_NO_CD'
      Lookup = True
    end
    object CDSet2Field6: TStringField
      FieldKind = fkLookup
      FieldName = 'Lu_SRVCECLS_CD'
      LookupDataSet = GADMCOS.CDSet017
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'SRVCECLS_CD'
      Lookup = True
    end
    object CDSet2EXEMP_GRD: TStringField
      FieldName = 'EXEMP_GRD'
    end
    object CDSet2EXEMP_DTE: TStringField
      FieldName = 'EXEMP_DTE'
    end
    object CDSet2VET_CLS: TStringField
      FieldName = 'VET_CLS'
    end
    object CDSet2CALL_UNT_NM: TStringField
      FieldName = 'CALL_UNT_NM'
    end
    object CDSet2MIL_DIS_UNT: TStringField
      FieldName = 'MIL_DIS_UNT'
    end
    object CDSet2MIL_DIS_ORD: TStringField
      FieldName = 'MIL_DIS_ORD'
    end
    object CDSet2MIL_DIS_DUTY: TStringField
      FieldName = 'MIL_DIS_DUTY'
    end
    object CDSet2MIN_JOB_CD: TStringField
      FieldName = 'MIN_JOB_CD'
    end
    object CDSet2MIN_UNIT_CD: TStringField
      FieldName = 'MIN_UNIT_CD'
    end
    object CDSet2MIN_APP_YN: TStringField
      FieldName = 'MIN_APP_YN'
    end
    object CDSet2MIN_CHEM_YN: TStringField
      FieldName = 'MIN_CHEM_YN'
    end
    object CDSet2DTL_DEPT_NM: TStringField
      FieldName = 'DTL_DEPT_NM'
    end
    object CDSet2DONG_CD: TStringField
      FieldName = 'DONG_CD'
    end
    object CDSet2APP_JOBTYPE_CD: TStringField
      FieldName = 'APP_JOBTYPE_CD'
    end
    object CDSet2APP_LIC_CD: TStringField
      FieldName = 'APP_LIC_CD'
    end
    object CDSet2APP_LIC_ORG: TStringField
      FieldName = 'APP_LIC_ORG'
    end
    object CDSet2APP_LIC_YR: TStringField
      FieldName = 'APP_LIC_YR'
    end
    object CDSet2VET_IN_DTE: TStringField
      FieldName = 'VET_IN_DTE'
    end
    object CDSet2VET_OUT_DTE: TStringField
      FieldName = 'VET_OUT_DTE'
    end
    object CDSet2MIN_NEW_DTE: TStringField
      FieldName = 'MIN_NEW_DTE'
      EditMask = '9999-99-99;0;_'
    end
    object CDSet2MIN_IN_DTE: TStringField
      FieldName = 'MIN_IN_DTE'
      EditMask = '9999-99-99;0;_'
    end
    object CDSet2MIN_OUT_DTE: TStringField
      FieldName = 'MIN_OUT_DTE'
      EditMask = '9999-99-99;0;_'
    end
    object CDSet2CALL_MAN_IDTE: TStringField
      FieldName = 'CALL_MAN_IDTE'
    end
    object CDSet2CALL_MAN_ODTE: TStringField
      FieldName = 'CALL_MAN_ODTE'
    end
    object CDSet2Lu_MIN_UNIT_CD: TStringField
      FieldKind = fkLookup
      FieldName = 'Lu_MIN_UNIT_CD'
      LookupDataSet = GADMCOS.CDSet036
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'MIN_UNIT_CD'
      Lookup = True
    end
    object CDSet2TEL: TStringField
      FieldName = 'TEL'
    end
    object CDSet2APP_LIC_NO: TStringField
      FieldName = 'APP_LIC_NO'
    end
    object CDSet2FLAG: TStringField
      FieldName = 'FLAG'
    end
    object CDSet2Lu_ADDR_ZIP: TStringField
      FieldKind = fkLookup
      FieldName = 'Lu_ADDR_ZIP'
      LookupDataSet = GADMCOS.CDSetZIP
      LookupKeyFields = 'ZIPCODE'
      LookupResultField = 'ZIPNM'
      KeyFields = 'DONG_CD'
      Size = 50
      Lookup = True
    end
    object CDSet2APP_CLS: TStringField
      FieldName = 'APP_CLS'
    end
    object CDSet2MIN_YR: TStringField
      FieldName = 'MIN_YR'
    end
    object CDSet2EDIT_ID: TStringField
      FieldName = 'EDIT_ID'
    end
  end
  object DS2: TDataSource
    DataSet = CDSet2
    OnDataChange = DS2DataChange
    Left = 588
    Top = 120
  end
end
