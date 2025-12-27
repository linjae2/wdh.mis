object GC7130S: TGC7130S
  Left = 195
  Top = 109
  Width = 696
  Height = 406
  Caption = 'GC7130S - 자산이동등록'
  Color = clBtnFace
  Font.Charset = HANGEUL_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = '굴림체'
  Font.Style = []
  OldCreateOrder = True
  OnClose = FormClose
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 688
    Height = 65
    Align = alTop
    TabOrder = 0
    object Label1: TLabel
      Left = 16
      Top = 32
      Width = 56
      Height = 13
      Caption = '관리번호'
    end
    object Label2: TLabel
      Left = 304
      Top = 8
      Width = 56
      Height = 13
      Caption = '이동일자'
    end
    object Label9: TLabel
      Left = 154
      Top = 36
      Width = 21
      Height = 13
      Caption = ' - '
    end
    object Label16: TLabel
      Left = 16
      Top = 8
      Width = 56
      Height = 13
      Caption = '관리부서'
    end
    object Edit1: TEdit
      Left = 80
      Top = 32
      Width = 73
      Height = 21
      ImeName = '한국어(한글)'
      TabOrder = 0
    end
    object DTP1: TDateTimePicker
      Left = 368
      Top = 8
      Width = 97
      Height = 21
      CalAlignment = dtaLeft
      Date = 36077.641108217590000000
      Time = 36077.641108217590000000
      DateFormat = dfShort
      DateMode = dmComboBox
      ImeName = '한국어(한글)'
      Kind = dtkDate
      ParseInput = False
      TabOrder = 1
    end
    object Edit2: TEdit
      Left = 177
      Top = 32
      Width = 65
      Height = 21
      ImeName = '한국어(한글)'
      TabOrder = 2
    end
    object Panel4: TPanel
      Left = 160
      Top = 8
      Width = 121
      Height = 21
      BevelOuter = bvLowered
      TabOrder = 3
    end
    object BitBtnSel: TBitBtn
      Left = 600
      Top = 8
      Width = 75
      Height = 25
      Caption = '조회'
      TabOrder = 4
      OnClick = BitBtnSelClick
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 65
    Width = 688
    Height = 258
    Align = alClient
    TabOrder = 1
    object CheckBox1: TCheckBox
      Left = 16
      Top = 16
      Width = 97
      Height = 17
      Caption = '부서변경'
      TabOrder = 0
    end
    object CheckBox2: TCheckBox
      Left = 136
      Top = 16
      Width = 97
      Height = 17
      Caption = '위치변경'
      TabOrder = 1
    end
    object CheckBox3: TCheckBox
      Left = 264
      Top = 16
      Width = 97
      Height = 17
      Caption = '계정변경'
      TabOrder = 2
    end
    object GroupBox1: TGroupBox
      Left = 40
      Top = 40
      Width = 257
      Height = 201
      Caption = 'FROM'
      TabOrder = 3
      object Label3: TLabel
        Left = 16
        Top = 152
        Width = 28
        Height = 13
        Caption = '계정'
      end
      object Label5: TLabel
        Left = 16
        Top = 24
        Width = 28
        Height = 13
        Caption = '부서'
      end
      object Label10: TLabel
        Left = 16
        Top = 64
        Width = 28
        Height = 13
        Caption = '건물'
      end
      object Label11: TLabel
        Left = 16
        Top = 88
        Width = 28
        Height = 13
        Caption = '층수'
      end
      object Label12: TLabel
        Left = 16
        Top = 112
        Width = 28
        Height = 13
        Caption = '위치'
      end
      object StaticText1: TStaticText
        Left = 48
        Top = 64
        Width = 81
        Height = 17
        AutoSize = False
        BorderStyle = sbsSunken
        Caption = '소아병원'
        TabOrder = 0
      end
      object StaticText2: TStaticText
        Left = 48
        Top = 88
        Width = 49
        Height = 17
        Alignment = taCenter
        AutoSize = False
        BorderStyle = sbsSunken
        Caption = '1'
        TabOrder = 1
      end
      object StaticText3: TStaticText
        Left = 48
        Top = 112
        Width = 121
        Height = 17
        AutoSize = False
        BorderStyle = sbsSunken
        Caption = '109호'
        TabOrder = 2
      end
      object Panel5: TPanel
        Left = 128
        Top = 24
        Width = 105
        Height = 21
        BevelOuter = bvLowered
        Caption = '경리과'
        TabOrder = 3
      end
      object Panel7: TPanel
        Left = 120
        Top = 152
        Width = 121
        Height = 21
        BevelOuter = bvLowered
        TabOrder = 4
      end
      object Panel10: TPanel
        Left = 48
        Top = 152
        Width = 65
        Height = 21
        BevelOuter = bvLowered
        TabOrder = 5
      end
      object Panel9: TPanel
        Left = 48
        Top = 24
        Width = 65
        Height = 21
        BevelOuter = bvLowered
        TabOrder = 6
      end
    end
    object GroupBox2: TGroupBox
      Left = 384
      Top = 40
      Width = 257
      Height = 201
      Caption = 'TO'
      TabOrder = 4
      object Label4: TLabel
        Left = 16
        Top = 24
        Width = 28
        Height = 13
        Caption = '부서'
      end
      object Label6: TLabel
        Left = 16
        Top = 64
        Width = 28
        Height = 13
        Caption = '건물'
      end
      object Label7: TLabel
        Left = 16
        Top = 88
        Width = 28
        Height = 13
        Caption = '층수'
      end
      object Label8: TLabel
        Left = 16
        Top = 112
        Width = 28
        Height = 13
        Caption = '위치'
      end
      object Label13: TLabel
        Left = 16
        Top = 152
        Width = 28
        Height = 13
        Caption = '계정'
      end
      object Edit3: TEdit
        Left = 48
        Top = 112
        Width = 121
        Height = 21
        ImeName = '한국어(한글)'
        TabOrder = 0
      end
      object ComboBox7: TComboBox
        Left = 48
        Top = 88
        Width = 49
        Height = 21
        ImeName = '한국어(한글)'
        ItemHeight = 13
        Items.Strings = (
          '1'
          '2'
          '3'
          '4'
          'B1')
        TabOrder = 1
        Text = 'B1'
      end
      object Panel6: TPanel
        Left = 128
        Top = 24
        Width = 105
        Height = 21
        BevelOuter = bvLowered
        Caption = '총무과'
        TabOrder = 2
      end
      object Panel8: TPanel
        Left = 128
        Top = 152
        Width = 113
        Height = 21
        BevelOuter = bvLowered
        TabOrder = 3
      end
      object DBLCBox13: TDBLookupComboBox
        Left = 48
        Top = 64
        Width = 81
        Height = 21
        DataSource = DS1
        ImeName = '한국어(한글)'
        KeyField = 'CCD'
        ListField = 'CODNAME'
        ListSource = GCCmnDMS.DS13
        TabOrder = 4
      end
      object DBLCBoxCU: TDBLookupComboBox
        Left = 48
        Top = 24
        Width = 73
        Height = 21
        DataSource = DS1
        ImeName = '한국어(한글)'
        KeyField = 'DEPT_CD'
        ListField = 'DEPT_NM'
        ListSource = GCCmnDMS.DSCU
        TabOrder = 5
      end
      object DBLCBoxAC: TDBLookupComboBox
        Left = 48
        Top = 152
        Width = 73
        Height = 21
        DataSource = DS1
        ImeName = '한국어(한글)'
        KeyField = 'ACCT_CD'
        ListField = 'ACCT_NM'
        ListSource = GCCmnDMS.DSAC
        TabOrder = 6
      end
    end
    object BitBtn5: TBitBtn
      Left = 312
      Top = 120
      Width = 57
      Height = 49
      TabOrder = 5
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000120B0000120B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
        3333333333333333333333333333333333333333333333333333333333333333
        3333333333333333333333333333333333333333333FF3333333333333003333
        3333333333773FF3333333333309003333333333337F773FF333333333099900
        33333FFFFF7F33773FF30000000999990033777777733333773F099999999999
        99007FFFFFFF33333F7700000009999900337777777F333F7733333333099900
        33333333337F3F77333333333309003333333333337F77333333333333003333
        3333333333773333333333333333333333333333333333333333333333333333
        3333333333333333333333333333333333333333333333333333}
      NumGlyphs = 2
    end
  end
  object Panel3: TPanel
    Left = 0
    Top = 323
    Width = 688
    Height = 56
    Align = alBottom
    TabOrder = 2
    object BitBtnSav: TBitBtn
      Left = 520
      Top = 16
      Width = 75
      Height = 25
      Caption = '저장'
      TabOrder = 0
    end
    object BitBtnUnd: TBitBtn
      Left = 440
      Top = 16
      Width = 75
      Height = 25
      Caption = '취소'
      TabOrder = 1
    end
    object BitBtnEnd: TBitBtn
      Left = 600
      Top = 16
      Width = 75
      Height = 25
      Caption = '종료'
      TabOrder = 2
      OnClick = BitBtnEndClick
    end
  end
  object DBLCBoxCUFA: TDBLookupComboBox
    Left = 80
    Top = 8
    Width = 73
    Height = 21
    ImeName = '한국어(한글)'
    KeyField = 'COST_UNT'
    ListField = 'DEPT_NM'
    ListSource = GCCmnDMS.DSCUFA
    TabOrder = 3
  end
  object EP7130_1: TEnteraProvider
    DeleteRPC.Index = 316
    DeleteRPC.Params = <
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'HOSPI'
        ParamType = ptOldValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'FIS_YR'
        ParamType = ptOldValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'QUARTER'
        ParamType = ptOldValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'ISSUE_DTE'
        ParamType = ptOldValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'SLPNO'
        ParamType = ptOldValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'ROWNO'
        ParamType = ptOldValue
      end>
    InsertRPC.Index = 166
    InsertRPC.Params = <
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'HOSPI'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'FIS_YR'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'QUARTER'
        ParamType = ptNewValue
      end
      item
        DataType = dtInteger
        FieldType = ftInteger
        ParamName = 'BOOK_NO'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'SEQNO'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'ISSUE_DTE'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'REGDTE'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'REG_USR'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'VALID'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'TAXBIL_CD'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'BUY_YN'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'VENDOR_CD'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'MTR_CLS_CD'
        ParamType = ptNewValue
      end
      item
        DataType = dtFloat
        FieldType = ftFloat
        ParamName = 'SUP_MONY'
        ParamType = ptNewValue
      end
      item
        DataType = dtFloat
        FieldType = ftFloat
        ParamName = 'TAX'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'SLPNO'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'ROWNO'
        ParamType = ptNewValue
      end>
    SelectRPC.Attributes = [raIdempotent]
    SelectRPC.Index = 50
    SelectRPC.Name = 'gca_sel_GCFXMVDT'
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
        ParamName = 'MGTNO'
        ParamType = ptColumn
      end
      item
        FieldSize = 20
        FieldType = ftString
        ParamName = 'MV_DTE'
        ParamType = ptColumn
      end
      item
        FieldSize = 20
        FieldType = ftString
        ParamName = 'REGDTE'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'REG_USR'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'FROM_COST_UNT'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'TO_COST_UNT'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'FROM_OBJECT_PLACE'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'TO_OBJECT_PLACE'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'CHK_YN'
        ParamType = ptColumn
      end>
    Server = GC7DMS.ECGC7
    UpdateRPC.Index = 241
    UpdateRPC.Params = <
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'REGDTE'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'REG_USR'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'VALID'
        ParamType = ptNewValue
      end
      item
        DataType = dtInteger
        FieldType = ftInteger
        ParamName = 'BOOK_NO'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'SEQNO'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'MTR_CLS_CD'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'TAXBIL_CD'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'BUY_YN'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'VENDOR_CD'
        ParamType = ptNewValue
      end
      item
        DataType = dtFloat
        FieldType = ftFloat
        ParamName = 'SUP_MONY'
        ParamType = ptNewValue
      end
      item
        DataType = dtFloat
        FieldType = ftFloat
        ParamName = 'TAX'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'HOSPI'
        ParamType = ptOldValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'FIS_YR'
        ParamType = ptOldValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'QUARTER'
        ParamType = ptOldValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'ISSUE_DTE'
        ParamType = ptOldValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'SLPNO'
        ParamType = ptOldValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'ROWNO'
        ParamType = ptOldValue
      end>
    Left = 384
    Top = 73
  end
  object CDSet1: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'EP7130_1'
    Left = 416
    Top = 73
  end
  object DS1: TDataSource
    DataSet = CDSet1
    Left = 448
    Top = 73
  end
end
