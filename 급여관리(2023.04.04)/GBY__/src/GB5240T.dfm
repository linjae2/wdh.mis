object GB5240S: TGB5240S
  Left = 249
  Top = 194
  BorderStyle = bsSingle
  Caption = 'GB524OS-'#50672#47568#51221#49328' '#52628#44032#51648#44553#44552#50529' '#44288#47532
  ClientHeight = 591
  ClientWidth = 970
  Color = clBtnFace
  Font.Charset = HANGEUL_CHARSET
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
  OnKeyDown = FormKeyDown
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 970
    Height = 77
    Align = alTop
    BevelInner = bvLowered
    TabOrder = 0
    object Label1: TLabel
      Left = 61
      Top = 50
      Width = 85
      Height = 21
      Alignment = taCenter
      AutoSize = False
      Caption = #44060#51064#48264#54840
      Color = clNavy
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Layout = tlCenter
    end
    object Label2: TLabel
      Left = 61
      Top = 14
      Width = 85
      Height = 21
      Alignment = taCenter
      AutoSize = False
      Caption = #48156#49373#45380#50900#51068
      Color = clNavy
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Layout = tlCenter
    end
    object Label7: TLabel
      Left = 217
      Top = 50
      Width = 85
      Height = 21
      Alignment = taCenter
      AutoSize = False
      Caption = #49457'   '#47749
      Color = clNavy
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Layout = tlCenter
    end
    object Label3: TLabel
      Left = 782
      Top = 4
      Width = 51
      Height = 18
      Alignment = taCenter
      AutoSize = False
      Caption = #48156#49373#51068
      Color = clGreen
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Layout = tlCenter
      Visible = False
    end
    object Label8: TLabel
      Left = 283
      Top = 77
      Width = 47
      Height = 18
      Alignment = taCenter
      AutoSize = False
      Caption = #47749#52845
      Color = clGreen
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Layout = tlCenter
      Visible = False
    end
    object bbt_Query: TBitBtn
      Left = 563
      Top = 47
      Width = 90
      Height = 25
      Caption = #51312'  '#54924
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      OnClick = bbt_QueryClick
      NumGlyphs = 2
    end
    object sped_Year: TSpinEdit
      Left = 150
      Top = 14
      Width = 57
      Height = 22
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      MaxValue = 0
      MinValue = 0
      ParentFont = False
      TabOrder = 1
      Value = 1998
    end
    object ed_Id: TEdit
      Left = 150
      Top = 50
      Width = 63
      Height = 21
      CharCase = ecUpperCase
      ImeMode = imSAlpha
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 7
      TabOrder = 2
      OnKeyDown = ed_IdKeyDown
    end
    object bbt_Exit: TBitBtn
      Left = 744
      Top = 47
      Width = 90
      Height = 25
      Caption = #51333' '#47308
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 3
      OnClick = bbt_ExitClick
    end
    object sped_Mon: TSpinEdit
      Left = 220
      Top = 14
      Width = 41
      Height = 22
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      MaxValue = 12
      MinValue = 0
      ParentFont = False
      TabOrder = 4
      Value = 0
      Visible = False
    end
    object sped_Date: TSpinEdit
      Left = 261
      Top = 14
      Width = 41
      Height = 22
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      MaxValue = 31
      MinValue = 0
      ParentFont = False
      TabOrder = 5
      Value = 0
      Visible = False
    end
    object ed_Nm: TEdit
      Left = 303
      Top = 50
      Width = 79
      Height = 21
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 6
      OnKeyDown = ed_NmKeyDown
    end
    object cbx_All: TCheckBox
      Left = 695
      Top = 4
      Width = 85
      Height = 17
      Caption = #51204#52404#51312#54924
      Checked = True
      Color = clGreen
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      State = cbChecked
      TabOrder = 7
      Visible = False
    end
    object rg_Jobtype1: TRadioGroup
      Left = 323
      Top = 6
      Width = 512
      Height = 35
      Caption = #51649#51333#44396#48516
      Columns = 6
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ItemIndex = 0
      Items.Strings = (
        #51204'  '#52404
        #51068#48152#51649
        #51204#44277#51032
        #44368#49688#51649
        #45800#49884#44036#8544
        #45800#49884#44036#8545)
      ParentFont = False
      TabOrder = 8
    end
    object dtp_Accur_Dt: TDateTimePicker
      Left = 834
      Top = 3
      Width = 105
      Height = 21
      Date = 36199.614605439810000000
      Time = 36199.614605439810000000
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      TabOrder = 9
      Visible = False
    end
    object dblcbx_Yrmn: TDBLookupComboBox
      Left = 334
      Top = 76
      Width = 145
      Height = 21
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'SMAGRP_CD'
      ListField = 'KOR_NM'
      ListSource = GBDMS.DS_Yrmn
      ParentFont = False
      TabOrder = 10
      Visible = False
    end
    object BitBtn2: TBitBtn
      Left = 653
      Top = 47
      Width = 90
      Height = 25
      Caption = 'EXCEL'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 11
      OnClick = BitBtn2Click
      NumGlyphs = 2
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 537
    Width = 970
    Height = 35
    Align = alBottom
    BevelInner = bvLowered
    TabOrder = 1
    object bbt_Save: TBitBtn
      Left = 765
      Top = 6
      Width = 90
      Height = 25
      Caption = #51200' '#51109
      Enabled = False
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      OnClick = bbt_SaveClick
      NumGlyphs = 2
    end
    object bbt_Delete: TBitBtn
      Left = 675
      Top = 6
      Width = 90
      Height = 25
      Caption = #49325' '#51228
      Enabled = False
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 1
      OnClick = bbt_DeleteClick
      NumGlyphs = 2
    end
    object bbt_Insert: TBitBtn
      Left = 585
      Top = 6
      Width = 90
      Height = 25
      Caption = #49888' '#44508
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 2
      OnClick = bbt_InsertClick
      NumGlyphs = 2
    end
    object BitBtn1: TBitBtn
      Left = 112
      Top = 5
      Width = 120
      Height = 25
      Caption = #45936#51060#53440#50629#47196#46300
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 3
      Visible = False
      OnClick = BitBtn1Click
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
  end
  object DBGridEH1: TDBGridEH
    Left = 0
    Top = 77
    Width = 970
    Height = 430
    Align = alClient
    DataSource = DS1
    ImeName = #54620#44397#50612'('#54620#44544')'
    TabOrder = 2
    TitleFont.Charset = HANGEUL_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -13
    TitleFont.Name = #44404#47548#52404
    TitleFont.Style = []
    OnCellClick = DBGridEH1CellClick
    OnColExit = DBGridEH1ColExit
    OnKeyPress = DBGridEH1KeyPress
    OnTitleClick = DBGridEH1TitleClick
    FooterRowCount = 0
    FrozenCols = 0
    TitleHeight = 0
    TitleLines = 0
    RowsHeight = 0
    RowLines = 0
    DrawMemoText = False
    Columns = <
      item
        FieldName = 'ID'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clRed
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        Title.Alignment = taCenter
        Title.Color = clYellow
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clRed
        Title.Font.Height = -13
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = []
        Title.TitleButton = False
        Title.SortMarker = smNoneEh
        Title.EndEllipsis = False
        Width = 60
        AlwaysShowEditButton = False
        EndEllipsis = False
        DropDownWidth = 0
        AutoDropDown = False
      end
      item
        Color = clTeal
        FieldName = 'NM'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ReadOnly = True
        Title.Alignment = taCenter
        Title.TitleButton = False
        Title.SortMarker = smNoneEh
        Title.EndEllipsis = False
        Width = 75
        AlwaysShowEditButton = False
        EndEllipsis = False
        DropDownWidth = 0
        AutoDropDown = False
      end
      item
        Color = clTeal
        FieldName = 'SSN'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ReadOnly = True
        Title.Alignment = taCenter
        Title.TitleButton = False
        Title.SortMarker = smNoneEh
        Title.EndEllipsis = False
        AlwaysShowEditButton = False
        EndEllipsis = False
        DropDownWidth = 0
        AutoDropDown = False
      end
      item
        Color = clTeal
        FieldName = 'Lu_JobNm'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ReadOnly = True
        Title.Alignment = taCenter
        Title.TitleButton = False
        Title.SortMarker = smNoneEh
        Title.EndEllipsis = False
        Width = 122
        AlwaysShowEditButton = False
        EndEllipsis = False
        DropDownWidth = 0
        AutoDropDown = False
      end
      item
        Color = clTeal
        FieldName = 'Lu_CostUntNm'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ReadOnly = True
        Title.Alignment = taCenter
        Title.TitleButton = False
        Title.SortMarker = smNoneEh
        Title.EndEllipsis = False
        AlwaysShowEditButton = False
        EndEllipsis = False
        DropDownWidth = 0
        AutoDropDown = False
      end
      item
        FieldName = 'ACCUR_DT'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clRed
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        Title.Alignment = taCenter
        Title.Color = clYellow
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clRed
        Title.Font.Height = -13
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = []
        Title.TitleButton = False
        Title.SortMarker = smNoneEh
        Title.EndEllipsis = False
        AlwaysShowEditButton = False
        EndEllipsis = False
        DropDownWidth = 0
        AutoDropDown = False
      end
      item
        FieldName = 'Lu_DEPTNM'
        Title.Alignment = taCenter
        Title.Caption = #50836#52397#48512#49436
        Title.Color = clYellow
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clRed
        Title.Font.Height = -13
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = []
        Title.TitleButton = False
        Title.SortMarker = smNoneEh
        Title.EndEllipsis = False
        Width = 150
        AlwaysShowEditButton = False
        EndEllipsis = False
        DropDownWidth = 0
        AutoDropDown = False
      end
      item
        FieldName = 'ACCUR_NOTE'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clRed
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        Title.Alignment = taCenter
        Title.Color = clYellow
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clRed
        Title.Font.Height = -13
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = []
        Title.TitleButton = False
        Title.SortMarker = smNoneEh
        Title.EndEllipsis = False
        Width = 134
        AlwaysShowEditButton = False
        EndEllipsis = False
        DropDownWidth = 0
        AutoDropDown = False
      end
      item
        FieldName = 'ACCUR_MN'
        Title.Alignment = taCenter
        Title.TitleButton = False
        Title.SortMarker = smNoneEh
        Title.EndEllipsis = False
        Width = 83
        AlwaysShowEditButton = False
        EndEllipsis = False
        DropDownWidth = 0
        AutoDropDown = False
      end>
  end
  object Memo1: TMemo
    Left = 24
    Top = 280
    Width = 665
    Height = 169
    ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
    Lines.Strings = (
      'Memo1')
    ScrollBars = ssBoth
    TabOrder = 3
    Visible = False
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 572
    Width = 970
    Height = 19
    Panels = <>
  end
  object Panel3: TPanel
    Left = 0
    Top = 507
    Width = 970
    Height = 30
    Align = alBottom
    BevelOuter = bvNone
    TabOrder = 5
    object Label6: TLabel
      Left = 695
      Top = 6
      Width = 93
      Height = 19
      Alignment = taRightJustify
      AutoSize = False
      Caption = #51648#44553#50529' '#54633#44228
      Color = 15138790
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Layout = tlCenter
    end
    object lb_Tot_Sum: TLabel
      Left = 791
      Top = 6
      Width = 128
      Height = 19
      Alignment = taRightJustify
      AutoSize = False
      Color = 13303807
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Layout = tlCenter
    end
    object lbl_UnempIns: TLabel
      Left = 303
      Top = 6
      Width = 128
      Height = 19
      Alignment = taRightJustify
      AutoSize = False
      Color = 13303807
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Layout = tlCenter
      Visible = False
    end
    object Label5: TLabel
      Left = 207
      Top = 6
      Width = 93
      Height = 19
      Alignment = taRightJustify
      AutoSize = False
      Caption = #44277#51228#50529' '#54633#44228
      Color = 15138790
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Layout = tlCenter
      Visible = False
    end
  end
  object DS1: TDataSource
    DataSet = CDSet1
    Left = 314
    Top = 178
  end
  object DBSL_Result: TDBSumList
    SumCollection = <
      item
        GroupOperation = goSum
        FieldName = 'ACCUR_MN'
      end
      item
        GroupOperation = goSum
        FieldName = 'UNEMPINS'
      end>
    DataSet = CDSet1
    SumListChanged = DBSL_ResultSumListChanged
    Left = 503
    Top = 235
  end
  object CDSet2: TADOQuery
    Connection = GBDMS.ADOConnection1
    LockType = ltBatchOptimistic
    Parameters = <>
    SQL.Strings = (
      'select'
      '        A.ACCUR_DT       ACCUR_DT    ,'
      '        A.ID             ID          ,'
      '        B.NM             NM          ,'
      '        B.SSN            SSN         ,'
      '        B.COST_UNT_CD    COST_UNT_CD ,'
      '        B.JOBTYPE_CD     JOBTYPE_CD  ,'
      '        A.ACCUR_CLS      ACCUR_CLS   ,'
      '        A.ACCUR_MN       ACCUR_MN    ,'
      '        A.EDIT_DT        EDIT_DT     ,'
      '        A.EDIT_ID        EDIT_ID'
      '  from GBYREXTT A, GBSALBCT B'
      
        ' where A.ACCUR_DT like isnull(ltrim(rtrim('#39#39')), A.ACCUR_DT ) || ' +
        #39'%'#39
      '   and A.ID = isnull(ltrim(rtrim('#39#39')),A.ID)'
      '   and A.ACCUR_CLS = isnull(ltrim(rtrim('#39#39')), A.ACCUR_CLS )'
      '   and B.NM like isnull(ltrim(rtrim('#39#39')),B.NM) || '#39'%'#39
      '   and B.ID = A.ID')
    Left = 264
    Top = 236
  end
  object CDSet1: TADOQuery
    Connection = GBDMS.ADOConnection1
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    BeforeEdit = CDSet1BeforeEdit
    BeforePost = CDSet1BeforePost
    OnCalcFields = CDSet1CalcFields
    OnNewRecord = CDSet1NewRecord
    Parameters = <>
    SQL.Strings = (
      'select   A.ACCUR_DT, A.ID, A.ACCUR_CLS,'
      
        '                  case  when isnull(C.KOR_NM,'#39#39') ='#39#39' then A.ACCU' +
        'R_NOTE'
      '                        else  C.KOR_NM end ACCUR_NOTE,'
      '                  A.ACCUR_MN,'
      
        '                  A.DEPT_CD,  A.EDIT_DT,A.EDIT_ID,   B.RET_DT,  ' +
        '                                                        '
      
        '                  B.NM             NM          ,                ' +
        '                      '
      
        '                  B.SSN            SSN         ,                ' +
        '                      '
      
        '                  B.COST_UNT_CD    COST_UNT_CD ,                ' +
        '                      '
      
        '                  B.JOBTYPE_CD     JOBTYPE_CD  ,                ' +
        '                      '
      
        '                  CASE LTRIM(RTRIM(A.ACCUR_CLS)) WHEN '#39'18'#39' THEN ' +
        'A.ACCUR_MN ELSE 0 END UNEMPINS    '
      '  from GBYREXTT A, GBSALBCT B ,GBCCODET C  '
      
        ' where A.ACCUR_DT like isnull(ltrim(rtrim('#39#39')), A.ACCUR_DT ) || ' +
        #39'%'#39
      '   and A.ID = isnull(ltrim(rtrim('#39#39')),A.ID)'
      '   and A.ACCUR_CLS = isnull(ltrim(rtrim('#39#39')), A.ACCUR_CLS )'
      '   and B.NM like isnull(ltrim(rtrim('#39#39')),B.NM) || '#39'%'#39
      '   and B.ID = A.ID'
      '   and C.LARGRP_CD = '#39'J2'#39
      '   and A.ACCUR_CLS'#9'*= C.SMAGRP_CD'
      ' ')
    Left = 266
    Top = 176
    object CDSet1Ca_Serial: TIntegerField
      DisplayLabel = #49692#48264
      FieldKind = fkCalculated
      FieldName = 'Ca_Serial'
      Calculated = True
    end
    object CDSet1ID: TStringField
      Tag = 1
      DisplayLabel = #44060#51064#48264#54840
      DisplayWidth = 7
      FieldName = 'ID'
      OnChange = CDSet1IDChange
      Size = 7
    end
    object CDSet1NM: TStringField
      Tag = 1
      DisplayLabel = #49457#47749
      DisplayWidth = 10
      FieldName = 'NM'
      ProviderFlags = []
    end
    object CDSet1SSN: TStringField
      Tag = 1
      DisplayLabel = #51452#48124#46321#47197#48264#54840
      DisplayWidth = 14
      FieldName = 'SSN'
      ProviderFlags = []
      EditMask = '000000-0000000;0;_'
      Size = 13
    end
    object CDSet1Lu_CostUntNm: TStringField
      Tag = 1
      DisplayLabel = #48512#49436
      FieldKind = fkLookup
      FieldName = 'Lu_CostUntNm'
      LookupDataSet = GBDMS.Lockup_Query
      LookupKeyFields = 'COST_UNT_CD'
      LookupResultField = 'COST_UNT_NAME'
      KeyFields = 'COST_UNT_CD'
      Lookup = True
    end
    object CDSet1Lu_JobNm: TStringField
      Tag = 1
      DisplayLabel = #51649#51333
      DisplayWidth = 14
      FieldKind = fkLookup
      FieldName = 'Lu_JobNm'
      LookupDataSet = GBDMS.CDSet005
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'JOBTYPE_CD'
      Lookup = True
    end
    object CDSet1ACCUR_DT: TStringField
      Tag = 1
      DisplayLabel = #48156#49373#51068#51088
      FieldName = 'ACCUR_DT'
      EditMask = '!0000-!90-90;0;_'
      Size = 10
    end
    object CDSet1ACCUR_NOTE: TStringField
      DisplayLabel = #48156#49373#47749#52845
      FieldName = 'ACCUR_NOTE'
      Size = 40
    end
    object CDSet1Lu_AccurNm: TStringField
      Tag = 1
      DisplayLabel = #48156#49373#47749#52845
      DisplayWidth = 12
      FieldKind = fkLookup
      FieldName = 'Lu_AccurNm'
      LookupDataSet = GBDMS.CDSet_Yrmn
      LookupKeyFields = 'SMAGRP_CD'
      LookupResultField = 'KOR_NM'
      KeyFields = 'ACCUR_CLS'
      Visible = False
      Lookup = True
    end
    object CDSet1ACCUR_MN: TBCDField
      Tag = 1
      DisplayLabel = #48156#49373#44552#50529
      FieldName = 'ACCUR_MN'
      DisplayFormat = '#,###'
      Precision = 12
      Size = 0
    end
    object CDSet1EDIT_DT: TStringField
      FieldName = 'EDIT_DT'
      Size = 10
    end
    object CDSet1COST_UNT_CD: TStringField
      FieldName = 'COST_UNT_CD'
      ProviderFlags = []
      Size = 5
    end
    object CDSet1JOBTYPE_CD: TStringField
      FieldName = 'JOBTYPE_CD'
      ProviderFlags = []
      Size = 4
    end
    object CDSet1ACCUR_CLS: TStringField
      FieldName = 'ACCUR_CLS'
    end
    object CDSet1EDIT_ID: TStringField
      FieldName = 'EDIT_ID'
      Size = 5
    end
    object CDSet1UNEMPINS: TBCDField
      FieldName = 'UNEMPINS'
      Precision = 12
      Size = 0
    end
    object CDSet1DEPT_CD: TStringField
      FieldName = 'DEPT_CD'
      Size = 10
    end
    object CDSet1Lu_DEPTNM: TStringField
      FieldKind = fkLookup
      FieldName = 'Lu_DEPTNM'
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'DEPT_CD'
      LookupCache = True
      Size = 50
      Lookup = True
    end
    object CDSet1RET_DT: TStringField
      FieldName = 'RET_DT'
      Size = 8
    end
  end
  object AdvExcel1: TAdvExcel
    ExeName = 'Excel'
    FilterReturnedData = False
    StripCRLF = False
    Left = 295
    Top = 346
  end
  object ADOQuery1: TADOQuery
    Connection = GBDMS.ADOConnection1
    Parameters = <>
    Left = 312
    Top = 232
  end
end
