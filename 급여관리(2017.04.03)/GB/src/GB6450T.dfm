object GB6450S: TGB6450S
  Left = 252
  Top = 323
  BorderStyle = bsSingle
  Caption = 'GB6450S-'#53748#51649#44552' '#49328#51221' '#45236#50669#51200#51109
  ClientHeight = 490
  ClientWidth = 889
  Color = clBtnFace
  Font.Charset = ANSI_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = #44404#47548#52404
  Font.Style = []
  FormStyle = fsMDIChild
  KeyPreview = True
  OldCreateOrder = False
  Position = poScreenCenter
  Visible = True
  OnClose = FormClose
  OnKeyDown = FormKeyDown
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 12
  object Panel2: TPanel
    Left = 0
    Top = 0
    Width = 889
    Height = 50
    Align = alTop
    BevelInner = bvSpace
    BevelOuter = bvNone
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = #44404#47548#52404
    Font.Style = []
    ParentFont = False
    TabOrder = 0
    object spbt_SaveFile: TSpeedButton
      Left = 550
      Top = 15
      Width = 90
      Height = 25
      Hint = #51312#54924#45236#50857#51012' PC'#47196' '#51200#51109#54633#45768#45796'.'
      Caption = 'PC'#47196' '#51200#51109
      Enabled = False
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      Glyph.Data = {
        36040000424D3604000000000000360000002800000010000000100000000100
        20000000000000040000120B0000120B00000000000000000000FFFFFF00FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF003E361B003E36
        1B007F7F7F003E361B007F7F7F007F7F7F003E361B003E361B00FFFFFF00FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF003E361B003E36
        1B00BFBFBF003E361B00BFBFBF00BFBFBF003E361B003E361B00FFFFFF00FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF003E361B003E36
        1B00BFBFBF00BFBFBF00BFBFBF00BFBFBF003E361B003E361B00FFFFFF00FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF003E361B003E36
        1B003E361B003E361B003E361B003E361B003E361B003E361B0052483E005248
        3E0052483E0052483E0052483E0052483E0052483E0052483E003E361B003E36
        1B003E361B003E361B003E361B003E361B003E361B003E361B0052483E00FDF8
        F200FDF8F200FDF8F200FDF8F200FDF8F200FDF8F200FDF8F2003E361B00FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF003E361B0052483E00FDF8
        F200FDF8F200FDF8F200FDF8F200FDF8F200FDF8F200FDF8F2003E361B00FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF003E361B0052483E00FDF8
        F200C5AC9C00C5AC9C00FDF8F200C5AC9C00C5AC9C0098877A003E361B00FF00
        0000FF000000FF0000009B4C2300FF000000FF0000003E361B0052483E00FDF8
        F200FDF8F200FDF8F200FDF8F200FDF8F200FDF8F200FDF8F200FDF8F2005248
        3E00FFFFFF009B4C2300FBAE87009B4C2300FFFFFF00FFFFFF0052483E00FDF8
        F200C5AC9C00C5AC9C00C5AC9C00C5AC9C00FDF8F200C5AC9C00FDF8F2000000
        00009B4C23009B4C2300FBAE87009B4C23009B4C2300FFFFFF0052483E00FDF8
        F200FDF8F200FDF8F200FDF8F200FDF8F200FDF8F200FDF8F200FDF8F2009B4C
        23009B4C2300FBAE8700FBAE8700FBAE87009B4C23009B4C230052483E00FDF8
        F200C5AC9C00C5AC9C00FDF8F20052483E0052483E0052483E0052483E005248
        3E00FFFFFF009B4C2300FBAE87009B4C2300FFFFFF00FFFFFF0052483E00FDF8
        F200FDF8F200FDF8F200FDF8F20052483E00FDF8F200FDF8F20052483E00FFFF
        FF00FFFFFF009B4C2300FBAE87009B4C2300FFFFFF00FFFFFF0052483E00FDF8
        F200C5AC9C0098877A00FDF8F20052483E00FDF8F20052483E00FFFFFF00FFFF
        FF00FFFFFF009B4C23009B4C23009B4C2300FFFFFF00FFFFFF0052483E00FDF8
        F200FDF8F200FDF8F200FDF8F20052483E0052483E00FFFFFF009B4C23009B4C
        23009B4C23009B4C23009B4C2300FFFFFF00FFFFFF00FFFFFF0052483E005248
        3E0052483E0052483E0052483E0052483E00FFFFFF00FFFFFF00FFFFFF00FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00}
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      OnClick = spbt_SaveFileClick
    end
    object Label1: TLabel
      Left = 315
      Top = 22
      Width = 60
      Height = 12
      Alignment = taRightJustify
      AutoSize = False
      Caption = #49328#51221#45380#46020
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object bbt_Query: TBitBtn
      Left = 458
      Top = 15
      Width = 90
      Height = 25
      Caption = #51312#54924'(&F)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 1
      OnClick = bbt_QueryClick
      Glyph.Data = {
        36030000424D3603000000000000360000002800000010000000100000000100
        18000000000000030000120B0000120B00000000000000000000FFFFFFE2E2E2
        CBCBCBC9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9
        C993ABBE598FBD508ABAFFFFFFCBCBCBF9F9F9FCFCFCFCFCFCFCFCFCFCFCFCFC
        FCFCFCFCFCFCFCFCFCFCFCFCFCFCB5CADE6C9ECC92B9DE5088B9FFFFFFC9C9C9
        FCFCFCFCFCFCFCFCFCFCFCFCFCFCFCF8F3EEEEDBCBE6C6ABE6C5A9DFBB9CB6A3
        979CB8D36397C8B6CCE0FFFFFFC9C9C9FCFCFCFCFCFCFCFCFCFCFCFCFCFCFCE7
        D3C1F2DCC9F8E3CEF7E0C7F8E2CBF3D1B3B2A39997ADC3FFFFFFFFFFFFC9C9C9
        FCFCFCFCFCFCFCFCFCFCFCFCFBFBFBE5C4A8F5E5D6F4DAC1F3D8BDF3D8BDF8E3
        CCD9B69AC9C9C9FFFFFFFFFFFFC9C9C9FCFCFCFCFCFCFCFCFCFCFCFCFBFBFBE0
        BD9EF8EADCF4DDC6F4DCC4F3D8BDF8E2CDE4C1A4C9C9C9FFFFFFFFFFFFC9C9C9
        FCFCFCFCFCFCFCFCFCFCFCFCFCFCFCE6C6AAF3E4D6F6E0CAF5DEC6F5DEC5F8E6
        D3E0C2A8C9C9C9FFFFFFFFFFFFC9C9C9FCFCFCFCFCFCFCFCFCFCFCFCFCFCFCE1
        D2C2E9CDB4F5E7DBF8ECDFF2DDC9EBD0B8E2CFBDC9C9C9FFFFFFFFFFFFC9C9C9
        FCFCFCFCFCFCFCFCFCFCFCFCFCFCFCFBFCFCE2D3C1DAC6ACE1BFA0E5C4A7E3CD
        B6F5F9FAC9C9C9FFFFFFFFFFFFC9C9C9FCFCFCFCFCFCFCFCFCFCFCFCFCFCFCFB
        FBFBF8F8F8F5F5F5F2F2F2EFEFEFEDEDEDFCFCFCC9C9C9FFFFFFFFFFFFC9C9C9
        FCFCFCFBFBFBFCFCFCFCFCFCFBFBFBF8F8F8F5F5F5F1F1F1ECECECEAEAEAE6E6
        E6FCFCFCC9C9C9FFFFFFFFFFFFC9C9C9FCFCFCF9F9F9F9F9F9F9F9F9F7F7F7F6
        F6F6F2F2F2EBEBEBFCFCFCFCFCFCFCFCFCFCFCFCC9C9C9FFFFFFFFFFFFC9C9C9
        FCFCFCF7F7F7F9F9F9F7F7F7F7F7F7F3F3F3F0F0F0EAEAEAFCFCFCF6F6F6F4F4
        F4C5C5C5DFDFDFFFFFFFFFFFFFC9C9C9FBFBFBF4F4F4F5F5F5F5F5F5F5F5F5F1
        F1F1EFEFEFE9E9E9FCFCFCE7E7E7C3C3C3DFDFDFFFFFFFFFFFFFFFFFFFCCCCCC
        F8F8F8FBFBFBFCFCFCFCFCFCFCFCFCFCFCFCFCFCFCFCFCFCF8F8F8C2C2C2DFDF
        DFFFFFFFFFFFFFFFFFFFFFFFFFE3E3E3CCCCCCC9C9C9C9C9C9C9C9C9C9C9C9C9
        C9C9C9C9C9C9C9C9C9C9C9DFDFDFFFFFFFFFFFFFFFFFFFFFFFFF}
    end
    object bbt_Exit: TBitBtn
      Left = 785
      Top = 14
      Width = 90
      Height = 25
      Caption = #51333#47308'(&X)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 2
      OnClick = bbt_ExitClick
      Glyph.Data = {
        36030000424D3603000000000000360000002800000010000000100000000100
        18000000000000030000120B0000120B00000000000000000000FFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFECF2F6CCDBE8A5C1D680A7
        C56394B8165E931D63979999997171715454545151514F4F4F4C4C4C4A4A4A47
        474745454525679D3274A83D7CAF4784B54E8ABA3E7EAD206598FFFFFFFFFFFF
        585858A2A2A2A2A2A2A3A3A3A4A4A4A4A4A4A5A5A52F6FA578ABD278ABD373A7
        D169A0CD407FAE23679AFFFFFFFFFFFF5C5C5CA1A1A13C7340A0A1A1A3A3A3A3
        A3A3A4A4A43674AA7DAFD45B9AC95495C75896C84180AE26699DFFFFFFFFFFFF
        606060A0A0A03D7641367139A2A2A2A2A2A2A3A3A33D79B082B3D7629FCC5A9A
        C95E9BCA4381AF2C6DA037823E347E3B3179372E7534499150468F4C39733DA1
        A1A1A2A2A2457EB488B7D967A3CF619ECC639FCC4583B13171A43B874289CB92
        84C88D80C6887BC38377C17F478F4D3B743FA1A1A14C84BA8DBBDB6EA8D166A6
        D15FB4DF4785B13775A93E8B468FCE997DC68778C38173C07C74C07C79C28149
        904F547F575489BF94BFDD75ADD463B8E14BD4FF428BB83D7AAD41904A94D29F
        91D09A8DCD9689CB9284C88D519858417C469F9F9F5A8EC498C3E07CB3D774AF
        D65EC4ED4B88B3457FB244944D42914B3F8D483D89455DA4655AA06145834B9E
        9E9E9E9E9E6092C99EC7E283B8DA7DB4D77EB3D74F89B44B84B7FFFFFFFFFFFF
        7777779A9A9A3D8A45498A4F9C9C9C9D9D9D9D9D9D6696CCA2CBE389BDDC83B9
        DA84B9DA518BB55289BCFFFFFFFFFFFF7A7A7A999999529159999A999B9B9B9C
        9C9C9C9C9C6C9AD0A7CEE58FC1DF89BDDC8BBDDC538DB65A8EC2FFFFFFFFFFFF
        7D7D7D9999999999999A9A9A9A9A9A9B9B9B9B9B9B6F9DD3AAD1E7ABD1E798C7
        E191C2DE568FB76093C6FFFFFFFFFFFF8080807E7E7E7C7C7C7A7A7A77777775
        7575727272719ED46F9ED687B2DCABD3E8A9D0E65890B86797CBFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF84ACDC6D9C
        D485B1DA5A91B96D9CCFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFB1CAE86C9CD3709ED2}
    end
    object sped_Year: TSpinEdit
      Left = 378
      Top = 17
      Width = 61
      Height = 21
      EditorEnabled = False
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      MaxValue = 2100
      MinValue = 1900
      ParentFont = False
      TabOrder = 0
      Value = 1999
    end
  end
  object DBGridEH1: TDBGridEH
    Left = 0
    Top = 50
    Width = 889
    Height = 421
    Align = alClient
    DataSource = DS1
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clBlue
    Font.Height = -13
    Font.Name = #44404#47548#52404
    Font.Style = []
    ImeName = #54620#44397#50612'('#54620#44544')'
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
    ParentFont = False
    ReadOnly = True
    TabOrder = 1
    TitleFont.Charset = HANGEUL_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -13
    TitleFont.Name = #44404#47548#52404
    TitleFont.Style = []
    OnTitleClick = DBGridEH1TitleClick
    FooterRowCount = 0
    FrozenCols = 0
    TitleHeight = 0
    TitleLines = 0
    RowsHeight = 0
    RowLines = 0
    DrawMemoText = False
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 471
    Width = 889
    Height = 19
    Panels = <>
  end
  object Memo1: TMemo
    Left = 56
    Top = 344
    Width = 809
    Height = 113
    ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
    Lines.Strings = (
      'Memo1')
    TabOrder = 3
    Visible = False
  end
  object DS1: TDataSource
    DataSet = CDSet1
    Left = 450
    Top = 168
  end
  object Svdlg_File: TSaveDialog
    InitialDir = 'C:\'
    Options = [ofHideReadOnly, ofAllowMultiSelect, ofFileMustExist, ofEnableSizing]
    Left = 568
    Top = 48
  end
  object CDSet1: TADOQuery
    Connection = GBDMS.ADOConnection1
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      '                  SELECT  /*'#44032#49345#53748#51649#51068#51088'*/'#9'PSE_RET_DT,       '
      '                  '#9#9'/*'#44060#51064#48264#54840'*/'#9#9'A.ID,'
      '                  '#9#9'/*'#51649#51333#53076#46300'*/'#9#9'A.JOBTYPE_CD,'
      '                  '#9#9'/*'#49457#47749'*/'#9#9'A.NM,'
      '                  '#9#9'/*'#51452#48124#46321#47197#48264#54840'*/'#9'A.SSN,'
      '                  '#9#9'/*'#51649#51333#44396#48516'*/'#9#9'A.JOBTYPE1_CD,'
      '                  '#9#9'/*'#51649#44553#53076#46300'*/'#9#9'A.POSRK_CD,'
      '                  '#9#9'/*'#52293#51076#54924#44228#45800#50948#53076#46300'*/'#9'A.COST_UNT_CD,'
      '                  '#9#9'/*'#52572#49888#54840#48393'*/'#9#9'A.NEW_PYSTEP,'
      '                  '#9#9'/*'#51077#49324#51068#51088'*/'#9#9'A.IN_HOSPI_DT,      '
      '                  '#9#9'/*'#54028#44204#44396#48516'*/'#9#9'PA_CLS,           '
      '                  '#9#9'/*'#54028#44204#51068#51088'*/'#9#9'PA_DT,            '
      '                  '#9#9'/*'#54217#44512#44553#50668#50529'*/'#9#9'T_SALARY,         '
      '                  '#9#9'/*'#52509#44553#50668#50900#49688'*/'#9#9'T_PY_MON,         '
      '                  '#9#9'/*'#54217#44512#49345#50668#50529'*/'#9#9'T_B,              '
      '                  '#9#9'/*'#52509#49345#50668#50900#49688'*/'#9#9'T_B_MON,          '
      '                  '#9#9'/*'#54217#44512#51076#44552'*/'#9#9'AVR_SALARY,       '
      '                  '#9#9'/*'#45572#51652#45380#49688'*/'#9#9'A_MON1,'
      '                  '#9#9'/*'#45572#51652#50900#49688'*/'#9#9'A_MON2,'
      '                  '#9#9'/*'#45572#51652#45380#49688'*/'#9#9'W_MON1,'
      '                  '#9#9'/*'#45572#51652#50900#49688'*/'#9#9'W_MON2,'
      '                  '#9#9'/*'#45572#51652#50900#49688'*/'#9#9'T_MON1,'
      '                                      T_MON2,'
      '                  '#9#9'/*'#47749#50696#53748#51649#49688#45817'*/'#9'HRET_ALW,         '
      '                  '#9#9'/*'#53748#51649#49688#45817'*/'#9#9'RET_ALW,          '
      '                  '#9#9'/*'#53748#51649#44553#50668'*/'#9#9'RET_PY,           '
      '                  '#9#9'/*'#53748#51649#44552#51201#50857#50984'*/'#9'RETMN_APP,        '
      '                  '#9#9'/*'#53748#51649#49688#45817#51648#44553#50984'*/'#9'RET_ALW_APP,'
      '                                        RET_M_NY,'
      '                                        RET_M_NY2,    '
      '                  '#9#9'/*'#49688#51221#51068#51088'*/'#9#9'A.EDIT_DT,'
      '                  '#9#9#9#9#9#9'A.EDIT_ID           '
      '                    FROM GBREMNCT  A, GBSALBCT B'
      '                    WHERE A.ID = B.ID')
    Left = 416
    Top = 168
    object CDSet1PSE_RET_DT: TStringField
      Alignment = taCenter
      DisplayLabel = #49328#51221#51068#51088
      DisplayWidth = 10
      FieldName = 'PSE_RET_DT'
      EditMask = '9999-99-99;0;_'
    end
    object CDSet1ID: TStringField
      Alignment = taCenter
      DisplayLabel = #44060#51064#48264#54840
      DisplayWidth = 8
      FieldName = 'ID'
    end
    object CDSet1JOBTYPE_CD: TStringField
      Alignment = taCenter
      DisplayLabel = #51649#51333#53076#46300
      DisplayWidth = 8
      FieldName = 'JOBTYPE_CD'
    end
    object CDSet1Lu_Jobtype_Nm: TStringField
      DisplayLabel = #51649#51333#47749
      DisplayWidth = 15
      FieldKind = fkLookup
      FieldName = 'Lu_Jobtype_Nm'
      LookupDataSet = GBDMS.CDSet005
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'JOBTYPE_CD'
      ReadOnly = True
      Lookup = True
    end
    object CDSet1NM: TStringField
      DisplayLabel = #49457#47749
      DisplayWidth = 10
      FieldName = 'NM'
    end
    object CDSet1SSN: TStringField
      Alignment = taCenter
      DisplayLabel = #51452#48124#46321#47197#48264#54840
      DisplayWidth = 14
      FieldName = 'SSN'
      EditMask = '999999-9999999;0;_'
    end
    object CDSet1JOBTYPE1_CD: TStringField
      Alignment = taCenter
      DisplayLabel = #54028#53944#53076#46300
      DisplayWidth = 8
      FieldName = 'JOBTYPE1_CD'
    end
    object CDSet1Lu_Job1Nm: TStringField
      DisplayLabel = #54028#53944#47749
      DisplayWidth = 8
      FieldKind = fkLookup
      FieldName = 'Lu_Job1Nm'
      LookupDataSet = GBDMS.CDSet_Lg_Job
      LookupKeyFields = 'SMAGRP_CD'
      LookupResultField = 'KOR_NM'
      KeyFields = 'JOBTYPE1_CD'
      Lookup = True
    end
    object CDSet1POSRK_CD: TStringField
      Alignment = taCenter
      DisplayLabel = #51649#44553#53076#46300
      DisplayWidth = 8
      FieldName = 'POSRK_CD'
    end
    object CDSet1Lu_PosrkNm: TStringField
      DisplayLabel = #51649#44553#47749
      DisplayWidth = 10
      FieldKind = fkLookup
      FieldName = 'Lu_PosrkNm'
      LookupDataSet = GBDMS.CDSet007
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'POSRK_CD'
      ReadOnly = True
      Lookup = True
    end
    object CDSet1COST_UNT_CD: TStringField
      Alignment = taCenter
      DisplayLabel = #52293#51076#54924#44228#45800#50948
      DisplayWidth = 12
      FieldName = 'COST_UNT_CD'
    end
    object CDSet1Lu_DeptNm: TStringField
      DisplayLabel = #52293#51076#54924#44228#45800#50948#47749
      FieldKind = fkLookup
      FieldName = 'Lu_DeptNm'
      LookupDataSet = GBDMS.CDSet098
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'COST_UNT_CD'
      ReadOnly = True
      Lookup = True
    end
    object CDSet1NEW_PYSTEP: TStringField
      Alignment = taCenter
      DisplayLabel = #54840#48393
      DisplayWidth = 4
      FieldName = 'NEW_PYSTEP'
    end
    object CDSet1IN_HOSPI_DT: TStringField
      Alignment = taCenter
      DisplayLabel = #51077#49324#51068#51088
      DisplayWidth = 10
      FieldName = 'IN_HOSPI_DT'
      EditMask = '9999-99-99;0;_'
    end
    object CDSet1RET_M_NY: TStringField
      Alignment = taCenter
      DisplayLabel = #51473#44036#51221#49328#51068#51088
      DisplayWidth = 10
      FieldName = 'RET_M_NY'
      EditMask = '9999-99-99;0;_'
      Size = 8
    end
    object CDSet1RET_M_NY2: TStringField
      FieldName = 'RET_M_NY2'
      Size = 8
    end
    object CDSet1PA_CLS: TStringField
      DisplayLabel = #54028#44204#44396#48516
      DisplayWidth = 8
      FieldName = 'PA_CLS'
    end
    object CDSet1PA_DT: TStringField
      DisplayLabel = #54028#44204#51068#51088
      DisplayWidth = 10
      FieldName = 'PA_DT'
      EditMask = '9999-99-99;0;_'
    end
    object CDSet1T_SALARY: TFloatField
      DisplayLabel = #54217#44512#44553#50668
      FieldName = 'T_SALARY'
      DisplayFormat = '#,##0'
    end
    object CDSet1T_PY_MON: TIntegerField
      DisplayLabel = #52509#44553#50668#50900#49688
      FieldName = 'T_PY_MON'
    end
    object CDSet1T_B: TFloatField
      DisplayLabel = #54217#44512#49345#50668
      FieldName = 'T_B'
      DisplayFormat = '#,##0'
    end
    object CDSet1T_B_MON: TIntegerField
      DisplayLabel = #52509#49345#50668#50900#49688
      FieldName = 'T_B_MON'
    end
    object CDSet1A_MON1: TIntegerField
      Alignment = taCenter
      FieldName = 'A_MON1'
    end
    object CDSet1A_MON2: TIntegerField
      Alignment = taCenter
      FieldName = 'A_MON2'
    end
    object CDSet1W_MON1: TIntegerField
      Alignment = taCenter
      FieldName = 'W_MON1'
    end
    object CDSet1W_MON2: TIntegerField
      Alignment = taCenter
      FieldName = 'W_MON2'
    end
    object CDSet1T_MON1: TIntegerField
      Alignment = taCenter
      FieldName = 'T_MON1'
    end
    object CDSet1T_MON2: TIntegerField
      Alignment = taCenter
      FieldName = 'T_MON2'
    end
    object CDSet1AVR_SALARY: TFloatField
      DisplayLabel = #54217#44512#51076#44552
      FieldName = 'AVR_SALARY'
      DisplayFormat = '#,##0'
    end
    object CDSet1HRET_ALW: TFloatField
      DisplayLabel = #47749#50696#53748#51649#49688#45817
      DisplayWidth = 12
      FieldName = 'HRET_ALW'
      DisplayFormat = '#,##0'
    end
    object CDSet1RET_ALW: TFloatField
      DisplayLabel = #53748#51649#49688#45817
      FieldName = 'RET_ALW'
      DisplayFormat = '#,##0'
    end
    object CDSet1RET_PY: TFloatField
      DisplayLabel = #53748#51649#44552
      DisplayWidth = 12
      FieldName = 'RET_PY'
      DisplayFormat = '#,##0'
    end
    object CDSet1RETMN_APP: TFloatField
      DisplayLabel = #53748#51649#44552#51201#50857#50984
      DisplayWidth = 12
      FieldName = 'RETMN_APP'
      DisplayFormat = '#.0'
    end
    object CDSet1RET_ALW_APP: TIntegerField
      DisplayLabel = #53748#51649#49688#45817#51648#44553#50984
      DisplayWidth = 14
      FieldName = 'RET_ALW_APP'
    end
    object CDSet1EDIT_DT: TStringField
      Alignment = taCenter
      DisplayLabel = #49688#51221#51068
      DisplayWidth = 10
      FieldName = 'EDIT_DT'
      EditMask = '9999-99-99;0;_'
    end
    object CDSet1EDIT_ID: TStringField
      Alignment = taCenter
      DisplayLabel = #49688#51221#51088
      DisplayWidth = 8
      FieldName = 'EDIT_ID'
    end
  end
  object AdvExcel1: TAdvExcel
    ExeName = 'Excel'
    FilterReturnedData = False
    StripCRLF = False
    Left = 55
    Top = 226
  end
end
