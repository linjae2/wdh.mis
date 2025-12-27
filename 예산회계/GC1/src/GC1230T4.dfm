object GC1230S4: TGC1230S4
  Left = 57
  Top = 108
  Width = 1345
  Height = 859
  Caption = 'GC1230S4 '#51060#51648#49688#49688#47308' '#44277#51228#45236#50669
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = #44404#47548#52404
  Font.Style = []
  OldCreateOrder = False
  Scaled = False
  OnClose = FormClose
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  PixelsPerInch = 96
  TextHeight = 12
  object QuickRep1: TQuickRep
    Left = 13
    Top = 4
    Width = 1347
    Height = 952
    Frame.Color = clBlack
    Frame.DrawTop = True
    Frame.DrawBottom = True
    Frame.DrawLeft = True
    Frame.DrawRight = True
    DataSet = CDSet1
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -12
    Font.Name = #44404#47548#52404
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
    ReportTitle = #51060#51648#49688#49688#47308' '#44277#51228#45236#50669
    SnapToGrid = True
    Units = MM
    Zoom = 120
    PrevFormStyle = fsNormal
    PreviewInitialState = wsNormal
    object QRPageFooterBand: TQRBand
      Left = 45
      Top = 363
      Width = 1256
      Height = 55
      Frame.Color = clBlack
      Frame.DrawTop = False
      Frame.DrawBottom = False
      Frame.DrawLeft = False
      Frame.DrawRight = False
      AlignToBottom = False
      BeforePrint = QRPageFooterBandBeforePrint
      Color = clWhite
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        121.267361111111100000
        2769.305555555556000000)
      BandType = rbPageFooter
      object QRLabel10: TQRLabel
        Left = 946
        Top = 8
        Width = 80
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          2084.916666666667000000
          18.520833333333340000
          177.270833333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #52636#47141#51068#49884' : '
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 9
      end
      object QRSysData1: TQRSysData
        Left = 1034
        Top = 8
        Width = 209
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          2280.708333333333000000
          18.520833333333340000
          460.375000000000000000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        Data = qrsDateTime
        Transparent = False
        FontSize = 9
      end
      object qrlbl_LoginUser: TQRLabel
        Left = 1034
        Top = 28
        Width = 210
        Height = 16
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          2280.708333333333000000
          60.854166666666680000
          463.020833333333400000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = 'qrlbl_LoginUser'
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 9
      end
      object QRLabel5: TQRLabel
        Left = 946
        Top = 28
        Width = 80
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          2084.916666666667000000
          60.854166666666680000
          177.270833333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #54869' '#51064' '#51088' : '
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 9
      end
    end
    object PageHeaderBand1: TQRBand
      Left = 45
      Top = 45
      Width = 1256
      Height = 62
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
        136.701388888888900000
        2769.305555555556000000)
      BandType = rbPageHeader
      object QRSysData2: TQRSysData
        Left = 518
        Top = 17
        Width = 220
        Height = 30
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = True
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          66.145833333333340000
          1142.118055555556000000
          37.482638888888900000
          485.069444444444500000)
        Alignment = taCenter
        AlignToBand = True
        AutoSize = True
        Color = clWhite
        Data = qrsReportTitle
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -24
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        FontSize = 18
      end
    end
    object QRDetailBand: TQRBand
      Left = 45
      Top = 285
      Width = 1256
      Height = 36
      Frame.Color = clBlack
      Frame.DrawTop = False
      Frame.DrawBottom = True
      Frame.DrawLeft = False
      Frame.DrawRight = False
      AlignToBottom = False
      BeforePrint = QRDetailBandBeforePrint
      Color = clWhite
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        79.375000000000000000
        2769.305555555556000000)
      BandType = rbDetail
      object QRShape6: TQRShape
        Left = 202
        Top = 0
        Width = 1
        Height = 36
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          79.375000000000000000
          444.500000000000000000
          0.000000000000000000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRShape7: TQRShape
        Left = 407
        Top = 0
        Width = 1
        Height = 36
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          79.375000000000000000
          896.937500000000000000
          0.000000000000000000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRShape8: TQRShape
        Left = 616
        Top = 0
        Width = 1
        Height = 36
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          79.375000000000000000
          1357.312500000000000000
          0.000000000000000000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRShape9: TQRShape
        Left = 824
        Top = 0
        Width = 1
        Height = 36
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          79.375000000000000000
          1817.687500000000000000
          0.000000000000000000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRShape10: TQRShape
        Left = 1033
        Top = 0
        Width = 1
        Height = 36
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          79.375000000000000000
          2278.062500000000000000
          0.000000000000000000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRDBText4: TQRDBText
        Left = 208
        Top = 8
        Width = 192
        Height = 16
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          457.729166666666600000
          18.520833333333340000
          423.333333333333300000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'FIS_DTE'
        Transparent = True
        WordWrap = True
        FontSize = 9
      end
      object QRDBText7: TQRDBText
        Left = 833
        Top = 8
        Width = 192
        Height = 16
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          1836.208333333333000000
          18.520833333333340000
          423.333333333333300000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'D_MONY'
        Mask = '\#,##0'
        Transparent = True
        WordWrap = True
        FontSize = 9
      end
      object QRDBText9: TQRDBText
        Left = 625
        Top = 8
        Width = 192
        Height = 16
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          1378.479166666667000000
          18.520833333333340000
          423.333333333333300000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'SHEET_NO'
        Transparent = True
        WordWrap = True
        FontSize = 9
      end
      object QRDBText2: TQRDBText
        Left = 1043
        Top = 8
        Width = 192
        Height = 16
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          2299.229166666667000000
          18.520833333333340000
          423.333333333333300000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'COMMISSION'
        Mask = '\#,##0'
        Transparent = True
        WordWrap = True
        FontSize = 9
      end
      object QRDBText6: TQRDBText
        Left = 5
        Top = 8
        Width = 192
        Height = 16
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          10.583333333333330000
          18.520833333333340000
          423.333333333333300000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'ORDER_DTE'
        Transparent = True
        WordWrap = True
        FontSize = 9
      end
      object QRDBText3: TQRDBText
        Left = 415
        Top = 8
        Width = 192
        Height = 16
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          915.458333333333200000
          18.520833333333340000
          423.333333333333300000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'OG_DTE'
        Transparent = True
        WordWrap = True
        FontSize = 9
      end
    end
    object QRGroupHeaderBand1: TQRGroup
      Left = 45
      Top = 107
      Width = 1256
      Height = 142
      Frame.Color = clBlack
      Frame.DrawTop = False
      Frame.DrawBottom = False
      Frame.DrawLeft = False
      Frame.DrawRight = False
      AlignToBottom = False
      BeforePrint = QRGroupHeaderBand1BeforePrint
      Color = clWhite
      ForceNewColumn = False
      ForceNewPage = True
      Size.Values = (
        313.090277777777800000
        2769.305555555556000000)
      Expression = 'CDSet1.VENDOR'
      FooterBand = QRGroupFooterBand
      Master = QuickRep1
      ReprintOnNewPage = False
      object QRLabel1: TQRLabel
        Left = 6
        Top = 26
        Width = 118
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          13.229166666666670000
          58.208333333333340000
          259.291666666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #49345'          '#54840':'
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 9
      end
      object QRLabel2: TQRLabel
        Left = 6
        Top = 5
        Width = 118
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          13.229166666666670000
          10.583333333333330000
          259.291666666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #49324#50629#51088#46321#47197#48264#54840':'
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 9
      end
      object QRLabel6: TQRLabel
        Left = 6
        Top = 48
        Width = 118
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          13.229166666666670000
          105.833333333333300000
          259.291666666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #45824'    '#54364'    '#51088':'
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 9
      end
      object QRLabel17: TQRLabel
        Left = 6
        Top = 80
        Width = 118
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          13.229166666666670000
          177.270833333333300000
          259.291666666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #51068'          '#44552':'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 9
      end
      object QRLabel19: TQRLabel
        Left = 6
        Top = 119
        Width = 222
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          13.229166666666670000
          261.937500000000000000
          489.479166666666600000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = '<< '#49328'  '#52636'  '#45236'  '#50669' >>'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRDBVendor: TQRDBText
        Left = 131
        Top = 26
        Width = 270
        Height = 16
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          288.395833333333400000
          58.208333333333340000
          595.312500000000000000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'VENDOR_NM'
        Transparent = False
        WordWrap = True
        FontSize = 9
      end
      object QRDBText1: TQRDBText
        Left = 131
        Top = 5
        Width = 270
        Height = 16
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          288.395833333333400000
          10.583333333333330000
          595.312500000000000000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'VENDOR'
        Transparent = False
        WordWrap = True
        FontSize = 9
      end
      object QRlbl_Amount: TQRLabel
        Left = 131
        Top = 80
        Width = 270
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          288.395833333333400000
          177.270833333333300000
          595.312500000000000000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = '1,000'#50896' (\1,000'#50896')'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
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
        Left = 131
        Top = 48
        Width = 270
        Height = 16
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          288.395833333333400000
          105.833333333333300000
          595.312500000000000000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'PRESI'
        Transparent = False
        WordWrap = True
        FontSize = 9
      end
    end
    object QRQRGroupHeaderBand2: TQRGroup
      Left = 45
      Top = 249
      Width = 1256
      Height = 36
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
        79.375000000000000000
        2769.305555555556000000)
      Master = QuickRep1
      ReprintOnNewPage = False
      object QRShape1: TQRShape
        Left = 202
        Top = 0
        Width = 1
        Height = 36
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          79.375000000000000000
          444.500000000000000000
          0.000000000000000000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRShape2: TQRShape
        Left = 407
        Top = 0
        Width = 1
        Height = 36
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          79.375000000000000000
          896.937500000000000000
          0.000000000000000000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRShape3: TQRShape
        Left = 616
        Top = 0
        Width = 1
        Height = 36
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          79.375000000000000000
          1357.312500000000000000
          0.000000000000000000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRShape4: TQRShape
        Left = 824
        Top = 0
        Width = 1
        Height = 36
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          79.375000000000000000
          1817.687500000000000000
          0.000000000000000000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRShape5: TQRShape
        Left = 1033
        Top = 0
        Width = 1
        Height = 36
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          79.375000000000000000
          2278.062500000000000000
          0.000000000000000000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRLabel3: TQRLabel
        Left = 208
        Top = 8
        Width = 192
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          457.729166666666600000
          18.520833333333340000
          423.333333333333300000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #51077#44256#51068
        Color = clWhite
        Transparent = True
        WordWrap = True
        FontSize = 9
      end
      object QRLabel4: TQRLabel
        Left = 415
        Top = 8
        Width = 192
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          915.458333333333200000
          18.520833333333340000
          423.333333333333300000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #51648#52636#51068
        Color = clWhite
        Transparent = True
        WordWrap = True
        FontSize = 9
      end
      object QRLabel12: TQRLabel
        Left = 833
        Top = 8
        Width = 192
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          1836.208333333333000000
          18.520833333333340000
          423.333333333333300000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #44552#50529
        Color = clWhite
        Transparent = True
        WordWrap = True
        FontSize = 9
      end
      object QRLabel14: TQRLabel
        Left = 625
        Top = 8
        Width = 192
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          1378.479166666667000000
          18.520833333333340000
          423.333333333333300000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #51204#54364#48264#54840
        Color = clWhite
        Transparent = True
        WordWrap = True
        FontSize = 9
      end
      object QRLabel13: TQRLabel
        Left = 1043
        Top = 8
        Width = 192
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          2299.229166666667000000
          18.520833333333340000
          423.333333333333300000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #44277#51228#49688#49688#47308
        Color = clWhite
        Transparent = True
        WordWrap = True
        FontSize = 9
      end
      object QRLabel16: TQRLabel
        Left = 5
        Top = 8
        Width = 192
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          10.583333333333330000
          18.520833333333340000
          423.333333333333300000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #45225#54408#44592#54620
        Color = clWhite
        Transparent = True
        WordWrap = True
        FontSize = 9
      end
    end
    object QRGroupFooterBand: TQRBand
      Left = 45
      Top = 321
      Width = 1256
      Height = 36
      Frame.Color = clBlack
      Frame.DrawTop = False
      Frame.DrawBottom = True
      Frame.DrawLeft = False
      Frame.DrawRight = False
      AfterPrint = QRGroupFooterBandAfterPrint
      AlignToBottom = False
      Color = clWhite
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        79.375000000000000000
        2769.305555555556000000)
      BandType = rbGroupFooter
      object QRShape11: TQRShape
        Left = 202
        Top = 0
        Width = 1
        Height = 36
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          79.375000000000000000
          444.500000000000000000
          0.000000000000000000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRShape12: TQRShape
        Left = 407
        Top = 0
        Width = 1
        Height = 36
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          79.375000000000000000
          896.937500000000000000
          0.000000000000000000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRShape13: TQRShape
        Left = 616
        Top = 0
        Width = 1
        Height = 36
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          79.375000000000000000
          1357.312500000000000000
          0.000000000000000000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRShape14: TQRShape
        Left = 824
        Top = 0
        Width = 1
        Height = 36
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          79.375000000000000000
          1817.687500000000000000
          0.000000000000000000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRShape15: TQRShape
        Left = 1033
        Top = 0
        Width = 1
        Height = 36
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          79.375000000000000000
          2278.062500000000000000
          0.000000000000000000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRExpr2: TQRExpr
        Left = 623
        Top = 10
        Width = 197
        Height = 16
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          1373.187500000000000000
          21.166666666666670000
          433.916666666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        ResetAfterPrint = True
        Transparent = False
        WordWrap = True
        Expression = #39#52509' '#39' + STR(COUNT) + '#39#44148#39
        FontSize = 9
      end
      object QRExpr3: TQRExpr
        Left = 833
        Top = 10
        Width = 192
        Height = 16
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          1836.208333333333000000
          21.166666666666670000
          423.333333333333300000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        ResetAfterPrint = True
        Transparent = False
        WordWrap = True
        Expression = 'SUM(CDSet1.D_MONY)'
        Mask = '\#,##0'
        FontSize = 9
      end
      object QRExpr4: TQRExpr
        Left = 1043
        Top = 10
        Width = 192
        Height = 16
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          2299.229166666667000000
          21.166666666666670000
          423.333333333333300000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        ResetAfterPrint = True
        Transparent = False
        WordWrap = True
        Expression = 'SUM(CDSet1.COMMISSION)'
        Mask = '\#,##0'
        FontSize = 9
      end
    end
    object QRBand1: TQRBand
      Left = 45
      Top = 357
      Width = 1256
      Height = 6
      Frame.Color = clBlack
      Frame.DrawTop = False
      Frame.DrawBottom = False
      Frame.DrawLeft = False
      Frame.DrawRight = False
      AfterPrint = QRBand1AfterPrint
      AlignToBottom = False
      Color = clWhite
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        13.229166666666670000
        2769.305555555556000000)
      BandType = rbSummary
    end
  end
  object CDSet1: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      ' select A.FIS_DTE+'#39'-'#39'+A.SLP_CD+'#39'-'#39'+A.BIL_NO'#9'SHEET_NO,'
      '        ISNULL(A.CHECK_NO, '#39' '#39')                CHECK_NO,'
      '        ISNULL(A.FIS_DTE, '#39' '#39')                 OG_DTE,'
      '        C.OG_SCHDTE'#9#9#9#9'                      OG_SCHDTE,'
      
        '        case A.BIL_CD WHEN '#39'3'#39' THEN '#39#39'     WHEN '#39'4'#39' THEN '#39#39'     ' +
        'else A.VENDOR    END VENDOR,'
      
        '        case A.BIL_CD WHEN '#39'3'#39' THEN A.VENDOR WHEN '#39'4'#39' THEN A.VEN' +
        'DOR else D.VENDOR_NM END VENDOR_NM,'
      '        D.PRESI'#9#9#9#9#9#9'                      PRESI,'
      '        D.ACCNO'#9#9#9#9#9#9'                      ACCNO,'
      
        '        case ISNULL(C.ORDER_DTE,'#39'*'#39') WHEN '#39'*'#39' THEN CONVERT(VARCH' +
        'AR(8), DATEADD(DD, ISNULL(C.DELAY_DAYS,0), CONVERT(DATE, C.FIS_D' +
        'TE)), 112) else C.ORDER_DTE END ORDER_DTE,'
      '        C.FIS_DTE'#9#9#9#9#9#9'                    FIS_DTE,'
      '        ISNULL(A.D_MONY,0)-ISNULL(A.C_MONY,0)'#9#9'D_MONY,'
      '        ISNULL(B.DELAY_MONY,0)'#9#9#9#9#9'          DELAY_MONY,'
      '        ISNULL(C.COMMISSION,0)'#9#9#9#9#9'          COMMISSION,'
      
        '        ISNULL(A.D_MONY,0)-ISNULL(A.C_MONY,0)- ISNULL(B.DELAY_MO' +
        'NY,0)- ISNULL(C.COMMISSION,0) MONY,'
      '        A.TITLE'#9#9#9#9#9#9'                      TITLE,'
      
        '        case A.SLP_CD WHEN '#39'5'#39' THEN C.FUNDS_CD else A.ACCT_CD EN' +
        'D'#9'ACCT_CD,'
      '        E.ACCT_NM'#9#9#9#9#9#9'                    ACCT_NM,'
      '        ISNULL(A.DET_REQ_NO,'#39#39')                DET_REQ_NO,'
      '        ISNULL(C.DELAY_DAYS,0)                   DELAY_DAYS,'
      
        '        case ISNULL(D.ACCNO,'#39'*'#39') WHEN '#39'*'#39' THEN '#39'2'#39' else '#39'1'#39' END ' +
        'ACCNO_YN,'
      '        A.SLP_CD '#9#9#9#9#9#9'                    SLP_CD,'
      '        C.EZTRAN '#9#9#9#9#9#9'                    EZTRAN'
      '   from'
      '      ('
      
        '          select BIL_CD, ACCT_CD, CHECK_NO, TITLE, ISNULL(DET_RE' +
        'Q_NO,'#39#39') DET_REQ_NO,'
      
        '                 VENDOR, FIS_DTE, SLP_CD, BIL_NO, ISNULL(ROWNO,0' +
        ') ROWNO, ISNULL(D_MONY,0) D_MONY, ISNULL(C_MONY,0) C_MONY'
      '           from GCSLIPFT'
      '          where 1=0'
      '      ) A,'
      '      ('
      
        '         select aa.TITLE,   ISNULL(aa.DET_REQ_NO,'#39#39')  DET_REQ_NO' +
        ','
      '                aa.VENDOR,  aa.FIS_DTE, aa.SLP_CD, aa.BIL_NO,'
      
        '                ISNULL(bb.C_MONY,0) DELAY_MONY, ISNULL(MAX(aa.RO' +
        'WNO),0) ROWNO'
      '           from'
      '             ('
      
        '                select TITLE, DET_REQ_NO, VENDOR, FIS_DTE, SLP_C' +
        'D, BIL_NO, ROWNO, D_MONY, ACCT_CD'
      '                  from GCSLIPFT'
      '                 where 1=0'
      '             )  aa,'
      '             ('
      
        '                select TITLE, DET_REQ_NO, VENDOR, FIS_DTE, SLP_C' +
        'D, BIL_NO, ROWNO, C_MONY, ACCT_CD'
      '                  from GCSLIPFT'
      '                 where 1=0'
      '             )  bb'
      '          where 1=0'
      '      ) B ,'
      '      ('
      '         select b.C_ACCT_CD        '#9'           ACCT_CD,'
      '                a.ACCT_CD      '#9#9'           FUNDS_CD,'
      '                MAX(ISNULL(a.FIS_DTE,'#39#39'))'#9'  FIS_DTE,'
      '                a.OG_DTE                       OG_DTE,'
      '                a.OG_SCHDTE                    OG_SCHDTE,'
      '                MAX(ISNULL(a.ORDER_DTE,'#39#39'))  ORDER_DTE,'
      '                a.VENDOR_CD  '#9'                 VENDOR_CD,'
      '                a.PUTIN_NO '#9'                 PUTIN_NO,'
      '                a.EZTRAN '#9'                 EZTRAN,'
      '                MAX(ISNULL(a.DELAY_DAYS,0))'#9'  DELAY_DAYS,'
      '                SUM(ISNULL(a.COMMISSION,0))    COMMISSION,'
      '                SUM(ISNULL(a.MONY,0))          MONY'
      '           from GCSLNPYT a, GCCACCTT b'
      '          where 1=0'
      '      ) C,'
      '      ('
      
        '         select a.VENDOR_CD, a.VENDOR_NM, a.BIZSNO, Str_replace(' +
        'b.CODNAME,'#39#51008#54665#39','#39#39')+'#39' '#39'+a.ACCNO   ACCNO, a.PRESI, a.PHONE1'
      
        '           from GEVNDIFT  a, (SELECT CCD, CODNAME FROM CCCODEST ' +
        'WHERE CODEGUBN = '#39'107'#39') b'
      '          where 1=0'
      '      ) D, GCCACCTT E'
      ' where 1=0'
      ' UNION ALL'
      'select '#39#39'                     SHEET_NO,'
      '       ISNULL(a.CHECK_NO, '#39' '#39')  CHECK_NO,'
      '       ISNULL(a.OG_DTE,'#39' '#39')   OG_DTE,'
      '       ISNULL(a.OG_SCHDTE, '#39' '#39') OG_SCHDTE,'
      '       a.VENDOR_CD              VENDOR,'
      '       b.VENDOR_NM              VENDOR_NM,'
      '       b.PRESI                  PRESI,'
      '       '#39#39'                     ACCNO,'
      '       a.ORDER_DTE              ORDER_DTE,'
      '       a.FIS_DTE                FIS_DTE,'
      '       ISNULL(a.MONY,0)         D_MONY,'
      '       ISNULL(a.DELAY_MONY,0)   DELAY_MONY,'
      '       ISNULL(a.COMMISSION,0)   COMMISSION,'
      
        '       ISNULL(a.MONY,0)- ISNULL(a.DELAY_MONY,0)- ISNULL(a.COMMIS' +
        'SION,0)   MONY,'
      '       a.TEXT                   TITLE,'
      '       a.ACCT_CD                ACCT_CD,'
      '       c.ACCT_NM                ACCT_NM,'
      '       a.PUTIN_NO               DET_REQ_NO,'
      '       ISNULL(a.DELAY_DAYS,0)   DELAY_DAYS,'
      
        '       CASE ISNULL(b.ACCNO, '#39'*'#39') WHEN '#39'*'#39' THEN '#39'2'#39' ELSE '#39'1'#39' END ' +
        ' ACCNO_YN,'
      '       '#39'5'#39'                    SLP_CD ,'
      '       a.EZTRAN                    EZTRAN'
      '  from GCSLNPYT a,'
      
        '               (select VENDOR_CD,VENDOR_NM,BIZSNO,ACCNO,PRESI,PH' +
        'ONE1'
      '                  from GEVNDIFT'
      '                 where 1=0 ) b, GCCACCTT c'
      ' where 1=0'
      '')
    Left = 27
    Top = 24
    object CDSet1SHEET_NO: TStringField
      FieldName = 'SHEET_NO'
      Size = 31
    end
    object CDSet1CHECK_NO: TStringField
      FieldName = 'CHECK_NO'
      Size = 8
    end
    object CDSet1OG_DTE: TStringField
      FieldName = 'OG_DTE'
      EditMask = '9999-99-99;0;_'
      Size = 10
    end
    object CDSet1OG_SCHDTE: TStringField
      FieldName = 'OG_SCHDTE'
      EditMask = '9999-99-99;0;'
      Size = 8
    end
    object CDSet1VENDOR: TStringField
      FieldName = 'VENDOR'
      EditMask = '999-99-99999;0;'
    end
    object CDSet1VENDOR_NM: TStringField
      FieldName = 'VENDOR_NM'
      Size = 40
    end
    object CDSet1PRESI: TStringField
      FieldName = 'PRESI'
    end
    object CDSet1ACCNO: TStringField
      FieldName = 'ACCNO'
      Size = 118
    end
    object CDSet1ORDER_DTE: TStringField
      FieldName = 'ORDER_DTE'
      EditMask = '9999-99-99;0;_'
      Size = 8
    end
    object CDSet1FIS_DTE: TStringField
      FieldName = 'FIS_DTE'
      EditMask = '9999-99-99;0;_'
      Size = 8
    end
    object CDSet1D_MONY: TBCDField
      FieldName = 'D_MONY'
      DisplayFormat = '\##,##0'
      Precision = 17
      Size = 2
    end
    object CDSet1DELAY_MONY: TBCDField
      FieldName = 'DELAY_MONY'
      DisplayFormat = '\##,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1MONY: TBCDField
      FieldName = 'MONY'
      DisplayFormat = '\##,##0'
      Precision = 17
      Size = 2
    end
    object CDSet1TITLE: TStringField
      FieldName = 'TITLE'
      Size = 100
    end
    object CDSet1ACCT_CD: TStringField
      FieldName = 'ACCT_CD'
      Size = 9
    end
    object CDSet1ACCT_NM: TStringField
      FieldName = 'ACCT_NM'
      Size = 30
    end
    object CDSet1DET_REQ_NO: TStringField
      FieldName = 'DET_REQ_NO'
      Size = 25
    end
    object CDSet1DELAY_DAYS: TIntegerField
      FieldName = 'DELAY_DAYS'
      DisplayFormat = '#,##0'
    end
    object CDSet1ACCNO_YN: TStringField
      FieldName = 'ACCNO_YN'
      Size = 1
    end
    object CDSet1COMMISSION: TBCDField
      DisplayLabel = #51060#51648#49688#49688#47308
      FieldName = 'COMMISSION'
      DisplayFormat = '\##,##0'
      Precision = 32
      Size = 2
    end
    object CDSet1SLP_CD: TStringField
      FieldName = 'SLP_CD'
      Size = 2
    end
    object CDSet1EZTRAN: TStringField
      FieldName = 'EZTRAN'
      Size = 1
    end
  end
end
