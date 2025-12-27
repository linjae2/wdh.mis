object GC5330S2: TGC5330S2
  Left = 291
  Top = 15
  Width = 943
  Height = 600
  Caption = 'GC5330S2 '#51032#47308#44592#44592' '#44284#48324' '#54788#54889
  Color = clBtnFace
  Font.Charset = HANGEUL_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = #44404#47548#52404
  Font.Style = []
  OldCreateOrder = True
  Scaled = False
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object QuickRep1: TQuickRep
    Left = 15
    Top = 7
    Width = 794
    Height = 1123
    Frame.Color = clBlack
    Frame.DrawTop = False
    Frame.DrawBottom = False
    Frame.DrawLeft = False
    Frame.DrawRight = False
    BeforePrint = QuickRep1BeforePrint
    DataSet = CDSet1
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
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
    Page.Orientation = poPortrait
    Page.PaperSize = A4
    Page.Values = (
      100.000000000000000000
      2970.000000000000000000
      100.000000000000000000
      2100.000000000000000000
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
    ReportTitle = #51032#47308#44592#44592' '#44284#48324' '#54788#54889
    SnapToGrid = True
    Units = Native
    Zoom = 100
    PrevFormStyle = fsNormal
    PreviewInitialState = wsNormal
    object TBand1: TQRBand
      Left = 38
      Top = 38
      Width = 718
      Height = 78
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
        206.375000000000000000
        1899.708333333333000000)
      BandType = rbPageHeader
      object QRSysData2: TQRSysData
        Left = 605
        Top = 61
        Width = 113
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          1600.729166666667000000
          161.395833333333300000
          298.979166666666700000)
        Alignment = taRightJustify
        AlignToBand = True
        AutoSize = True
        Color = clWhite
        Data = qrsPageNumber
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        Text = 'PAGE NO :'
        Transparent = False
        FontSize = 10
      end
      object QRLabel2: TQRLabel
        Left = 0
        Top = 61
        Width = 64
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          0.000000000000000000
          161.395833333333300000
          169.333333333333300000)
        Alignment = taLeftJustify
        AlignToBand = True
        AutoSize = True
        AutoStretch = False
        Caption = #52712#46301#51068#51088':'
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object qrlbl_term: TQRLabel
        Left = 66
        Top = 61
        Width = 71
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          174.625000000000000000
          161.395833333333300000
          187.854166666666700000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = 'qrlbl_term'
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRSysData3: TQRSysData
        Left = 274
        Top = 3
        Width = 169
        Height = 22
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          58.208333333333340000
          724.958333333333400000
          7.937500000000000000
          447.145833333333400000)
        Alignment = taCenter
        AlignToBand = True
        AutoSize = True
        Color = clWhite
        Data = qrsReportTitle
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -21
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        FontSize = 16
      end
    end
    object SBand1: TQRBand
      Left = 38
      Top = 284
      Width = 718
      Height = 21
      Frame.Color = clBlack
      Frame.DrawTop = False
      Frame.DrawBottom = True
      Frame.DrawLeft = True
      Frame.DrawRight = True
      AlignToBottom = False
      Color = clWhite
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        55.562500000000000000
        1899.708333333333000000)
      BandType = rbSummary
      object QRExpr1: TQRExpr
        Left = 512
        Top = 4
        Width = 60
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          1354.666666666667000000
          10.583333333333330000
          158.750000000000000000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        Master = QuickRep1
        ResetAfterPrint = True
        Transparent = False
        WordWrap = True
        Expression = 'Count'
        FontSize = 10
      end
      object QRExpr2: TQRExpr
        Left = 596
        Top = 4
        Width = 113
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          1576.916666666667000000
          10.583333333333330000
          298.979166666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        Master = QuickRep1
        OnPrint = QRExpr4Print
        ResetAfterPrint = True
        Transparent = False
        WordWrap = True
        Expression = 'Sum(CDSet1.ACQ_PRC)'
        FontSize = 10
      end
      object QRLabel15: TQRLabel
        Left = 470
        Top = 3
        Width = 29
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          1243.541666666667000000
          7.937500000000000000
          76.729166666666670000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #52509#44228
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
    end
    object DBand1: TQRBand
      Left = 38
      Top = 198
      Width = 718
      Height = 18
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
        47.625000000000000000
        1899.708333333333000000)
      BandType = rbDetail
    end
    object CHBand1: TQRBand
      Left = 38
      Top = 116
      Width = 718
      Height = 25
      Frame.Color = clBlack
      Frame.DrawTop = True
      Frame.DrawBottom = True
      Frame.DrawLeft = True
      Frame.DrawRight = True
      AlignToBottom = False
      Color = clWhite
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        66.145833333333330000
        1899.708333333333000000)
      BandType = rbColumnHeader
      object QRLabel3: TQRLabel
        Left = 66
        Top = 5
        Width = 43
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          174.625000000000000000
          13.229166666666670000
          113.770833333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #48512#49436#47749
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRLabel7: TQRLabel
        Left = 530
        Top = 5
        Width = 29
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          1402.291666666667000000
          13.229166666666670000
          76.729166666666670000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #49688#47049
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRLabel9: TQRLabel
        Left = 621
        Top = 5
        Width = 57
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          1643.062500000000000000
          13.229166666666670000
          150.812500000000000000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #44032#44201'('#50896')'
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRLabel5: TQRLabel
        Left = 303
        Top = 5
        Width = 71
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          801.687500000000000000
          13.229166666666670000
          187.854166666666700000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #51032#47308#44592#44592#47749
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRShape1: TQRShape
        Left = 177
        Top = 0
        Width = 1
        Height = 30
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          79.375000000000000000
          468.312500000000100000
          0.000000000000000000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRShape3: TQRShape
        Left = 501
        Top = 0
        Width = 1
        Height = 30
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          79.375000000000000000
          1325.562500000000000000
          0.000000000000000000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRShape5: TQRShape
        Left = 584
        Top = 0
        Width = 1
        Height = 30
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          79.375000000000000000
          1545.166666666667000000
          0.000000000000000000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
    end
    object PageFooterBand1: TQRBand
      Left = 38
      Top = 305
      Width = 718
      Height = 18
      Frame.Color = clBlack
      Frame.DrawTop = True
      Frame.DrawBottom = False
      Frame.DrawLeft = False
      Frame.DrawRight = False
      AlignToBottom = False
      Color = clWhite
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        47.625000000000000000
        1899.708333333333000000)
      BandType = rbPageFooter
      object QRSysData1: TQRSysData
        Left = 577
        Top = 2
        Width = 141
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          1526.645833333333000000
          5.291666666666667000
          373.062500000000000000)
        Alignment = taRightJustify
        AlignToBand = True
        AutoSize = True
        Color = clWhite
        Data = qrsDateTime
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        Text = #52636#47141#51068#49884':'
        Transparent = False
        FontSize = 10
      end
      object QRLabel6: TQRLabel
        Left = 10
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
          26.458333333333330000
          5.291666666666667000
          187.854166666666700000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = '<GC5330S2>'
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
    end
    object QRGroup1: TQRGroup
      Left = 38
      Top = 141
      Width = 718
      Height = 17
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
        44.979166666666670000
        1899.708333333333000000)
      Expression = 'CDSet1.HOSPI'
      FooterBand = QRBand1
      Master = QuickRep1
      ReprintOnNewPage = False
    end
    object QRBand1: TQRBand
      Left = 38
      Top = 265
      Width = 718
      Height = 19
      Frame.Color = clBlack
      Frame.DrawTop = False
      Frame.DrawBottom = True
      Frame.DrawLeft = True
      Frame.DrawRight = True
      AlignToBottom = False
      Color = clWhite
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        50.270833333333330000
        1899.708333333333000000)
      BandType = rbGroupFooter
      object QRExpr7: TQRExpr
        Left = 596
        Top = 2
        Width = 113
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          1576.916666666667000000
          5.291666666666667000
          298.979166666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        Master = QuickRep1
        OnPrint = QRExpr4Print
        ResetAfterPrint = True
        Transparent = False
        WordWrap = True
        Expression = 'Sum(CDSet1.ACQ_PRC)'
        FontSize = 10
      end
      object QRExpr8: TQRExpr
        Left = 512
        Top = 2
        Width = 60
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          1354.666666666667000000
          5.291666666666667000
          158.750000000000000000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        Master = QuickRep1
        ResetAfterPrint = True
        Transparent = False
        WordWrap = True
        Expression = 'Count'
        FontSize = 10
      end
      object QRDBText4: TQRDBText
        Left = 416
        Top = 3
        Width = 43
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          1100.666666666667000000
          7.937500000000000000
          113.770833333333300000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'LuHOSPI'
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
      object QRLabel14: TQRLabel
        Left = 470
        Top = 2
        Width = 29
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          1243.541666666667000000
          5.291666666666667000
          76.729166666666670000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #49548#44228
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
    end
    object QRGroup2: TQRGroup
      Left = 38
      Top = 158
      Width = 718
      Height = 21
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
        55.562500000000000000
        1899.708333333333000000)
      Expression = 'CDSet1.ASSET_OPER_DEPT '
      FooterBand = QRBand2
      Master = QuickRep1
      ReprintOnNewPage = False
    end
    object QRBand2: TQRBand
      Left = 38
      Top = 246
      Width = 718
      Height = 19
      Frame.Color = clBlack
      Frame.DrawTop = False
      Frame.DrawBottom = True
      Frame.DrawLeft = True
      Frame.DrawRight = True
      AlignToBottom = False
      Color = clWhite
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        50.270833333333330000
        1899.708333333333000000)
      BandType = rbGroupFooter
      object QRExpr5: TQRExpr
        Left = 596
        Top = 1
        Width = 113
        Height = 15
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          39.687500000000000000
          1576.916666666667000000
          2.645833333333333000
          298.979166666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        OnPrint = QRExpr4Print
        ResetAfterPrint = True
        Transparent = False
        WordWrap = True
        Expression = 'Sum(CDSet1.ACQ_PRC)'
        FontSize = 10
      end
      object QRExpr6: TQRExpr
        Left = 512
        Top = 1
        Width = 60
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          1354.666666666667000000
          2.645833333333333000
          158.750000000000000000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        Master = QuickRep1
        ResetAfterPrint = True
        Transparent = False
        WordWrap = True
        Expression = 'Count'
        FontSize = 10
      end
      object QRDBText3: TQRDBText
        Left = 381
        Top = 2
        Width = 79
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          1008.062500000000000000
          5.291666666666667000
          209.020833333333300000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'ASSET_OPER_NM'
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
      object QRLabel18: TQRLabel
        Left = 470
        Top = 2
        Width = 29
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          1243.541666666667000000
          5.291666666666667000
          76.729166666666670000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #49548#44228
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
    end
    object QRGroup3: TQRGroup
      Left = 38
      Top = 179
      Width = 718
      Height = 19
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
        50.270833333333330000
        1899.708333333333000000)
      Expression = 'CDSet1.ASSET_OPER_DEPT + CDSet1.MODEL_NM'
      FooterBand = QRBand3
      Master = QuickRep1
      ReprintOnNewPage = False
    end
    object QRBand3: TQRBand
      Left = 38
      Top = 216
      Width = 718
      Height = 30
      Frame.Color = clBlack
      Frame.DrawTop = False
      Frame.DrawBottom = True
      Frame.DrawLeft = True
      Frame.DrawRight = True
      AlignToBottom = False
      Color = clWhite
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        79.375000000000000000
        1899.708333333333000000)
      BandType = rbGroupFooter
      object QRShape10: TQRShape
        Left = 177
        Top = -1
        Width = 1
        Height = 30
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          79.375000000000000000
          468.312500000000100000
          -2.645833333333333000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRDBText1: TQRDBText
        Left = 5
        Top = 2
        Width = 170
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          13.229166666666670000
          5.291666666666667000
          449.791666666666700000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'ASSET_OPER_DEPT'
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
      object QRDBText2: TQRDBText
        Left = 5
        Top = 14
        Width = 170
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          13.229166666666670000
          37.041666666666670000
          449.791666666666700000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'ASSET_OPER_NM'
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
      object qrdb_ModelNm: TQRDBText
        Left = 181
        Top = 2
        Width = 316
        Height = 24
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          63.500000000000000000
          478.895833333333300000
          5.291666666666667000
          836.083333333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'MODEL_NM'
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
      object QRExpr3: TQRExpr
        Left = 512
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
          1354.666666666667000000
          15.875000000000000000
          158.750000000000000000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        Master = QuickRep1
        ResetAfterPrint = True
        Transparent = False
        WordWrap = True
        Expression = 'count'
        Mask = '#,##0'
        FontSize = 10
      end
      object QRExpr4: TQRExpr
        Left = 590
        Top = 6
        Width = 119
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          1561.041666666667000000
          15.875000000000000000
          314.854166666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        Master = QuickRep1
        OnPrint = QRExpr4Print
        ResetAfterPrint = True
        Transparent = False
        WordWrap = True
        Expression = 'Sum(ACQ_PRC)'
        FontSize = 10
      end
      object QRShape2: TQRShape
        Left = 501
        Top = -1
        Width = 1
        Height = 30
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          79.375000000000000000
          1325.562500000000000000
          -2.645833333333333000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRShape4: TQRShape
        Left = 584
        Top = -1
        Width = 1
        Height = 30
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          79.375000000000000000
          1545.166666666667000000
          -2.645833333333333000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
    end
  end
  object CDSet1: TADOQuery
    Connection = GC7DMS.ADOConnection1
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    Parameters = <>
    SQL.Strings = (
      'SELECT'
      '         A.MGTNO'#9#9#9'                     MGTNO'#9','
      ' '#9'      B.ACQ_DTE'#9#9'                     ACQ_DTE'#9','
      ' '#9'      A.ASSET_OPER_DEPT'#9'               ASSET_OPER_DEPT'#9','
      ' '#9'      F.DEPT_NM                        ASSET_OPER_NM   ,'
      ' '#9'      A.ASSET_USE_DEPT'#9'               ASSET_USE_DEPT'#9','
      ' '#9'      G.DEPT_NM                        ASSET_USE_NM    ,'
      ' '#9'      B.MODEL_NM'#9#9'                   MODEL_NM,'
      ' '#9'      B.SZ'#9#9#9'                       SZ'#9','
      ' '#9'      B.UNT'#9#9#9'                       UNT'#9','
      ' '#9'      H.ACQ_PRC'#9'                       ACQ_PRC ,'
      ' '#9'      B.ASSET_ACQ_CD'#9#9'               ASSET_ACQ_CD,'
      ' '#9'      D.CODNAME                        ASSET_ACQ_NM,'
      ' '#9'      A.ASSET_FRCT_CD                  ASSET_FRCT_CD,'
      ' '#9'      E.CODNAME                        ASSET_FRCT_NM,'
      ' '#9'      C.FIS_YR                         FIS_YR      ,'
      ' '#9'      C.COST_UNT                       COST_UNT    ,'
      ' '#9'      C.REASON                         REASON      ,'
      ' '#9'      C.PURPOSE                        PURPOSE     ,'
      ' '#9'      C.COMMENTS                       COMMENTS    ,'
      ' '#9'      C.BUD_AGRE_NO                    BUD_AGRE_NO ,'
      ' '#9'      SUBSTRING(C.BUD_AGRE_NO,1,8)     BUD_DTE   ,'
      ' '#9'      C.CONT_CD                        CONT_CD     ,'
      ' '#9'      F.HSP_CLS                        HOSPI       ,'
      ' '#9'      ISNULL(I.MAKER_NM, B.MAKER_CD)   MAKER_NM'
      '   FROM  GCBMBADT  C,'
      '        (SELECT CCD, CODNAME'
      '           FROM CCCODEST'
      '          WHERE CODEGUBN = '#39'112'#39') D,'
      '        (SELECT CCD, CODNAME'
      '           FROM CCCODEST'
      '          WHERE CODEGUBN = '#39'119'#39') E,'
      '         CCDEPART  F,'
      '         CCDEPART  G,'
      '         GEMANCOT  I,'
      '        (SELECT MGTNO, MIN(SEQNO)  SEQNO, SUM(ACQ_PRC)  ACQ_PRC'
      '           FROM GCFXASDT'
      '          WHERE DEAL_DTE IS NULL'
      '            AND ACCT_CD = '#39'12350'#39
      '          GROUP BY MGTNO ) H,'
      '         GCFXASDT  B,'
      '         GCFXASTT  A'
      '   WHERE C.HOSPI           = '#39'3'#39
      ' '#9'  AND'#9'A.MGTNO           LIKE '#39'%'#39
      '     AND A.ASSET_OPER_DEPT LIKE '#39'%'#39
      '     AND'#9'B.ACQ_DTE         BETWEEN '#39'19000101'#39'  AND '#39'99991231'#39
      '     AND (A.ASSET_FRCT_CD LIKE '#39'%'#39'   OR'
      '          A.ASSET_FRCT_CD IS NULL )'
      '     AND A.ACCT_CD = '#39'12350'#39
      '     AND H.MGTNO   = A.MGTNO'
      '     AND B.MGTNO   = H.MGTNO'
      '     AND B.SEQNO   = H.SEQNO'
      '     AND C.BUD_AGRE_NO =* B.BUD_AGRE_NO'
      '     AND ISNULL(C.CONT_CD, '#39'1'#39') LIKE '#39'%'#39
      '     AND D.CCD         =* B.ASSET_ACQ_CD'
      '     AND E.CCD         =* A.ASSET_FRCT_CD'
      '     AND F.DEPT_CD     =* A.ASSET_OPER_DEPT'
      '     AND G.DEPT_CD     =* A.ASSET_USE_DEPT'
      '     AND I.MAKER_CD    =* B.MAKER_CD'
      ' ORDER BY F.HSP_CLS, F.DEPT_NM, B.ACQ_DTE')
    Left = 88
    Top = 16
    object CDSet1MGTNO: TStringField
      DisplayLabel = #44288#47532#48264#54840
      FieldName = 'MGTNO'
      Size = 9
    end
    object CDSet1ACQ_DTE: TStringField
      DisplayLabel = #45216#51676
      FieldName = 'ACQ_DTE'
      Size = 10
    end
    object CDSet1ASSET_OPER_DEPT: TStringField
      DisplayLabel = #48512#49436#53076#46300
      FieldName = 'ASSET_OPER_DEPT'
      Size = 5
    end
    object CDSet1ASSET_OPER_NM: TStringField
      DisplayLabel = #48512#49436#47749
      FieldName = 'ASSET_OPER_NM'
    end
    object CDSet1ASSET_USE_DEPT: TStringField
      DisplayLabel = #48512#49436#53076#46300
      FieldName = 'ASSET_USE_DEPT'
      Size = 5
    end
    object CDSet1ASSET_USE_NM: TStringField
      DisplayLabel = #48512#49436#47749
      FieldName = 'ASSET_USE_NM'
    end
    object CDSet1MODEL_NM: TStringField
      DisplayLabel = #51032#47308#44592#44592#47749
      FieldName = 'MODEL_NM'
      Size = 60
    end
    object CDSet1SZ: TStringField
      DisplayLabel = #53356#44592
      FieldName = 'SZ'
      Size = 30
    end
    object CDSet1UNT: TStringField
      FieldName = 'UNT'
      Size = 4
    end
    object CDSet1ACQ_PRC: TBCDField
      DisplayLabel = #44032#44201
      FieldName = 'ACQ_PRC'
      Precision = 32
      Size = 2
    end
    object CDSet1ASSET_ACQ_CD: TStringField
      FieldName = 'ASSET_ACQ_CD'
      Size = 2
    end
    object CDSet1ASSET_ACQ_NM: TStringField
      FieldName = 'ASSET_ACQ_NM'
      Size = 100
    end
    object CDSet1ASSET_FRCT_CD: TStringField
      FieldName = 'ASSET_FRCT_CD'
      Size = 6
    end
    object CDSet1ASSET_FRCT_NM: TStringField
      FieldName = 'ASSET_FRCT_NM'
      Size = 100
    end
    object CDSet1FIS_YR: TStringField
      DisplayLabel = #45380#46020
      FieldName = 'FIS_YR'
      Size = 4
    end
    object CDSet1COST_UNT: TStringField
      DisplayLabel = #48512#49436
      FieldName = 'COST_UNT'
      Size = 5
    end
    object CDSet1REASON: TStringField
      DisplayLabel = #49324#50976
      FieldName = 'REASON'
      Size = 800
    end
    object CDSet1PURPOSE: TStringField
      DisplayLabel = #49324#50976
      FieldName = 'PURPOSE'
      Size = 10
    end
    object CDSet1COMMENTS: TStringField
      DisplayLabel = #51201#50836
      FieldName = 'COMMENTS'
      Size = 200
    end
    object CDSet1BUD_AGRE_NO: TStringField
      DisplayLabel = #50696#49328#54633#51032#48264#54840
      FieldName = 'BUD_AGRE_NO'
      Size = 12
    end
    object CDSet1BUD_DTE: TStringField
      DisplayLabel = #50696#49328#54633#51032#51068
      FieldName = 'BUD_DTE'
      Size = 8
    end
    object CDSet1CONT_CD: TStringField
      DisplayLabel = #51088#44552#44396#48516#53076#46300
      FieldName = 'CONT_CD'
      Size = 2
    end
    object CDSet1HOSPI: TStringField
      DisplayLabel = #49324#50629#51109
      FieldName = 'HOSPI'
    end
    object CDSet1MAKER_NM: TStringField
      DisplayLabel = #51228#51312#49324#50629#52404#47749
      FieldName = 'MAKER_NM'
      Size = 40
    end
    object CDSet1StringField: TStringField
      DisplayLabel = #51088#44552#44396#48516
      FieldKind = fkLookup
      FieldName = 'LuCONT_CD'
      LookupDataSet = GC7DMS.CDSet12
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'CONT_CD'
      LookupCache = True
      Size = 30
      Lookup = True
    end
    object CDSet1StringField2: TStringField
      DisplayLabel = #49324#50629#51109#47749
      FieldKind = fkLookup
      FieldName = 'LuHOSPI'
      LookupDataSet = GC7DMS.CDSet07
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'HOSPI'
      LookupCache = True
      Size = 30
      Lookup = True
    end
  end
end
