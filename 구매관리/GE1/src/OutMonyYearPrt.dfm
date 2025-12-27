object OutMonyYearPrtForm: TOutMonyYearPrtForm
  Left = 416
  Top = 122
  Width = 1341
  Height = 852
  Caption = 'OutMonyYearPrtForm'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Scaled = False
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object QuickRep1: TQuickRep
    Left = -20
    Top = -46
    Width = 1123
    Height = 794
    Frame.Color = clBlack
    Frame.DrawTop = False
    Frame.DrawBottom = False
    Frame.DrawLeft = False
    Frame.DrawRight = False
    BeforePrint = QuickRep1BeforePrint
    DataSet = adoquery
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = #44404#47548#52404
    Font.Style = [fsBold]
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
    Page.PaperSize = A4
    Page.Values = (
      100.000000000000000000
      2100.000000000000000000
      100.000000000000000000
      2970.000000000000000000
      100.000000000000000000
      100.000000000000000000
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
    ReportTitle = 'GE4609B0'
    SnapToGrid = True
    Units = MM
    Zoom = 100
    PrevFormStyle = fsNormal
    PreviewInitialState = wsNormal
    object PageHeaderBand1: TQRBand
      Left = 38
      Top = 38
      Width = 1047
      Height = 139
      Frame.Color = clBlack
      Frame.DrawTop = False
      Frame.DrawBottom = False
      Frame.DrawLeft = False
      Frame.DrawRight = False
      AlignToBottom = False
      Color = clWhite
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        367.770833333333300000
        2770.187500000000000000)
      BandType = rbPageHeader
      object QRLabel1: TQRLabel
        Left = 391
        Top = 48
        Width = 276
        Height = 25
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = True
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          66.145833333333330000
          1034.520833333333000000
          127.000000000000000000
          730.250000000000000000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #44228#51221#48324' '#48520#52636' '#44552#50529' '#50900#48324' '#54633#44228
        Color = clWhite
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -19
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 14
      end
      object QRLabel4: TQRLabel
        Left = 6
        Top = 109
        Width = 61
        Height = 22
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          58.208333333333330000
          15.875000000000000000
          288.395833333333300000
          161.395833333333300000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #48512'    '#49436' :'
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
      object QRLabel8: TQRLabel
        Left = 929
        Top = 109
        Width = 37
        Height = 22
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          58.208333333333330000
          2457.979166666667000000
          288.395833333333300000
          97.895833333333330000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = 'PAGE :'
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
      object QRSysData3: TQRSysData
        Left = 980
        Top = 109
        Width = 43
        Height = 22
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          58.208333333333330000
          2592.916666666667000000
          288.395833333333300000
          113.770833333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        Color = clWhite
        Data = qrsPageNumber
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        Transparent = False
        FontSize = 9
      end
      object QRLabel6: TQRLabel
        Left = 140
        Top = 109
        Width = 57
        Height = 22
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          58.208333333333330000
          370.416666666666700000
          288.395833333333300000
          150.812500000000000000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = 'QRLabel6'
        Color = clWhite
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        OnPrint = QRLabel6Print
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRLabel21: TQRLabel
        Left = 71
        Top = 109
        Width = 64
        Height = 22
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          58.208333333333330000
          187.854166666666700000
          288.395833333333300000
          169.333333333333300000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = 'QRLabel21'
        Color = clWhite
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        OnPrint = QRLabel21Print
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
    end
    object DetailBand1: TQRBand
      Left = 38
      Top = 201
      Width = 1047
      Height = 26
      Frame.Color = clBlack
      Frame.DrawTop = False
      Frame.DrawBottom = False
      Frame.DrawLeft = False
      Frame.DrawRight = False
      AfterPrint = DetailBand1AfterPrint
      AlignToBottom = False
      BeforePrint = DetailBand1BeforePrint
      Color = clWhite
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        68.791666666666670000
        2770.187500000000000000)
      BandType = rbDetail
      object QRDBText4: TQRDBText
        Left = 2
        Top = 6
        Width = 60
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          5.291666666666667000
          15.875000000000000000
          158.750000000000000000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = adoquery
        DataField = 'ACCT_NM'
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
      object QRDBText6: TQRDBText
        Left = 65
        Top = 6
        Width = 81
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          171.979166666666700000
          15.875000000000000000
          214.312500000000000000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = adoquery
        DataField = 'DEPT_NM'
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
      object OUTSUM_MONY1: TQRDBText
        Left = 149
        Top = 6
        Width = 65
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          394.229166666666700000
          15.875000000000000000
          171.979166666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = adoquery
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548#52404
        Font.Style = []
        Mask = '#,##0'
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object OUTSUM_MONY2: TQRDBText
        Left = 215
        Top = 6
        Width = 65
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          568.854166666666700000
          15.875000000000000000
          171.979166666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = adoquery
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548#52404
        Font.Style = []
        Mask = '#,##0'
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object OUTSUM_MONY3: TQRDBText
        Left = 283
        Top = 6
        Width = 65
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          748.770833333333300000
          15.875000000000000000
          171.979166666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = adoquery
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548#52404
        Font.Style = []
        Mask = '#,##0'
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object OUTSUM_MONY4: TQRDBText
        Left = 351
        Top = 6
        Width = 65
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          928.687500000000000000
          15.875000000000000000
          171.979166666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = adoquery
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548#52404
        Font.Style = []
        Mask = '#,##0'
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object OUTSUM_MONY5: TQRDBText
        Left = 421
        Top = 6
        Width = 65
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          1113.895833333333000000
          15.875000000000000000
          171.979166666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = adoquery
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548#52404
        Font.Style = []
        Mask = '#,##0'
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object OUTSUM_MONY6: TQRDBText
        Left = 491
        Top = 6
        Width = 65
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          1299.104166666667000000
          15.875000000000000000
          171.979166666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = adoquery
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548#52404
        Font.Style = []
        Mask = '#,##0'
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object OUTSUM_MONY7: TQRDBText
        Left = 560
        Top = 6
        Width = 65
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          1481.666666666667000000
          15.875000000000000000
          171.979166666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = adoquery
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548#52404
        Font.Style = []
        Mask = '#,##0'
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object OUTSUM_MONY8: TQRDBText
        Left = 628
        Top = 6
        Width = 65
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          1661.583333333333000000
          15.875000000000000000
          171.979166666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = adoquery
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548#52404
        Font.Style = []
        Mask = '#,##0'
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object OUTSUM_MONY9: TQRDBText
        Left = 696
        Top = 6
        Width = 65
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          1841.500000000000000000
          15.875000000000000000
          171.979166666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = adoquery
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548#52404
        Font.Style = []
        Mask = '#,##0'
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object OUTSUM_MONY10: TQRDBText
        Left = 764
        Top = 6
        Width = 65
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          2021.416666666667000000
          15.875000000000000000
          171.979166666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = adoquery
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548#52404
        Font.Style = []
        Mask = '#,##0'
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object OUTSUM_MONY11: TQRDBText
        Left = 831
        Top = 6
        Width = 65
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          2198.687500000000000000
          15.875000000000000000
          171.979166666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = adoquery
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548#52404
        Font.Style = []
        Mask = '#,##0'
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object OUTSUM_MONY12: TQRDBText
        Left = 897
        Top = 6
        Width = 65
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          2373.312500000000000000
          15.875000000000000000
          171.979166666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = adoquery
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548#52404
        Font.Style = []
        Mask = '#,##0'
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object QRDBText1: TQRDBText
        Left = 969
        Top = 6
        Width = 70
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          2563.812500000000000000
          15.875000000000000000
          185.208333333333300000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = adoquery
        DataField = 'DSUM'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        Mask = '#,##0'
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
    end
    object PageFooterBand1: TQRBand
      Left = 38
      Top = 228
      Width = 1047
      Height = 1
      Frame.Color = clBlack
      Frame.DrawTop = False
      Frame.DrawBottom = False
      Frame.DrawLeft = False
      Frame.DrawRight = False
      AfterPrint = PageFooterBand1AfterPrint
      AlignToBottom = False
      Color = clWhite
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        2.645833333333333000
        2770.187500000000000000)
      BandType = rbPageFooter
      object QRShape4: TQRShape
        Left = 0
        Top = 1
        Width = 1047
        Height = 1
        Frame.Color = clBlack
        Frame.DrawTop = True
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          2.645833333333333000
          0.000000000000000000
          2.645833333333333000
          2770.187500000000000000)
        Pen.Width = 3
        Shape = qrsHorLine
        VertAdjust = 0
      end
    end
    object QRBand1: TQRBand
      Left = 38
      Top = 227
      Width = 1047
      Height = 1
      Frame.Color = clBlack
      Frame.DrawTop = False
      Frame.DrawBottom = False
      Frame.DrawLeft = False
      Frame.DrawRight = False
      AlignToBottom = False
      Color = clWhite
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        2.645833333333333000
        2770.187500000000000000)
      BandType = rbGroupFooter
      object QRShape2: TQRShape
        Left = 0
        Top = 0
        Width = 1047
        Height = 1
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          2.645833333333333000
          0.000000000000000000
          0.000000000000000000
          2770.187500000000000000)
        Shape = qrsHorLine
        VertAdjust = 0
      end
    end
    object QRGroup1: TQRGroup
      Left = 38
      Top = 201
      Width = 1047
      Height = 0
      Frame.Color = clBlack
      Frame.DrawTop = False
      Frame.DrawBottom = False
      Frame.DrawLeft = False
      Frame.DrawRight = False
      AlignToBottom = False
      BeforePrint = QRGroup1BeforePrint
      Color = clWhite
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        0.000000000000000000
        2770.187500000000000000)
      Expression = 'adoquery.ACCT_CD'
      FooterBand = QRBand1
      Master = QuickRep1
      ReprintOnNewPage = False
    end
    object QRBand2: TQRBand
      Left = 38
      Top = 177
      Width = 1047
      Height = 24
      Frame.Color = clBlack
      Frame.DrawTop = False
      Frame.DrawBottom = False
      Frame.DrawLeft = False
      Frame.DrawRight = False
      AlignToBottom = False
      Color = clWhite
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        63.500000000000000000
        2770.187500000000000000)
      BandType = rbColumnHeader
      object QRLabel13: TQRLabel
        Left = 970
        Top = 6
        Width = 70
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          2566.458333333333000000
          15.875000000000000000
          185.208333333333300000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #52509#54633#44228
        Color = clWhite
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = True
        WordWrap = True
        FontSize = 10
      end
      object SQLDT12: TQRLabel
        Left = 902
        Top = 6
        Width = 65
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          2386.541666666667000000
          15.875000000000000000
          171.979166666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = 'SQLDT12'
        Color = clWhite
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        Transparent = True
        WordWrap = True
        FontSize = 9
      end
      object SQLDT11: TQRLabel
        Left = 834
        Top = 6
        Width = 65
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          2206.625000000000000000
          15.875000000000000000
          171.979166666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = 'SQLDT11'
        Color = clWhite
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        Transparent = True
        WordWrap = True
        FontSize = 9
      end
      object SQLDT10: TQRLabel
        Left = 766
        Top = 6
        Width = 65
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          2026.708333333333000000
          15.875000000000000000
          171.979166666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = 'SQLDT10'
        Color = clWhite
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        Transparent = True
        WordWrap = True
        FontSize = 9
      end
      object SQLDT9: TQRLabel
        Left = 698
        Top = 6
        Width = 65
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          1846.791666666667000000
          15.875000000000000000
          171.979166666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = 'SQLDT9'
        Color = clWhite
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        Transparent = True
        WordWrap = True
        FontSize = 9
      end
      object SQLDT8: TQRLabel
        Left = 630
        Top = 6
        Width = 65
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          1666.875000000000000000
          15.875000000000000000
          171.979166666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = 'SQLDT8'
        Color = clWhite
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        Transparent = True
        WordWrap = True
        FontSize = 9
      end
      object SQLDT7: TQRLabel
        Left = 561
        Top = 6
        Width = 65
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          1484.312500000000000000
          15.875000000000000000
          171.979166666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = 'SQLDT7'
        Color = clWhite
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        Transparent = True
        WordWrap = True
        FontSize = 9
      end
      object SQLDT6: TQRLabel
        Left = 492
        Top = 6
        Width = 65
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          1301.750000000000000000
          15.875000000000000000
          171.979166666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = 'SQLDT6'
        Color = clWhite
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        Transparent = True
        WordWrap = True
        FontSize = 9
      end
      object SQLDT5: TQRLabel
        Left = 423
        Top = 6
        Width = 65
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          1119.187500000000000000
          15.875000000000000000
          171.979166666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = 'SQLDT5'
        Color = clWhite
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        Transparent = True
        WordWrap = True
        FontSize = 9
      end
      object SQLDT4: TQRLabel
        Left = 354
        Top = 6
        Width = 65
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          936.625000000000000000
          15.875000000000000000
          171.979166666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = 'SQLDT4'
        Color = clWhite
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        Transparent = True
        WordWrap = True
        FontSize = 9
      end
      object SQLDT3: TQRLabel
        Left = 285
        Top = 6
        Width = 65
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          754.062500000000000000
          15.875000000000000000
          171.979166666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = 'SQLDT3'
        Color = clWhite
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        Transparent = True
        WordWrap = True
        FontSize = 9
      end
      object SQLDT2: TQRLabel
        Left = 216
        Top = 6
        Width = 65
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          571.500000000000000000
          15.875000000000000000
          171.979166666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = 'SQLDT2'
        Color = clWhite
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        Transparent = True
        WordWrap = True
        FontSize = 9
      end
      object SQLDT1: TQRLabel
        Left = 148
        Top = 6
        Width = 65
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          391.583333333333300000
          15.875000000000000000
          171.979166666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = 'SQLDT1'
        Color = clWhite
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        Transparent = True
        WordWrap = True
        FontSize = 9
      end
      object QRLabel10: TQRLabel
        Left = 69
        Top = 6
        Width = 75
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          182.562500000000000000
          15.875000000000000000
          198.437500000000000000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #48512#49436#47749
        Color = clWhite
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        Transparent = True
        WordWrap = True
        FontSize = 10
      end
      object QRLabel9: TQRLabel
        Left = 3
        Top = 6
        Width = 55
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          7.937500000000000000
          15.875000000000000000
          145.520833333333300000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #44228#51221
        Color = clWhite
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        Transparent = True
        WordWrap = True
        FontSize = 10
      end
      object QRShape1: TQRShape
        Left = 0
        Top = 1
        Width = 1047
        Height = 1
        Frame.Color = clBlack
        Frame.DrawTop = True
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          2.645833333333333000
          0.000000000000000000
          2.645833333333333000
          2770.187500000000000000)
        Pen.Width = 3
        Shape = qrsHorLine
        VertAdjust = 0
      end
      object QRShape3: TQRShape
        Left = 0
        Top = 22
        Width = 1047
        Height = 1
        Frame.Color = clBlack
        Frame.DrawTop = True
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          2.645833333333333000
          0.000000000000000000
          58.208333333333330000
          2770.187500000000000000)
        Pen.Width = 3
        Shape = qrsHorLine
        VertAdjust = 0
      end
    end
  end
  object adoquery: TADOQuery
    Connection = DM0.ADOConnection1
    Parameters = <>
    SQL.Strings = (
      'SELECT C.ACCT_CD ACCT_CD, E.ACCT_NM     ACCT_NM'
      '  ,  F.DEPT_NM     DEPT_NM, "00" etc'
      '  , SUM(case when SUBSTRING(B.TOUT_DTE, 1, 7) = "2022-05" then'
      
        '          case when B.TOUT_CLS="C" THEN 0 ELSE A.QTY * floor(D.A' +
        'VE_PRC) END else 0 end)   "2022-05"'
      '  , SUM(case when SUBSTRING(B.TOUT_DTE, 1, 7) = "2022-06" then'
      
        '          case when B.TOUT_CLS="C" THEN 0 ELSE A.QTY * floor(D.A' +
        'VE_PRC) END else 0 end)   "2022-06"'
      '  , SUM(case when SUBSTRING(B.TOUT_DTE, 1, 7) = "2022-07" then'
      
        '          case when B.TOUT_CLS="C" THEN 0 ELSE A.QTY * floor(D.A' +
        'VE_PRC) END else 0 end)   "2022-07"'
      '  , SUM(case when SUBSTRING(B.TOUT_DTE, 1, 7) = "2022-08" then'
      
        '          case when B.TOUT_CLS="C" THEN 0 ELSE A.QTY * floor(D.A' +
        'VE_PRC) END else 0 end)   "2022-08"'
      '  , SUM(case when SUBSTRING(B.TOUT_DTE, 1, 7) = "2022-09" then'
      
        '          case when B.TOUT_CLS="C" THEN 0 ELSE A.QTY * floor(D.A' +
        'VE_PRC) END else 0 end)   "2022-09"'
      '  , SUM(case when SUBSTRING(B.TOUT_DTE, 1, 7) = "2022-10" then'
      
        '          case when B.TOUT_CLS="C" THEN 0 ELSE A.QTY * floor(D.A' +
        'VE_PRC) END else 0 end)   "2022-10"'
      '  , SUM(case when SUBSTRING(B.TOUT_DTE, 1, 7) = "2022-11" then'
      
        '          case when B.TOUT_CLS="C" THEN 0 ELSE A.QTY * floor(D.A' +
        'VE_PRC) END else 0 end)   "2022-11"'
      '  , SUM(case when SUBSTRING(B.TOUT_DTE, 1, 7) = "2022-12" then'
      
        '          case when B.TOUT_CLS="C" THEN 0 ELSE A.QTY * floor(D.A' +
        'VE_PRC) END else 0 end)   "2022-12"'
      '  , SUM(case when SUBSTRING(B.TOUT_DTE, 1, 7) = "2023-01" then'
      
        '          case when B.TOUT_CLS="C" THEN 0 ELSE A.QTY * floor(D.A' +
        'VE_PRC) END else 0 end)   "2023-01"'
      '  , SUM(case when SUBSTRING(B.TOUT_DTE, 1, 7) = "2023-02" then'
      
        '          case when B.TOUT_CLS="C" THEN 0 ELSE A.QTY * floor(D.A' +
        'VE_PRC) END else 0 end)   "2023-02"'
      '  , SUM(case when SUBSTRING(B.TOUT_DTE, 1, 7) = "2023-03" then'
      
        '          case when B.TOUT_CLS="C" THEN 0 ELSE A.QTY * floor(D.A' +
        'VE_PRC) END else 0 end)   "2023-03"'
      '  , SUM(case when SUBSTRING(B.TOUT_DTE, 1, 7) = "2023-04" then'
      
        '          case when B.TOUT_CLS="C" THEN 0 ELSE A.QTY * floor(D.A' +
        'VE_PRC) END else 0 end)   "2023-04"'
      '  , SUM(A.QTY * floor(D.AVE_PRC)) DSUM'
      
        'FROM GEMDPODT A, GEMDPOCT B, GEMTCDIT C, GCCACCTT E, CCDEPART F,' +
        ' GEMAVPRT D'
      'WHERE A.TOUT_CLS     = B.TOUT_CLS'
      '  AND A.DEPT_CD      = B.DEPT_CD'
      '  AND A.YR           = B.YR'
      '  AND A.SEQ          = B.SEQ'
      '  AND A.ASSET_CLS    = C.ASSET_CLS'
      '  AND A.MTR_CD       = C.MTR_CD'
      '  AND A.MTR_SUBCD    = C.MTR_SUBCD'
      '  AND C.BUY_REQ_YN   = "Y"'
      '  AND B.RECE_DEPT_CD = F.DEPT_CD'
      '  AND C.ACCT_CD      = E.ACCT_CD'
      '  AND B.TOUT_DTE  BETWEEN "2022-05-01" AND "2023-04-99"'
      '  AND D.OCC_DTE      = B.TOUT_DTE'
      '  AND D.ASSET_CLS    = C.ASSET_CLS'
      '  AND D.MTR_CD       = C.MTR_CD'
      '  AND D.MTR_SUBCD    = C.MTR_SUBCD'
      'GROUP BY C.ACCT_CD, E.ACCT_NM, F.DEPT_NM, B.RECE_DEPT_CD'
      'UNION ALL'
      'SELECT C.ACCT_CD ACCOUNT_CD, E.ACCT_NM    ACCT_NM'
      '  ,  "'#50900#48324' '#49548#44228'" DEPT_NM, "99" etc'
      '  , SUM(case when SUBSTRING(B.TOUT_DTE, 1, 7) = "2022-05" then'
      
        '          case when B.TOUT_CLS="C" THEN 0 ELSE A.QTY * floor(D.A' +
        'VE_PRC) END else 0 end)   "2022-05"'
      '  , SUM(case when SUBSTRING(B.TOUT_DTE, 1, 7) = "2022-06" then'
      
        '          case when B.TOUT_CLS="C" THEN 0 ELSE A.QTY * floor(D.A' +
        'VE_PRC) END else 0 end)   "2022-06"'
      '  , SUM(case when SUBSTRING(B.TOUT_DTE, 1, 7) = "2022-07" then'
      
        '          case when B.TOUT_CLS="C" THEN 0 ELSE A.QTY * floor(D.A' +
        'VE_PRC) END else 0 end)   "2022-07"'
      '  , SUM(case when SUBSTRING(B.TOUT_DTE, 1, 7) = "2022-08" then'
      
        '          case when B.TOUT_CLS="C" THEN 0 ELSE A.QTY * floor(D.A' +
        'VE_PRC) END else 0 end)   "2022-08"'
      '  , SUM(case when SUBSTRING(B.TOUT_DTE, 1, 7) = "2022-09" then'
      
        '          case when B.TOUT_CLS="C" THEN 0 ELSE A.QTY * floor(D.A' +
        'VE_PRC) END else 0 end)   "2022-09"'
      '  , SUM(case when SUBSTRING(B.TOUT_DTE, 1, 7) = "2022-10" then'
      
        '          case when B.TOUT_CLS="C" THEN 0 ELSE A.QTY * floor(D.A' +
        'VE_PRC) END else 0 end)   "2022-10"'
      '  , SUM(case when SUBSTRING(B.TOUT_DTE, 1, 7) = "2022-11" then'
      
        '          case when B.TOUT_CLS="C" THEN 0 ELSE A.QTY * floor(D.A' +
        'VE_PRC) END else 0 end)   "2022-11"'
      '  , SUM(case when SUBSTRING(B.TOUT_DTE, 1, 7) = "2022-12" then'
      
        '          case when B.TOUT_CLS="C" THEN 0 ELSE A.QTY * floor(D.A' +
        'VE_PRC) END else 0 end)   "2022-12"'
      '  , SUM(case when SUBSTRING(B.TOUT_DTE, 1, 7) = "2023-01" then'
      
        '          case when B.TOUT_CLS="C" THEN 0 ELSE A.QTY * floor(D.A' +
        'VE_PRC) END else 0 end)   "2023-01"'
      '  , SUM(case when SUBSTRING(B.TOUT_DTE, 1, 7) = "2023-02" then'
      
        '          case when B.TOUT_CLS="C" THEN 0 ELSE A.QTY * floor(D.A' +
        'VE_PRC) END else 0 end)   "2023-02"'
      '  , SUM(case when SUBSTRING(B.TOUT_DTE, 1, 7) = "2023-03" then'
      
        '          case when B.TOUT_CLS="C" THEN 0 ELSE A.QTY * floor(D.A' +
        'VE_PRC) END else 0 end)   "2023-03"'
      '  , SUM(case when SUBSTRING(B.TOUT_DTE, 1, 7) = "2023-04" then'
      
        '          case when B.TOUT_CLS="C" THEN 0 ELSE A.QTY * floor(D.A' +
        'VE_PRC) END else 0 end)   "2023-04"'
      '  , SUM(A.QTY * floor(D.AVE_PRC)) DSUM'
      
        'FROM GEMDPODT A, GEMDPOCT B, GEMTCDIT C, GCCACCTT E, CCDEPART F,' +
        ' GEMAVPRT D'
      'WHERE A.TOUT_CLS     = B.TOUT_CLS'
      '  AND A.DEPT_CD      = B.DEPT_CD'
      '  AND A.YR           = B.YR'
      '  AND A.SEQ          = B.SEQ'
      '  AND A.ASSET_CLS    = C.ASSET_CLS'
      '  AND A.MTR_CD       = C.MTR_CD'
      '  AND A.MTR_SUBCD    = C.MTR_SUBCD'
      '  AND C.BUY_REQ_YN   = "Y"'
      '  AND B.RECE_DEPT_CD = F.DEPT_CD'
      '  AND C.ACCT_CD      = E.ACCT_CD'
      '  AND B.TOUT_DTE  BETWEEN "2022-05-01" AND "2023-04-99"'
      '  AND D.OCC_DTE      = B.TOUT_DTE'
      '  AND D.ASSET_CLS    = C.ASSET_CLS'
      '  AND D.MTR_CD       = C.MTR_CD'
      '  AND D.MTR_SUBCD    = C.MTR_SUBCD'
      'GROUP BY C.ACCT_CD, E.ACCT_NM--, F.DEPT_NM, B.RECE_DEPT_CD'
      'ORDER BY C.ACCT_CD, etc, DEPT_NM'
      '')
    Left = 948
    Top = 40
    object adoqueryACCT_CD: TStringField
      DisplayLabel = #44228#51221#44284#47785
      FieldName = 'ACCT_CD'
      Size = 9
    end
    object adoqueryACCT_NM: TStringField
      DisplayLabel = #44228#51221#44284#47785#47749
      FieldName = 'ACCT_NM'
      Size = 100
    end
    object adoqueryDEPT_NM: TStringField
      DisplayLabel = #48512#49436#47749
      FieldName = 'DEPT_NM'
      Size = 50
    end
    object adoqueryetc: TStringField
      FieldName = 'etc'
      Visible = False
      Size = 2
    end
    object adoqueryDSDesigner202205: TBCDField
      FieldName = '01'
      Precision = 32
      Size = 2
    end
    object adoqueryDSDesigner202206: TBCDField
      FieldName = '02'
      Precision = 32
      Size = 2
    end
    object adoqueryDSDesigner202207: TBCDField
      FieldName = '03'
      Precision = 32
      Size = 2
    end
    object adoqueryDSDesigner202208: TBCDField
      FieldName = '04'
      Precision = 32
      Size = 2
    end
    object adoqueryDSDesigner202209: TBCDField
      FieldName = '05'
      Precision = 32
      Size = 2
    end
    object adoqueryDSDesigner202210: TBCDField
      FieldName = '06'
      Precision = 32
      Size = 2
    end
    object adoqueryDSDesigner202211: TBCDField
      FieldName = '07'
      Precision = 32
      Size = 2
    end
    object adoqueryDSDesigner202212: TBCDField
      FieldName = '08'
      Precision = 32
      Size = 2
    end
    object adoqueryDSDesigner202301: TBCDField
      FieldName = '09'
      Precision = 32
      Size = 2
    end
    object adoqueryDSDesigner202302: TBCDField
      FieldName = '10'
      Precision = 32
      Size = 2
    end
    object adoqueryDSDesigner202303: TBCDField
      FieldName = '11'
      Precision = 32
      Size = 2
    end
    object adoqueryDSDesigner202304: TBCDField
      FieldName = '12'
      Precision = 32
      Size = 2
    end
    object adoqueryDSUM: TBCDField
      DisplayLabel = #52509#54633#44228
      FieldName = 'DSUM'
      Precision = 32
      Size = 2
    end
  end
end
