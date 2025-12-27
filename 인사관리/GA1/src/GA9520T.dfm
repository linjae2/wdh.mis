object GA9520S: TGA9520S
  Left = 224
  Top = 73
  BorderStyle = bsSingle
  Caption = 'GA9520S_민방위현황인쇄'
  ClientHeight = 422
  ClientWidth = 644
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
  PixelsPerInch = 96
  TextHeight = 13
  object GB_6: TGroupBox
    Left = 313
    Top = 167
    Width = 308
    Height = 105
    Caption = '[ 민방위부서별명세서 조회조건 ]'
    TabOrder = 3
    Visible = False
    object Label2: TLabel
      Left = 30
      Top = 52
      Width = 42
      Height = 13
      Caption = '부  서'
    end
    object cbb_Dept: TComboBox
      Left = 104
      Top = 48
      Width = 175
      Height = 21
      TabStop = False
      Color = 14548991
      DropDownCount = 30
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = '굴림체'
      Font.Style = []
      ImeMode = imSHanguel
      ImeName = '한국어(한글)'
      ItemHeight = 13
      ParentFont = False
      TabOrder = 1
      OnClick = cbb_DeptClick
      OnExit = cbb_DeptExit
      OnKeyPress = cbb_DeptKeyPress
    end
    object dblkcb_DEPT: TDBLookupComboBox
      Left = 104
      Top = 48
      Width = 175
      Height = 21
      ImeName = '한국어(한글)'
      KeyField = 'CCD'
      ListField = 'CODNAME'
      ListSource = GADMCOS.DS099
      TabOrder = 0
      OnEnter = dblkcb_DEPTEnter
      OnKeyDown = DBLkCBX1KeyDown
    end
  end
  object GB_3: TGroupBox
    Left = 313
    Top = 94
    Width = 308
    Height = 268
    Caption = '[ 민방위대원편성통보서 ]'
    TabOrder = 2
    Visible = False
    object Label4: TLabel
      Left = 21
      Top = 23
      Width = 140
      Height = 13
      Caption = '분류기호 및 문서번호'
    end
    object Label5: TLabel
      Left = 21
      Top = 68
      Width = 42
      Height = 13
      Caption = '수  신'
    end
    object Label85: TLabel
      Left = 21
      Top = 156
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
      Left = 21
      Top = 182
      Width = 55
      Height = 13
      Caption = '성   명'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = '굴림체'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label84: TLabel
      Left = 21
      Top = 207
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
      Left = 21
      Top = 235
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
    object Label6: TLabel
      Left = 21
      Top = 120
      Width = 56
      Height = 13
      Caption = '출력일자'
    end
    object Edit1: TEdit
      Left = 20
      Top = 42
      Width = 243
      Height = 21
      ImeName = '한국어(한글)'
      TabOrder = 0
    end
    object Edit2: TEdit
      Left = 20
      Top = 84
      Width = 243
      Height = 21
      ImeName = '한국어(한글)'
      TabOrder = 1
    end
    object dbed_ID: TDBEdit
      Left = 118
      Top = 150
      Width = 57
      Height = 21
      DataField = 'ID'
      DataSource = DSnm
      ImeName = '한국어(한글)'
      MaxLength = 5
      TabOrder = 2
      OnKeyPress = dbed_IDKeyPress
    end
    object dbed_NM: TDBEdit
      Left = 118
      Top = 176
      Width = 113
      Height = 21
      TabStop = False
      Color = clSilver
      DataField = 'NM'
      DataSource = DSnm
      ImeName = '한국어(한글)'
      ReadOnly = True
      TabOrder = 3
    end
    object dbed_SSN: TDBEdit
      Left = 118
      Top = 203
      Width = 113
      Height = 21
      TabStop = False
      Color = clSilver
      DataField = 'SSN'
      DataSource = DSnm
      ImeName = '한국어(한글)'
      ReadOnly = True
      TabOrder = 4
    end
    object dbed_DEPT_CD: TDBEdit
      Left = 118
      Top = 231
      Width = 161
      Height = 21
      TabStop = False
      Color = clSilver
      DataField = 'Lu_DEPT_CD'
      DataSource = DSnm
      ImeName = '한국어(한글)'
      ReadOnly = True
      TabOrder = 5
    end
    object DTP1: TDateTimePicker
      Left = 118
      Top = 116
      Width = 97
      Height = 21
      CalAlignment = dtaLeft
      Date = 36423.607781712960000000
      Time = 36423.607781712960000000
      DateFormat = dfShort
      DateMode = dmComboBox
      ImeName = '한국어(한글)'
      Kind = dtkDate
      ParseInput = False
      TabOrder = 6
    end
  end
  object GB_4: TGroupBox
    Left = 288
    Top = 93
    Width = 348
    Height = 268
    Caption = '[ 민방위대원교육훈련 소집통지서 ]'
    TabOrder = 5
    Visible = False
    object Label3: TLabel
      Left = 14
      Top = 209
      Width = 76
      Height = 13
      Caption = '■소집장소'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = '굴림체'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label7: TLabel
      Left = 152
      Top = 236
      Width = 56
      Height = 13
      Caption = '(우천시)'
    end
    object Label9: TLabel
      Left = 9
      Top = 51
      Width = 56
      Height = 13
      Caption = '소집기간'
    end
    object Label10: TLabel
      Left = 215
      Top = 51
      Width = 42
      Height = 13
      Caption = '시부터'
    end
    object Label11: TLabel
      Left = 301
      Top = 51
      Width = 42
      Height = 13
      Caption = '시까지'
    end
    object Label13: TLabel
      Left = 9
      Top = 78
      Width = 42
      Height = 13
      Caption = '우천시'
    end
    object Label14: TLabel
      Left = 215
      Top = 78
      Width = 42
      Height = 13
      Caption = '시부터'
    end
    object Label15: TLabel
      Left = 301
      Top = 78
      Width = 42
      Height = 13
      Caption = '시까지'
    end
    object Label19: TLabel
      Left = 9
      Top = 143
      Width = 56
      Height = 13
      Caption = '소집기간'
    end
    object Label20: TLabel
      Left = 215
      Top = 143
      Width = 42
      Height = 13
      Caption = '시부터'
    end
    object Label21: TLabel
      Left = 301
      Top = 143
      Width = 42
      Height = 13
      Caption = '시까지'
    end
    object Label22: TLabel
      Left = 9
      Top = 170
      Width = 42
      Height = 13
      Caption = '우천시'
    end
    object Label23: TLabel
      Left = 215
      Top = 170
      Width = 42
      Height = 13
      Caption = '시부터'
    end
    object Label24: TLabel
      Left = 301
      Top = 170
      Width = 42
      Height = 13
      Caption = '시까지'
    end
    object Edit3: TEdit
      Left = 13
      Top = 231
      Width = 130
      Height = 21
      ImeName = '한국어(한글)'
      TabOrder = 0
    end
    object Edit4: TEdit
      Left = 211
      Top = 231
      Width = 130
      Height = 21
      ImeName = '한국어(한글)'
      TabOrder = 1
    end
    object DTP2: TDateTimePicker
      Left = 69
      Top = 46
      Width = 97
      Height = 21
      CalAlignment = dtaLeft
      Date = 36423.000000000000000000
      Time = 36423.000000000000000000
      DateFormat = dfShort
      DateMode = dmComboBox
      ImeName = '한국어(한글)'
      Kind = dtkDate
      ParseInput = False
      TabOrder = 2
    end
    object sped1: TSpinEdit
      Left = 173
      Top = 46
      Width = 40
      Height = 22
      MaxValue = 24
      MinValue = 1
      TabOrder = 3
      Value = 1
    end
    object sped2: TSpinEdit
      Left = 259
      Top = 46
      Width = 40
      Height = 22
      MaxValue = 24
      MinValue = 1
      TabOrder = 4
      Value = 1
    end
    object DTP3: TDateTimePicker
      Left = 69
      Top = 73
      Width = 97
      Height = 21
      CalAlignment = dtaLeft
      Date = 36423.000000000000000000
      Time = 36423.000000000000000000
      DateFormat = dfShort
      DateMode = dmComboBox
      ImeName = '한국어(한글)'
      Kind = dtkDate
      ParseInput = False
      TabOrder = 5
    end
    object sped3: TSpinEdit
      Left = 173
      Top = 73
      Width = 40
      Height = 22
      MaxValue = 24
      MinValue = 1
      TabOrder = 6
      Value = 1
    end
    object sped4: TSpinEdit
      Left = 259
      Top = 73
      Width = 40
      Height = 22
      MaxValue = 24
      MinValue = 1
      TabOrder = 7
      Value = 1
    end
    object DTP4: TDateTimePicker
      Left = 69
      Top = 138
      Width = 97
      Height = 21
      CalAlignment = dtaLeft
      Date = 36423.000000000000000000
      Time = 36423.000000000000000000
      DateFormat = dfShort
      DateMode = dmComboBox
      ImeName = '한국어(한글)'
      Kind = dtkDate
      ParseInput = False
      TabOrder = 8
    end
    object sped5: TSpinEdit
      Left = 173
      Top = 138
      Width = 40
      Height = 22
      MaxValue = 24
      MinValue = 1
      TabOrder = 9
      Value = 1
    end
    object sped6: TSpinEdit
      Left = 259
      Top = 138
      Width = 40
      Height = 22
      MaxValue = 24
      MinValue = 1
      TabOrder = 10
      Value = 1
    end
    object DTP5: TDateTimePicker
      Left = 69
      Top = 165
      Width = 97
      Height = 21
      CalAlignment = dtaLeft
      Date = 36423.000000000000000000
      Time = 36423.000000000000000000
      DateFormat = dfShort
      DateMode = dmComboBox
      ImeName = '한국어(한글)'
      Kind = dtkDate
      ParseInput = False
      TabOrder = 11
    end
    object sped7: TSpinEdit
      Left = 173
      Top = 165
      Width = 40
      Height = 22
      MaxValue = 24
      MinValue = 1
      TabOrder = 12
      Value = 1
    end
    object sped8: TSpinEdit
      Left = 259
      Top = 165
      Width = 40
      Height = 22
      MaxValue = 24
      MinValue = 1
      TabOrder = 13
      Value = 1
    end
    object rdbtn1: TRadioButton
      Left = 9
      Top = 23
      Width = 82
      Height = 17
      Caption = '기본교육'
      Checked = True
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = '굴림체'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 14
      TabStop = True
    end
    object rdbtn2: TRadioButton
      Left = 9
      Top = 114
      Width = 82
      Height = 17
      Caption = '보충교육'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = '굴림체'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 15
    end
  end
  object GB_2: TGroupBox
    Left = 313
    Top = 167
    Width = 308
    Height = 105
    Caption = '[ 민방위대원연명부 조회조건 ]'
    TabOrder = 4
    Visible = False
    object Label1: TLabel
      Left = 30
      Top = 52
      Width = 56
      Height = 13
      Caption = '편성제대'
    end
    object DBLkCBX1: TDBLookupComboBox
      Left = 104
      Top = 48
      Width = 175
      Height = 21
      ImeName = '한국어(한글)'
      KeyField = 'CCD'
      ListField = 'CODNAME'
      ListSource = GADMCOS.DS036
      TabOrder = 0
      OnKeyDown = DBLkCBX1KeyDown
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 0
    Width = 644
    Height = 41
    Align = alTop
    TabOrder = 0
    object bbt_close: TBitBtn
      Left = 214
      Top = 8
      Width = 90
      Height = 25
      Caption = '종료(&X)'
      TabOrder = 2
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
    object bbt_Preview: TBitBtn
      Tag = 1
      Left = 21
      Top = 8
      Width = 90
      Height = 25
      Caption = '미리보기'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = '굴림체'
      Font.Style = []
      ParentFont = False
      TabOrder = 0
      OnClick = bbt_printClick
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
    object bbt_print: TBitBtn
      Tag = 2
      Left = 112
      Top = 8
      Width = 90
      Height = 25
      Caption = '인쇄(&P)'
      TabOrder = 1
      OnClick = bbt_printClick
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
  end
  object rg_1: TRadioGroup
    Left = 11
    Top = 60
    Width = 265
    Height = 337
    Caption = '[ 인쇄물선택 ]'
    Items.Strings = (
      '민방위대편성현황'
      '민방위대원연명부'
      '민방위대원편성통보서'
      '민방위대원교육훈련소집통지서'
      '민방위부대편성표'
      '민방위부서별명세서')
    TabOrder = 1
    OnClick = rg_1Click
  end
  object pl_Wait2: TPanel
    Left = 212
    Top = 178
    Width = 253
    Height = 56
    BevelInner = bvLowered
    BevelWidth = 2
    Color = 8421631
    TabOrder = 6
    Visible = False
    object Label17: TLabel
      Left = 77
      Top = 23
      Width = 161
      Height = 13
      Caption = '자료조회 중 입니다...'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = '굴림체'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Animate1: TAnimate
      Left = 17
      Top = 5
      Width = 48
      Height = 45
      Active = True
      CommonAVI = aviFindComputer
      StopFrame = 8
    end
  end
  object DS1: TDataSource
    DataSet = CDSet1
    Left = 160
    Top = 78
  end
  object CDSet1: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'EP1'
    OnCalcFields = CDSet1CalcFields
    Left = 202
    Top = 80
    object CDSet1TOTALCNT: TIntegerField
      FieldName = 'TOTALCNT'
    end
    object CDSet1APPCNT: TIntegerField
      FieldName = 'APPCNT'
    end
    object CDSet1NOAPCNT: TIntegerField
      FieldName = 'NOAPCNT'
    end
    object CDSet1DTE01: TIntegerField
      FieldName = 'DTE01'
    end
    object CDSet1DTE02: TIntegerField
      FieldName = 'DTE02'
    end
    object CDSet1DTE03: TIntegerField
      FieldName = 'DTE03'
    end
    object CDSet1DTE04: TIntegerField
      FieldName = 'DTE04'
    end
    object CDSet1DTE05: TIntegerField
      FieldName = 'DTE05'
    end
    object CDSet1YEARCNT: TIntegerField
      FieldName = 'YEARCNT'
    end
    object CDSet1CHEMCNT: TIntegerField
      FieldName = 'CHEMCNT'
    end
    object CDSet1Ca_DTE06: TIntegerField
      FieldKind = fkCalculated
      FieldName = 'Ca_DTE06'
      Calculated = True
    end
  end
  object EP1: TEnteraProvider
    SelectRPC.Attributes = [raIdempotent]
    SelectRPC.Index = 5
    SelectRPC.Name = 'gaa_sel_GAMILSET9520'
    SelectRPC.Params = <
      item
        DataType = dtInteger
        FieldType = ftInteger
        ParamName = 'Rows'
        ParamType = ptOutput
      end
      item
        DataType = dtInteger
        FieldType = ftInteger
        ParamName = 'TOTALCNT'
        ParamType = ptColumn
      end
      item
        DataType = dtInteger
        FieldType = ftInteger
        ParamName = 'APPCNT'
        ParamType = ptColumn
      end
      item
        DataType = dtInteger
        FieldType = ftInteger
        ParamName = 'NOAPCNT'
        ParamType = ptColumn
      end
      item
        DataType = dtInteger
        FieldType = ftInteger
        ParamName = 'DTE01'
        ParamType = ptColumn
      end
      item
        DataType = dtInteger
        FieldType = ftInteger
        ParamName = 'DTE02'
        ParamType = ptColumn
      end
      item
        DataType = dtInteger
        FieldType = ftInteger
        ParamName = 'DTE03'
        ParamType = ptColumn
      end
      item
        DataType = dtInteger
        FieldType = ftInteger
        ParamName = 'DTE04'
        ParamType = ptColumn
      end
      item
        DataType = dtInteger
        FieldType = ftInteger
        ParamName = 'DTE05'
        ParamType = ptColumn
      end
      item
        DataType = dtInteger
        FieldType = ftInteger
        ParamName = 'YEARCNT'
        ParamType = ptColumn
      end
      item
        DataType = dtInteger
        FieldType = ftInteger
        ParamName = 'CHEMCNT'
        ParamType = ptColumn
      end>
    Server = GADMCOS.EC31
    Left = 250
    Top = 78
  end
  object DS2: TDataSource
    Left = 160
    Top = 138
  end
  object DS3: TDataSource
    Left = 160
    Top = 198
  end
  object DS4: TDataSource
    Left = 162
    Top = 256
  end
  object DS5: TDataSource
    Left = 160
    Top = 304
  end
  object DS6: TDataSource
    DataSet = CDSet6
    Left = 160
    Top = 360
  end
  object CDSet2: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'EP2'
    OnCalcFields = CDSet2CalcFields
    Left = 202
    Top = 144
    object CDSet2ID: TStringField
      FieldName = 'ID'
    end
    object CDSet2MILSERVE_SDTE: TStringField
      FieldName = 'MILSERVE_SDTE'
    end
    object CDSet2MILSERVE_EDTE: TStringField
      FieldName = 'MILSERVE_EDTE'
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
    end
    object CDSet2MIN_IN_DTE: TStringField
      FieldName = 'MIN_IN_DTE'
      EditMask = '!9999-99-99;0; '
    end
    object CDSet2MIN_OUT_DTE: TStringField
      FieldName = 'MIN_OUT_DTE'
      EditMask = '!9999-99-99;0; '
    end
    object CDSet2CALL_MAN_IDTE: TStringField
      FieldName = 'CALL_MAN_IDTE'
    end
    object CDSet2CALL_MAN_ODTE: TStringField
      FieldName = 'CALL_MAN_ODTE'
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
    object CDSet2ADDR_ZIP: TStringField
      FieldName = 'ADDR_ZIP'
    end
    object CDSet2ADDR: TStringField
      FieldName = 'ADDR'
    end
    object CDSet2Lu_ADDR_ZIP: TStringField
      FieldKind = fkLookup
      FieldName = 'Lu_ADDR_ZIP'
      LookupDataSet = GADMCOS.CDSetZIP
      LookupKeyFields = 'ZIPCODE'
      LookupResultField = 'ZIPNM'
      KeyFields = 'ADDR_ZIP'
      Size = 100
      Lookup = True
    end
    object CDSet2Ca_ADDR_ZIP: TStringField
      FieldKind = fkCalculated
      FieldName = 'Ca_ADDR_ZIP'
      Size = 150
      Calculated = True
    end
    object CDSet2Lu_MIN_UNIT_CD: TStringField
      FieldKind = fkLookup
      FieldName = 'Lu_MIN_UNIT_CD'
      LookupDataSet = GADMCOS.CDSet036
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'MIN_UNIT_CD'
      Size = 50
      Lookup = True
    end
    object CDSet2NM: TStringField
      FieldName = 'NM'
    end
    object CDSet2SSN: TStringField
      FieldName = 'SSN'
      EditMask = '000000-0000000;0; '
    end
    object CDSet2DEPT_CD: TStringField
      FieldName = 'DEPT_CD'
    end
    object CDSet2Lu_DEPT_CD: TStringField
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
  object CDSet3: TClientDataSet
    Aggregates = <>
    Params = <>
    Left = 202
    Top = 198
  end
  object CDSet4: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'EP4'
    OnCalcFields = CDSet4CalcFields
    Left = 204
    Top = 256
    object CDSet4ID: TStringField
      FieldName = 'ID'
    end
    object CDSet4MILSERVE_SDTE: TStringField
      FieldName = 'MILSERVE_SDTE'
    end
    object CDSet4MILSERVE_EDTE: TStringField
      FieldName = 'MILSERVE_EDTE'
    end
    object CDSet4MIL_CLS_CD: TStringField
      FieldName = 'MIL_CLS_CD'
    end
    object CDSet4MIL_OJT_CD: TStringField
      FieldName = 'MIL_OJT_CD'
    end
    object CDSet4RK_CD: TStringField
      FieldName = 'RK_CD'
    end
    object CDSet4MIL_NO: TStringField
      FieldName = 'MIL_NO'
    end
    object CDSet4MILDIS_CLS_CD: TStringField
      FieldName = 'MILDIS_CLS_CD'
    end
    object CDSet4MIL_NO_CD: TStringField
      FieldName = 'MIL_NO_CD'
    end
    object CDSet4SRVCECLS_CD: TStringField
      FieldName = 'SRVCECLS_CD'
    end
    object CDSet4EXEMP_GRD: TStringField
      FieldName = 'EXEMP_GRD'
    end
    object CDSet4EXEMP_DTE: TStringField
      FieldName = 'EXEMP_DTE'
    end
    object CDSet4VET_CLS: TStringField
      FieldName = 'VET_CLS'
    end
    object CDSet4CALL_UNT_NM: TStringField
      FieldName = 'CALL_UNT_NM'
    end
    object CDSet4MIL_DIS_UNT: TStringField
      FieldName = 'MIL_DIS_UNT'
    end
    object CDSet4MIL_DIS_ORD: TStringField
      FieldName = 'MIL_DIS_ORD'
    end
    object CDSet4MIL_DIS_DUTY: TStringField
      FieldName = 'MIL_DIS_DUTY'
    end
    object CDSet4MIN_JOB_CD: TStringField
      FieldName = 'MIN_JOB_CD'
    end
    object CDSet4MIN_UNIT_CD: TStringField
      FieldName = 'MIN_UNIT_CD'
    end
    object CDSet4MIN_APP_YN: TStringField
      FieldName = 'MIN_APP_YN'
    end
    object CDSet4MIN_CHEM_YN: TStringField
      FieldName = 'MIN_CHEM_YN'
    end
    object CDSet4DTL_DEPT_NM: TStringField
      FieldName = 'DTL_DEPT_NM'
    end
    object CDSet4DONG_CD: TStringField
      FieldName = 'DONG_CD'
    end
    object CDSet4APP_JOBTYPE_CD: TStringField
      FieldName = 'APP_JOBTYPE_CD'
    end
    object CDSet4APP_LIC_CD: TStringField
      FieldName = 'APP_LIC_CD'
    end
    object CDSet4APP_LIC_ORG: TStringField
      FieldName = 'APP_LIC_ORG'
    end
    object CDSet4APP_LIC_YR: TStringField
      FieldName = 'APP_LIC_YR'
    end
    object CDSet4VET_IN_DTE: TStringField
      FieldName = 'VET_IN_DTE'
    end
    object CDSet4VET_OUT_DTE: TStringField
      FieldName = 'VET_OUT_DTE'
    end
    object CDSet4MIN_NEW_DTE: TStringField
      FieldName = 'MIN_NEW_DTE'
    end
    object CDSet4MIN_IN_DTE: TStringField
      FieldName = 'MIN_IN_DTE'
    end
    object CDSet4MIN_OUT_DTE: TStringField
      FieldName = 'MIN_OUT_DTE'
    end
    object CDSet4CALL_MAN_IDTE: TStringField
      FieldName = 'CALL_MAN_IDTE'
    end
    object CDSet4CALL_MAN_ODTE: TStringField
      FieldName = 'CALL_MAN_ODTE'
    end
    object CDSet4TEL: TStringField
      FieldName = 'TEL'
    end
    object CDSet4APP_LIC_NO: TStringField
      FieldName = 'APP_LIC_NO'
    end
    object CDSet4FLAG: TStringField
      FieldName = 'FLAG'
    end
    object CDSet4ADDR_ZIP: TStringField
      FieldName = 'ADDR_ZIP'
    end
    object CDSet4ADDR: TStringField
      FieldName = 'ADDR'
    end
    object CDSet4NM: TStringField
      FieldName = 'NM'
    end
    object CDSet4SSN: TStringField
      FieldName = 'SSN'
      EditMask = '000000-0000000;0; '
    end
    object CDSet4DEPT_CD: TStringField
      FieldName = 'DEPT_CD'
    end
    object CDSet4Ca_ADDR_ZIP: TStringField
      FieldKind = fkCalculated
      FieldName = 'Ca_ADDR_ZIP'
      Size = 200
      Calculated = True
    end
    object CDSet4Lu_ADDR_ZIP: TStringField
      FieldKind = fkLookup
      FieldName = 'Lu_ADDR_ZIP'
      LookupDataSet = GADMCOS.CDSetZIP
      LookupKeyFields = 'ZIPCODE'
      LookupResultField = 'ZIPNM'
      KeyFields = 'ADDR_ZIP'
      Size = 200
      Lookup = True
    end
    object CDSet4Lu_DEPT_CD: TStringField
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
  object CDSet5: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'EP5'
    Left = 202
    Top = 306
    object CDSet5ID: TStringField
      FieldName = 'ID'
    end
    object CDSet5MILSERVE_SDTE: TStringField
      FieldName = 'MILSERVE_SDTE'
    end
    object CDSet5MILSERVE_EDTE: TStringField
      FieldName = 'MILSERVE_EDTE'
    end
    object CDSet5MIL_CLS_CD: TStringField
      FieldName = 'MIL_CLS_CD'
    end
    object CDSet5MIL_OJT_CD: TStringField
      FieldName = 'MIL_OJT_CD'
    end
    object CDSet5RK_CD: TStringField
      FieldName = 'RK_CD'
    end
    object CDSet5MIL_NO: TStringField
      FieldName = 'MIL_NO'
    end
    object CDSet5MILDIS_CLS_CD: TStringField
      FieldName = 'MILDIS_CLS_CD'
    end
    object CDSet5MIL_NO_CD: TStringField
      FieldName = 'MIL_NO_CD'
    end
    object CDSet5SRVCECLS_CD: TStringField
      FieldName = 'SRVCECLS_CD'
    end
    object CDSet5EXEMP_GRD: TStringField
      FieldName = 'EXEMP_GRD'
    end
    object CDSet5EXEMP_DTE: TStringField
      FieldName = 'EXEMP_DTE'
    end
    object CDSet5VET_CLS: TStringField
      FieldName = 'VET_CLS'
    end
    object CDSet5CALL_UNT_NM: TStringField
      FieldName = 'CALL_UNT_NM'
    end
    object CDSet5MIL_DIS_UNT: TStringField
      FieldName = 'MIL_DIS_UNT'
    end
    object CDSet5MIL_DIS_ORD: TStringField
      FieldName = 'MIL_DIS_ORD'
    end
    object CDSet5MIL_DIS_DUTY: TStringField
      FieldName = 'MIL_DIS_DUTY'
    end
    object CDSet5MIN_JOB_CD: TStringField
      FieldName = 'MIN_JOB_CD'
    end
    object CDSet5MIN_UNIT_CD: TStringField
      FieldName = 'MIN_UNIT_CD'
    end
    object CDSet5MIN_APP_YN: TStringField
      FieldName = 'MIN_APP_YN'
    end
    object CDSet5MIN_CHEM_YN: TStringField
      FieldName = 'MIN_CHEM_YN'
    end
    object CDSet5DTL_DEPT_NM: TStringField
      FieldName = 'DTL_DEPT_NM'
    end
    object CDSet5DONG_CD: TStringField
      FieldName = 'DONG_CD'
    end
    object CDSet5APP_JOBTYPE_CD: TStringField
      FieldName = 'APP_JOBTYPE_CD'
    end
    object CDSet5APP_LIC_CD: TStringField
      FieldName = 'APP_LIC_CD'
    end
    object CDSet5APP_LIC_ORG: TStringField
      FieldName = 'APP_LIC_ORG'
    end
    object CDSet5APP_LIC_YR: TStringField
      FieldName = 'APP_LIC_YR'
    end
    object CDSet5VET_IN_DTE: TStringField
      FieldName = 'VET_IN_DTE'
    end
    object CDSet5VET_OUT_DTE: TStringField
      FieldName = 'VET_OUT_DTE'
    end
    object CDSet5MIN_NEW_DTE: TStringField
      FieldName = 'MIN_NEW_DTE'
    end
    object CDSet5MIN_IN_DTE: TStringField
      FieldName = 'MIN_IN_DTE'
    end
    object CDSet5MIN_OUT_DTE: TStringField
      FieldName = 'MIN_OUT_DTE'
    end
    object CDSet5CALL_MAN_IDTE: TStringField
      FieldName = 'CALL_MAN_IDTE'
    end
    object CDSet5CALL_MAN_ODTE: TStringField
      FieldName = 'CALL_MAN_ODTE'
    end
    object CDSet5TEL: TStringField
      FieldName = 'TEL'
    end
    object CDSet5APP_LIC_NO: TStringField
      FieldName = 'APP_LIC_NO'
    end
    object CDSet5FLAG: TStringField
      FieldName = 'FLAG'
    end
    object CDSet5ADDR_ZIP: TStringField
      FieldName = 'ADDR_ZIP'
    end
    object CDSet5ADDR: TStringField
      FieldName = 'ADDR'
    end
    object CDSet5NM: TStringField
      FieldName = 'NM'
    end
    object CDSet5SSN: TStringField
      FieldName = 'SSN'
    end
    object CDSet5DEPT_CD: TStringField
      FieldName = 'DEPT_CD'
    end
    object CDSet5Lu_MIN_UNIT_CD: TStringField
      FieldKind = fkLookup
      FieldName = 'Lu_MIN_UNIT_CD'
      LookupDataSet = GADMCOS.CDSet036
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'MIN_UNIT_CD'
      Size = 50
      Lookup = True
    end
  end
  object CDSet6: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'EP6'
    OnCalcFields = CDSet6CalcFields
    Left = 202
    Top = 354
    object CDSet6ID: TStringField
      FieldName = 'ID'
    end
    object CDSet6MILSERVE_SDTE: TStringField
      FieldName = 'MILSERVE_SDTE'
    end
    object CDSet6MILSERVE_EDTE: TStringField
      FieldName = 'MILSERVE_EDTE'
    end
    object CDSet6MIL_CLS_CD: TStringField
      FieldName = 'MIL_CLS_CD'
    end
    object CDSet6MIL_OJT_CD: TStringField
      FieldName = 'MIL_OJT_CD'
    end
    object CDSet6RK_CD: TStringField
      FieldName = 'RK_CD'
    end
    object CDSet6MIL_NO: TStringField
      FieldName = 'MIL_NO'
    end
    object CDSet6MILDIS_CLS_CD: TStringField
      FieldName = 'MILDIS_CLS_CD'
    end
    object CDSet6MIL_NO_CD: TStringField
      FieldName = 'MIL_NO_CD'
    end
    object CDSet6SRVCECLS_CD: TStringField
      FieldName = 'SRVCECLS_CD'
    end
    object CDSet6EXEMP_GRD: TStringField
      FieldName = 'EXEMP_GRD'
    end
    object CDSet6EXEMP_DTE: TStringField
      FieldName = 'EXEMP_DTE'
    end
    object CDSet6VET_CLS: TStringField
      FieldName = 'VET_CLS'
    end
    object CDSet6CALL_UNT_NM: TStringField
      FieldName = 'CALL_UNT_NM'
    end
    object CDSet6MIL_DIS_UNT: TStringField
      FieldName = 'MIL_DIS_UNT'
    end
    object CDSet6MIL_DIS_ORD: TStringField
      FieldName = 'MIL_DIS_ORD'
    end
    object CDSet6MIL_DIS_DUTY: TStringField
      FieldName = 'MIL_DIS_DUTY'
    end
    object CDSet6MIN_JOB_CD: TStringField
      FieldName = 'MIN_JOB_CD'
    end
    object CDSet6MIN_UNIT_CD: TStringField
      FieldName = 'MIN_UNIT_CD'
    end
    object CDSet6MIN_APP_YN: TStringField
      FieldName = 'MIN_APP_YN'
    end
    object CDSet6MIN_CHEM_YN: TStringField
      FieldName = 'MIN_CHEM_YN'
    end
    object CDSet6DTL_DEPT_NM: TStringField
      FieldName = 'DTL_DEPT_NM'
    end
    object CDSet6DONG_CD: TStringField
      FieldName = 'DONG_CD'
    end
    object CDSet6APP_JOBTYPE_CD: TStringField
      FieldName = 'APP_JOBTYPE_CD'
    end
    object CDSet6APP_LIC_CD: TStringField
      FieldName = 'APP_LIC_CD'
    end
    object CDSet6APP_LIC_ORG: TStringField
      FieldName = 'APP_LIC_ORG'
    end
    object CDSet6APP_LIC_YR: TStringField
      FieldName = 'APP_LIC_YR'
    end
    object CDSet6VET_IN_DTE: TStringField
      FieldName = 'VET_IN_DTE'
    end
    object CDSet6VET_OUT_DTE: TStringField
      FieldName = 'VET_OUT_DTE'
    end
    object CDSet6MIN_NEW_DTE: TStringField
      FieldName = 'MIN_NEW_DTE'
    end
    object CDSet6MIN_IN_DTE: TStringField
      FieldName = 'MIN_IN_DTE'
    end
    object CDSet6MIN_OUT_DTE: TStringField
      FieldName = 'MIN_OUT_DTE'
    end
    object CDSet6CALL_MAN_IDTE: TStringField
      FieldName = 'CALL_MAN_IDTE'
    end
    object CDSet6CALL_MAN_ODTE: TStringField
      FieldName = 'CALL_MAN_ODTE'
    end
    object CDSet6TEL: TStringField
      FieldName = 'TEL'
    end
    object CDSet6APP_LIC_NO: TStringField
      FieldName = 'APP_LIC_NO'
    end
    object CDSet6FLAG: TStringField
      FieldName = 'FLAG'
    end
    object CDSet6ADDR_ZIP: TStringField
      FieldName = 'ADDR_ZIP'
    end
    object CDSet6ADDR: TStringField
      FieldName = 'ADDR'
    end
    object CDSet6NM: TStringField
      FieldName = 'NM'
    end
    object CDSet6SSN: TStringField
      FieldName = 'SSN'
    end
    object CDSet6DEPT_CD: TStringField
      FieldName = 'DEPT_CD'
    end
    object CDSet6Lu_MIN_UNIT_CD: TStringField
      FieldKind = fkLookup
      FieldName = 'Lu_MIN_UNIT_CD'
      LookupDataSet = GADMCOS.CDSet036
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'MIN_UNIT_CD'
      Size = 50
      Lookup = True
    end
    object CDSet6Lu_ADDR_ZIP: TStringField
      FieldKind = fkLookup
      FieldName = 'Lu_ADDR_ZIP'
      LookupDataSet = GADMCOS.CDSetZIP
      LookupKeyFields = 'ZIPCODE'
      LookupResultField = 'ZIPNM'
      KeyFields = 'ADDR_ZIP'
      Size = 100
      Lookup = True
    end
    object CDSet6Lu_DEPT_CD: TStringField
      FieldKind = fkLookup
      FieldName = 'Lu_DEPT_CD'
      LookupDataSet = GADMCOS.CDSet099
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'DEPT_CD'
      Size = 50
      Lookup = True
    end
    object CDSet6Ca_ADDR_ZIP: TStringField
      FieldKind = fkCalculated
      FieldName = 'Ca_ADDR_ZIP'
      Size = 200
      Calculated = True
    end
  end
  object EP2: TEnteraProvider
    SelectRPC.Attributes = [raIdempotent]
    SelectRPC.Index = 6
    SelectRPC.Name = 'gaa_sel_GAMILSET9521'
    SelectRPC.Params = <
      item
        DataType = dtString
        FieldName = 'A.MIN_UNIT_CD'
        FieldSize = 20
        FieldType = ftString
        ParamName = 'iMIN_UNIT_CD'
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
        ParamName = 'FLAG'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'ADDR_ZIP'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'ADDR'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'NM'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'SSN'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'DEPT_CD'
        ParamType = ptColumn
      end>
    Server = GADMCOS.EC31
    Left = 250
    Top = 138
  end
  object EP3: TEnteraProvider
    Server = GADMCOS.EC31
    Left = 250
    Top = 198
  end
  object EP4: TEnteraProvider
    SelectRPC.Attributes = [raIdempotent]
    SelectRPC.Index = 7
    SelectRPC.Name = 'gaa_sel_GAMILSET9523'
    SelectRPC.Params = <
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
        ParamName = 'FLAG'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'ADDR_ZIP'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'ADDR'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'NM'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'SSN'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'DEPT_CD'
        ParamType = ptColumn
      end>
    Server = GADMCOS.EC31
    Left = 254
    Top = 258
  end
  object EP5: TEnteraProvider
    SelectRPC.Attributes = [raIdempotent]
    SelectRPC.Index = 23
    SelectRPC.Name = 'gaa_sel_GAMILSET9524'
    SelectRPC.Params = <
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
        ParamName = 'FLAG'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'ADDR_ZIP'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'ADDR'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'NM'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'SSN'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'DEPT_CD'
        ParamType = ptColumn
      end>
    Server = GADMCOS.EC31
    Left = 250
    Top = 306
  end
  object EP6: TEnteraProvider
    SelectRPC.Attributes = [raIdempotent]
    SelectRPC.Index = 24
    SelectRPC.Name = 'gaa_sel_GAMILSET9525'
    SelectRPC.Params = <
      item
        DataType = dtString
        FieldName = 'B.DEPT_CD'
        FieldSize = 20
        FieldType = ftString
        ParamName = 'iDEPT_CD'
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
        ParamName = 'FLAG'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'ADDR_ZIP'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'ADDR'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'NM'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'SSN'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'DEPT_CD'
        ParamType = ptColumn
      end>
    Server = GADMCOS.EC31
    Left = 250
    Top = 362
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
    OnCalcFields = CDSetnmCalcFields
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
    object CDSetnmCa_ZIPCODE: TStringField
      FieldKind = fkCalculated
      FieldName = 'Ca_ZIPCODE'
      Size = 200
      Calculated = True
    end
  end
  object DSnm: TDataSource
    DataSet = CDSetnm
    Left = 546
    Top = 46
  end
end
