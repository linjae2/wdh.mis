object GC7120S: TGC7120S
  Left = 95
  Top = 109
  Width = 900
  Height = 600
  Caption = 'GC7120S - 변경사항등록(운용부서등록)'
  Color = clBtnFace
  Font.Charset = HANGEUL_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = '굴림체'
  Font.Style = []
  FormStyle = fsMDIChild
  OldCreateOrder = True
  Position = poDefault
  Visible = True
  OnClose = FormClose
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 892
    Height = 73
    Align = alTop
    TabOrder = 0
    object Label12: TLabel
      Left = 378
      Top = 12
      Width = 21
      Height = 13
      Caption = ' - '
    end
    object Label1: TLabel
      Left = 240
      Top = 8
      Width = 56
      Height = 13
      Caption = '관리번호'
    end
    object Label13: TLabel
      Left = 16
      Top = 8
      Width = 28
      Height = 13
      Caption = '부서'
    end
    object Label14: TLabel
      Left = 504
      Top = 8
      Width = 56
      Height = 13
      Caption = '요청일자'
    end
    object Label2: TLabel
      Left = 658
      Top = 12
      Width = 21
      Height = 13
      Caption = ' - '
    end
    object DTP1: TDateTimePicker
      Left = 560
      Top = 8
      Width = 97
      Height = 21
      CalAlignment = dtaLeft
      Date = 36162.218212500000000000
      Time = 36162.218212500000000000
      DateFormat = dfShort
      DateMode = dmComboBox
      ImeName = '한국어(한글)'
      Kind = dtkDate
      ParseInput = False
      TabOrder = 0
    end
    object Edit1: TEdit
      Left = 296
      Top = 8
      Width = 81
      Height = 21
      ImeName = '한국어(한글)'
      MaxLength = 10
      TabOrder = 1
    end
    object Edit2: TEdit
      Left = 400
      Top = 8
      Width = 81
      Height = 21
      ImeName = '한국어(한글)'
      MaxLength = 10
      TabOrder = 2
    end
    object DBLCBoxCU: TDBLookupComboBox
      Left = 112
      Top = 8
      Width = 105
      Height = 21
      ImeName = '한국어(한글)'
      KeyField = 'DEPT_CD'
      ListField = 'DEPT_NM'
      ListSource = GCCmnDMS.DSCU
      TabOrder = 3
      OnClick = DBLCBoxCUClick
      OnKeyDown = DBLCBoxCUKeyDown
    end
    object CheckBox1: TCheckBox
      Left = 16
      Top = 40
      Width = 81
      Height = 17
      Caption = '계정이동'
      TabOrder = 4
      OnClick = CheckBox1Click
    end
    object CheckBox2: TCheckBox
      Left = 104
      Top = 40
      Width = 81
      Height = 17
      Caption = '부서이동'
      TabOrder = 5
      OnClick = CheckBox2Click
    end
    object BitBtn1: TBitBtn
      Left = 800
      Top = 8
      Width = 75
      Height = 25
      Caption = '조회'
      TabOrder = 8
      OnClick = BitBtn1Click
    end
    object Edit3: TEdit
      Left = 56
      Top = 8
      Width = 49
      Height = 21
      ImeName = '한국어(한글)'
      TabOrder = 9
      OnKeyPress = Edit3KeyPress
    end
    object DTP3: TDateTimePicker
      Left = 680
      Top = 8
      Width = 97
      Height = 21
      CalAlignment = dtaLeft
      Date = 36298.953771643520000000
      Time = 36298.953771643520000000
      DateFormat = dfShort
      DateMode = dmComboBox
      ImeName = '한국어(한글)'
      Kind = dtkDate
      ParseInput = False
      TabOrder = 10
    end
    object CheckBox4: TCheckBox
      Left = 192
      Top = 40
      Width = 105
      Height = 17
      Caption = '사용부서이동'
      TabOrder = 11
      OnClick = CheckBox4Click
    end
    object CheckBox3: TCheckBox
      Left = 312
      Top = 40
      Width = 81
      Height = 17
      Caption = '위치이동'
      TabOrder = 6
      OnClick = CheckBox3Click
    end
    object BitBtnReg: TBitBtn
      Left = 408
      Top = 40
      Width = 75
      Height = 25
      Caption = '등록'
      TabOrder = 7
      Visible = False
      OnClick = BitBtnRegClick
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 73
    Width = 892
    Height = 439
    Align = alClient
    TabOrder = 1
    object DBGrid1: TDBGrid
      Left = 1
      Top = 1
      Width = 890
      Height = 437
      Align = alClient
      DataSource = DS1
      ImeName = '한국어(한글)'
      Options = [dgEditing, dgAlwaysShowEditor, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
      TabOrder = 0
      TitleFont.Charset = HANGEUL_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -13
      TitleFont.Name = '굴림체'
      TitleFont.Style = []
      OnDrawDataCell = DBGrid1DrawDataCell
      OnDrawColumnCell = DBGrid1DrawColumnCell
      OnDblClick = DBGrid1DblClick
      OnKeyPress = EnterKeyPress
    end
    object DTP2: TDateTimePicker
      Left = 114
      Top = 19
      Width = 97
      Height = 21
      CalAlignment = dtaLeft
      Date = 36291.448984027770000000
      Time = 36291.448984027770000000
      DateFormat = dfShort
      DateMode = dmComboBox
      ImeName = '한국어(한글)'
      Kind = dtkDate
      ParseInput = False
      TabOrder = 1
      Visible = False
      OnChange = DTP2Change
      OnKeyDown = DTP2KeyDown
    end
  end
  object Panel3: TPanel
    Left = 0
    Top = 512
    Width = 892
    Height = 61
    Align = alBottom
    TabOrder = 2
    object BitBtnDel: TBitBtn
      Left = 640
      Top = 16
      Width = 75
      Height = 25
      Caption = '삭제'
      TabOrder = 0
      OnClick = BitBtnDelClick
    end
    object BitBtnSav: TBitBtn
      Left = 720
      Top = 16
      Width = 75
      Height = 25
      Caption = '저장'
      TabOrder = 1
      OnClick = BitBtnSavClick
    end
    object BitBtnEnd: TBitBtn
      Left = 800
      Top = 16
      Width = 75
      Height = 25
      Caption = '종료'
      TabOrder = 2
      OnClick = BitBtnEndClick
    end
    object Button2: TButton
      Left = 16
      Top = 16
      Width = 129
      Height = 25
      Caption = '책임회계단위조회'
      TabOrder = 3
      OnClick = Button2Click
    end
    object BitBtnNew: TBitBtn
      Left = 560
      Top = 16
      Width = 75
      Height = 25
      Caption = '추가'
      TabOrder = 4
      OnClick = BitBtnNewClick
    end
  end
  object EP7120_1: TEnteraProvider
    DeleteRPC.Index = 256
    DeleteRPC.Name = 'gca_del_GCFXMVDT'
    DeleteRPC.Params = <
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'MGTNO'
        ParamType = ptOldValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'MV_DTE'
        ParamType = ptOldValue
      end>
    InsertRPC.Index = 136
    InsertRPC.Name = 'gca_ins_GCFXMVDT'
    InsertRPC.Params = <
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'MGTNO'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'MV_DTE'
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
        ParamName = 'OLD_ACCT_CD'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'NEW_ACCT_CD'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'OLD_COST_UNT'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'OLD_DEPT_CD'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'NEW_COST_UNT'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'NEW_DEPT_CD'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'OLD_BLDG'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'OLD_FLOOR'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'OLD_POS'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'NEW_BLDG'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'NEW_FLOOR'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'NEW_POS'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'CHK_YN'
        ParamType = ptNewValue
      end>
    SelectRPC.Attributes = [raIdempotent]
    SelectRPC.Index = 56
    SelectRPC.Name = 'gca_sel_GCFXMVDT2'
    SelectRPC.Params = <
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'iMV_DTE1'
        ParamType = ptInput
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'iMV_DTE2'
        ParamType = ptInput
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'iMGTNO1'
        ParamType = ptInput
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'iMGTNO2'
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
        FieldSize = 20
        FieldType = ftString
        ParamName = 'MV_DTE'
        ParamType = ptColumn
      end
      item
        FieldSize = 20
        FieldType = ftString
        ParamName = 'MODEL_NM'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'SZ'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'UNT'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'ACQ_DTE'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'OLD_ACCT_CD'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'NEW_ACCT_CD'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'OLD_COST_UNT'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'OLD_DEPT_CD'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'NEW_COST_UNT'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'NEW_DEPT_CD'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'OLD_BLDG'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'OLD_FLOOR'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'OLD_POS'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'NEW_BLDG'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'NEW_FLOOR'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'NEW_POS'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'CHK_YN'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'State'
        ParamType = ptColumn
      end>
    Server = GC7DMS.ECGC7
    UpdateRPC.Index = 196
    UpdateRPC.Name = 'gca_upd_GCFXMVDT'
    UpdateRPC.Params = <
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'MV_DTE'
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
        ParamName = 'OLD_ACCT_CD'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'NEW_ACCT_CD'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'OLD_COST_UNT'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'OLD_DEPT_CD'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'NEW_COST_UNT'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'NEW_DEPT_CD'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'OLD_BLDG'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'OLD_FLOOR'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'OLD_POS'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'NEW_BLDG'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'NEW_FLOOR'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'NEW_POS'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'CHK_YN'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'MGTNO'
        ParamType = ptOldValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'MV_DTE'
        ParamType = ptOldValue
      end>
    Left = 48
    Top = 112
  end
  object CDSet1: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'EP7120_1'
    BeforePost = CDSet1BeforePost
    Left = 80
    Top = 112
    object CDSet1CHK_YN: TStringField
      DisplayLabel = '확인'
      DisplayWidth = 1
      FieldName = 'CHK_YN'
    end
    object CDSet1MGTNO: TStringField
      DisplayLabel = '관리번호'
      DisplayWidth = 9
      FieldName = 'MGTNO'
    end
    object CDSet1MV_DTE: TStringField
      DisplayLabel = '이동일자'
      DisplayWidth = 10
      FieldName = 'MV_DTE'
      EditMask = '9999-99-99;0;_'
    end
    object CDSet1MODEL_NM: TStringField
      Tag = 1
      DisplayLabel = '품명'
      DisplayWidth = 16
      FieldName = 'MODEL_NM'
    end
    object CDSet1SZ: TStringField
      Tag = 1
      DisplayLabel = '규격'
      DisplayWidth = 10
      FieldName = 'SZ'
    end
    object CDSet1UNT: TStringField
      Tag = 1
      FieldName = 'UNT'
      Visible = False
    end
    object CDSet1ACQ_DTE: TStringField
      Tag = 1
      DisplayLabel = '취득일자'
      DisplayWidth = 10
      FieldName = 'ACQ_DTE'
      EditMask = '9999-99-99;0;_'
    end
    object CDSet1OLD_ACCT_CD: TStringField
      Tag = 1
      DisplayLabel = '구계정코드'
      DisplayWidth = 5
      FieldName = 'OLD_ACCT_CD'
      Visible = False
    end
    object CDSet1LuOLD_ACCT_CD: TStringField
      Tag = 1
      DisplayLabel = '구계정과목'
      DisplayWidth = 10
      FieldKind = fkLookup
      FieldName = 'LuOLD_ACCT_CD'
      LookupDataSet = GCCmnDMS.CDSetFXAC
      LookupKeyFields = 'ACCT_CD'
      LookupResultField = 'ACCT_NM'
      KeyFields = 'OLD_ACCT_CD'
      Lookup = True
    end
    object CDSet1NEW_ACCT_CD: TStringField
      DisplayLabel = '신계정코드'
      DisplayWidth = 5
      FieldName = 'NEW_ACCT_CD'
      Visible = False
    end
    object CDSet1LuNEW_ACCT_CD: TStringField
      DisplayLabel = '신계정과목'
      DisplayWidth = 10
      FieldKind = fkLookup
      FieldName = 'LuNEW_ACCT_CD'
      LookupDataSet = GCCmnDMS.CDSetFXAC
      LookupKeyFields = 'ACCT_CD'
      LookupResultField = 'ACCT_NM'
      KeyFields = 'NEW_ACCT_CD'
      Visible = False
      Lookup = True
    end
    object CDSet1OLD_COST_UNT: TStringField
      Tag = 1
      DisplayLabel = '구부서'
      DisplayWidth = 5
      FieldName = 'OLD_COST_UNT'
      Visible = False
    end
    object CDSet1LuOLD_COST_UNT: TStringField
      Tag = 1
      DisplayLabel = '구부서명'
      DisplayWidth = 10
      FieldKind = fkLookup
      FieldName = 'LuOLD_COST_UNT'
      LookupDataSet = GCCmnDMS.CDSetCU
      LookupKeyFields = 'DEPT_CD'
      LookupResultField = 'DEPT_NM'
      KeyFields = 'OLD_COST_UNT'
      Lookup = True
    end
    object CDSet1OLD_DEPT_CD: TStringField
      Tag = 1
      DisplayLabel = '구사용부서'
      DisplayWidth = 5
      FieldName = 'OLD_DEPT_CD'
      Visible = False
    end
    object CDSet1LuOLD_DEPT_CD: TStringField
      Tag = 1
      DisplayLabel = '구사용부서명'
      DisplayWidth = 10
      FieldKind = fkLookup
      FieldName = 'LuOLD_DEPT_CD'
      LookupDataSet = GCCmnDMS.CDSetCU
      LookupKeyFields = 'DEPT_CD'
      LookupResultField = 'DEPT_NM'
      KeyFields = 'OLD_DEPT_CD'
      Lookup = True
    end
    object CDSet1NEW_COST_UNT: TStringField
      DisplayLabel = '신부서'
      DisplayWidth = 5
      FieldName = 'NEW_COST_UNT'
      Visible = False
    end
    object CDSet1LuNEW_COST_UNT: TStringField
      DisplayLabel = '신부서명'
      DisplayWidth = 10
      FieldKind = fkLookup
      FieldName = 'LuNEW_COST_UNT'
      LookupDataSet = GCCmnDMS.CDSetCU
      LookupKeyFields = 'DEPT_CD'
      LookupResultField = 'DEPT_NM'
      KeyFields = 'NEW_COST_UNT'
      Visible = False
      Lookup = True
    end
    object CDSet1NEW_DEPT_CD: TStringField
      DisplayLabel = '신사용부서'
      DisplayWidth = 5
      FieldName = 'NEW_DEPT_CD'
      Visible = False
    end
    object CDSet1LuNEW_DEPT_CD: TStringField
      DisplayLabel = '신사용부서명'
      DisplayWidth = 10
      FieldKind = fkLookup
      FieldName = 'LuNEW_DEPT_CD'
      LookupDataSet = GCCmnDMS.CDSetCU
      LookupKeyFields = 'DEPT_CD'
      LookupResultField = 'DEPT_NM'
      KeyFields = 'NEW_DEPT_CD'
      Visible = False
      Lookup = True
    end
    object CDSet1OLD_BLDG: TStringField
      Tag = 1
      DisplayLabel = '구건물'
      DisplayWidth = 6
      FieldName = 'OLD_BLDG'
      Visible = False
    end
    object CDSet1LuOLD_BLDG: TStringField
      Tag = 1
      DisplayLabel = '구건물'
      DisplayWidth = 6
      FieldKind = fkLookup
      FieldName = 'LuOLD_BLDG'
      LookupDataSet = GCCmnDMS.CDSet13
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'OLD_BLDG'
      Lookup = True
    end
    object CDSet1OLD_FLOOR: TStringField
      Tag = 1
      DisplayLabel = '구층'
      DisplayWidth = 4
      FieldName = 'OLD_FLOOR'
    end
    object CDSet1OLD_POS: TStringField
      Tag = 1
      DisplayLabel = '구위치'
      DisplayWidth = 10
      FieldName = 'OLD_POS'
    end
    object CDSet1NEW_BLDG: TStringField
      DisplayLabel = '신건물'
      DisplayWidth = 6
      FieldName = 'NEW_BLDG'
      Visible = False
    end
    object CDSet1LuNEW_BLDG: TStringField
      DisplayLabel = '신건물'
      DisplayWidth = 6
      FieldKind = fkLookup
      FieldName = 'LuNEW_BLDG'
      LookupDataSet = GCCmnDMS.CDSet13
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'NEW_BLDG'
      Visible = False
      Lookup = True
    end
    object CDSet1NEW_FLOOR: TStringField
      DisplayLabel = '신층'
      DisplayWidth = 4
      FieldName = 'NEW_FLOOR'
      Visible = False
    end
    object CDSet1NEW_POS: TStringField
      DisplayLabel = '신위치'
      DisplayWidth = 10
      FieldName = 'NEW_POS'
      Visible = False
    end
    object CDSet1State: TStringField
      FieldName = 'State'
      Visible = False
    end
  end
  object DS1: TDataSource
    DataSet = CDSet1
    OnDataChange = DS1DataChange
    Left = 112
    Top = 112
  end
  object EP7120_3: TEnteraProvider
    SelectRPC.Attributes = [raIdempotent]
    SelectRPC.Index = 43
    SelectRPC.Name = 'gca_sel_GCFXASTT4'
    SelectRPC.Params = <
      item
        DataType = dtString
        FieldName = 'a.MGTNO'
        FieldSize = 20
        FieldType = ftString
        ParamName = 'iMGTNO'
        ParamType = ptInput
      end
      item
        DataType = dtString
        FieldName = 'b.MV_DTE(+)'
        FieldSize = 20
        FieldType = ftString
        ParamName = 'iMV_DTE'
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
        FieldSize = 20
        FieldType = ftString
        ParamName = 'ACQ_DTE'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'MV_DTE'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'MODEL_NM'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'SZ'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'UNT'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'OLD_ACCT_CD'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'NEW_ACCT_CD'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'OLD_COST_UNT'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'OLD_DEPT_CD'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'NEW_COST_UNT'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'NEW_DEPT_CD'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'OLD_BLDG'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'OLD_FLOOR'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'OLD_POS'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'NEW_BLDG'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'NEW_FLOOR'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'NEW_POS'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'CHK_YN'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'State'
        ParamType = ptColumn
      end>
    Server = GC7DMS.ECGC7
    Left = 48
    Top = 160
  end
  object CDSet3: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'EP7120_3'
    Left = 80
    Top = 160
    object CDSet3CHK_YN: TStringField
      DisplayLabel = '확인여부'
      DisplayWidth = 1
      FieldName = 'CHK_YN'
      Visible = False
    end
    object CDSet3MGTNO: TStringField
      DisplayLabel = '관리번호'
      DisplayWidth = 9
      FieldName = 'MGTNO'
    end
    object CDSet3MV_DTE: TStringField
      DisplayLabel = '이동일자'
      DisplayWidth = 10
      FieldName = 'MV_DTE'
      Visible = False
    end
    object CDSet3MODEL_NM: TStringField
      DisplayLabel = '품명'
      DisplayWidth = 16
      FieldName = 'MODEL_NM'
    end
    object CDSet3SZ: TStringField
      DisplayLabel = '규격'
      DisplayWidth = 10
      FieldName = 'SZ'
    end
    object CDSet3UNT: TStringField
      FieldName = 'UNT'
      Visible = False
    end
    object CDSet3ACQ_DTE: TStringField
      DisplayLabel = '취득일자'
      DisplayWidth = 10
      FieldName = 'ACQ_DTE'
    end
    object CDSet3OLD_ACCT_CD: TStringField
      DisplayLabel = '구계정코드'
      DisplayWidth = 5
      FieldName = 'OLD_ACCT_CD'
    end
    object CDSet3NEW_ACCT_CD: TStringField
      DisplayLabel = '신계정코드'
      DisplayWidth = 5
      FieldName = 'NEW_ACCT_CD'
    end
    object CDSet3OLD_COST_UNT: TStringField
      DisplayLabel = '구운용부서'
      DisplayWidth = 5
      FieldName = 'OLD_COST_UNT'
    end
    object CDSet3OLD_DEPT_CD: TStringField
      DisplayLabel = '구사용부서'
      DisplayWidth = 5
      FieldName = 'OLD_DEPT_CD'
    end
    object CDSet3NEW_COST_UNT: TStringField
      DisplayLabel = '신운용부서'
      DisplayWidth = 5
      FieldName = 'NEW_COST_UNT'
    end
    object CDSet3NEW_DEPT_CD: TStringField
      DisplayLabel = '신사용부서'
      DisplayWidth = 5
      FieldName = 'NEW_DEPT_CD'
    end
    object CDSet3OLD_BLDG: TStringField
      DisplayLabel = '구건물'
      DisplayWidth = 6
      FieldName = 'OLD_BLDG'
    end
    object CDSet3OLD_FLOOR: TStringField
      DisplayLabel = '구층'
      DisplayWidth = 4
      FieldName = 'OLD_FLOOR'
    end
    object CDSet3OLD_POS: TStringField
      DisplayLabel = '구위치'
      DisplayWidth = 10
      FieldName = 'OLD_POS'
    end
    object CDSet3NEW_BLDG: TStringField
      DisplayLabel = '신건물'
      DisplayWidth = 6
      FieldName = 'NEW_BLDG'
    end
    object CDSet3NEW_FLOOR: TStringField
      DisplayLabel = '신층'
      DisplayWidth = 4
      FieldName = 'NEW_FLOOR'
    end
    object CDSet3NEW_POS: TStringField
      DisplayLabel = '신위치'
      DisplayWidth = 10
      FieldName = 'NEW_POS'
    end
    object CDSet3State: TStringField
      FieldName = 'State'
      Visible = False
    end
  end
  object CDSet6: TClientDataSet
    Aggregates = <>
    Params = <>
    Left = 256
    Top = 8
  end
end
