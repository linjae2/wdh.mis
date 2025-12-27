object GC8900S1: TGC8900S1
  Left = 153
  Top = 0
  Width = 1032
  Height = 776
  Caption = 'GC8900S1 '#51204#46020#44552' '#51221#49328#52636#47141
  Color = clBtnFace
  Font.Charset = HANGEUL_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = #44404#47548#52404
  Font.Style = []
  OldCreateOrder = True
  Position = poDefault
  Scaled = False
  PixelsPerInch = 96
  TextHeight = 13
  object QuickRep1: TQuickRep
    Left = 24
    Top = -40
    Width = 794
    Height = 1123
    Frame.Color = clBlack
    Frame.DrawTop = True
    Frame.DrawBottom = True
    Frame.DrawLeft = True
    Frame.DrawRight = True
    BeforePrint = QuickRep1BeforePrint
    DataSet = GC8900S.CDSet1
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
      150.000000000000000000
      2970.000000000000000000
      350.000000000000000000
      2100.000000000000000000
      100.000000000000000000
      100.000000000000000000
      0.000000000000000000)
    PrinterSettings.Copies = 1
    PrinterSettings.OutputBin = First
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
    SnapToGrid = True
    Units = MM
    Zoom = 100
    PrevFormStyle = fsNormal
    PreviewInitialState = wsNormal
    object DBand1: TQRBand
      Left = 38
      Top = 545
      Width = 718
      Height = 21
      Frame.Color = clBlack
      Frame.DrawTop = False
      Frame.DrawBottom = False
      Frame.DrawLeft = True
      Frame.DrawRight = True
      AfterPrint = DBand1AfterPrint
      AlignToBottom = False
      Color = clWhite
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        55.562500000000000000
        1899.708333333333000000)
      BandType = rbDetail
      object QRShape35: TQRShape
        Left = 210
        Top = -1
        Width = 248
        Height = 23
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          60.854166666666680000
          555.625000000000000000
          -2.645833333333333000
          656.166666666666800000)
        Shape = qrsRectangle
        VertAdjust = 0
      end
      object QRShape34: TQRShape
        Left = 457
        Top = -1
        Width = 128
        Height = 23
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          60.854166666666680000
          1209.145833333333000000
          -2.645833333333333000
          338.666666666666700000)
        Shape = qrsRectangle
        VertAdjust = 0
      end
      object QRDBText3: TQRDBText
        Left = 463
        Top = 3
        Width = 115
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          1225.020833333333000000
          7.937500000000000000
          304.270833333333300000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = GC8900S.CDSet1
        DataField = 'D_MONY'
        OnPrint = QRDBText3Print
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRDBText2: TQRDBText
        Left = 214
        Top = 3
        Width = 239
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          566.208333333333300000
          7.937500000000000000
          632.354166666666800000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = GC8900S.CDSet1
        DataField = 'TITLE'
        OnPrint = QRDBText2Print
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRShape46: TQRShape
        Left = 6
        Top = -1
        Width = 79
        Height = 23
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          60.854166666666680000
          15.875000000000000000
          -2.645833333333333000
          209.020833333333300000)
        Shape = qrsRectangle
        VertAdjust = 0
      end
      object QRDBText1: TQRDBText
        Left = 35
        Top = 3
        Width = 47
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          92.604166666666680000
          7.937500000000000000
          124.354166666666700000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = GC8900S.CDSet1
        DataField = 'ACCT_CD'
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRShape47: TQRShape
        Left = 584
        Top = -1
        Width = 128
        Height = 23
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          60.854166666666680000
          1545.166666666667000000
          -2.645833333333333000
          338.666666666666700000)
        Shape = qrsRectangle
        VertAdjust = 0
      end
      object QRDBText4: TQRDBText
        Left = 590
        Top = 3
        Width = 117
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          1561.041666666667000000
          7.937500000000000000
          309.562500000000000000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = GC8900S.CDSet1
        DataField = 'C_MONY'
        OnPrint = QRDBText4Print
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRShape10: TQRShape
        Left = 84
        Top = -1
        Width = 127
        Height = 23
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          60.854166666666680000
          222.250000000000000000
          -2.645833333333333000
          336.020833333333400000)
        Shape = qrsRectangle
        VertAdjust = 0
      end
      object QRDBText6: TQRDBText
        Left = 88
        Top = 3
        Width = 116
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          232.833333333333300000
          7.937500000000000000
          306.916666666666700000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = GC8900S.CDSet1
        DataField = 'LuACCT_CD'
        OnPrint = QRDBText6Print
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRSysData1: TQRSysData
        Left = 8
        Top = 3
        Width = 23
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          21.166666666666670000
          7.937500000000000000
          60.854166666666680000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        Data = qrsDetailNo
        Transparent = False
        FontSize = 10
      end
    end
    object SBand1: TQRBand
      Left = 38
      Top = 642
      Width = 718
      Height = 56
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
        148.166666666666700000
        1899.708333333333000000)
      BandType = rbPageFooter
      object QRShape6: TQRShape
        Left = 385
        Top = 9
        Width = 327
        Height = 37
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          97.895833333333320000
          1018.645833333333000000
          23.812500000000000000
          865.187500000000000000)
        Shape = qrsRectangle
        VertAdjust = 0
      end
      object QRShape7: TQRShape
        Left = 6
        Top = 9
        Width = 379
        Height = 37
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          97.895833333333320000
          15.875000000000000000
          23.812500000000000000
          1002.770833333333000000)
        Shape = qrsRectangle
        VertAdjust = 0
      end
      object QRLabel11: TQRLabel
        Left = 19
        Top = 22
        Width = 354
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          50.270833333333330000
          58.208333333333340000
          936.625000000000000000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #51613'          '#48729'         '#49436'         '#48264'         '#54840
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRl_SheetNo: TQRLabel
        Left = 448
        Top = 13
        Width = 220
        Height = 28
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          74.083333333333320000
          1185.333333333333000000
          34.395833333333340000
          582.083333333333200000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = 'MAME'
        Color = clWhite
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -27
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 20
      end
    end
    object PageHeaderBand1: TQRBand
      Left = 38
      Top = 132
      Width = 718
      Height = 183
      Frame.Color = clBlack
      Frame.DrawTop = False
      Frame.DrawBottom = True
      Frame.DrawLeft = False
      Frame.DrawRight = False
      AlignToBottom = False
      BeforePrint = PageHeaderBand1BeforePrint
      Color = clWhite
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        484.187500000000000000
        1899.708333333333000000)
      BandType = rbPageHeader
      object PHeader: TQRLabel
        Left = 196
        Top = 10
        Width = 325
        Height = 36
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = True
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          95.250000000000000000
          518.583333333333300000
          26.458333333333330000
          859.895833333333300000)
        Alignment = taCenter
        AlignToBand = True
        AutoSize = True
        AutoStretch = False
        Caption = #51204#46020#44552' '#51221#49328' '#48372#44256#49436
        Color = clWhite
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -35
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 26
      end
      object QRA_3: TQRShape
        Tag = 7
        Left = 0
        Top = 112
        Width = 69
        Height = 70
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          185.208333333333300000
          0.000000000000000000
          296.333333333333300000
          182.562500000000000000)
        Shape = qrsRectangle
        VertAdjust = 0
      end
      object QRB_2: TQRShape
        Tag = 5
        Left = 377
        Top = 112
        Width = 69
        Height = 70
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          185.208333333333300000
          997.479166666666800000
          296.333333333333300000
          182.562500000000000000)
        Shape = qrsRectangle
        VertAdjust = 0
      end
      object QRB_3: TQRShape
        Tag = 4
        Left = 445
        Top = 112
        Width = 69
        Height = 70
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          185.208333333333300000
          1177.395833333333000000
          296.333333333333300000
          182.562500000000000000)
        Shape = qrsRectangle
        VertAdjust = 0
      end
      object QRB_4: TQRShape
        Tag = 3
        Left = 513
        Top = 112
        Width = 69
        Height = 70
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          185.208333333333300000
          1357.312500000000000000
          296.333333333333300000
          182.562500000000000000)
        Shape = qrsRectangle
        VertAdjust = 0
      end
      object QRB_5: TQRShape
        Tag = 2
        Left = 581
        Top = 112
        Width = 69
        Height = 70
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          185.208333333333300000
          1537.229166666667000000
          296.333333333333300000
          182.562500000000000000)
        Shape = qrsRectangle
        VertAdjust = 0
      end
      object QRB_6: TQRShape
        Tag = 1
        Left = 649
        Top = 112
        Width = 69
        Height = 70
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          185.208333333333300000
          1717.145833333333000000
          296.333333333333300000
          182.562500000000000000)
        Shape = qrsRectangle
        VertAdjust = 0
      end
      object QRS_2: TQRShape
        Tag = 5
        Left = 377
        Top = 81
        Width = 69
        Height = 32
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          84.666666666666680000
          997.479166666666800000
          214.312500000000000000
          182.562500000000000000)
        Shape = qrsRectangle
        VertAdjust = 0
      end
      object QRS_3: TQRShape
        Tag = 4
        Left = 445
        Top = 81
        Width = 69
        Height = 32
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          84.666666666666680000
          1177.395833333333000000
          214.312500000000000000
          182.562500000000000000)
        Shape = qrsRectangle
        VertAdjust = 0
      end
      object QRS_4: TQRShape
        Tag = 3
        Left = 513
        Top = 81
        Width = 69
        Height = 32
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          84.666666666666680000
          1357.312500000000000000
          214.312500000000000000
          182.562500000000000000)
        Shape = qrsRectangle
        VertAdjust = 0
      end
      object QRS_5: TQRShape
        Tag = 2
        Left = 581
        Top = 81
        Width = 69
        Height = 32
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          84.666666666666680000
          1537.229166666667000000
          214.312500000000000000
          182.562500000000000000)
        Shape = qrsRectangle
        VertAdjust = 0
      end
      object QRS_6: TQRShape
        Tag = 1
        Left = 649
        Top = 81
        Width = 69
        Height = 32
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          84.666666666666680000
          1717.145833333333000000
          214.312500000000000000
          182.562500000000000000)
        Shape = qrsRectangle
        VertAdjust = 0
      end
      object QRScom_1: TQRShape
        Tag = 7
        Left = 0
        Top = 81
        Width = 69
        Height = 32
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          84.666666666666680000
          0.000000000000000000
          214.312500000000000000
          182.562500000000000000)
        Shape = qrsRectangle
        VertAdjust = 0
      end
      object QRLcom_1: TQRLabel
        Tag = 7
        Left = 6
        Top = 89
        Width = 58
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          15.875000000000000000
          235.479166666666700000
          153.458333333333300000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #49548'    '#46301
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
      object Qrl_3: TQRLabel
        Tag = 4
        Left = 448
        Top = 84
        Width = 62
        Height = 26
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          68.791666666666680000
          1185.333333333333000000
          222.250000000000000000
          164.041666666666700000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = 'Qrl_3'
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
      object Qrl_4: TQRLabel
        Tag = 3
        Left = 516
        Top = 84
        Width = 62
        Height = 26
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          68.791666666666680000
          1365.250000000000000000
          222.250000000000000000
          164.041666666666700000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = 'Qrl_4'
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
      object Qrl_5: TQRLabel
        Tag = 2
        Left = 584
        Top = 84
        Width = 62
        Height = 26
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          68.791666666666680000
          1545.166666666667000000
          222.250000000000000000
          164.041666666666700000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = 'Qrl_5'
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
      object Qrl_6: TQRLabel
        Tag = 1
        Left = 652
        Top = 84
        Width = 62
        Height = 26
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          68.791666666666680000
          1725.083333333334000000
          222.250000000000000000
          164.041666666666700000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = 'Qrl_6'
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
      object Qrl_2: TQRLabel
        Tag = 5
        Left = 380
        Top = 84
        Width = 62
        Height = 26
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          68.791666666666680000
          1005.416666666667000000
          222.250000000000000000
          164.041666666666700000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = 'Qrl_2'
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
      object QRDBText9: TQRDBText
        Left = 7
        Top = 5
        Width = 73
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          18.520833333333330000
          13.229166666666670000
          193.145833333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Color = clWhite
        DataSet = GC8900S.CDSet3
        DataField = 'c_SheetNo'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 12
      end
      object QRA_2: TQRShape
        Tag = 8
        Left = 68
        Top = 112
        Width = 69
        Height = 70
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          185.208333333333300000
          179.916666666666700000
          296.333333333333300000
          182.562500000000000000)
        Shape = qrsRectangle
        VertAdjust = 0
      end
      object QRShape15: TQRShape
        Tag = 8
        Left = 68
        Top = 81
        Width = 69
        Height = 32
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          84.666666666666680000
          179.916666666666700000
          214.312500000000000000
          182.562500000000000000)
        Shape = qrsRectangle
        VertAdjust = 0
      end
      object QRLabel4: TQRLabel
        Tag = 8
        Left = 73
        Top = 89
        Width = 58
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          193.145833333333300000
          235.479166666666700000
          153.458333333333300000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #50696'    '#49328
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
      object QRA_1: TQRShape
        Tag = 9
        Left = 136
        Top = 112
        Width = 69
        Height = 70
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          185.208333333333300000
          359.833333333333300000
          296.333333333333300000
          182.562500000000000000)
        Shape = qrsRectangle
        VertAdjust = 0
      end
      object QRShape17: TQRShape
        Tag = 9
        Left = 136
        Top = 81
        Width = 69
        Height = 32
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          84.666666666666680000
          359.833333333333300000
          214.312500000000000000
          182.562500000000000000)
        Shape = qrsRectangle
        VertAdjust = 0
      end
      object QRLabel12: TQRLabel
        Tag = 9
        Left = 141
        Top = 89
        Width = 58
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          373.062500000000000000
          235.479166666666700000
          153.458333333333300000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #44048'    '#49324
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
      object QRS_1: TQRShape
        Tag = 6
        Left = 309
        Top = 81
        Width = 69
        Height = 32
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          84.666666666666680000
          817.562500000000000000
          214.312500000000000000
          182.562500000000000000)
        Shape = qrsRectangle
        VertAdjust = 0
      end
      object Qrl_1: TQRLabel
        Tag = 6
        Left = 312
        Top = 84
        Width = 62
        Height = 26
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          68.791666666666680000
          825.500000000000100000
          222.250000000000000000
          164.041666666666700000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #44368#50977#50672#44396' '#49892'    '#51109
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
      object QRB_1: TQRShape
        Tag = 6
        Left = 309
        Top = 112
        Width = 69
        Height = 70
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          185.208333333333300000
          817.562500000000000000
          296.333333333333300000
          182.562500000000000000)
        Shape = qrsRectangle
        VertAdjust = 0
      end
    end
    object ChildBand2: TQRChildBand
      Left = 38
      Top = 698
      Width = 718
      Height = 50
      Frame.Color = clBlack
      Frame.DrawTop = False
      Frame.DrawBottom = False
      Frame.DrawLeft = False
      Frame.DrawRight = False
      AlignToBottom = False
      BeforePrint = ChildBand2BeforePrint
      Color = clWhite
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        132.291666666666700000
        1899.708333333333000000)
      ParentBand = SBand1
      object PAGE: TQRLabel
        Left = 344
        Top = 18
        Width = 29
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          910.166666666666700000
          47.625000000000000000
          76.729166666666670000)
        Alignment = taCenter
        AlignToBand = True
        AutoSize = True
        AutoStretch = False
        Caption = 'PAGE'
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRImage1: TQRImage
        Left = 400
        Top = 4
        Width = 313
        Height = 42
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          111.125000000000000000
          1058.333333333333000000
          10.583333333333330000
          828.145833333333300000)
        Picture.Data = {
          0A544A504547496D616765CEB80000FFD8FFE000104A46494600010101009600
          960000FFDB0043000302020302020303030304030304050805050404050A0707
          06080C0A0C0C0B0A0B0B0D0E12100D0E110E0B0B1016101113141515150C0F17
          1816141812141514FFDB00430103040405040509050509140D0B0D1414141414
          1414141414141414141414141414141414141414141414141414141414141414
          14141414141414141414141414FFC000110800BE04D803012200021101031101
          FFC4001F0000010501010101010100000000000000000102030405060708090A
          0BFFC400B5100002010303020403050504040000017D01020300041105122131
          410613516107227114328191A1082342B1C11552D1F02433627282090A161718
          191A25262728292A3435363738393A434445464748494A535455565758595A63
          6465666768696A737475767778797A838485868788898A92939495969798999A
          A2A3A4A5A6A7A8A9AAB2B3B4B5B6B7B8B9BAC2C3C4C5C6C7C8C9CAD2D3D4D5D6
          D7D8D9DAE1E2E3E4E5E6E7E8E9EAF1F2F3F4F5F6F7F8F9FAFFC4001F01000301
          01010101010101010000000000000102030405060708090A0BFFC400B5110002
          0102040403040705040400010277000102031104052131061241510761711322
          328108144291A1B1C109233352F0156272D10A162434E125F11718191A262728
          292A35363738393A434445464748494A535455565758595A636465666768696A
          737475767778797A82838485868788898A92939495969798999AA2A3A4A5A6A7
          A8A9AAB2B3B4B5B6B7B8B9BAC2C3C4C5C6C7C8C9CAD2D3D4D5D6D7D8D9DAE2E3
          E4E5E6E7E8E9EAF2F3F4F5F6F7F8F9FAFFDA000C03010002110311003F00FD53
          A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800
          A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800
          A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800
          A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800
          A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800
          A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800
          A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800
          A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800
          A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800
          A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800
          AA7A96B161A2C0B36A17B6F610B36C125CCAB1A96C138CB11CE01FCAAE578B7E
          D5C48F87BA7E0E3FE2669FFA2A5AE7C45574694AA257B1E9E5B8458EC653C349
          D949DAE7A5FF00C27DE18FFA18F49FFC0E8BFF008AA3FE13EF0C7FD0C7A4FF00
          E0745FFC557C07BDBFBC7F3A37B7F78FE75F37FDB53FE45F79FA87FA8943FE7F
          BFB91F7E7FC27DE18FFA18F49FFC0E8BFF008AA3FE13EF0C7FD0C7A4FF00E074
          5FFC557C07BDBFBC7F3A37B7F78FE747F6D4FF00917DE1FEA250FF009FEFEE47
          DF9FF09F7863FE863D27FF0003A2FF00E2A8FF0084FBC31FF431E93FF81D17FF
          00155F01EF6FEF1FCE8DEDFDE3F9D1FDB53FE45F787FA8943FE7FBFB91F7E7FC
          27DE18FF00A18F49FF00C0E8BFF8AA3FE13EF0C7FD0C7A4FFE0745FF00C557C0
          7BDBFBC7F3A37B7F78FE747F6D4FF917DE1FEA250FF9FEFEE47DF9FF0009F786
          3FE863D27FF03A2FFE2A8FF84FBC31FF00431E93FF0081D17FF155F01EF6FEF1
          FCE8DEDFDE3F9D1FDB53FE45F787FA8943FE7FBFB91F7E7FC27DE18FFA18F49F
          FC0E8BFF008AA3FE13EF0C7FD0C7A4FF00E0745FFC557C07BDBFBC7F3A37B7F7
          8FE747F6D4FF00917DE1FEA250FF009FEFEE47DF9FF09F7863FE863D27FF0003
          A2FF00E2A8FF0084FBC31FF431E93FF81D17FF00155F01EF6FEF1FCE8DEDFDE3
          F9D1FDB53FE45F787FA8943FE7FBFB91F7E7FC27DE18FF00A18F49FF00C0E8BF
          F8AA3FE13EF0C7FD0C7A4FFE0745FF00C557C07BDBFBC7F3A37B7F78FE747F6D
          4FF917DE1FEA250FF9FEFEE47E8869DAA596B16FF68B0BC82F60C95F36DE5591
          723A8C838CD5AAF25FD98C93F0C533CFFA5C9FC96BD6ABE970F51D6A51A8D6E8
          FCB330C2AC162EAE1A2EEA0DABFA0514515B9E7851457827ED09FB5149F02FC6
          BE16D013C36BAC8D6D726E1AF4C1E4FEF027DDF2DB775CF51401EF74D9245890
          BBB0445E4B31C014EAF2DFDA8FFE4DEBC7BFF60B97FA5007A7C5324D1878DD64
          43D194E41A7D784FEC3BFF0026BFE0DFFB7CFF00D2C9ABD83C59E22B6F07F85F
          57D76F4E2D34CB496F26EBF72342E7A027A0EC0D005FBABDB7B18CC9733C56F1
          8049695C28C0E49C9AABA2F89349F125AC775A4EA965AA5B480949ACAE12646C
          1C1C32920E0F15F02FC2FF0085FE21FDBBB5ED73C6DE36F115CE99E1EB3B9367
          6961A7ED211B6EEF2E30D908143A12C5496DDEB9234FE2F7EC6575F007C2D2FC
          40F873E2ED523D4B431F69B88EE9915DA30CB964650A3E5E4956043018F62C47
          DF145793FECC1F1827F8DDF0874CF10DF4221D52377B2BED8308F3478CBAFA06
          52AD8EC491DABD6290C28AF11FDB33C4FABF83FF0067BF106ABA1EA575A4EA50
          CB6A23BBB395A291035C46A40607232091F8D7CC9E0DF097C4DF16F85349D69B
          F692B3D30EA16D1DC9B3BBD7E559A1DCA0EC71BB861D0D303F4268AF83BFE158
          FC4CFF00A3A0D2BFF0A193FF008AAFB17E14691A9E83F0E740B1D675B5F126A5
          15B0F3B56595A517592583876E5810473480EB28AF1DFDADBC75AE7C37F80FAF
          EBFE1CBF6D3757B692D84572B1A485435C46ADC38239562391DEBA8F81FE25BE
          F15FC1FF00076B3ABDDFDAF53BED2E0B8B99D9554C923202CD85000E7D050077
          549D3935F3378EBE2E78B349FDB53C15E08B3D61A2F0B6A1A789EE74F10C4448
          FB2E0E7795DC3FD5A743DAB6B5EFDB63E0DFD8751B3FF84B585CF97243B3FB32
          EFEF608C67CAC75A607BDC1750DD67C99A3976F5F2D8363F2A96BE1DFF008261
          9DDA6FC44EFF00BEB1FE5715F715200A2BC13C29FB5149E26FDA3F56F8567C36
          B6E962D38FED5FB6962FE5AEEFF55E58C67FDEAF7BA008A6B98AD80334A91027
          00BB019FCEA5AF8E3FE0A59FF221F833FEC2AFFF00A2ABEC58FF00D5AFD2801D
          4514500145145001451450014514500145145001451450014514500145145001
          4514500145145001451450014514500145145001451450014514500145145001
          4514500145145001451450066EA9E24D2342B8B1B7D4B54B2D3EE2FA5F26D22B
          AB8489AE24C81B230C4176E470327915A55F2F7ED81FF2543E007FD8D51FFE8E
          B6AFA86800A28A2800A293A726B3F4DF11693ACDD5E5B69FA9D9DF5CD93F9575
          0DB5C248F03F3F2B8524A9E0F07D0D3B36AE8575B1A3451452185145739A5FC4
          4F0DEB5AA788B4EB2D66D67BAF0F151AA80F85B42CACC03B9F946023679E369C
          E2AE3094937157B12E4A364DEE74745780789BE2F78CB5CF12F8367F0DDA43A5
          F83F55D7AD6CADE6BA8B7DEEB301DD24F2C519FF005302C71BB6E61B997E6014
          609E8F5EF157883E25789B55F0EF847548B40F0E68EDE4EB5E298C2C932DC0C3
          3DA5B2B7CAAEA841795B704DE001B81C76BC1548DB99A5D5F974D7CFC95DDF4D
          EE72AC54257E54DFEBE9FE67AC2CF1B4CD10914CAA325030DC07A914E92458D7
          73B2A2E40CB1C75E05782FECBFE07D32D351F1978D74AFB4CBA5EB5731DA6997
          57F34B3DCDD5B5B82AD72F2C8C59BCE94C8C3B6D0A4601C0EE7E3F780E6F899F
          07FC49A0D9A79F7D340B71691EF28249E1759A252C0820178D470475EA3AD4D4
          C3D3A788545CF4BA4DDB6BDAFA5FA7AF42A15A72A2EAF2EBAD95F7EDADBA9E87
          457CFF00E0DF184FF0EFC1DA7F8CA1D6B50D7FE16DEC31B4D6FA96E9AFFC3A49
          DAC4C87E79A247251D1C178B6E41655206C78D7E2C78B7C2BF18E3D2B4FD121F
          11F8664D0E3D4DAD6CDF17E156764B89E1CFCB2840F07EE890CDBFE4C90455BC
          0D4E7718BBEFE5B6EB5D9AEABF4D4958A872A94976F3DF67E8CF68A2B1BC3FE3
          0D1BC53E1AB2F10699A84371A3DE20786E89D8AD96DB83BB041DDF2ED3820F18
          CD6CD704A2E2ED256675A9292BA0A2A96B7AA2687A2DFEA32234B1D9DBC970C8
          BD582296207BF15C5F847E38F85FC69E29B2D074FBC56BBBFD0EDF5FB2666005
          CDBCAD2290809CEE431FCC31919F638D2346A4E2E718DD2DC89548464A327AB3
          D068A28AC4D028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A2
          8A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A2
          8A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A2
          8A0028A28A0028A28A002BC57F6AFF00F927BA7FFD84D3FF00454B5ED55E2BFB
          57FF00C93DD3FF00EC269FFA2A5AE0C7FF00BB4FD0FA2E1EFF0091AE1FFC47C9
          D56B4AD2EEB5CD4ADB4FB28BCFBCB99045144081B98F4192401F8D55AEDFE09E
          9B2EA9F153C371C38063BA13B16CE36A02E7A7B0C7D48AF83A50F695230EED1F
          D0D8BADF57C3D4ADFCA9BFB95CE67C41E1DD47C2BAB4DA66AB6C6D2FA10A5E16
          65623700C395247423BD58F08F84F50F1BEBB0E91A5AC6D792AB3A899F62E146
          4F3F4AED7E3AC127883E366A767A7A1B9B99A4B7B68E35E0B49E5A2EDE71DFF0
          AEB3E05FC2CF15F85FE24D86A3AAE8B359594714CAD33BA100942074627AD764
          30BCD89F6714DC54AD7F2B9E1D6CD951CAD62AA4A31AAE9F324DDAEF96FA26EE
          F53C475AD26E341D5EF74DBB0A2EACE668250872BB94E0E0F71915DA7C36F83B
          A87C41B4BAD4A4BC8746D12D7225D42E064640C90A32338E32490066B1BE2930
          5F895E29C9C7FC4CEE3FF461AF47F85DE38F0D6B9F0D2FBC01E22D486886E242
          61BE0AAA84170E37363190C3F8BA838CF1C2A14A93AF2854D95EDADAEFA2B979
          862B170CBE15F0EBDE972F334AEE29EED47ADBB07FC281F0EEBA16DFC33E3ED3
          F52D5047BBECD2143E630C671B5B2A3AF66AF1DD6347BCF0FEA975A76A1035B5
          E5B398E589BA823F98EF9EF9AF6BF09F80FC15F0EF5CB7F11EA7F10B4FD4534F
          7F361B7D35D7CC67E7008576623D80E7A1E2BCC7E2878DA2F1FF008E350D6618
          FC8B794AC70A37DED8A02A96E7A9C67F1AD3154E9C69A9594657D93BE9DFAD8E
          6CAB1589AB8995353955A5CB7E694796D2BECB457D35DB4EE3340F86BE27F14E
          9E2FF49D1AE2FAD0B141347B71B8751C9A9359F859E2CF0F69B3EA1A96877369
          65080649A4DBB5724019C1F523F3AEC3E1868BF13B54F0CF99E12D45ADB4959D
          D7CB1711A7EF382DC30CF715EBD7FE0CF1BEADF046FF0043D5645D5BC497D30C
          F9B3AA88A3122B01BBA1E133FF0002F6AD68E0E35A9B928CAF6BF937E4726373
          CAB83C4AA72A949C79D45ABBE649BD5BD6CACB73E7593E16EBB1683A1EB0C96F
          F62D6678EDAD0F9BF3177CEDDC31C0F94D65F8C3C23A8F81F5C9748D5044B791
          A2BB085F7AE1864738AFA1FC5DA0DE7863E1B7C32D2AFD163BCB5D6AD2395518
          300D893A11D6B8EF8B9E1F4F157ED1B6BA44AFE5C577F658E461D766DCB63DF0
          0D15B051A70F76FCDEEAFBD7F98F019E54C4567ED1AF66954775DA124975EDF7
          9E71E19F85FE2AF18591BCD23459EEED01C09B72C68C7907697237631DB38AC0
          D4B4BBCD1EF24B4BFB59ACEEA3387867428C3F035EDFF1BBE2C6B3E17F15FF00
          C233E1AB86D0B4ED2A28E3DB6C8ABB98A06E383850AC063D735ADAF787EF3F68
          4F85DA2EBB65042FE29B394DACE77796AEA09DC39E067E57F6C91512C2529395
          2A2DB9C7EE7DEDD4D69E738AA71A58AC64231A157669BBC6EAF172BE967E56B1
          E2DA6FC3CD6355F065FF008A20580E9362E63999A4C3EE1B7A2E39FBE2B99AFA
          561F046ADE01FD9C7C5BA76B31470DD3CCD3AAC72071B0F9401C8F7535F35573
          62A87B0E456B36AEFD4F532ACC1E60EBC934E319B516BAAB27FA9F60FECC5FF2
          4C53FEBEE4FE4B5EB55E4BFB317FC9314FFAFB93F92D7AD57DB607FDDA9FA23F
          07CFBFE46988FF0013FCC28A28AED3C20AF823F6C1D52CBC5DFB5D7C36F0BDC4
          F1C5696B258C37334720DF199AE72C1B3C2909B1867B3035F5E7C64F8C9E1EF8
          23E0E9F5FD7E7E394B5B28C8F3AEE5C70883F99E80726BE0EF87FF00B39F8CBF
          6B8B5F19FC48D6EFBFB3750BE627496951962B99948F94646442AABE5823383E
          BB482D08FB5FF68EF8EC9FB3DF816D3C47268ADAE8B8D423B0FB3ADD7D9F6EE8
          E47DDBB637FCF3C631DFAD7C87F153FE0A116FF12BE1DF883C2EBE06934F6D56
          D1AD85D1D5449E5E7F8B6F9233F4C8AF4CFD93FF00688D58EBCFF087E28C460F
          1269EC60B0BAD431BE62BC08642DF79F1CA3FF0010F5382DED7FB5069F6B17EC
          FBE3D64B6851869726196300F6F6A00C2FD877FE4D7FC1BFF6F9FF00A59357B0
          F8B3C3B6DE30F0BEB1A15E0CDA6A7672D9CDD7EE48850F420F43D88AF9EFF665
          935F87F621D364F0B2EFF122D96A274E5C21CCFF00699F60C3FCBD71D78AF33F
          EDEFDB2BFE7C23FF00C07D3E80395F86BF11BC61FB08F88357F09F8C3C373EAD
          E10BCBB3710DFD92ED0D2150BE6C4E461F7222831B10415EA39CEC7C5AFDB135
          6FDA1BC3B73E01F869E0CD5259F588C41753DC22C92AA16F99551772A8200CC8
          CDC027818DD4EF1078B7F6BAD2745BED4755B1B75D3EC607BA9E492D34F7091A
          29666C60F400F4AE73E18FC66FDA6BE28E9775AA783D6D2FED2DE6FB34D34361
          63161F686DBF328278607F1A623EC3FD997E0ECDF03BE12E9DE1CBDB84BAD4DA
          492F2F5E227CB12BE3E55F655555CF7209E338AF56AF867FB7BF6CAFF9F08FFF
          0001F4FAF55F863F163C7DF0CFE1EF88BC49F1EFCCB186DEEE08AD1E0B6858ED
          7041F960EBF363AD219A1FB787FC9B2789BFEBB59FFE94C75F197837E18FC00D
          4BC27A45DEBDF15F52D2B5A9AD6392F2C63D3A5758262A0B2061110403C6726B
          E9FF00885FB5D7C02F8A5E15BAF0E788AFB52BCD26E991A5852CE78C928E1D7E
          65C11CA8AF20FB57EC71FF003E7AC7FDF57BFF00C550072FFF000A8FF66AFF00
          A2CDAA7FE0AE6FFE335FA15F09AE346B8F865E171E1DD41B55D0E1D3A1B6B4BD
          78DA369A38904618AB00413B3B815F0EFDABF638FF009F3D63FEFABDFF00E2AB
          DA7C1BFB667C0AF00F8634FF000FE8BA8EA56DA5D847E55BC4D6533955C938DC
          D927927AD0074DFB777FC9B1F8A7FEBAD9FF00E95455E1BF0A7F601F0DF8FBE1
          AF867C4973E29D5ED6E354B086EE48618E3288CEA09032338E6BE84F1A5AE91F
          B617C01BFB3F0B6AED65A7EA9322C77D756ADF2B433AB3028483D508EBDEBE79
          8FFE09AFAFC68A89F1263545180AB612003FF22D00627857E0AD87C07FDB8BC0
          1E1CD3B51BAD52DE4B56BC335D850E19A1B8523E5E31F20FCEBA6D7B4DFD8E7F
          E2624CEBFDA3FBCEB2EABFEB79FC3EF7E15D4FC18FD84F54F85BF15341F185DF
          8D61D5D74C77636FF6264670D1BA6031738C6FCF4ED5EBFAC7ECA7F0AEE2D2F6
          48FC0DA6BDE489232B7CF92E41C1FBDEB401F3E7FC130BFE41BF1131D3CEB1FE
          5715F71D7C9BFB037C21F17FC27B1F1AC7E2CD126D19AFA5B46B6133A3798104
          DBB1B58F4DCBD7D6BA0FDB13F698B3F84BE14B9F0CE8775E778E35587CA86387
          E63651B70657F462A4EC1D7383D07201E35FB2D6A965E3EFDB6FE206BEF3464A
          477D2D91B79079728F3D2204673B818C96E3EBD2BEF7AFCD587F63FF00881F0E
          FE15689F13B41BDBAB5F1AD8B36A373A5C4A567820C02BB46325C0DC5E33D436
          3B10DF5EFECB3FB47597C7EF06EFB930DA78AB4F01351B18CE3774C4D1A939D8
          C7F23C7A1201E4BFF052CFF910FC19FF006157FF00D155F62C7FEAD7E95F1D7F
          C14B3FE443F067FD855FFF004557D8B1FF00AB5FA5003A8A28A430A28A2800A2
          8A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A2
          8A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A2
          8A2803E5EFDB03FE4A87C00FFB1AA3FF00D1D6D5F50D7CBDFB607FC950F801FF
          0063547FFA3ADABEA1A60145145203E7EF8F365E24F89FE336F046812C02DB45
          D2E1D7EF74BBB91A3875A324EF1C76723A105632B0CFBB2704B26430CE24F09F
          C3DF867F183C1DBF40F0FC7E06F126939B376D3A05B3D5343BA50328C54027A0
          EB9575F504D741F13DAF7E19F8EADBE25DA69D3EABA39D3C695E21B7B452F3C3
          6C9234915DA2632C222F2EF55E4AC99E76F1378A3C223C4579A6FC4DF8737769
          2F887ECCA731CA05A6BB6679104CC38CE398E4EA8D8CE5722BE82355C68C2307
          CABA35FCDD54BD7CF656E9B78F2A69D49B92E67D579746BD3F3F32C7C31F889A
          BB6B53781BC731476BE33B288CD0DE42BB6DB5AB6040FB4C1FDD6190248FAA93
          C7CA463D035ED7B4FF000BE8D79AB6AD790E9FA6D9C4D35C5D4EDB523403924D
          79DF8835AF08FC4EF07E9DA85D6A72786F528B504B5B1BA9B6C3A8695A9B1D82
          1DA73893276B21CABA139CA1CD7146EEFF00E2E78D2F3C3FE3CD2AD8687E004F
          B56B90A7EF2CF56BC68C496CEB1E49312C24CA637E8EEAB87DBBAB9BEAF1AD27
          51AE54BE25FF00C8FABB2B746FB1BFB674E3C89F337B3FF3F4DFCD2EE765F10B
          E204DE25F0B78574BF06DE347A978E557EC37DB195AD6C5A212CD778382AC913
          0DA0F3BDD38EB8F06D3BC0FA0DB7C71D7FE1AE950C765E0A9DAC9B5A591F699E
          1D3EDBCF996473CB7992DEDA176272C37F38041D9FD9F7C63A35D6B7F0FE2B4D
          6AD7C49E21B1F01DDAC365A7DDC2DE587B9B774B79416063902085429C6023E7
          EED5383C17F18BC3B6BA76B3A6FC3DB7FF0084BECEEAFAF6FAF25D6EDA6B7D49
          6EE5596EA0683682A1BCB8D50AB02BB075048AF6A8D3FAAB9D05251D1EED2D6E
          ED2D6DB72AB766EE799527F5851AAD5FD137A595D69DEEFEEB189E36FDA5AEBC
          49F15359F167867FB02F3C35E0BD225FEC95D62EDE17D4A795FCA927B4455CC8
          FB93C95C8230DC11E6574FA6E9FAF78B3F67DF09683E11D3E5D6FC1F7962DFF0
          95CDA56A1145ACCD74FB8DD5B049D02AB199DB7966DC57206382DCB5978A3C11
          E30D423D0F5AF8097BE1BF1E58DC2AC51F844DA5BDDDBCA06F5995F7C271BA23
          B4FCEBF2F27E6C1D2D0740F1841AE6B77D7DE05F885A7EA8D228B2F13F87DF4E
          B4BFBD8793B750B7F3FECF348A491E6ED2CC3FB86BB2A429D3846318A838DADC
          CD3BF67A4B5D5B95D757A27D39A329CA4E52939295F64F4EEB55A6C959F6DD18
          FA1D9F8FFC6161A868FE0DD43C456DE1BD1A4B78B5AF09F8835588EB135AAB27
          FA3C31F911B5A131AB85659B6B8C6181040D6D52CFC63E055D5BC49E1592FF00
          E1C7C22778A33E1BBB920D3F5091F66247B54B88E5F24BB655620519DFE60067
          71D48E0F8933F8C343F116A365F112FAF74B977068FC3FA25BBCD0923CCB7774
          BB04C6E00C839C10AC39506B43C6FA878EFC4DE3E83C4D67E06F1640F6F07D9E
          CADF50D1B4EBB1A6E7EFCD6E0EA0ABE731FE3756C0014719CC3A8B9ED7872B5A
          EBD74EFBBD3495AF1575AE85A87BB7F7AFD3FAE8BBABEBF790FC01B3F1669BAD
          5C8D3FC2DE241F0C7C40B2DCEA91F8E5ED60B88257003CF16C6DCE24192EAE8A
          0FDE0C4E41F3FF000FFC67BEF0EE9BE08F12E9DA236B1E18F03EBD79E139F5CB
          7D41649EF2C5F7040B6EABBA40B12DB481836331B6100F98749E368FC73A9787
          EF2EFC47E16F885E3692DF6CA34FD6C69DA6E8EB1A1DC649A0B4B82D395009D8
          C76B70081806B9F917E0D69BA5DBF8D3C6BA078D3C637B3DB42905D5CF8765D3
          34F9479788A3B64558A10A53EE06762400158F02B584613729D48F37369686BD
          1AEEB569DAEEDB5ED2E99C9CA294612E5B6BEF69D53ECF4BAD95FD51DA7C785D
          3F43BA860B19D6EBC03F10EE74FD567517045B8923BDB66BA7500F11CF6D2191
          FA01E4B313F371ED3F0C758D53C33E2BD5FE1EEBF7CDA84B6512DFE857F364CB
          77A73315D92364EE961601198E0B2B46C724B57CDF716707C4ED045A49F0F3C5
          5E08F05683697D1695A4C3A0DEDCDDC8D751322CCDD142A921C47197E7A903AF
          AAE99E2ED53C59AF7C00D7F53D32FB45F10DD49A8586A96D7D68F6D2A9FECF91
          E5428EA3E4696089C1031F2AE3D2BCEC4D26E82A52E9CD7EE9A578F757E58D9D
          B4D7B9D946A7EF5D45D6D6F46ECFF17757FC8F7ABA8EC7C51A2DE5B25C2DC595
          D472DAC925BC81BAE51C0232320E47B115F0AF85FE0AF84BC1FE32B6D3F5CD5A
          2F0C6A16E4E8FBAFA792DED2F963936A5FE997C84882E86E2CF0127E76954800
          923BCF85716B7A5FC34F0B49078826D0B4AF895A6BADC6A70A0DDA6EB922B3AD
          C293C059C0642A36E1D1769566ACFF00873AC0F0FF00856E9BC3BE1CB7D6A3D2
          ED9A1F1378361569ED75EB65DD18D5F4E3283E717DAC189C89065492C149BC2D
          2A98355614E774DDB4D3BAD5BD16B75F73BAD1935EA4312E9CA71D56BDFB3D3B
          E9AFE8F547B6E9765F13347D356E3C35E32D03E2369A8DB55759885BDC32AFDE
          51756D9466E368DD177CB138E7AEF007C4B4F195E5FE91A869377E1BF13E9A91
          C97BA45E9562A8F9D92452AFCB2C64A9C32F4230C14F15F3CFC25F81F75AEF87
          BC33F16BC1FE25FEC6F12EA4F6D7973A2E871416BA37D98C83CDB26811796446
          652EC4B6F42700F4F66F127F67CDFB47F827ECEACFACC3A1EA66E9A1DA4476AC
          F6E23F3B1F30CC80ECCF1C498E6BCCC4D2A4E52A69A6D27AA5CAD38F46B669ED
          7EFF0073EEA352A72A9D9A4EDA3774D3EA9EF7F23D528A28AF04F5828A28A002
          8A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A002
          8A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A002
          8A28A0028A28A0028A28A0028A28A0028A28A0028A28A0028A28A002BC57F6AF
          FF00927BA7FF00D84D3FF454B5ED55E2BFB57FFC93DD3FFEC269FF00A2A5AE0C
          7FFBB4FD0FA2E1EFF91AE1FF00C47C9D5F41FC1FF0EC5F09FC1FA87C42F10A34
          33490795616AC70CEAC460E3AE5CE3E8A09AF9F2B42F3C41A96A3A658E9D757B
          34F6363BBECD6F2392916E393815F1187AD1A12751ABB5B7A9FBD66783A99852
          5878CF960DFBFDDC7B2ED7D9F97E3EEDF122DFFE161F84B48F8A1E1A536DAC69
          FB7EDB0C443B4450E7774E4A373C8E54E7B553F817F153C59E28F89161A76ABA
          D4D7B6524533342E880121091D141EB5E33A7F8A356D274BBCD3ACB50B8B4B2B
          C6569E185F689081819C73FE3C67A576FF00B39DCC367F15B4D967952188433E
          5E460A07EECF735DF4F14EA6269CA2DABB5CDD9BEE7CF62B2A8E1B2CC4D3A894
          D4632F66DABCA31B5D2BBECF6B09AB78D2E7C0BF19BC55A8DA59D9DECAF7B730
          7977C85E3C34B9CE011CF1FA9AF76FB3FC44FF00A07780BFF237F857CCFF0012
          244B8F895E2474659237D4E62194E430321E41AFAA7C41F0D34CB4B889746F87
          DE1BD460299792E9D6DCAB67A00226C8C77CD7660F9E72AA93D13FCEFD933C6C
          F3D851A78494A2B9A51DDA5F6547BCA296FF00334BC5969ABADBD8FF00C23565
          E1979F9FB57F69860A3818D9B07AEEEBED5E53F163C59E31F05E80B0EB3A3F85
          0DBEAC92DAAC9A7C72B3AE5396058800E0F079AEC3FE15FCBFF44B7C25FF0081
          A3FF0091EB84FDA32CF5D6F086866FF44D3F46D3AC2E3C8852CAF4CDF7A32154
          2F969B40087F4AECC5CA7ECA73574FE76FC523C3C9E9D178BA3425CB28B6EEDB
          8DFAB56B4DB7ADBA1C5FC16F86979E3ABA9AEAE7509B4DF0D58B66EE54B83197
          2064A0E78E392C7A0A9BE367C581E30D62DB4FD0AE268340D357CB81A3664333
          6002FD72570005CF3D4F7AF35B5D52F2CAD6EED6DEEE682DAED425C431B95594
          0390180EB83EB556BE6BEB1CB47D9415AFBBEFDBE47EA3FD9BED31CF19889732
          8E9056D15D6ADF76FF0023E93D4A479BE107C28791DA476D5ED09672493FEB3A
          935CBFC64F109F09FED0D06B023F34598B59593FBCBB70C3EB826B6EEF58B093
          E13FC2DB65BDB76B88356B4696112A978C0F332586720723AD70FF00B475D437
          9F15AFA582549A336F000F1B061F73D457AD899F2D1E68BD5727E47C8E55439F
          1CE9D48FBAD565F2734773F163E0F5F7C49D6A1F17783A6B7D56CF548D1A4533
          04DACAA14302C7A6000475041E2A97C5592DBE187C2BD17C0B6F73BF5B924179
          7735B36DDBC92492304E4E14679DABED5E3BA2F8CB5DF0DC3243A56B17DA7452
          1CB476D3B2293EB807DEB2A69A4B899E59A4696573B9A4918B331F524F5AE1A9
          8BA6D4A54E1694B7EDE76F53DDC3E4F898CA952C45652A545DE2AD66EDA4799D
          EDEEF92D7A9EF1E0EB89AEBF65FF0018BCD2C933FDADC6E91CB1C620E326BC12
          BDC7C157D6F1FECCBE2EB77B8896E1EE9CAC4CE0391887A0EBDABC3AA316EF1A
          5FE1FD59BE4F1E5AB8CD3FE5E3FF00D2627D83FB317FC9314FFAFB93F92D7AD5
          792FECC5FF0024C53FEBEE4FE4B5EB55F6581FF76A7E88FC3F3EFF0091A623FC
          4FF30A28A2BB4F08F03F8B7FB22E8BF19BE2B699E2AD7B5BD4A5D26D60092E89
          E6931BBAB0C6C24FEED1803BD540248C820926BDD34FD3ED749B0B7B2B1B78AD
          2CEDE358A1B7850224680602A81C00076AB1450078C7C69FD967C2BF1AFC57A0
          7887509AE74CD4F4D953CF9EC4847BB854E446CDD5483D1C720123D08D3FDA7A
          3117ECEBE3B452C557499146E62C78C752793F535EA95E5BFB51FF00C9BCF8FB
          FEC152FF004A60735FB0EFFC9AFF00837FEDF3FF004B26AF56F885A5EA9AE780
          BC47A768779FD9FACDDE9D710595DF9AD17933346C11F7AF2B8620E472315E55
          FB0F023F660F06E463FE3F3FF4B26AF60F167FC8ABACFF00D794DFFA2DA803E1
          2BEFD98FF68AD4ACAE2CEEFE2CDADD5A5C46D0CD04DE27BC74911810CAC0A608
          209041EB9AC0B3FD957E377C2AF0C6AD73A37C43D3746D36DE292FEE2DB49D7A
          EA1F30A2124ED58C02DB571CFB735E41F057C33F09BC416BABB7C4AF186A7E18
          B88A48C592585B3CC26521B796DB13E3042FA75EF5E93FF0ADFF0065AFFA2B1E
          23FF00C16CBFFC8D4C93E89FF827AF8D3C41E35F01F8A6E3C43AE6A3AEDC43A9
          2471CBA95DC970C8BE503852E4E067B0AFA73C43E19D23C5DA63E9BAE69767AC
          69EECACD6B7D02CD131072095604641AF03FD8CAD7E17E89A2F89748F86DE29B
          EF13C6B3C5757AD7F6CF0B445D59500DD1A020F96DD33D2BE8FA451F3BFC7ED3
          BE137C03F04DBF88EF7E147877568A6BD8EC8416FA5DB2302C8EDBB2633C7EEC
          FE75F3C7FC35AFC11FFA20BA57FE015A7FF1AAFD03D4F47B0D6ADC5BEA3656F7
          F0060E22BA896450C338386046793F9D65FF00C2BEF0B7FD0B5A3FFE0045FF00
          C4D007C21FF0D6DF0447FCD05D27FF0000AD3FF8D57D51F0BBE1EFC2BF89FF00
          0FF45F14DBFC32F0D58C3A9C3E72DBC9A4DB3327CC570484E7A5617ED85E0DD0
          34BFD9BFC697367A1E9B69731C56FB2682D23475CDCC40E08191C1AE9FF64AFF
          009371F027FD789FFD18F408F4BF0FF86B48F09E989A6E89A5D9E8FA7C6C592D
          6C605862524E490AA00049AC8F8A5A2DB7893E1CF88F4BBDD5D340B4BBB19619
          7549182ADAA95C19092CA001D7923EB5D4D79A7ED2DFF26FFF00103FEC0D71FF
          00A01A433E4FFF008657F03FFD1C9597FE0641FF00C935CBFC4EF803E17F0478
          0B59D7349F8F30788351B284490E9B05DC45E76DC06D1B6E18F424F00F4AE33E
          03693FB3FDF7826593E276B9A8E9DE23FB648121B54B82BE46D4D87E48986776
          FEF9E2BD1FFE11CFD8EBFE86AD6BFEFDDE7FF23D508FA0FF00609BCB8D47F677
          B296EA796E256BFBA06491CB37DE1DCD4FF0EFF635F0DF83FE296A9E39D6354B
          EF166A4F76D3E9E3556F37ECF9C10CECD93248A720313C0C1C646474DFB2FDCF
          C39FF85732D8FC31D46E353F0FD95EC88F25D24AAEB3305765FDE229230CBD06
          39AF5FA4312BC53C2BFB27F84BC19F1B2EFE22E912DD58CB346DB349B76F2EDE
          399F3E63FCA412A47FCB33F28249F40BED945203E38FF82967FC887E0CFF00B0
          ABFF00E8AAFB163FF56BF4AF8EBFE0A5609F02782C019FF89ABFFE8AAFB163FF
          0056BF4A621D4514521851451400514514005145140051451400514514005145
          1400514514005145140051451400514514005145140051451400514514005145
          140051451400514514005145140051451401F2F7ED81FF002543E007FD8D51FF
          00E8EB6AFA86BE5EFDB03FE4A87C00FF00B1AA3FFD1D6D5F50D300A28A290084
          060411915F2C7C44FD9C7C2FE01F1A49E2EFF847CEADE03BC6FF0089C69705C4
          F1368E4924DDDB2C4EA0C3924C91E0ED1F32F0081F545789FED1B3F89FC4573E
          19F05782F566D13C4378F3EB26F54642C366819518719592792DD0E0E4024ED6
          5DC2BD4CBAAD4856E484B954B7D5AD16B7D35D3A1C18CA70953E6946ED6DEBF3
          EE79578ABE05783B5AF1C788F4DF07E9F241A7E8FE146D5D9EC2F269DAE351B8
          0E2C264DEEC19E3486528EA091E675FBB4FF00877E34D63E2F7C23F8AB278363
          4D57C5BE20D5221379773F677B3B7B8B4B7460259369DD02899571901946030E
          0E8FC1FD5ECF43D7FC6FAD6856ADA6C9E26F07D8EB5A4696DBA4449E1FB52DCC
          11264EC58E795018874321C003A7233FECFBAD78857C31E35D6B42D17E1C2697
          A3DBD96B536AFAC4D1B6A48B1469BE64B568FCA6565CAFEFB2C0A0700AE07D27
          32D69D79FC3CB66F577D1B4D5EEEED5B47A3F23C5E57A4E9477BDD2D34D934ED
          65A3BEAB51DA57ECE7E2CF0769F61FF09A7863C13E21F0AF86EC2EA0B1897596
          B2BC589A51379925C981034AAA81776E89705F3D78F47F83BE03F07FC69F08FF
          006C2DDFC408B4DF39ED27D2357F12DEC9692EDC02B1912949A0CF0ACA7076F6
          C62BE7BB4F07C1F12358F0C5C6856FA3BF865FC5D6FA7E97E2759EF6E9AE664B
          6B89595ACEF27976C7BA34DC0EC2C00C641047DB1F0AFE26C3E3486F746D42C8
          683E2ED14AC1AA686C7FD49FE19623FC703819471DB83822B2CCAA56A74F9949
          F36EED75CBAF58DDEEF77A34F47BA34C14294E766B4D95F5BFA3B2D96DBA6B63
          2EEBE1D7867E1DDDF82EDBC37A1D96911C9AE2F9AF6F10124C459DCFCD2487E6
          91B8FBCC49F7AF52AE43C7BFF217F047FD8707FE925CD75F5F2B5A529A8CA4EE
          EDFAB3DEA71517251565FF0000FCACF8CDFB577C63F0CFC5AF1AE99A778BEFAD
          34BB2D6EF2DAD625B684AA4493BAA282539C281DFB5714DFB687C6B5EBE3BBD1
          F5B783FF008DD7EBFDD69D697C9B2E6D61B84CEEDB2C61867D7915F9FBFF0005
          46D36D34FBDF871F65B586DB747A86EF263099C1B7C6702BEFF2ACCB078DAD4F
          08F0B14DADF47B2BFF002F91F239860B1385A53C42C436974D7ABF53DCFF0066
          9F88FAE7C52FD93757D6BC47A8CBAAEB022D4A09AEA64552C1518A80140180AC
          074AEEFC0FF0DFC37F133E017C37B2F1269516A515BE87A74F6F2316496DE516
          D1E1E391486461EAA457C27FB12FC50F147DBB5EF037F6A37FC229FD85A9DEFF
          0067F931E3CEF27EF6FDBBFB74DD8AFD12F81BFF00244FE1F7FD8BDA7FFE9347
          5E267187965F5A7C8ED79732B6964D3F4B7C8F4F2DAD1C6538F32BDA3677EAD5
          8E2FC51E08BEF85FE1FBBD623F8C7AFE85A3DA850EDE20583538A2427180D227
          9ACE588C16763CE307803C13C7DE1BD43C5FE28D0F581E1AF88DF13B46B7B6BC
          89A6F1201A5C5119153CB9A1112C6E9B195C36E8B2C1B20B05515F46FED07E38
          6D0F47D27C296FA75A5E6A3E30B93A45BCDAC440E9B0165259A72DF2B9DB9DB1
          7572303BD7877C36F865A8D8FC4E3F0C7C5FAA5D685A0C366274D1EDF5099EC7
          C5615F3E6428F9FB32200BE6DBA3FCC5B18F2C629E02A4A349E22A35CDAF4577
          1D9BF76D2BDFCFCDD95D862E0A5515186DA7C9EE96B756F97A5DD91A9FB3EFC3
          FBFF008B5F06BC29E1AF11C22E7E1F687706682EA789A3975DD923341B11955A
          2B74DD8C91BA4DA3EEAE777ABFED0177A27863C3BA35C5B09AD7C670CDF67F0A
          C1A446A6EE4B82B8102A701A0200122B61028CF04291BDF17BE2EE81F037C1C3
          50BF40F31468B4ED26DB08F72E8B9D8BD91154659CFCA8A327B03E01A1D80F17
          EA1F073E28EB1A87F6B78A7C45AFFDA0950561D334F4B2BC2D6D0213C448DB4B
          C87EF36189E95843DA62AA3C5D45CB4EF2B2EEECDBFBEDEF3F925D16B2E4A115
          8783BCECAEFB2D12FBAFA2F9BF397C35E05F13F88BE3679DA05AEBFF000D5CC0
          E7C690D8DCAA6986E9B06396C832BA4B249CB1253015B9DAE79FA3FC13F0C742
          F00DC6A377A7457171AAEA4C1EF755D42E1EE6EEE719DA1E5724ED5070AA30A0
          7415C77C0FF8E571F16758F115B5DE92747822F2EFF44690E1EFF4C90BC71DC1
          193D5E293D000C9D7A9F5DAE0C7D7AFCFEC6A2E5B249A4F7EBABEB6E97DAD6DD
          1D784A54B97DA41DEEDEBF868BA7EA14514578E7A41451450079B41F1EBC3B71
          F1B2E3E172DB6A3FF091416E2E1E63127D97698965C06DFBB3B587F0F5AF49AF
          8A7C3BAD58EA1FF0524D6DE1B98CAAD935B7CE766654B48D190038C9054F4F42
          7A57A77C65FDA93C43F0B7C7977E1FD3FE186ADE27B58628A45D46CDE408E5D4
          311810B0E338EBDA988CAD63E2A78AADFF006E8D13C111EB12AF85AE34F69A4D
          37626C6716B2BE738DDF7954F5ED5F4ED7E7DFC33F8937DF15BF6F2F0C6BDA8F
          86EEBC2B72D6334274FBC2C64016CA6C3728A707E95FA09401F20FC4BF8DBF12
          FE2DFC66BEF86DF08648747834562BAA6BD304750EA406CB6182A83F28500B31
          CF400E287C40B8FDA1FF00675B74F18DF78BACFE20F866CCAFF6859B5BAC4CA8
          CE013808081D06F04E33C8C0ACAD77FE127FD8E7E3F78BBC6117876FBC45F0F3
          C4C5AE6E66B4504C123319396E76947320F9B00ABFA8E20F897FB576A9FB4BF8
          46F3C01F0DFC0DAADCDF6AC121BBB8BA0A56088904FDD385C918DCC40001FC00
          3EC5F86FE3BD3FE27781745F14E96196CB53B71322498DD19C90C871DD58329F
          71478E7E23786BE1AE9D05FF0089F58B7D1ACE797C88A6B8CED67C16DBC03CE0
          13F85647C0CF87527C26F84BE1BF0A4F70B7573A75B913CAA72A6577691F6F03
          E50CEC064670057CF9FF00052DFF00924BE19FFB0E2FFE889690CF65FF0086B0
          F845FF0043E697F9BFFF00135C7FED45FB405F782FE0768FE35F87FAA5ADC26A
          1AA456D15E1844B1C91149B76030FEF463B7635A3A6FEC5BF0627D3ED647F04C
          4CEF12B31FB7DDF24819FF0096B5E6FF00B77784748F00FECC7E1FD0742B3161
          A458EBB02416E2477D80C572C7E66258F249E4F7A623AEFDA9BE2A78A3C17FB3
          6E85E27D0B547D2F5ABB9AC7CDB98514E4490B338C30200240AF69F03EADA86A
          9F0BFC3FA9BFFA7EAB71A3DBDCB6F213CE99A056E4F41963F866BE22FDA63F68
          8F87FF0010BF670F0FF85B40D7BEDFAEDAC96265B5FB1CF1ED11C2CAFF0033A0
          538240E0F3DB35EA7F1DBE1ECDE25FD9A7C19E275F195E7852DFC33E1C8EE648
          ECE366378CF6F0848F2244DA4B28504E797A00934DF8E3FB46687717169ADFC1
          CB7D65A2DA893E9D398812072C58348AD9FF0064019CD7B77C17F1A78BFC73A0
          5FDEF8C7C22DE0CBD8EECC3058BCA6467884687CC2D81D58B0E9FC35F18FC05F
          D94BC75F187C036DE2AD4BE256A9E1CB6BD6636702196E5E48C12BBDBF7A9B72
          41C0E7819E2ADFC08F837278C3E30EB9A5DA7C55F113DCF82F5385E6B6BFB091
          16F56397120C19CEC1BD0AE1B270C0E3A8001EEBF173E26789BC3FFB587C2FF0
          AE9DAB4B6BA06AB6E5EF6C5510ACC774A3249191F757A1ED5F47D7C41FB626B9
          AEF867F6A4F865A9F8674A1ADEBD6DA797B4D3CA33099BCC986DC2904F049E0F
          6AF76FD9E7E257C4CF88173AE27C41F052F8463B5484D9B2C12C7E7962FBC7CE
          C738DABD3D6803A3F8ADFB407827E0ADD69F6FE2DD4E5D3E5BF4792DC476B2CD
          B82901BEE29C751D6B84FF0086EFF835FF004325CFFE0B2E7FF88AF6ED5BC33A
          3F881E37D5349B1D49E20446D776C929407A81B81C741543FE15CF84FF00E857
          D17FF05F0FFF001346833CFBC09FB5BFC31F893E2CB0F0DE81AE4F77ABDF1710
          42F633C61B6A33B7CCC800F9558F27B57B1D7C63E2DD334DD1FF00E0A1DF0F6D
          34CB1B6D3E25D2E4668AD61589371B7BBE70A00CE315F67500785FC6AFDAC744
          F817E36B2D0F5BF0FEB179657169F696D4AC630CAAD961B006DA188C2924371B
          C54BF06FF6BCF05FC70F173F877C3F65AD5BDF2DB3DD97D42DA38E3D8A541195
          918E7E61DBD6BCE3C7FAAFED4977E25F1059693E12D1351F0C35ECE9642E8D9B
          096D8487CA2CAF364E5769E467DABCDBC0FF00183E3068DF1FB41F00EA1E1FF0
          B689ADDD4F12DDA5869F6ED2476E40924CBC2CD8FDDA96C678E09A047D51FB54
          78BF57F01FC03F15EBBA0DEBE9DAB59A5B982EA355629BAE6243C302395623A7
          7AB9FB3FF8BAFF00C49F027C2DE21D7AF1EF2FA7D3CDC5D5D328DCE416C9C28F
          41D85737FB6B7FC9B0F8DFFEB9DAFF00E95C35A7FB2AC2971FB37F81E29103C6
          FA6ED6561904166041A3A01CCFFC378FC18FFA196E3FF05973FF00C4503F6F0F
          832C401E25B8C9FF00A865CFFF00115D56B1F053E0B7875616D5BC25E0FD2D66
          6D9135E5B5BC21DBD1776327E95F317EDA1F0A7C1FE17F88BF07F4FD13C39A6E
          8D69AA5FCD0DE47616CB089D7CDB6501B6819C076FCCD1A01F407ED97F1035EF
          873F04A6D6FC33A949A5EA42FADE35B88D558EC627230C08E702BD3BE17EA975
          AE7C33F096A37D335CDF5E69169713CCC003248F0A3331C71C924F15E23FF050
          4017F675B90380352B5FE6D5E91F04FC75E1AB8F867E05D362F10E952EA3FD8D
          6517D8D2F62336F16E995D81B39183C63B521985F087F6859FE27FC5AF1FF832
          4D123D3E3F0BDCCB025E2DC17371B2668B25768DB9DB9EA7AD1FB407ED0D71F0
          53C53E03D221D123D557C4D76F6CD2BDC188DBED785720053BBFD6FB7DDAF923
          C1FF000DFC73F11BF696F8C56FE07F1949E0EBAB6D5EEE4B89A39A58FCE4374E
          02E63EB83CF3557E347C2FF883F0D7E277C29FF84E7C6F278CDAF3551F63F327
          965FB3EC9ADF7FFACE9BB7274FEED311FA1FE2BD6E2D3FC37ACCD05E4515D416
          933A1DEBB95D5188E3D4115E25FB0DFC49F12FC52F84DAAEABE29D564D5F5087
          5A9AD9279515488C430B05F9401D5D8FE35E17F143E02FC04BAF1078B753B9F8
          AD2C1AEC9737773269FF006B8004B82CEC62C6CCF0FF002E339AF4EFF826DFFC
          90DD6B1D3FE1219FFF0049EDE803A8F8CDFB496BDA4FC46B7F86DF0C74083C51
          E3631F9D766E988B6B24DA1806C32F3B482496006E5EA4E2BCFAE7F68CF8E1F0
          2574DBEF8B7E0FB1BEF0CDD4ED0C9A869AD1F9F13100A8CC6E500E0E03282DCF
          CDC552F89975A8FECC9FB576A5F14F56D1EEF58F07788ACC5ABDDD8A8CDA3958
          548607BE6218C95DC1F83904562FED01FB5169FF00B49F8462F871F0E3C39AB6
          B1AA6AD71134AF736CABE5246E1B2A016C72172C4800679E6803ED3D4B5C8EF3
          C1175ACE99701E2974E6BBB5B85E854C45D1867DB06BC7FF00629F885E21F899
          F06DF58F136A726ADA90D4E7805C4AAAA762AA10B8500773F9D7A1E97E177F04
          FC13834092533CBA6683F64793716DCC906D6209E719071ED5E37FF04EFF00F9
          37F93FEC3173FF00A0C740CFA768A28A40145145001451450014514500145145
          0015E2BFB57FFC93DD3FFEC269FF00A2A5AF6AAF15FDABFF00E49EE9FF00F613
          4FFD152D7063FF00DDA7E87D170F7FC8D70FFE23E4EA28A2BF3E3FA4428A2AD6
          9BA5DDEB17B15A58DB4B777521C2430A1766FA014D5DE8899494536DD922AD69
          7FC24BAC7FD05AFF00FF00029FFC6BD97C21FB2AEABA8C2971AF5FC7A5AB0CFD
          9E11E6CA383F7BA28E71D09FC2BB94FD947C2C2D42B6A1AA35C6DC19049185DD
          8EBB7674F6CFE35EAD3CB7172574ADF33E4315C5193D29F24A7CED76575F7EDF
          71F30FFC24BAC7FD05AFFF00F029FF00C6A0BBD62FEFE311DD5F5D5CC60EE093
          4CCE33EB827AD7BB789BF64DBEB787CCD0F568AF194730DD2F944F5FBA46467A
          7071F5AF0FD7BC3FA8F8675296C353B496CEEA33831CAA54FD47A83D88E0D72D
          7C3D7C3E955347AD80CC72ECC35C24936BA5ACFEE76667515A7E1FF0CEA9E2AD
          416CB49B19AFAE5B9D90AE703D49E807B9E2BDC7C33FB26DDDC5A8975CD592D2
          561C416A9E615E9D589033D7A67EB53470B5B11FC38DCD31D9B60B2DFF007AA8
          A2DF4DDFDCB53E7AC0EB8E696BEB09BF651F0B35B32C5A86A893EDC091A48D94
          1F5DBB07F3AE13C5BFB2AEAFA6C52DC6897F16A91A82DF67917CB94F4E07507B
          F71F8D75D4CB3134D5F96FE879187E2ACAB112E4F69CAFFBC9AFC76FBCF0AA2A
          7BEB1B9D36EA4B5BB824B5B98CED7866428EA7D083C8A82BCA3EB53525741451
          45033EC1FD98BFE498A7FD7DC9FC96BD6ABC97F662FF0092629FF5F727F25AF5
          AAFD0F03FEED4FD11FCD39F7FC8D311FE27F98514515DA784145145001484061
          82322968A004550A300607B545796B15F5A4F6D3AEF866468DD7246548C1191E
          C6A6A2803C13FE185FE0AFFD0A327FE0D2EFFF008ED1FF000C2DF053FE8507FF
          00C1A5DFFF001DAF7BA280380F859F01FC11F059F527F07E8EDA536A423175BA
          EA69B7F97BB67FAC76C637B74C75AEFE8A2800A28A28030FC6DE0AD1FE22785E
          FF00C3BAFDA1BED22F95567B712BC65C2B871F3210C3E650783DAA4F07F8474A
          F01F86AC340D12D8D9E95631F956F0191A4D8B9271B98927927A9AD8A2800ACB
          F14786B4EF19787751D0F5780DD699A840D6F7308764DF1B0C11B948238EE0D6
          A51401E09FF0C2DF053FE8507FFC1A5DFF00F1DA3FE185BE0A7FD0A0FF00F834
          BBFF00E3B5EF7450071DF0C7E11F857E0E68D73A5784B4D6D2EC2E6E0DD4B135
          C4B36E90AAAE7323311C2AF00E38AEC68A2800A28A2801ACAADF79437D453A8A
          2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A
          2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A
          2800A28A2800A28A2800A28A2803E5EFDB03FE4A87C00FFB1AA3FF00D1D6D5F5
          0D7CBDFB607FC950F801FF0063547FFA3ADABEA1A601451452030FC73E278FC1
          3E09F10788A689A68749D3EE2FDE34EAEB146CE40E47276D78AFC3FF008AD6FF
          00123E2DF822FEF3493A3EB4DA16A7637963732664B2BA0F67298948E18491E6
          453D591770E86BD4BE364335C7C1BF1D476F6AD7D3B6857C23B5452C666F21F0
          800E4EEE981EB5E1BF107C296FA878FF00E1AF8DBC3F7F6FE1F9FC4160822D4D
          3E7B2B6B9B7B733DBBBE080D1BC06E2DD9770DCAC98C6DCD7B981A74A54E5CFA
          37CC93EDEEF5F2DDF7D2C7978A9D48CD72ECADA7CFFE1BEF3C23C29A2F8AB5FF
          00125CE9FE09D2359D7753B3F12DE4F178934DD5E5B15D32C5AE6759EC89910C
          513484F99F28724329DA4A815D67873546F047C6CD667F897E1FBFF15E83A65B
          C1717B7D7DAC3EBE3C3731F9164942C6917CC30702332229DD9C135BDE26F895
          F122F7C2FA95F699A958A7C3FD36291AE35BD0EC7FB06D2E9F760470CB2B4F34
          819C6C0D022EE2F80C7395FA53E0BF84ADB41F853A3D84FE15B2F0C49756A1EF
          7478489955DD70C2573932B95C066624939C935EF62F19ECA9B9D48A6A5EEE8D
          F32EAEEF4B3F2E5B6BAEF67E461F0DED26A3093BAD754ADD97AFADEFA69DD7CE
          FF0014BC69F0D2F7C73A1FC45F0AEA1AA3EB5A6DFC37F7FA443A36A1143AC2A4
          6F1AB7300413AA4AFB1CE0303B5880432F57F10A3FF85BFF0016FE1C6BDE03F1
          0FF646ABFD81AADD58EA022F95A48A6B41F66BA8C8DC533248AD19C152C4F515
          DD5D6BC3F677BEB6B5D52691FE1A5E49E55ADFCC4B7F604A7EEC12B7FCFAB744
          73FEACE10FCA576F1DF103C45E07F0AF8D20F8A9E12D5F4AD4F5AB5B7922D4B4
          7B6BC50752B693CBF32485776DFB48114641FF009681021FE12BC34EA734A0E9
          C64ECA4A2DDA49DD35CAF456B37D6F6DBE1B35D73859494DA5769C92D1AB3DD6
          AFF0FCEE8E9F49F8A4BE3CD4BC2DA66A960DA078C748D7523D5B4499B2D0B1B4
          B9DB2C6DFF002D217EAAE382383CD7B6578F6A937843E256B7F0B7E20E8A2DF5
          0B85D4E4B7B5D4A21B64589ED2E7CC85C75C861CA372AC0F439AD4F8FBF1F7C3
          BFB3FF008364D6759905C5F4C1934FD2E37025BB900E83D10646E6E801EE4807
          C8AB45D7A90A5420D49FD9ECEEEEBD3D76EBB5CF469D454A13A9564ACBAF7565
          F8FA6FF81E9B5F9FBFF0552FF8FEF86BFF005CF51FE76D5E03A47ED93F1134DF
          8CF2FC439751FB54F3910CFA4B330B47B507220099F940C9C37504939249CFA1
          FEDD9F197C3BF1CBC33F0B3C45E1DB9DD1B47A825CD9C8479D692E6DB31C8074
          3E87A11C8AFAFCBF25C465B98D09CF58BBEABA3E57A7F93EA7CE63333A38EC15
          584746ADA3EAAEB539BFD897C417FF00F09B6BBA4F9C3FB3FF00E11CD4E5F2FC
          B5CEEF27AEEC67B7AD7E88FC3BF17E91E03FD9C7C19AEEBB7D1E9FA5D9F86F4F
          796790FF00D3B460281D5989C00A3924802BC2BF623B788FEC77AFCC634F377E
          A63CCDA3763C91C66BB4FD9EFE1DEB1F103C25E02F1478EE38D34BD1F4AB35F0
          E78711F7C31EC81145F4FD9E6603283A46A47F112471E73529E26BD594FDD8C2
          493EEED7DBD7F0F3D8E9CB613A14A9A8EAE4AFE4B6DFD3F1362C7E19DDFED0D3
          3788BE25E9D359F86D919743F084AE51ADD194AFDAEE8A907ED0CA4ED5CFEE81
          FEF648AF7DE158AEA1B2F85FF107529E6BAF30DC783FC60B288EF1DE31951BFF
          0086EA218CF69539C7DF03D6BE2078FACBE1FE8A9777104F7F7D7528B5D3F4CB
          35DD717B70C0ED8A31F81258F0AA0B1200AE12D3E0447E3AD3F51D53E2415D4B
          C51AA44110D9C8447A1C6183A4564F8CAB2B05632FDE765C9F94051E1D3C4C9A
          E7A8F960BE14BA3EF1FF00DBAFF175D755EA4E8ABF2C1734BADFAAF3FD3B7A6F
          E11FDB9E22F03FC62BF6D6FC497DAC7C52B7B531DC341E191AAD8AE99B818E58
          63824492D770C79839E4B1DADF21AE07C69F1A2E3C451EB57ABAD6976BAEE9B0
          CBA0D8786B45D26E56DEDB4EBB48D2E3508E46556826DD228CC8176842BB7E70
          6BEACF883F097C31E11F85725FBDEEA9A76A7E1FDFAB0F15D92F9DAA2DC7066B
          873FF2D4381F3C67E5651B71855C79137C42F0F7C74B8B1F0DF8D7C1736B3AE3
          22CF69AB6831FD82F9A12DB96636D7263944657CB72A86646E0E3A57BF85C453
          ABFBE54EEA3A3764AD6ECAD6B35D2F757D0F26BD19D3FDD39D9BD56EEFEBAEEB
          BDACCF5FBC4D3BE1DFC68F0E88E4834ED174FF00055D45A85CB2A22456F6F3DB
          FD9CC8D8C228DD7181C0397EB8E3D6F42D72C3C4DA2D8EADA5DD477BA6DF42B7
          16F7111CAC91B0CAB0FA835F3069FE1EBDF8D5F1C35FFF0084AB4EB8D3F49B5B
          782E751D1EE96363F638DDCD85A4982C097904F7522838C792BCFCD5ECFF00B3
          9FD987C09F028B2321B3FEC983C833001FCBDA366EC719C633EF5F3F8DA318D2
          8C9BBCD593EDADDEFDFF000B58F5F0B51CAA492568BBDBE565F77EB73D1A8A28
          AF10F502BC3FF694FDA7748F819A19B4B3316AFE32BC1E5D96951B6E31B10312
          4A072146460756E838C91EE15C8EADF097C21AE78E2C3C617FA059DD788EC536
          417D226597072A48E8597F84904AE78C5007C61E1DFD877C53AEFC2B9FC61797
          D71A57C589AF5B58B55698AB60FCE2390FF04ACD960DFC24807BEDF7DFD967F6
          928BE2C692DE1AF11B7F677C42D1C186FECEE0046B9D876995071CF1F32F639E
          C457D015CCE9BF0D7C33A4F8D352F16D9E8D6B0788B518961B9BF54F9DD57F91
          3C648E4ED5CE702988F9775EFF0094947873FEC16FFF00A453D763F183E0BFC7
          0F167C44D5755F07FC4B87C3FE1E9FCAFB369CD753A18B6C48AFC2C640CB866E
          0F7AE3B5EFF94947873FEC16FF00FA453D7D91401F0BEA7F0BFE3A692B75F68F
          DA034749AD958C9036B128705464AE0A75AE13E0DDEFC67F8C9E1BBCD62DBE35
          DBE8296D76D686DF57D51E29588446DE0053F2FCF8CFA8349F1D62F805A77C60
          F16C1E2183E2249ADFDBE47BB6D364B2FB3F98C771F2F7FCDB79EFCD79B6B937
          ECF5FD89A80D1AD7E242EAC6DE4FB19BC7B1F204DB4ECF336F3B776338E719A6
          07D35A77C07FDA2758B7FB4587C70B1BDB7C95F36DF519E45C8EA3223C66A97E
          DD1A3EB3E1FF00D9AFE1EE9DE22D446ADAE5AEA51C7797CAECE26905BCB96CB0
          04E7DC57A57FC13E33FF000CEF6F9CFF00C84EE7AFFC06BDC7C75F0DFC35F133
          4D82C3C51A3DBEB36704BE7C50DC670AF82BBB8239C123F1A4079769BFB677C1
          A834FB58DFC6D0ABA44AAC3EC375C10067FE59578D7EDA9F18BC1FF17BF67F8E
          6F08EB29ACC563E21B44B8658258B61682E4A8FDE2AE7201E9E95F407FC326FC
          22FF00A1134CFF00C7FF00F8AAF08FDB83E167853E187C01822F0B6876DA2C77
          9E21B579D6DF77EF0AC170149C93D327F3A00C4FDAABE10F82FC23FB2FF8735D
          D1BC35A7E9BAC4F269E25BDB7842C8FBE062D93EE464D7D2ABE00B6F8A5FB31E
          99E15BA7F2A3D4FC376912C9923CB90431B46FC75DAEAA71DF18AF19FDB37FE4
          CFFC2BFF005D74DFFD276AFA4BE12FFC92AF067FD816CBFF004425007C97F0C7
          E22FC72FD9FBC272F816F7E136A1E2A5D337A69DA8592C8F105662C32D1A3091
          7272002AC01C1C1E9E8BFB237C2FF1AE9BE26F1AFC47F1EDA9D2B59F1448AD1E
          9AC7E78E3DC5F2CB92500CAAAA939014E40E2BBEFDA17C15F137C6761A2C7F0D
          7C536BE18B8B79646BD92E657412A90BB00DB1BE704375C75AF14FF8517FB53F
          FD159D2BFF0002A6FF00E46A00DBF8E1A5DE5C7EDA9F07EEE2B49E5B586D5849
          32464A27CD37538C0EA3F3AFAB6BE1BF86BE27F8BFE05FDACFC2BF0FFC73E373
          AF5BDD4135CCD0DAC85E07536D332025A35390C80F4EC2BEADF8C5F16B4AF827
          E099BC4FACDADEDE58C5347018AC111A5CB9C03866518FC680392FDADBE216BD
          F0BFE07EAFE21F0D5F7F676AF6F3DBA47706149701A55561B5D4A9C82474AF1D
          F8EFFB4178F3C17FB3EFC24F1368FAD8B4D6B5D8207D46E3EC903F9C5ADD5DBE
          5642ABF3127E502BCFBF698FDB4FC19F19FE10EA7E15D1B48D7AD350BA9A0912
          4BE821588049031C95958F41E95E5DF193F680D03E21FC11F867E0ED3AC35383
          53F0CC30C7792DCC51AC321485633E590E49E41EA071401F4659C83E23FF00C1
          459AEAC430B5F09E9ED14F32A17591C40D1B02703661EE0AF7C98CFAF1F6657C
          8D1FFC1477E1943234A9E19F1324ADF79D6CED8337D4F9F5E8DF067F6AAF077E
          D19AE6A7E19D2747D62DDA3B07B99FFB5218962922DCB1B2FC923124F983B74C
          D00677ED23FB5A68DF08EC67D0FC3D247AFF008F2E0886DF4F801916DDDB2034
          B8EA41E9183B8923380735F347C22F176B5FB34FC6CBBF117C67F0F6A4DA8789
          608F678825C49F6732619CF030700856553940980A41C57D89F0BBF661F87DF0
          8758B9D5B42D21A4D5667765BCBE90CF242AC49D9193C2800E338DC40E49E6BB
          0F891F0DF41F8ADE12BCF0EF88ECC5DE9F72382302485C7DD9236C7CAE3B1FA8
          39048A00F2EFDB1B51B5D5FF00652F17DF58DC457767716F692C3710B874910D
          D4243291C10456FF00EC9FFF0026E9E03FFB078FFD0DAB88FDA5FC0BA4FC33FD
          8C7C49E19D0E27874BD3EDADA389647DEE7379133331EE4B124F6C9E001C545F
          0EFC03ACFC4AFD8DFC1BA1E81E24B8F0A6A52DA4522EA76CCE1D1565625728CA
          791C75A3A01C67FC148091E1FF0087DFF61497FF00414AF4AF8C5FB3EEBBF14B
          E3AF813C5A6F34D1E1AF0E346F2585D4B2192561297765409B413841CB73B467
          A57906BBFB00F8E7C58B6F1EBBF186F3588ADDCBC4B7D14F388D8F52A1E6383C
          0E47A574DA87EC1FA9788ECEDE2D7FE30789F5778FE60B725E54563D4A8794E2
          80373FE0A017D6D71F00351B68EE2292E20D4ACCCD0AB82F1862C5770EA33838
          CF5C56A7C06FD973E1AE8DE1DF02F8CECFC3EF1788C69D697FF6BFB7DC30F39E
          05666D864DBC963C631CF4AF19FDA33F671D07E00FECE7E207D2352D5354BBD5
          AFF4E5BC9B5191181311976940AA0AE7CC3C12DD057D79F067FE48FF0081BFEC
          0563FF00A4E9401F3FEA5FB17F8B6DFE2378B3C57E18F8B173E1797C417D3DDC
          B0D9E9EC182C92B48232C271BB05BAE074E954754FD8BFC59A96BFA0EBFE2FF8
          CB3EB9068174B791FF00695836D8D43A3380CD390A0EC5C9F615F5FD7C53F1A1
          B59FDA4BF6A63F07E7D5A6D13C1FA1C0B777896AD892E5BC9490B7420B7EF554
          6EE146E3C9E08076BAE7ECF7FB3F7C41FF0084AF53D220D3F5CF109FB5DCCE2C
          75C9A5717386763E5ACD8CEE39C63158BFB0EE87E25D2FF667F19DAE9D6F2697
          E239351BD3A6FDB22D9898DA4222721C60AEF03A82383593F1EFF62FF0CFC3DF
          00DEF8D3E1DDDEA1E1CD77C3909D433F6C7759923F999B24EE590019041C718C
          7391F40FECD3F132EFE2E7C17F0EF88F511FF132963682E9F604124B1B946700
          1E036DCF6EA781401F3C7882D3F6BAF0FE83A96A97DE26D18D958DB49753E20B
          263E5A2166C0F27938078AE67F6799FF00687F89DE1A6D5BC23E24F0DF873437
          B8922793FB26CE006540B9CA476E49C8239C76AFBC35AD22D7C41A3DFE977A86
          5B2BEB792DA740C54B46EA55864723827915F37FECBFE34D3F45F8A5E3CF84BA
          0F87E0D1F40F0ECF3CF14C2E659A595C4A9192C5C9C6460E07A5007997807C6E
          FA1EA9AB6ABE3AFDA1749F1222DA5DC70E8B6B34AD14924913283F3040A413C2
          8523D315E99FF04EFF00F937F7FF00B0C5CFFE831D779A9FEC93F0A2F2CAEE38
          7C17A6C173346EA93E1CEC620E1B1BBB139ABDFB36FC169FE037C3B6F0CCFAA4
          7ABB9BD96EFED11C2621870A36E093D36FEB401EA94514521851451400514514
          005145140051451400578AFED5FF00F24F74FF00FB09A7FE8A96BDAABC57F6AF
          FF00927BA7FF00D84D3FF454B5C18FFF00769FA1F45C3DFF00235C3FF88F93A8
          A28AFCF8FE9124B7B792EAE2386252F248C155475249C015F66FC19F84369F0E
          B498EEAE23136BD731833CAC01F2720131AFB03D4F723D315E0BFB35F8663D7B
          E23C37132868B4D89AEF0DFDE042AF6EC581FC2BEC4AFA9CA30B169D792D7A1F
          9271A66D52338E5D49D95AF2F3ECBD3AFDC1451457D39F938572DF103E1DE95F
          113457B1D42309301982ED147990B7A8F51EA3BFD7047534544E11A91719ABA6
          6F46BD4C3548D5A32E592D9A39CF03780F49F87FA2C561A640A081FBDB8651E6
          4CDDCB1FE9D0574745144631845462AC90AB56A988A8EAD595E4F76C28A28AB3
          13CBFE357C1FB5F881A44B7B6514706BD6EA59260B833A81FEADB1D7A707B74E
          86BE356528C548C10706BF46ABE30FDA1BC2C9E19F8917AD027976D7CAB768A1
          70016E1874FEF063F8D7CBE71858A4ABC57933F5BE0BCD6A4DCB2FAAEE92BC7C
          BBAFD57CCF33A28A2BE5CFD60FB07F662FF92629FF005F727F25AF5AAF25FD98
          BFE498A7FD7DC9FC96BD6ABF43C0FF00BB53F447F34E7DFF00234C47F89FE614
          5145769E10515E5FF1B3F68AF0A7C03FEC7FF849D7506FED5F3BECFF00618164
          FF0057B376ECB0C7FAC5FD6BCBFF00E1E29F0A7FE796BFFF008029FF00C72803
          EA0A2BE5FF00F878A7C29FF9E5AFFF00E00A7FF1CA3FE1E29F0A7FE796BFFF00
          8029FF00C72981F50515CF7C3FF1B597C46F07E99E25D360BAB7B0D463334097
          9188E5D9B880C5413807191CF422AE78A98A785F5865255859CC411D47C86901
          AB457E20C3E31D7BED283FB6B50C6F1C7DA9FD7EB5FB61A1316D0F4F24E49B78
          C927FDD14C45EA28A290C28A28A0028A2BCD3F692F166ADE05F81FE2CD7743BB
          361AB595B2BDBDC2A2B94632229386041E09EA2803D2E8AFCD7FD9EFF6B0F8AD
          E35F8D3E11D0F5AF16C97BA5DF5F2C5716E6CAD903A907232B1823F035F6C7ED
          3D712DA7ECFF00E3B9A091E19534C90AC91B15653C7208A607A8515F8F9FB3EF
          8AF5ABAF8E9F0FE19B57BE962935EB2578DEE5CAB033A64119E457EC1D001454
          73CF1DAC324D348B0C31A97792460AAAA064924F400578978CBF6D2F847E0C9A
          E2DE5F13AEAB790819B7D2A07B8DD96C102403CBC8E4905C74FA5203DC68AF11
          F057ED9DF093C71716D6B6FE285D32FA7E96DAAC0F6FB4E7001908F2F278E8E6
          BDB239164457460E8C32194E411EA2801D4515E77FB444F25AFC09F1F4D0C8D1
          4A9A2DD32BA12194F96DC83401E89457E28F857C61AEC9E27D215B5AD4194DDC
          408374E41F9C7BD7ED75310514579678A7F69AF875E08F8813F83B5FD7D349D5
          E18A3959AE236F23E752C14C8010AC1403F363EFAE339A433D4E8AE4EDFE2D78
          22EEDE29E2F18682F14A81D1BFB4A11952320F2DE9527FC2D2F05FFD0DDA0FFE
          0CE1FF00E2A803A8A2990CD1DC4292C4EB244EA191D0E5581E4107B8A7D00145
          7E717FC145BC41AA697F1C3488ACB51BAB488E81031482664527CFB8E700F5E0
          7E55ED9FF04E1D52F355F843E2296F6EA6BB9175D750F3C85C81F67878C9ED4C
          0FAC68A28A4014514500145145001457E747FC146F5FD4F4AF8CFA14565A8DD5
          A44DA0C4C520999013F68B819C03D781F957B17FC138354BCD57E13F8925BDBB
          9AEE45D69943CF21720791171926981F5AD14579A7C6AFDA07C2FF00016D74AB
          8F1325F347A93C8907D861590E50296DD9618FBC2901E97457937C16FDA63C21
          F1E351D4ACBC329A8ACDA7C4B34C6FA058C6D6240C618E4E457ACD001457927C
          68FDA77C1DF01F56D3B4EF12A6A4D3DF406E223636EB22ED0DB79CB8C1CD697C
          15F8F9E18F8F361A9DDF8656F961D3E548A6FB742B19CB024630C73D0D007A4D
          1457C39FF0530D6B50D25FE1DFD86FAE2CFCC1A86FFB3CAC9BB1F66C67079EA7
          F3A00FB8E8AF857FE09A3AD6A1AB6A3F1005F5F5C5E797158ECFB44ACFB7267C
          E3278AFBAA800A2B2BC51E28D27C17A0DE6B5AE5FC3A6E97669E64F7331C2A0E
          9F5249C00072490057C53F13BFE0A53F67D426B3F0278762B8B646651A9EACCC
          3CCEA015857040CE082CDEC545007DD7457E63E9BFF0515F8A56B7914B751689
          7B02E7740F6650371EAAC08AFA23E06FEDFF00E1BF889AA5AE89E2BB05F09EAB
          70CB1437226325A4D210060B100C596CE03640E32D4EC23EB0A28A290C28AFC6
          CF8C5E2CD6EDFE2E78DE28B58BF8E34D72F95516E5C0004EF80067A57EACFC09
          9A4B9F825E00965769659340B16777396626DD0924F734C477545145219F2F7E
          D81FF2543E007FD8D51FFE8EB6AFA86BE5EFDB03FE4A87C00FFB1AA3FF00D1D6
          D5F50D300A28A2901F3FFC46F1378DB4AF8D9ABB786DDF5AD2F49F0F595F6A1E
          159B6F977D0493DD24AD093F727511A903EEB81B4F38AF23BCF1CF83E6D1F4BF
          056A7A36A1F11FC0F65A95AEA7E1B9B45456B785A5120834BD42491C471B46D2
          AA85DDF74C60A8C153E8BE26F8E7E135F8996DE30D2AF66FB4F875EEF40F1269
          B35BBA4E6C04C55AEE2500F9D1C1343B98A6EDA8F26769E0F2BAEFECFF0069A9
          F8FBC557177AD1D2BE046A660F176A1E45DA0B2BF988C98F38CA2EE4F34B2360
          86418CEC29F678750A714ABC792C9793BAD2DA6AE5ADE3DD4ACDDACD7CD56E69
          B6E93E6D5F9AB3D7EED2CFB35B77E8BC17F132DBE25FC56D0B4DF17379B70B73
          31D1FC33A1C2F73A6D8C96F16659AEEEF688E79636C2858CB244CE9D490C3E9F
          AF05F81E346F1978FEFF00C5907D974DB7B6D3D74EF0D787022433D969BB95DE
          E5E0077466772846403B027F7ABDE738E4F02BC1CC5C5555082B596DD9F97EBB
          EB7D5EE7AD83E6F66E5277BBDFFAFEADD119BE268B48B8F0FEA116BE2CCE8B24
          0E9783502A2031107707DDC6DC6739AF9D3C27F1ABC31F03FC4B67E159BC75A3
          F893E1EDFC9E4E91A847AB437373A2B9CE2D6E30E59ADF030929FB98DAE71835
          43E3E5F693F16F51F88DA6BEAF0EBBE1EF0CF8165D66D2CEC6E95ED975222F17
          CC9761F9DD1638CAAB1C2939C64E6BDC3C0FF0F7C2B3782F4091FC33A3BC8FA7
          DB9666B088924C6B924EDAE98D3A785A1FBFBBE6DD6D6D2E9DDF5D7B796A8C25
          29E22AFEEACB97AF7D6CD7A69FAE8785FC46D5BC19E1BF885E1CF177817E21E8
          30DB5DF88ACA5D7F41B2D4ADA78EE37B185AEE38958B2CBB652AFB07CC0863CA
          66BE56FDAEBE16FC54D53F6844B1D744DE26BCD72531E852592110C90E788A34
          24F97B01F9813C72C490771FD2AD6BE10F82F5FD1EFB4CBAF0BE922DAF217824
          3159448E158104AB05C83CF0474AE5BE1DF8AA4F0DEA3A5780FC77710BF8BED1
          1E3D275496221358B6518F36276271304C0963CEEC82C01520D7A581CD7EADFB
          DA31E694534EF6BDBA3BA57D3AF95BB69C58ACBFDB7EEEA4B95369E9B5FAAB3E
          FD3CFD75F96756FF0082693C1F05E27B2D50CFF126206EA543262CE5CA8CDB26
          470463890F524E7008DBF0AEADA35FE83A9DD69BA8DA4D657D6B23433DBCE855
          E370705483D0835FBD3589A8782FC3BA95D4B797DA16977570FCC93DC59C6EED
          818C962B93C01F956F81E28AF439962573DF55D2DE5E8658AC86955E5F60F96D
          F3BFFC13E4BFD8FF0057B6D03F61FF0015EA17927936D6FF00DA8EEFB49C7EE4
          761F857AAF857E3E780FE18FC0FF000AC57DE2BD0F50D5B4ED1AC6C9B4CD3B55
          B69A692E16148FCB187C0F9C60B92140E490066A4F274CF8E1A9D8E89E17B4B3
          4F85FA4DFF00DA756BA86DB65BEAD7513E52D615002C912C8A1E4930558AAAA9
          3F311EA9FF000AE3C25FF42BE8BFF82F87FF0089AF2F1988A33A929578BBCA5C
          CD27B764F4DF7FC0EEC3D1AB184634A4AD15CB7EFE6BC8F2DF02F8E7C0CBAB3F
          8B7C5BF113C2179E2CB88CC51430EB76ED6FA5404E7ECF065F927037CB805C8E
          CA1547B85BDC45796F14F04A93C12A878E48D832BA9190411C10477AF2DF8D5F
          0FFC2F67F06FC793C1E1BD2209E2D02FDE3963B18959185BC841042F041EF5CD
          FC079B4BF00EB1FF0008D7F6E8B5B0BFD0B47BFD3746BEBC1B629A5499675B65
          73BB6B18D18A2E402C7006715C9569C31149D7A6DDD74F2D36B6D6B9D34E72A3
          51529DACFAF9F9FDC7BBCD0A5C44F14A8B246EA5591C64303C1047715F2E6BDA
          7F85FC14356F0878AA0B5D6BE1B584A4E9DAE698DE6DEF84A6723104CC84C908
          52F98E61F741DADF2F35F5357CE1F11FE18E89A5FC768F56BA91F4393C630C76
          F61E23B37115C586AD02111C64FDD9239E2FF964E0AB343CAB6E05565D38A9CA
          326D2B5F4DEEBB76695F5D7B59DEC18D8B718CA2BADB5ECFF3BBB7F9ADCE6741
          BCD53C2BE1FF001468363E2CB5F1EF8DFC7B738D275ED3250F243A525BC76E2F
          2E6442044B0E26230D83213B796603D0FE17FC64D1AE3C57E19F00F84F46B893
          C231E9D7505978865DB1C3766CBC98DBECEAA3F7880CA01930AA581DB9009AF9
          C7C2BF09FC492FC60B4F86773A7DBE85AB23DF5D789FC4DA1CCD03EB7A4DC1DD
          978847E5A2BB111055625086C228058FD47E03B6B6D7BE316BBA8E990ADA7873
          C29A7A785AC608C0109B8DC25B931281840804111C752A41C6D19F631D0A318B
          BFBD75CDD97F2C5E9A76B2E8AEDAD6CBCDC2CAA49AB69ADBBF9B5AFCEEFBDACF
          4D7D768A28AF903E8C28A28A0028A28A00F10D43F67CBEBDFDA934CF8AC356B7
          5B1B3B46B63A798DBCD6260922CEEE9D5C1FC2BDBE8A2803E18F19FC0FF8DDA1
          7ED01E34F1A7827C3DA65DDA6AD234714BA84B692AB444A364248DF29CA0E700
          F5F5AB3FD85FB557FD0ABE17FF00BF1A77FF00155F6F514EE23C9FF673B7F88F
          6BE13D462F8956161A76A62F49B58B4F5816330945E7109233BB775E6BD628A2
          90C2B8DF8ABF097C3BF19BC371685E26826B8D3E2B95BB5582631309155941C8
          ED876E2BB2A2803C7BF683F80F2FC5EF84B65E0BD27508B495B3B8B79229AE55
          A41E5C48C8178E738239F6AF49F06E86FE17F08687A3492ACF269D6305A34AA3
          01CC71AA1603D0E2B628A0028A28A00F973C51F0CFC4F7BFB767857C61068D73
          27866D74E68A6D4801E5237D9AE1704E7AEE651F88AFA72F2C6DB5084C3756F1
          5CC39CF9732075C8E8706A7A28032BFE113D13FE80DA7FFE02A7F851FF00089E
          89FF00406D3FFF000153FC2B568A00CAFF00844F44FF00A0369FFF0080A9FE15
          62C745D3B4D91A4B3B0B5B59186D2F042A848F4C81D2AED140051451401C0FC7
          6F86F71F17BE146BDE11B5BC8F4F9F5258956E6652CA9B264939039E4263F1AB
          9F077C0B37C33F865E1EF0BDC5D477B3E976C207B8894AAB9DC4E403F5AECA8A
          0028A28A00F2DFDA47E0F5DFC72F8672F85ECF50874C9DEEA2B8FB44E85D7084
          E4607D6BB6F03F87E4F09F827C3FA1CB32DC4BA669F6F64F320215CC71AA1603
          B03B735B9450015F2F7ED0DFB3DF8CEE3E28699F157E154F676FE2BB68C43776
          736D8FED3F2F961F2DF231D87690D8E1460E702BEA1A2803E21F12E9FF00B48F
          ED2D651784B5FD02C7C07E1C7994EA37912B45E7479CE08695D9C0C676AE0138
          DC71C8FAEBE1CF80F4EF863E08D1FC2FA5191EC74D8042924C4177392599B000
          C9249E3D6BA4A2800AF896FBE08FC77F04FC72F1D78CBC056FA4C706BB7536C9
          2EE7898B42D2871F2B743C0AFB6A8A00F9136FED7DEBE1CFFC96FF000AF74F81
          7FF0B23FE113BBFF00859E6C8EBDF6D6F23EC3B367D9F626DCECE33BBCCFD2BD
          1E8A60145145200A28A2800A28A2800A28A2800A28A2800AF15FDABFFE49EE9F
          FF006134FF00D152D7B5578AFED5FF00F24F74FF00FB09A7FE8A96B831FF00EE
          D3F43E8B87BFE46B87FF0011F27514515F9F1FD227D13FB217FC7D789FFDCB7F
          E7257D255F2D7EC9BACADAF8AB57D35B68FB65B091490725A36E83F0763F857D
          4B5F7595B4F0B14BA5FF0033F9FB8BA128E6F51BEAA2D7FE0297E6828A28AF58
          F8D0A28A2800A28A2800A28A2800AF983F6B6FF918B44FFAF43FFA1B57D3F5F2
          8FED59AB4579E37B2B14DA5ED2D17CC2AC0905896C11D8E083F88AF1F3669615
          FAA3EDB83E2E59B41AE8A5F95BF53C4A8A28AF873F7D3EC1FD98BFE498A7FD7D
          C9FC96BD6ABC97F662FF0092629FF5F727F25AF5AAFD0F03FEED4FD11FCD39F7
          FC8D311FE27F98514515DA7847C93FB7B7C15F1A7C60FF008423FE110D11F59F
          ECFF00B6FDA764F147E5EFF2367DF65CE76374F4AF923FE18ABE347FD09137FE
          075AFF00F1DAFD6DA29DC47E407893F64EF8ADE0FD06FB5AD67C28D61A5D8C46
          6B8B996FADB6A28EFC49927D00E493815E4F6F6F25D5C450C48D24B230444519
          2C49C003DEBEEEFF0082857ED010FD922F869A1DE47348CC27D69E23931E0831
          C19E99CFCCC3AF0A3D4578BFEC3BF071BE277C61B5D4EEE176D0FC3A56FEE1C0
          F95A607F711E7DD86EC7708D4C47E94FC2FF00099F02FC39F0CF879B3BF4DD3E
          1B67DCC1BE75401B900679CD6978B3FE455D67FEBCA6FF00D16D5AD593E2CFF9
          15759FFAF29BFF0045B54947E1FC3FF1F49FEFFF005AFDC7D07FE407A77FD7B4
          7FFA08AFC36DC639B70EA1B35F50DAFF00C145FE2859DAC36F1E9FE1A29122C6
          BBACA6CE00C73FBEAA251FA6F599E23F12E95E10D1EE356D6F50B7D2B4DB7199
          6EAEA4091A64E0649EE49000EE4D7CD5FB1AFED3DE2DF8FDAE7896CFC496DA54
          1169D6D0CB09D3A078C966660776E76C8E3DABE6BFDBABE3DDD7C47F88D73E12
          B098A786FC3B3B41B14E3ED1743E591DB9E7690557D3E63FC54867B0FC47FF00
          829569BA7DF35AF82BC34DAAC28C33A86A921891C7390B128DD8FBB862C3BFCB
          DEB9CD07FE0A6DAAAEA29FDB5E0AB396C0F0DF60BA78E55E47CC370607033C71
          9E3915E59FB367EC6DADFC78D34EBF79A8A683E19595A159DA32F3DC32E33E5A
          F0368E8589EA3001E71E8FF16BFE09CDA8785FC2B71AAF83B5D9BC457B6AA649
          74C9ED8472CCA31FEA8AB1CB0193B4F5EDCE017A06A7D99F083E38784FE37683
          FDA7E1ABF123A7171633E12E6DCF1F7D33D391861907D6B9BFDAFBFE4DB7C75F
          F5E69FFA3A3AFCB8F84BF13B58F83BE3ED37C4DA3BEDB9B47DB2C2FF0072688F
          0F1B0F423F2383D457E98FED23E28B0F1B7EC8DE26D7B4B996E34FD474B86E61
          7539F95A58CE0FB8E8476208A407E7A7ECA3FF002715E03FFB0927F235FA5FFB
          537FC9BC78FBFEC1727F315F9A1FB28FFC9C5780FF00EC249FC8D7E97FED4DFF
          0026F1E3EFFB05C9FCC53047E5DFECEDFF0025EBE1E7FD87EC7FF47A57ECBB30
          55249C01C926BF1A3F676FF92F5F0F3FEC3F63FF00A3D2BF533F696F115EF857
          E0378DF52D3DFCABC8F4E78D24C9053CC2232CA4104300E483D88143047C1DFB
          607ED5BAA7C52F135F7863C3D7B2597836C25680FD9DCA9D45C655A473C653AE
          D5E98E4F38C79A7C27FD99BE20FC66B56BDF0EE8A4E96095FED1BC90430330C8
          2AACDF78E460ED071DF15CEFC1FF0004C3F123E28F867C35753B5BDB6A77D1C1
          3491FDE085BE6C7BE338AFD9DD1B46B1F0EE9369A6699690D8E9F691AC305B40
          8152340300002811F909F153F666F887F076D8DEF8874271A5860BFDA366E278
          012070CCBCA7271F301920E335DF7EC97FB576ADF07FC4967A0EB9772DFF0082
          EFA558A48A672C74F2481E6C7D70A339641C119239EBFA7DAC69367AFE9577A6
          EA16F1DDD8DDC4D04F04AB95911860A91F435F8CBF1A3C06BF0C7E2B789FC311
          49E641A75EBC703EEDC4C44EE8F2703E6D8573C75CD01B1FB491C8B222BA3074
          6190CA7208F515E75FB47FFC903F883FF603BBFF00D14D599FB28788AF7C55FB
          3BF81F50D41FCDBAFB11B7693249658A47894924924958C64FAE7A74AD3FDA3F
          FE481FC41FFB01DDFF00E8A6A928FC81F097FC8D5A3FFD7E43FF00A18AFDC5AF
          C3AF097FC8D5A3FF00D7E43FFA18AFDC5A6C482BF337F69EFD94FE2A9F88DE20
          F144761378C6C352BB7B84BBD3537CB1A13F223C23E61B5405CA8230A39AFBC3
          E3F7C50B8F837F09F5BF17DB58C7A94FA79802DACCE515FCC99233923A603E7F
          0AF8F7FE1E71AEFF00D08FA77FE06C9FFC4D080F91FF00E102F142F1FF0008F6
          AA3FEDCE4FF0A55F02789C3027C3FAA819FF009F393FC2BEB7FF00879C6BBFF4
          23E9DFF81B27FF001347FC3CE35DFF00A11F4EFF00C0D93FF89A623EE5F87F1B
          C3E03F0DC722B248BA65B2B2B0C10444B90456FD7CDBFB2AFED55ABFED11AF6B
          96777E198748B3D36D9263756F2BC80BB3E1509230090188FF0074FA57D25525
          1F9A7FF0526FF92EDA3FFD8BF07FE945C57B8FFC134BFE48DF88FF00EC3D27FE
          93C15E1DFF000526FF0092EDA3FF00D8BF07FE945C57B8FF00C134BFE48DF88F
          FEC3D27FE93C155D05D4F5CFDADBC51AB7833F67BF15EB1A1DFCDA66A96C2DBC
          9BAB76DAE9BAE6256C1F75623F1AFCD6FF0086A5F8B3FF0043F6B5FF008126BF
          5CBC55E13D23C71A0DD689AED8C7A969575B44D6B3676BED60CB9C11D1941FC2
          BCEBFE1933E10FFD089A67FE44FF00E2A901F9A5FF000D4BF167FE87ED6BFF00
          024D1FF0D4BF167FE87ED6BFF024D7E96FFC3267C21FFA1134CFFC89FF00C554
          575FB28FC2082D6691BC0DA5A044662CC5C0181D7EF53B858FCD81FB527C593F
          F33F6B5FF8126BF57FE16EA173ABFC31F085F5E4CF737975A3D9CF34D21CB48E
          D0A33313EA4926BF137F8BDB35FB7BE04D14F86FC0FE1ED20C9E69B0D3ADED7C
          CFEF6C89573F8E293047E7B7FC14ABFE4B6683FF0062FC3FFA51715ED1FF0004
          D1FF009247E25FFB0DB7FE888ABC5FFE0A55FF0025B341FF00B17E1FFD28B8AF
          68FF008268FF00C923F12FFD86DBFF0044454FA0753EBEAF88BFE0A77FF200F0
          0FFD7CDE7FE830D7DBB5F117FC14EFFE401E01FF00AF9BCFFD061A4819C4FF00
          C136F5AD3B45F1778CDF50BFB5B047B1842B5CCCB1863E61E06E2335F7B7FC27
          9E1AFF00A18B49FF00C0D8BFF8AAFC425DDFC39FC29DFBCFF6A9D8573EBEFF00
          82916B5A7EB5E3BF08C9A7DF5B5F2269AE19ADA659003E69E09526B77F613F1F
          597C2FF831F143C53A85BCF7565A6DC5ACB2436C14C8C0865C2E481D587535F1
          136EFE2CFE35F63FEC7DE03D43E27FECEFF177C2FA5CB6F06A1A94B6914325DB
          32C408CB7CC5549030A7A03401EABFF0F2EF00FF00D0B5E22FFBE20FFE3B5F38
          7ED81FB4B681FB4437850E87A6EA3A77F640BAF3BFB41631BFCDF2B6EDD8CDD3
          CB39CFA8AE9BFE1DADF127FE83BE17FF00C09B8FFE315E49F1EBF66BF127ECF2
          7441E21BED2EF7FB5BCEF23FB36591F6F95B376EDE8B8FF58B8C67A1A3403E8B
          FF008260FF00C84BE21FFD72B1FF00D0A7AFBDEBE08FF8260FFC84BE21FF00D7
          2B1FFD0A7AFBDE931A3F3BFF00E0A37F16AEF54F19E9DE01B499A3D2F4C896F2
          EE352312DC383B338E7E543C038E5CF1D0D71BFB257EC87FF0BDE1BAF106BF7B
          369DE17B59BC855B5C79D7528C16552410AA0119383C9000EB8C8FDBB3C3777A
          0FED1DE20B9B853E4EA915BDE5BB6D2032794B19C1239C346C38F4AFAB7FE09E
          7F11345D67E0F2F85229AD60D7749B89A49AD506D96689DF72CC7FBFCB6C2474
          0AA0E3232FA0BA9A1AB7FC13CBE145F69315ADA47ABE9D771C6CBF6E8EF4BBCA
          C7A33AB02BC7A285AF817E3C7C15D5BE03F8FE7F0E6A72A5D46D18B9B3BC8F81
          710333057C7F09CAB02A7A107A8C13FB2D5F9A9FF0510F893A2F8CFE2668FA36
          913C77AFA15B4915DDCC2E193CE7604C408EEA14679EAC475069219F49FEC13F
          172EFE247C239B49D5276B9D53C3932DA196466677B7652616624751874EA788
          C66BE98AF89FFE098FA3DD5BF85FC75AA491EDB3BABBB5B789F3F79E34919C63
          D84A9F9FB57DB14319F8ADF1A3FE4B0F8EBFEC3B7DFF00A50F5FAD9F00FF00E4
          867C3CFF00B17AC3FF0049D2BF24FE347FC961F1D7FD876FBFF4A1EBF5B3E01F
          FC90CF879FF62F587FE93A50F6251DED145148A3E5EFDB03FE4A87C00FFB1AA3
          FF00D1D6D5F50D7CBDFB607FC950F801FF0063547FFA3ADABEA1A60145145203
          E76D4BE1EE9DADFC48F17F81F5796E74FBCD46E078BBC2FAE43912DA4CC890DC
          A44C7E5CA3A2BB47C8759C96CE4E3CBF4CF87B69E30BDD3FE1E5ADADEE9BE2DB
          3BB90EB1A7CB31B8D1B43545CBEA16D6A4EC0F7225530A1DC88CEF85531935E8
          DF167C7DA7F8BB5FF10E83AD786B5ED0A6F085D477163E34D1956EDF4C91E20E
          972F1A8F3162604861B5D5955F76DC66B83F137C5ED5AE34DD66EE53A669DA14
          97363A6F8A7E27785263219AD9A1DF08862601A390ACC8A597CC11F9C36EE232
          3ED30DF587056DECBAE89D959F5BDD3BF2EFCDD2CDDFE62B7B1E677EEFEEEABC
          ACD7C5B5BADD23D53F674F00E89A6F8D3C73E27D0AD42E90F245A1D85E48C659
          AF7ECC5BED572D29E64324ECCA5B273E403EC3DDAEBFE3DA5FF70FF2AF9C3E00
          4DE20D3FE2758E9BA84B2699A2DC784BEDFA5F85E11B60D2ED7ED291C08DC92F
          3945DD231FE2620715F49919182322BE7F31E6FAC5E52BE8BF0D3EFD35E97D8F
          63056F6364ADBFF9FF00C31F14E8D6FA2DBF85BE217F62C56112BFC1BB67BCFB
          02A00D7252FBCC326DEB274C93CF4CD7D75E03FF00911BC3BFF60EB7FF00D14B
          5F3AFC48F0BE8BE12F14FC6EB4D0F48B0D16D65F85E67920D3ED9204790B6A00
          B9540016200C9EBC0AFA2BC07FF2237877FEC1D6FF00FA296BB3329AA94E335D
          5ADFFC28E6C145C26E2FA7F9B3C93F698FDA4355F80BA6C5796DE0DBDD4EC44F
          6EB2EAD218C5A0572DBA318903F9985E3E5DBCF26B1BE297C68D2B584F87DE1E
          F187C2EBA7B6F186B9FD9915B6BB34292DA10610B729E5F999FF005FC619586C
          3CF35CDFED6DA76B7FB457892DFE0FF8395D65D294EAFAE5FDC214B685BC926D
          602C7EF3396EDD320F386C79D78DBE293FC57D4BF667BEBCB5B8B0D774DF168D
          2B57B5BA8BCB78EF2192CC49C6070721B18E3763B57A783C152952A3270F7BDE
          6ECDDD2E56E0F7D2ED37F77738B118AA91A9522A5EEE8968ACF54A4B6E97B7DF
          D8F74F8A5E0CF127C28D06C6F3C1FF0011FC49A7DBDDEB1A7E9CD65A91835348
          A39EE6383F76D711BBAED1213CB1C90339AD8F167C12BC9BC3F7FA9788757F11
          7C57D46DE06687C3B757D169D6378C3EEA3450A247C8E0EFDCA7B835B3FB47FF
          00C893A27FD8D3A1FF00E9C60AECBE2178E74CF86FE11BFF0010EB06E174FB50
          82436B034D265DC22E114127E661D3A75AF1E388ACE9D2705793935B2BBF86CA
          EBDEEBDEE7A4E8D3E79A93B4525D745BF47A7E078E783BE3F789749F881E0CF0
          1F887E103780AD35DFB443A7CB1EAF6F3C682084C8CAB144800006D1D47DEEF5
          E81F027E3359FC6FF0343AFC36B169972D34D14BA70BB13C9084959159885523
          76DC8C8EFDFAD7C45F0F7E3B5BDBDE7C03BEF144FE20BFD47C2B71ADBEB77575
          6971712AADC0616F87209938DA38CE00AFA27F603F0AE8967F046DBC4965611C
          3ABEAD7374B777833BE648EE651186C9EC0D7A99965F4B0F8795594396574B4B
          D9BE69A7BB7BA517D7A773CFC163275AB2A6A575ABD6D7B5A1D92D9B6BFE18F6
          3F8E5FF244FE20FF00D8BDA87FE93495F3D789AC6D25F187C31BC7B785EFA19B
          C211C370C80CA88C2FF7AAB7500ED5C81D7033D2BE85F8E5FF00244FE20FFD8B
          DA87FE93495C57C2FF000DE93ACF8C2D6F350D2ECAFAF2C3C29A0C96971736E9
          2496EE7ED5F346CC0943C0E463A579B83AAA8E1E537D1BFF00DB4EEC4D3F6959
          45797EA7B657CD9F1E3C17ACF8D3E2F5BF87E3D5F6E95AE7879DA1D1F505CE9F
          79716B3EE7889FBD1CCC93232CD11578FC8CE1C1C57D275F2E7C5AF885AEEBBF
          15B54F0B2D8DAD92E81A969B2F873C44D9115BEA9241E62DBDE7CD9F2AE15A48
          4328182E17924118E58A7ED9CA16D13DFA6D67F276DB5EC698E71F6694BABFE9
          7DD7F2EE625BF8CBC6F6FE05B6B897C436D0DA4723F874EA3359BFFC2542E0B1
          0BA688CFEE5A7DC13FD23382ABE69515A5A27C1FB9D1FE24FC2ED0752D4A6BBB
          BB1965D724D16D6EA5FB16916B0C4CA9D08F3A592EA442D34A33215936841953
          43C3DF103C1BAF7C569BC6FA7E9FABEA1F1060B79ACAE7E1F69E8D31B7D523FD
          C4B74F20FDCA828162F3D881B71D4FCA3D77E171D2749F19EAB3F88FC4BA2DD7
          C4EF1005967D26DEF22796CADA30C63B589461D9231B89723E66DCDE95EC622A
          4E8465CB1E5BA7A5B5BBD3EE8DDBE6D9ECBA9E6D1846AB5795F55D7A2FD5E9A6
          EB77D0F5EA28A2BE40FA30A28A2800A2B9FF001F78D34FF879E0DD63C47AA4F1
          C167A75B3CEC646C06207CA83D4B1C28039248AF8EFF00E09D7F113489AF3C61
          A4DFEAE91EBFAB5D2DD5B69F31605E34562C518F04FCFF007473852718A00FB9
          28A2BC17F6D6F1D6BDF0EFE09C9ABF873539B49D486A16F10B8831BB6B6EC8E4
          77C0A00F7AA2BE49F07FC1BF8E3E2DF09E89AE27C72B8B64D4EC60BD10B58063
          1892357DA4EEE71BB19F6AF6BF82BE01F1B7816D7558FC67E387F1ACB72F1B5B
          48F6FE57D9C286DC3A9CE723F2A6075D2F8EFC39078AE1F0C49AE582788A64F3
          23D2DAE145CBAED2D911E7246D563D3A035BB5F1BF893FE524DE16FF00B053FF
          00E915C57D914802A8C9AF69B16A4BA73EA16A9A8372B68D3A894F19E1339E9E
          D5F3AFEDCDF167C45F0F7C13A168BE18BA6D3352F125DBDA36A31B959218942E
          E08C395662EBF30E40071C9047376BFF0004E5F0B5C68313EA5E2CD7E5F14343
          99B508E58CC1E71EAC1193715CFABE4FA8A607D79457CA3FB19FC41F14DBF8BB
          C6FF000ABC53A936BD3785A565B5D499CB1D892794D1E586E2B9DA573C8E474C
          63E8DF885E36B1F86FE08D6FC4FA902D67A5DABDCBC6ACAAD2103E5452C40DCC
          D851EA48A40743457C45E11F0FFC75FDAAB4C97C64DE3993E1EF87E59CC9A469
          F64244DEAACC013B0A92BDB7313B883F2E00ADCF847F1F3E21FC39F885E21F86
          9F14235F10EB367A75C6A5A65E5A1CBDD795134BE5860A372BAA36D2CA181041
          07200623EB0F10788B4BF09E9171AAEB5A85B695A6DBEDF36EEEE511C51EE60A
          32C7819240FA915268FACD878874BB6D4B4CBC8750D3EE53CC86EADDC3C722FA
          AB0E08AF82FF00686FDAE751F899F07BC41E1B9FE19EB7A0457C20DDA8DDBB18
          A2D93C6FCE625EBB76F51C915F567ECAFF00F26EFE02FF00B0627F33401EAB45
          1452185145140051451400514514005145140051451400514514005145140051
          451400514514005145140051451400514514005145140051451400578AFED5FF
          00F24F74FF00FB09A7FE8A96BDAABC57F6AFFF00927BA7FF00D84D3FF454B5C1
          8FFF00769FA1F45C3DFF00235C3FF88F93A8A28AFCF8FE913A4F873E2A7F05F8
          D34AD583308E19879C013F3467871FF7C935F795ADD457B6D15C4122CB04A824
          8E45390CA46411EC457E74D7D47FB33FC501AB69BFF08B6A12FF00A65AAEEB36
          23EFC40729F55EBF43FECD7D0E518954E6E8CB67B7AFFC13F34E33CAE588A31C
          7525770D25FE1EFF0027F83F23DE28A28AFAF3F170A28A2800A28A2800A28A28
          020BEBE834DB29EEEE64115BC08D2492374550324D7C0FE37F134BE30F156A5A
          BCC086BA98BAA924ED5E8ABC9EC001F857BEFED3BF1316D2CC784AC240669B12
          5F329E51782B1FE3C13EC07A9AF99ABE3F37C4AA935463B477F5FF00807ED7C1
          995CB0D879636AAB4AA6DFE1EFF37F825DC28A28AF9F3F483EC1FD98BFE498A7
          FD7DC9FC96BD6ABC97F662FF0092629FF5F727F25AF5AAFD0F03FEED4FD11FCD
          39F7FC8D311FE27F9851454575335BDACD2A42F70F1A330863C6E7206768C903
          27A7240AED3C225AF97BF6A6FDB3749F84F6B7DE1AF0B4D1EA7E342BB1A4501E
          0B0C8FBCC7A34806309D013F374C1F9DFF00684FDB9BC6FE2ABAD4BC35A269F3
          781ACA295A0B80CC46A0C55B055DB8F2FA72AA33D41622BE7BF86BF0B3C4DF17
          BC49168BE1AD364BFBB723CC97A45029CFCF239E14707AF5C6064F14EC2B9837
          536A9E28D4AFF509CDCEA77D2992EEEAE18348E72773C8E7EA7249AF47FD9DFF
          00684D6FF67EF179D46C41BCD1EECAA6A5A633616E1013820FF0BAE4ED6F720F
          048AFD1BFD9CFF00664D03E0578424B478A1D5B5FD461D9AA6A1246089148E61
          407A443D3F8BA9EC07CC3FB627EC62BE178EEBC6FE01B1C68EA0C9A968F00CFD
          97D65887FCF3F551F77A8F97EEB11F6EFC35F89DE1DF8B5E17B6D7FC357E97B6
          530C32F02581FBA48BFC2C3D3F1191835A9E2CFF00915759FF00AF29BFF45B57
          E3F7C0EF8CDE26F827E36B6D5BC3AEF3895962BAD2D8931DEA67FD5B28EFCFCA
          C3904FD41FD70BAD526D73E1BDCEA171A7DC6933DD696F33D8DDE3CD80B44494
          7C1232290CFC4F55124E14F42D8FD6BF45B4DFF826E7C3CBDD36D2E1FC43E275
          79A2490859EDF192A09C7EE6BF3AA1FF008FA4FF007FFAD7EE3E83FF00203D3B
          FEBDA3FF00D045362478CFC26FD9BFC35FB2FD8F8A75EF0FDF6ABAACB3581692
          1D4A588AE220CE02948D7193C64E6BF28AFAE9F50D42E2E2524C934AD2316392
          49393CF7AFDC8D534F8757D36EEC6E031B7BA85E09369C1DACA54E0FD0D7E23F
          8CBC3777E0DF176B1A1DEC663BBD36EE5B5914E7EF2315C8C819071907B83421
          B3F663E14F86ECFC1FF0D3C2FA369E9B2D2CF4E8234C800B1D80B336001B9892
          C4E39249AEAABCCBF66FF89969F15BE0DF8735AB7910DD476C9697B120C79571
          1A85718EC0E030F6615E8F77750D8DACD73712AC16F0A34924B21C2A2819249E
          C0015233F213F6AFF08C1E07FDA0FC67A5DB2471DB1BB1751C70E76AACC8B305
          E7D3CCC7A7A57D3BE0FD525D4BFE09B5AD09A6799ADA29A01BCE76A8BB52AA3D
          8022BE45F8F1E3D4F89DF17FC55E2486469AD6F6F5BECCEE492615C245D40206
          C55E08E2BECFD3FC2F77E14FF826FDF5BDEAEC9AEB4F37C17690424B74AE99CF
          AA953F8D508F833C1BE2ED4BC07E28D3BC41A3CAB06A7A7CA26B791D038561D0
          953C1FC6BD57C5DFB64FC51F1C786752D0357D66DE7D335084C1711AD9448590
          F50085C8FC2B8DF813E0DD3BE20FC5EF0B78775612369BA8DE2C13885F63ED20
          F43DABECEF8E1FB11FC34F00FC23F15788B4A8B551A8E9D62F3C066BCDC9B863
          191B791408F8E3F676FF0092F5F0F3FEC3F63FFA3D2BF553F687F0ADD78DBE08
          F8D347B1CB5E4FA748D0A05C9774C48100F5629B7F1AFCABFD9DBFE4BD7C3CFF
          00B0FD8FFE8F4AFD98A18D1F897F0CFC652FC3AF885E1FF12468646D2EF62B96
          8C0197556059467B9191F8D7ECCF837C63A578FBC33A7EBDA2DD25DE9D7D0ACD
          1BAB0246472AD8270C0E411D8822BE0AFDB03F635D6347F116A5E35F03E9CDA8
          E8776C6E2F34DB45CCB6721C6E644CE5D1892DF28F972780A335F2CF847E23F8
          AFE1FB4FFF0008E788753D0BCEE2516372F087FA85233D28DC5B1FB2DE3CF1E6
          89F0D7C2D7DE21F10DF258699689B9E46FBCC7B220FE262780075AFC6DF899E3
          5BAF89DF1175FF00124C8C26D56F649D22382510B7C91F039DABB57DF149E2AF
          891E2FF88A6DA1F10788355D7FCB6C431DEDCBCDB58F1F2824F3CFEB5F587EC8
          7FB166A579AC5878D7C7F61269FA7DAB25CE9DA44F812DCB8C32C92AE72880E3
          E46C163D401F78D8373EBAFD9BFC1377F0EFE06F83B41D41592FADEC849711C8
          A0347248CD2B21C13F74B95FC29DFB47FF00C903F883FF00603BBFFD14D5E8F5
          E71FB47FFC903F883FF603BBFF00D14D5251F903E12FF91AB47FFAFC87FF0043
          15FB8B5F875E12FF0091AB47FF00AFC87FF4315FB8B4D891C37C6CF85F1FC66F
          867ABF8426D41B4A8F5030937691094A7972A49F772339D98EBDEBE59FF8761E
          9BFF004502EBFF00054BFF00C76BEDFA2819F0F49FF04C7D2A18D9DFE215C222
          8DCCCDA5A8000EA49F36BE23F1DE91A4681E30D5F4DD07556D7349B4B8686DF5
          168847F680BC170A18FCA4E71CF23078CE2BED7FDB3BF6C4B37D2EEBC0BE01D5
          5A5BA91DA1D5B55B5C8444190D046FDC93F79978C0C027271F16FC3BB4D02FBC
          6FA343E2ABF934DF0F35CA1BEB98E1695962072C02AF3CF4C8CE339C1C629927
          E8AFFC13DFE19BF833E0E4DE20BA8FCBBCF12CFF006850CA5585BC7B922073EA
          4C8C0E390E3AD7D4759DE1D6D2DB40D38E886DCE8FF678FEC66CF1E4F93B46CD
          98E36E318C568D4947E69FFC149BFE4BB68FFF0062FC1FFA51715EE3FF0004D2
          FF009237E23FFB0F49FF00A4F057877FC149BFE4BB68FF00F62FC1FF00A51715
          EE3FF04D2FF9237E23FF00B0F49FFA4F055741753EBBACDF12788AC7C23E1ED4
          F5BD5253069BA75B4977732AA17291A2966380327001E0569579EFED0DFF0024
          17E227FD8BF7DFFA21EA4671DA0FEDADF08FC4BAE69DA469FE229E6BFD42E63B
          4B78CE9D70A1A49182A8C94C0C923935E81F1A2FE0D37E10F8D6E2E6558615D1
          AEC176E8098580FD481F8D7E467C11FF0092D1E01FFB1834FF00FD298EBF4BFF
          006DCF16AF84FF00671F12E1905C6A462D3A15752C18C8E0B8E3A1F2D64209E3
          8FA0A623F2A745D2E4D7B5CB1D36165496F2E12DD19F3B433B0504FB735FB916
          B1182DA18C9C9440A48F618AFC76FD99FC2E3C63F1EFC0FA5B44B3C4FA9473CB
          1BB150638B32BF23FD946FAF4AFD8EA1823F367FE0A55FF25B341FFB17E1FF00
          D28B8AC9FD95BF6BAD2BF67BF05EABA25FF87EF35696F2FCDE2CB6F3AA050634
          4DA411D7E5FD6B5BFE0A55FF0025B341FF00B17E1FFD28B8AE0FF67FFD91F5DF
          DA0BC31A86B7A5EB7A7E990D9DE1B368EF1642CCC115F23683C6187E54C3A9F4
          87FC3CDBC39FF4256A7FF8171FFF001359FF00F05329C5D785FE1E4C06D124D7
          6E07A652135C7FFC3B37C61FF436E89FF7C4DFFC4D75FF00F052EB76B7F0AFC3
          A84FCC6396E9091EC908A00E4BFE09ABA5D9EA7E2EF1A2DE5A4176AB6301513C
          6AE07EF0F4C8AFBEBFE113D0FF00E80DA7FF00E02C7FE15F895A4EBBAAE83248
          FA66A177A7BC836BB5ACCD19603B1DA466B4BFE161F8B3FE864D63FF000365FF
          00E2A815CFA8BFE0A4DA6D9E99E3CF08A59DA41688DA6C84AC11AA027CD3E82A
          EFEC57F1064F857F017E2BF8AE2B25D464D327B4945AB49E5893395C6EC1C7DE
          F4ED5F1F6ADAE6A9AF491C9A9DFDDEA124636A35D4CD2151D700B13815F62FEC
          4BF0F3FE16A7C0AF8ABE1337C74BFED49ED62FB5F93E6F978DCD9D9B973F771D
          475A00B9FF000F3CD47FE89FDAFF00E0D1BFF8D57877ED31FB4EDC7ED1CDE1D3
          3F87E2D0BFB1FED18F2EE8CDE6F9BE5F5CAAE31E5FEB5F417FC3AFE1FF00A28E
          FF00F8251FFC915E0BFB527ECC09FB37B786C2788DBC41FDB1F68CE6CBECFE57
          95E57FD347DD9F33DB18F7A340D4F6CFF8260FFC84BE21FF00D72B1FFD0A7AFB
          DEBE08FF008260FF00C84BE21FFD72B1FF00D0A7AFA9FF00692F8ADA87C16F84
          FA8F8AB4BB4B6BEBCB59A08D61BC0C6321E40A73B483D0FAD219C7FED75FB34A
          FC7CF0A4175A53476FE2CD2558D9BC9855B98CF26066ED93CA93C039EC491F99
          9A9E8FE2FF0083FE2AF26EE1D4FC2DAFDA36E5652F04AB83F791C119191C329C
          1EC6BE9AFF00879878E3FE857F0FFE53FF00F1CACAF117FC14135EF17599B5D6
          FC03E12D5ED8AB2F977B6D2CA006FBC06E738CE07E54C478EEB1FB4A7C51F106
          871E917DE39D626B15431945B828F2291822475C348083FC44D2FC1AFD9FFC61
          F1CB5E86DB46B09934F3285BAD5EE108B7B71D492DFC4D8FE11C9C8F5CD75FFF
          000D4DA7DB912D8FC1FF0087D6579190F0DC2E96CC6360721802F838AD9B1FF8
          2807C50D36D63B5B38F41B5B68C6121834D088A3D000D81401FA33F0A7E19E93
          F087C07A5F85B460CD69648774D200249E4639791F03A927F0181DABAEAFC95D
          7BF6D6F8C7AF1BB53E2F92C2DEE720C3636B0C3E58F44709BD7EA1B3EF5E9BFB
          0DFC47F15F8E3F68889BC41E22D5359FF8955C0FF4DBA79471B71C13DB269587
          73E73F8D1FF2587C75FF0061DBEFFD287AFD6CF807FF002433E1E7FD8BD61FFA
          4E95F927F1A3FE4B0F8EBFEC3B7DFF00A50F5FAD9F00FF00E4867C3CFF00B17A
          C3FF0049D287B091DED145148A3E5EFDB03FE4A87C00FF00B1AA3FFD1D6D5F50
          D7CBDFB607FC950F801FF63547FF00A3ADABEA1A60145145203CB3E2AE87AAF8
          775FB2F1F7856CA3D4B5AB5B7365A968DBC236AB61BB7948FD678DB2D1E78F9A
          45FE3AF0DF117C11F027C5AF1A69FE2AF065CD947A7CDAA5ABF8AFC35744DBC9
          6AC92091A536EC408E53B0A4892290CA5C8F9864FB87ED07F0762F8AFE1DD3AE
          2DED6DEE75ED0AE7EDB611DD3BA4736462484B232B26F5E03820AB0560462BC8
          61F811E1DF1EF95E23F059B5D5EE34F0B05EF827C7B17DB8DB30396B732CBBE7
          B57E1B0D9743D402A41AFA8C0D68C2929AA8E325757B696E89EBFF0080BD2CEF
          77648F0B154E52A8E2E09C77DFEF6B4FBD6B7EDA983AC7C4FF0019788BE2778A
          FC5DE0D8A28F4EB76D32337B7501671A3A5D88FF0073BB200B877B994B700C56
          E8472735F68D7C91A7EB9A9EBDF0EFC56D2E8F3786BC51E2EF1C5A68ABA34CA1
          8410C3F66468C8C11B05AC326594639DC300823D7FE107C74FF85A1AE789ACE4
          D28E996B698BBD22769037F6969E5E4885C8F4064864C7FB2C9EA09CB30A329C
          14A10494347DF68ADFAEB7B35D9B2F07514656949B72D7F16FE5A58E13E347FC
          8E9F1A7FEC957FECFA8D7BB780FF00E446F0EFFD83ADFF00F452D7CBFAF78D2E
          FE205E7C63D6EE740BAF0FC573F0AC3DAC3773C52B4F037DBD9261E5B3050DB8
          FCAD861B4E40E2BEA0F01FFC88DE1DFF00B075BFFE8A5AC71D074E8C212DD5BF
          F4946B84929D49496CEFFF00A533264F8ADE14B5F89A7C0AF7C22F14C965F6F3
          6E6060AD08C80C64C6DF5E339AF2AF12F8CBE0BFC54D57E16EBF797B3CB7571A
          E48DE1D6B78268BCDBE8E5895CCAA17FBE918CBE0103D2BC7BF6C2F001D3BE3C
          5A78EBC45E12D2BC5BE0F9B484B15B5D43C471691FE90ACDC862E1D880C0E141
          1F372457987C04F8677DAC78A3E111D1E0F085E5D687ADC97DAA7F63DF42FA94
          76FE7AB2B5C379989942A9DA23C951D40AF670D96E1D61E38B8D569F2F46B7E5
          95D5F75AD96ABADB5BE9E6D7C756759E1E54D3D7B3DAF1B3FCDE8FCF4B6BF71F
          ED1FFF00224E89FF00634E87FF00A7182BD235AD6AC3C39A45E6A9AA5DC563A7
          59C4D3DC5CCEC152345192C4FA62BCDFF68FFF00912744FF00B1A743FF00D38C
          15D77C4EB09354F87BE21B38BC3D1F8AE49ECE48C68B2DC2DBADE6463CB32370
          99FEF76AF9A5152A34A32D9C9FFEDBDF4FBCF6EEE352A35BD97EA79E68FF00B5
          D7C3FD5B50B085CEB7A669FA9491C5A76B3A968F3DBD8DEBB8242C72B2E33C63
          E6001ED9AE8BE0345E0BD2FC1F7FA1781659E4D2743D5AEF4EB85B80FBA3BB59
          37CC99700B00CFD471CF06BE0BBCD47C45E08BCD72D75EF0578AAFBC33E0092C
          6EEF3C3379E3785ECAC3CC606D31B20CC83247099C679C57D47FB03F899BC69F
          0CFC67E206B7FB236ADE31D42FCDBEFDFE5995217DBBB0338DD8CE074E95EF66
          196D3C2E165568B7CB78FDA4D796DD6CEFDB5D34679183C74EBD78C2A257B3E8
          D3F3DFA5D7E1A9EC5F1CBFE489FC41FF00B17B50FF00D2692B9BF83BFF00231C
          9FF628E83FFB775D27C72FF9227F107FEC5ED43FF49A4AF2EF08FC4AD3FC0BE3
          EF0EE9DA858EA328D7FC3DE1FD3EDEF2D6DC3DBC3337DAF62CAFB86DDDCE3839
          DADE95E45084AA6127182BBBBFFDB4F46B4943111727A7FC39EE9E28D761F0BF
          86B56D62E0A0834FB496E9FCC708B8442C72C7A0E3AD7CADE0CD7B4CF8E7E20F
          889A06B1A6CFA1EA7E34D0ADE6974BBA902DC596A16B198DA343C7DD46B59D0B
          0048627185603D17F688F8A5A35D68FE3AF85F119A4F145E784AF2FADE258CEC
          97314BFBA07FBE5636603B853E95E77F156E3C336BF10B47D5C78866F0FCBACF
          85ADF58D2B59D32333CDFDA16F2C70DB98605FF8F833457651A339DC88BD00C8
          EEC05070A6F9A2D4A7B3D7A59AD3B37AF7F77439717579A7A34E31DD7ADD3F9F
          4EDAEA73BF01FE12F8A7C6FE15D27C41E38D5CF81BC21A268ADA428D3D574FBB
          D4EDFE569DEE660C711EE8C2890105D54B7CBBC96F69F80BF0CF48B7F125FF00
          8D34CF0E5BF87343FB3FF677876D162DB2496A5834B7B2646FDF390982FF0036
          C8D724EEE3CAFC45E18F88BADE8F378BBC6B78BA678634F65B9B4D3BC4EAB712
          2BE4189A3D36D3CB8DA4DE42C714F2C872C0120D7D2FF08A4F16DC7C3FD2EE7C
          6EF11F125C219AE218601088031CA4654330DC171BB93CE79E2B5CC6BD4F6729
          29AF79DAD1D975D3BBEEDED7B5ACCCF074A1CF18B8BD35BBDDF4D7B2ECBADAFD
          0ECA8A28AF943E802AAEA978FA769B75751DA4F7EF0C6D20B5B50A6597033B53
          7328DC7B6481EF56ABC57E2E45F1D5FC599F8793786D3C3FF674E35507CEF372
          7774078E9401E03AD7877E257EDBDE32B75D4F4EBDF01FC32D365DC2DEF51964
          9DD4E18E081BE4FBC01C6D4191D73BBD5FE347EC53E16F1B787ECA4F07471F84
          3C4DA4DBA4361756A4C714813EEACDB4649EBFBC1F36793BBA551FB3FED5FF00
          F3F3E07FC9BFF89AF3BF843F1B7F68BF8D8BAD9F0F4FE145FEC89D6DEE7ED901
          8FE66DD8DB8CE47CA6988F6CFD983C5DF14F52875CF0E7C4BD05E0B8D05D2DA0
          D74FCA2FB8FF00C887186F317839C1E7AF3DFF00050AFF00937997FEC296DFFB
          3D41F67FDABFFE7E7C11F937FF00135E8D75F09EFF00E317C1EB0F0E7C5930C9
          AB19CDC5E1D124F2E32CB23F97B491D3615CF1D73401F30F827F673F85BAB782
          F40BEBDF8DF73A6DE5D69F6F34F6635DB441048D1A968F69E57692460F2315F4
          1FECE9E11F01FC2F9753D27C3BF1222F18DEEAAC92882E355B7B8997CB56CEC5
          439C61893C76AF31F19FEC97FB3B7C3B9ED60F136BB75A1CB72A5E14BCD54219
          141009195EC48A9FE18F86FF00668F84BE31B4F13681E3CB55D4ED56448FED3A
          B2C8987428D91B47663401C4FC73F87B6BF14BF6F0D1BC337B7F7DA65B5E6960
          B5D69B208E74D96D338DAC410325403C7426BEA2F827F00F4BF81D1EACBA6EB9
          ADEB5FDA4632E758B8497CBD9BB1B36A2E33B8E7E82BC6349D3F4AF897FB6B68
          BE3BF0CF8B3C3DAC69765A73A4B696B7DBEEF8B79622C230BD03489CE7BD7B9F
          C74F0578AFC7DE07FECBF06F891BC2BAC7DAA397EDE92C919F2C06DC994E79C8
          FCA819C77ED69F00EFFE39782F4EFEC2BA8ED7C49A2DC9BBB1F3DB6C72E400F1
          93D89DAA4123AAE380491E7763F1DBF68CD37411A65E7C1D17FAF449E57F6A09
          0881D81037B46A7049EA76B80739181C566FFC330FED06383F1C271FF6FF0077
          FE15E57F16B40F8DFF0008FC67E0BF0E5F7C5CD4EFAE3C51722DA09ADF50B809
          0932471E5F3CE33203C7A1A047D2FF00B29FC01D7FE1A5D7897C61E38B98EE7C
          6BE2497CCB85865DE90216DECA48182E5CF382400AA01EB9F4AF8F1F0FE7F8A5
          F07FC53E17B47D97B7F6845B65C20332309230C483852E8A0FB13D3AD7CE7FF0
          CBFF00B41FFD16F9FF00F03AEFFC2BD87F678F859F113E1BCFAEBF8EFC73278C
          92F161168AF7134BF672A5F79FDE74DDB97A7F76803C53F67BFDADBC31F087C0
          30F803E235BDF7867C43E1B692D1A3FB1C922CABBD980F9724373CE70A7820F3
          C627857C55AB7ED19FB445EFC59D37C3778DE14F0569537F67C330DB25D4D1C5
          234516533976790B151BB0300E7233F6378A3E17F843C6D7515CEBFE19D2B58B
          888E526BCB4491C74EE467B0AF2DF8C3FB587803F67DBD8BC37F669750D52340
          C74AD1E2455B6563901CE42A939CED1CF3938C8C807CDDFB407ED43E3DF885F0
          8F5EF0FEB3F08F54F0D69B782112EAB70B388E1DB3C6E33BA151C950BC91F7AB
          EB6FD95FFE4DDFC05FF60C4FE66BC4B5DFDA13C2DFB5E782F5FF0085D62D3783
          7C4DAA1892D06B8A0452B473C72140C99C3908405239FD2BE91F83BE09B9F86F
          F0C7C37E18BCB88AEAEB4BB45B7926833B1C82791900E39A00EC68A28A430A28
          A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28
          A2800A28A2800A28A2800A28A2800A28A2800A28A2800AF15FDABFFE49EE9FFF
          006134FF00D152D7B5578AFED5FF00F24F74FF00FB09A7FE8A96B831FF00EED3
          F43E8B87BFE46B87FF0011F27514515F9F1FD22156B4BD4EEB46D42DEF6CA67B
          7BA81C3C72C670548EF5568A77B6A89694934D5D1F6DFC21F8AD65F1234540CE
          B16B36E805D5B9C02DDBCC5FF649FC89C7A13E815F9E9A0F882FFC33AAC1A8E9
          B72F6B770B6E4910FE87D47B1AFAD3E11FC76D3BC756F069FA9C91D8EBC060A3
          7CB1CF8EE87D7FD9F638AFB1C06651AC953AAED2FCFF00E09F88F10F0C54C0CA
          58AC1ABD2EABAC7FE079F4EBDCF57A28A2BDE3F3C0A28A2800AF36F8C5F182CF
          E1BE9A6DE02973AEDC27EE6DF3C460FF00CB47F6F41DFF0033595F173E3F5878
          263974ED1DA2D435CE8D9CB45071D5883CB7B03F5F43F276B1AC5E6BDA95C5FD
          FDC3DCDDCEE5E492439249FF003D2BC0C7E64A9274A8BBCBBF6FF827E8DC3BC2
          F3C64A38AC6C6D4F74BACBFE07E7D08AFAFA7D4AF26BAB995A7B8998BBC8E72C
          CC4E4926A0A28AF8E3F6C492564145145033EC1FD98BFE498A7FD7DC9FC96BD6
          ABC97F662FF92629FF005F727F25AF5AAFD0F03FEED4FD11FCD39F7FC8D311FE
          27F98514515DA7847CFF00F19BF631F067C66F1F5A78A6FAE2EF4CB96017518E
          C881F6E0A004249CEC6006D240E401DC66BD7BC0FF000F7C39F0D7454D2BC33A
          3DAE9164A0652DD30D2103EF3B7573EEC49AE8A8A002B23C51E2DD0FC1BA5B6A
          1E20D5ACB47B00429B8BE9D624C9E00CB1E4FB5637C5AF899A5FC21F00EABE29
          D58E60B38FF77082419E63C471838382CD819C71C9ED5F91FF00163E3078A7E3
          7F8B25D575EBC96E1A4908B5D3E266F22D94E0048933C745C9EA719249A623EA
          FD1FE21FECC1F0EFE325FF008CF4C9AFAFEE9F6C96B6F6F60E6CAD26392F244A
          C148273C0230A73B7B63E91F0AFED1DF0EFE3369979A4786FC4B6CDAC5DDA3A4
          7A7DE06B798B3AB28501C00C73D94B638AFCF8F0AFEC4FF177C59A547A843E19
          3610C803226A3711DBC8C08C83B18EE1F8806BCE3E20FC2FF167C23D7069DE26
          D1EEB47BAC930C922FEEE6031F34720F95C7239078CF34C0F6E8FF00E09F3F16
          9665736DA4E3767FE3FD7D7E95FA6DA55BBD9E9767049812450A2360E4642806
          BE2FFD887F6B4BCF145E5AFC3BF18DD35CEA1E5EDD2753948DD2845CF932B139
          66C0F95BA9C1079C67EDAA4C02BE1CFDBAFF00658BED72FAEBE257852DBED128
          854EB1A7C287CC6D831F6951DFE500301FDDDDCFCD5F71D21018104645219F8B
          5F0CFE32F8CBE0F5FCF75E12D6E6D25E7004D1855922970081BA370549193824
          719E2BAAF88DFB597C4FF8A1A3DC691AD788D869371812D9D9411DBA38C0F958
          A2866048CE0922BF467E20FEC8FF000B7E256A52EA5AA786E3B6D4250DBEE34D
          91AD8BB37576542159B3CE4839EF9AE6BC27FB05FC23F0C34724DA55EEBD3233
          309355BC66CE463056308A40EDC66988F87FF659FD9AB55F8EBE30B7B8B8B792
          DFC216132BEA17AE0A89403930467BBB0E091F741C9EC0FE817ED696B158FECC
          7E34B7B78D61821B18E38E34180AA258C003D80AF5BD2749B1D074F82C34DB3B
          7D3EC605D915B5AC4B1C71AFA2AA8000FA57947ED7DFF26DBE3AFF00AF34FF00
          D1D1D007E6F7ECA3FF002715E03FFB0927F235FA5FFB537FC9BC78FBFEC1727F
          315F9A1FB28FFC9C5780FF00EC249FC8D7E97FED4DFF0026F1E3EFFB05C9FCC5
          3047E5DFECEDFF0025EBE1E7FD87EC7FF47A57ECC57E33FECEDFF25EBE1E7FD8
          7EC7FF0047A57ECC526082B8CF167C19F02F8EAE85D6BFE13D2754BACE4DC4F6
          ABE6370072C064F000E4F6AECE8A4338FF0008FC1FF04780E733F87FC2BA5695
          704E7CFB7B55120C8C1C363238F435D857E64FED19FB4B7C4DF08FC6FF001868
          FA478C2FEC74DB3BE68E0B78F6ED8D401C0C8AFB9FF666F136A7E31F813E10D6
          759BC9350D4EEED99E7B9971BA42257009C7B014C47A7D79C7ED1FFF00240FE2
          0FFD80EEFF00F45357A3D70FF1C742BFF13FC1DF1A691A5DB35DEA37BA4DC416
          F6E8403248D190AA33C72690CFC72F097FC8D5A3FF00D7E43FFA18AFDC5AFC9A
          F0E7EC8BF17ACFC41A65C4DE09BD4862B98DDD8CB170A18127EFD7EB2D362479
          8FC58FDA3FC03F0661957C41ADC4753400AE936644B76D91919407E504739620
          7BD7C15F1FBF6E4F15FC5A866D2340493C27E1C7255E2825CDCDCAE463CC9001
          B471F7570392096AFA7BF6D2FD9665F8C1A641E27F0B5A2C9E30B20B0C96EACA
          82F60CF424FF001A678248F9723B2D79C7C1BFF82708530EA3F12353CF21BFB1
          B4B93FF1D926C7E0427E0D401F31FC05FD9E7C4DF1EBC4915A6996F25AE8D1C9
          8BED6648C982DD460919E8CF823080E4E7B0C91B5FB477ECB7E22F80BAD4D308
          A6D57C272B0FB2EB091FCAB93C472E3EE38FC9BA8EE07EACF863C2BA4782F45B
          6D2342D36DB4AD36DD76C76D6B18451EA4E3A93DC9E49E4D4BAF683A778A345B
          CD2756B38AFF004DBC8CC33DB4EBB92453D411FE7145C2C7E59FECCFFB5B6BBF
          027514D3F50371ADF83A4C8934CF332D6E49277C05B8539272BC06CF383823F4
          F3C07E3CD13E25785ACBC43E1EBE4BFD32ED77248BD55BBA38EAAC0F041E95F0
          C7C5CFF8277EB11F8FEC4780668DBC2DA84A165FB6CD97D37BB16CF32263A632
          DD8FF78FDAFF0009FE17E8FF0007FC0BA6F85F454FF46B55CC93B28125C4A7EF
          CAF8EAC4FE4001D00A181F01FF00C149BFE4BB68FF00F62FC1FF00A51715EE3F
          F04D2FF9237E23FF00B0F49FFA4F057877FC149BFE4BB68FFF0062FC1FFA5171
          5EE3FF0004D2FF009237E23FFB0F49FF00A4F053E81D4FAEEBCF7F686FF920BF
          113FEC5FBEFF00D10F5F977F113E3278FACFC7DE25820F1C78920823D4AE5123
          8F56B8554512B00000FC002B97BEF8BBE3AD52C6E2CEF7C69E21BBB3B88DA29A
          DE7D56778E442305594BE0823A834AC172C7C11FF92D1E01FF00B1834FFF00D2
          98EBF5D3E277C21F0AFC62D26D74DF1669F26A5636D379F1C2B752C003E0AE4F
          96CB9E09EBEB5F8B9677971A75E4177693C96D75048B2C53C2E51E3753956561
          C82080411D315D1EABF14FC6BAF59B5A6A5E2FD7B51B56218C175A94D2A123A1
          DACC466988FD51F077ECDFF09BE0AEBD0F89F49D1EDF44BF895A18EF2F35095D
          5778C103CD90A8246467AE09ADFF00137ED09F0D7C1FF691AB78DF45B796DD55
          A4812E9659B0718C469966EA0F00F1CD7E3A7DA351D4D92DFCCB9BA663F2C796
          724FB0AE8BC3BF07FC73E2F65FEC6F08EB7A921944265B7B095A35638C067DBB
          57AF72314582E7BC7FC143B5AB2F127C52F096ADA6CE2E74FBFF000C5B5D5B4C
          14A892379E7656C1008C820F2335EEBFF04D1FF9247E25FF00B0DB7FE888ABE6
          AFDB2F47BCF0EEA9F0B34AD4606B5D42C7C0BA6DB5C40C4131C88D2AB29C71C1
          0457D2BFF04D1FF9247E25FF00B0DB7FE888A8E83EA7D7D597AE785745F142C2
          BACE8F61AB2C249896FAD926084F52BB81C6703A7A56A51523394FF854FE08FF
          00A137C3FF00F82B83FF0088A3FE153F823FE84DF0FF00FE0AE0FF00E22BABA8
          AEAEA1B1B59AE6E65482DE14692496460AA8A064B127A000673401C8EA3F0E7E
          1EE8F6335EDF785FC3367670AEF96E2E34EB74441EA58AE057905C7ED7DF01FE
          1ADD4D63A2DCDB81231F3DBC3FA5ED88B29C0CB0550FDF046463BD7C53FB4E7E
          D3BAEFC72F145D5B5BDDCD65E0FB591A3B2D3A1765499437134A38DCE7008C8F
          97A0EE4E3FC33FD95FE24FC5AD1DB56D07416FECDCE23BABC956DD25F5D9BC8D
          C3DC714C47E82F857F6E1F847E2AD496C478824D265720249AA5B3431313DB7F
          2ABF56207BD78AFF00C148F49BDF1445F0E2E346B39F568365FB79B63199970D
          F66DA72A08C1C1C7D2BE5EF89FFB30FC46F845A70D47C41E1F9174CC0DF7B66E
          B710C449C00EC84EDE71D703915D9FEC9FFB556A7F047C431691AB4D25F782EF
          A651716ECD9366C78F3A3CF4C71B97A103D706981ED9FF0004D5F0FEA9A1EA3E
          3F3A8E9D7760248AC767DA6068F760CF9C640CF515F587C64F853A7FC69F01DE
          785754BBB9B1B3B992291A6B5DBE6028E1801B811CE2BB48A549E2492360F1B8
          0CACA72083D08A7D48CF903FE1DA7E05FF00A1975EFF00C83FFC4565F8ABFE09
          D1E09D07C2FAC6A71788F5C925B2B39AE511FC9DA59119803F274C8AFB4EB2BC
          59A54BAF785759D3206449EF2CA6B68DA424286742A09C03C64D303F12BC3F61
          1EA5E20D3ACA62DE4CF731C4FB4E0ED6600E3F3AFD27FF008773FC2AFF009F9F
          10FF00E06C7FFC6ABE613FB1DEA3E01F17D926BFF12BE1DE9579693C5713595E
          6B8D0CC17706FBAF103C8E99EB5FA55E1AF17687E32B192F740D66C35BB38E43
          0BDC69D7293C6AE00254B21201C3038F714D88FCCC93E2A7C12F04F89AEADD3E
          069BE9B4F9A4B6F32EFC493CA92ED250B18D90AE4F5E9C1E95DDF847F6ECF02F
          80D83787BE0A5869128DC04D6B7F1AC986C646FF00B3EEC1C0E33DABA1F107FC
          135F53D6F5ED47511E3AB4885DDCC9388CE9CC76EE62D8CF99EF543FE1D89AA7
          FD0FD67FF82D7FFE394681A9F1DF8DBC443C5DE32D7B5D107D946A97F3DE880B
          EFF2FCC919F6EEC0CE3763381D2BF613E01FFC90CF879FF62F587FE93A57E3C7
          8C3C3CDE11F176B7A13CC2E5F4CBE9EC9A655DA2431C8C9B80ED9DB9C57EC3FC
          03FF009219F0F3FEC5EB0FFD274A1891DED14515251F2F7ED81FF2543E007FD8
          D51FFE8EB6AFA86BE5EFDB03FE4A87C00FFB1AA3FF00D1D6D5F50D300A28A290
          057CEBF1765D275CF8A173A669DE08F17BF8C6D6CA29BFB7BC317F6DA74F2405
          881B5A49D3CF453F29DC8E14B63838AFA2AB95F881F0DF49F88DA7DAC37ED716
          77B6530B9B0D52C24F2AEECA51FC713E0E33D0820AB0E0835DB83AD1A1579A5B
          7CFF0046AEBCAE72E229BAB0E58FF5F7DEDEA7C43F18BC71E22F0CEB5A96A1AC
          EA9F11747D434AB148FC2175AB5ADADBC51DD9575BB49A60A229BE4D804A1896
          058024900FA1F8BBE235B7C09D1FE0AF8A2D7496D42E752F05CDA40B4846D12B
          B4767242339010199BE67E7827BD6D7C42FDA1F50F85BE7683E21BFF00097C53
          862736B756B66B2C37E493B0ACF12472DBAB2FDE7DCC9C6709D33E75E2CF1668
          1E26F07F88EEE7F11F8634E9349D22D74DD1341D3AF6E71F648EFA1B99DB3771
          44D248A96E802C40E029EBB940FB2A719568D2F694BDCDB4D9A6ADD935ABBEBE
          6EE7CD4A4A9B9F254F7BCF74D3BF769ED6D3C913782FC51A9F88BC3DF172CB58
          D19742D57C3FF0BBFB02E6CFED4277125B0BE4666C28D9B8E485F9BE52AC1886
          15F57F81FC7BE1987C15E1F493C45A4A3AE9F6E195AFA2041F297823757CEBF1
          92E754F873F167E26F8A3C1EBA14D05FF84B4DD4354B3D6EC1AE21BDF32E26B6
          0A023A6015405B787CE4F151F833C0B7FE22B5D5E2D5F45F82BE1CD6B46BD161
          A969F75E0E0DE448EDFB860FF680192552A50E0672463208AE2C551A58AA6AAB
          7CB1767D746E31BAB6AF7B6BE68EAA1527427ECD2E67AAFC5FF5F23B6F8F3F0F
          748F88DE32D0BC69E1FF0019783FFB7B47B67B48F4DF1279377A7DC46E5B25C0
          6DCAC37120807A01C75AE53C39F0926D6BE22785FC4DE33F197C39D213C3977F
          6DB787C151A5ACB76E40F9669188F93E51C60E4330E335D77FC3377883FE80DF
          077FF0843FFC914BFF000CF7AFE9EAD71FF088FC1DD6CC6322C0784CD8997D84
          DBE5D87FE007D38EA33A789853A6A946B2D134B457B3E976BCDEE692A129CDD4
          952DDDDEBA5D75B1DA7ED057D6DA97C3FD02E6D2E22BAB693C51A1949A170E8C
          3FB460E411C1AEBFE206A1A2DFF8775AF0F5F78834FD22EB50B09AD81B9B8456
          8C491B207D858120673DB38AF9C754D0FE0878FB4709797F65F05FC51697D026
          A7A447A9A6993C125BCAAFE598D644475E374732AFF1075E6B7E3F0DFC3BF125
          E8D07E14F81BC11E37B98489B54F106AC23BDB4B20FBB6EF9B124934AC549F2D
          4F183B99720D727D5A118462F9938B6F54925B75BDBA69DFEEBF47B694A52968
          F9925BBBF5E96BFAF6317C2BF0EFC7BE0BF0E69DA0E8FF00B4AF876D74AD3E15
          B7B680E836326C8D7EE8DCD21271EE6BD4BE085A693F0B7C33A9586B1E3FF0EE
          BFA8DFEA736A535F59C76D60AED22A06DD1A3905B2A496EF903B5727FF000CDD
          E20FFA037C1DFF00C210FF00F24535FF00671D7A34677D23E0DAAA8C966F0290
          07FE4C56D5AAD1C445C67596BABB4126FE6A299952A7528B528D37A77937F9B3
          BEF8D9E3AF0DDD7C1AF1EC30F8874A9A69340BF448E3BD899998DBC800003724
          D784F8B35F16BF12BE1368AD6936DBDFF845EEBFB418AA5B43E4ADEFEEDDD88C
          3B87F917AB6D6039C038BF19348D53E12B2471F837E13F886E2187EDDA8C767E
          08082C2CC304F3A466B8EACC7089D5F6B60FCA6BA597C4777A7F8B3C71A77C59
          D2747D4FE1FC8F61E17BAD6748B592D6DB4F9523F3E17923691CC71E6EC20955
          BE4745E1720D7561F0F1A3493A6F993BBF3FB2B45A5DADD2EBB230AD5A556769
          AE56ADE9D5EAFF000BF4297C42D69748F867A97C4A6486E6F2E7E239993ED87C
          AC5B4323E9E6091C03843147229C03F2487BD4DF0A7C69AD68D7D2F85A2B5F00
          EAFADF83201A7D878AEF7C40CB6D0DBCCAB22DBA2F945DCAA8119652BF75411D
          72CD63C369F0BACA0F86FE33D17C4DF103C35AD6BDFDADE1ED5F46BA88493CA5
          77FD9676792308E086705187985988C1DC2BABD3FE1BD8EB1649A4F853F67CD1
          7C389F307D5BC6F696720B62C73B9638DA6926C72429741900640E46929D1549
          C65AA6DD9DD25CBB2FB49E8AEAD6EBAED6338C6A3A9CCB46B75677BF5E8D6BA3
          BDFF00CCEFBC01E0D5F1178A53C49E2AF1AD8F8DF5EB31BECF4FD30A269DA5E7
          8DF1C2198B49CB0F3A425B0481B7A57AFD705F087E0EE87F083439ADB4DB7B77
          D4EF9C4DA96A10DA476C6EA5C7511C6A16341C858D400A3D4924F7B5F278AA8A
          A557CAEF15B696FB92DBFABEA7D0E1E0E105CCACDEFADFF10A28A2B90E80A28A
          2800AF8DBFE09D3F77E27FFD8521FF00DAD5F64D79E7C23F817E1AF82BFDB63C
          3BF6CFF89BCEB7173F6B9849F32EEC6DC28C0F98D007A1D1451401E77F14BF67
          FF0002FC67BBB0B9F17E8CDAA4D628D1DBB2DDCD0EC56209188DD73C81D6B87F
          F8615F82BFF428C9FF00834BBFFE3B5EF945007C33F01FC13A37C39FDBD7C61E
          1DF0FDA1B1D1ECB496105B995E4D81A2B676F99C963F3313C9EF5F735792685F
          B3DD9687FB406B9F14D3589E5BCD52DBECCDA734204718D912643E727FD503D3
          BD7ADD303E34FDB0EE92CFF696F81534B2AC10C7A842CF23B05555177112493D
          062BD67E2E7C38F047C5CF1A782FC477BE36B4B09FC2F722E60860BA80ACC449
          1C98625B8198C0E3D6B4FE38FECBFE14F8FF00A96957BE23BCD5AD65D3627861
          5D3678E35218824B6F8DB9E3B62BCCFF00E1DBFF000C7FE82FE29FFC0D83FF00
          8C5023E95B1F16687A9DD25B59EB3A7DDDC3E76C305D23BB6064E00393C035AD
          5F3F7C2DFD89FC09F08FC75A6F8AF46D475E9F52B0F33CA8EF6E61788EF8DA33
          B82C4A4F0E7B8E715F40D21857C39FB11C5A2DC7C70F8A32789044DE3D5BE93E
          CC2FF3F690A6497ED3B437F16766EC7207B135F71D780FC70FD8DFC27F19BC40
          9E218EF6EBC31E20202DC5E69EAA56E5718CBA7197C606E0471C1CF18623CB3F
          E0A370F8721F0FF85E7B71145E38FED01F667B3082E8C214E7711F3E036CDBEF
          D2BEBFF0DB6A0DE1DD2CEAC231AA9B588DD8873B04DB06FDB9E71BB38AF04F83
          FF00B10F847E17F8A23F11DFEA57BE2BD62D983D9C97E02476EC30438404E5C1
          1C127033D33CD7D1B40051451486145145001451450014514500145145001451
          4500145145001451450014514500145145001451450014514500145145001451
          45001451450015E2BFB57FFC93DD3FFEC269FF00A2A5AF6AAE3BE2E784E4F1A7
          C3FD574E8177DD6CF3A05C81B9D0EE0B93EB823F1AE4C5C1D4A138477B1ECE4D
          88861731A156A6CA4AFF0091F0AD14E92368A464705594E0834DAFCE8FE9A0A2
          8A2800A7472346C1918AB039047514DA500B70064D007B87C33FDA5B50D0162D
          3FC4624D52C810AB77BB33C63272493F7FAF7E78EB5F49786FC5DA3F8BEC85D6
          917F0DEC58058467E64CF40CA795FC457C4BE11F867E23F1C48834AD36596063
          8372E3644BCE092C78E30781CF1D2BE85F85FF00B39A784EE62D4F56D52792FC
          2F10584AD1227A82E0866FC31F8D7D4E5D88C64AD171E68F77A7E3D4FC9389B2
          EC969F3548D4F6757F963ADFD63D3D6E97A9EA3E28F1AE89E0CB4FB46B1A8436
          6A412A8C72EF8EBB54727F2AF9ABE267ED25A9F89965B0D0164D274E6055A6CE
          27941F523EE8F607F1AEF7E267ECD9FF000935E4DA9E8DAACAB79212CF6FA848
          D22B7D243961F8E7EB5F3F78B3E1BF88BC13230D5B4C9ADE20DB45C01BA26E98
          C30E39C8A9CC7118C8DE3CBCB1EEBFCCBE19CBB259F2D5F68AA55ED2D2DE91EB
          EBAFC8E68B16393C9A4A0823823068AF983F580A28A2800A28A92DE092EA78E1
          891A492460AAAA32493C002811F5EFECC7FF0024C13FEBEE4FE4B5EB55CAFC2E
          F0A1F05F81349D2A4409731C5BE7C63FD6312CC33DF04E3E8057555FA36160E9
          D08425BA48FE63CDABC3138FAF5A9FC2E4EDE970A28A2BA8F2428A28A00F8C3F
          E0A69A95CC3E05F06D8A48CB6B3EA134D2478186748C053F8091FF003AF1AFF8
          278FC3FD33C5DF186F356D4634B83A0D9FDAADA091032F9CCC115CE7BA8248E3
          AE0F18AFA63FE0A01F0C6EFC77F0663D5F4E89E7BCF0EDC9BD92353D6D994ACA
          71DCAE11BE8AD5F04FECFBF19AF3E04FC4AB1F12DBC06F2D42B5BDF59E4299E0
          6C6E00E386042B03EAA01E09AAE84F53F64ABC87F6AFF02E8FE37F80FE2FFED5
          B559A5D2F4E9F52B39B68F3219A28CBA9524719DBB4FA824555F08FED87F09BC
          5DA4C77ABE2EB3D2A52ABE6D9EA99B7962623257E6186C74CA923DEBE73FDAC3
          F6DED0FC55E0FBDF077C3F9A5BE8B528CC37FAB3C4F0A88481BA38D580625B95
          624018C800EEC8451F1AF80F5EB9F0BF8DB40D62D369BAB0BF82E6357CED6649
          15803820E0E30707A1AFDBEAFC85FD947E13DC7C5AF8CFA1D97D94DC693A7CC9
          A86A4CC06C10C6C0ED6C820EE6DAB8EFB8FA123F5EA862414514521851451400
          578EFED7DFF26DBE3AFF00AF34FF00D1D1D7B1579AFED1FE11D5BC79F047C59A
          068569F6ED5AFAD952DEDFCC48F7B0911B1B9C851C03D48A00FCC6FD947FE4E2
          BC07FF006124FE46BF4BFF006A6FF9378F1F7FD82E4FE62BE31FD9F7F647F8AF
          E07F8D1E11D775AF0B7D8F4AB1BE59AE2E3EDF6AFE5A007276ACA58FE00D7D9D
          FB537FC9BC78FBFEC1727F3154247E5DFECEDFF25EBE1E7FD87EC7FF0047A57E
          CC57E33FECEDFF0025EBE1E7FD87EC7FF47A57ECC5260828A28A433F1F7F6AFF
          00F938AF1E7FD849FF0090AFD20FD907FE4DB7C0BFF5E8FF00FA3A4AFCDFFDAB
          FF00E4E2BC79FF006127FE42BE83F821FB79785FE16FC29F0EF856F7C39AB5E5
          D69B034524F03C41189919B23273D185508FBFE8AF8E3FE1E65E0DFF00A14F5B
          FF00BEE1FF00E2A8FF0087997837FE853D6FFEFB87FF008AA5619F63D15F1C8F
          F82987834F03C27ADFFDFC87FF008AAFAF74EBC5D4B4FB5BB452A97112CA15BA
          80C01C7EB480B3451450014514500145145007E69FFC149BFE4BB68FFF0062FC
          1FFA51715EE3FF0004D2FF009237E23FFB0F49FF00A4F057877FC149BFE4BB68
          FF00F62FC1FF00A51715EE3FF04D2FF9237E23FF00B0F49FFA4F055741753E80
          BAF80FF0DAFAE66B8B8F00F86A7B899CC924B26930333B1392C495E493DEA3FF
          00867DF861FF0044F3C2FF00F827B7FF00E22BBFA2A46701FF000CFBF0C3FE89
          E785FF00F04F6FFF00C4559D37E08FC3CD1AF63BCB0F02F872CEEA3E526834A8
          11D7E842F15DB514019B6BE1BD26CA749EDF4BB28264E5648ADD1597E840AD2A
          28A00FCD9FF82957FC96CD07FEC5F87FF4A2E2BDA3FE09A3FF00248FC4BFF61B
          6FFD111578BFFC14ABFE4B6683FF0062FC3FFA51715ED1FF0004D1FF009247E2
          5FFB0DB7FE888AABA0BA9F5F514515230AF16FDB2B5CBAF0FF00ECD7E36BAB36
          0933C10DB1623F8259E389FF001DAED5ED35C5FC66F00FFC2D0F85BE25F0B8F2
          84DA8D9BC7034E9B91661F346C47B3AA9CF6C66803F22BE0DF866CBC67F163C1
          FA16A4ACFA7EA1AADB5B5C2A36D2D1B4AA1803DB209AFDA4B5B58AC6D61B7B78
          D61821411C71A0C2AA818000F402BF10AD2E757F87DE2E867459B4DD6F47BC0E
          15C14786689F3823A82196BF4C3E0EFEDCFF000FFC79A0DB0F126A907853C429
          1FFA4DB5E6E5B7661C168E5C6DC1EBB588619C738CD53123E89D4B4DB4D674FB
          9B0BEB78AEECAE6368A6B799032488C305581E0822BF163E2BF84E1F01FC4CF1
          4787ADA5F3ADF4CD467B589FD551C81FA015FA3BF17FF6EAF87BE05D12F23F0E
          6A71F8AFC4263C5B5BD92B1B7562386925C6DC0EA429278C719CD7E68E9BA7EA
          FF0010BC5F0DA5B46DA86B7AC5E0555500196691FDB00649FA0A4819FAEBFB34
          6A171AA7C02F01DC5D4AD34CDA542A5DBA90A368FC8003F0AF4CAE67E19F8323
          F877F0FF00C3FE1A8A533AE97651DB194FF1B2AFCCDF89C9AE9A90C28A28A00F
          CAFF00DBEBFE4E535BFF00AF4B4FFD12B5F4E7FC135BFE487EBBFF006304DFFA
          4F6F5F317EDF7FF2729ADFFD7A5A7FE895AE8BF652FDAFB40FD9FF00E1F6A3E1
          FD5744D4752B8B9D4E4BE596D1A30A15A289369DC41CE633F9D57424FD2FA2BE
          38FF0087997837FE853D6FFEFB87FF008AA3FE1E65E0DFFA14F5BFFBEE1FFE2A
          958A3DAF56FD937E136B9AADEEA57DE0DB5B8BEBC99EE2799AE2705E4762CCDC
          498E49278AF4FD1746B2F0EE8F63A569D02DAE9F63025B5BC0A4911C68A15541
          249E00039AF917FE1E65E0DFFA14F5BFFBEE1FFE2ABE9DF85DF102D7E29F8074
          7F15595ACD676BA946D2A413905D00765E71C7F0D023AAA28A290CF97BF6C0FF
          0092A1F003FEC6A8FF00F475B57D435F2F7ED81FF2543E007FD8D51FFE8EB6AF
          A86980514514802B93F88DF11B4FF873A4C13DC4525FEA77D30B5D3349B5C1B8
          BFB86FBB1C60F4F5663C28049AD4F18789ADFC17E11D6FC41768F25AE93633DF
          4C91FDE648A367603DF0A6BCB3C1BA4DBF86B4FB8F8BBF12352B79B5FBAB4578
          994335BE916B260A5ADAAE32CEDB943301BE46381D81EDC3D18C97B49EAB6496
          F27DBFCFF0D4E6AD51C5F2437EFD977FF239BF187826FBE14E87AC7C499FC6E3
          C31E34D46649AFE1B5B4171A6DF498DB0D9ADAF0D2B6308B202256392480768D
          3B9F1078FF00C51E0FB01E38F83DE1FD492F20579A3BAD5E0FB3D9E402C6E527
          4CA0C80C563F34803A9239EABC2BE07BEF1AF8B6DFC7BE32B5782E2D811A0681
          390C34A8D873348012A6E5C753C88C61412724D6F8D5F01DBE2C6ABA3EAD16B7
          E4DCE93B8C3A56AB6DF6CD26663FC52DBEE4DCFE8C58E3AE0E2BD3588A4E7185
          66AEB7959E9DA2B95A6D2EF76BB68B5E0746A28CA5493B3E9A6BDDBBA6B5EDF7
          EBB7C7FF0017BE245BEB1AEF8AAD6FFC51A7E9FABDD693A5E91A543E1A9C6A5A
          35C5A899D8ADDDCB217DD13485CB8D9C01F2B77EFBE376B11FC5AF86DE0CF1C5
          85AAEA169AE58FD83C4B630BE0486CDD6F8C448C61F36D731AE00C89B7670003
          ED5A978DFE21FC29F0CB49A9F83FC0B65A3D901E66A16FAFC9A7DAE59BF86136
          AE5492718DC493F5C5703E0F3F19BE28F89A2F14CBA069BA659DB5C19F4D8B54
          47B1B232794D1FDA1EDF6B5CDC398D8A03218827CACA1B903DA8E215A3563151
          50D9F3AD744ADA2BF44F577563CC95177953726DCBA72BD35BDFF16B456677BA
          4F8D350F85B241E1C8A49BC43E1ED534B9AF3C1FAACEED3C92491C065FB0CC7E
          F39DA3746DF79941524B2E4DFF00841FB404BE32B5F0F5A78B3471E1BD635BB2
          8EF34EB88651369DA88650C521973F2CA39DD0BE1860E37004D7887C415D7BE0
          BFC29B9F0B6A3A8E8BAA78A2D357B7D7FC29A3E8314F31D2A286713CC648C82C
          2DA341260B6EE1CA8E8B8A7F0B7E2668B75AD78AFE16EB7ADD9F8C7C1D7D74B3
          699AC7872D195F4EB89C098B246AD2347124CE76CB92237500950405E5960215
          A8CAAA8F379ABDDA5F6974EAAEBAB52B33A238B953AB18376F276DDF47D7A3B3
          E89AB9F68DC681A5DDCCD34FA6DA4D2B72D24902B31FA922952DF4DF0ED95CCC
          915AE996881A79E45558A3500659D8F00600E49EC2BE54F82FE057F8BBF117E2
          4D9FC4C17BA8EB1E1996C74A49AD357B9B64982C4E3ED1B609114195551C8238
          24F4E9585E0DB8D37566F885E18D7EFB5083E19F8075DBEB9D56CCBCB7726A21
          AE185A5B313BA4786358999864EF2CA1B8524F9CF2ED650F68DF2F2B765A5A56
          B5B5D774968B57D0ECFAE68A7C89735EDAF6DEFA69B36F57B1EC927ED3035AF1
          9785B4CF0DE8135CF87B58BD920FF849753905ADBC9145099E696DE33FBC9502
          0C79A5563DC40C9E33E6DF1B3C55AF7C54F00DEF889A4BCD1BC17732C763E1CD
          16391A0B9D7A57719BB9F69056158C492468481F2798FF002802BCDB5CF8B72F
          C53D6B56F11BDF68DA6786AFAE2DFC2561A7C7219755D2F4B7292DDDCC714248
          292C218391F32A8C2B2EC39F67F1A783FC59F1035CBCBE3E0FD37C4FF0F97489
          B49D0ED343F112472A41346D0C9731ABA792F2B46DB572EA117201626BD6585A
          7829D3938A8B5BDDFCF76D2BEA93B5AD66D6E8F3DD79E2A138A936BC97F95DDB
          46FADEEAFD4E0BE24EBB73E1BF82FA44A2CE297C6BF10350B7F11EAF2DF87F22
          DB4F8A68E4517407CFE447198216439FBD272493B9FA1EA163E3AF0DF8EFC2FE
          36D3756F1278426F14C97D3F88BC050CB3E9F732B44923C2CAAF24C516564C6C
          0C3728E405357348F17E9BE20D52CB41F89FF07DBC55E21D3ED0C16F70DA6C23
          516B5424A8FB2CAC3CCDBB864DBBCABCB31D8383BB75E0EB3D5F649F0CFE12F8
          C3C11AB21DBFDA105EC7E1EB78DBA832C45DD6653DC88643850A7838AD9CA34E
          3C935677BF35D5B75669DEEAC924B4F919F2B9CB9A2EEAD6B59DFCD356D6EDDD
          FE62F82F5EF09E9B6779F0E756B6F116A5F0C6F5556C2FBC45A55E5AFF006331
          6554B69279A34F90B9531481B721F94E30AD5D0FC1CD3F53F833F14AEFC15E2A
          F186B7A8595EC27FE119FED49FCEB6BE8C6D2C0CAF961731850BE529542BF32A
          124E3D7BC29E1BD6AF7E1EC7A27C41B9D37C47A84F6C6DAFDED6D8C705C295DA
          C1949E4919C901473C28AF1BF1268B6BE07B24F87BF12679B51F8777D32AF877
          C5B34A56E349B80730C13CDD51D0FF00AA9C9E71B5ABC98D68621D4A4B5BEFD6
          FF00DE8E8B5EEAC9C979EA7A0E9CA8A8547D36E96FEEBD5E9D9EB67E47D25457
          937C31F1BEB7A36B91F817C6B711DF6A6613368BE238805875DB55192D81C2CE
          8305D0751F3AF078F59AF06B51951972BD7B3E8D77FEBD1EA7AD4EA2A91BAFF8
          60A28A2B0350A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A
          2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A
          2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A2800A28A
          2800A28A2800A28A2803C4BE2F7ECEF0F8BAF27D6742956D35599B7CD6F21C45
          31E3907F84F527B13E95E0FA9FC17F1AE9573E4C9E1EBD98F50F6D199948CE3A
          A640FA1E6BEE5A2BC7C465742BCB9D68DF63EDB2FE2DC7E0292A324A715B5EF7
          5E575FA9F08C5F097C6534891AF86B540CC4282D6AEA39F524600F735D1E9BFB
          37F8E2F99C4BA74764171CCF709CFD36935F65D15CF1C9A8AF8A4DFDC7A1538E
          31D256A74E2BEF7FA9F38685FB243FDFD635D41D479565116FA1DCD8FCB6FE35
          EA5E19F81DE0EF0B61A0D252F27EF35F1F389EBD8FCA3838E00E82BBDA2BD1A5
          81C3D1D630D7CF53E6B17C4199E3572D5ACEDD968BF0B5FE622A855014000740
          2968A2BBCF9E0A6491A4D1B2488AE8C305586411E8453E8A00F3EF147C08F077
          8A373C9A60B0B83D26B13E511FF01FBBFA57976BBFB244C18BE8FAEC6E320795
          7B115E31C9DCB9EFDB1F8D7D25457055C0E1AB6B286BE5A1F4584E20CCF06B96
          9D66D767AAFC6FF81F19EA5FB38F8E6C59045A6C77A1B39305C2617EBB88AE71
          FE13F8C637653E19D5095383B6D2423F020735F77D15E74B26A2FE1935F71F4B
          4F8E31D156A94E2FEF5FA9F0DE93F057C6BABDD0863F0FDE41D3325D46615009
          C672F8CFD0735EF5F087F67987C1B7906B1ADCA979AAC6774504473142703049
          FE261CFB0F7C035ED5457461F2BA1424A6F56BB9E6E63C598FC7D27455A117BD
          AF77F37FA0514515EC1F14145145001451450035D164464750CAC305586411E9
          5F0F7ED07FF04F9975AD6AEF5FF86F3DADAADC37992E83707CB45727E630BF40
          0F5D870073838C01F71D1401F8E9AA7ECBFF0016347BD7B59FC01AEC92A004B5
          ADA35C47C8CF0F1EE53F81E2BBBF869FB08FC4EF1D5D5BBEA9A72F8474B902B3
          5D6A8479A14939C420EFDDC7DD6DBDB915FAA1453B8AC701F057E0BF87BE06F8
          361D0B42872ED892F2FA41FBDBB97182EC7B0F451C01F893DFD1452185145140
          0514514005145140056178EBC1B61F10BC21AB786F5469934FD4A06B799ADD82
          C814FF007490403F81ADDA2803E72F08FEC1FF000DBC13E2AD23C41A7DC6BAD7
          DA5DDC579009AEE3642F1B065DC046323207715F46D14500145145007C2FF1A3
          F609F19FC4AF8A7E25F13D86BDA15B59EA776D7114570F3798AA40E1B11919FA
          135C57FC3B47C7BFF4337873FEFE5C7FF1AAFD1DA29DC563F38BFE1DA3E3DFFA
          19BC39FF007F2E3FF8D51FF0ED1F1EFF00D0CDE1CFFBF971FF00C6ABF4768A2E
          163F38C7FC1347C7CBC8F12F86CFFDB4B8FF00E355FA21A3D9BE9BA458DA4855
          9E082389997A12AA0123F2AB945218514514005145140051451401E31F197F64
          FF00057C74F145BEBFE239B558EFA0B45B241637091A796AEEE320A373991BBF
          A574FF0005FE08F87BE04F876F345F0DC97B259DD5D9BC90DF4AB23EF28A9C15
          55E3083B7AD7A051400514514005145140051451401E35F19BF652F05FC75F13
          5AEBBE239B558EF6DAD16C9058DC2469E5ABBB8C828DCE5DBBFA5747F05FE07F
          877E04787EF747F0DC97D25A5DDD7DAE437D2AC8C1F62AF055578C28AF42A280
          0A28A2800A28A2803E64FDA63F629D23E345F4FE23D02E63D03C56E9FBD2C9FE
          8D7AC318320032AD8E370CE7B83D6BE22F167EC85F16FC2379E4CDE0CBFD4A32
          C5527D297ED68D8039FDDE4A8E7F880CD7EBC514EE23F22FC1FF00B1EFC5BF19
          5D18A2F085E69512B6D7B8D5C7D9157827A3E198718CA83CD7DD9FB32FEC7FA2
          FC08C6B3A94F1EB9E2F923D86EC2FEE6D41CEE584119E41C173C91D000483F44
          5140051451486145145007C6BFB4B7EC53E2CF8D5F16750F15695AD68D656571
          04112C378F3090148C29CED8C8EA3D6BCB3FE1DA3E3DFF00A19BC39FF7F2E3FF
          008D57E8ED14EE2B1F9C5FF0ED1F1EFF00D0CDE1CFFBF971FF00C6A8FF008768
          F8F7FE866F0E7FDFCB8FFE355FA3B45170B1F9C5FF000ED1F1EFFD0CDE1CFF00
          BF971FFC6ABEE1F817E01BEF85BF09BC39E15D4AE2DEEAF74D81A3966B52C636
          26466F977007A30EA0577945030A28A2901F3AFED4BE10D73C4DF117E095D693
          A45EEA56DA6F8912E2F66B581A45B68C4B012F2103E55C2B7278E0D7D1545140
          051451400D923596364750E8C30CAC32083D4115E67A2FECF3E16D17C416DA80
          9B55BDB2B1B8FB5E99A1DE5F349A769B36080F043D17009DA18B04CFCA178AF4
          EA2B6A75AA534D4256B99CA9C2A34E4AF60A28A2B13439FF001B780741F889A4
          C7A778874F4D42D62985C43976478660ACAB223A90C8E031C30208CE4571FF00
          F0CFDA42BA431F89BC631E902368DF491E21B930499CE58BB319B3939E240381
          C75CFA8515D10C456A71E58C9A4632A34E6F9A51D4F9175AD16C7C3FE38F10F8
          647817C65A5F82639203713F87349BABABCF11CA06E66B9BE04B9846EDBB436E
          73B896032A7D2F4D8BC55A968A3C3FF0EFC176FF000BB4278F075AD56089268D
          4A801A0B28C9264C6DE6664C6DE55BA57B7D15DD5330734AF1BB5DDB6AFDEDD5
          FADFB6C72C306A2DDA5A7924B4ED7E8BD2C7CD9E05F08EB3FB3DF8FBC690E85E
          02D7FC53A1EAC961243A8DADE5AB493CC913FDA2598CF32317791CB138C673D0
          60545E01F84BE36D3575DF1CE8B6DFF08A78BEF75BD4AEE5D0F572925BEA9672
          C864861B8313B0491493B64524AE581054D7D314512CCAA4AEDC55DD937ABBD9
          5B5BBB7E1E80B05056577657B2D34BBBE9A5CF983C68BA7EA17A9AA6ABF0B7C6
          3E08F1EC7B9E0F10783AC56FD839C87632C1F2CA879056740581CED1C109F053
          C03E21F1368FAA5F59CBE23F84FAADB5F49106B5B21069FA9A31DDF681A6DD2B
          AC2E41C305C2EE2482C7A7D41453798CBD97B38C7F1BA5E5677D3C9DD75DC4B0
          6B9F9DBFD3F156D7CD58F12D73F673D5BC72B6F078C7E266B9AE5A5B4827B616
          B6163633C130208749E2843AF0082148CE6BDAA188410A460B30450A0BB16638
          1DC9E49F734FA2B82AE22A564A337A2D92492FB958EBA74614DB71DDF9B7F985
          417B636FA959CD69796F15D5ACC8639609903A48A460AB29E0823B1A9E8AE7D8
          D8F22F157ECC3E0FD72DF1A3BEA3E0DB95B95BD8A4F0FDDB4114770ACCCB2880
          E620DB9B258286206DCE322BD3B43B5BFB2D26DA0D4EF5752BE8D7649789088B
          CEC1E18A0240246338E339C0038ABF457454C455AB151A92BA5DFF00CF731851
          A74DB9415AE145145739B0514514005145140051451400514514005145140051
          4514005145140051451400514514005145140051451400514514005145140051
          4514005145140051451400514514005145140051451400514514005145140051
          4514005145140051451400514514005145140051451400514514005145140051
          4514005145140051451400514514005145140051451400514514005145140051
          4514005145140051451400514514005145140051451400514514005145140051
          4514005145140051451400514514005145140051451400514514005145140051
          4514005145140051451400514514005145140051451400514514005145140051
          4514005145140051451400514514005145140051451400514514005145140051
          4514005145140051451400514514005145140051451400514514005145140051
          4514005145140051451400514514005145140051451400514514005145140051
          4514005145140051451400514514005145140051451400514514005145140051
          451400514514005145140051451400514514005145140051451401FFD9}
        Stretch = True
      end
    end
    object QRBand1: TQRBand
      Left = 38
      Top = 592
      Width = 718
      Height = 50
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
        132.291666666666700000
        1899.708333333333000000)
      BandType = rbSummary
      object qrs_total: TQRShape
        Left = 6
        Top = 0
        Width = 452
        Height = 28
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          74.083333333333320000
          15.875000000000000000
          0.000000000000000000
          1195.916666666667000000)
        Shape = qrsRectangle
        VertAdjust = 0
      end
      object qrl_total: TQRLabel
        Left = 60
        Top = 7
        Width = 354
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          158.750000000000000000
          18.520833333333340000
          936.625000000000000000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #54633'                                           '#44228
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object qrs_Dtotal: TQRShape
        Left = 457
        Top = 0
        Width = 128
        Height = 28
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          74.083333333333320000
          1209.145833333333000000
          0.000000000000000000
          338.666666666666700000)
        Shape = qrsRectangle
        VertAdjust = 0
      end
      object qrs_Ctotal: TQRShape
        Left = 584
        Top = 0
        Width = 128
        Height = 28
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          74.083333333333320000
          1545.166666666667000000
          0.000000000000000000
          338.666666666666700000)
        Shape = qrsRectangle
        VertAdjust = 0
      end
      object QRl_DrSum: TQRLabel
        Left = 463
        Top = 7
        Width = 115
        Height = 16
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          42.333333333333340000
          1225.020833333333000000
          18.520833333333340000
          304.270833333333300000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #52264#48320#44552#50529
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRl_CrSum: TQRLabel
        Left = 590
        Top = 7
        Width = 117
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          1561.041666666667000000
          18.520833333333340000
          309.562500000000000000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = '0'
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRLabel6: TQRLabel
        Left = 687
        Top = 32
        Width = 22
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          1817.687500000000000000
          84.666666666666670000
          58.208333333333330000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #45149'.'
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
    end
    object ChildBand1: TQRChildBand
      Left = 38
      Top = 566
      Width = 718
      Height = 26
      Frame.Color = clBlack
      Frame.DrawTop = False
      Frame.DrawBottom = False
      Frame.DrawLeft = False
      Frame.DrawRight = False
      AfterPrint = ChildBand1AfterPrint
      AlignToBottom = False
      Color = clWhite
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        68.791666666666670000
        1899.708333333333000000)
      ParentBand = DBand1
      object QRS_SubTot: TQRShape
        Left = 6
        Top = 0
        Width = 452
        Height = 28
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          74.083333333333320000
          15.875000000000000000
          0.000000000000000000
          1195.916666666667000000)
        Shape = qrsRectangle
        VertAdjust = 0
      end
      object QRS_CTot: TQRShape
        Left = 584
        Top = 0
        Width = 128
        Height = 28
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          74.083333333333320000
          1545.166666666667000000
          0.000000000000000000
          338.666666666666700000)
        Shape = qrsRectangle
        VertAdjust = 0
      end
      object QRS_DTot: TQRShape
        Left = 457
        Top = 0
        Width = 128
        Height = 28
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          74.083333333333320000
          1209.145833333333000000
          0.000000000000000000
          338.666666666666700000)
        Shape = qrsRectangle
        VertAdjust = 0
      end
      object qrl_SubTot: TQRLabel
        Left = 60
        Top = 6
        Width = 354
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          158.750000000000000000
          15.875000000000000000
          936.625000000000000000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #49548'                                           '#44228
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRExpr3: TQRExpr
        Left = 463
        Top = 6
        Width = 115
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          1225.020833333333000000
          15.875000000000000000
          304.270833333333300000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        OnPrint = QRExpr3Print
        ResetAfterPrint = False
        Transparent = False
        WordWrap = True
        Mask = '#,##0'
        FontSize = 10
      end
      object QRExpr4: TQRExpr
        Left = 590
        Top = 6
        Width = 117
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
          309.562500000000000000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        OnPrint = QRExpr2Print
        ResetAfterPrint = False
        Transparent = False
        WordWrap = True
        Mask = '#,##0'
        FontSize = 10
      end
    end
    object ChildBand3: TQRChildBand
      Left = 38
      Top = 315
      Width = 718
      Height = 230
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
        608.541666666666700000
        1899.708333333333000000)
      ParentBand = PageHeaderBand1
      object QRLabel1: TQRLabel
        Left = 9
        Top = 37
        Width = 88
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          23.812500000000000000
          97.895833333333320000
          232.833333333333400000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = '2.'#51089#49457#48512#49436' :'
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRLabel5: TQRLabel
        Left = 9
        Top = 66
        Width = 88
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          23.812500000000000000
          174.625000000000000000
          232.833333333333400000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = '3.'#51201'    '#50836' :'
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRLabel7: TQRLabel
        Left = 9
        Top = 91
        Width = 88
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          23.812500000000000000
          240.770833333333300000
          232.833333333333400000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = '4.'#51204#46020#44552#50529' :'
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRLabel8: TQRLabel
        Left = 9
        Top = 173
        Width = 88
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          23.812500000000000000
          457.729166666666600000
          232.833333333333400000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = '5.'#51221#49328#48512#49436' :'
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
      object QRl_VendorNm: TQRLabel
        Left = 101
        Top = 172
        Width = 39
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          267.229166666666700000
          455.083333333333300000
          103.187500000000000000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #49345#54840':'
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
        Left = 514
        Top = 173
        Width = 36
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          1359.958333333333000000
          457.729166666666700000
          95.250000000000000000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #49457#47749':'
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRl_Dept: TQRLabel
        Left = 101
        Top = 38
        Width = 57
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          267.229166666666700000
          100.541666666666700000
          150.812500000000000000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = 'QRl_Dept'
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRl_Mony: TQRLabel
        Left = 192
        Top = 91
        Width = 57
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          508.000000000000000000
          240.770833333333300000
          150.812500000000000000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = 'QRl_Mony'
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRl_Title: TQRLabel
        Left = 101
        Top = 64
        Width = 64
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          267.229166666666700000
          169.333333333333300000
          169.333333333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = 'QRl_Title'
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRl_Name: TQRLabel
        Left = 552
        Top = 173
        Width = 125
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          1460.500000000000000000
          457.729166666666600000
          330.729166666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = 'QRl_Name'
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRLabel29: TQRLabel
        Left = 681
        Top = 173
        Width = 29
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          1801.812500000000000000
          457.729166666666700000
          76.729166666666670000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = '('#51064')'
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRShape1: TQRShape
        Left = 99
        Top = 50
        Width = 613
        Height = 4
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          10.583333333333330000
          261.937500000000000000
          132.291666666666700000
          1621.895833333333000000)
        Shape = qrsHorLine
        VertAdjust = 0
      end
      object QRShape2: TQRShape
        Left = 99
        Top = 76
        Width = 613
        Height = 4
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          10.583333333333330000
          261.937500000000000000
          201.083333333333300000
          1621.895833333333000000)
        Shape = qrsHorLine
        VertAdjust = 0
      end
      object QRShape3: TQRShape
        Left = 185
        Top = 103
        Width = 527
        Height = 4
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          10.583333333333330000
          489.479166666666600000
          272.520833333333300000
          1394.354166666667000000)
        Shape = qrsHorLine
        VertAdjust = 0
      end
      object QRShape4: TQRShape
        Left = 99
        Top = 186
        Width = 613
        Height = 4
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          10.583333333333330000
          261.937500000000000000
          492.124999999999900000
          1621.895833333333000000)
        Shape = qrsHorLine
        VertAdjust = 0
      end
      object QRLabel13: TQRLabel
        Left = 549
        Top = 13
        Width = 78
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          1452.562500000000000000
          34.395833333333330000
          206.375000000000000000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #51089#49457#45380#50900#51068':'
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRL_Dte: TQRLabel
        Left = 630
        Top = 13
        Width = 84
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          1666.875000000000000000
          34.395833333333330000
          222.250000000000000000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = 'QRl_Dte'
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRShape41: TQRShape
        Left = 457
        Top = 199
        Width = 128
        Height = 31
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          82.020833333333320000
          1209.145833333333000000
          526.520833333333300000
          338.666666666666700000)
        Shape = qrsRectangle
        VertAdjust = 0
      end
      object QRLabel24: TQRLabel
        Left = 477
        Top = 208
        Width = 93
        Height = 16
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          42.333333333333330000
          1262.062500000000000000
          550.333333333333300000
          246.062500000000000000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #52264#48320#44552#50529
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRShape45: TQRShape
        Left = 584
        Top = 199
        Width = 128
        Height = 31
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          82.020833333333320000
          1545.166666666667000000
          526.520833333333300000
          338.666666666666700000)
        Shape = qrsRectangle
        VertAdjust = 0
      end
      object QRLabel25: TQRLabel
        Left = 603
        Top = 208
        Width = 94
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          1595.437500000000000000
          550.333333333333300000
          248.708333333333300000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #45824#48320#44552#50529
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRShape44: TQRShape
        Left = 6
        Top = 199
        Width = 79
        Height = 31
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          82.020833333333320000
          15.875000000000000000
          526.520833333333300000
          209.020833333333300000)
        Shape = qrsRectangle
        VertAdjust = 0
      end
      object QRShape5: TQRShape
        Left = 210
        Top = 199
        Width = 247
        Height = 31
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          82.020833333333320000
          555.625000000000000000
          526.520833333333300000
          653.520833333333200000)
        Shape = qrsRectangle
        VertAdjust = 0
      end
      object QRLabel22: TQRLabel
        Left = 18
        Top = 208
        Width = 57
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          47.625000000000000000
          550.333333333333300000
          150.812500000000000000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #44228#51221#53076#46300
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRLgejng: TQRLabel
        Left = 230
        Top = 208
        Width = 204
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          608.541666666666700000
          550.333333333333300000
          539.750000000000000000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #54408'                         '#47749
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRLabel3: TQRLabel
        Left = 9
        Top = 12
        Width = 88
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          23.812500000000000000
          31.750000000000000000
          232.833333333333400000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = '1.'#49324' '#50629' '#51109' :'
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object qrl_Hospi: TQRLabel
        Left = 101
        Top = 13
        Width = 64
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          267.229166666666700000
          34.395833333333330000
          169.333333333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = 'qrl_Hospi'
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRShape8: TQRShape
        Left = 99
        Top = 25
        Width = 613
        Height = 4
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          10.583333333333330000
          261.937500000000000000
          66.145833333333320000
          1621.895833333333000000)
        Shape = qrsHorLine
        VertAdjust = 0
      end
      object QRShape9: TQRShape
        Left = 84
        Top = 199
        Width = 127
        Height = 31
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          82.020833333333320000
          222.250000000000000000
          526.520833333333300000
          336.020833333333300000)
        Shape = qrsRectangle
        VertAdjust = 0
      end
      object QRLabel9: TQRLabel
        Left = 126
        Top = 208
        Width = 43
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          333.375000000000000000
          550.333333333333300000
          113.770833333333300000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #44228#51221#47749
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRLabel14: TQRLabel
        Left = 549
        Top = 37
        Width = 78
        Height = 14
        Enabled = False
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          1452.562500000000000000
          97.895833333333330000
          206.375000000000000000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #51221#49328'  '#51068#51088':'
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRL_GAEYAK: TQRLabel
        Left = 630
        Top = 37
        Width = 84
        Height = 14
        Enabled = False
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          1666.875000000000000000
          97.895833333333320000
          222.250000000000000000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = 'QRL_GAEYAK'
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRLabel15: TQRLabel
        Left = 101
        Top = 91
        Width = 86
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          267.229166666666700000
          240.770833333333300000
          227.541666666666700000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #44552#54924' '#51204#46020#50529
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRLabel16: TQRLabel
        Left = 549
        Top = 62
        Width = 78
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          1452.562500000000000000
          164.041666666666700000
          206.375000000000000000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #49688#47161'  '#51068#51088':'
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRL_InDte: TQRLabel
        Left = 630
        Top = 63
        Width = 84
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          1666.875000000000000000
          166.687500000000000000
          222.250000000000000000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = 'QRL_InDte'
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRShape12: TQRShape
        Left = 186
        Top = 130
        Width = 229
        Height = 4
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          10.583333333333330000
          492.124999999999900000
          343.958333333333400000
          605.895833333333200000)
        Shape = qrsHorLine
        VertAdjust = 0
      end
      object QRShape13: TQRShape
        Left = 186
        Top = 157
        Width = 229
        Height = 4
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          10.583333333333330000
          492.124999999999900000
          415.395833333333400000
          605.895833333333200000)
        Shape = qrsHorLine
        VertAdjust = 0
      end
      object QRShape14: TQRShape
        Left = 511
        Top = 130
        Width = 201
        Height = 4
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          10.583333333333330000
          1352.020833333333000000
          343.958333333333400000
          531.812500000000000000)
        Shape = qrsHorLine
        VertAdjust = 0
      end
      object QRShape16: TQRShape
        Left = 511
        Top = 157
        Width = 201
        Height = 4
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          10.583333333333330000
          1352.020833333333000000
          415.395833333333400000
          531.812500000000000000)
        Shape = qrsHorLine
        VertAdjust = 0
      end
      object QRLabel18: TQRLabel
        Left = 101
        Top = 117
        Width = 86
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          267.229166666666700000
          309.562500000000000000
          227.541666666666700000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #44552#54924' '#51221#49328#50529
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRLabel19: TQRLabel
        Left = 101
        Top = 145
        Width = 86
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          267.229166666666700000
          383.645833333333400000
          227.541666666666700000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #51204#46020#44552#51221#49328#50529
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRLabel20: TQRLabel
        Left = 439
        Top = 117
        Width = 71
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          1161.520833333333000000
          309.562500000000000000
          187.854166666666700000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #44552#54924#48152#54872#50529
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRL_Kjung: TQRLabel
        Left = 192
        Top = 117
        Width = 220
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          508.000000000000000000
          309.562500000000000000
          582.083333333333400000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = 'QRL_Kjung'
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRL_Banhan: TQRLabel
        Left = 514
        Top = 117
        Width = 198
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          1359.958333333333000000
          309.562500000000000000
          523.875000000000000000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = 'QRL_Banhan'
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRL_Jjung: TQRLabel
        Left = 192
        Top = 144
        Width = 220
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          508.000000000000000000
          381.000000000000000000
          582.083333333333400000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = 'QRL_Jjung'
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRL_Chung: TQRLabel
        Left = 514
        Top = 144
        Width = 198
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          1359.958333333333000000
          381.000000000000000000
          523.875000000000000000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = 'QRL_chung'
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRLabel21: TQRLabel
        Left = 439
        Top = 145
        Width = 71
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          1161.520833333333000000
          383.645833333333300000
          187.854166666666700000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #44552#54924#52397#44396#50529
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
    end
  end
end
