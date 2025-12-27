object GC1260S: TGC1260S
  Left = 64
  Top = 214
  BorderStyle = bsSingle
  Caption = 'GC1260S  '#44256#51221#51088#49328' '#51077#44256' '#51088#47308#49373#49457
  ClientHeight = 553
  ClientWidth = 1001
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
  object pn_err: TPanel
    Left = 0
    Top = 293
    Width = 1002
    Height = 219
    Caption = 'pn_err'
    TabOrder = 0
    object Label5: TLabel
      Left = 8
      Top = 8
      Width = 111
      Height = 12
      Caption = #48120#52376#47532'&&'#51200#51109#50724#47448#48516
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object sgd_err: TStringGrid
      Left = 1
      Top = 26
      Width = 1000
      Height = 192
      Align = alBottom
      ColCount = 9
      DefaultColWidth = 13
      DefaultRowHeight = 18
      FixedColor = 14342874
      FixedCols = 5
      RowCount = 23
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRowSelect]
      ParentFont = False
      TabOrder = 1
      OnDrawCell = sgd_errDrawCell
      ColWidths = (
        13
        73
        97
        41
        55
        122
        216
        98
        254)
      RowHeights = (
        18
        18
        18
        18
        18
        18
        18
        18
        18
        18
        18
        18
        18
        18
        18
        18
        18
        18
        18
        18
        18
        18
        18)
    end
    object BitBtn1: TBitBtn
      Left = 129
      Top = 3
      Width = 50
      Height = 20
      Caption = #45803#44592
      TabOrder = 0
      OnClick = BitBtn1Click
    end
  end
  object sgd_data: TStringGrid
    Left = 0
    Top = 71
    Width = 1001
    Height = 441
    Align = alClient
    ColCount = 9
    DefaultColWidth = 13
    DefaultRowHeight = 18
    FixedColor = 14342874
    FixedCols = 5
    RowCount = 100
    Font.Charset = HANGEUL_CHARSET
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
      15
      71
      99
      39
      56
      121
      214
      99
      258)
    RowHeights = (
      18
      18
      18
      18
      18
      18
      18
      18
      18
      18
      18
      18
      18
      18
      18
      18
      18
      18
      18
      18
      18
      18
      18
      18
      18
      18
      18
      18
      18
      18
      18
      18
      18
      18
      18
      18
      18
      18
      18
      18
      18
      18
      18
      18
      18
      18
      18
      18
      18
      18
      18
      18
      18
      18
      18
      18
      18
      18
      18
      18
      18
      18
      18
      18
      18
      18
      18
      18
      18
      18
      18
      18
      18
      18
      18
      18
      18
      18
      18
      18
      18
      18
      18
      18
      18
      18
      18
      18
      18
      18
      18
      18
      18
      18
      18
      18
      18
      18
      18
      18)
  end
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 1001
    Height = 71
    Align = alTop
    TabOrder = 1
    object Label6: TLabel
      Left = 283
      Top = 50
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
    object Label1: TLabel
      Left = 10
      Top = 13
      Width = 48
      Height = 12
      Caption = #52712#46301#51068#51088
    end
    object Label3: TLabel
      Left = 154
      Top = 13
      Width = 18
      Height = 12
      Caption = ' - '
    end
    object Label2: TLabel
      Left = 295
      Top = 13
      Width = 24
      Height = 12
      Caption = #48512#49436
    end
    object Label4: TLabel
      Left = 528
      Top = 13
      Width = 24
      Height = 12
      Caption = #44228#51221
    end
    object Label9: TLabel
      Left = 766
      Top = 14
      Width = 36
      Height = 12
      Caption = #44144#47000#52376
    end
    object Bevel1: TBevel
      Left = 8
      Top = 32
      Width = 892
      Height = 9
      Shape = bsBottomLine
    end
    object stxt_sumMony: TStaticText
      Left = 359
      Top = 48
      Width = 153
      Height = 17
      Alignment = taRightJustify
      AutoSize = False
      BorderStyle = sbsSunken
      Caption = '0'
      Color = 14342874
      ParentColor = False
      TabOrder = 0
    end
    object dtp_from: TDateTimePicker
      Left = 65
      Top = 10
      Width = 97
      Height = 20
      Date = 36081.560772685200000000
      Time = 36081.560772685200000000
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 1
      OnKeyPress = EnterKeyPress
    end
    object dtp_to: TDateTimePicker
      Left = 170
      Top = 10
      Width = 97
      Height = 20
      Date = 36081.560868055600000000
      Time = 36081.560868055600000000
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 2
      OnKeyPress = EnterKeyPress
    end
    object ed_DEPT: TEdit
      Left = 326
      Top = 10
      Width = 44
      Height = 20
      CharCase = ecUpperCase
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 5
      TabOrder = 3
      OnChange = ed_DEPTChange
      OnKeyPress = EnterKeyPress
    end
    object dblcombx_dept_cd: TDBLookupComboBox
      Left = 370
      Top = 10
      Width = 153
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'DEPT_CD'
      ListField = 'DEPT_NM'
      ListSource = GCCmnDMS.DSCU
      TabOrder = 4
      OnClick = dblcombx_dept_cdClick
      OnKeyPress = EnterKeyPress
    end
    object ed_ACCTCD: TEdit
      Left = 558
      Top = 10
      Width = 50
      Height = 20
      CharCase = ecUpperCase
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 6
      TabOrder = 5
      OnChange = ed_ACCTCDChange
      OnKeyPress = EnterKeyPress
    end
    object dblcombx_acct_cd: TDBLookupComboBox
      Left = 609
      Top = 10
      Width = 153
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'ACCT_CD'
      ListField = 'ACCT_NM'
      ListSource = GCCmnDMS.DSAC
      TabOrder = 6
      OnClick = dblcombx_acct_cdClick
      OnKeyPress = EnterKeyPress
    end
    object cbx_All: TCheckBox
      Left = 10
      Top = 47
      Width = 81
      Height = 18
      Caption = #51204#52404#49440#53469
      TabOrder = 7
      OnClick = cbx_AllClick
    end
    object BitBtnSel: TBitBtn
      Left = 908
      Top = 7
      Width = 85
      Height = 30
      Hint = #51312#44148#50640' '#47582#45716' '#51088#47308#47484' '#51312#54924#54616#44256' '#50630#51004#47732' '#49888#44508#46321#47197#54624#49688' '#51080#49845#45768#45796'.'
      Caption = #51312#54924'(&F)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlue
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 8
      OnClick = BitBtnSelClick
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
    object med_Vendorcd: TMaskEdit
      Left = 811
      Top = 9
      Width = 91
      Height = 20
      EditMask = '###-##-#####;0;'
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 12
      TabOrder = 9
      OnKeyPress = EnterKeyPress
    end
    object bbtnDateSelector: TBitBtn
      Left = 268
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
      TabOrder = 10
      OnClick = bbtnDateSelectorClick
    end
  end
  object Panel3: TPanel
    Left = 0
    Top = 512
    Width = 1001
    Height = 41
    Align = alBottom
    TabOrder = 3
    object Label8: TLabel
      Left = 275
      Top = 14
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
      Width = 210
      Height = 30
      Hint = #51088#49328' '#44160#49688#51077#44256#45236#50669#51012' '#48120#48520#51221#48372#47196' '#49373#49457#54633#45768#45796'.'
      Caption = #44256#51221#51088#49328' '#51077#44256#51088#47308#49373#49457'(&D)'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      OnClick = bbt_RPCClick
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
    end
    object BitBtnEnd: TBitBtn
      Left = 908
      Top = 6
      Width = 85
      Height = 30
      Hint = #54868#47732#51012' '#51333#47308#54633#45768#45796'.'
      Caption = #51333#47308'(&X)'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 1
      OnClick = BitBtnEndClick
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
    object stxt_count: TStaticText
      Left = 321
      Top = 12
      Width = 126
      Height = 17
      Alignment = taRightJustify
      AutoSize = False
      BorderStyle = sbsSunken
      Caption = '0'
      Color = 14342874
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentColor = False
      ParentFont = False
      TabOrder = 2
    end
  end
  object CDSet1: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT C.HOSPI                   HOSPI   ,'
      '       A.ACQ_DTE                 FIS_DTE ,'
      '       A.MGTNO                   MGTNO   ,'
      '       ISNULL(A.COST_UNT,'#39' '#39')  COST_UNT,'
      '       ISNULL(A.VENDOR,'#39' '#39')    VENDOR  ,'
      '       A.VENDOR_NM               VENDOR_NM,'
      '       ISNULL(A.ACCT_CD,'#39' '#39')   ACCT_CD ,'
      '       A.ACCT_NM                 ACCT_NM ,'
      '       ISNULL(A.ACQ_PRC,0)       ACQ_PRC ,'
      
        '       case A.CNT WHEN 1 THEN B.MODEL_NM else B.MODEL_NM + '#39' '#50808#39' ' +
        '+ CONVERT(VARCHAR(5), A.CNT-1) + '#39#44148#39' END  TEXT,'
      '       ISNULL(A.DELAY_DAY,0)     DELAY_DAY,'
      '       ISNULL(A.DELAY_MONY,0)    DELAY_MONY,'
      '       ISNULL(RTRIM(C.EZTRAN),'#39'N'#39') EZTRAN'
      '  FROM ('
      '         SELECT MGTNO,'
      '                MODEL_NM'
      '           FROM GCFXASDT'
      '          WHERE 1=0'
      '       ) B,'
      '       ('
      '         SELECT A.ACQ_DTE       ACQ_DTE ,'
      
        '                ISNULL(SUBSTRING(A.CONT_NO,1,15), A.MGTNO)  MGTN' +
        'O ,'
      '                B.COST_UNT      COST_UNT  ,'
      '                C.BIZSNO        VENDOR    ,'
      '                C.VENDOR_NM     VENDOR_NM ,'
      '                A.ACCT_CD       ACCT_CD   ,'
      '                D.ACCT_NM       ACCT_NM   ,'
      '                SUM(A.ACQ_PRC)  ACQ_PRC   ,'
      '                MIN(A.MGTNO)    LOW_MGTNO ,'
      '                COUNT(*)        CNT       ,'
      
        #9'            case SIGN(ISNULL(MAX(DATEDIFF(day, ISNULL(CONVERT(D' +
        'ATE, A.ACQ_DTE),GETDATE()), ISNULL(CONVERT(DATE, E.CONT_EDTE),GE' +
        'TDATE()))), 0))'
      #9'                 WHEN -1 THEN 0'
      
        #9'                 else ISNULL(MAX(DATEDIFF(day, ISNULL(CONVERT(D' +
        'ATE, A.ACQ_DTE),GETDATE()), ISNULL(CONVERT(DATE, E.CONT_EDTE),GE' +
        'TDATE()))), 0) END DELAY_DAY ,'
      #9'            ISNULL(FLOOR(SUM(A.ACQ_PRC) *'
      
        #9'              case SIGN(ISNULL(MAX(DATEDIFF(day, ISNULL(CONVERT' +
        '(DATE, A.ACQ_DTE),GETDATE()), ISNULL(CONVERT(DATE, E.CONT_EDTE),' +
        'GETDATE()))), 0))'
      #9'                   WHEN -1 THEN 0'
      
        #9'                   else ISNULL(MAX(DATEDIFF(day, ISNULL(CONVERT' +
        '(DATE, A.ACQ_DTE),GETDATE()), ISNULL(CONVERT(DATE, E.CONT_EDTE),' +
        'GETDATE()))), 0) END * (1.5/1000)),0) DELAY_MONY'
      '           FROM GCFXASDT A, GCFXMGDT B,'
      '               ('
      '                  SELECT BIZSNO, VENDOR_NM, VENDOR_CD'
      '                    FROM GEVNDIFT'
      '                   WHERE ISNULL(VALID, '#39'Y'#39') <> '#39'N'#39
      '               )  C,'
      '                  GCCACCTT D, GECDCMNT E'
      '          WHERE 1=0'
      '       ) A,'
      '         GCFXASTT C'
      ' WHERE 1=0'
      '')
    Left = 344
    Top = 120
    object CDSet1HOSPI: TStringField
      FieldName = 'HOSPI'
      Size = 1
    end
    object CDSet1FIS_DTE: TStringField
      FieldName = 'FIS_DTE'
      Size = 10
    end
    object CDSet1MGTNO: TStringField
      FieldName = 'MGTNO'
      Size = 15
    end
    object CDSet1COST_UNT: TStringField
      FieldName = 'COST_UNT'
      Size = 5
    end
    object CDSet1VENDOR: TStringField
      FieldName = 'VENDOR'
      Size = 13
    end
    object CDSet1VENDOR_NM: TStringField
      FieldName = 'VENDOR_NM'
      Size = 40
    end
    object CDSet1ACCT_CD: TStringField
      DisplayWidth = 9
      FieldName = 'ACCT_CD'
      Size = 9
    end
    object CDSet1ACCT_NM: TStringField
      FieldName = 'ACCT_NM'
      Size = 30
    end
    object CDSet1ACQ_PRC: TBCDField
      FieldName = 'ACQ_PRC'
      Precision = 32
      Size = 2
    end
    object CDSet1TEXT: TStringField
      FieldName = 'TEXT'
      Size = 70
    end
    object CDSet1DELAY_DAY: TIntegerField
      FieldName = 'DELAY_DAY'
    end
    object CDSet1DELAY_MONY: TBCDField
      FieldName = 'DELAY_MONY'
      Precision = 32
      Size = 0
    end
    object CDSet1EZTRAN: TStringField
      FieldName = 'EZTRAN'
      Size = 1
    end
  end
end
