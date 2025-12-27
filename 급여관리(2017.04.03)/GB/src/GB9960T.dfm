object GB9960S: TGB9960S
  Left = 451
  Top = 301
  BorderStyle = bsSingle
  Caption = '[GB9960S]-'#44553#50668#45236#50669'/'#49548#44553#48516'/'#52264#50529' '#51312#54924
  ClientHeight = 555
  ClientWidth = 633
  Color = clBtnFace
  Font.Charset = HANGEUL_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = #44404#47548#52404
  Font.Style = []
  FormStyle = fsMDIChild
  KeyPreview = True
  OldCreateOrder = True
  Position = poScreenCenter
  Visible = True
  OnClose = FormClose
  OnCloseQuery = FormCloseQuery
  OnCreate = FormCreate
  OnKeyDown = FormKeyDown
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 12
  object stgd_Data: TAdvStringGrid
    Left = 0
    Top = 123
    Width = 633
    Height = 371
    Cursor = crDefault
    Align = alClient
    ColCount = 10
    DefaultRowHeight = 21
    RowCount = 97
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = []
    Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRangeSelect, goDrawFocusSelected]
    ParentFont = False
    ScrollBars = ssBoth
    TabOrder = 5
    OnDrawCell = stgd_DataDrawCell
    OnKeyPress = stgd_DataKeyPress
    OnCanEditCell = stgd_DataCanEditCell
    OnCheckBoxClick = stgd_DataCheckBoxClick
    ActiveCellFont.Charset = DEFAULT_CHARSET
    ActiveCellFont.Color = clWindowText
    ActiveCellFont.Height = -11
    ActiveCellFont.Name = 'MS Sans Serif'
    ActiveCellFont.Style = [fsBold]
    AutoNumAlign = True
    ControlLook.FixedGradientHoverFrom = clGray
    ControlLook.FixedGradientHoverTo = clWhite
    ControlLook.FixedGradientDownFrom = clGray
    ControlLook.FixedGradientDownTo = clSilver
    ControlLook.DropDownHeader.Font.Charset = DEFAULT_CHARSET
    ControlLook.DropDownHeader.Font.Color = clWindowText
    ControlLook.DropDownHeader.Font.Height = -11
    ControlLook.DropDownHeader.Font.Name = 'Tahoma'
    ControlLook.DropDownHeader.Font.Style = []
    ControlLook.DropDownHeader.Visible = True
    ControlLook.DropDownHeader.Buttons = <>
    ControlLook.DropDownFooter.Font.Charset = DEFAULT_CHARSET
    ControlLook.DropDownFooter.Font.Color = clWindowText
    ControlLook.DropDownFooter.Font.Height = -11
    ControlLook.DropDownFooter.Font.Name = 'MS Sans Serif'
    ControlLook.DropDownFooter.Font.Style = []
    ControlLook.DropDownFooter.Visible = True
    ControlLook.DropDownFooter.Buttons = <>
    Filter = <>
    FilterDropDown.Font.Charset = DEFAULT_CHARSET
    FilterDropDown.Font.Color = clWindowText
    FilterDropDown.Font.Height = -11
    FilterDropDown.Font.Name = 'MS Sans Serif'
    FilterDropDown.Font.Style = []
    FilterDropDownClear = '(All)'
    FixedColWidth = 25
    FixedFont.Charset = DEFAULT_CHARSET
    FixedFont.Color = clWindowText
    FixedFont.Height = -11
    FixedFont.Name = 'Tahoma'
    FixedFont.Style = [fsBold]
    FloatFormat = '%.2f'
    Look = glClassic
    PrintSettings.DateFormat = 'dd/mm/yyyy'
    PrintSettings.Font.Charset = DEFAULT_CHARSET
    PrintSettings.Font.Color = clWindowText
    PrintSettings.Font.Height = -11
    PrintSettings.Font.Name = 'MS Sans Serif'
    PrintSettings.Font.Style = []
    PrintSettings.FixedFont.Charset = DEFAULT_CHARSET
    PrintSettings.FixedFont.Color = clWindowText
    PrintSettings.FixedFont.Height = -11
    PrintSettings.FixedFont.Name = 'MS Sans Serif'
    PrintSettings.FixedFont.Style = []
    PrintSettings.HeaderFont.Charset = DEFAULT_CHARSET
    PrintSettings.HeaderFont.Color = clWindowText
    PrintSettings.HeaderFont.Height = -11
    PrintSettings.HeaderFont.Name = 'MS Sans Serif'
    PrintSettings.HeaderFont.Style = []
    PrintSettings.FooterFont.Charset = DEFAULT_CHARSET
    PrintSettings.FooterFont.Color = clWindowText
    PrintSettings.FooterFont.Height = -11
    PrintSettings.FooterFont.Name = 'MS Sans Serif'
    PrintSettings.FooterFont.Style = []
    PrintSettings.PageNumSep = '/'
    ScrollWidth = 16
    SearchFooter.FindNextCaption = 'Find &next'
    SearchFooter.FindPrevCaption = 'Find &previous'
    SearchFooter.Font.Charset = DEFAULT_CHARSET
    SearchFooter.Font.Color = clWindowText
    SearchFooter.Font.Height = -11
    SearchFooter.Font.Name = 'MS Sans Serif'
    SearchFooter.Font.Style = []
    SearchFooter.HighLightCaption = 'Highlight'
    SearchFooter.HintClose = 'Close'
    SearchFooter.HintFindNext = 'Find next occurence'
    SearchFooter.HintFindPrev = 'Find previous occurence'
    SearchFooter.HintHighlight = 'Highlight occurences'
    SearchFooter.MatchCaseCaption = 'Match case'
    Version = '5.8.7.0'
    ColWidths = (
      25
      64
      64
      64
      64
      64
      64
      64
      64
      64)
  end
  object Panel1: TPanel
    Left = 0
    Top = 494
    Width = 633
    Height = 42
    Align = alBottom
    BevelInner = bvLowered
    TabOrder = 1
  end
  object Pnl_Progress: TPanel
    Left = 157
    Top = 261
    Width = 291
    Height = 61
    BevelInner = bvLowered
    BevelWidth = 2
    TabOrder = 2
    Visible = False
    object Label9: TLabel
      Left = 14
      Top = 12
      Width = 114
      Height = 13
      Caption = #52376#47532#51473#51077#45768#45796'...'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlue
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object PgBar: TProgressBar
      Left = 13
      Top = 32
      Width = 265
      Height = 16
      TabOrder = 0
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 0
    Width = 633
    Height = 123
    Align = alTop
    BevelInner = bvLowered
    BevelOuter = bvNone
    TabOrder = 0
    object Label6: TLabel
      Left = 251
      Top = 93
      Width = 70
      Height = 20
      Alignment = taCenter
      AutoSize = False
      Caption = #51648#44553#48337#50896
      Color = clNavy
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clAqua
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Layout = tlCenter
      Visible = False
    end
    object rg_JobType: TRzRadioGroup
      Left = 28
      Top = 18
      Width = 242
      Height = 40
      Caption = ' '
      Columns = 5
      Ctl3D = True
      FlatColor = clNavy
      FlatColorAdjustment = 130
      Font.Charset = ANSI_CHARSET
      Font.Color = clBlack
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = []
      GradientColorStyle = gcsMSOffice
      ItemFrameColor = 8409372
      ItemHotTrack = True
      ItemHighlightColor = 2203937
      ItemIndex = 0
      Items.Strings = (
        #51068#48152#51649'          '
        #53945#49688#52824#47308#49324' ')
      ParentCtl3D = False
      ParentFont = False
      TabOrder = 8
    end
    object bbt_Query: TBitBtn
      Left = 449
      Top = 12
      Width = 90
      Height = 25
      Caption = #51312#54924'(&F)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 4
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
    object ed_Id: TEdit
      Left = 117
      Top = 89
      Width = 52
      Height = 20
      CharCase = ecUpperCase
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 7
      ParentFont = False
      TabOrder = 0
      OnChange = ed_IdChange
      OnExit = ed_IdExit
      OnKeyDown = ed_IdKeyDown
    end
    object dtp_Pydt: TDateTimePicker
      Left = 117
      Top = 66
      Width = 154
      Height = 20
      Date = 36284.494093518520000000
      Time = 36284.494093518520000000
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      TabOrder = 1
    end
    object ed_Name: TEdit
      Left = 171
      Top = 89
      Width = 99
      Height = 20
      TabStop = False
      Color = clBtnFace
      ImeName = #54620#44397#50612'('#54620#44544')'
      ReadOnly = True
      TabOrder = 5
    end
    object dblcbx_Pycd: TDBLookupComboBox
      Left = 402
      Top = 66
      Width = 141
      Height = 20
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'SMAGRP_CD'
      ListField = 'KOR_NM'
      ListSource = GBDMS.DS_Py_Kind
      ParentFont = False
      TabOrder = 2
    end
    object dblcbx_Hospi_Cls: TDBLookupComboBox
      Left = 319
      Top = 93
      Width = 141
      Height = 20
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'CCD'
      ListField = 'CODNAME'
      ListSource = GBDMS.DataSource101
      ParentFont = False
      TabOrder = 3
      Visible = False
    end
    object bbt_Exit: TBitBtn
      Left = 540
      Top = 12
      Width = 90
      Height = 25
      Caption = #51333#47308'(&X)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 6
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
    object RzPanel3: TRzPanel
      Left = 26
      Top = 6
      Width = 90
      Height = 22
      Caption = #51649#51333#44396#48516
      Color = clHotLight
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 7
    end
    object RzPanel1: TRzPanel
      Left = 26
      Top = 65
      Width = 90
      Height = 22
      Caption = #44553#50668#51068#51088
      Color = clHotLight
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 9
    end
    object RzPanel2: TRzPanel
      Left = 311
      Top = 65
      Width = 90
      Height = 22
      Caption = #44553#50668#44396#48516
      Color = clHotLight
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 10
    end
    object RzPanel4: TRzPanel
      Left = 26
      Top = 87
      Width = 90
      Height = 22
      Caption = #44060#51064#48264#54840
      Color = clHotLight
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 11
    end
  end
  object Memo1: TMemo
    Left = 136
    Top = 320
    Width = 321
    Height = 89
    ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
    Lines.Strings = (
      'Memo1')
    TabOrder = 3
    Visible = False
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 536
    Width = 633
    Height = 19
    Panels = <>
  end
  object DS1: TDataSource
    DataSet = CDSet1
    Left = 71
    Top = 206
  end
  object CDSet1: TADOQuery
    Connection = GBDMS.ADOConnection1
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      
        '  SELECT PY_DT,PY_CD,HOSPI_CLS,ID,END_CLS,JOBTYPE_CD,NM,SSN,JOBT' +
        'YPE1_CD   , '
      '             /*'#48376#48393'100%*/              PYMT_HUND,   '
      '             /*'#48376#48393'*/                  PYMT_BON,    '
      '             /*'#51649#52293#49688#45817'*/              DUTY_ALW,    '
      '             /*'#51649#47924#49688#45817'*/              JOB_ALW,     '
      '             /*'#51652#47308#49688#45817'*/              TRT_ALW,     '
      '             /*'#51648#51221#51652#47308#49688#45817'*/          PRTRT_ALW,   '
      '             /*'#44592#49696#49688#45817'*/              TECH_ALW,    '
      '             /*'#52636#45225#49688#45817'*/              MNTR_ALW,    '
      '             /*'#48324#51221#49688#45817'*/              SPEC_ALW,    '
      '             /*'#44048#49324#49688#45817'*/              AUDT_ALW,    '
      '             /*'#48708#49436#49688#45817'*/              SEC_ALW,     '
      '             /*'#48152#51109#49688#45817'*/              LDR_ALW,     '
      '             /*'#51221#50529#49688#45817'*/              FXMN_ALW,    '
      '             /*'#51109#44592#44540#49549#49688#45817'*/          LTERM_ALW,   '
      '             /*'#44032#44228#48372#51312#49688#45817'*/          LVSPRT_ALW,  '
      '             /*'#44553#49885#48372#51312#48708'*/            MEAL_SPRT_M, '
      '             /*'#44368#53685#48372#51312#48708'*/            TRAF_SPRT_M, '
      '             /*'#44032#51313#49688#45817'*/              FAMLY_ALW,   '
      '             /*'#50948#54744#49688#45817'*/              DNGR_ALW,    '
      '             /*'#45824#50864#49688#45817'*/              DWOO_ALW,    '
      '             /*'#44592#53440#49688#45817'1*/             OTH1_ALW,    '
      '             /*'#44592#53440#49688#45817'2*/             OTH2_ALW,    '
      '             /*'#44592#53440#49688#45817'3*/             OTH3_ALW,    '
      '             /*'#44592#53440#51648#44553'1*/             OTHER_PY1,   '
      '             /*'#44592#53440#51648#44553'2*/             OTHER_PY2,   '
      '             /*'#51473#44256#54617#51088#44552'*/            TEEN_FEE,    '
      '             /*'#45824#54617#54617#48708#48372#51312'*/          UNIV_SPRT,   '
      '             /*'#50629#47924#48372#51312#48708'*/            PRMT_ALW,    '
      '             /*'#55092#51068#44540#47924#49688#45817'*/          HOLI_ALW,    '
      '             /*'#49884#44036#50808#49688#45817'*/            OT_ALW,      '
      '             /*'#50556#44036#44540#47924#49688#45817'*/          NGT_ALW,     '
      '             /*'#53685#49345#50556#44540#49688#45817'*/          NNGT_ALW,    '
      '             /*'#49884#44036#51228#49884#44036#44553'*/          PTM_PTMPY,   '
      '             /*'#49884#44036#51228#65327#65332#49688#45817'*/        PTM_OTPY,    '
      '             /*'#49345#50668#44552'*/                BNS,         '
      '             /*'#53945#48324#49345#50668#44552'*/            SPC_BNS,     '
      '             /*'#44032#44228#51648#50896#48708'*/            PTRAIN_MN,   '
      '             /*'#51221#44540#49688#45817'*/              ATT_ALW,     '
      '             /*'#49457#44284#44553'*/                INCNTIV,     '
      '             /*'#50672#50900#52264#49688#45817'*/            NOREST_ALW,  '
      '             /*'#44553#50668#44049#44540#49464'*/            PY_GATAX,    '
      '             /*'#44553#50668#49464#50529#44277#51228'*/          PY_TAX_D,    '
      '             /*'#44553#50668#44592#44552#52636#50672#44552'*/        PY_FUND_MN,  '
      '             /*'#44049#44540#49464#51669#49688#50529'*/          PY_GATAX_C,  '
      '             /*'#44553#50668#51452#48124#49464'*/            PY_RES_TAX,  '
      '             /*'#49345#50668#44049#44540#49464'*/            BNS_GATAX,   '
      '             /*'#49345#50668#49464#50529#44277#51228'*/          BNS_TAX_D,   '
      '             /*'#49345#50668#44592#44552#52636#50672'*/          BNS_FUND_MN, '
      '             /*'#49345#50668#44049#44540#49464#51669#49688'*/        BNS_GATAX_C, '
      '             /*'#49345#50668#51452#48124#49464'*/            BNS_RES_TAX, '
      '             /*'#51116#54805#51200#52629'*/              JAEH_SVG,    '
      '             /*'#44540#47196#51088#51109#44592#51200#52629'*/        WKER_SVG,    '
      '             /*'#45453#50612#52492#53945#48324#49464'*/          RURAL_TAX,   '
      '             /*'#48708#44284#49464'*/                EXEMPT,      '
      '             /*'#44368#50896#44277#51228#44552'*/            TEACH_MN,    '
      '             /*'#44368#50896#44277#51228#45824#52636'*/          TEACH_LND,   '
      '             /*'#44397#48124#50672#44552'*/              NPEN_MONY,   '
      '             /*'#51032#47308#48372#54744#47308'*/            CAREINS_MN,  '
      '             /*'#47560#51012#44552#44256#49345#54872'*/          VILBNK_RPY,  '
      '             /*'#45432#51312#54924#48708'*/              UNFEE_DED,   '
      '             /*'#44592#49689#49324#48708'*/              DON_DED,     '
      '             /*'#51109#44592#48156#51204#44592#44552'*/          LFUND_DED,   '
      '             /*'#44036#54840#54801#54924#48708'*/            ASCN_DED,    '
      '             /*'#54632#49688#54924#48708'*/              HAMSU_DED,   '
      '             /*'#51452#52264#50836#44552'*/              PARKI_DED,   '
      '             /*'#51008#54665#45824#52636#49345#54872'*/          BNKLN_DED,   '
      '             /*'#44592#48512#44552'*/                DONAT_MONY,  '
      '             /*'#44592#53440#53580#45768#49828'*/            OTH_TENNIS,  '
      '             /*'#44592#53440#51032#44397'*/              OTH_DR,      '
      '             /*'#44592#53440#45236#44284#51076#49345'*/          OTH_INLAB,   '
      '             /*'#44592#53440#44277#51228#44552#50529'1*/         OTH_D_MN1,   '
      '             /*'#44592#53440#44277#51228#44552#50529'2*/         OTH_D_MN2,   '
      '             /*'#51221#49328#50696#52824#44552'*/            DEPOSIT,     '
      '             /*'#46020#49436#51105#51648#45824'*/            BOOK_MAGA,   '
      '             /*'#44256#50857#48372#54744'*/              EMP_INS,     '
      '             /*'#49328#51116#48372#54744'*/              INDI_INS,    '
      '             /*'#44277#51228#50529#44228'*/              D_MONY_SUM,  '
      '             /*'#44553#50668#52509#50529'*/              PY_T_SUM,    '
      '             /*'#49892#49688#47161#50529'*/              NETINCOM,    '
      '             /*'#52292#44428#44032#50517#47448'*/            CREDIT_FS,   '
      '             /*'#45817#51649#48708'*/                ONWTCH_MN,   '
      '             /*'#47749#51208#55092#44032#48708'*/            TVAC_BON,    '
      '             /*'#50672#44396#48372#51312#48708'*/            RSRCH_ALW,   '
      '             /*'#44397#44256#44368#50896#48372#51312'*/          NT_TEACH_S,  '
      '             /*'#51221#50529#44368#50977#51648#50896#48708'*/        FX_EDU_S,    '
      '             /*'#44368#51116#50672#44396#48708'*/            TEXT_RSRCH,  '
      '             /*'#44368#49688#51649#50672#44396#48708'*/          PROF_RSRCH,  '
      '             /*'#44368#49688#51649#52824#44284#49457#44284#44553'*/      PROF_DENBN,  '
      '             /*'#47749#51208#44540#47924#49688#45817'*/          TVAC_WKALW,  '
      '             /*'#48324#51221#51649#52293#49688#45817'*/          SP_C_ALW,    '
      '             /*'#48324#51221#50629#47924#48372#51312#49688#45817'*/      SP_P_ALW,'
      '                                       OTH_TENNIS,'
      '             /*'#48324#51221#51204#47928#51649#49688#45817'*/        SP_E_ALW,    '
      '             /*'#53685#49345#51076#44552'*/              NORMAL_SAL,  '
      
        '             /*'#47749#51208#44540#47924#49688#45817'*/          ISNULL(COO_TRT_ALW,0) COO_TRT_A' +
        'LW,  '
      '             EDIT_ID     FROM GBMOSALT              '
      '   WHERE PY_DT = '#39'20041017'#39'             '
      '     AND PY_CD = '#39'1'#39'  '
      '     AND HOSPI_CLS = '#39'1'#39'   '
      '     AND JOBTYPE1_CD = '#39'1'#39'   '
      '     AND ID = ISNULL('#39'02370'#39' , ID) ')
    Left = 32
    Top = 200
  end
  object UpdateQuery: TADOQuery
    Connection = GBDMS.ADOConnection1
    Parameters = <>
    Left = 280
    Top = 152
  end
end
