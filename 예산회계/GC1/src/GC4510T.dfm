object GC4510S: TGC4510S
  Left = 74
  Top = 99
  BorderStyle = bsSingle
  Caption = 'GC4510S  '#49464#44552#44228#49328#49436#54633#44228#54364' '#46356#49828#53011' '#51228#52636#50857
  ClientHeight = 604
  ClientWidth = 1000
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = #44404#47548#52404
  Font.Style = []
  FormStyle = fsMDIChild
  OldCreateOrder = False
  Position = poScreenCenter
  Visible = True
  OnClose = FormClose
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 12
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 1000
    Height = 563
    Align = alClient
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = #44404#47548#52404
    Font.Style = []
    ParentFont = False
    TabOrder = 0
    object mm_Report: TRichEdit
      Left = 1
      Top = 1
      Width = 998
      Height = 561
      Align = alClient
      ImeName = #54620#44397#50612'('#54620#44544')'
      Lines.Strings = (
        '')
      PlainText = True
      ReadOnly = True
      ScrollBars = ssBoth
      TabOrder = 0
      WordWrap = False
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 563
    Width = 1000
    Height = 41
    Align = alBottom
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = #44404#47548#52404
    Font.Style = []
    ParentFont = False
    TabOrder = 1
    object lblCount: TLabel
      Left = 338
      Top = 12
      Width = 56
      Height = 12
      Caption = 'lblCount'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object BB_Printing: TBitBtn
      Left = 756
      Top = 7
      Width = 133
      Height = 28
      Hint = #54633#44228#54364' '#51088#47308' '#54868#51068#51200#51109
      Caption = ' '#54868#51068#51200#51109
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      Visible = False
      OnClick = BB_PrintingClick
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000130B0000130B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333330070
        7700333333337777777733333333008088003333333377F73377333333330088
        88003333333377FFFF7733333333000000003FFFFFFF77777777000000000000
        000077777777777777770FFFFFFF0FFFFFF07F3333337F3333370FFFFFFF0FFF
        FFF07F3FF3FF7FFFFFF70F00F0080CCC9CC07F773773777777770FFFFFFFF039
        99337F3FFFF3F7F777F30F0000F0F09999937F7777373777777F0FFFFFFFF999
        99997F3FF3FFF77777770F00F000003999337F773777773777F30FFFF0FF0339
        99337F3FF7F3733777F30F08F0F0337999337F7737F73F7777330FFFF0039999
        93337FFFF7737777733300000033333333337777773333333333}
      NumGlyphs = 2
      Style = bsNew
    end
    object BB_PrintSetUp: TBitBtn
      Left = 6
      Top = 7
      Width = 133
      Height = 28
      Hint = #54633#44228#54364' '#51088#47308' '#52636#47141
      Caption = ' '#52636'  '#47141
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      ParentShowHint = False
      ShowHint = False
      TabOrder = 1
      OnClick = BB_PrintSetUpClick
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000130B0000130B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00300000000000
        00033FFFFFFFFFFFFFFF0888888888888880777777777777777F088888888888
        8880777777777777777F0000000000000000FFFFFFFFFFFFFFFF0F8F8F8F8F8F
        8F80777777777777777F08F8F8F8F8F8F9F0777777777777777F0F8F8F8F8F8F
        8F807777777777777F7F0000000000000000777777777777777F3330FFFFFFFF
        03333337F3FFFF3F7F333330F0000F0F03333337F77773737F333330FFFFFFFF
        03333337F3FF3FFF7F333330F00F000003333337F773777773333330FFFF0FF0
        33333337F3FF7F3733333330F08F0F0333333337F7737F7333333330FFFF0033
        33333337FFFF7733333333300000033333333337777773333333}
      NumGlyphs = 2
      Style = bsNew
    end
    object BitBtnEnd: TBitBtn
      Left = 890
      Top = 7
      Width = 103
      Height = 28
      Hint = #51089#50629#51012' '#51333#47308#54633#45768#45796'.'
      Caption = #51333#47308'(&X)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 2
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
  end
  object PD_Print: TPrintDialog
    Copies = 1
    Options = [poPageNums]
    PrintRange = prPageNums
    Left = 44
    Top = 16
  end
  object SD_FormSave: TSaveDialog
    DefaultExt = 'txt'
    Filter = 'Text Files(*.txt)|*.txt|All Files(*.*)|*.*'
    InitialDir = 'C:\'
    Options = [ofReadOnly, ofOverwritePrompt, ofHideReadOnly, ofPathMustExist, ofFileMustExist, ofCreatePrompt]
    Title = #53581#49828#53944#54028#51068#47196' '#51200#51109
    Left = 17
    Top = 16
  end
  object CDSetSUM: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    Parameters = <>
    SQL.Strings = (
      ' select  /*+ rule */'
      '        MAX(a.TITLE)                         TITLE,'
      '        SUM(a.OUT_COUNT)                     OUT_COUNT,'
      '        SUM(a.OUT_VENDOR_CNT)                OUT_VENDOR_CNT,'
      '        SUM(a.OUT_SUP_MONY)                  OUT_SUP_MONY,'
      '        SUM(a.OUT_TAX)                       OUT_TAX,'
      '        SUM(a.IN_COUNT)                      IN_COUNT,'
      '        SUM(a.IN_VENDOR_CNT)                 IN_VENDOR_CNT,'
      '        SUM(a.IN_SUP_MONY)                   IN_SUP_MONY,'
      '        SUM(a.IN_TAX)                        IN_TAX'
      '   from'
      '        ('
      '           select 1                          TITLE,'
      '                 COUNT(*)                    OUT_COUNT,'
      '                 COUNT(distinct VENDOR_CD)   OUT_VENDOR_CNT,'
      '                 SUM(SUP_MONY)               OUT_SUP_MONY,'
      '                 SUM(TAX)                    OUT_TAX,'
      '                 0                           IN_COUNT,'
      '                 0                           IN_VENDOR_CNT,'
      '                 0                           IN_SUP_MONY,'
      '                 0                           IN_TAX'
      '            from GCTAXBLT'
      '            where HOSPI      = '#39'1'#39
      '              and FIS_YR     = '#39'2004'#39
      '              and QUARTER    = '#39'2'#39
      '             and BUY_YN     = '#39'1'#39
      '             and MTR_CLS_CD IS NOT NULL'
      '             and BOOK_NO    > 0'
      '             and SEQNO      > 0'
      '             and MTR_CLS_CD < '#39'4'#39
      '        UNION'
      '           select 1                          TITLE,'
      '                  0                          OUT_COUNT,'
      '                  0                          OUT_VENDOR_CNT,'
      '                  0                          OUT_SUP_MONY,'
      '                  0                          OUT_TAX,'
      '                  COUNT(*)                   IN_COUNT,'
      '                  COUNT(distinct VENDOR_CD)  IN_VENDOR_CNT,'
      '                  SUM(SUP_MONY)              IN_SUP_MONY,'
      '                  SUM(TAX)                   IN_TAX'
      '             from GCTAXBLT'
      '            where HOSPI      = '#39'1'#39
      '              and FIS_YR     = '#39'2004'#39
      '              and QUARTER    = '#39'2'#39
      '              and BUY_YN     = '#39'2'#39
      '              and MTR_CLS_CD IS NOT NULL'
      '              and MTR_CLS_CD < '#39'4'#39
      '              and BOOK_NO    > 0'
      '              and SEQNO      > 0'
      '        UNION'
      '           select 2                          TITLE,'
      '                  COUNT(*)                   OUT_COUNT,'
      '                  COUNT(distinct VENDOR_CD)  OUT_VENDOR_CNT,'
      '                  SUM(SUP_MONY)              OUT_SUP_MONY,'
      '                  SUM(TAX)                   OUT_TAX,'
      '                  0                          IN_COUNT,'
      '                  0                          IN_VENDOR_CNT,'
      '                  0                          IN_SUP_MONY,'
      '                  0                          IN_TAX'
      '             from GCTAXBLT'
      '            where HOSPI      = '#39'1'#39
      '              and FIS_YR     = '#39'2004'#39
      '              and QUARTER    = '#39'2'#39
      '              and BUY_YN      = '#39'1'#39
      '              and MTR_CLS_CD IS NOT NULL'
      '              and MTR_CLS_CD  = '#39'7'#39
      '              and BOOK_NO     > 0'
      '              and SEQNO       > 0'
      '        UNION'
      '           select 2                          TITLE,'
      '                  0                          OUT_COUNT,'
      '                  0                          OUT_VENDOR_CNT,'
      '                  0                          OUT_SUP_MONY,'
      '                  0                          OUT_TAX,'
      '                  COUNT(*)                   IN_COUNT,'
      '                  COUNT(distinct VENDOR_CD)  IN_VENDOR_CNT,'
      '                  SUM(SUP_MONY)              IN_SUP_MONY,'
      '                  SUM(TAX)                   IN_TAX'
      '             from GCTAXBLT'
      '            where HOSPI      = '#39'1'#39
      '              and FIS_YR     = '#39'2004'#39
      '              and QUARTER    = '#39'2'#39
      '              and BUY_YN     = '#39'2'#39
      '              and MTR_CLS_CD IS NOT NULL'
      '              and MTR_CLS_CD = '#39'7'#39
      '              and BOOK_NO    > 0'
      '              and SEQNO      > 0'
      '        ) a'
      '   GROUP BY a.TITLE')
    Left = 16
    Top = 168
    object CDSetSUMTITLE: TIntegerField
      FieldName = 'TITLE'
    end
    object CDSetSUMOUT_COUNT: TIntegerField
      FieldName = 'OUT_COUNT'
    end
    object CDSetSUMOUT_VENDOR_CNT: TIntegerField
      FieldName = 'OUT_VENDOR_CNT'
    end
    object CDSetSUMOUT_SUP_MONY: TBCDField
      FieldName = 'OUT_SUP_MONY'
      Precision = 32
      Size = 2
    end
    object CDSetSUMOUT_TAX: TBCDField
      FieldName = 'OUT_TAX'
      Precision = 32
      Size = 2
    end
    object CDSetSUMIN_COUNT: TIntegerField
      FieldName = 'IN_COUNT'
    end
    object CDSetSUMIN_VENDOR_CNT: TIntegerField
      FieldName = 'IN_VENDOR_CNT'
    end
    object CDSetSUMIN_SUP_MONY: TBCDField
      FieldName = 'IN_SUP_MONY'
      Precision = 32
      Size = 2
    end
    object CDSetSUMIN_TAX: TBCDField
      FieldName = 'IN_TAX'
      Precision = 32
      Size = 2
    end
  end
  object CDSet1: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    CursorType = ctStatic
    OnCalcFields = CDSet1CalcFields
    Parameters = <>
    SQL.Strings = (
      
        ' SELECT (CASE A.BUY_YN WHEN '#39'1'#39' THEN '#39#47588#52636#39' WHEN '#39'2'#39' THEN '#39#47588#51077#39' ELS' +
        'E NULL END)     BUY_YN,'
      '        A.VENDOR_CD                       VENDOR_CD,'
      '        B.VENDOR_NM                       VENDOR_NM,'
      '        COUNT(*)                          COUNTS,'
      
        '        MAX(14 - LEN(CONVERT(VARCHAR, A.SUP_MONY)))     SPACE_CN' +
        'T,'
      '        ISNULL(SUM(A.SUP_MONY),0)         SUP_MONY,'
      '        B.PRESI                           PRESI,'
      '        ISNULL(SUM(A.TAX),0)              TAX,'
      '        ISNULL(SUM(A.MONY),0)             MONY,'
      '        B.BIZ_CLS                         BIZ_CLS,'
      '        B.BIZ_TYPE                        BIZ_TYPE'
      '   FROM GCTAXBLT A,'
      '       ('
      
        '          SELECT VENDOR_CD, VENDOR_NM, BIZSNO, ACCNO, PRESI, PHO' +
        'NE1, BIZ_TYPE, BIZ_CLS'
      '            FROM GEVNDIFT'
      '           WHERE ISNULL(VALID, '#39'Y'#39') != '#39'N'#39
      '       ) B'
      '  WHERE A.HOSPI      = '#39'1'#39
      '    AND A.FIS_YR     = '#39'2'#39
      '    AND A.QUARTER    = '#39'3'#39
      '    AND A.VENDOR_CD *= B.BIZSNO'
      '    AND A.BOOK_NO > 0'
      '    AND A.SEQNO > 0'
      
        '  GROUP BY A.BUY_YN, A.VENDOR_CD, B.VENDOR_NM, B.PRESI, B.BIZ_CL' +
        'S, B.BIZ_TYPE')
    Left = 16
    Top = 137
    object CDSet1CaRowNo: TIntegerField
      DisplayLabel = #48264#54840
      DisplayWidth = 4
      FieldKind = fkCalculated
      FieldName = 'CaRowNo'
      Calculated = True
    end
    object CDSet1BUY_YN: TStringField
      FieldName = 'BUY_YN'
      Size = 4
    end
    object CDSet1VENDOR_CD: TStringField
      FieldName = 'VENDOR_CD'
      EditMask = '999-99-99999;0;_'
      Size = 10
    end
    object CDSet1VENDOR_NM: TStringField
      FieldName = 'VENDOR_NM'
      Size = 40
    end
    object CDSet1COUNTS: TIntegerField
      FieldName = 'COUNTS'
      DisplayFormat = '#,##0'
    end
    object CDSet1SPACE_CNT: TIntegerField
      FieldName = 'SPACE_CNT'
      DisplayFormat = '#,##0'
    end
    object CDSet1SUP_MONY: TBCDField
      FieldName = 'SUP_MONY'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 2
    end
    object CDSet1PRESI: TStringField
      FieldName = 'PRESI'
    end
    object CDSet1TAX: TBCDField
      FieldName = 'TAX'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 2
    end
    object CDSet1MONY: TBCDField
      FieldName = 'MONY'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 2
    end
    object CDSet1BIZ_CLS: TStringField
      FieldName = 'BIZ_CLS'
      Size = 40
    end
    object CDSet1BIZ_TYPE: TStringField
      FieldName = 'BIZ_TYPE'
      Size = 40
    end
  end
end
