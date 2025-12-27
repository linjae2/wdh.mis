object GC1220S3: TGC1220S3
  Left = 42
  Top = 153
  Width = 1032
  Height = 509
  Caption = 'GC1220S3 '#47932#44148#48708#51648#52636#45236#50669'('#48708#52824#50857')'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Scaled = False
  PixelsPerInch = 96
  TextHeight = 13
  object QuickRep1: TQuickRep
    Left = 11
    Top = 1
    Width = 1338
    Height = 945
    Frame.Color = clBlack
    Frame.DrawTop = False
    Frame.DrawBottom = False
    Frame.DrawLeft = False
    Frame.DrawRight = False
    BeforePrint = QuickRep1BeforePrint
    DataSet = CDSet2
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Arial'
    Font.Style = []
    Functions.Strings = (
      'PAGENUMBER'
      'COLUMNNUMBER'
      'REPORTTITLE')
    Functions.DATA = (
      '0'
      '0'
      #39#39)
    Options = [FirstPageHeader, LastPageFooter]
    Page.Columns = 1
    Page.Orientation = poLandscape
    Page.PaperSize = B4
    Page.Values = (
      0.000000000000000000
      2500.000000000000000000
      100.000000000000000000
      3540.000000000000000000
      30.000000000000000000
      30.000000000000000000
      0.000000000000000000)
    PrinterSettings.Copies = 1
    PrinterSettings.OutputBin = Auto
    PrinterSettings.Duplex = False
    PrinterSettings.FirstPage = 0
    PrinterSettings.LastPage = 0
    PrinterSettings.ExtendedDuplex = 0
    PrinterSettings.UseStandardprinter = False
    PrinterSettings.UseCustomBinCode = False
    PrinterSettings.CustomBinCode = 0
    PrinterSettings.UseCustomPaperCode = False
    PrinterSettings.CustomPaperCode = 0
    PrinterSettings.PrintMetaFile = False
    PrintIfEmpty = True
    ReportTitle = #47932' '#44148' '#48708'  '#51648' '#44553' '#45236' '#50669'('#48708#52824#50857')'
    SnapToGrid = True
    Units = MM
    Zoom = 100
    PrevFormStyle = fsNormal
    PreviewInitialState = wsNormal
    object PageFooterBand1: TQRBand
      Left = 11
      Top = 228
      Width = 1315
      Height = 35
      Frame.Color = clBlack
      Frame.DrawTop = True
      Frame.DrawBottom = False
      Frame.DrawLeft = False
      Frame.DrawRight = False
      AfterPrint = PageFooterBand1AfterPrint
      AlignToBottom = False
      BeforePrint = PageFooterBand1BeforePrint
      Color = clWhite
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ForceNewColumn = False
      ForceNewPage = False
      ParentFont = False
      Size.Values = (
        92.604166666666670000
        3479.270833333334000000)
      BandType = rbPageFooter
      object PAGE: TQRLabel
        Left = 364
        Top = 3
        Width = 25
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          963.083333333333300000
          7.937500000000000000
          66.145833333333330000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = 'PAGE'
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 9
      end
      object QRL_PayMony: TQRExpr
        Left = 938
        Top = 4
        Width = 125
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          2481.791666666667000000
          10.583333333333330000
          330.729166666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        Color = cl3DLight
        Master = QuickRep1
        ParentFont = False
        ResetAfterPrint = True
        Transparent = False
        WordWrap = True
        Expression = 'SUM(CDSet2.MONY)'
        Mask = '\#,##0'
        FontSize = 9
      end
      object QRL_Mony: TQRExpr
        Left = 696
        Top = 4
        Width = 125
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          1841.500000000000000000
          10.583333333333330000
          330.729166666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        Color = cl3DLight
        Master = QuickRep1
        ParentFont = False
        ResetAfterPrint = True
        Transparent = False
        WordWrap = True
        Expression = 'SUM(CDSet2.D_MONY)'
        Mask = '\#,##0'
        FontSize = 9
      end
      object QRL_DelayMony: TQRExpr
        Left = 827
        Top = 4
        Width = 104
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          2188.104166666667000000
          10.583333333333330000
          275.166666666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        Color = cl3DLight
        Master = QuickRep1
        ParentFont = False
        ResetAfterPrint = True
        Transparent = False
        WordWrap = True
        Expression = 'SUM(CDSet2.DELAY_MONY)'
        Mask = '\#,##0'
        FontSize = 9
      end
      object qrl_PageTot: TQRLabel
        Left = 591
        Top = 20
        Width = 99
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          1563.687500000000000000
          52.916666666666670000
          261.937500000000000000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #54168#51060#51648' '#45572#44228
        Color = cl3DLight
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 9
      end
      object qrExp3: TQRExpr
        Left = 938
        Top = 20
        Width = 125
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          2481.791666666667000000
          52.916666666666670000
          330.729166666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        Color = cl3DLight
        ParentFont = False
        ResetAfterPrint = False
        Transparent = False
        WordWrap = True
        Expression = 'SUM(CDSet2.MONY)'
        Mask = '\#,##0'
        FontSize = 9
      end
      object qrExp1: TQRExpr
        Left = 696
        Top = 20
        Width = 125
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          1841.500000000000000000
          52.916666666666670000
          330.729166666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        Color = cl3DLight
        ParentFont = False
        ResetAfterPrint = False
        Transparent = False
        WordWrap = True
        Expression = 'SUM(CDSet2.D_MONY)'
        Mask = '\#,##0'
        FontSize = 9
      end
      object qrExp2: TQRExpr
        Left = 827
        Top = 20
        Width = 104
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          2188.104166666667000000
          52.916666666666670000
          275.166666666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        Color = cl3DLight
        ParentFont = False
        ResetAfterPrint = False
        Transparent = False
        WordWrap = True
        Expression = 'SUM(CDSet2.DELAY_MONY)'
        Mask = '\#,##0'
        FontSize = 9
      end
      object QRLabel17: TQRLabel
        Left = 591
        Top = 4
        Width = 99
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          1563.687500000000000000
          10.583333333333330000
          261.937500000000000000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #54168#51060#51648' '#54633#44228
        Color = cl3DLight
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 9
      end
      object QRLabel45: TQRLabel
        Left = 0
        Top = 2
        Width = 71
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          0.000000000000000000
          5.291666666666667000
          187.854166666666700000)
        Alignment = taLeftJustify
        AlignToBand = True
        AutoSize = True
        AutoStretch = False
        Caption = '<GC1220S3>'
        Color = clWhite
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
    end
    object PageHeaderBand1: TQRBand
      Left = 11
      Top = 38
      Width = 1315
      Height = 76
      Frame.Color = clBlack
      Frame.DrawTop = False
      Frame.DrawBottom = False
      Frame.DrawLeft = False
      Frame.DrawRight = False
      AlignToBottom = False
      Color = clWhite
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ForceNewColumn = False
      ForceNewPage = False
      ParentFont = False
      Size.Values = (
        201.083333333333300000
        3479.270833333334000000)
      BandType = rbPageHeader
      object QRLabel6: TQRLabel
        Left = 473
        Top = 4
        Width = 368
        Height = 25
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          66.145833333333330000
          1251.479166666667000000
          10.583333333333330000
          973.666666666666700000)
        Alignment = taCenter
        AlignToBand = True
        AutoSize = True
        AutoStretch = False
        Caption = #47932' '#44148' '#48708'  '#51648' '#44553' '#45236' '#50669'('#48708#52824#50857')'
        Color = clWhite
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -24
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 18
      end
      object qrl_OgDte: TQRLabel
        Left = 14
        Top = 59
        Width = 61
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          37.041666666666670000
          156.104166666666700000
          161.395833333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #51648#52636#51068#51088
        Color = clWhite
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRLabel10: TQRLabel
        Left = 1079
        Top = 59
        Width = 55
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          2854.854166666667000000
          156.104166666666700000
          145.520833333333300000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #52636#47141#51068#49884':'
        Color = clWhite
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 9
      end
      object QRSysData1: TQRSysData
        Left = 1137
        Top = 59
        Width = 67
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          3008.312500000000000000
          156.104166666666700000
          177.270833333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        Color = clWhite
        Data = qrsDateTime
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        Transparent = False
        FontSize = 9
      end
    end
    object SummaryBand1: TQRBand
      Left = 11
      Top = 165
      Width = 1315
      Height = 21
      Frame.Color = clBlack
      Frame.DrawTop = True
      Frame.DrawBottom = True
      Frame.DrawLeft = False
      Frame.DrawRight = False
      AlignToBottom = False
      Color = clWhite
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ForceNewColumn = False
      ForceNewPage = False
      ParentFont = False
      Size.Values = (
        55.562500000000000000
        3479.270833333334000000)
      BandType = rbGroupFooter
      object QRExpr1: TQRExpr
        Left = 938
        Top = 3
        Width = 125
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          2481.791666666667000000
          7.937500000000000000
          330.729166666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        Color = cl3DLight
        ParentFont = False
        ResetAfterPrint = True
        Transparent = False
        WordWrap = True
        Expression = 'SUM(CDSet2.MONY)'
        Mask = '\#,##0'
        FontSize = 9
      end
      object QRLabel11: TQRLabel
        Left = 591
        Top = 3
        Width = 99
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          1563.687500000000000000
          7.937500000000000000
          261.937500000000000000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #49345#54840#48324' '#49548#44228
        Color = cl3DLight
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 9
      end
      object QRExpr2: TQRExpr
        Left = 696
        Top = 3
        Width = 125
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          1841.500000000000000000
          7.937500000000000000
          330.729166666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        Color = cl3DLight
        ParentFont = False
        ResetAfterPrint = True
        Transparent = False
        WordWrap = True
        Expression = 'SUM(CDSet2.D_MONY)'
        Mask = '\#,##0'
        FontSize = 9
      end
      object QRExpr3: TQRExpr
        Left = 827
        Top = 3
        Width = 104
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          2188.104166666667000000
          7.937500000000000000
          275.166666666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        Color = cl3DLight
        ParentFont = False
        ResetAfterPrint = True
        Transparent = False
        WordWrap = True
        Expression = 'SUM(CDSet2.DELAY_MONY)'
        Mask = '\#,##0'
        FontSize = 9
      end
    end
    object DetailBand1: TQRBand
      Left = 11
      Top = 146
      Width = 1315
      Height = 19
      Frame.Color = clBlack
      Frame.DrawTop = False
      Frame.DrawBottom = False
      Frame.DrawLeft = False
      Frame.DrawRight = False
      AlignToBottom = False
      Color = clWhite
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ForceNewColumn = False
      ForceNewPage = False
      ParentFont = False
      Size.Values = (
        50.270833333333330000
        3479.270833333334000000)
      BandType = rbDetail
      object QRDBText4: TQRDBText
        Left = 606
        Top = 4
        Width = 78
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          1603.375000000000000000
          10.583333333333330000
          206.375000000000000000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet2
        DataField = 'FIS_DTE'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 9
      end
      object QRDBText1: TQRDBText
        Left = 109
        Top = 3
        Width = 92
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          288.395833333333300000
          7.937500000000000000
          243.416666666666700000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet2
        DataField = 'VENDOR'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 9
      end
      object QRDBText3: TQRDBText
        Left = 454
        Top = 4
        Width = 36
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          1201.208333333333000000
          10.583333333333330000
          95.250000000000000000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet2
        DataField = 'ACCNO'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 9
      end
      object QRDBText5: TQRDBText
        Left = 1073
        Top = 3
        Width = 232
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          2838.979166666667000000
          7.937500000000000000
          613.833333333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet2
        DataField = 'TITLE'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 9
      end
      object QRDBText7: TQRDBText
        Left = 696
        Top = 4
        Width = 125
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          1841.500000000000000000
          10.583333333333330000
          330.729166666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet2
        DataField = 'D_MONY'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        Mask = '\#,##0'
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 9
      end
      object QRDBText8: TQRDBText
        Left = 827
        Top = 4
        Width = 104
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          2188.104166666667000000
          10.583333333333330000
          275.166666666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet2
        DataField = 'DELAY_MONY'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        Mask = '\#,##0'
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 9
      end
      object QRDBText6: TQRDBText
        Left = 366
        Top = 4
        Width = 76
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          968.375000000000000000
          10.583333333333330000
          201.083333333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet2
        DataField = 'SVG_OWNR'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 9
      end
      object QRDBText9: TQRDBText
        Left = 3
        Top = 3
        Width = 102
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          7.937500000000000000
          7.937500000000000000
          269.875000000000000000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet2
        DataField = 'SHEET_NO'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 9
      end
      object QRDBText10: TQRDBText
        Left = 938
        Top = 4
        Width = 125
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          2481.791666666667000000
          10.583333333333330000
          330.729166666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet2
        DataField = 'MONY'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        Mask = '\#,##0'
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 9
      end
      object QRDBVendor: TQRDBText
        Left = 213
        Top = 3
        Width = 146
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          563.562500000000000000
          7.937500000000000000
          386.291666666666700000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet2
        DataField = 'VENDOR_NM'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 9
      end
    end
    object QRGroup2: TQRGroup
      Left = 11
      Top = 135
      Width = 1315
      Height = 5
      Frame.Color = clBlack
      Frame.DrawTop = False
      Frame.DrawBottom = False
      Frame.DrawLeft = False
      Frame.DrawRight = False
      AlignToBottom = False
      Color = clWhite
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ForceNewColumn = False
      ForceNewPage = True
      ParentFont = False
      Size.Values = (
        13.229166666666670000
        3479.270833333334000000)
      Expression = 'CDSet2.ACCNO_YN'
      FooterBand = SummaryBand2
      Master = QuickRep1
      ReprintOnNewPage = False
    end
    object SummaryBand2: TQRBand
      Left = 11
      Top = 186
      Width = 1315
      Height = 21
      Frame.Color = clBlack
      Frame.DrawTop = False
      Frame.DrawBottom = True
      Frame.DrawLeft = False
      Frame.DrawRight = False
      AlignToBottom = False
      BeforePrint = SummaryBand2BeforePrint
      Color = clWhite
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ForceNewColumn = False
      ForceNewPage = False
      ParentFont = False
      Size.Values = (
        55.562500000000000000
        3479.270833333334000000)
      BandType = rbGroupFooter
      object qrl_Total: TQRLabel
        Left = 591
        Top = 4
        Width = 99
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          1563.687500000000000000
          10.583333333333330000
          261.937500000000000000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #44228' '#51340' '#54633' '#44228
        Color = cl3DLight
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 9
      end
      object QRExpr5: TQRExpr
        Left = 938
        Top = 4
        Width = 125
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          2481.791666666667000000
          10.583333333333330000
          330.729166666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = True
        Transparent = False
        WordWrap = True
        Expression = 'SUM(CDSet2.MONY)'
        Mask = '\#,##0'
        FontSize = 9
      end
      object QRExpr6: TQRExpr
        Left = 696
        Top = 4
        Width = 125
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          1841.500000000000000000
          10.583333333333330000
          330.729166666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = True
        Transparent = False
        WordWrap = True
        Expression = 'SUM(CDSet2.D_MONY)'
        Mask = '\#,##0'
        FontSize = 9
      end
      object QRExpr7: TQRExpr
        Left = 827
        Top = 4
        Width = 104
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          2188.104166666667000000
          10.583333333333330000
          275.166666666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = True
        Transparent = False
        WordWrap = True
        Expression = 'SUM(CDSet2.DELAY_MONY)'
        Mask = '\#,##0'
        FontSize = 9
      end
    end
    object SummaryBand: TQRBand
      Left = 11
      Top = 207
      Width = 1315
      Height = 21
      Frame.Color = clBlack
      Frame.DrawTop = False
      Frame.DrawBottom = True
      Frame.DrawLeft = False
      Frame.DrawRight = False
      AfterPrint = SummaryBandAfterPrint
      AlignToBottom = False
      Color = clWhite
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ForceNewColumn = False
      ForceNewPage = False
      ParentFont = False
      Size.Values = (
        55.562500000000000000
        3479.270833333334000000)
      BandType = rbSummary
      object QRExpr8: TQRExpr
        Left = 938
        Top = 3
        Width = 125
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          2481.791666666667000000
          7.937500000000000000
          330.729166666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = True
        Transparent = False
        WordWrap = True
        Expression = 'SUM(CDSet2.MONY)'
        Mask = '\#,##0'
        FontSize = 9
      end
      object QRText: TQRLabel
        Left = 591
        Top = 3
        Width = 99
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          1563.687500000000000000
          7.937500000000000000
          261.937500000000000000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #54633' '#44228' '#44552' '#50529
        Color = cl3DLight
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 9
      end
      object QRExpr9: TQRExpr
        Left = 696
        Top = 3
        Width = 125
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          1841.500000000000000000
          7.937500000000000000
          330.729166666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = True
        Transparent = False
        WordWrap = True
        Expression = 'SUM(CDSet2.D_MONY)'
        Mask = '\#,##0'
        FontSize = 9
      end
      object QRExpr10: TQRExpr
        Left = 827
        Top = 3
        Width = 104
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          2188.104166666667000000
          7.937500000000000000
          275.166666666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = True
        Transparent = False
        WordWrap = True
        Expression = 'SUM(CDSet2.DELAY_MONY)'
        Mask = '\#,##0'
        FontSize = 9
      end
      object QRExpr4: TQRExpr
        Left = 142
        Top = 4
        Width = 25
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          375.708333333333300000
          10.583333333333330000
          66.145833333333330000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        ResetAfterPrint = False
        Transparent = False
        WordWrap = True
        Expression = 'SUM( IF( COPY(CDSet2.SHEET_NO,10,1) = '#39'2'#39', 1, 0))'
        FontSize = 9
      end
      object QRExpr11: TQRExpr
        Left = 53
        Top = 4
        Width = 31
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          140.229166666666700000
          10.583333333333330000
          82.020833333333340000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Color = clWhite
        ResetAfterPrint = False
        Transparent = False
        WordWrap = True
        Expression = 'COUNT'
        FontSize = 9
      end
      object QRExpr12: TQRExpr
        Left = 224
        Top = 4
        Width = 25
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          592.666666666666700000
          10.583333333333330000
          66.145833333333330000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        ResetAfterPrint = False
        Transparent = False
        WordWrap = True
        Expression = 'SUM( IF( COPY(CDSet2.SHEET_NO,10,1) = '#39'5'#39', 1, 0))'
        FontSize = 9
      end
      object QRLabel9: TQRLabel
        Left = 8
        Top = 4
        Width = 43
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          21.166666666666670000
          10.583333333333330000
          113.770833333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #52509#44148#49688':'
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 9
      end
      object QRLabel15: TQRLabel
        Left = 97
        Top = 4
        Width = 43
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          256.645833333333300000
          10.583333333333330000
          113.770833333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #51068#44148#48708':'
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 9
      end
      object QRLabel18: TQRLabel
        Left = 180
        Top = 4
        Width = 43
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          476.250000000000000000
          10.583333333333330000
          113.770833333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #47932#44148#48708':'
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 9
      end
    end
    object QRGroup3: TQRGroup
      Left = 11
      Top = 140
      Width = 1315
      Height = 6
      Frame.Color = clBlack
      Frame.DrawTop = False
      Frame.DrawBottom = False
      Frame.DrawLeft = False
      Frame.DrawRight = False
      AlignToBottom = False
      Color = clWhite
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ForceNewColumn = False
      ForceNewPage = False
      ParentFont = False
      Size.Values = (
        15.875000000000000000
        3479.270833333334000000)
      Expression = 'CDSet2.VENDOR_NM'
      FooterBand = SummaryBand1
      Master = QuickRep1
      ReprintOnNewPage = False
    end
    object ChildBand1: TQRChildBand
      Left = 11
      Top = 114
      Width = 1315
      Height = 21
      Frame.Color = clBlack
      Frame.DrawTop = True
      Frame.DrawBottom = True
      Frame.DrawLeft = False
      Frame.DrawRight = False
      AlignToBottom = False
      Color = clWhite
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        55.562500000000000000
        3479.270833333334000000)
      ParentBand = PageHeaderBand1
      object QRLabel1: TQRLabel
        Left = 213
        Top = 3
        Width = 134
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          563.562500000000000000
          7.937500000000000000
          354.541666666666700000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #49324#50629#51088#47749
        Color = clWhite
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 9
      end
      object QRLabel2: TQRLabel
        Left = 103
        Top = 3
        Width = 104
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          272.520833333333300000
          7.937500000000000000
          275.166666666666700000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #49324#50629#51088#46321#47197#48264#54840
        Color = clWhite
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 9
      end
      object QRLabel3: TQRLabel
        Left = 454
        Top = 3
        Width = 129
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          1201.208333333333000000
          7.937500000000000000
          341.312500000000000000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #44228#51340#48264#54840
        Color = clWhite
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 9
      end
      object QRLabel4: TQRLabel
        Left = 606
        Top = 3
        Width = 78
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          1603.375000000000000000
          7.937500000000000000
          206.375000000000000000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #44160#49688#51068#51088
        Color = clWhite
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 9
      end
      object QRLabel12: TQRLabel
        Left = 696
        Top = 3
        Width = 125
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          1841.500000000000000000
          7.937500000000000000
          330.729166666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #51077#44256#44552#50529
        Color = clWhite
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 9
      end
      object QRLabel14: TQRLabel
        Left = 366
        Top = 3
        Width = 69
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          968.375000000000000000
          7.937500000000000000
          182.562500000000000000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #50696#44552#51452#47749
        Color = clWhite
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 9
      end
      object QRLabel13: TQRLabel
        Left = 827
        Top = 3
        Width = 104
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          2188.104166666667000000
          7.937500000000000000
          275.166666666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #51648#52404#49345#44552
        Color = clWhite
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 9
      end
      object QRLabel16: TQRLabel
        Left = 30
        Top = 3
        Width = 53
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          79.375000000000000000
          7.937500000000000000
          140.229166666666700000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #51204#54364#48264#54840
        Color = clWhite
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 9
      end
      object QRLabel5: TQRLabel
        Left = 1073
        Top = 3
        Width = 232
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          2838.979166666667000000
          7.937500000000000000
          613.833333333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #45236#50669
        Color = clWhite
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 9
      end
      object QRLabel8: TQRLabel
        Left = 938
        Top = 3
        Width = 125
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          2481.791666666667000000
          7.937500000000000000
          330.729166666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #51648#52636#44552#50529
        Color = clWhite
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 9
      end
    end
  end
  object CDSet2: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    CursorType = ctStatic
    Parameters = <
      item
        Name = 'iFIS_DTE1'
        DataType = ftString
        Size = 10
        Value = ''
      end
      item
        Name = 'iFIS_DTE2'
        DataType = ftString
        Size = 10
        Value = ''
      end
      item
        Name = 'iCHECK_NO'
        DataType = ftString
        Size = 10
        Value = ''
      end
      item
        Name = 'iFIS_DTE3'
        DataType = ftString
        Size = 10
        Value = ''
      end
      item
        Name = 'iFIS_DTE4'
        DataType = ftString
        Size = 10
        Value = ''
      end
      item
        Name = 'iCHECK_NO1'
        DataType = ftString
        Size = 10
        Value = ''
      end
      item
        Name = 'iFIS_DTE5'
        DataType = ftString
        Size = 10
        Value = ''
      end
      item
        Name = 'iFIS_DTE6'
        DataType = ftString
        Size = 10
        Value = ''
      end
      item
        Name = 'iCHECK_NO2'
        DataType = ftString
        Size = 10
        Value = ''
      end
      item
        Name = 'iOG_DTE1'
        DataType = ftString
        Size = 10
        Value = ''
      end
      item
        Name = 'iOG_DTE2'
        DataType = ftString
        Size = 10
        Value = ''
      end
      item
        Name = 'iCHECK_NO3'
        DataType = ftString
        Size = 10
        Value = ''
      end
      item
        Name = 'iFIS_DTE7'
        DataType = ftString
        Size = 10
        Value = ''
      end
      item
        Name = 'iFIS_DTE8'
        DataType = ftString
        Size = 10
        Value = ''
      end>
    SQL.Strings = (
      
        '      select A.FIS_DTE+'#39'-'#39'+A.SLP_CD+'#39'-'#39'+A.BIL_NO'#9#9'        SHEET_' +
        'NO,'
      #9'         A.CHECK_NO'#9#9#9#9#9#9'                CHECK_NO,'
      '             A.FIS_DTE'#9#9#9#9#9#9'                OG_DTE,'
      '           '#9' C.OG_SCHDTE'#9#9#9#9'                    OG_SCHDTE,'
      
        '             case A.BIL_CD WHEN '#39'3'#39' THEN NULL     WHEN '#39'4'#39' THEN ' +
        'NULL     else A.VENDOR    END VENDOR,'
      
        '    '#9'     case A.BIL_CD WHEN '#39'3'#39' THEN A.VENDOR WHEN '#39'4'#39' THEN A.V' +
        'ENDOR else D.VENDOR_NM END VENDOR_NM,'
      #9'      '#9' D.SVG_OWNR'#9#9#9#9#9#9'                SVG_OWNR,'
      #9#9'     D.ACCNO'#9#9#9#9#9#9'                ACCNO,'
      
        #9#9'     case C.ORDER_DTE WHEN NULL THEN CONVERT(VARCHAR(8), DATEA' +
        'DD(DD, ISNULL(C.DELAY_DAYS,0), CONVERT(DATE, C.FIS_DTE)), 112) e' +
        'lse C.ORDER_DTE END ORDER_DTE,'
      ' '#9#9'     C.FIS_DTE'#9#9#9#9#9#9'                FIS_DTE,'
      '             ISNULL(A.D_MONY,0)-ISNULL(A.C_MONY,0)'#9#9#9'D_MONY, '
      #9#9'     ISNULL(B.DELAY_MONY,0)'#9#9#9#9#9'        DELAY_MONY,   '
      
        '             ISNULL(A.D_MONY,0)-ISNULL(A.C_MONY,0)- ISNULL(B.DEL' +
        'AY_MONY,0)'#9'MONY,'
      #9#9'     A.TITLE'#9#9#9#9#9#9'                TITLE,'
      
        '             case A.SLP_CD WHEN '#39'5'#39' THEN C.FUNDS_CD else A.ACCT_' +
        'CD END'#9'ACCT_CD,'
      #9#9'     E.ACCT_NM'#9#9#9#9#9#9'                ACCT_NM,'
      #9#9'     A.DET_REQ_NO'#9#9#9#9#9#9'            DET_REQ_NO,'
      #9#9'     C.DELAY_DAYS'#9#9#9#9#9#9'            DELAY_DAYS,'
      #9#9'     case D.ACCNO WHEN NULL THEN '#39'2'#39' else '#39'1'#39' END'#9'ACCNO_YN'
      '         from'
      '             ('
      
        '                 select BIL_CD, ACCT_CD, CHECK_NO, TITLE,  ISNUL' +
        'L(DET_REQ_NO,'#39#39') DET_REQ_NO, '
      
        '                        VENDOR, FIS_DTE, SLP_CD,   BIL_NO, ROWNO' +
        ', D_MONY,   C_MONY'
      '                  from GCSLIPFT'
      '                 where FIS_DTE BETWEEN :iFIS_DTE1 AND :iFIS_DTE2'
      '                   and SLP_CD <> '#39'6'#39
      
        '                   and ACCT_CD NOT IN (case SLP_CD WHEN '#39'1'#39' THEN' +
        ' '#39'*'#39' else '#39'612992'#39' END, '#39'11113'#39', '#39'11114'#39')'
      '                   and SUBSTRING(VENDOR,1,1) between '#39'0'#39' and '#39'9'#39
      '                   and CHECK_NO like rtrim( :iCHECK_NO )  +  '#39'%'#39
      '                   and LEN(VENDOR) >= 10'
      '             ) A,'
      '             ('
      
        '                select aa.TITLE,   ISNULL(aa.DET_REQ_NO,'#39#39')  DET' +
        '_REQ_NO,         '
      #9#9'               aa.VENDOR,  aa.FIS_DTE, aa.SLP_CD, aa.BIL_NO, '
      
        '                       bb.C_MONY DELAY_MONY, MAX(aa.ROWNO)  ROWN' +
        'O'
      '                  from'
      '                    ('
      
        '                       select TITLE, DET_REQ_NO, VENDOR, FIS_DTE' +
        ', SLP_CD, BIL_NO, ROWNO, D_MONY, ACCT_CD'
      '                         from GCSLIPFT'
      
        '                        where FIS_DTE BETWEEN :iFIS_DTE3 AND :iF' +
        'IS_DTE4'
      '                          and SLP_CD <> '#39'6'#39'                 '
      
        '                          and ACCT_CD NOT IN (case SLP_CD WHEN '#39 +
        '1'#39' THEN '#39'*'#39' else '#39'612992'#39' END,'#39'11113'#39', '#39'11114'#39')'
      
        '                          and SUBSTRING(VENDOR,1,1) between '#39'0'#39' ' +
        'and '#39'9'#39
      
        '                          and CHECK_NO like rtrim( :iCHECK_NO1 )' +
        '  +  '#39'%'#39
      '                          and LEN(VENDOR) >= 10'
      '                          and SLP_ACT_CD >= '#39'7'#39
      '                    )  aa,'
      '                    ('
      
        '                       select TITLE, DET_REQ_NO, VENDOR, FIS_DTE' +
        ', SLP_CD, BIL_NO, ROWNO, C_MONY, ACCT_CD'
      '                         from GCSLIPFT'
      
        '                        where FIS_DTE BETWEEN :iFIS_DTE5 AND :iF' +
        'IS_DTE6'
      '                          and SLP_CD <> '#39'6'#39
      '                          and ACCT_CD = '#39'612992'#39
      
        '                          and SUBSTRING(VENDOR,1,1) between '#39'0'#39' ' +
        'and '#39'9'#39
      
        '                          and CHECK_NO like rtrim( :iCHECK_NO2 )' +
        ' + '#39'%'#39
      '                          and LEN(VENDOR) >= 10'
      '                          and SLP_ACT_CD >= '#39'7'#39
      '                    )  bb'
      '                 where aa.FIS_DTE    = bb.FIS_DTE'
      '                   and aa.BIL_NO     = bb.BIL_NO'
      '                   and aa.SLP_CD     = bb.SLP_CD'
      
        '                   and ISNULL(aa.DET_REQ_NO,'#39'0'#39') = ISNULL(bb.DET' +
        '_REQ_NO,'#39'0'#39')'
      '                   and aa.TITLE      = bb.TITLE'
      '                   and aa.ROWNO      < bb.ROWNO'
      
        '              group by aa.VENDOR, aa.TITLE,  aa.DET_REQ_NO, aa.F' +
        'IS_DTE, '
      #9#9'               aa.SLP_CD, aa.BIL_NO, bb.C_MONY'
      '             ) B,'
      '             ('
      '                select b.C_ACCT_CD  '#9#9'ACCT_CD,'
      #9#9'               a.ACCT_CD'#9#9'    FUNDS_CD,'
      '                       MAX(a.FIS_DTE)'#9#9'FIS_DTE,'
      #9#9'               a.OG_DTE'#9#9#9'    OG_DTE,'
      #9#9'               a.OG_SCHDTE'#9#9'    OG_SCHDTE,'
      '                       MAX(a.ORDER_DTE)'#9#9'ORDER_DTE,'
      '                       a.VENDOR_CD'#9#9'    VENDOR_CD,'
      #9#9'               a.PUTIN_NO'#9#9'    PUTIN_NO,'
      #9#9'               MAX(a.DELAY_DAYS)'#9'DELAY_DAYS,'
      #9#9'               sum(a.MONY)          MONY'
      '                  from GCSLNPYT a, GCCACCTT b'
      #9'             where a.OG_DTE BETWEEN :iOG_DTE1 AND :iOG_DTE2'
      
        '                   and SUBSTRING(a.VENDOR_CD,1,1) between '#39'0'#39' an' +
        'd '#39'9'#39
      
        '                   and a.CHECK_NO like rtrim( :iCHECK_NO3 ) + '#39'%' +
        #39
      '                   and a.RPLC_YN = '#39'Y'#39
      '                   and a.COMP_YN = '#39'M'#39
      #9#9'           and a.ACCT_CD = b.ACCT_CD'
      
        '                 group by b.C_ACCT_CD, a.ACCT_CD, a.OG_DTE, a.OG' +
        '_SCHDTE, a.VENDOR_CD, a.PUTIN_NO'
      '             ) C, '
      '             ('
      
        '                select a.VENDOR_CD, a.VENDOR_NM, a.BIZSNO, Str_r' +
        'eplace(b.CODNAME,'#39#51008#54665#39','#39#39')+'#39' '#39'+a.ACCNO   ACCNO, a.SVG_OWNR, a.PHO' +
        'NE1'
      
        '                  from GEVNDIFT  a, (SELECT CCD, CODNAME FROM CC' +
        'CODEST WHERE CODEGUBN = '#39'107'#39') b'
      '                 where ISNULL(a.VALID, '#39'Y'#39') <> '#39'N'#39
      '                   and  a.BNK_CD *= b.CCD   '
      '             ) D,  '
      '               GCCACCTT E'
      '      where A.FIS_DTE   *= B.FIS_DTE'
      '        and A.SLP_CD    *= B.SLP_CD'
      '        and A.BIL_NO    *= B.BIL_NO'
      '        and A.ROWNO     *= B.ROWNO'
      '        and A.VENDOR    *= B.VENDOR'
      '        and A.ACCT_CD   = E.ACCT_CD'
      '        and C.PUTIN_NO  =* A.DET_REQ_NO'
      '        and C.OG_DTE    =* A.FIS_DTE'
      '        and C.VENDOR_CD =* A.VENDOR'
      '        and C.ACCT_CD   =* A.ACCT_CD'
      '        and C.MONY      =* A.D_MONY'
      '        and A.VENDOR    *= D.BIZSNO'
      '      union all'
      '     select  '#39#39#9#9#9#9#9'    SHEET_NO,'
      '             a.CHECK_NO'#9#9#9#9'CHECK_NO,'
      '             a.OG_DTE'#9#9#9#9'OG_DTE, '
      '        '#9' a.OG_SCHDTE'#9#9#9'OG_SCHDTE,'
      '             a.VENDOR_CD'#9#9#9'VENDOR,'
      '             b.VENDOR_NM'#9#9#9'VENDOR_NM,'
      '       '#9'     b.SVG_OWNR'#9#9#9#9'SVG_OWNR,'
      '             b.ACCNO'#9#9#9#9'ACCNO,'
      '             a.ORDER_DTE   '#9#9#9'ORDER_DTE,'#9
      '  '#9'         a.FIS_DTE'#9#9#9#9'FIS_DTE,'
      '             ISNULL(a.MONY,0)'#9#9'D_MONY,'
      '             ISNULL(a.DELAY_MONY,0) DELAY_MONY, '
      '             ISNULL(a.MONY,0)- ISNULL(a.DELAY_MONY,0)'#9'MONY,'
      '             a.TEXT'#9#9#9#9#9'TITLE,'
      '             a.ACCT_CD'#9#9#9#9'ACCT_CD,'
      '             c.ACCT_NM'#9#9#9#9'ACCT_NM,'
      '             a.PUTIN_NO'#9#9#9#9'DET_REQ_NO,'
      '             ISNULL(a.DELAY_DAYS,0)'#9'DELAY_DAYS,'
      
        '             case b.ACCNO WHEN NULL THEN '#39'2'#39' else '#39'1'#39' END'#9'ACCNO_' +
        'YN'
      '        from GCSLNPYT a, '
      '            ('
      
        '               select a.VENDOR_CD, a.VENDOR_NM, a.BIZSNO, Str_re' +
        'place(b.CODNAME,'#39#51008#54665#39','#39#39')+'#39' '#39'+a.ACCNO   ACCNO, a.SVG_OWNR, a.PHON' +
        'E1'
      
        '                 from GEVNDIFT  a, (SELECT CCD, CODNAME FROM CCC' +
        'ODEST WHERE CODEGUBN = '#39'107'#39') b'
      '                where ISNULL(a.VALID, '#39'Y'#39') <> '#39'N'#39
      '                  and  a.BNK_CD *= b.CCD                 '
      '             ) b, '
      '               GCCACCTT c'
      '       where a.FIS_DTE BETWEEN :iFIS_DTE7 AND :iFIS_DTE8'
      '         and a.OG_DTE IS NULL'
      '         and SUBSTRING(a.VENDOR_CD,1,1) between '#39'0'#39' and '#39'9'#39
      '         and a.COMP_YN = '#39'M'#39
      '         and a.RPLC_YN = '#39'Y'#39
      '         and a.VENDOR_CD *= b.BIZSNO'
      #9'     and a.ACCT_CD *= c.ACCT_CD'
      #9'   order by ACCNO_YN, VENDOR_NM, FIS_DTE, SHEET_NO')
    Left = 22
    Top = 25
    object CDSet2SHEET_NO: TStringField
      FieldName = 'SHEET_NO'
      Size = 31
    end
    object CDSet2CHECK_NO: TStringField
      FieldName = 'CHECK_NO'
      Size = 8
    end
    object CDSet2OG_DTE: TStringField
      FieldName = 'OG_DTE'
      EditMask = '9999-99-99;0;_'
      Size = 10
    end
    object CDSet2OG_SCHDTE: TStringField
      FieldName = 'OG_SCHDTE'
      EditMask = '9999-99-99;0;'
      Size = 8
    end
    object CDSet2VENDOR: TStringField
      FieldName = 'VENDOR'
      EditMask = '999-99-99999;0;'
    end
    object CDSet2VENDOR_NM: TStringField
      FieldName = 'VENDOR_NM'
      Size = 40
    end
    object CDSet2ACCNO: TStringField
      FieldName = 'ACCNO'
      Size = 118
    end
    object CDSet2ORDER_DTE: TStringField
      FieldName = 'ORDER_DTE'
      EditMask = '9999-99-99;0;_'
      Size = 8
    end
    object CDSet2FIS_DTE: TStringField
      FieldName = 'FIS_DTE'
      EditMask = '9999-99-99;0;_'
      Size = 8
    end
    object CDSet2D_MONY: TBCDField
      FieldName = 'D_MONY'
      DisplayFormat = '\##,##0'
      Precision = 17
      Size = 2
    end
    object CDSet2DELAY_MONY: TBCDField
      FieldName = 'DELAY_MONY'
      DisplayFormat = '\##,##0'
      Precision = 16
      Size = 2
    end
    object CDSet2MONY: TBCDField
      FieldName = 'MONY'
      DisplayFormat = '\##,##0'
      Precision = 17
      Size = 2
    end
    object CDSet2TITLE: TStringField
      FieldName = 'TITLE'
      Size = 100
    end
    object CDSet2ACCT_CD: TStringField
      FieldName = 'ACCT_CD'
      Size = 9
    end
    object CDSet2ACCT_NM: TStringField
      FieldName = 'ACCT_NM'
      Size = 30
    end
    object CDSet2DET_REQ_NO: TStringField
      FieldName = 'DET_REQ_NO'
      Size = 25
    end
    object CDSet2DELAY_DAYS: TIntegerField
      FieldName = 'DELAY_DAYS'
      DisplayFormat = '#,##0'
    end
    object CDSet2ACCNO_YN: TStringField
      FieldName = 'ACCNO_YN'
      Size = 1
    end
    object CDSet2SVG_OWNR: TStringField
      FieldName = 'SVG_OWNR'
      Size = 30
    end
  end
  object ADOQuery1: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    CursorType = ctStatic
    Parameters = <
      item
        Name = 'iFIS_DTE1'
        DataType = ftString
        Size = 10
        Value = ''
      end
      item
        Name = 'iFIS_DTE2'
        DataType = ftString
        Size = 10
        Value = ''
      end
      item
        Name = 'iCHECK_NO'
        DataType = ftString
        Size = 10
        Value = ''
      end
      item
        Name = 'iFIS_DTE3'
        DataType = ftString
        Size = 10
        Value = ''
      end
      item
        Name = 'iFIS_DTE4'
        DataType = ftString
        Size = 10
        Value = ''
      end
      item
        Name = 'iCHECK_NO1'
        DataType = ftString
        Size = 10
        Value = ''
      end
      item
        Name = 'iFIS_DTE5'
        DataType = ftString
        Size = 10
        Value = ''
      end
      item
        Name = 'iFIS_DTE6'
        DataType = ftString
        Size = 10
        Value = ''
      end
      item
        Name = 'iCHECK_NO2'
        DataType = ftString
        Size = 10
        Value = ''
      end
      item
        Name = 'iOG_DTE1'
        DataType = ftString
        Size = 10
        Value = ''
      end
      item
        Name = 'iOG_DTE2'
        DataType = ftString
        Size = 10
        Value = ''
      end
      item
        Name = 'iCHECK_NO3'
        DataType = ftString
        Size = 10
        Value = ''
      end
      item
        Name = 'iFIS_DTE7'
        DataType = ftString
        Size = 10
        Value = ''
      end
      item
        Name = 'iFIS_DTE8'
        DataType = ftString
        Size = 10
        Value = ''
      end>
    SQL.Strings = (
      
        '      select A.FIS_DTE+'#39'-'#39'+A.SLP_CD+'#39'-'#39'+A.BIL_NO'#9#9'        SHEET_' +
        'NO,'
      #9'         A.CHECK_NO'#9#9#9#9#9#9'                CHECK_NO,'
      '             A.FIS_DTE'#9#9#9#9#9#9'                OG_DTE,'
      '           '#9' C.OG_SCHDTE'#9#9#9#9'                    OG_SCHDTE,'
      
        '             case A.BIL_CD WHEN '#39'3'#39' THEN NULL     WHEN '#39'4'#39' THEN ' +
        'NULL     else A.VENDOR    END VENDOR,'
      
        '    '#9'     case A.BIL_CD WHEN '#39'3'#39' THEN A.VENDOR WHEN '#39'4'#39' THEN A.V' +
        'ENDOR else D.VENDOR_NM END VENDOR_NM,'
      #9'      '#9' D.SVG_OWNR'#9#9#9#9#9#9'                SVG_OWNR,'
      #9#9'     D.ACCNO'#9#9#9#9#9#9'                ACCNO,'
      
        #9#9'     case C.ORDER_DTE WHEN NULL THEN CONVERT(VARCHAR(8), DATEA' +
        'DD(DD, ISNULL(C.DELAY_DAYS,0), CONVERT(DATE, C.FIS_DTE)), 112) e' +
        'lse C.ORDER_DTE END ORDER_DTE,'
      ' '#9#9'     C.FIS_DTE'#9#9#9#9#9#9'                FIS_DTE,'
      '             ISNULL(A.D_MONY,0)-ISNULL(A.C_MONY,0)'#9#9#9'D_MONY, '
      #9#9'     ISNULL(B.DELAY_MONY,0)'#9#9#9#9#9'        DELAY_MONY,   '
      
        '             ISNULL(A.D_MONY,0)-ISNULL(A.C_MONY,0)- ISNULL(B.DEL' +
        'AY_MONY,0)'#9'MONY,'
      #9#9'     A.TITLE'#9#9#9#9#9#9'                TITLE,'
      
        '             case A.SLP_CD WHEN '#39'5'#39' THEN C.FUNDS_CD else A.ACCT_' +
        'CD END'#9'ACCT_CD,'
      #9#9'     E.ACCT_NM'#9#9#9#9#9#9'                ACCT_NM,'
      #9#9'     A.DET_REQ_NO'#9#9#9#9#9#9'            DET_REQ_NO,'
      #9#9'     C.DELAY_DAYS'#9#9#9#9#9#9'            DELAY_DAYS,'
      #9#9'     case D.ACCNO WHEN NULL THEN '#39'2'#39' else '#39'1'#39' END'#9'ACCNO_YN'
      '         from'
      '             ('
      
        '                 select BIL_CD, ACCT_CD, CHECK_NO, TITLE,  ISNUL' +
        'L(DET_REQ_NO,'#39#39') DET_REQ_NO, '
      
        '                        VENDOR, FIS_DTE, SLP_CD,   BIL_NO, ROWNO' +
        ', D_MONY,   C_MONY'
      '                  from GCSLIPFT'
      '                 where FIS_DTE BETWEEN :iFIS_DTE1 AND :iFIS_DTE2'
      '                   and SLP_CD <> '#39'6'#39
      
        '                   and ACCT_CD NOT IN (case SLP_CD WHEN '#39'1'#39' THEN' +
        ' '#39'*'#39' else '#39'612992'#39' END, '#39'11113'#39', '#39'11114'#39')'
      '                   and SUBSTRING(VENDOR,1,1) between '#39'0'#39' and '#39'9'#39
      '                   and CHECK_NO like rtrim( :iCHECK_NO )  +  '#39'%'#39
      '                   and LEN(VENDOR) >= 10'
      '                   and SUBSTRING(VENDOR,1,1) > '#39'0'#39
      '                   AND SUBSTRING(VENDOR,1,1) < '#39'9'#39
      '             ) A,'
      '             ('
      
        '                select aa.TITLE,   ISNULL(aa.DET_REQ_NO,'#39#39')  DET' +
        '_REQ_NO,'
      #9#9'               aa.VENDOR,  aa.FIS_DTE, aa.SLP_CD, aa.BIL_NO,'
      
        '                       bb.C_MONY DELAY_MONY, MAX(aa.ROWNO)  ROWN' +
        'O'
      '                  from'
      '                    ('
      
        '                       select TITLE, DET_REQ_NO, VENDOR, FIS_DTE' +
        ', SLP_CD, BIL_NO, ROWNO, D_MONY, ACCT_CD'
      '                         from GCSLIPFT'
      
        '                        where FIS_DTE BETWEEN :iFIS_DTE3 AND :iF' +
        'IS_DTE4'
      '                          and SLP_CD <> '#39'6'#39
      
        '                          and ACCT_CD NOT IN (case SLP_CD WHEN '#39 +
        '1'#39' THEN '#39'*'#39' else '#39'612992'#39' END,'#39'11113'#39', '#39'11114'#39')'
      
        '                          and SUBSTRING(VENDOR,1,1) between '#39'0'#39' ' +
        'and '#39'9'#39
      
        '                          and CHECK_NO like rtrim( :iCHECK_NO1 )' +
        '  +  '#39'%'#39
      '                          and LEN(VENDOR) >= 10'
      '                          and SLP_ACT_CD >= '#39'7'#39
      '                          and SUBSTRING(VENDOR,1,1) > '#39'0'#39
      '                          AND SUBSTRING(VENDOR,1,1) < '#39'9'#39
      '                    )  aa,'
      '                    ('
      
        '                       select TITLE, DET_REQ_NO, VENDOR, FIS_DTE' +
        ', SLP_CD, BIL_NO, ROWNO, C_MONY, ACCT_CD'
      '                         from GCSLIPFT'
      
        '                        where FIS_DTE BETWEEN :iFIS_DTE5 AND :iF' +
        'IS_DTE6'
      '                          and SLP_CD <> '#39'6'#39
      '                          and ACCT_CD = '#39'612992'#39
      
        '                          and SUBSTRING(VENDOR,1,1) between '#39'0'#39' ' +
        'and '#39'9'#39
      
        '                          and CHECK_NO like rtrim( :iCHECK_NO2 )' +
        ' + '#39'%'#39
      '                          and LEN(VENDOR) >= 10'
      '                          and SLP_ACT_CD >= '#39'7'#39
      '                          and SUBSTRING(VENDOR,1,1) > '#39'0'#39
      '                          AND SUBSTRING(VENDOR,1,1) < '#39'9'#39
      '                    )  bb'
      '                 where aa.FIS_DTE    = bb.FIS_DTE'
      '                   and aa.BIL_NO     = bb.BIL_NO'
      '                   and aa.SLP_CD     = bb.SLP_CD'
      
        '                   and ISNULL(aa.DET_REQ_NO,'#39'0'#39') = ISNULL(bb.DET' +
        '_REQ_NO,'#39'0'#39')'
      '                   and aa.TITLE      = bb.TITLE'
      '                   and aa.ROWNO      < bb.ROWNO'
      
        '              group by aa.VENDOR, aa.TITLE,  aa.DET_REQ_NO, aa.F' +
        'IS_DTE, '
      #9#9'               aa.SLP_CD, aa.BIL_NO, bb.C_MONY'
      '             ) B,'
      '             ('
      '                select b.C_ACCT_CD  '#9#9'ACCT_CD,'
      #9#9'               a.ACCT_CD'#9#9'    FUNDS_CD,'
      '                       MAX(a.FIS_DTE)'#9#9'FIS_DTE,'
      #9#9'               a.OG_DTE'#9#9#9'    OG_DTE,'
      #9#9'               a.OG_SCHDTE'#9#9'    OG_SCHDTE,'
      '                       MAX(a.ORDER_DTE)'#9#9'ORDER_DTE,'
      '                       a.VENDOR_CD'#9#9'    VENDOR_CD,'
      #9#9'               a.PUTIN_NO'#9#9'    PUTIN_NO,'
      #9#9'               MAX(a.DELAY_DAYS)'#9'DELAY_DAYS,'
      #9#9'               sum(a.MONY)          MONY'
      '                  from GCSLNPYT a, GCCACCTT b'
      #9'             where a.OG_DTE BETWEEN :iOG_DTE1 AND :iOG_DTE2'
      
        '                   and SUBSTRING(a.VENDOR_CD,1,1) between '#39'0'#39' an' +
        'd '#39'9'#39
      
        '                   and a.CHECK_NO like rtrim( :iCHECK_NO3 ) + '#39'%' +
        #39
      '                   and a.RPLC_YN = '#39'Y'#39
      '                   and a.COMP_YN = '#39'M'#39
      #9#9'           and a.ACCT_CD = b.ACCT_CD'
      
        '                 group by b.C_ACCT_CD, a.ACCT_CD, a.OG_DTE, a.OG' +
        '_SCHDTE, a.VENDOR_CD, a.PUTIN_NO'
      '             ) C, '
      '             ('
      
        '                select a.VENDOR_CD, a.VENDOR_NM, a.BIZSNO, Str_r' +
        'eplace(b.CODNAME,'#39#51008#54665#39','#39#39')+'#39' '#39'+a.ACCNO   ACCNO, a.SVG_OWNR, a.PHO' +
        'NE1'
      
        '                  from GEVNDIFT  a, (SELECT CCD, CODNAME FROM CC' +
        'CODEST WHERE CODEGUBN = '#39'107'#39') b'
      '                 where ISNULL(a.VALID, '#39'Y'#39') <> '#39'N'#39
      '                   and  a.BNK_CD *= b.CCD   '
      '             ) D,  '
      '               GCCACCTT E'
      '      where A.FIS_DTE   *= B.FIS_DTE'
      '        and A.SLP_CD    *= B.SLP_CD'
      '        and A.BIL_NO    *= B.BIL_NO'
      '        and A.ROWNO     *= B.ROWNO'
      '        and A.VENDOR    *= B.VENDOR'
      '        and A.ACCT_CD   = E.ACCT_CD'
      '        and C.PUTIN_NO  =* A.DET_REQ_NO'
      '        and C.OG_DTE    =* A.FIS_DTE'
      '        and C.VENDOR_CD =* A.VENDOR'
      '        and C.ACCT_CD   =* A.ACCT_CD'
      '        and C.MONY      =* A.D_MONY'
      '        and A.VENDOR    *= D.BIZSNO'
      '      union all'
      '     select  '#39#39#9#9#9#9#9'    SHEET_NO,'
      '             a.CHECK_NO'#9#9#9#9'CHECK_NO,'
      '             a.OG_DTE'#9#9#9#9'OG_DTE, '
      '        '#9' a.OG_SCHDTE'#9#9#9'OG_SCHDTE,'
      '             a.VENDOR_CD'#9#9#9'VENDOR,'
      '             b.VENDOR_NM'#9#9#9'VENDOR_NM,'
      '       '#9'     b.SVG_OWNR'#9#9#9#9'SVG_OWNR,'
      '             b.ACCNO'#9#9#9#9'ACCNO,'
      '             a.ORDER_DTE   '#9#9#9'ORDER_DTE,'#9
      '  '#9'         a.FIS_DTE'#9#9#9#9'FIS_DTE,'
      '             ISNULL(a.MONY,0)'#9#9'D_MONY,'
      '             ISNULL(a.DELAY_MONY,0) DELAY_MONY, '
      '             ISNULL(a.MONY,0)- ISNULL(a.DELAY_MONY,0)'#9'MONY,'
      '             a.TEXT'#9#9#9#9#9'TITLE,'
      '             a.ACCT_CD'#9#9#9#9'ACCT_CD,'
      '             c.ACCT_NM'#9#9#9#9'ACCT_NM,'
      '             a.PUTIN_NO'#9#9#9#9'DET_REQ_NO,'
      '             ISNULL(a.DELAY_DAYS,0)'#9'DELAY_DAYS,'
      
        '             case b.ACCNO WHEN NULL THEN '#39'2'#39' else '#39'1'#39' END'#9'ACCNO_' +
        'YN'
      '        from GCSLNPYT a, '
      '            ('
      
        '               select a.VENDOR_CD, a.VENDOR_NM, a.BIZSNO, Str_re' +
        'place(b.CODNAME,'#39#51008#54665#39','#39#39')+'#39' '#39'+a.ACCNO   ACCNO, a.SVG_OWNR, a.PHON' +
        'E1'
      
        '                 from GEVNDIFT  a, (SELECT CCD, CODNAME FROM CCC' +
        'ODEST WHERE CODEGUBN = '#39'107'#39') b'
      '                where ISNULL(a.VALID, '#39'Y'#39') <> '#39'N'#39
      '                  and  a.BNK_CD *= b.CCD                 '
      '             ) b, '
      '               GCCACCTT c'
      '       where a.FIS_DTE BETWEEN :iFIS_DTE7 AND :iFIS_DTE8'
      '         and a.OG_DTE IS NULL'
      '         and SUBSTRING(a.VENDOR_CD,1,1) between '#39'0'#39' and '#39'9'#39
      '         and a.COMP_YN = '#39'M'#39
      '         and a.RPLC_YN = '#39'Y'#39
      '         and a.VENDOR_CD *= b.BIZSNO'
      #9'     and a.ACCT_CD *= c.ACCT_CD'
      #9'   order by ACCNO_YN, VENDOR_NM, FIS_DTE, SHEET_NO')
    Left = 22
    Top = 25
    object StringField1: TStringField
      FieldName = 'SHEET_NO'
      Size = 31
    end
    object StringField2: TStringField
      FieldName = 'CHECK_NO'
      Size = 8
    end
    object StringField3: TStringField
      FieldName = 'OG_DTE'
      EditMask = '9999-99-99;0;_'
      Size = 10
    end
    object StringField4: TStringField
      FieldName = 'OG_SCHDTE'
      EditMask = '9999-99-99;0;'
      Size = 8
    end
    object StringField5: TStringField
      FieldName = 'VENDOR'
      EditMask = '999-99-99999;0;'
    end
    object StringField6: TStringField
      FieldName = 'VENDOR_NM'
      Size = 40
    end
    object StringField7: TStringField
      FieldName = 'ACCNO'
      Size = 118
    end
    object StringField8: TStringField
      FieldName = 'ORDER_DTE'
      EditMask = '9999-99-99;0;_'
      Size = 8
    end
    object StringField9: TStringField
      FieldName = 'FIS_DTE'
      EditMask = '9999-99-99;0;_'
      Size = 8
    end
    object BCDField1: TBCDField
      FieldName = 'D_MONY'
      DisplayFormat = '\##,##0'
      Precision = 17
      Size = 2
    end
    object BCDField2: TBCDField
      FieldName = 'DELAY_MONY'
      DisplayFormat = '\##,##0'
      Precision = 16
      Size = 2
    end
    object BCDField3: TBCDField
      FieldName = 'MONY'
      DisplayFormat = '\##,##0'
      Precision = 17
      Size = 2
    end
    object StringField10: TStringField
      FieldName = 'TITLE'
      Size = 100
    end
    object StringField11: TStringField
      FieldName = 'ACCT_CD'
      Size = 9
    end
    object StringField12: TStringField
      FieldName = 'ACCT_NM'
      Size = 30
    end
    object StringField13: TStringField
      FieldName = 'DET_REQ_NO'
      Size = 25
    end
    object IntegerField1: TIntegerField
      FieldName = 'DELAY_DAYS'
      DisplayFormat = '#,##0'
    end
    object StringField14: TStringField
      FieldName = 'ACCNO_YN'
      Size = 1
    end
    object StringField15: TStringField
      FieldName = 'SVG_OWNR'
      Size = 30
    end
  end
end
