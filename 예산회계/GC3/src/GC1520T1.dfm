object GC1520S1: TGC1520S1
  Left = 162
  Top = 123
  BorderStyle = bsSingle
  Caption = 'GC1520S1 '#48373#51648#44284' '#44553#50668#51221#49328#45236#50669' '#51312#54924
  ClientHeight = 573
  ClientWidth = 716
  Color = clBtnFace
  Font.Charset = HANGEUL_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = #44404#47548#52404
  Font.Style = []
  FormStyle = fsMDIChild
  OldCreateOrder = False
  Position = poScreenCenter
  Visible = True
  OnClose = FormClose
  PixelsPerInch = 96
  TextHeight = 12
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 716
    Height = 43
    Align = alTop
    Caption = '  '
    TabOrder = 0
    object Label1: TLabel
      Left = 20
      Top = 15
      Width = 72
      Height = 12
      Caption = #44553#50668#51221#49328#51068#51088
    end
    object Label9: TLabel
      Left = 240
      Top = 15
      Width = 24
      Height = 12
      Caption = #51649#51333
      WordWrap = True
    end
    object dtp_PyDt: TDateTimePicker
      Left = 111
      Top = 11
      Width = 103
      Height = 20
      Date = 36474.879042361110000000
      Time = 36474.879042361110000000
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 0
    end
    object combx_JobType: TComboBox
      Left = 275
      Top = 11
      Width = 113
      Height = 20
      Style = csDropDownList
      ImeName = #54620#44397#50612'('#54620#44544')'
      ItemHeight = 12
      TabOrder = 1
      Items.Strings = (
        #51068#48152#51649
        #51204#44277#51032
        #44368#49688#51649
        #45800#49884#44036)
    end
    object bbt_select: TBitBtn
      Left = 620
      Top = 7
      Width = 85
      Height = 30
      Caption = #51312#54924'(&F)'
      TabOrder = 2
      OnClick = bbt_selectClick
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
  object Panel2: TPanel
    Left = 0
    Top = 529
    Width = 716
    Height = 44
    Align = alBottom
    Caption = '   '
    TabOrder = 1
    object bbt_exit: TBitBtn
      Left = 620
      Top = 8
      Width = 85
      Height = 30
      Cursor = crHandPoint
      Caption = #51333#47308'(&X)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 0
      OnClick = bbt_exitClick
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
    object sttxt_totPyAmt: TStaticText
      Left = 244
      Top = 12
      Width = 180
      Height = 21
      Alignment = taRightJustify
      AutoSize = False
      BorderStyle = sbsSunken
      Caption = '                         '
      Color = 14342874
      ParentColor = False
      TabOrder = 1
    end
    object sttxt_totInWon: TStaticText
      Left = 157
      Top = 12
      Width = 85
      Height = 21
      Alignment = taRightJustify
      AutoSize = False
      BorderStyle = sbsSunken
      Caption = '                         '
      Color = 14342874
      ParentColor = False
      TabOrder = 2
    end
    object bbt_trs: TBitBtn
      Left = 12
      Top = 8
      Width = 125
      Height = 30
      Hint = #44553#50668#44208#51032#54868#47732#51004#47196' '#51060#46041#54633#45768#45796'.'
      Caption = #44553#50668#44208#51032#54868#47732
      ParentShowHint = False
      ShowHint = True
      TabOrder = 3
      OnClick = bbt_trsClick
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000130B0000130B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
        33333333333FFFFFFFFF333333000000000033333377777777773333330FFFFF
        FFF03333337F333333373333330FFFFFFFF03333337F3FF3FFF73333330F00F0
        00F03333F37F773777373330330FFFFFFFF03337FF7F3F3FF3F73339030F0800
        F0F033377F7F737737373339900FFFFFFFF03FF7777F3FF3FFF70999990F00F0
        00007777777F7737777709999990FFF0FF0377777777FF37F3730999999908F0
        F033777777777337F73309999990FFF0033377777777FFF77333099999000000
        3333777777777777333333399033333333333337773333333333333903333333
        3333333773333333333333303333333333333337333333333333}
      NumGlyphs = 2
    end
  end
  object DBGrid1: TDBGrid
    Left = 0
    Top = 43
    Width = 716
    Height = 486
    Align = alClient
    DataSource = DS_Pay
    ImeName = #54620#44397#50612'('#54620#44544')'
    Options = [dgTitles, dgIndicator, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit]
    TabOrder = 2
    TitleFont.Charset = HANGEUL_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -12
    TitleFont.Name = #44404#47548#52404
    TitleFont.Style = []
    Columns = <
      item
        Expanded = False
        FieldName = 'ACCT_CD'
        Title.Alignment = taCenter
        Title.Caption = #44228#51221
        Width = 51
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'LuAcct_cd'
        ReadOnly = False
        Title.Alignment = taCenter
        Width = 157
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'TITLE'
        Title.Alignment = taCenter
        Title.Caption = #54408#47749
        Width = 278
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'INWON'
        Title.Alignment = taCenter
        Title.Caption = #44553#50668#51221#49328#50529
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'PY_AMT'
        Title.Alignment = taCenter
        Title.Caption = #44553#50668#51221#49328#44552#50529
        Width = 192
        Visible = True
      end>
  end
  object DS_Pay: TDataSource
    DataSet = CDSetPay
    Left = 80
    Top = 137
  end
  object CDSetPay: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    CursorType = ctStatic
    AfterOpen = CDSetPayAfterOpen
    Parameters = <>
    SQL.Strings = (
      '  SELECT A.PY_DT                             PY_DT   ,'
      '         A.PY_YYMM                           PY_YYMM ,'
      '         A.ACCT_CD                           ACCT_CD ,'
      
        '         (case A.ACCT_CD WHEN '#39'1112'#39' THEN '#39'C'#39' else MAX(B.CD_YN) ' +
        'END)  CD_YN,'
      
        '         (case (SIGN(SUM(A.INWON)-1)) WHEN 1 THEN MIN(A.TITLE) +' +
        ' '#39#50808#39' + CONVERT(VARCHAR, SUM(A.INWON)-1) + '#39#44148#39
      
        '                                            else MIN(A.TITLE) EN' +
        'D) TITLE ,'
      '         SUM(A.INWON)                        INWON   ,'
      '         ISNULL(SUM(A.PY_AMT), 0)            PY_AMT  ,'
      '         ISNULL(SUM(A.AC_AMT), 0)            AC_AMT  ,'
      '         MAX(A.AC_ROW    )                   AC_ROW  ,'
      '         MAX(A.CC_ACCT   )                   CC_ACCT ,'
      '         ISNULL(SUM(A.CC_AMT), 0)            CC_AMT  ,'
      '         MAX(A.CC_ROW)                       CC_ROW  ,'
      '         MAX(A.DD_ACCT)                      DD_ACCT ,'
      '         ISNULL(SUM(A.DD_AMT), 0)            DD_AMT  ,'
      '         MAX(A.DD_ROW)                       DD_ROW  ,'
      '         MAX(A.SLPNO)                        SLPNO   ,'
      '         MAX(A.SLP_REGDTE)                   SLP_REGDTE,'
      '         MAX(A.HOSPI)                        HOSPI,'
      '         (case MAX(A.PART) WHEN '#39'1'#39' THEN '#39#51068#48152#51649#39
      
        '                                                   WHEN '#39'2'#39' THEN' +
        ' '#39#51204#44277#51649#39
      
        '                                                   WHEN '#39'3'#39' THEN' +
        ' '#39#44368#49688#51649#39
      
        '                                                   WHEN '#39'4'#39' THEN' +
        ' '#39#45800#49884#44036#39' END) PART'
      '    FROM GCSLPAYT A, GCCACCTT B'
      '   WHERE A.PY_DT  LIKE rtrim('#39#39') + '#39'%'#39
      '     AND A.HOSPI  LIKE rtrim('#39#39') + '#39'%'#39
      '     AND A.PART   LIKE rtrim('#39#39')  + '#39'%'#39
      
        '     AND ISNULL(A.SLPNO, '#39'0'#39') > (case '#39#39' WHEN '#39#39' THEN '#39'0'#39' else '#39 +
        ' '#39' END)  /* '#49324#50629#51109#51204#52404#45716' '#51204#54364#48264#54840#51080#45716#44163#47564' */'
      '     AND B.ACCT_CD  = A.ACCT_CD'
      '   GROUP BY A.PY_DT, A.PY_YYMM, A.ACCT_CD')
    Left = 60
    Top = 137
    object CDSetPayPY_DT: TStringField
      FieldName = 'PY_DT'
      Size = 8
    end
    object CDSetPayPY_YYMM: TStringField
      FieldName = 'PY_YYMM'
      Size = 6
    end
    object CDSetPayACCT_CD: TStringField
      FieldName = 'ACCT_CD'
      Size = 9
    end
    object CDSetPayCD_YN: TStringField
      FieldName = 'CD_YN'
      Size = 1
    end
    object CDSetPayTITLE: TStringField
      FieldName = 'TITLE'
      Size = 134
    end
    object CDSetPayINWON: TBCDField
      FieldName = 'INWON'
      Precision = 32
      Size = 0
    end
    object CDSetPayPY_AMT: TBCDField
      FieldName = 'PY_AMT'
      DisplayFormat = '\#,##0'
      Precision = 32
      Size = 2
    end
    object CDSetPayAC_AMT: TBCDField
      FieldName = 'AC_AMT'
      DisplayFormat = '\#,##0'
      Precision = 32
      Size = 2
    end
    object CDSetPayAC_ROW: TIntegerField
      FieldName = 'AC_ROW'
    end
    object CDSetPayCC_ACCT: TStringField
      FieldName = 'CC_ACCT'
      Size = 9
    end
    object CDSetPayCC_AMT: TBCDField
      FieldName = 'CC_AMT'
      DisplayFormat = '\#,##0'
      Precision = 32
      Size = 2
    end
    object CDSetPayCC_ROW: TIntegerField
      FieldName = 'CC_ROW'
    end
    object CDSetPayDD_ACCT: TStringField
      FieldName = 'DD_ACCT'
      Size = 9
    end
    object CDSetPayDD_AMT: TBCDField
      FieldName = 'DD_AMT'
      DisplayFormat = '\#,##0'
      Precision = 32
      Size = 2
    end
    object CDSetPayDD_ROW: TIntegerField
      FieldName = 'DD_ROW'
    end
    object CDSetPaySLPNO: TStringField
      FieldName = 'SLPNO'
      Size = 13
    end
    object CDSetPaySLP_REGDTE: TStringField
      FieldName = 'SLP_REGDTE'
      Size = 8
    end
    object CDSetPayHOSPI: TStringField
      FieldName = 'HOSPI'
      Size = 1
    end
    object CDSetPayPART: TStringField
      FieldName = 'PART'
      Size = 6
    end
    object CDSetPaycahospi: TStringField
      DisplayLabel = #49324#50629#51109
      FieldKind = fkCalculated
      FieldName = 'cahospi'
      Size = 50
      Calculated = True
    end
    object CDSetPayLuhospi: TStringField
      DisplayLabel = #49324#50629#51109
      FieldKind = fkLookup
      FieldName = 'Luhospi'
      LookupDataSet = GCCmnDMS.CDSet18
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'hospi'
      LookupCache = True
      Visible = False
      Size = 50
      Lookup = True
    end
    object CDSetPayLuCC_Acct: TStringField
      DisplayLabel = #44228#51221#47749
      FieldKind = fkLookup
      FieldName = 'LuCC_Acct'
      LookupDataSet = GC1520S.CDSetAC
      LookupKeyFields = 'ACCT_CD'
      LookupResultField = 'ACCT_NM'
      KeyFields = 'cc_acct'
      LookupCache = True
      Size = 30
      Lookup = True
    end
    object CDSetPayLuAcct_cd: TStringField
      DisplayLabel = #44228#51221#44284#47785#47749
      FieldKind = fkLookup
      FieldName = 'LuAcct_cd'
      LookupDataSet = GC1520S.CDSetAC
      LookupKeyFields = 'ACCT_CD'
      LookupResultField = 'ACCT_NM'
      KeyFields = 'acct_cd'
      LookupCache = True
      ReadOnly = True
      Size = 30
      Lookup = True
    end
    object CDSetPayLuDD_Acct: TStringField
      DisplayLabel = #44228#51221#47749
      FieldKind = fkLookup
      FieldName = 'LuDD_Acct'
      LookupDataSet = GC1520S.CDSetAC
      LookupKeyFields = 'ACCT_CD'
      LookupResultField = 'ACCT_NM'
      KeyFields = 'dd_acct'
      LookupCache = True
      Size = 30
      Lookup = True
    end
  end
end
