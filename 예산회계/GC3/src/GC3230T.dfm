object GC3230S: TGC3230S
  Left = 69
  Top = 106
  BorderIcons = [biSystemMenu, biMaximize]
  BorderStyle = bsNone
  Caption = 'GC3230S '#51088#44552#51648#52636#50696#51221#44288#47532
  ClientHeight = 471
  ClientWidth = 949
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
  OnCreate = FormCreate
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object StatusBar1: TStatusBar
    Left = 0
    Top = 446
    Width = 949
    Height = 25
    Panels = <>
  end
  object Panel2: TPanel
    Left = 0
    Top = 0
    Width = 949
    Height = 57
    Align = alTop
    TabOrder = 1
    object Label7: TLabel
      Left = 175
      Top = 20
      Width = 7
      Height = 13
      Caption = '~'
    end
    object Label1: TLabel
      Left = 16
      Top = 21
      Width = 56
      Height = 13
      Caption = #51312#54924#44592#44036
    end
    object Label3: TLabel
      Left = 319
      Top = 32
      Width = 56
      Height = 13
      Caption = #45812' '#45817' '#44228
    end
    object Label2: TLabel
      Left = 319
      Top = 10
      Width = 56
      Height = 13
      Caption = #45812#45817#48512#49436
    end
    object dtp_from: TDateTimePicker
      Left = 77
      Top = 17
      Width = 97
      Height = 21
      Date = 36167.640343518520000000
      Time = 36167.640343518520000000
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 0
      OnChange = dtp_toChange
    end
    object dtp_to: TDateTimePicker
      Left = 186
      Top = 17
      Width = 97
      Height = 21
      Date = 36167.640343518520000000
      Time = 36167.640343518520000000
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 1
      OnChange = dtp_toChange
    end
    object ed_dept1: TEdit
      Left = 379
      Top = 6
      Width = 74
      Height = 21
      CharCase = ecUpperCase
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 2
      OnChange = ed_dept1Change
    end
    object ed_part1: TEdit
      Left = 379
      Top = 28
      Width = 74
      Height = 21
      CharCase = ecUpperCase
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 3
      OnChange = ed_part1Change
    end
    object bbt_select: TBitBtn
      Left = 855
      Top = 21
      Width = 85
      Height = 30
      Hint = #51312#44148#50640' '#47582#45716' '#51088#47308#47484' '#51312#54924#54616#44256' '#50630#51004#47732' '#49888#44508#46321#47197#54624#49688' '#51080#49845#45768#45796'.'
      Caption = #51312#54924'(&F)'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 4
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
    object dblcombx_dept1: TDBLookupComboBox
      Left = 453
      Top = 6
      Width = 145
      Height = 21
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'DEPT_CD'
      ListField = 'DEPT_NM'
      ListSource = GCCmnDMS.DSCU
      TabOrder = 5
      OnClick = dblcombx_dept1Click
    end
    object dblcombx_part1: TDBLookupComboBox
      Left = 453
      Top = 28
      Width = 145
      Height = 21
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'DEPT_CD'
      ListField = 'DEPT_NM'
      ListSource = GCCmnDMS.DSCU
      TabOrder = 6
      OnClick = dblcombx_part1Click
    end
  end
  object pn_data2: TPanel
    Left = 0
    Top = 57
    Width = 301
    Height = 344
    Align = alLeft
    TabOrder = 2
    object Label4: TLabel
      Left = 6
      Top = 22
      Width = 70
      Height = 13
      Caption = #51648#52636#50696#51221#51068
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label8: TLabel
      Left = 34
      Top = 101
      Width = 42
      Height = 13
      Caption = #45812#45817#44228
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label5: TLabel
      Left = 20
      Top = 127
      Width = 56
      Height = 13
      Caption = #44228#51221#44284#47785
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label10: TLabel
      Left = 20
      Top = 155
      Width = 56
      Height = 13
      Caption = #51088#44552#51333#47448
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label11: TLabel
      Left = 48
      Top = 182
      Width = 28
      Height = 13
      Caption = #44552#50529
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label12: TLabel
      Left = 48
      Top = 209
      Width = 28
      Height = 13
      Caption = #51201#50836
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label9: TLabel
      Left = 20
      Top = 46
      Width = 56
      Height = 13
      Caption = #44288#47532#48264#54840
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label6: TLabel
      Left = 20
      Top = 74
      Width = 56
      Height = 13
      Caption = #45812#45817#48512#49436
    end
    object ed_mgtno: TEdit
      Left = 77
      Top = 43
      Width = 57
      Height = 21
      TabStop = False
      Color = clSilver
      ImeName = #54620#44397#50612'('#54620#44544')'
      ReadOnly = True
      TabOrder = 0
    end
    object dtp_schdte: TDateTimePicker
      Left = 77
      Top = 17
      Width = 97
      Height = 21
      Date = 36167.640343518520000000
      Time = 36167.640343518520000000
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 1
      OnKeyPress = EnterKeyPress
    end
    object ed_dept2: TEdit
      Left = 77
      Top = 70
      Width = 74
      Height = 21
      CharCase = ecUpperCase
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 2
      OnChange = ed_dept2Change
      OnKeyPress = EnterKeyPress
    end
    object ed_part2: TEdit
      Left = 77
      Top = 96
      Width = 74
      Height = 21
      CharCase = ecUpperCase
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 3
      OnChange = ed_part2Change
      OnKeyPress = EnterKeyPress
    end
    object ed_acct: TEdit
      Left = 77
      Top = 124
      Width = 74
      Height = 21
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 4
      OnChange = ed_acctChange
      OnKeyPress = EnterKeyPress
    end
    object ed_schmony: TEdit
      Left = 77
      Top = 178
      Width = 160
      Height = 21
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 6
      OnExit = ed_schmonyExit
      OnKeyPress = EnterKeyPress
    end
    object me_comments: TMemo
      Left = 77
      Top = 207
      Width = 216
      Height = 132
      ImeMode = imSHanguel
      ImeName = #54620#44397#50612'('#54620#44544')'
      Lines.Strings = (
        '')
      ScrollBars = ssVertical
      TabOrder = 7
      OnKeyPress = EnterKeyPress
    end
    object dblcombx_dept2: TDBLookupComboBox
      Left = 152
      Top = 70
      Width = 145
      Height = 21
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'DEPT_CD'
      ListField = 'DEPT_NM'
      ListSource = GCCmnDMS.DSCU
      TabOrder = 8
      OnClick = dblcombx_dept2Click
    end
    object dblcombx_part2: TDBLookupComboBox
      Left = 152
      Top = 96
      Width = 145
      Height = 21
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'DEPT_CD'
      ListField = 'DEPT_NM'
      ListSource = GCCmnDMS.DSCU
      TabOrder = 9
      OnClick = dblcombx_part2Click
    end
    object dblcombx_funds_knd_cd: TDBLookupComboBox
      Left = 77
      Top = 151
      Width = 145
      Height = 21
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'CCD'
      ListField = 'CODNAME'
      ListSource = GCCmnDMS.DS01
      TabOrder = 5
      OnKeyPress = EnterKeyPress
    end
    object dblcombx_acct: TDBLookupComboBox
      Left = 152
      Top = 124
      Width = 145
      Height = 21
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'ACCT_CD'
      ListField = 'ACCT_NM'
      ListSource = DataSource1
      TabOrder = 10
      OnClick = dblcombx_acctClick
    end
  end
  object sgd_data: TStringGrid
    Left = 301
    Top = 57
    Width = 648
    Height = 344
    TabStop = False
    Align = alClient
    ColCount = 8
    DefaultRowHeight = 18
    FixedCols = 0
    RowCount = 2
    Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRowSelect]
    TabOrder = 3
    OnClick = sgd_dataClick
    OnDrawCell = sgd_dataDrawCell
    ColWidths = (
      77
      66
      93
      112
      113
      69
      76
      82)
  end
  object Panel1: TPanel
    Left = 0
    Top = 401
    Width = 949
    Height = 45
    Align = alBottom
    TabOrder = 4
    object BitBtnEnd1: TBitBtn
      Left = 854
      Top = 9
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
      OnClick = BitBtnEnd1Click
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
    object bbt_New: TBitBtn
      Left = 596
      Top = 9
      Width = 85
      Height = 30
      Cursor = crHandPoint
      Hint = #49888#44508#46321#47197#51012' '#54633#45768#45796'.'
      Caption = 'Clear(&N)'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 1
      OnClick = bbt_newClick
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000120B0000120B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00330000000000
        033333777777777773333330777777703333333773F333773333333330888033
        33333FFFF7FFF7FFFFFF0000000000000003777777777777777F0FFFFFFFFFF9
        FF037F3333333337337F0F78888888887F037F33FFFFFFFFF37F0F7000000000
        8F037F3777777777F37F0F70AAAAAAA08F037F37F3333337F37F0F70ADDDDDA0
        8F037F37F3333337F37F0F70A99A99A08F037F37F3333337F37F0F70A99A99A0
        8F037F37F3333337F37F0F70AAAAAAA08F037F37FFFFFFF7F37F0F7000000000
        8F037F3777777777337F0F77777777777F037F3333333333337F0FFFFFFFFFFF
        FF037FFFFFFFFFFFFF7F00000000000000037777777777777773}
      NumGlyphs = 2
    end
    object bbt_save: TBitBtn
      Left = 682
      Top = 9
      Width = 85
      Height = 30
      Cursor = crHandPoint
      Hint = #49888#44508'/'#49688#51221#54620' '#45236#50857#51012' '#51200#51109#54633#45768#45796'.'
      Caption = #51200#51109'(&S)'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 2
      OnClick = bbt_saveClick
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
    object bbt_Delete: TBitBtn
      Left = 768
      Top = 9
      Width = 85
      Height = 30
      Cursor = crHandPoint
      Hint = #51312#54924#46108' '#45236#50669#51012' '#49325#51228#54633#45768#45796'.'
      Caption = #49325#51228'(&D)'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 3
      OnClick = bbt_DeleteClick
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000130B0000130B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
        3333333333333333FF3333333333333003333333333333377F33333333333307
        733333FFF333337773333C003333307733333777FF333777FFFFC0CC03330770
        000077777FF377777777C033C03077FFFFF077FF77F777FFFFF7CC00000F7777
        777077777777777777773CCCCC00000000003777777777777777333330030FFF
        FFF03333F77F7F3FF3F7333C0C030F00F0F03337777F7F77373733C03C030FFF
        FFF03377F77F7F3F333733C03C030F0FFFF03377F7737F733FF733C000330FFF
        0000337777F37F3F7777333CCC330F0F0FF0333777337F737F37333333330FFF
        0F03333333337FFF7F7333333333000000333333333377777733}
      NumGlyphs = 2
    end
  end
  object CDSetAC: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    Parameters = <>
    SQL.Strings = (
      'SELECT * '
      '  FROM GCCACCTT'
      'WHERE IN_ACCT_YN = '#39'Y'#39
      'ORDER BY ACCT_NM')
    Left = 272
    Top = 185
  end
  object DataSource1: TDataSource
    DataSet = CDSetAC
    Left = 296
    Top = 185
  end
  object CDSet1: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    Parameters = <>
    SQL.Strings = (
      ' SELECT A.OG_SCHDTE                 OG_SCHDTE,'
      '        A.MGTNO                     MGTNO,'
      '        A.COST_UNT                  COST_UNT,'
      '        A.ACCT_CD                   ACCT_CD,'
      '        C.ACCT_NM                   ACCT_NM,'
      '        A.FUNDS_KND_CD              FUNDS_KND_CD,'
      '        B.CODNAME                   FUNDS_KND_NM,'
      
        '        (CASE A.UPDT_DTE WHEN NULL THEN A.REGDTE ELSE A.UPDT_DTE' +
        ' END) LAST_DTE,'
      '        D.NM                        LAST_USR,'
      '        ISNULL(A.OG_SCHD_MONY,0)    OG_SCHD_MONY,'
      '        A.CHRG_PART                 CHRG_PART,'
      '        A.COMMENTS                  COMMENTS,'
      '        A.OG_YN                     OG_YN'
      '   FROM GCMNPPMT A, CCCODEST B, GCCACCTT C, CCUSERMT D'
      '  WHERE B.CCD       = A.FUNDS_KND_CD'
      '    AND B.CODEGUBN  = '#39'106'#39
      '    AND C.ACCT_CD   = A.ACCT_CD'
      
        '    AND D.WKPERS    =* (CASE A.UPDT_DTE WHEN NULL THEN A.REG_USR' +
        ' ELSE A.UPDTPS END)'
      '    AND A.OG_SCHDTE BETWEEN '#39'0'#39' AND '#39'9'#39
      '    AND A.COST_UNT  LIKE '#39'%'#39
      '    AND A.CHRG_PART LIKE  '#39'%'#39
      '  ORDER BY A.OG_SCHDTE, MGTNO')
    Left = 272
    Top = 65
  end
end
