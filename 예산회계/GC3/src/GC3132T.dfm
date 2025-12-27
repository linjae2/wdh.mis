object GC3132S: TGC3132S
  Left = 168
  Top = 142
  BorderIcons = [biSystemMenu, biMaximize]
  BorderStyle = bsSingle
  Caption = 'GC3132S '#44208#51032#50836#50557#54364' '#51312#54924
  ClientHeight = 597
  ClientWidth = 896
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = #44404#47548#52404
  Font.Style = []
  FormStyle = fsMDIChild
  KeyPreview = True
  OldCreateOrder = False
  Position = poDefault
  Scaled = False
  Visible = True
  OnClose = FormClose
  OnCreate = FormCreate
  OnKeyDown = FormKeyDown
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 12
  object Splitter1: TSplitter
    Left = 0
    Top = 219
    Width = 896
    Height = 6
    Cursor = crVSplit
    Align = alTop
    Beveled = True
  end
  object Panel4: TPanel
    Left = 0
    Top = 41
    Width = 896
    Height = 178
    Align = alTop
    BevelInner = bvLowered
    BorderWidth = 8
    TabOrder = 3
    object sgd_Data: TStringGrid
      Left = 10
      Top = 10
      Width = 876
      Height = 158
      Hint = #50836#50557#54624' '#44208#51032#49436#47484' '#49440#53469#54633#45768#45796'. -'#50836#50557'Y/N'#46976#51012' Click'#54616#47732' Y/N'#51060' '#48320#44221#46121#45768#45796'.'
      Align = alClient
      BorderStyle = bsNone
      Color = 14342874
      ColCount = 7
      DefaultColWidth = 13
      DefaultRowHeight = 18
      RowCount = 2
      Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRowSelect]
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      OnClick = sgd_dataClick
      OnDrawCell = sgd_dataDrawCell
      OnMouseDown = sgd_DataMouseDown
      ColWidths = (
        13
        63
        23
        39
        485
        169
        78)
    end
    object Panel2: TPanel
      Left = 24
      Top = 10
      Width = 127
      Height = 18
      Caption = #51204' '#54364' '#48264' '#54840
      TabOrder = 1
    end
  end
  object panel5: TPanel
    Left = 0
    Top = 0
    Width = 896
    Height = 41
    Align = alTop
    TabOrder = 0
    object Label4: TLabel
      Left = 81
      Top = 14
      Width = 48
      Height = 12
      Caption = #44208#51032#51068#51088
    end
    object ComboBox1: TComboBox
      Left = 238
      Top = 10
      Width = 145
      Height = 20
      Hint = #50836#50557#54624' '#44208#51032#49436' '#50976#54805#51012' '#49440#53469#54616#49901#49884#50724'.'
      Style = csDropDownList
      ImeName = #54620#44397#50612'('#54620#44544')'
      ItemHeight = 12
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      OnChange = ComboBox1Change
      Items.Strings = (
        #54644#51648
        #51068#48152#50696#44552)
    end
    object dtp_FisDte: TDateTimePicker
      Left = 142
      Top = 10
      Width = 96
      Height = 20
      Date = 36271.357595370370000000
      Time = 36271.357595370370000000
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 1
      OnChange = ComboBox1Change
    end
  end
  object Panel3: TPanel
    Left = 0
    Top = 490
    Width = 896
    Height = 60
    Align = alBottom
    TabOrder = 1
    object Label5: TLabel
      Left = 377
      Top = 35
      Width = 36
      Height = 12
      Caption = #51201'  '#50836
    end
    object lbl_copyacct: TLabel
      Left = 377
      Top = 11
      Width = 36
      Height = 12
      Caption = #44144#47000#52376
    end
    object Label1: TLabel
      Left = 35
      Top = 11
      Width = 36
      Height = 12
      Caption = #49324#50629#51109
    end
    object Label2: TLabel
      Left = 22
      Top = 35
      Width = 48
      Height = 12
      Caption = #51089#49457#48512#49436
    end
    object ed_hospi: TEdit
      Left = 81
      Top = 8
      Width = 32
      Height = 20
      CharCase = ecUpperCase
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 1
      TabOrder = 0
      OnChange = ed_hospiChange
    end
    object dblCombx_hospi: TDBLookupComboBox
      Left = 113
      Top = 8
      Width = 217
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'CCD'
      ListField = 'CODNAME'
      ListSource = GCCmnDMS.DS18
      TabOrder = 1
      OnClick = dblCombx_hospiClick
    end
    object ed_dept: TEdit
      Left = 81
      Top = 32
      Width = 63
      Height = 20
      CharCase = ecUpperCase
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 2
      OnChange = ed_deptChange
    end
    object dblCombx_dept_cd: TDBLookupComboBox
      Left = 144
      Top = 32
      Width = 186
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'DEPT_CD'
      ListField = 'DEPT_NM'
      ListSource = GCCmnDMS.DSCU
      TabOrder = 3
      OnClick = dblCombx_dept_cdClick
    end
    object ed_vendor: TEdit
      Left = 423
      Top = 8
      Width = 267
      Height = 20
      Hint = #49440#53469#54620' '#44208#51032#49436#46308#50640' '#45824#54620' '#51204#52404' '#44144#47000#52376#51077#45768#45796'.'
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 4
    end
    object ed_comments: TEdit
      Left = 423
      Top = 32
      Width = 466
      Height = 20
      Hint = #49440#53469#54620' '#44208#51032#49436#46308#50640' '#45824#54620' '#51204#52404' '#51201#50836#51077#45768#45796'.'
      ImeMode = imSHanguel
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 5
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 550
    Width = 896
    Height = 47
    Align = alBottom
    TabOrder = 2
    object bbt_close: TBitBtn
      Left = 789
      Top = 5
      Width = 100
      Height = 35
      Cursor = crHandPoint
      Caption = #51333#47308'(&X)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 0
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
    object BitBtn1: TBitBtn
      Left = 13
      Top = 6
      Width = 153
      Height = 35
      Hint = #50836#50557'Y/N'#51060' Y'#51064' '#51088#47308#47484' '#44228#51221#44284#47785#48324#47196' '#51665#44228#54616#50668' '#52636#47140#54633#45768#45796'.'
      Caption = #44208#51032#50836#50557#54364#52636#47141'(&P)'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 1
      OnClick = BitBtn1Click
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000120B0000120B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
        33333FFFFFFFFFFFFFFF000000000000000077777777777777770FFFFFFFFFFF
        FFF07F3FF3FF3FF3FFF70F00F00F00F000F07F773773773777370FFFFFFFFFFF
        FFF07F3FF3FF3FF3FFF70F00F00F00F000F07F773773773777370FFFFFFFFFFF
        FFF07F3FF3FF3FF3FFF70F00F00F00F000F07F773773773777370FFFFFFFFFFF
        FFF07F3FF3FF3FF3FFF70F00F00F00F000F07F773773773777370FFFFFFFFFFF
        FFF07FFFFFFFFFFFFFF70CCCCCCCCCCCCCC07777777777777777088CCCCCCCCC
        C8807FF7777777777FF700000000000000007777777777777777333333333333
        3333333333333333333333333333333333333333333333333333}
      NumGlyphs = 2
    end
  end
  object Panel6: TPanel
    Left = 0
    Top = 225
    Width = 896
    Height = 265
    Align = alClient
    BevelInner = bvLowered
    BorderWidth = 8
    TabOrder = 4
    object DBGrid1: TDBGrid
      Left = 10
      Top = 10
      Width = 876
      Height = 245
      Hint = #49440#53469#54620' '#44208#51032#49436#51032' '#49345#49464#45236#50669#51077#45768#45796'.'
      Align = alClient
      BorderStyle = bsNone
      Color = 14342874
      DataSource = DataSource1
      ImeName = #54620#44397#50612'('#54620#44544')'
      Options = [dgTitles, dgIndicator, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete]
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -12
      TitleFont.Name = #44404#47548#52404
      TitleFont.Style = []
      OnTitleClick = DBGrid1TitleClick
      Columns = <
        item
          Expanded = False
          FieldName = 'ACCNO'
          Title.Alignment = taCenter
          Title.Caption = #44228#51340#48264#54840
          Width = 184
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'acct_cdnm_lk'
          Title.Alignment = taCenter
          Title.Caption = #44228#51221#44284#47785#47749
          Width = 156
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'svg_trs_cdnm_lk'
          Title.Alignment = taCenter
          Title.Caption = #50696#44552#52376#47532#44396#48516
          Width = 136
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'acc_funds_kndnm_lk'
          Title.Alignment = taCenter
          Title.Caption = #51088#44552#51333#47448
          Width = 70
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'D_MONY'
          Title.Alignment = taCenter
          Title.Caption = #52264#48320#44552#50529
          Width = 159
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'C_MONY'
          Title.Alignment = taCenter
          Title.Caption = #45824#48320#44552#50529
          Width = 154
          Visible = True
        end>
    end
  end
  object DataSource1: TDataSource
    DataSet = CDSet1
    Left = 152
    Top = 272
  end
  object CDSet1: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    CursorType = ctStatic
    Parameters = <
      item
        Name = 'i_FIS_DTE'
        DataType = ftString
        Size = -1
        Value = ''
      end
      item
        Name = 'i_SLP_CD'
        DataType = ftString
        Size = -1
        Value = ''
      end
      item
        Name = 'i_FROM_SEQNO'
        DataType = ftString
        Size = -1
        Value = ''
      end
      item
        Name = 'i_TO_SEQNO'
        DataType = ftString
        Size = -1
        Value = ''
      end>
    SQL.Strings = (
      '  SELECT A.FIS_DTE           FIS_DTE ,'
      ' '#9#9' A.SLP_CD            SLP_CD  ,'
      ' '#9#9' A.BIL_NO            SEQNO   ,'
      ' '#9#9' A.ROWNO             ROWNO   ,                '
      ' '#9#9' A.ACCT_CD           ACCT_CD,'
      #9#9' ISNULL(A.D_MONY, 0)   D_MONY  ,'
      ' '#9#9' ISNULL(A.C_MONY, 0)   C_MONY  , '#9#9
      ' '#9#9' A.FUNDS_CD          FUNDS_CD,'
      ' '#9#9' A.ACCNO             ACCNO   ,'
      ' '#9#9' A.SLP_ACT_CD        SLP_ACT_CD, '#9#9
      ' '#9#9' A.SDTE              SDTE    ,'
      ' '#9#9' A.EDTE              EDTE    ,'
      ' '#9#9' A.COMMENTS          COMMENTS ,'
      ' '#9#9' A.SVG_TRS_CD        SVG_TRS_CD,'
      ' '#9#9' A.MGTITEM1          MGTITEM1  , '
      ' '#9#9' B.FUNDS_KND_CD      ACC_FUNDS_KND_CD,'
      ' '#9#9' B.ACCT_CD           ACC_ACCT_CD,'
      ' '#9#9' B.SVG_CD            ACC_SVG_CD  ,'
      ' '#9#9' B.BNK_CD            ACC_BANK_CD ,'
      ' '#9#9' B.SEQNO             ACC_SEQNO   ,'
      ' '#9#9' A.HOSPI             HOSPI       ,'
      ' '#9#9' A.DEPT_CD           DEPT_CD      '#9#9' '#9#9
      '    FROM GCSLIPFT A, GCMSVMBT B'
      '   WHERE B.FUNDS_KND_CD =* A.FUNDS_KND_CD'#9'   '
      '     AND B.ACCNO        =* A.ACCNO'
      '     AND B.BNK_CD       =* A.BNK_CD'
      '     AND B.SEQNO        =* A.MGTNO    '#9'   '
      '     AND A.FIS_DTE      = :i_FIS_DTE'
      '     AND A.SLP_CD       = :i_SLP_CD'
      '     AND A.BIL_NO  BETWEEN :i_FROM_SEQNO AND :i_TO_SEQNO'
      '       ORDER BY FIS_DTE, SLP_CD, SEQNO, ROWNO'#9'   ')
    Left = 120
    Top = 272
    object CDSet1FIS_DTE: TStringField
      FieldName = 'FIS_DTE'
      Size = 8
    end
    object CDSet1SLP_CD: TStringField
      FieldName = 'SLP_CD'
      Size = 2
    end
    object CDSet1SEQNO: TStringField
      FieldName = 'SEQNO'
    end
    object CDSet1ROWNO: TIntegerField
      FieldName = 'ROWNO'
    end
    object CDSet1ACCT_CD: TStringField
      DisplayWidth = 9
      FieldName = 'ACCT_CD'
      Size = 9
    end
    object CDSet1D_MONY: TBCDField
      FieldName = 'D_MONY'
      DisplayFormat = '\##,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1C_MONY: TBCDField
      FieldName = 'C_MONY'
      DisplayFormat = '\##,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1FUNDS_CD: TStringField
      DisplayWidth = 9
      FieldName = 'FUNDS_CD'
      Size = 9
    end
    object CDSet1ACCNO: TStringField
      FieldName = 'ACCNO'
      Size = 22
    end
    object CDSet1SLP_ACT_CD: TStringField
      DisplayWidth = 9
      FieldName = 'SLP_ACT_CD'
      Size = 9
    end
    object CDSet1SDTE: TStringField
      FieldName = 'SDTE'
      Size = 10
    end
    object CDSet1EDTE: TStringField
      FieldName = 'EDTE'
      Size = 10
    end
    object CDSet1COMMENTS: TStringField
      FieldName = 'COMMENTS'
      Size = 200
    end
    object CDSet1SVG_TRS_CD: TStringField
      FieldName = 'SVG_TRS_CD'
      Size = 2
    end
    object CDSet1MGTITEM1: TStringField
      FieldName = 'MGTITEM1'
      Size = 22
    end
    object CDSet1ACC_FUNDS_KND_CD: TStringField
      FieldName = 'ACC_FUNDS_KND_CD'
      Size = 2
    end
    object CDSet1ACC_ACCT_CD: TStringField
      DisplayWidth = 9
      FieldName = 'ACC_ACCT_CD'
      Size = 9
    end
    object CDSet1ACC_SVG_CD: TStringField
      FieldName = 'ACC_SVG_CD'
      Size = 2
    end
    object CDSet1DEPT_CD: TStringField
      FieldName = 'DEPT_CD'
      Size = 5
    end
    object CDSet1ACC_BANK_CD: TStringField
      FieldName = 'ACC_BANK_CD'
      Size = 2
    end
    object CDSet1ACC_SEQNO: TStringField
      FieldName = 'ACC_SEQNO'
      Size = 5
    end
    object CDSet1HOSPI: TStringField
      FieldName = 'HOSPI'
      Size = 1
    end
    object CDSet1acct_cdnm_lk: TStringField
      FieldKind = fkLookup
      FieldName = 'acct_cdnm_lk'
      LookupDataSet = GCCmnDMS.CDSetAC
      LookupKeyFields = 'ACCT_CD'
      LookupResultField = 'ACCT_NM'
      KeyFields = 'acct_cd'
      LookupCache = True
      Size = 30
      Lookup = True
    end
    object CDSet1svg_trs_cdnm_lk: TStringField
      FieldKind = fkLookup
      FieldName = 'svg_trs_cdnm_lk'
      LookupDataSet = GCCmnDMS.CDSet10
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'svg_trs_cd'
      LookupCache = True
      Size = 30
      Lookup = True
    end
    object CDSet1hospi_nm_lk: TStringField
      FieldKind = fkLookup
      FieldName = 'hospi_nm_lk'
      LookupDataSet = GCCmnDMS.CDSet18
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'hospi'
      LookupCache = True
      Size = 30
      Lookup = True
    end
    object CDSet1acc_funds_kndnm_lk: TStringField
      FieldKind = fkLookup
      FieldName = 'acc_funds_kndnm_lk'
      LookupDataSet = GCCmnDMS.CDSet01
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'acc_funds_knd_cd'
      LookupCache = True
      Size = 30
      Lookup = True
    end
    object CDSet1acc_svg_nm_lk: TStringField
      FieldKind = fkLookup
      FieldName = 'acc_svg_nm_lk'
      LookupDataSet = GCCmnDMS.CDSet09
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'acc_svg_cd'
      LookupCache = True
      Size = 30
      Lookup = True
    end
    object CDSet1acc_banknm_lk: TStringField
      FieldKind = fkLookup
      FieldName = 'acc_banknm_lk'
      LookupDataSet = GCCmnDMS.CDSet08
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'acc_bank_cd'
      LookupCache = True
      Size = 30
      Lookup = True
    end
  end
  object CDSetReport: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    CursorType = ctStatic
    Parameters = <
      item
        Name = 'i_FIS_DTE'
        DataType = ftString
        Size = -1
        Value = ''
      end
      item
        Name = 'SELECT_CONDITION'
        DataType = ftString
        Size = -1
        Value = ''
      end>
    SQL.Strings = (
      '  SELECT A.FIS_DTE             FIS_DTE, '
      '         A.ACCT_CD             ACCT_CD, '
      '         B.ACCT_NM             ACCT_NM,'
      '         ISNULL(SUM(A.D_MONY),0)  TOT_DSUM,'
      '         ISNULL(SUM(A.C_MONY),0)  TOT_CSUM '
      '    FROM GCSLIPFT A , GCCACCTT  B'
      '   WHERE A.FIS_DTE = :i_FIS_DTE'
      '     AND A.SLP_CD  = '#39'7'#39
      '    AND :SELECT_CONDITION '
      '     AND B.ACCT_CD = A.ACCT_CD'
      'GROUP BY A.FIS_DTE, A.ACCT_CD , B.ACCT_NM    ')
    Left = 80
    Top = 310
    object StringField1: TStringField
      FieldName = 'FIS_DTE'
      Size = 8
    end
    object StringField2: TStringField
      DisplayWidth = 9
      FieldName = 'ACCT_CD'
      Size = 9
    end
    object CDSet1ACCT_NM: TStringField
      FieldName = 'ACCT_NM'
      Size = 30
    end
    object CDSet1TOT_DSUM: TBCDField
      FieldName = 'TOT_DSUM'
      Precision = 32
      Size = 2
    end
    object CDSet1TOT_CSUM: TBCDField
      FieldName = 'TOT_CSUM'
      Precision = 32
      Size = 2
    end
  end
end
