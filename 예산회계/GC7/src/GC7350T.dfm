object GC7350S: TGC7350S
  Left = 27
  Top = 112
  Width = 900
  Height = 600
  Caption = 'GC7350S - 월말불용처분 감가상각누계명세'
  Color = clBtnFace
  Font.Charset = HANGEUL_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = '굴림체'
  Font.Style = []
  FormStyle = fsMDIChild
  OldCreateOrder = True
  Position = poDefault
  Scaled = False
  Visible = True
  OnClose = FormClose
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 892
    Height = 88
    Align = alTop
    TabOrder = 0
    object Label1: TLabel
      Left = 16
      Top = 16
      Width = 56
      Height = 13
      Caption = '관리부서'
    end
    object Label2: TLabel
      Left = 24
      Top = 48
      Width = 56
      Height = 13
      Caption = '회계년월'
    end
    object Label4: TLabel
      Left = 240
      Top = 16
      Width = 56
      Height = 13
      Caption = '계정과목'
      Visible = False
    end
    object Label5: TLabel
      Left = 240
      Top = 51
      Width = 56
      Height = 13
      Caption = '처분일자'
      Visible = False
    end
    object Label6: TLabel
      Left = 414
      Top = 51
      Width = 21
      Height = 13
      Caption = ' - '
      Visible = False
    end
    object DTP1: TDateTimePicker
      Left = 312
      Top = 46
      Width = 97
      Height = 21
      CalAlignment = dtaLeft
      Date = 36161.358601157410000000
      Time = 36161.358601157410000000
      DateFormat = dfShort
      DateMode = dmComboBox
      ImeName = '한국어(한글)'
      Kind = dtkDate
      ParseInput = False
      TabOrder = 0
      Visible = False
    end
    object DTP2: TDateTimePicker
      Left = 442
      Top = 47
      Width = 97
      Height = 21
      CalAlignment = dtaLeft
      Date = 36161.358840740740000000
      Time = 36161.358840740740000000
      DateFormat = dfShort
      DateMode = dmComboBox
      ImeName = '한국어(한글)'
      Kind = dtkDate
      ParseInput = False
      TabOrder = 1
      Visible = False
    end
    object DBLLBoxAC: TDBLookupListBox
      Left = 312
      Top = 8
      Width = 121
      Height = 30
      ImeName = '한국어(한글)'
      KeyField = 'ACCT_CD'
      ListField = 'ACCT_NM'
      ListSource = GCCmnDMS.DSAC
      TabOrder = 2
      Visible = False
      OnKeyPress = EnterKeyPress
    end
    object MEdit1: TMaskEdit
      Left = 88
      Top = 40
      Width = 57
      Height = 21
      EditMask = '9999-99;0;_'
      ImeName = '한국어(한글)'
      MaxLength = 7
      TabOrder = 3
      Text = '199906'
      OnKeyPress = EnterKeyPress
    end
    object DBLCBoxCUFA: TDBLookupComboBox
      Left = 80
      Top = 8
      Width = 129
      Height = 21
      ImeName = '한국어(한글)'
      KeyField = 'COST_UNT'
      ListField = 'DEPT_NM'
      ListSource = GCCmnDMS.DSCUFA
      TabOrder = 4
      OnKeyPress = EnterKeyPress
    end
    object BitBtnSel: TBitBtn
      Left = 800
      Top = 16
      Width = 75
      Height = 25
      Caption = '조회'
      TabOrder = 5
      OnClick = BitBtnSelClick
      OnKeyPress = EnterKeyPress
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 88
    Width = 892
    Height = 424
    Align = alClient
    TabOrder = 1
    object DBGrid2: TDBGrid
      Left = 1
      Top = 1
      Width = 890
      Height = 453
      DataSource = DS1
      ImeName = '한국어(한글)'
      Options = [dgEditing, dgAlwaysShowEditor, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
      ReadOnly = True
      TabOrder = 0
      TitleFont.Charset = HANGEUL_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -13
      TitleFont.Name = '굴림체'
      TitleFont.Style = []
      OnKeyPress = EnterKeyPress
      Columns = <
        item
          Expanded = False
          FieldName = 'ACCT_CD'
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'MGTNO'
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'SEQNO'
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'MODEL_NM'
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'YEARS'
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'ACQ_PRC'
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'DEAL_DTE'
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'DEAL_MONY'
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'CaDPRC_SUM'
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'CaPL'
          Visible = True
        end>
    end
  end
  object Panel3: TPanel
    Left = 0
    Top = 512
    Width = 892
    Height = 61
    Align = alBottom
    TabOrder = 2
    object BitBtnPri: TBitBtn
      Left = 720
      Top = 16
      Width = 75
      Height = 25
      Caption = '출력'
      TabOrder = 0
      OnClick = BitBtnPriClick
    end
    object BitBtnEnd: TBitBtn
      Left = 800
      Top = 16
      Width = 75
      Height = 25
      Caption = '종료'
      TabOrder = 1
      OnClick = BitBtnEndClick
    end
  end
  object EP7350_1: TEnteraProvider
    SelectRPC.Attributes = [raIdempotent]
    SelectRPC.Index = 36
    SelectRPC.Name = 'gca_sel_GCFXASDT1'
    SelectRPC.Params = <
      item
        DataType = dtString
        FieldName = 'COST_UNT'
        FieldSize = 20
        FieldType = ftString
        ParamName = 'iCOST_UNT'
        ParamType = ptInput
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'iFIS_MONTH'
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
        ParamName = 'MGTNO'
        ParamType = ptColumn
      end
      item
        DataType = dtInteger
        FieldType = ftInteger
        ParamName = 'SEQNO'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'ACCT_CD'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 60
        FieldType = ftString
        ParamName = 'MODEL_NM'
        ParamType = ptColumn
      end
      item
        DataType = dtDouble
        FieldType = ftFloat
        ParamName = 'ACQ_PRC'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'YEARS'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'DEAL_DTE'
        ParamType = ptColumn
      end
      item
        DataType = dtDouble
        FieldType = ftFloat
        ParamName = 'DEAL_MONY'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'DEAL_CTNT_CD'
        ParamType = ptColumn
      end
      item
        DataType = dtDouble
        FieldType = ftFloat
        ParamName = 'REMAINDER'
        ParamType = ptColumn
      end
      item
        DataType = dtDouble
        FieldType = ftFloat
        ParamName = 'PRE_DPRC_SUM'
        ParamType = ptColumn
      end
      item
        DataType = dtDouble
        FieldType = ftFloat
        ParamName = 'YR_DPRC_SUM'
        ParamType = ptColumn
      end>
    Server = GC7DMS.ECGC7
    Left = 40
    Top = 121
  end
  object CDSet1: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'EP7350_1'
    OnCalcFields = CDSet1CalcFields
    Left = 88
    Top = 121
    object CDSet1ACCT_CD: TStringField
      DisplayLabel = '계정코드'
      DisplayWidth = 9
      FieldName = 'ACCT_CD'
    end
    object CDSet1MGTNO: TStringField
      DisplayLabel = '관리번호'
      DisplayWidth = 9
      FieldName = 'MGTNO'
    end
    object CDSet1SEQNO: TIntegerField
      DisplayLabel = '번호'
      DisplayWidth = 4
      FieldName = 'SEQNO'
    end
    object CDSet1MODEL_NM: TStringField
      DisplayLabel = '물품명'
      DisplayWidth = 23
      FieldName = 'MODEL_NM'
      Size = 60
    end
    object CDSet1YEARS: TStringField
      Alignment = taRightJustify
      DisplayLabel = '년수'
      DisplayWidth = 2
      FieldName = 'YEARS'
    end
    object CDSet1ACQ_PRC: TFloatField
      DisplayLabel = '취득금액'
      DisplayWidth = 15
      FieldName = 'ACQ_PRC'
      currency = True
    end
    object CDSet1DEAL_DTE: TStringField
      DisplayLabel = '처분일자'
      DisplayWidth = 10
      FieldName = 'DEAL_DTE'
      EditMask = '9999-99-99;0;'
    end
    object CDSet1DEAL_MONY: TFloatField
      DisplayLabel = '처분금액'
      DisplayWidth = 12
      FieldName = 'DEAL_MONY'
      currency = True
    end
    object CDSet1CaDPRC_SUM: TFloatField
      DisplayLabel = '감가상각누계'
      DisplayWidth = 15
      FieldKind = fkCalculated
      FieldName = 'CaDPRC_SUM'
      currency = True
      Calculated = True
    end
    object CDSet1CaPL: TFloatField
      DisplayLabel = '처분손익'
      DisplayWidth = 14
      FieldKind = fkCalculated
      FieldName = 'CaPL'
      currency = True
      Calculated = True
    end
    object CDSet1DEAL_CTNT_CD: TStringField
      DisplayLabel = '처분내역코드'
      DisplayWidth = 10
      FieldName = 'DEAL_CTNT_CD'
      Visible = False
    end
    object CDSet1LuDCC: TStringField
      DisplayLabel = '처분내역'
      FieldKind = fkLookup
      FieldName = 'LuDCC'
      LookupDataSet = GCCmnDMS.CDSet17
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'DEAL_CTNT_CD'
      Lookup = True
    end
    object CDSet1REMAINDER: TFloatField
      DisplayLabel = '잔액'
      DisplayWidth = 15
      FieldName = 'REMAINDER'
      Visible = False
    end
    object CDSet1PRE_DPRC_SUM: TFloatField
      DisplayLabel = '기초상각비'
      DisplayWidth = 15
      FieldName = 'PRE_DPRC_SUM'
      Visible = False
    end
    object CDSet1YR_DPRC_SUM: TFloatField
      DisplayLabel = '당기상각비'
      DisplayWidth = 15
      FieldName = 'YR_DPRC_SUM'
      Visible = False
    end
  end
  object DS1: TDataSource
    DataSet = CDSet1
    Left = 144
    Top = 121
  end
end
