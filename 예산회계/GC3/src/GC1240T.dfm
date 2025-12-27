object GC1240S: TGC1240S
  Left = 147
  Top = 230
  BorderStyle = bsSingle
  Caption = 'GC1240S  '#44160#49688#51077#44256' '#51088#47308#49373#49457
  ClientHeight = 573
  ClientWidth = 994
  Color = clBtnFace
  Font.Charset = HANGEUL_CHARSET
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
  OnCreate = FormCreate
  OnKeyDown = FormKeyDown
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 12
  object sgd_data: TStringGrid
    Left = 0
    Top = 73
    Width = 994
    Height = 227
    Align = alClient
    ColCount = 12
    DefaultColWidth = 13
    DefaultRowHeight = 20
    FixedColor = 14342874
    FixedCols = 5
    RowCount = 23
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -12
    Font.Name = #44404#47548#52404
    Font.Style = []
    Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRowSelect]
    ParentFont = False
    TabOrder = 2
    OnClick = sgd_dataClick
    OnDrawCell = sgd_errDrawCell
    ColWidths = (
      16
      80
      116
      41
      53
      138
      213
      106
      55
      83
      67
      324)
  end
  object pn_err: TPanel
    Left = 0
    Top = 300
    Width = 994
    Height = 219
    Align = alBottom
    BorderWidth = 8
    Caption = 'pn_err'
    TabOrder = 0
    Visible = False
    object Label5: TLabel
      Left = 9
      Top = 9
      Width = 976
      Height = 35
      Align = alTop
      AutoSize = False
      Caption = #48120#52376#47532' && '#51200#51109#50724#47448#48516
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object BitBtn1: TBitBtn
      Left = 146
      Top = 5
      Width = 100
      Height = 35
      Caption = #45803#44592
      TabOrder = 0
      OnClick = BitBtn1Click
    end
    object sgd_err: TStringGrid
      Left = 9
      Top = 44
      Width = 976
      Height = 166
      Align = alClient
      ColCount = 11
      DefaultColWidth = 13
      DefaultRowHeight = 18
      FixedColor = 14342874
      FixedCols = 0
      RowCount = 9
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRowSelect]
      ParentFont = False
      TabOrder = 1
      OnDrawCell = sgd_errDrawCell
      ColWidths = (
        13
        82
        115
        41
        54
        138
        216
        104
        53
        85
        65)
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 994
    Height = 73
    Align = alTop
    TabOrder = 1
    object Label6: TLabel
      Left = 271
      Top = 49
      Width = 72
      Height = 12
      Caption = #51077#44256#44552#50529#54633#44228
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label7: TLabel
      Left = 514
      Top = 49
      Width = 72
      Height = 12
      Caption = #51648#52404#49345#44552#54633#44228
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label1: TLabel
      Left = 7
      Top = 13
      Width = 48
      Height = 12
      Caption = #51077#44256#51068#51088
    end
    object Label3: TLabel
      Left = 147
      Top = 13
      Width = 18
      Height = 12
      Caption = ' - '
    end
    object Label2: TLabel
      Left = 282
      Top = 13
      Width = 30
      Height = 12
      Caption = #48512' '#49436
    end
    object Label4: TLabel
      Left = 513
      Top = 13
      Width = 30
      Height = 12
      Caption = #44228' '#51221
    end
    object Label9: TLabel
      Left = 747
      Top = 13
      Width = 36
      Height = 12
      Caption = #44144#47000#52376
    end
    object Bevel1: TBevel
      Left = 9
      Top = 30
      Width = 870
      Height = 9
      Shape = bsBottomLine
    end
    object Label10: TLabel
      Left = 760
      Top = 49
      Width = 48
      Height = 12
      Caption = #45824#54364#51088#47749
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object stxt_sumMony: TStaticText
      Left = 358
      Top = 47
      Width = 146
      Height = 17
      Alignment = taRightJustify
      AutoSize = False
      BorderStyle = sbsSunken
      Caption = '0'
      Color = 14342874
      ParentColor = False
      TabOrder = 9
    end
    object stxt_sumDealyMony: TStaticText
      Left = 601
      Top = 47
      Width = 143
      Height = 17
      Alignment = taRightJustify
      AutoSize = False
      BorderStyle = sbsSunken
      Caption = '0'
      Color = 14342874
      ParentColor = False
      TabOrder = 10
    end
    object cbx_All: TCheckBox
      Left = 12
      Top = 47
      Width = 73
      Height = 17
      Caption = #51204#52404#49440#53469
      TabOrder = 7
      OnClick = cbx_AllClick
    end
    object BitBtnSel: TBitBtn
      Left = 887
      Top = 4
      Width = 100
      Height = 34
      Hint = #51312#44148#50640' '#47582#45716' '#51088#47308#47484' '#51312#54924#54616#44256' '#50630#51004#47732' '#49888#44508#46321#47197#54624#49688' '#51080#49845#45768#45796'.'
      Caption = #51312#54924'(&F)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlue
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 8
      OnClick = BitBtnSelClick
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        0400000000000001000000000000000000001000000010000000000000000000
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
    object dtp_from: TDateTimePicker
      Left = 62
      Top = 10
      Width = 85
      Height = 20
      Date = 36081.560772685200000000
      Time = 36081.560772685200000000
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 0
      OnKeyPress = EnterKeyPress
    end
    object dtp_to: TDateTimePicker
      Left = 164
      Top = 10
      Width = 87
      Height = 20
      Date = 36081.560868055600000000
      Time = 36081.560868055600000000
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 1
      OnKeyPress = EnterKeyPress
    end
    object ed_DEPT: TEdit
      Left = 321
      Top = 10
      Width = 44
      Height = 20
      CharCase = ecUpperCase
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 5
      TabOrder = 2
      OnChange = ed_DEPTChange
      OnKeyPress = EnterKeyPress
    end
    object dblcombx_dept_cd: TDBLookupComboBox
      Left = 365
      Top = 10
      Width = 144
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'DEPT_CD'
      ListField = 'DEPT_NM'
      ListSource = GCCmnDMS.DSCU
      TabOrder = 3
      OnClick = dblcombx_dept_cdClick
      OnKeyPress = EnterKeyPress
    end
    object ed_ACCTCD: TEdit
      Left = 551
      Top = 10
      Width = 52
      Height = 20
      CharCase = ecUpperCase
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 6
      TabOrder = 4
      OnChange = ed_ACCTCDChange
      OnKeyPress = EnterKeyPress
    end
    object dblcombx_acct_cd: TDBLookupComboBox
      Left = 603
      Top = 10
      Width = 140
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'ACCT_CD'
      ListField = 'ACCT_NM'
      ListSource = GCCmnDMS.DSAC
      TabOrder = 5
      OnClick = dblcombx_acct_cdClick
      OnKeyPress = EnterKeyPress
    end
    object med_Vendorcd: TMaskEdit
      Left = 793
      Top = 10
      Width = 91
      Height = 20
      EditMask = '###-##-#####;0;'
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 12
      TabOrder = 6
      OnKeyPress = EnterKeyPress
    end
    object bbtnDateSelector: TBitBtn
      Left = 253
      Top = 10
      Width = 20
      Height = 20
      Hint = 'getSearchDateRange(DTPR1, DTPR2);'
      Caption = #9679#9679#9679
      Font.Charset = HANGEUL_CHARSET
      Font.Color = 4227327
      Font.Height = -4
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 11
      OnClick = bbtnDateSelectorClick
    end
    object ed_PRESI: TEdit
      Left = 812
      Top = 45
      Width = 121
      Height = 20
      ReadOnly = True
      TabOrder = 12
    end
  end
  object Panel3: TPanel
    Left = 0
    Top = 519
    Width = 994
    Height = 54
    Align = alBottom
    TabOrder = 3
    object Label8: TLabel
      Left = 188
      Top = 20
      Width = 36
      Height = 12
      Caption = #52509#44148#49688
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object bbt_RPC: TBitBtn
      Left = 7
      Top = 6
      Width = 170
      Height = 40
      Hint = #51088#49328' '#44160#49688#51077#44256#45236#50669#51012' '#48120#48520#51221#48372#47196' '#49373#49457#54633#45768#45796'.'
      Caption = #44160#49688#51077#44256#51088#47308#49373#49457'(&D)'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      OnClick = bbt_RPCClick
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        0400000000000001000000000000000000001000000010000000000000000000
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
    end
    object BitBtnEnd: TBitBtn
      Left = 888
      Top = 7
      Width = 100
      Height = 40
      Hint = #54868#47732#51012' '#51333#47308#54633#45768#45796'.'
      Caption = #51333#47308'(&X)'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 1
      OnClick = BitBtnEndClick
      Glyph.Data = {
        6E040000424D6E04000000000000360000002800000013000000120000000100
        1800000000003804000000000000000000000000000000000000BFBFBFBFBFBF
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
    object stxt_count: TStaticText
      Left = 234
      Top = 19
      Width = 84
      Height = 17
      Alignment = taRightJustify
      AutoSize = False
      BorderStyle = sbsSunken
      Caption = '0'
      Color = 14342874
      ParentColor = False
      TabOrder = 2
    end
  end
  object CDSet1: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      ' SELECT AA.PUTIN_NUM       PUTIN_DISNO,'
      '        AA.EZTRAN          EZTRAN,'
      
        '        AA.PUTIN_CLS+(AA.DEPT_CD+REPLICATE('#39' '#39',5-LEN(AA.DEPT_CD)' +
        '))+AA.YR+CONVERT(VARCHAR(4),AA.SEQ)   PUTIN_NO, '
      '        '#39'M'#39'              COMP_YN,                        '
      '        AA.PUTIN_DTE       FIS_DTE,                        '
      '        AA.DEPT_CD         COST_UNT,                       '
      '        ISNULL(DD.BIZSNO, DD.VENDOR_CD)          BIZSNO,   '
      '        DD.VENDOR_NM       VENDOR_NM ,                     '
      '        AA.ACCT_CD         ACCT_CD,                        '
      '        EE.ACCT_NM         ACCT_NM,                        '
      '        CONVERT(INT, AA.DELAY_DAY)       DELAY_DAY,'
      '        AA.TOT_MONY        PUTIN_MONY,                     '
      '        AA.DELAY_MONY      DELAY_MONY,                     '
      
        '        case AA.MTR_CNT WHEN 1 THEN ISNULL(CC.MTR_NM_KOR, CC.MTR' +
        '_NM_ENG2) '
      
        '                        else ISNULL(CC.MTR_NM_KOR, CC.MTR_NM_ENG' +
        '2)+'#39' ('#50808' '#39'+( CONVERT(VARCHAR(4),AA.MTR_CNT-1))+'#39' '#44148')'#39' END TEXT, '
      '        FF.CONT_EDTE       CONT_EDTE                       '
      '   FROM (                                                  '
      '          SELECT /*+ ORDERED */                            '
      '                 A.PUTIN_DTE           PUTIN_DTE,'
      '                 A.EZTRAN              EZTRAN,'
      '                 B.PUTIN_CLS           PUTIN_CLS,          '
      '                 B.DEPT_CD             DEPT_CD,            '
      '                 B.YR YR,'
      '                 B.SEQ                 SEQ,                '
      '                 C.ACCT_CD             ACCT_CD,            '
      
        '                 B.PUTIN_CLS+'#39'-'#39'+B.DEPT_CD+'#39'-'#39'+B.YR+'#39'-'#39'+CONVERT(' +
        'VARCHAR(4), B.SEQ) PUTIN_NUM, '
      '                 A.VENDOR_CD           VENDOR_CD,          '
      '                 A.SUB_DOC_NO          SUB_DOC_NO,         '
      '                 SUM(B.PUTIN_MONY)     TOT_MONY,           '
      '                 MAX(A.DELAY_DAYS)     DELAY_DAY,          '
      
        '                 FLOOR(SUM(B.PUTIN_MONY) * MAX(A.DELAY_DAYS) * (' +
        '1.5/1000))   DELAY_MONY, '
      '                 COUNT(B.MTR_CD)       MTR_CNT             '
      '            FROM GEMDPICT A, GEMDPIDT B, GEMTCDIT C        '
      
        '           WHERE A.PUTIN_DTE   BETWEEN '#39'2005-01-01'#39' AND '#39'2005-06' +
        '-30'#39
      '             AND A.DEPT_CD     LIKE  rtrim('#39#39') + '#39'%'#39
      '             AND A.PUTIN_CLS   IN ('#39'A'#39')                  '
      '             AND B.PUTIN_CLS   = A.PUTIN_CLS               '
      '             AND B.DEPT_CD     = A.DEPT_CD                 '
      '             AND B.YR          = A.YR                      '
      '             AND B.SEQ         = A.SEQ                     '
      '             AND C.ACCT_CD LIKE '#39'%'#39' + rtrim('#39#39')  '
      '             AND C.ASSET_CLS   = B.ASSET_CLS               '
      '             AND C.MTR_CD      = B.MTR_CD                  '
      '             AND C.MTR_SUBCD   = B.MTR_SUBCD               '
      
        '             AND C.ACCT_CD IN (SELECT ACCT_CD FROM GCCACCTT WHER' +
        'E BUD_CD <> '#39'2'#39' AND BUD_CD <> '#39'4'#39')    '
      
        '           GROUP BY A.PUTIN_DTE, A.EZTRAN, B.PUTIN_CLS, B.DEPT_C' +
        'D, B.YR, B.SEQ,C.ACCT_CD, A.VENDOR_CD, A.SUB_DOC_NO'
      '        ) AA,                                              '
      '          GEMDPIDT  BB, GEMTCDIT  CC,                      '
      '       (                                                   '
      
        '          SELECT a.VENDOR_CD, a.VENDOR_NM, a.BIZSNO, Str_replace' +
        '(b.CODNAME,'#39#51008#54665#39','#39#39')+'#39' '#39'+a.ACCNO ACCNO, a.PRESI, a.PHONE1 '
      
        '            FROM GEVNDIFT  a, (SELECT CCD, CODNAME FROM CCCODEST' +
        ' WHERE CODEGUBN = '#39'107'#39') b '
      '           WHERE ISNULL(a.VALID, '#39'Y'#39') <> '#39'N'#39'           '
      '             AND a.BNK_CD *= b.CCD                         '
      '       ) DD,                                               '
      '         GCCACCTT EE, GECDCMNT FF                          '
      '  WHERE AA.PUTIN_CLS    = BB.PUTIN_CLS                     '
      '    AND AA.DEPT_CD      = BB.DEPT_CD                       '
      '    AND AA.YR           = BB.YR                            '
      '    AND AA.SEQ          = BB.SEQ                           '
      '    AND CC.ASSET_CLS    = BB.ASSET_CLS                     '
      '    AND CC.MTR_CD       = BB.MTR_CD                        '
      '    AND CC.MTR_SUBCD    = BB.MTR_SUBCD                     '
      '    AND AA.VENDOR_CD   *= DD.VENDOR_CD                     '
      '    AND AA.ACCT_CD     *= EE.ACCT_CD                       '
      '    AND FF.CONT_SEND_CD =* SUBSTRING(AA.SUB_DOC_NO, 1,1)   '
      
        '    AND FF.DEPT_CD      =* RTRIM(Str_replace(SUBSTRING(AA.SUB_DO' +
        'C_NO, 2,5),'#39'-'#39','#39#39'))    '
      
        '    AND FF.YR           =* SUBSTRING(AA.SUB_DOC_NO, 7,4)        ' +
        '                           '
      
        '    AND FF.SEQ          =* CONVERT(NUMERIC(4), SUBSTRING(AA.SUB_' +
        'DOC_NO,11,5))              '
      
        '    AND BB.LINE_NO =  ( SELECT MIN(F.LINE_NO)                   ' +
        '                           '
      
        '                          FROM GEMDPIDT F                       ' +
        '                           '
      
        '                         WHERE F.PUTIN_CLS = BB.PUTIN_CLS       ' +
        '                           '
      
        '                           AND F.DEPT_CD   = BB.DEPT_CD         ' +
        '                           '
      
        '                           AND F.YR        = BB.YR              ' +
        '                           '
      
        '                           AND F.SEQ       = BB.SEQ )           ' +
        '                           '
      
        'ORDER BY FIS_DTE, VENDOR_NM, PUTIN_DISNO, ACCT_CD               ' +
        '                           ')
    Left = 529
    Top = 136
    object CDSet1PUTIN_DISNO: TStringField
      FieldName = 'PUTIN_DISNO'
      Size = 17
    end
    object CDSet1PUTIN_NO: TStringField
      FieldName = 'PUTIN_NO'
      Size = 269
    end
    object CDSet1COMP_YN: TStringField
      FieldName = 'COMP_YN'
      Size = 1
    end
    object CDSet1FIS_DTE: TStringField
      FieldName = 'FIS_DTE'
      Size = 10
    end
    object CDSet1COST_UNT: TStringField
      FieldName = 'COST_UNT'
      Size = 5
    end
    object CDSet1BIZSNO: TStringField
      FieldName = 'BIZSNO'
      Size = 13
    end
    object CDSet1VENDOR_NM: TStringField
      FieldName = 'VENDOR_NM'
      Size = 40
    end
    object CDSet1ACCT_CD: TStringField
      FieldName = 'ACCT_CD'
      Size = 9
    end
    object CDSet1ACCT_NM: TStringField
      FieldName = 'ACCT_NM'
      Size = 30
    end
    object CDSet1PUTIN_MONY: TBCDField
      FieldName = 'PUTIN_MONY'
      Precision = 32
      Size = 2
    end
    object CDSet1DELAY_MONY: TBCDField
      FieldName = 'DELAY_MONY'
      Precision = 32
      Size = 0
    end
    object CDSet1TEXT: TStringField
      FieldName = 'TEXT'
      Size = 63
    end
    object CDSet1CONT_EDTE: TStringField
      FieldName = 'CONT_EDTE'
      Size = 10
    end
    object CDSet1DELAY_DAY: TIntegerField
      FieldName = 'DELAY_DAY'
    end
    object CDSet1EZTRAN: TStringField
      FieldName = 'EZTRAN'
      Size = 1
    end
  end
end
