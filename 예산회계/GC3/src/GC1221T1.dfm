object GC1221S1: TGC1221S1
  Left = 252
  Top = 78
  Width = 900
  Height = 642
  Caption = 'GC1221S1 '#49688#54364#48156#54665#48512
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
    Left = 24
    Top = 8
    Width = 794
    Height = 1123
    Frame.Color = clBlack
    Frame.DrawTop = True
    Frame.DrawBottom = True
    Frame.DrawLeft = True
    Frame.DrawRight = True
    DataSet = CDSet1
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = #44404#47548#52404
    Font.Style = []
    Functions.Strings = (
      'PAGENUMBER'
      'COLUMNNUMBER'
      'REPORTTITLE'
      'QRSTRINGSBAND1')
    Functions.DATA = (
      '0'
      '0'
      #39#39
      #39#39)
    Options = [FirstPageHeader, LastPageFooter]
    Page.Columns = 1
    Page.Orientation = poPortrait
    Page.PaperSize = A4
    Page.Values = (
      100.000000000000000000
      2970.000000000000000000
      200.000000000000000000
      2100.000000000000000000
      90.000000000000000000
      90.000000000000000000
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
    ReportTitle = #51648#52636#50756#47308#45236#50669
    SnapToGrid = True
    Units = MM
    Zoom = 100
    PrevFormStyle = fsNormal
    PreviewInitialState = wsNormal
    object QRBand4: TQRBand
      Left = 34
      Top = 266
      Width = 726
      Height = 18
      Frame.Color = clBlack
      Frame.DrawTop = True
      Frame.DrawBottom = False
      Frame.DrawLeft = False
      Frame.DrawRight = False
      AlignToBottom = False
      BeforePrint = QRBand4BeforePrint
      Color = clWhite
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        47.625000000000000000
        1920.875000000000000000)
      BandType = rbPageFooter
      object PAGE: TQRLabel
        Left = 350
        Top = 2
        Width = 25
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          926.041666666666700000
          5.291666666666667000
          66.145833333333330000)
        Alignment = taCenter
        AlignToBand = True
        AutoSize = True
        AutoStretch = False
        Caption = 'PAGE'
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
        Caption = '<GC1221S1>'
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
    object QRGroup1: TQRGroup
      Left = 34
      Top = 182
      Width = 726
      Height = 0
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
        0.000000000000000000
        1920.875000000000000000)
      Expression = 'COPY(CDSet1.OG_DTE,1,4)'
      FooterBand = QRBand6
      Master = QuickRep1
      ReprintOnNewPage = False
    end
    object ColumnHeaderBand1: TQRBand
      Left = 34
      Top = 132
      Width = 726
      Height = 27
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
        71.437500000000000000
        1920.875000000000000000)
      BandType = rbColumnHeader
      object QRLabel6: TQRLabel
        Left = 7
        Top = 10
        Width = 64
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          18.520833333333330000
          26.458333333333330000
          169.333333333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #51648#52636#51068#51088':'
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
      object QrDte: TQRDBText
        Left = 74
        Top = 10
        Width = 43
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          195.791666666666700000
          26.458333333333330000
          113.770833333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'OG_DTE'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        OnPrint = QrDtePrint
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object qrl_OgDte: TQRLabel
        Left = 136
        Top = 8
        Width = 64
        Height = 14
        Enabled = False
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          359.833333333333300000
          21.166666666666670000
          169.333333333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = 'qrl_OgDte'
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
    end
    object QRBand1: TQRBand
      Left = 34
      Top = 76
      Width = 726
      Height = 56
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
        148.166666666666700000
        1920.875000000000000000)
      BandType = rbTitle
      object QRLabel1: TQRLabel
        Left = 296
        Top = 3
        Width = 133
        Height = 22
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          58.208333333333330000
          783.166666666666700000
          7.937500000000000000
          351.895833333333400000)
        Alignment = taCenter
        AlignToBand = True
        AutoSize = True
        AutoStretch = False
        Caption = #51648#52636#50756#47308#45236#50669
        Color = clWhite
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -21
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 16
      end
    end
    object QRBand2: TQRBand
      Left = 34
      Top = 182
      Width = 726
      Height = 21
      Frame.Color = clBlack
      Frame.DrawTop = False
      Frame.DrawBottom = True
      Frame.DrawLeft = False
      Frame.DrawRight = False
      AlignToBottom = False
      Color = clWhite
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        55.562500000000000000
        1920.875000000000000000)
      BandType = rbDetail
      object QRDBText3: TQRDBText
        Left = 4
        Top = 4
        Width = 203
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          10.583333333333330000
          10.583333333333330000
          537.104166666666700000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'VENDOR_NM'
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
      object QRDBText4: TQRDBText
        Left = 496
        Top = 4
        Width = 140
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          1312.333333333333000000
          10.583333333333330000
          370.416666666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'MONY'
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
      object QRDBText5: TQRDBText
        Left = 215
        Top = 4
        Width = 232
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          568.854166666666700000
          10.583333333333330000
          613.833333333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'TEXT'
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
      object QRShape6: TQRShape
        Left = 211
        Top = -1
        Width = 1
        Height = 23
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          60.854166666666670000
          558.270833333333300000
          -2.645833333333333000
          2.645833333333333000)
        Shape = qrsRectangle
        VertAdjust = 0
      end
      object QRShape7: TQRShape
        Left = 490
        Top = -1
        Width = 1
        Height = 23
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          60.854166666666670000
          1296.458333333333000000
          -2.645833333333333000
          2.645833333333333000)
        Shape = qrsRectangle
        VertAdjust = 0
      end
      object QRShape8: TQRShape
        Left = 643
        Top = -1
        Width = 1
        Height = 23
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          60.854166666666670000
          1701.270833333333000000
          -2.645833333333333000
          2.645833333333333000)
        Shape = qrsRectangle
        VertAdjust = 0
      end
      object QRShape5: TQRShape
        Left = 451
        Top = -1
        Width = 1
        Height = 23
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          60.854166666666670000
          1193.270833333333000000
          -2.645833333333333000
          2.645833333333333000)
        Shape = qrsRectangle
        VertAdjust = 0
      end
      object QRDBText6: TQRDBText
        Left = 455
        Top = 4
        Width = 32
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          1203.854166666667000000
          10.583333333333330000
          84.666666666666670000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'CNT'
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
      object QRDBText7: TQRDBText
        Left = 650
        Top = 4
        Width = 69
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          1719.791666666667000000
          10.583333333333330000
          182.562500000000000000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'EXCG_DTE'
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
    end
    object ChildBand1: TQRChildBand
      Left = 34
      Top = 159
      Width = 726
      Height = 23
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
        60.854166666666670000
        1920.875000000000000000)
      ParentBand = ColumnHeaderBand1
      object QRLabel11: TQRLabel
        Left = 9
        Top = 5
        Width = 37
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          23.812500000000000000
          13.229166666666670000
          97.895833333333330000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #51648#52636#52376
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
      object QRLabel12: TQRLabel
        Left = 551
        Top = 5
        Width = 25
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          1457.854166666667000000
          13.229166666666670000
          66.145833333333330000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #44552#50529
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
      object QRLabel13: TQRLabel
        Left = 217
        Top = 5
        Width = 25
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          574.145833333333300000
          13.229166666666670000
          66.145833333333330000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #54408#47749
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
      object QRShape1: TQRShape
        Left = 211
        Top = 0
        Width = 1
        Height = 22
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          58.208333333333330000
          558.270833333333300000
          0.000000000000000000
          2.645833333333333000)
        Shape = qrsRectangle
        VertAdjust = 0
      end
      object QRShape2: TQRShape
        Left = 490
        Top = 0
        Width = 1
        Height = 22
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          58.208333333333330000
          1296.458333333333000000
          0.000000000000000000
          2.645833333333333000)
        Shape = qrsRectangle
        VertAdjust = 0
      end
      object QRShape3: TQRShape
        Left = 643
        Top = 0
        Width = 1
        Height = 22
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          58.208333333333330000
          1701.270833333333000000
          0.000000000000000000
          2.645833333333333000)
        Shape = qrsRectangle
        VertAdjust = 0
      end
      object QRShape4: TQRShape
        Left = 451
        Top = 0
        Width = 1
        Height = 22
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          58.208333333333330000
          1193.270833333333000000
          0.000000000000000000
          2.645833333333333000)
        Shape = qrsRectangle
        VertAdjust = 0
      end
      object QRLabel4: TQRLabel
        Left = 459
        Top = 5
        Width = 25
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          1214.437500000000000000
          13.229166666666670000
          66.145833333333330000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #44148#49688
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
      object QRLabel3: TQRLabel
        Left = 661
        Top = 5
        Width = 49
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          1748.895833333334000000
          13.229166666666670000
          129.645833333333300000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #50756#47308#51068#51088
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
    end
    object QRBand5: TQRBand
      Left = 34
      Top = 266
      Width = 726
      Height = 0
      Frame.Color = clBlack
      Frame.DrawTop = False
      Frame.DrawBottom = False
      Frame.DrawLeft = False
      Frame.DrawRight = False
      AfterPrint = QRBand5AfterPrint
      AlignToBottom = False
      Color = clWhite
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        0.000000000000000000
        1920.875000000000000000)
      BandType = rbSummary
    end
    object QRGroup3: TQRGroup
      Left = 34
      Top = 182
      Width = 726
      Height = 0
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
        0.000000000000000000
        1920.875000000000000000)
      Expression = 'Copy(CDSet1.OG_DTE, 1, 6)'
      FooterBand = QRBand7
      Master = QuickRep1
      ReprintOnNewPage = False
    end
    object QRGroup2: TQRGroup
      Left = 34
      Top = 182
      Width = 726
      Height = 0
      Frame.Color = clBlack
      Frame.DrawTop = False
      Frame.DrawBottom = False
      Frame.DrawLeft = False
      Frame.DrawRight = False
      AlignToBottom = False
      Color = clWhite
      ForceNewColumn = False
      ForceNewPage = True
      Size.Values = (
        0.000000000000000000
        1920.875000000000000000)
      Expression = 'CDSet1.OG_DTE'
      FooterBand = QRBand8
      Master = QuickRep1
      ReprintOnNewPage = False
    end
    object QRBand7: TQRBand
      Left = 34
      Top = 224
      Width = 726
      Height = 21
      Frame.Color = clBlack
      Frame.DrawTop = False
      Frame.DrawBottom = True
      Frame.DrawLeft = False
      Frame.DrawRight = False
      AlignToBottom = False
      Color = clWhite
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        55.562500000000000000
        1920.875000000000000000)
      BandType = rbGroupFooter
      object QRLabel2: TQRLabel
        Left = 401
        Top = 3
        Width = 49
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          1060.979166666667000000
          7.937500000000000000
          129.645833333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #50900#44228#44552#50529
        Color = 14342874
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
      object QRExpr1: TQRExpr
        Left = 496
        Top = 3
        Width = 140
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          1312.333333333333000000
          7.937500000000000000
          370.416666666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        Color = 14342874
        ParentFont = False
        ResetAfterPrint = True
        Transparent = False
        WordWrap = True
        Expression = 'SUM(CDSet1.MONY)'
        Mask = '\#,##0'
        FontSize = 9
      end
      object QRExpr4: TQRExpr
        Left = 455
        Top = 3
        Width = 32
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          1203.854166666667000000
          7.937500000000000000
          84.666666666666670000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        Color = 14342874
        ParentFont = False
        ResetAfterPrint = True
        Transparent = False
        WordWrap = True
        Expression = 'SUM(CDSet1.CNT)'
        FontSize = 9
      end
    end
    object QRBand6: TQRBand
      Left = 34
      Top = 245
      Width = 726
      Height = 21
      Frame.Color = clBlack
      Frame.DrawTop = False
      Frame.DrawBottom = True
      Frame.DrawLeft = False
      Frame.DrawRight = False
      AlignToBottom = False
      Color = clWhite
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        55.562500000000000000
        1920.875000000000000000)
      BandType = rbGroupFooter
      object QRExpr2: TQRExpr
        Left = 455
        Top = 3
        Width = 32
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          1203.854166666667000000
          7.937500000000000000
          84.666666666666670000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        Color = 14342874
        ParentFont = False
        ResetAfterPrint = True
        Transparent = False
        WordWrap = True
        Expression = 'SUM(CDSet1.CNT)'
        FontSize = 9
      end
      object QRExpr3: TQRExpr
        Left = 496
        Top = 3
        Width = 140
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          1312.333333333333000000
          7.937500000000000000
          370.416666666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        Color = 14342874
        ParentFont = False
        ResetAfterPrint = True
        Transparent = False
        WordWrap = True
        Expression = 'SUM(CDSet1.MONY)'
        Mask = '\#,##0'
        FontSize = 9
      end
      object QRLabel5: TQRLabel
        Left = 401
        Top = 3
        Width = 49
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          1060.979166666667000000
          7.937500000000000000
          129.645833333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #45380#44228#44552#50529
        Color = 14342874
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
    end
    object QRBand8: TQRBand
      Left = 34
      Top = 203
      Width = 726
      Height = 21
      Frame.Color = clBlack
      Frame.DrawTop = False
      Frame.DrawBottom = True
      Frame.DrawLeft = False
      Frame.DrawRight = False
      AlignToBottom = False
      Color = clWhite
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        55.562500000000000000
        1920.875000000000000000)
      BandType = rbGroupFooter
      object QRLabel7: TQRLabel
        Left = 401
        Top = 3
        Width = 49
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          1060.979166666667000000
          7.937500000000000000
          129.645833333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #51068#44228#44552#50529
        Color = 14342874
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
      object QRExpr5: TQRExpr
        Left = 496
        Top = 3
        Width = 140
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          1312.333333333333000000
          7.937500000000000000
          370.416666666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        Color = 14342874
        ParentFont = False
        ResetAfterPrint = True
        Transparent = False
        WordWrap = True
        Expression = 'SUM(CDSet1.MONY)'
        Mask = '\#,##0'
        FontSize = 9
      end
      object QRExpr6: TQRExpr
        Left = 455
        Top = 3
        Width = 32
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          1203.854166666667000000
          7.937500000000000000
          84.666666666666670000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        Color = 14342874
        ParentFont = False
        ResetAfterPrint = True
        Transparent = False
        WordWrap = True
        Expression = 'SUM(CDSet1.CNT)'
        FontSize = 9
      end
    end
  end
  object CDSet1: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    CursorType = ctStatic
    Parameters = <
      item
        Name = 'iOG_DTE1'
        DataType = ftString
        Size = -1
        Value = ''
      end
      item
        Name = 'iOG_DTE2'
        DataType = ftString
        Size = -1
        Value = ''
      end
      item
        Name = 'iCHECK_NO1'
        DataType = ftString
        Size = -1
        Value = ''
      end
      item
        Name = 'iCHECK_NO2'
        DataType = ftString
        Size = -1
        Value = ''
      end
      item
        Name = 'iFIS_DTE1'
        DataType = ftString
        Size = -1
        Value = ''
      end
      item
        Name = 'iFIS_DTE2'
        DataType = ftString
        Size = -1
        Value = ''
      end
      item
        Name = 'iCHECK_NO3'
        DataType = ftString
        Size = -1
        Value = ''
      end
      item
        Name = 'iCHECK_NO4'
        DataType = ftString
        Size = -1
        Value = ''
      end>
    SQL.Strings = (
      '   select    a.CHECK_NO  '#9#9'CHECK_NO,'
      #9'         a.EXCG_DTE'#9#9#9'EXCG_DTE,'
      '             a.COMP_YN  '#9#9'COMP_YN,'
      '             a.OG_DTE        '#9'OG_DTE,'
      
        '             case max(a.BIL_CD) WHEN '#39'1'#39' THEN (case count(*) WHE' +
        'N 1 THEN max(b.VENDOR_NM) else max(b.VENDOR_NM)+'#39' '#50808' '#39'+CONVERT(VA' +
        'RCHAR(5), COUNT(*)-1)+'#39#44148#39' END) '
      
        '                                WHEN '#39'2'#39' THEN (case count(*) WHE' +
        'N 1 THEN max(c.DEPT_NM)   else max(c.DEPT_NM)  +'#39' '#50808' '#39'+CONVERT(VA' +
        'RCHAR(5), COUNT(*)-1)+'#39#44148#39' END)'
      #9#9#9#9'                WHEN '#39'3'#39' THEN max(a.VENDOR_CD)'
      
        '                                WHEN '#39'4'#39' THEN max(d.CODNAME) END' +
        '  VENDOR_NM,'
      '             sum(a.MONY)      '#9'MONY,'
      '             max(a.TEXT)'#9'   '#9'TEXT,'
      '             COUNT(*)'#9#9#9'CNT'#9#9
      '     from'
      '       ('
      '           select CHECK_NO          CHECK_NO,'
      '                  COMP_YN '#9'        COMP_YN,'
      '                  EXCG_DTE'#9'        EXCG_DTE,'
      '                  MAX(TEXT)'#9'        TEXT,'
      '                  OG_DTE            OG_DTE,'
      
        '                  SUM(ISNULL(MONY,0)-ISNULL(DELAY_MONY,0))  '#9'MON' +
        'Y,'
      '                  MAX(VENDOR_CD)    VENDOR_CD,'
      #9'              '#39'1'#39'             '#9'BIL_CD, '
      
        '                  CONVERT(VARCHAR(5), COUNT(CHECK_NO))  '#9#9'COUNTS' +
        ','
      '                  '#39#39#9'            SEQNO'
      '             from GCSLNPYT'
      '            where OG_DTE   between :iOG_DTE1 AND :iOG_DTE2'
      '              and CHECK_NO between :iCHECK_NO1 AND :iCHECK_NO2'
      '              and COMP_YN = '#39'M'#39
      '            group by CHECK_NO, COMP_YN, EXCG_DTE, OG_DTE'
      '            UNION'
      '           select CHECK_NO          CHECK_NO,'
      '                  '#39'D'#39'               COMP_YN,'
      '                  EXCG_DTE'#9'       '#9'EXCG_DTE,'
      '                  max(TITLE)        TEXT,'
      '                  FIS_DTE         '#9'OG_DTE,'
      '                  SUM(C_MONY)       MONY,'
      '                  MAX(VENDOR)       VENDOR_CD,'
      '                  BIL_CD'#9'       '#9'BIL_CD,'
      
        '                  CONVERT(VARCHAR(5), COUNT(CHECK_NO))    '#9'COUNT' +
        'S,'
      '                  FIS_DTE+SLP_CD+BIL_NO'#9'SEQNO'
      '             from GCSLIPFT'
      '            where SLP_CD  = '#39'2'#39' '
      '              and FIS_DTE  between :iFIS_DTE1 AND :iFIS_DTE2'
      '              and SLP_ACT_CD >= '#39'7'#39
      '              and CHECK_NO between :iCHECK_NO3 AND :iCHECK_NO4'
      '              and ACCT_CD = '#39'11113'#39
      '              and C_MONY > 0'
      
        '            group by CHECK_NO, EXCG_DTE, FIS_DTE, BIL_CD, FIS_DT' +
        'E+SLP_CD+BIL_NO, FIS_DTE'
      '       ) a, '
      '       ('
      '           select a.VENDOR_CD, '
      '                  a.VENDOR_NM, '
      '                  a.BIZSNO, '
      
        '                  Str_replace(b.CODNAME,'#39#51008#54665#39','#39#39')+'#39' '#39'+a.ACCNO   A' +
        'CCNO, '
      '                  a.PRESI, '
      '                  a.PHONE1'
      
        '             from GEVNDIFT  a, (SELECT CCD, CODNAME FROM CCCODES' +
        'T WHERE CODEGUBN = '#39'107'#39') b'
      '            where ISNULL(a.VALID, '#39'Y'#39') <> '#39'N'#39
      '              and a.BNK_CD *= b.CCD'
      '       ) b, CCDEPART c, '
      '       ('
      '           select CCD, CODNAME '
      '             from CCCODEST'
      '            where CODEGUBN = '#39'107'#39
      '       ) d'
      ' where a.VENDOR_CD *= b.BIZSNO'
      '   and a.VENDOR_CD *= c.DEPT_CD'
      '   and a.VENDOR_CD *= d.CCD'
      ' group by a.COMP_YN, a.OG_DTE, a.CHECK_NO, a.EXCG_DTE')
    Left = 24
    Top = 32
    object CDSet1CHECK_NO: TStringField
      FieldName = 'CHECK_NO'
      Size = 8
    end
    object CDSet1EXCG_DTE: TStringField
      FieldName = 'EXCG_DTE'
      EditMask = '9999-99-99;0;_'
      Size = 8
    end
    object CDSet1COMP_YN: TStringField
      FieldName = 'COMP_YN'
      Size = 1
    end
    object CDSet1OG_DTE: TStringField
      FieldName = 'OG_DTE'
      EditMask = '9999-99-99;0;_'
      Size = 10
    end
    object CDSet1VENDOR_NM: TStringField
      FieldName = 'VENDOR_NM'
      Size = 100
    end
    object CDSet1MONY: TBCDField
      FieldName = 'MONY'
      DisplayFormat = '\##,##0'
      Precision = 32
      Size = 2
    end
    object CDSet1TEXT: TStringField
      FieldName = 'TEXT'
      Size = 100
    end
    object CDSet1CNT: TIntegerField
      FieldName = 'CNT'
      DisplayFormat = '##,##0'
    end
  end
  object CDSet2: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    Parameters = <
      item
        Name = 'iOG_DTE1'
        Size = -1
        Value = Null
      end
      item
        Name = 'iOG_DTE2'
        Size = -1
        Value = Null
      end
      item
        Name = 'iCHECK_NO1'
        Size = -1
        Value = Null
      end
      item
        Name = 'iCHECK_NO2'
        Size = -1
        Value = Null
      end
      item
        Name = 'iFIS_DTE1'
        Size = -1
        Value = Null
      end
      item
        Name = 'iFIS_DTE2'
        Size = -1
        Value = Null
      end
      item
        Name = 'iCHECK_NO3'
        Size = -1
        Value = Null
      end
      item
        Name = 'iCHECK_NO4'
        Size = -1
        Value = Null
      end>
    SQL.Strings = (
      '   select    sum(a.MONY)      '#9'MONY,'
      '             COUNT(*)'#9#9#9'CNT'#9#9
      '     from'
      '       ('
      '           select CHECK_NO             '#9'    CHECK_NO,'
      '                  COMP_YN '#9'       '#9#9'    COMP_YN,'
      '                  EXCG_DTE'#9'       '#9#9'    EXCG_DTE,'
      '                  MAX(TEXT)'#9'       '#9#9'    TEXT,'
      '                  OG_DTE         '#9#9'    OG_DTE,'
      
        '                  SUM(ISNULL(MONY,0)-ISNULL(DELAY_MONY,0))  '#9'MON' +
        'Y,'
      '                  MAX(VENDOR_CD)      '#9'    VENDOR_CD,'
      #9'              '#39'1'#39'             '#9#9'    BIL_CD, '
      '                  CONVERT(VARCHAR(5), COUNT(CHECK_NO))  COUNTS,'
      '                  '#39#39#9'               '#9'    SEQNO'
      '             from GCSLNPYT'
      '            where OG_DTE   between  :iOG_DTE1  and  :iOG_DTE2'
      
        '              and CHECK_NO between  :iCHECK_NO1  and  :iCHECK_NO' +
        '2'
      '              and COMP_YN = '#39'M'#39
      '            group by CHECK_NO, COMP_YN, EXCG_DTE, OG_DTE'
      '            UNION'
      '           select CHECK_NO             '#9'    CHECK_NO,'
      '                  '#39'D'#39'                  '#9'    COMP_YN,'
      '                  EXCG_DTE'#9'       '#9#9'    EXCG_DTE,'
      '                  max(TITLE)           '#9'    TEXT,'
      '                  FIS_DTE         '#9#9'    OG_DTE,'
      '                  SUM(C_MONY)          '#9'    MONY,'
      '                  MAX(VENDOR)          '#9'    VENDOR_CD,'
      '                  BIL_CD'#9'       '#9#9'    BIL_CD,'
      '                  CONVERT(VARCHAR(5), COUNT(CHECK_NO)) '#9'COUNTS,'
      '                  FIS_DTE+SLP_CD+BIL_NO'#9'    SEQNO'
      '             from GCSLIPFT'
      '            where SLP_CD  = '#39'2'#39
      '              and FIS_DTE  between  :iFIS_DTE1  and  :iFIS_DTE2'
      '              and SLP_ACT_CD >= '#39'7'#39
      
        '              and CHECK_NO between  :iCHECK_NO3  and  :iCHECK_NO' +
        '4'
      '              and ACCT_CD = '#39'11113'#39
      '              and C_MONY > 0'
      
        '            group by CHECK_NO, EXCG_DTE, FIS_DTE, BIL_CD, FIS_DT' +
        'E+SLP_CD+BIL_NO, FIS_DTE'
      '       ) a'
      '  where a.OG_DTE IS NOT NULL'
      '')
    Left = 24
    Top = 64
    object CDSet2MONY: TBCDField
      FieldName = 'MONY'
      DisplayFormat = '\##,##0'
      Precision = 32
      Size = 2
    end
    object CDSet2CNT: TIntegerField
      FieldName = 'CNT'
      DisplayFormat = '##,##0'
    end
  end
end
