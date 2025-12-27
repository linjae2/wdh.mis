object GB6400S: TGB6400S
  Left = 281
  Top = 209
  BorderStyle = bsSingle
  Caption = 'GB6400S-'#53748#51649#45236#50669#51200#51109
  ClientHeight = 499
  ClientWidth = 854
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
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
  TextHeight = 13
  object Panel2: TPanel
    Left = 0
    Top = 0
    Width = 854
    Height = 61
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
      Left = 312
      Top = 13
      Width = 98
      Height = 32
      Hint = #51312#54924#45236#50857#51012' PC'#47196' '#51200#51109#54633#45768#45796'.'
      Caption = 'PC'#47196' '#51200#51109
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000120B0000120B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
        333333FFFFFFFFFFFFF33000077777770033377777777777773F000007888888
        00037F3337F3FF37F37F00000780088800037F3337F77F37F37F000007800888
        00037F3337F77FF7F37F00000788888800037F3337777777337F000000000000
        00037F3FFFFFFFFFFF7F00000000000000037F77777777777F7F000FFFFFFFFF
        00037F7F333333337F7F000FFFFFFFFF00037F7F333333337F7F000FFFFFFFFF
        00037F7F333333337F7F000FFFFFFFFF00037F7F333333337F7F000FFFFFFFFF
        00037F7F333333337F7F000FFFFFFFFF07037F7F33333333777F000FFFFFFFFF
        0003737FFFFFFFFF7F7330099999999900333777777777777733}
      NumGlyphs = 2
      ParentShowHint = False
      ShowHint = True
      OnClick = spbt_SaveFileClick
    end
    object Label5: TLabel
      Left = 416
      Top = 11
      Width = 140
      Height = 13
      Alignment = taCenter
      Caption = 'PC'#50640' '#51200#51109#46104#45716' '#54028#51068#47749
      Color = clTeal
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clAqua
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentColor = False
      ParentFont = False
      Layout = tlCenter
    end
    object Label6: TLabel
      Left = 18
      Top = 19
      Width = 56
      Height = 13
      Caption = #51089#50629#51068#51088
    end
    object bbt_Query: TBitBtn
      Left = 197
      Top = 12
      Width = 82
      Height = 34
      Caption = #51312#54924'(&F)'
      TabOrder = 0
      OnClick = bbt_QueryClick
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
    object bbt_Exit: TBitBtn
      Left = 761
      Top = 13
      Width = 82
      Height = 34
      Caption = #51333#47308'(&X)'
      TabOrder = 1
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
    end
    object ed_SaveFile: TEdit
      Left = 414
      Top = 27
      Width = 275
      Height = 21
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      ReadOnly = True
      TabOrder = 2
    end
    object dtp_DT: TDateTimePicker
      Left = 84
      Top = 16
      Width = 97
      Height = 21
      Date = 36076.659805787040000000
      Time = 36076.659805787040000000
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 3
    end
  end
  object DBGridEH1: TDBGridEH
    Left = 0
    Top = 61
    Width = 854
    Height = 419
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
    Top = 480
    Width = 854
    Height = 19
    Panels = <>
  end
  object Memo1: TMemo
    Left = 56
    Top = 344
    Width = 769
    Height = 113
    ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
    Lines.Strings = (
      'Memo1')
    TabOrder = 3
    Visible = False
  end
  object Svdlg_File: TSaveDialog
    Filter = 'Text_File(*.txt)|*.txt|*.TXT'
    InitialDir = 'C:\'
    Options = [ofHideReadOnly, ofAllowMultiSelect, ofFileMustExist, ofEnableSizing]
    Left = 568
    Top = 48
  end
  object DS1: TDataSource
    DataSet = CDSet1
    Left = 276
    Top = 48
  end
  object CDSet1: TADOQuery
    Connection = GBDMS.ADOConnection1
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      '   SELECT       A.ID'#9#9#9#9#9#9'/*'#44060#51064#48264#54840'*/'#9#9'ID,            '
      '   '#9#9#9'A.ADJMT_DT'#9#9#9#9'/*'#51089#50629#51068#51088'*/'#9#9'ADJMT_DT,      '
      '   '#9#9#9'MAX(A.RET_DT)'#9#9#9#9'/*'#53748#51649#51068#51088'*/'#9#9'RET_DT,        '
      '   '#9#9#9'MAX(A.MID_RET_DT)'#9#9#9'/*'#51473#44036#53748#51649#51068#51088'*/'#9'MID_RET_DT,    '
      '   '#9#9#9'MAX(A.JOBTYPE_CD)'#9#9#9'/*'#51649#51333#53076#46300'*/'#9#9'JOBTYPE_CD,    '
      '   '#9#9#9'MAX(A.NM)'#9#9#9#9#9'/*'#49457#47749'*/'#9#9'     NM,            '
      '   '#9#9#9'MAX(A.SSN)'#9#9#9#9'/*'#51452#48124#46321#47197#48264#54840'*/'#9'SSN,           '
      '   '#9#9#9'MAX(A.JOBTYPE1_CD)'#9#9#9'/*'#51649#51333#44396#48516'*/'#9#9'JOBTYPE1_CD,   '
      '   '#9#9#9'MAX(A.POSRK_CD)'#9#9#9'/*'#51649#44553#53076#46300'*/'#9#9'POSRK_CD,      '
      '   '#9#9#9'MAX(A.COST_UNT_CD)'#9#9#9'/*'#52293#51076#54924#44228#45800#50948#53076#46300'*/COST_UNT_CD,   '
      '   '#9#9#9'MAX(A.CU_DUTY_CD)'#9#9#9'/*'#54788#51116#51649#52293#53076#46300'*/'#9'CU_DUTY_CD,    '
      '   '#9#9#9'MAX(A.PYSTEP)'#9#9#9#9'/*'#54840#48393'*/'#9#9'     PYSTEP,        '
      
        '   '#9#9#9'MAX(CASE (CASE A.MID_RET_DT WHEN NULL THEN '#39'Y'#39' ELSE       ' +
        '     '
      
        '   '#9#9#9'          (CASE A.RET_DT WHEN A.MID_RET_DT THEN '#39'Y'#39' ELSE '#39 +
        'N'#39' END) END) '
      '   '#9#9#9'    WHEN '#39'Y'#39' THEN A.IN_HOSPI_DT '
      
        '   '#9#9#9'    ELSE (CONVERT(CHAR,CONVERT(INTEGER,SUBSTRING(A.MID_RET' +
        '_DT,1,4)) + 1)||'#39'0101'#39')  '
      '   '#9#9'         END)           '#9#9#9#9'/*'#51077#49324#51068#51088'*/'#9#9'IN_HOSPI_DT,        '
      '   '#9#9#9'MAX(A.TELEPHONE)'#9#9#9#9'/*'#50672#46973#52376#51204#54868#48264#54840'*/'#9'TELEPHONE,          '
      '   '#9#9#9'MAX(A.ADDR)'#9#9#9#9#9'/*'#51452#49548'*/'#9#9'     ADDR,               '
      '   '#9#9#9'MAX(A.RET_RSN)'#9#9#9#9#9'/*'#53748#51649#49324#50976'*/'#9#9'RET_RSN,            '
      '   '#9#9#9'MAX(A.T_WK_DAYS)'#9#9#9#9'/*'#52509#44540#47924#51068#49688'*/'#9#9'T_WK_DAYS,          '
      '   '#9#9'     MAX(A.RET_ALW)'#9#9#9#9#9'/*'#53748#51649#49688#45817'*/'#9#9'RET_ALW,            '
      '   '#9#9'     MAX(A.RET_INCM_D)'#9#9#9#9'/*'#53748#51649#49548#46301#44277#51228'*/'#9'RET_INCM_D,         '
      '   '#9#9'     MAX(A.RET_INCM_T)'#9#9#9#9'/*'#53748#51649#49548#46301#44284#49464#54364#51456'*/'#9'RET_INCM_T,    '
      '   '#9#9'     MAX(A.AVR_TAXST)'#9#9#9#9'/*'#54217#44512#44284#49464#54364#51456'*/'#9'AVR_TAXST,          '
      '   '#9#9'     MAX(A.EXP_WORKAT)'#9#9#9#9'/*'#50672#54217#44512#49328#52636#49464#50529'*/'#9'EXP_WORKAT,         '
      '   '#9#9'     MAX(A.COMPUT_TAX)'#9#9#9#9'/*'#49328#52636#49464#50529'*/'#9#9'COMPUT_TAX,         '
      '   '#9#9'     MAX(A.TAXD)'#9#9#9#9#9'/*'#49464#50529#44277#51228'*/'#9#9'TAXD,               '
      '   '#9#9'     MAX(A.GATAX)'#9#9#9#9#9'/*'#44049#44540#49464'*/'#9#9'GATAX,              '
      '   '#9#9'     MAX(A.RES_TAX)'#9#9#9#9#9'/*'#51452#48124#49464'*/'#9#9'RES_TAX,            '
      '   '#9#9#9'MAX(A.DB_MON_CNT)'#9#9#9#9'/*'#44048#50529#50900#49688'*/'#9#9'DB_MON_CNT,         '
      '   '#9#9#9'MAX(A.PA_MON_CNT)'#9#9#9#9'/*'#54028#44204#50900#49688'*/'#9#9'PA_MON_CNT,         '
      '   '#9#9#9'MAX(A.ACCU_MON)'#9#9#9#9'/*'#45572#51201#50900#49688'*/'#9#9'ACCU_MON,           '
      '   '#9#9#9'MAX(A.ACCU_YR)'#9#9#9#9#9'/*'#45572#51201#45380#49688'*/'#9#9'ACCU_YR,            '
      '   '#9#9'     MAX(A.RETMN_APP)'#9#9#9#9'/*'#53748#51649#44552#51201#50857#50984'*/'#9'RETMN_APP,          '
      '   '#9#9#9'MAX(A.YEAR_YN)'#9#9#9#9#9'/*'#51092#50668#44060#50900#51012' 1'#45380#51004#47196'*/'#9'YEAR_YN,       '
      '   '#9#9#9'MAX(A.HRET_YN)'#9#9#9#9#9'/*'#47749#50696#53748#51649#50668#48512'*/'#9'HRET_YN,            '
      '   '#9#9'     MAX(A.HRET_ALW)'#9#9#9#9'/*'#47749#50696#53748#51649#49688#45817'*/'#9'HRET_ALW,           '
      '   '#9#9'     MAX(A.RINSU_MONY)'#9#9#9#9'/*'#45800#52404#53748#51649#48372#54744#44552'*/'#9'RINSU_MONY,         '
      '   '#9#9'     MAX(A.YMVAC)'#9#9#9#9#9'/*'#45380#50900#52264'*/'#9#9'YMVAC,              '
      '   '#9#9'     MAX(A.AVR_SALARY)'#9#9#9#9'/*'#54217#44512#51076#44552'*/'#9#9'AVR_SALARY,         '
      '   '#9#9'     MAX(A.RET_MONY)'#9#9#9#9'/*'#53748#51649#44552'*/'#9#9'RET_MONY,           '
      '   '#9#9'     MAX(A.B_OTH_PY)'#9#9#9#9'/*'#49345#50668#44552#48324#46020#51648#44553'*/'#9'B_OTH_PY,           '
      '   '#9#9'     MAX(A.HOLI_PY)'#9#9#9#9#9'/*'#55092#51068#48324#46020#51648#44553'*/'#9'HOLI_PY,            '
      '   '#9#9'     MAX(A.OT_PY)'#9#9#9#9#9'/*'#49884#44036#50808#48324#46020#51648#44553'*/'#9'OT_PY,              '
      '   '#9#9'     MAX(A.NGT_PY)'#9#9#9#9#9'/*'#50556#44036#48324#46020#51648#44553'*/'#9'NGT_PY,             '
      '   '#9#9'     MAX(A.NPEN_BON)'#9#9#9#9'/*'#51204#54872#44552#48376#50896#48512#45812'*/'#9'NPEN_BON,           '
      '   '#9#9'     MAX(A.NPEN_PA)'#9#9#9#9#9'/*'#51204#54872#44552#54028#44204#48512#45812'*/'#9'NPEN_PA,            '
      '   '#9#9'     MAX(A.MEAL_SPRT_RET)'#9#9#9'/*'#44553#49885#48708' '#54872#51077'*/'#9#9'MEAL_SPRT_RET, '
      '   '#9#9'     MAX(A.TRAF_SPRT_RET)'#9#9#9'/*'#44368#53685#48708' '#54872#51077'*/'#9#9'TRAF_SPRT_RET, '
      '   '#9#9'     MAX(A.NOREST_RET)'#9#9#9#9'/*'#50900#52264#49688#45817' '#54872#51077'*/'#9'NOREST_RET,         '
      '   '#9#9'     MAX(A.CAREINS_MN)'#9#9#9#9'/*'#51032#47308#48372#54744#47308'*/'#9#9'CAREINS_MN,         '
      '   '#9#9'     MAX(A.PY_RET)'#9#9#9#9#9'/*'#44553#50668' '#54872#51077'*/'#9#9'PY_RET,             '
      '   '#9#9'     MAX(A.TAX_RET)'#9#9#9#9#9'/*'#49464#50529#44277#51228'('#54872#51077')*/'#9'TAX_RET,            '
      
        '   '#9#9'     MAX(A.CREDIT_ATTMONY)'#9#9#9'/*'#52292#44428#50517#47448#44552'*/'#9#9'CREDIT_ATTMONY,    ' +
        ' '
      '   '#9#9'     MAX(A.EMP_INS)'#9#9#9#9#9'/*'#44256#50857#48372#54744#47308'*/'#9#9'EMP_INS,            '
      '   '#9#9'     MAX(A.NORMAL_SAL)'#9#9#9#9'/*'#53685#49345#51076#44552'*/'#9#9'NORMAL_SAL,         '
      
        '   '#9#9'     MAX(A.REAL_RET_MN - A.CREDIT_ATTMONY)'#9#9'/*'#53748#51649#44552#49892#51077#44552#50529'*/'#9'REA' +
        'L_RET_MN,  '
      '   '#9#9#9'MAX(A.RPT_ACCU_MON)'#9#9#9#9'/*'#50896#52380#51669#49688#50857' '#45572#51201#50900#49688'*/'#9'RPT_ACCU_MON,      '
      '   '#9#9#9'MAX(A.RPT_ACCU_YR)'#9#9#9#9'/*'#50896#52380#51669#49688#50857' '#45572#51201#45380#49688'*/'#9'RPT_ACCU_YR,       '
      
        '   '#9#9'     MAX(A.RPT_MINUS_MONY)'#9#9#9'/*'#44048#50529#44552#50529'*/'#9#9'RPT_MINUS_MONY,     ' +
        '    '
      
        '   '#9#9'     MAX(A.RPT_MON_MONY)'#9#9#9#9'/*'#51092#50668#44060#50900#48516' '#44552#50529'*/'#9'RPT_MON_MONY,     ' +
        '      '
      '   '#9#9#9'MAX(A.RPT_96_TERM)'#9#9#9#9'/*96'#45380#51060#54980' '#44540#47924#51068#49688'*/'#9'RPT_96_TERM,       '
      
        '   '#9#9#9'MAX(A.RPT_HRET_RMD_MON)'#9#9#9'/*'#51221#45380#44620#51648#51032' '#50900#49688'*/'#9'RPT_HRET_RMD_MON,  ' +
        '     '
      
        '   '#9#9#9'MAX(A.RPT_RET_ALW_APP)'#9#9#9'/*'#53748#51649#49688#45817' '#51201#50857#50984'*/'#9'RPT_RET_ALW_APP,    ' +
        '    '
      
        '   '#9#9'     MAX(A.RPT_BORA_RET_MONY)'#9#9#9'/*'#48372#46972#47588#48512#45812' '#53748#51649#44552'*/'#9'RPT_BORA_RET_' +
        'MONY, '
      
        '   '#9#9'     MAX(A.RPT_BORA_RET_ALW)'#9#9#9'/*'#48372#46972#47588#48512#45812' '#53748#51649#49688#45817'*/'#9'RPT_BORA_RET_' +
        'ALW,  '
      
        '   '#9#9'     MAX(A.RPT_BORA_HRET_ALW)'#9#9#9'/*'#48372#46972#47588#48512#45812' '#47749#53748#49688#45817'*/'#9'RPT_BORA_HRE' +
        'T_ALW, '
      
        '   '#9#9'     MAX(A.RPT_BORA_RET_MONY + A.RPT_BORA_HRET_ALW +       ' +
        '                         '
      
        '   '#9#9'         A.RPT_BORA_RET_ALW)'#9'/*'#48372#46972#47588#48512#45812' '#52509#50529'*/'#9'          RPT_BOR' +
        'A_RET_TOT,      '
      
        '   '#9#9'     MAX(CONVERT(INTEGER,((A.AVR_SALARY*A.RETMN_APP+5)/10) ' +
        '* POWER(10,2)/POWER(10,2))*10)'#9'/*'#53748#51649#44552'1*/'#9#9'RPT_RET_MONY1,    '
      
        '   '#9#9'     MAX(CONVERT(INTEGER,((A.AVR_SALARY*A.RETMN_APP+5)/10) ' +
        ' * POWER(10,2)/POWER(10,2)) *10 +                               ' +
        '          '
      
        '   '#9#9'         RPT_MON_MONY)'#9'/*'#53748#51649#44552'+'#51092#50668#44060#50900#44552'*/'#9'          RPT_RET_MONY' +
        '_TOT1,'
      
        '   '#9#9'     MAX(CONVERT(INTEGER,((A.AVR_SALARY*A.RETMN_APP+5)/10) ' +
        ' * POWER(10,2)/POWER(10,2)) *10 +                               ' +
        '          '
      
        '   '#9#9'         RPT_MON_MONY  - RPT_MINUS_MONY)/*'#53748#51649#44552'+'#51092#50668'-'#44048#50529'*/RPT_RE' +
        'T_MONY_TOT2,'
      
        '   '#9#9'     MAX(CONVERT(INTEGER,((A.AVR_SALARY*A.RPT_96_TERM/365+5' +
        ')/10)  * POWER(10,2)/POWER(10,2)) *10)'#9'/*'#53748#51649#44552'2*/'#9'RPT_RET_MONY2,  ' +
        '  '
      
        '   '#9#9'     MAX(CONVERT(INTEGER,(ACCU_MON / 12)  * POWER(10,2)/POW' +
        'ER(10,2)))'#9'/*'#45572#51201#50900#49688' / 12 */'#9'     ACCU_MON_DIV,               '
      
        '   '#9#9#9'MAX(A.ACCU_MON - (CEILING(A.ACCU_MON / 12)))'#9#9'/*?/12'#54980' '#51092#50668#44060#50900 +
        #49688'*/'#9'ACCU_MON_RMDR,         '
      
        '   '#9#9'     SUM(B.BASIC_PY  + B.DUTY_ALW    + B.JOB_ALW    +      ' +
        '                    '
      
        '   '#9'              B.TECH_ALW  + B.LTERM_ALW   + B.SPEC_ALW   +  ' +
        '                        '
      
        '   '#9'              B.DNGR_ALW  + B.TRAF_SPRT_M + B.TRT_ALW    +  ' +
        '                        '
      
        '   '#9'              B.PRTRT_ALW + B.MEAL_SPRT_M + B.LVSPRT_ALW +  ' +
        '                        '
      
        '   '#9'              B.FXMN_ALW  + B.HOLI_ALW    + B.OT_ALW     +  ' +
        '                        '
      
        '   '#9'              B.NGT_ALW   + B.FX_EDU_S)'#9'/*3'#44060#50900#52824#44553#50668#54633#44228'*/'#9'     PY' +
        '_TOT,       '
      
        '   '#9#9'     SUM(B.BNS       + B.NOREST_ALW  + B.SPC_BNS    +      ' +
        '                    '
      
        '   '#9'              B.PTRAIN_MN + B.ATT_ALW     + B.TVAC_BON   +  ' +
        '                        '
      
        '   '#9'              B.TEXT_RSRCH)'#9#9#9#9'/*1'#45380#52824#49345#50668#54633#44228'*/'#9'BNS_TOT,         ' +
        '  '
      
        '   '#9#9#9'CASE B.GB WHEN 1 THEN B.PY_YM ELSE '#39'0'#39' END  '#9#9'/*1'#44553#50668#51648#44553#45380#50900'*/'#9 +
        'PY_YM_1,        '
      
        '   '#9#9'     SUM(CASE B.GB WHEN 1 THEN B.BASIC_PY ELSE 0 END)'#9#9'/*1'#44592 +
        #48376#44553#50668'*/'#9#9'BASIC_PY_1,     '
      
        '   '#9#9'     SUM(CASE B.GB WHEN 1 THEN B.DUTY_ALW ELSE 0 END)'#9#9'/*1'#51649 +
        #52293#49688#45817'*/'#9#9'DUTY_ALW_1,     '
      
        '   '#9#9'     SUM(CASE B.GB WHEN 1 THEN B.JOB_ALW ELSE 0 END)'#9#9'/*1'#45824#50864 +
        '/'#51204#47928#49688#45817'*/'#9'JOB_ALW_1,      '
      
        '   '#9#9'     SUM(CASE B.GB WHEN 1 THEN B.TECH_ALW ELSE 0 END)'#9#9'/*1'#44592 +
        #49696#49688#45817'*/'#9#9'TECH_ALW_1,     '
      
        '   '#9#9'     SUM(CASE B.GB WHEN 1 THEN B.LTERM_ALW ELSE 0 END)'#9#9'/*1' +
        #51109#44592#44540#49549#49688#45817'*/'#9'LTERM_ALW_1,    '
      
        '   '#9#9'     SUM(CASE B.GB WHEN 1 THEN B.SPEC_ALW ELSE 0 END)'#9#9'/*1'#48324 +
        #51221#49688#45817'*/'#9#9'SPEC_ALW_1,     '
      
        '   '#9#9'     SUM(CASE B.GB WHEN 1 THEN B.DNGR_ALW ELSE 0 END)'#9#9'/*1'#50948 +
        #54744#49688#45817'*/'#9#9'DNGR_ALW_1,     '
      
        '   '#9#9'     SUM(CASE B.GB WHEN 1 THEN B.TRAF_SPRT_M ELSE 0 END)'#9'/*' +
        '1'#44368#53685#48372#51312#48708'*/'#9'TRAF_SPRT_M_1,  '
      
        '   '#9#9'     SUM(CASE B.GB WHEN 1 THEN B.TRT_ALW ELSE 0 END)'#9#9'/*1'#51652#47308 +
        #49688#45817'*/'#9#9'TRT_ALW_1,      '
      
        '   '#9#9#9'SUM(CASE B.GB WHEN 1 THEN B.PRTRT_ALW ELSE 0 END)'#9#9'/*1'#51648#51221#51652#47308 +
        #49688#45817'*/'#9'PRTRT_ALW_1,    '
      
        '   '#9#9#9'SUM(CASE B.GB WHEN 1 THEN B.MEAL_SPRT_M ELSE 0 END)'#9'/*1'#44553#49885#48372 +
        #51312#48708'*/'#9'MEAL_SPRT_M_1,  '
      
        '   '#9#9'     SUM(CASE B.GB WHEN 1 THEN B.LVSPRT_ALW ELSE 0 END)'#9'/*1' +
        #44032#44228#48372#51312#49688#45817'*/'#9'LVSPRT_ALW_1,   '
      
        '   '#9#9'     SUM(CASE B.GB WHEN 1 THEN B.FXMN_ALW ELSE 0 END)'#9#9'/*1'#51221 +
        #50529#49688#45817'*/'#9#9'FXMN_ALW_1,     '
      
        '   '#9#9#9'SUM(CASE B.GB WHEN 1 THEN B.HOLI_ALW ELSE 0 END)'#9#9'/*1'#55092#51068#44540#47924#49688 +
        #45817'*/'#9'HOLI_ALW_1,     '
      
        '   '#9#9#9'SUM(CASE B.GB WHEN 1 THEN B.OT_ALW ELSE 0 END)'#9#9'/*1'#49884#44036#50808'/'#50672#44396#48372 +
        #51312'*/OT_ALW_1,       '
      
        '   '#9#9#9'SUM(CASE B.GB WHEN 1 THEN B.NGT_ALW ELSE 0 END)'#9#9'/*1'#50556#44540'+'#53685#50577'/' +
        #44397#44256'*/'#9'NGT_ALW_1,      '
      
        '   '#9#9'     SUM(CASE B.GB WHEN 1 THEN B.BNS ELSE 0 END)'#9#9#9'/*1'#49345#50668#44552'*/' +
        #9#9'BNS_1,          '
      
        '   '#9#9'     SUM(CASE B.GB WHEN 1 THEN B.NOREST_ALW ELSE 0 END)'#9'/*1' +
        #50672#50900#52264#49688#45817'*/'#9'NOREST_ALW_1,   '
      
        '   '#9#9'     SUM(CASE B.GB WHEN 1 THEN B.SPC_BNS ELSE 0 END)'#9#9'/*1'#53945#48324 +
        #49345#50668#44552'*/'#9'SPC_BNS_1,      '
      
        '   '#9#9'     SUM(CASE B.GB WHEN 1 THEN B.PTRAIN_MN ELSE 0 END)'#9#9'/*1' +
        #52404#47141#45800#47144#48708'+'#49457#44284#44553'*/'#9'PTRAIN_MN_1, '
      
        '   '#9#9'     SUM(CASE B.GB WHEN 1 THEN B.ATT_ALW ELSE 0 END)'#9#9'/*1'#51221#44540 +
        #49688#45817'*/'#9#9'ATT_ALW_1,      '
      
        '   '#9#9'     SUM(CASE B.GB WHEN 1 THEN B.TVAC_BON ELSE 0 END)'#9#9'/*1'#47749 +
        #51208#55092#44032#48708'*/'#9'TVAC_BON_1,     '
      
        '   '#9#9'     SUM(CASE B.GB WHEN 1 THEN B.FX_EDU_S ELSE 0 END)'#9#9'/*1'#51221 +
        #50529#44368#50977#51648#50896#48708'*/'#9'FX_EDU_S_1,     '
      
        '   '#9#9'     SUM(CASE B.GB WHEN 1 THEN B.TEXT_RSRCH ELSE 0 END)'#9'/*1' +
        #44368#51116#50672#44396#48708'*/'#9'TEXT_RSRCH_1,   '
      
        '   '#9#9'     CASE B.GB WHEN 2 THEN B.PY_YM ELSE '#39'0'#39' END'#9#9'/*2'#44553#50668#51648#44553#45380#50900'*' +
        '/'#9'PY_YM_2,        '
      
        '   '#9#9'     SUM(CASE B.GB WHEN 2 THEN B.BASIC_PY ELSE 0 END)'#9#9'/*2'#44592 +
        #48376#44553#50668'*/'#9#9'BASIC_PY_2,     '
      
        '   '#9#9'     SUM(CASE B.GB WHEN 2 THEN B.DUTY_ALW ELSE 0 END)'#9#9'/*2'#51649 +
        #52293#49688#45817'*/'#9#9'DUTY_ALW_2,     '
      
        '   '#9#9'     SUM(CASE B.GB WHEN 2 THEN B.JOB_ALW ELSE 0 END)'#9#9'/*2'#45824#50864 +
        '/'#51204#47928#49688#45817'*/'#9'JOB_ALW_2,      '
      
        '   '#9#9'     SUM(CASE B.GB WHEN 2 THEN B.TECH_ALW ELSE 0 END)'#9#9'/*2'#44592 +
        #49696#49688#45817'*/'#9#9'TECH_ALW_2,     '
      
        '   '#9#9#9'SUM(CASE B.GB WHEN 2 THEN B.LTERM_ALW ELSE 0 END)'#9#9'/*2'#51109#44592#44540#49549 +
        #49688#45817'*/'#9'LTERM_ALW_2,      '
      
        '   '#9#9'     SUM(CASE B.GB WHEN 2 THEN B.SPEC_ALW ELSE 0 END)'#9#9'/*2'#48324 +
        #51221#49688#45817'*/'#9#9'SPEC_ALW_2,       '
      
        '   '#9#9'     SUM(CASE B.GB WHEN 2 THEN B.DNGR_ALW ELSE 0 END)'#9#9'/*2'#50948 +
        #54744#49688#45817'*/'#9#9'DNGR_ALW_2,       '
      
        '   '#9#9'     SUM(CASE B.GB WHEN 2 THEN B.TRAF_SPRT_M ELSE 0 END)'#9'/*' +
        '2'#44368#53685#48372#51312#48708'*/'#9'TRAF_SPRT_M_2,    '
      
        '   '#9#9'     SUM(CASE B.GB WHEN 2 THEN B.TRT_ALW ELSE 0 END)'#9#9'/*2'#51652#47308 +
        #49688#45817'*/'#9#9'TRT_ALW_2,        '
      
        '   '#9#9'     SUM(CASE B.GB WHEN 2 THEN B.PRTRT_ALW ELSE 0 END)'#9#9'/*2' +
        #51648#51221#51652#47308#49688#45817'*/'#9'PRTRT_ALW_2,      '
      
        '   '#9#9'     SUM(CASE B.GB WHEN 2 THEN B.MEAL_SPRT_M ELSE 0 END)'#9'/*' +
        '2'#44553#49885#48372#51312#48708'*/'#9'MEAL_SPRT_M_2,    '
      
        '   '#9#9'     SUM(CASE B.GB WHEN 2 THEN B.LVSPRT_ALW ELSE 0 END)'#9'/*2' +
        #44032#44228#48372#51312#49688#45817'*/'#9'LVSPRT_ALW_2,     '
      
        '   '#9#9'     SUM(CASE B.GB WHEN 2 THEN B.FXMN_ALW ELSE 0 END)'#9#9'/*2'#51221 +
        #50529#49688#45817'*/'#9#9'FXMN_ALW_2,       '
      
        '   '#9#9'     SUM(CASE B.GB WHEN 2 THEN B.HOLI_ALW ELSE 0 END)'#9#9'/*2'#55092 +
        #51068#44540#47924#49688#45817'*/'#9'HOLI_ALW_2,       '
      
        '   '#9#9#9'SUM(CASE B.GB WHEN 2 THEN B.OT_ALW ELSE 0 END)'#9#9'/*2'#49884#44036#50808'/'#50672#44396#48372 +
        #51312'*/OT_ALW_2,         '
      
        '   '#9#9'     SUM(CASE B.GB WHEN 2 THEN B.NGT_ALW ELSE 0 END)'#9#9'/*2'#50556#44540 +
        '+'#53685#50577'/'#44397#44256'*/'#9'NGT_ALW_2,        '
      
        '   '#9#9'     SUM(CASE B.GB WHEN 2 THEN B.BNS ELSE 0 END)'#9#9#9'/*2'#49345#50668#44552'*/' +
        #9#9'BNS_2,            '
      
        '   '#9#9'     SUM(CASE B.GB WHEN 2 THEN B.NOREST_ALW ELSE 0 END)'#9'/*2' +
        #50672#50900#52264#49688#45817'*/'#9'NOREST_ALW_2,     '
      
        '   '#9#9'     SUM(CASE B.GB WHEN 2 THEN B.SPC_BNS ELSE 0 END)'#9#9'/*2'#53945#48324 +
        #49345#50668#44552'*/'#9'SPC_BNS_2,        '
      
        '   '#9#9'     SUM(CASE B.GB WHEN 2 THEN B.PTRAIN_MN ELSE 0 END)'#9#9'/*2' +
        #52404#47141#45800#47144#48708'+'#49457#44284#44553'*/'#9'PTRAIN_MN_2, '
      
        '   '#9#9'     SUM(CASE B.GB WHEN 2 THEN B.ATT_ALW ELSE 0 END)'#9#9'/*2'#51221#44540 +
        #49688#45817'*/'#9#9'ATT_ALW_2,        '
      
        '   '#9#9'     SUM(CASE B.GB WHEN 2 THEN B.TVAC_BON ELSE 0 END)'#9#9'/*2'#47749 +
        #51208#55092#44032#48708'*/'#9'TVAC_BON_2,       '
      
        '   '#9#9'     SUM(CASE B.GB WHEN 2 THEN B.FX_EDU_S ELSE 0 END)'#9#9'/*2'#51221 +
        #50529#44368#50977#51648#50896#48708'*/'#9'FX_EDU_S_2,       '
      
        '   '#9#9'     SUM(CASE B.GB WHEN 2 THEN B.TEXT_RSRCH ELSE 0 END)'#9'/*2' +
        #44368#51116#50672#44396#48708'*/'#9'TEXT_RSRCH_2,     '
      
        '   '#9#9#9'CASE B.GB WHEN 3 THEN B.PY_YM ELSE '#39'0'#39' END'#9#9'/*3'#44553#50668#51648#44553#45380#50900'*/'#9'PY' +
        '_YM_3,          '
      
        '   '#9#9#9'SUM(CASE B.GB WHEN 3 THEN B.BASIC_PY ELSE 0 END)'#9#9'/*3'#44592#48376#44553#50668'*' +
        '/'#9#9'BASIC_PY_3,       '
      
        '   '#9#9'     SUM(CASE B.GB WHEN 3 THEN B.DUTY_ALW ELSE 0 END)'#9#9'/*3'#51649 +
        #52293#49688#45817'*/'#9#9'DUTY_ALW_3,       '
      
        '   '#9#9'     SUM(CASE B.GB WHEN 3 THEN B.JOB_ALW ELSE 0 END)'#9#9'/*3'#45824#50864 +
        '/'#51204#47928#49688#45817'*/'#9'JOB_ALW_3,        '
      
        '   '#9#9#9'SUM(CASE B.GB WHEN 3 THEN B.TECH_ALW ELSE 0 END)'#9#9'/*3'#44592#49696#49688#45817'*' +
        '/'#9#9'TECH_ALW_3,       '
      
        '   '#9#9#9'SUM(CASE B.GB WHEN 3 THEN B.LTERM_ALW ELSE 0 END)'#9#9'/*3'#51109#44592#44540#49549 +
        #49688#45817'*/'#9'LTERM_ALW_3,      '
      
        '   '#9#9#9'SUM(CASE B.GB WHEN 3 THEN B.SPEC_ALW ELSE 0 END)'#9#9'/*3'#48324#51221#49688#45817'*' +
        '/'#9#9'SPEC_ALW_3,       '
      
        '   '#9#9'     SUM(CASE B.GB WHEN 3 THEN B.DNGR_ALW ELSE 0 END)'#9#9'/*3'#50948 +
        #54744#49688#45817'*/'#9#9'DNGR_ALW_3,       '
      
        '   '#9#9'     SUM(CASE B.GB WHEN 3 THEN B.TRAF_SPRT_M ELSE 0 END)'#9'/*' +
        '3'#44368#53685#48372#51312#48708'*/'#9'TRAF_SPRT_M_3,    '
      
        '   '#9#9'     SUM(CASE B.GB WHEN 3 THEN B.TRT_ALW ELSE 0 END)'#9#9'/*3'#51652#47308 +
        #49688#45817'*/'#9#9'TRT_ALW_3,        '
      
        '   '#9#9'     SUM(CASE B.GB WHEN 3 THEN B.PRTRT_ALW ELSE 0 END)'#9#9'/*3' +
        #51648#51221#51652#47308#49688#45817'*/'#9'PRTRT_ALW_3,      '
      
        '   '#9#9'     SUM(CASE B.GB WHEN 3 THEN B.MEAL_SPRT_M ELSE 0 END)'#9'/*' +
        '3'#44553#49885#48372#51312#48708'*/'#9'MEAL_SPRT_M_3,    '
      
        '   '#9#9'     SUM(CASE B.GB WHEN 3 THEN B.LVSPRT_ALW ELSE 0 END)'#9'/*3' +
        #44032#44228#48372#51312#49688#45817'*/'#9'LVSPRT_ALW_3,     '
      
        '   '#9#9'     SUM(CASE B.GB WHEN 3 THEN B.FXMN_ALW ELSE 0 END)'#9#9'/*3'#51221 +
        #50529#49688#45817'*/'#9#9'FXMN_ALW_3,       '
      
        '   '#9#9'     SUM(CASE B.GB WHEN 3 THEN B.HOLI_ALW ELSE 0 END)'#9#9'/*3'#55092 +
        #51068#44540#47924#49688#45817'*/'#9'HOLI_ALW_3,       '
      
        '   '#9#9'     SUM(CASE B.GB WHEN 3 THEN B.OT_ALW ELSE 0 END)'#9#9'/*3'#49884#44036#50808 +
        '/'#50672#44396#48372#51312'*/OT_ALW_3,         '
      
        '   '#9#9'     SUM(CASE B.GB WHEN 3 THEN B.NGT_ALW ELSE 0 END)'#9#9'/*3'#50556#44540 +
        '+'#53685#50577'/'#44397#44256'*/'#9'NGT_ALW_3,        '
      
        '   '#9#9'     SUM(CASE B.GB WHEN 3 THEN B.BNS ELSE 0 END)'#9#9#9'/*3'#49345#50668#44552'*/' +
        #9#9'BNS_3,            '
      
        '   '#9#9'     SUM(CASE B.GB WHEN 3 THEN B.NOREST_ALW ELSE 0 END)'#9'/*3' +
        #50672#50900#52264#49688#45817'*/'#9'NOREST_ALW_3,     '
      
        '   '#9#9'     SUM(CASE B.GB WHEN 3 THEN B.SPC_BNS ELSE 0 END)'#9#9'/*3'#53945#48324 +
        #49345#50668#44552'*/'#9'SPC_BNS_3,        '
      
        '   '#9#9#9'SUM(CASE B.GB WHEN 3 THEN B.PTRAIN_MN ELSE 0 END)'#9#9'/*3'#52404#47141#45800#47144 +
        #48708'+'#49457#44284#44553'*/'#9'PTRAIN_MN_3, '
      
        '   '#9#9'     SUM(CASE B.GB WHEN 3 THEN B.ATT_ALW ELSE 0 END)'#9#9'/*3'#51221#44540 +
        #49688#45817'*/'#9#9'ATT_ALW_3,        '
      
        '   '#9#9'     SUM(CASE B.GB WHEN 3 THEN B.TVAC_BON ELSE 0 END)'#9#9'/*3'#47749 +
        #51208#55092#44032#48708'*/'#9'TVAC_BON_3,       '
      
        '   '#9#9'     SUM(CASE B.GB WHEN 3 THEN B.FX_EDU_S ELSE 0 END)'#9#9'/*3'#51221 +
        #50529#44368#50977#51648#50896#48708'*/'#9'FX_EDU_S_3,       '
      
        '   '#9#9'     SUM(CASE B.GB WHEN 3 THEN B.TEXT_RSRCH ELSE 0 END)'#9'/*3' +
        #44368#51116#50672#44396#48708'*/'#9'TEXT_RSRCH_3      '
      '   FROM                                           '
      '   '#9'(  /*'#53748#51649#45236#50669'*/                             '
      '   '#9'  SELECT A.*, B.ADDR'#9'ADDR  FROM         '
      '   '#9'   ( /*'#51473#44036#51221#49328' '#45236#50669'*/                      '
      '   '#9#9'SELECT         ID,                     '
      '   '#9#9'MID_RET_DT'#9'RET_DT,            '
      '   '#9#9#9#9#9'ADJMT_DT,               '
      '   '#9#9#9#9#9'MID_RET_DT,             '
      '   '#9#9#9#9#9'JOBTYPE_CD,             '
      '   '#9#9#9#9#9'NM,                     '
      '   '#9#9#9#9#9'SSN,                    '
      '   '#9#9#9#9#9'JOBTYPE1_CD,            '
      '   '#9#9#9#9#9'POSRK_CD,               '
      '   '#9#9#9#9#9'COST_UNT_CD,            '
      '   '#9#9#9#9#9'CU_DUTY_CD,             '
      '   '#9#9#9#9#9'PYSTEP,                 '
      '   '#9#9#9#9#9'IN_HOSPI_DT,            '
      '   '#9#9#9#9#9'TELEPHONE,              '
      '   '#9#9#9'ADDR'#9#9'ADDRESS,                '
      '   '#9#9#9#9#9'RET_RSN,                '
      '   '#9#9#9#9#9'T_WK_DAYS,              '
      '   '#9#9#9#9#9'RET_ALW,                '
      '   '#9#9#9#9#9'RET_INCM_D,             '
      '   '#9#9#9#9#9'RET_INCM_T,             '
      '   '#9#9#9#9#9'AVR_TAXST,              '
      '   '#9#9#9#9#9'EXP_WORKAT,             '
      '   '#9#9#9#9#9'COMPUT_TAX,             '
      '   '#9#9#9#9#9'TAXD,                   '
      '   '#9#9#9#9#9'GATAX,                  '
      '   '#9#9#9#9#9'RES_TAX,                '
      '   '#9#9#9#9#9'DB_MON_CNT,             '
      '   '#9#9#9#9#9'PA_MON_CNT,             '
      '   '#9#9#9#9#9'ACCU_MON,               '
      '   '#9#9#9#9#9'ACCU_YR,                '
      '   '#9#9#9#9#9'RETMN_APP,              '
      '   '#9#9#9#39#39#9#9'YEAR_YN,                '
      '   '#9#9#9#39#39#9#9'HRET_YN,                '
      '   '#9#9#9'0'#9#9'HRET_ALW,               '
      '   '#9#9#9#9#9'RINSU_MONY,             '
      '   '#9#9#9#9#9'YMVAC,                  '
      '   '#9#9#9#9#9'AVR_SALARY,             '
      '   '#9#9#9#9#9'RET_MONY,               '
      '   '#9#9#9#9#9'B_OTH_PY,               '
      '   '#9#9#9#9#9'HOLI_PY,                '
      '   '#9#9#9#9#9'OT_PY,                  '
      '   '#9#9#9#9#9'NGT_PY,                 '
      '   '#9#9#9#9#9'NPEN_BON,               '
      '   '#9#9#9#9#9'NPEN_PA,                '
      '   '#9#9#9#9#9'MEAL_SPRT_RET,          '
      '   '#9#9#9#9#9'TRAF_SPRT_RET,          '
      '   '#9#9#9#9#9'NOREST_RET,             '
      '   '#9#9#9#9#9'CAREINS_MN,             '
      '   '#9#9#9#9#9'PY_RET,                 '
      '   '#9#9#9#9#9'TAX_RET,                '
      '   '#9#9#9#9#9'CREDIT_ATTMONY,         '
      '   '#9#9#9#9#9'EMP_INS,                '
      '   '#9#9#9#9#9'NORMAL_SAL,             '
      '   '#9#9#9#9#9'REAL_RET_MN,            '
      '   '#9#9#9#9#9'RPT_ACCU_MON,           '
      '   '#9#9#9#9#9'RPT_ACCU_YR,            '
      '   '#9#9#9#9#9'RPT_MON_MONY,           '
      '   '#9#9#9#9#9'RPT_MINUS_MONY,         '
      '   '#9#9#9'0'#9#9'RPT_96_TERM,            '
      '   '#9#9#9'0'#9#9'RPT_HRET_RMD_MON,       '
      '   '#9#9#9#9#9'RPT_RET_ALW_APP,        '
      '   '#9#9#9#9#9'RPT_BORA_RET_MONY,      '
      '   '#9#9#9#9#9'RPT_BORA_RET_ALW,       '
      '   '#9#9#9'0'#9#9'RPT_BORA_HRET_ALW,      '
      '   '#9#9#9#9#9'EDIT_DT,                '
      '   '#9#9#9#9#9'EDIT_ID                 '
      '   '#9#9'  FROM  GBRETMIT                       '
      '   '#9#9' WHERE  1   =  1 '
      '   '#9#9'   AND ADJMT_DT LIKE '#39'20040614%'#39'         '
      '   '#9#9'UNION                                                  '
      '   '#9#9'/*'#53748#51649#45236#50669'*/                                           '
      '   '#9#9'SELECT         ID,                     '
      '   '#9#9'       '#9'     RET_DT,            '
      '   '#9#9#9#9#9'ADJMT_DT,               '
      '   '#9#9#9#9#9'MID_RET_DT,             '
      '   '#9#9#9#9#9'JOBTYPE_CD,             '
      '   '#9#9#9#9#9'NM,                     '
      '   '#9#9#9#9#9'SSN,                    '
      '   '#9#9#9#9#9'JOBTYPE1_CD,            '
      '   '#9#9#9#9#9'POSRK_CD,               '
      '   '#9#9#9#9#9'COST_UNT_CD,            '
      '   '#9#9#9#9#9'CU_DUTY_CD,             '
      '   '#9#9#9#9#9'PYSTEP,                 '
      '   '#9#9#9#9#9'IN_HOSPI_DT,            '
      '   '#9#9#9#9#9'TELEPHONE,              '
      '   '#9#9#9#39#39'  '#9'ADDRESS,                '
      '   '#9#9#9#9#9'RET_RSN,                '
      '   '#9#9#9#9#9'T_WK_DAYS,              '
      '   '#9#9#9#9#9'RET_ALW,                '
      '   '#9#9#9#9#9'RET_INCM_D,             '
      '   '#9#9#9#9#9'RET_INCM_T,             '
      '   '#9#9#9#9#9'AVR_TAXST,              '
      '   '#9#9#9#9#9'EXP_WORKAT,             '
      '   '#9#9#9#9#9'COMPUT_TAX,             '
      '   '#9#9#9#9#9'TAXD,                   '
      '   '#9#9#9#9#9'GATAX,                  '
      '   '#9#9#9#9#9'RES_TAX,                '
      '   '#9#9#9#9#9'DB_MON_CNT,             '
      '   '#9#9#9#9#9'PA_MON_CNT,             '
      '   '#9#9#9#9#9'ACCU_MON,               '
      '   '#9#9#9#9#9'ACCU_YR,                '
      '   '#9#9#9#9#9'RETMN_APP,              '
      '   '#9#9#9#9#9'YEAR_YN,                '
      '   '#9#9#9#9#9'HRET_YN,                '
      '   '#9#9#9#9#9'HRET_ALW,               '
      '   '#9#9#9#9#9'RINSU_MONY,             '
      '   '#9#9#9#9#9'YMVAC,                  '
      '   '#9#9#9#9#9'AVR_SALARY,             '
      '   '#9#9#9#9#9'RET_MONY,               '
      '   '#9#9#9#9#9'B_OTH_PY,               '
      '   '#9#9#9#9#9'HOLI_PY,                '
      '   '#9#9#9#9#9'OT_PY,                  '
      '   '#9#9#9#9#9'NGT_PY,                 '
      '   '#9#9#9#9#9'NPEN_BON,               '
      '   '#9#9#9#9#9'NPEN_PA,                '
      '   '#9#9#9#9#9'MEAL_SPRT_RET,          '
      '   '#9#9#9#9#9'TRAF_SPRT_RET,          '
      '   '#9#9#9#9#9'NOREST_RET,             '
      '   '#9#9#9#9#9'CAREINS_MN,             '
      '   '#9#9#9#9#9'PY_RET,                 '
      '   '#9#9#9#9#9'TAX_RET,                '
      '   '#9#9#9#9#9'CREDIT_ATTMONY,         '
      '   '#9#9#9#9#9'EMP_INS,                '
      '   '#9#9#9#9#9'NORMAL_SAL,             '
      '   '#9#9#9#9#9'REAL_RET_MN,            '
      '   '#9#9#9#9#9'RPT_ACCU_MON,           '
      '   '#9#9#9#9#9'RPT_ACCU_YR,            '
      '   '#9#9#9#9#9'RPT_MON_MONY,           '
      '   '#9#9#9#9#9'RPT_MINUS_MONY,         '
      '   '#9#9#9#9#9'RPT_96_TERM,            '
      '   '#9#9#9#9#9'RPT_HRET_RMD_MON,       '
      '   '#9#9#9#9#9'RPT_RET_ALW_APP,        '
      '   '#9#9#9#9#9'RPT_BORA_RET_MONY,      '
      '   '#9#9#9#9#9'RPT_BORA_RET_ALW,       '
      '   '#9#9#9#9#9'RPT_BORA_HRET_ALW,      '
      '   '#9#9#9#9#9'EDIT_DT,                '
      '   '#9#9#9#9#9'EDIT_ID                 '
      '   '#9#9'FROM  GBRETIRT                         '
      '   '#9#9' WHERE  1   =  1 '
      '   '#9#9'   AND ADJMT_DT LIKE '#39'20040614%'#39') A,'
      '   '#9#9'( /*'#50672#47568#51221#49328' '#51452#49548'*/                                    '
      '   '#9#9'  SELECT   ID,                                         '
      '   '#9#9#9'RTRIM(RTRIM(ADDR2)) ||'#39' '#39'||  '
      '   '#9#9#9'RTRIM(RTRIM(ADDR))'#9#9'ADDR  '
      '   '#9#9'  FROM GBYRADJT                                        '
      '   '#9#9' WHERE  1   =  1 '
      '   '#9#9'   AND ADJMT_DT LIKE '#39'20040614%'#39') B '
      '   '#9' WHERE A.ID = B.ID) A,                                      '
      '   '#9'(/*'#53748#51649#44552#49464#48512#45236#50669'*/                                         '
      '   '#9'  SELECT                                                    '
      '   '#9#9'CASE PY_YM WHEN B.MAX_YM THEN 1                        '
      '   '#9#9'           WHEN B.MIN_YM THEN 3                        '
      '   '#9#9'                         ELSE 2 END'#9'GB,            '
      '   '#9#9'A.*                                                    '
      '   '#9'  FROM'#9'GBRETDTT A,                                       '
      '   '#9'    (/*'#44060#51064#48324' '#44553#50668#45380#50900#51032' '#52376#51020', '#47560#51648#47561' '#45380#50900' '#44396#54616#44592'*/         '
      '   '#9#9' SELECT ID, MAX(PY_YM)'#9'MAX_YM,                       '
      '   '#9#9#9'   MIN(PY_YM)'#9'MIN_YM                             '
      '   '#9'         FROM GBRETDTT                                      '
      '   '#9#9' WHERE ADJMT_DT LIKE  '#39'20040614%'#39' '
      '   '#9'        GROUP BY ID) B                                      '
      '   '#9'WHERE A.ADJMT_DT LIKE  '#39'20040614%'#39'     '
      '   '#9'  AND A.ID       = B.ID                                     '
      '   '#9'  AND A.ID       = ISNULL('#39#39', A.ID)) B '
      
        '    WHERE A.ADJMT_DT  *= B.ADJMT_DT                             ' +
        '  '
      
        '      AND A.ID        *= B.ID                                   ' +
        '   '
      
        '    GROUP BY A.ID, A.ADJMT_DT                                   ' +
        '  ')
    Left = 240
    Top = 48
    object CDSet1ID: TStringField
      DisplayLabel = #44060#51064#48264#54840
      DisplayWidth = 8
      FieldName = 'ID'
    end
    object CDSet1ADJMT_DT: TStringField
      Alignment = taCenter
      DisplayLabel = #51089#50629#51068#51088
      DisplayWidth = 10
      FieldName = 'ADJMT_DT'
      EditMask = '9999-99-99;0;_'
    end
    object CDSet1RET_DT: TStringField
      Alignment = taCenter
      DisplayLabel = #53748#51649#51068#51088
      DisplayWidth = 10
      FieldName = 'RET_DT'
      EditMask = '9999-99-99;0;_'
    end
    object CDSet1MID_RET_DT: TStringField
      Alignment = taCenter
      DisplayLabel = #51473#44036#51221#49328#51068#51088
      DisplayWidth = 12
      FieldName = 'MID_RET_DT'
      EditMask = '9999-99-99;0;_'
    end
    object CDSet1JOBTYPE_CD: TStringField
      DisplayLabel = #51649#51333#53076#46300
      DisplayWidth = 8
      FieldName = 'JOBTYPE_CD'
    end
    object CDSet1Lu_Jobtype_Nm: TStringField
      DisplayLabel = #51649#51333#47749
      DisplayWidth = 10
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
      DisplayLabel = #51452#48124#46321#47197#48264#54840
      DisplayWidth = 14
      FieldName = 'SSN'
      EditMask = '999999-9999999;0;_'
    end
    object CDSet1JOBTYPE1_CD: TStringField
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
      DisplayLabel = #48512#49436#53076#46300
      DisplayWidth = 8
      FieldName = 'COST_UNT_CD'
    end
    object CDSet1Lu_DeptNm: TStringField
      DisplayLabel = #52293#51076#54924#44228#45800#50948
      FieldKind = fkLookup
      FieldName = 'Lu_DeptNm'
      LookupDataSet = GBDMS.CDSet098
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'COST_UNT_CD'
      ReadOnly = True
      Lookup = True
    end
    object CDSet1CU_DUTY_CD: TStringField
      DisplayLabel = #51649#52293#53076#46300
      DisplayWidth = 8
      FieldName = 'CU_DUTY_CD'
    end
    object CDSet1PYSTEP: TStringField
      DisplayLabel = #54840#48393
      DisplayWidth = 4
      FieldName = 'PYSTEP'
    end
    object CDSet1IN_HOSPI_DT: TStringField
      Alignment = taCenter
      DisplayLabel = #51077#49324#51068#51088
      DisplayWidth = 10
      FieldName = 'IN_HOSPI_DT'
      EditMask = '9999-99-99;0;_'
    end
    object CDSet1TELEPHONE: TStringField
      DisplayLabel = #50672#46973#52376
      DisplayWidth = 10
      FieldName = 'TELEPHONE'
    end
    object CDSet1ADDR: TStringField
      DisplayLabel = #51452#49548
      DisplayWidth = 20
      FieldName = 'ADDR'
      Size = 100
    end
    object CDSet1RET_RSN: TStringField
      DisplayLabel = #53748#51649#49324#50976
      DisplayWidth = 20
      FieldName = 'RET_RSN'
      Size = 100
    end
    object CDSet1T_WK_DAYS: TIntegerField
      DisplayLabel = #52509#44540#47924#51068#49688
      FieldName = 'T_WK_DAYS'
    end
    object CDSet1RET_ALW: TFloatField
      DisplayLabel = #53748#51649#49688#45817
      DisplayWidth = 16
      FieldName = 'RET_ALW'
      DisplayFormat = '#,###'
    end
    object CDSet1RET_INCM_D: TFloatField
      DisplayLabel = #53748#51649#49548#46301#44277#51228
      DisplayWidth = 16
      FieldName = 'RET_INCM_D'
      DisplayFormat = '#,###'
    end
    object CDSet1RET_INCM_T: TFloatField
      DisplayLabel = #53748#51649#49548#46301#44284#49464#54364#51456
      DisplayWidth = 16
      FieldName = 'RET_INCM_T'
      DisplayFormat = '#,###'
    end
    object CDSet1AVR_TAXST: TFloatField
      DisplayLabel = #54217#44512#44284#49464#54364#51456
      DisplayWidth = 16
      FieldName = 'AVR_TAXST'
      DisplayFormat = '#,###'
    end
    object CDSet1EXP_WORKAT: TFloatField
      DisplayLabel = #50672#54217#44512#49328#52636#49464#50529
      DisplayWidth = 16
      FieldName = 'EXP_WORKAT'
      DisplayFormat = '#,###'
    end
    object CDSet1COMPUT_TAX: TFloatField
      DisplayLabel = #49328#52636#49464#50529
      DisplayWidth = 16
      FieldName = 'COMPUT_TAX'
      DisplayFormat = '#,###'
    end
    object CDSet1TAXD: TFloatField
      DisplayLabel = #49464#50529#44277#51228
      DisplayWidth = 16
      FieldName = 'TAXD'
      DisplayFormat = '#,###'
    end
    object CDSet1GATAX: TFloatField
      DisplayLabel = #44049#44540#49464
      DisplayWidth = 16
      FieldName = 'GATAX'
      DisplayFormat = '#,###'
    end
    object CDSet1RES_TAX: TFloatField
      DisplayLabel = #51452#48124#49464
      DisplayWidth = 16
      FieldName = 'RES_TAX'
      DisplayFormat = '#,###'
    end
    object CDSet1DB_MON_CNT: TBCDField
      DisplayLabel = #44048#50529#50900#49688
      FieldName = 'DB_MON_CNT'
      Precision = 12
      Size = 0
    end
    object CDSet1PA_MON_CNT: TIntegerField
      DisplayLabel = #54028#44204#50900#49688
      FieldName = 'PA_MON_CNT'
    end
    object CDSet1ACCU_MON: TIntegerField
      DisplayLabel = #45572#51201#50900#49688
      FieldName = 'ACCU_MON'
    end
    object CDSet1ACCU_YR: TIntegerField
      DisplayLabel = #45572#51201#45380#49688
      FieldName = 'ACCU_YR'
    end
    object CDSet1RETMN_APP: TFloatField
      DisplayLabel = #53748#51649#44552#51201#50857#50984
      FieldName = 'RETMN_APP'
      DisplayFormat = '#.0'
    end
    object CDSet1YEAR_YN: TStringField
      Alignment = taCenter
      DisplayLabel = '1'#45380#44228#49328#50668#48512
      DisplayWidth = 11
      FieldName = 'YEAR_YN'
    end
    object CDSet1HRET_YN: TStringField
      Alignment = taCenter
      DisplayLabel = #47749#50696#53748#51649#50668#48512
      DisplayWidth = 12
      FieldName = 'HRET_YN'
    end
    object CDSet1HRET_ALW: TFloatField
      DisplayLabel = #47749#50696#53748#51649#49688#45817
      DisplayWidth = 16
      FieldName = 'HRET_ALW'
      DisplayFormat = '#,###'
    end
    object CDSet1RINSU_MONY: TFloatField
      DisplayLabel = #53748#51649#50672#44552#48372#54744#44552
      DisplayWidth = 16
      FieldName = 'RINSU_MONY'
      DisplayFormat = '#,###'
    end
    object CDSet1YMVAC: TFloatField
      DisplayLabel = #50672#50900#52264#49688#45817
      DisplayWidth = 16
      FieldName = 'YMVAC'
      DisplayFormat = '#,###'
    end
    object CDSet1AVR_SALARY: TFloatField
      DisplayLabel = #54217#44512#51076#44552
      DisplayWidth = 16
      FieldName = 'AVR_SALARY'
      DisplayFormat = '#,###'
    end
    object CDSet1RET_MONY: TFloatField
      DisplayLabel = #53748#51649#44552
      DisplayWidth = 16
      FieldName = 'RET_MONY'
      DisplayFormat = '#,###'
    end
    object CDSet1B_OTH_PY: TFloatField
      DisplayLabel = #49345#50668#44552
      DisplayWidth = 16
      FieldName = 'B_OTH_PY'
      DisplayFormat = '#,###'
    end
    object CDSet1HOLI_PY: TFloatField
      DisplayLabel = #55092#51068#49688#45817
      DisplayWidth = 16
      FieldName = 'HOLI_PY'
      DisplayFormat = '#,###'
    end
    object CDSet1OT_PY: TFloatField
      DisplayLabel = #49884#44036#50808#49688#45817
      DisplayWidth = 16
      FieldName = 'OT_PY'
      DisplayFormat = '#,###'
    end
    object CDSet1NGT_PY: TFloatField
      DisplayLabel = #50556#44540#49688#45817
      DisplayWidth = 16
      FieldName = 'NGT_PY'
      DisplayFormat = '#,###'
    end
    object CDSet1NPEN_BON: TFloatField
      DisplayLabel = #53748#51649#51204#54872#44552#48376#50896#48512#45812
      FieldName = 'NPEN_BON'
    end
    object CDSet1NPEN_PA: TFloatField
      DisplayLabel = #53748#51649#51204#54872#44552#54028#44204#51648#48512#45812
      FieldName = 'NPEN_PA'
    end
    object CDSet1MEAL_SPRT_RET: TFloatField
      DisplayLabel = #44553#49885#48708#54872#51077
      DisplayWidth = 16
      FieldName = 'MEAL_SPRT_RET'
      DisplayFormat = '#,###'
    end
    object CDSet1TRAF_SPRT_RET: TFloatField
      DisplayLabel = #44368#53685#48708#54872#51077
      DisplayWidth = 16
      FieldName = 'TRAF_SPRT_RET'
      DisplayFormat = '#,###'
    end
    object CDSet1NOREST_RET: TFloatField
      DisplayLabel = #50900#52264#49688#45817#54872#51077
      DisplayWidth = 16
      FieldName = 'NOREST_RET'
      DisplayFormat = '#,###'
    end
    object CDSet1CAREINS_MN: TFloatField
      DisplayLabel = #51032#47308#48372#54744#47308
      DisplayWidth = 16
      FieldName = 'CAREINS_MN'
      DisplayFormat = '#,###'
    end
    object CDSet1PY_RET: TFloatField
      DisplayLabel = #44553#50668#54872#51077
      DisplayWidth = 16
      FieldName = 'PY_RET'
      DisplayFormat = '#,###'
    end
    object CDSet1TAX_RET: TFloatField
      DisplayLabel = #49464#50529#44277#51228
      DisplayWidth = 16
      FieldName = 'TAX_RET'
      DisplayFormat = '#,###'
    end
    object CDSet1CREDIT_ATTMONY: TFloatField
      DisplayLabel = #52292#44428#50517#47448#44552
      DisplayWidth = 16
      FieldName = 'CREDIT_ATTMONY'
      DisplayFormat = '#,###'
    end
    object CDSet1EMP_INS: TFloatField
      DisplayLabel = #44256#50857#48372#54744#47308
      DisplayWidth = 16
      FieldName = 'EMP_INS'
      DisplayFormat = '#,###'
    end
    object CDSet1NORMAL_SAL: TFloatField
      DisplayLabel = #53685#49345#51076#44552
      DisplayWidth = 16
      FieldName = 'NORMAL_SAL'
      DisplayFormat = '#,###'
    end
    object CDSet1REAL_RET_MN: TFloatField
      DisplayLabel = #53748#51649#44552#49892#51077#44552#50529
      DisplayWidth = 16
      FieldName = 'REAL_RET_MN'
      DisplayFormat = '#,###'
    end
    object CDSet1RPT_ACCU_MON: TIntegerField
      DisplayLabel = #50896#52380#51669#49688#45572#51201#50900#49688
      FieldName = 'RPT_ACCU_MON'
    end
    object CDSet1RPT_ACCU_YR: TIntegerField
      DisplayLabel = #50896#52380#51669#49688#45572#51201#45380#49688
      FieldName = 'RPT_ACCU_YR'
    end
    object CDSet1RPT_MINUS_MONY: TFloatField
      DisplayLabel = #44048#50529#44552#50529
      DisplayWidth = 16
      FieldName = 'RPT_MINUS_MONY'
      DisplayFormat = '#,###'
    end
    object CDSet1RPT_MON_MONY: TFloatField
      DisplayLabel = #51092#50668#44060#50900#44552#50529
      DisplayWidth = 16
      FieldName = 'RPT_MON_MONY'
      DisplayFormat = '#,###'
    end
    object CDSet1RPT_RET_ALW_APP: TIntegerField
      DisplayLabel = #53748#51649#49688#45817#51201#50857#50984
      FieldName = 'RPT_RET_ALW_APP'
      DisplayFormat = '#%'
    end
    object CDSet1RPT_BORA_RET_MONY: TFloatField
      DisplayLabel = #48372#46972#47588#48512#45812#53748#51649#44552
      DisplayWidth = 16
      FieldName = 'RPT_BORA_RET_MONY'
      DisplayFormat = '#,###'
    end
    object CDSet1RPT_BORA_RET_ALW: TFloatField
      DisplayLabel = #48372#46972#47588#48512#45812#53748#51649#49688#45817
      DisplayWidth = 16
      FieldName = 'RPT_BORA_RET_ALW'
      DisplayFormat = '#,###'
    end
    object CDSet1RPT_BORA_HRET_ALW: TFloatField
      DisplayLabel = #48372#46972#47588#48512#45812#47749#50696#53748#51649#49688#45817
      DisplayWidth = 16
      FieldName = 'RPT_BORA_HRET_ALW'
      DisplayFormat = '#,###'
    end
    object CDSet1PY_YM_1: TStringField
      Alignment = taCenter
      DisplayLabel = #44553#50668#51648#44553#45380#50900'1'
      DisplayWidth = 13
      FieldName = 'PY_YM_1'
    end
    object CDSet1BASIC_PY_1: TFloatField
      DisplayLabel = #44592#48376#44553#50668'1'
      DisplayWidth = 16
      FieldName = 'BASIC_PY_1'
      DisplayFormat = '#,###'
    end
    object CDSet1DUTY_ALW_1: TFloatField
      DisplayLabel = #51649#52293#49688#45817'1'
      DisplayWidth = 16
      FieldName = 'DUTY_ALW_1'
      DisplayFormat = '#,###'
    end
    object CDSet1JOB_ALW_1: TFloatField
      DisplayLabel = #45824#50864'/'#51204#47928#49688#45817'1'
      DisplayWidth = 16
      FieldName = 'JOB_ALW_1'
      DisplayFormat = '#,###'
    end
    object CDSet1TECH_ALW_1: TFloatField
      DisplayLabel = #44592#49696#49688#45817'1'
      DisplayWidth = 16
      FieldName = 'TECH_ALW_1'
      DisplayFormat = '#,###'
    end
    object CDSet1LTERM_ALW_1: TFloatField
      DisplayLabel = #51109#44592#44540#49549#49688#45817'1'
      DisplayWidth = 16
      FieldName = 'LTERM_ALW_1'
      DisplayFormat = '#,###'
    end
    object CDSet1SPEC_ALW_1: TFloatField
      DisplayLabel = #48324#51221#49688#45817'1'
      DisplayWidth = 16
      FieldName = 'SPEC_ALW_1'
      DisplayFormat = '#,###'
    end
    object CDSet1DNGR_ALW_1: TFloatField
      DisplayLabel = #50948#54744#49688#45817'1'
      DisplayWidth = 16
      FieldName = 'DNGR_ALW_1'
      DisplayFormat = '#,###'
    end
    object CDSet1TRAF_SPRT_M_1: TFloatField
      DisplayLabel = #44368#53685#48372#51312#48708'1'
      DisplayWidth = 16
      FieldName = 'TRAF_SPRT_M_1'
      DisplayFormat = '#,###'
    end
    object CDSet1TRT_ALW_1: TFloatField
      DisplayLabel = #51652#47308#49688#45817'1'
      DisplayWidth = 16
      FieldName = 'TRT_ALW_1'
      DisplayFormat = '#,###'
    end
    object CDSet1PRTRT_ALW_1: TFloatField
      DisplayLabel = #51648#51221#51652#47308#49688#45817'1'
      DisplayWidth = 16
      FieldName = 'PRTRT_ALW_1'
      DisplayFormat = '#,###'
    end
    object CDSet1MEAL_SPRT_M_1: TFloatField
      DisplayLabel = #44553#49885#48372#51312#48708'1'
      DisplayWidth = 16
      FieldName = 'MEAL_SPRT_M_1'
      DisplayFormat = '#,###'
    end
    object CDSet1LVSPRT_ALW_1: TFloatField
      DisplayLabel = #44032#44228#48372#51312#49688#45817'1'
      DisplayWidth = 16
      FieldName = 'LVSPRT_ALW_1'
      DisplayFormat = '#,###'
    end
    object CDSet1FXMN_ALW_1: TFloatField
      DisplayLabel = #51221#50529#49688#45817'1'
      DisplayWidth = 16
      FieldName = 'FXMN_ALW_1'
      DisplayFormat = '#,###'
    end
    object CDSet1HOLI_ALW_1: TFloatField
      DisplayLabel = #55092#51068#49688#45817'1'
      DisplayWidth = 16
      FieldName = 'HOLI_ALW_1'
      DisplayFormat = '#,###'
    end
    object CDSet1OT_ALW_1: TFloatField
      DisplayLabel = #49884#44036#50808#49688#45817'1'
      DisplayWidth = 16
      FieldName = 'OT_ALW_1'
      DisplayFormat = '#,###'
    end
    object CDSet1NGT_ALW_1: TFloatField
      DisplayLabel = #50556#44036#44540#47924#49688#45817'1'
      DisplayWidth = 16
      FieldName = 'NGT_ALW_1'
      DisplayFormat = '#,###'
    end
    object CDSet1BNS_1: TFloatField
      DisplayLabel = #49345#50668#44552'1'
      DisplayWidth = 16
      FieldName = 'BNS_1'
      DisplayFormat = '#,###'
    end
    object CDSet1NOREST_ALW_1: TFloatField
      DisplayLabel = #50672#50900#52264#49688#45817'1'
      DisplayWidth = 16
      FieldName = 'NOREST_ALW_1'
      DisplayFormat = '#,###'
    end
    object CDSet1SPC_BNS_1: TFloatField
      DisplayLabel = #53945#48324#49345#50668#44552'1'
      DisplayWidth = 16
      FieldName = 'SPC_BNS_1'
      DisplayFormat = '#,###'
    end
    object CDSet1PTRAIN_MN_1: TFloatField
      DisplayLabel = #52404#47141#45800#47144#48708'1'
      DisplayWidth = 16
      FieldName = 'PTRAIN_MN_1'
      DisplayFormat = '#,###'
    end
    object CDSet1ATT_ALW_1: TFloatField
      DisplayLabel = #51221#44540#49688#45817'1'
      DisplayWidth = 16
      FieldName = 'ATT_ALW_1'
      DisplayFormat = '#,###'
    end
    object CDSet1TVAC_BON_1: TFloatField
      DisplayLabel = #47749#51208#55092#44032#48708'1'
      DisplayWidth = 16
      FieldName = 'TVAC_BON_1'
      DisplayFormat = '#,###'
    end
    object CDSet1FX_EDU_S_1: TFloatField
      DisplayLabel = #51221#50529#44368#50977#51648#50896#48708'1'
      DisplayWidth = 16
      FieldName = 'FX_EDU_S_1'
      DisplayFormat = '#,###'
    end
    object CDSet1TEXT_RSRCH_1: TFloatField
      DisplayLabel = #44368#51116#50672#44396#48708'1'
      DisplayWidth = 16
      FieldName = 'TEXT_RSRCH_1'
      DisplayFormat = '#,###'
    end
    object CDSet1PY_YM_2: TStringField
      Alignment = taCenter
      DisplayLabel = #44553#50668#51648#44553#45380#50900'2'
      DisplayWidth = 13
      FieldName = 'PY_YM_2'
    end
    object CDSet1BASIC_PY_2: TFloatField
      DisplayLabel = #44592#48376#44553#50668'2'
      DisplayWidth = 16
      FieldName = 'BASIC_PY_2'
      DisplayFormat = '#,###'
    end
    object CDSet1DUTY_ALW_2: TFloatField
      DisplayLabel = #51649#52293#49688#45817'2'
      DisplayWidth = 16
      FieldName = 'DUTY_ALW_2'
      DisplayFormat = '#,###'
    end
    object CDSet1JOB_ALW_2: TFloatField
      DisplayLabel = #45824#50864'/'#51204#47928#49688#45817'2'
      DisplayWidth = 16
      FieldName = 'JOB_ALW_2'
      DisplayFormat = '#,###'
    end
    object CDSet1TECH_ALW_2: TFloatField
      DisplayLabel = #44592#49696#49688#45817'2'
      DisplayWidth = 16
      FieldName = 'TECH_ALW_2'
      DisplayFormat = '#,###'
    end
    object CDSet1LTERM_ALW_2: TFloatField
      DisplayLabel = #51109#44592#44540#49549#49688#45817'2'
      DisplayWidth = 16
      FieldName = 'LTERM_ALW_2'
      DisplayFormat = '#,###'
    end
    object CDSet1SPEC_ALW_2: TFloatField
      DisplayLabel = #48324#51221#49688#45817'2'
      DisplayWidth = 16
      FieldName = 'SPEC_ALW_2'
      DisplayFormat = '#,###'
    end
    object CDSet1DNGR_ALW_2: TFloatField
      DisplayLabel = #50948#54744#49688#45817'2'
      DisplayWidth = 16
      FieldName = 'DNGR_ALW_2'
      DisplayFormat = '#,###'
    end
    object CDSet1TRAF_SPRT_M_2: TFloatField
      DisplayLabel = #44368#53685#48372#51312#48708'2'
      DisplayWidth = 16
      FieldName = 'TRAF_SPRT_M_2'
      DisplayFormat = '#,###'
    end
    object CDSet1TRT_ALW_2: TFloatField
      DisplayLabel = #51652#47308#49688#45817'2'
      DisplayWidth = 16
      FieldName = 'TRT_ALW_2'
      DisplayFormat = '#,###'
    end
    object CDSet1PRTRT_ALW_2: TFloatField
      DisplayLabel = #51648#51221#51652#47308#49688#45817'2'
      DisplayWidth = 16
      FieldName = 'PRTRT_ALW_2'
      DisplayFormat = '#,###'
    end
    object CDSet1MEAL_SPRT_M_2: TFloatField
      DisplayLabel = #44553#49885#48372#51312#48708'2'
      DisplayWidth = 16
      FieldName = 'MEAL_SPRT_M_2'
      DisplayFormat = '#,###'
    end
    object CDSet1LVSPRT_ALW_2: TFloatField
      DisplayLabel = #44032#44228#48372#51312#49688#45817'2'
      DisplayWidth = 16
      FieldName = 'LVSPRT_ALW_2'
      DisplayFormat = '#,###'
    end
    object CDSet1FXMN_ALW_2: TFloatField
      DisplayLabel = #51221#50529#49688#45817'2'
      DisplayWidth = 16
      FieldName = 'FXMN_ALW_2'
      DisplayFormat = '#,###'
    end
    object CDSet1HOLI_ALW_2: TFloatField
      DisplayLabel = #55092#51068#49688#45817'2'
      DisplayWidth = 16
      FieldName = 'HOLI_ALW_2'
      DisplayFormat = '#,###'
    end
    object CDSet1OT_ALW_2: TFloatField
      DisplayLabel = #49884#44036#50808#49688#45817'2'
      DisplayWidth = 16
      FieldName = 'OT_ALW_2'
      DisplayFormat = '#,###'
    end
    object CDSet1NGT_ALW_2: TFloatField
      DisplayLabel = #50556#44036#44540#47924#49688#45817'2'
      DisplayWidth = 16
      FieldName = 'NGT_ALW_2'
      DisplayFormat = '#,###'
    end
    object CDSet1BNS_2: TFloatField
      DisplayLabel = #49345#50668#44552'2'
      DisplayWidth = 16
      FieldName = 'BNS_2'
      DisplayFormat = '#,###'
    end
    object CDSet1NOREST_ALW_2: TFloatField
      DisplayLabel = #50672#50900#52264#49688#45817'2'
      DisplayWidth = 16
      FieldName = 'NOREST_ALW_2'
      DisplayFormat = '#,###'
    end
    object CDSet1SPC_BNS_2: TFloatField
      DisplayLabel = #53945#48324#49345#50668#44552'2'
      DisplayWidth = 16
      FieldName = 'SPC_BNS_2'
      DisplayFormat = '#,###'
    end
    object CDSet1PTRAIN_MN_2: TFloatField
      DisplayLabel = #52404#47141#45800#47144#48708'2'
      DisplayWidth = 16
      FieldName = 'PTRAIN_MN_2'
      DisplayFormat = '#,###'
    end
    object CDSet1ATT_ALW_2: TFloatField
      DisplayLabel = #51221#44540#49688#45817'2'
      DisplayWidth = 16
      FieldName = 'ATT_ALW_2'
      DisplayFormat = '#,###'
    end
    object CDSet1TVAC_BON_2: TFloatField
      DisplayLabel = #47749#51208#55092#44032#48708'2'
      DisplayWidth = 16
      FieldName = 'TVAC_BON_2'
      DisplayFormat = '#,###'
    end
    object CDSet1FX_EDU_S_2: TFloatField
      DisplayLabel = #51221#50529#44368#50977#51648#50896#48708'2'
      DisplayWidth = 16
      FieldName = 'FX_EDU_S_2'
      DisplayFormat = '#,###'
    end
    object CDSet1TEXT_RSRCH_2: TFloatField
      DisplayLabel = #44368#51116#50672#44396#48708'2'
      DisplayWidth = 16
      FieldName = 'TEXT_RSRCH_2'
      DisplayFormat = '#,###'
    end
    object CDSet1PY_YM_3: TStringField
      Alignment = taCenter
      DisplayLabel = #44553#50668#51648#44553#45380#50900'3'
      DisplayWidth = 13
      FieldName = 'PY_YM_3'
    end
    object CDSet1BASIC_PY_3: TFloatField
      DisplayLabel = #44592#48376#44553#50668'3'
      DisplayWidth = 16
      FieldName = 'BASIC_PY_3'
      DisplayFormat = '#,###'
    end
    object CDSet1DUTY_ALW_3: TFloatField
      DisplayLabel = #51649#52293#49688#45817'3'
      DisplayWidth = 16
      FieldName = 'DUTY_ALW_3'
      DisplayFormat = '#,###'
    end
    object CDSet1JOB_ALW_3: TFloatField
      DisplayLabel = #45824#50864'/'#51204#47928#49688#45817'3'
      DisplayWidth = 16
      FieldName = 'JOB_ALW_3'
      DisplayFormat = '#,###'
    end
    object CDSet1TECH_ALW_3: TFloatField
      DisplayLabel = #44592#49696#49688#45817'3'
      DisplayWidth = 16
      FieldName = 'TECH_ALW_3'
      DisplayFormat = '#,###'
    end
    object CDSet1LTERM_ALW_3: TFloatField
      DisplayLabel = #51109#44592#44540#49549#49688#45817'3'
      DisplayWidth = 16
      FieldName = 'LTERM_ALW_3'
      DisplayFormat = '#,###'
    end
    object CDSet1SPEC_ALW_3: TFloatField
      DisplayLabel = #48324#51221#49688#45817'3'
      DisplayWidth = 16
      FieldName = 'SPEC_ALW_3'
      DisplayFormat = '#,###'
    end
    object CDSet1DNGR_ALW_3: TFloatField
      DisplayLabel = #50948#54744#49688#45817'3'
      DisplayWidth = 16
      FieldName = 'DNGR_ALW_3'
      DisplayFormat = '#,###'
    end
    object CDSet1TRAF_SPRT_M_3: TFloatField
      DisplayLabel = #44368#53685#48372#51312#48708'3'
      DisplayWidth = 16
      FieldName = 'TRAF_SPRT_M_3'
      DisplayFormat = '#,###'
    end
    object CDSet1TRT_ALW_3: TFloatField
      DisplayLabel = #51652#47308#49688#45817'3'
      DisplayWidth = 16
      FieldName = 'TRT_ALW_3'
      DisplayFormat = '#,###'
    end
    object CDSet1PRTRT_ALW_3: TFloatField
      DisplayLabel = #51648#51221#51652#47308#49688#45817'3'
      DisplayWidth = 16
      FieldName = 'PRTRT_ALW_3'
      DisplayFormat = '#,###'
    end
    object CDSet1MEAL_SPRT_M_3: TFloatField
      DisplayLabel = #44553#49885#48372#51312#48708'3'
      DisplayWidth = 16
      FieldName = 'MEAL_SPRT_M_3'
      DisplayFormat = '#,###'
    end
    object CDSet1LVSPRT_ALW_3: TFloatField
      DisplayLabel = #44032#44228#48372#51312#49688#45817'3'
      DisplayWidth = 16
      FieldName = 'LVSPRT_ALW_3'
      DisplayFormat = '#,###'
    end
    object CDSet1FXMN_ALW_3: TFloatField
      DisplayLabel = #51221#50529#49688#45817'3'
      DisplayWidth = 16
      FieldName = 'FXMN_ALW_3'
      DisplayFormat = '#,###'
    end
    object CDSet1HOLI_ALW_3: TFloatField
      DisplayLabel = #55092#51068#49688#45817'3'
      DisplayWidth = 16
      FieldName = 'HOLI_ALW_3'
      DisplayFormat = '#,###'
    end
    object CDSet1OT_ALW_3: TFloatField
      DisplayLabel = #49884#44036#50808#49688#45817'3'
      DisplayWidth = 16
      FieldName = 'OT_ALW_3'
      DisplayFormat = '#,###'
    end
    object CDSet1NGT_ALW_3: TFloatField
      DisplayLabel = #50556#44036#44540#47924#49688#45817'3'
      DisplayWidth = 16
      FieldName = 'NGT_ALW_3'
      DisplayFormat = '#,###'
    end
    object CDSet1BNS_3: TFloatField
      DisplayLabel = #49345#50668#44552'3'
      DisplayWidth = 16
      FieldName = 'BNS_3'
      DisplayFormat = '#,###'
    end
    object CDSet1NOREST_ALW_3: TFloatField
      DisplayLabel = #50672#50900#52264#49688#45817'3'
      DisplayWidth = 16
      FieldName = 'NOREST_ALW_3'
      DisplayFormat = '#,###'
    end
    object CDSet1SPC_BNS_3: TFloatField
      DisplayLabel = #53945#48324#49345#50668#44552'3'
      DisplayWidth = 16
      FieldName = 'SPC_BNS_3'
      DisplayFormat = '#,###'
    end
    object CDSet1PTRAIN_MN_3: TFloatField
      DisplayLabel = #52404#47141#45800#47144#48708'3'
      DisplayWidth = 16
      FieldName = 'PTRAIN_MN_3'
      DisplayFormat = '#,###'
    end
    object CDSet1ATT_ALW_3: TFloatField
      DisplayLabel = #51221#44540#49688#45817'3'
      DisplayWidth = 16
      FieldName = 'ATT_ALW_3'
      DisplayFormat = '#,###'
    end
    object CDSet1TVAC_BON_3: TFloatField
      DisplayLabel = #47749#51208#55092#44032#48708'3'
      DisplayWidth = 16
      FieldName = 'TVAC_BON_3'
      DisplayFormat = '#,###'
    end
    object CDSet1FX_EDU_S_3: TFloatField
      DisplayLabel = #51221#50529#44368#50977#51648#50896#48708'3'
      DisplayWidth = 16
      FieldName = 'FX_EDU_S_3'
      DisplayFormat = '#,###'
    end
    object CDSet1TEXT_RSRCH_3: TFloatField
      DisplayLabel = #44368#51116#50672#44396#48708'3'
      DisplayWidth = 16
      FieldName = 'TEXT_RSRCH_3'
      DisplayFormat = '#,###'
    end
  end
end
