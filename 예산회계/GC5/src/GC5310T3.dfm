object GC5310S3: TGC5310S3
  Left = 55
  Top = 82
  Width = 1036
  Height = 637
  Caption = 'GC5310S3 '#51032#47308#44592#44592' '#50696#49328#49888#52397#45236#50669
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
    Left = -9
    Top = 0
    Width = 1123
    Height = 794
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
    SnapToGrid = True
    Units = MM
    Zoom = 100
    PrevFormStyle = fsNormal
    PreviewInitialState = wsNormal
    object SBand1: TQRBand
      Left = 38
      Top = 257
      Width = 1047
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
        2770.187500000000000000)
      BandType = rbSummary
      object QRShape24: TQRShape
        Left = 0
        Top = 0
        Width = 309
        Height = 21
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          55.562500000000000000
          0.000000000000000000
          0.000000000000000000
          817.562500000000000000)
        Shape = qrsRightAndLeft
        VertAdjust = 0
      end
      object QRShape25: TQRShape
        Left = 309
        Top = 0
        Width = 72
        Height = 21
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          55.562500000000000000
          817.562500000000000000
          0.000000000000000000
          190.500000000000000000)
        Shape = qrsRightAndLeft
        VertAdjust = 0
      end
      object QRShape27: TQRShape
        Left = 381
        Top = 0
        Width = 36
        Height = 21
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          55.562500000000000000
          1008.062500000000000000
          0.000000000000000000
          95.250000000000000000)
        Shape = qrsRightAndLeft
        VertAdjust = 0
      end
      object QRShape28: TQRShape
        Left = 417
        Top = 0
        Width = 125
        Height = 21
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          55.562500000000000000
          1103.312500000000000000
          0.000000000000000000
          330.729166666666700000)
        Shape = qrsRightAndLeft
        VertAdjust = 0
      end
      object QRShape32: TQRShape
        Left = 542
        Top = 0
        Width = 504
        Height = 21
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          55.562500000000000000
          1434.041666666667000000
          0.000000000000000000
          1333.500000000000000000)
        Shape = qrsRightAndLeft
        VertAdjust = 0
      end
      object QRLabel14: TQRLabel
        Left = 208
        Top = 2
        Width = 69
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          550.333333333333400000
          5.291666666666667000
          182.562500000000000000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = ' '#52509' '#44228' '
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
      object QRExpr4: TQRExpr
        Left = 420
        Top = 3
        Width = 120
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          1111.250000000000000000
          7.937500000000000000
          317.500000000000000000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = False
        Transparent = False
        WordWrap = True
        Expression = 'Sum(CaALLO_MONY) '
        Mask = '#,##0'
        FontSize = 9
      end
      object QRExpr3: TQRExpr
        Left = 386
        Top = 2
        Width = 28
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          1021.291666666667000000
          5.291666666666667000
          74.083333333333330000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = False
        Transparent = False
        WordWrap = True
        Expression = 'Sum(QTY)'
        FontSize = 9
      end
    end
    object DBand1: TQRBand
      Left = 38
      Top = 184
      Width = 1047
      Height = 31
      Frame.Color = clBlack
      Frame.DrawTop = False
      Frame.DrawBottom = True
      Frame.DrawLeft = False
      Frame.DrawRight = False
      AlignToBottom = False
      BeforePrint = DBand1BeforePrint
      Color = clWhite
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        82.020833333333330000
        2770.187500000000000000)
      BandType = rbDetail
      object qrsp_Gita2: TQRShape
        Left = 309
        Top = 0
        Width = 72
        Height = 30
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          79.375000000000000000
          817.562500000000000000
          0.000000000000000000
          190.500000000000000000)
        Shape = qrsRightAndLeft
        VertAdjust = 0
      end
      object qrsp_PL3: TQRShape
        Left = 309
        Top = 0
        Width = 36
        Height = 31
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          82.020833333333330000
          817.562500000000000000
          0.000000000000000000
          95.250000000000000000)
        Shape = qrsRightAndLeft
        VertAdjust = 0
      end
      object QRShape14: TQRShape
        Left = 141
        Top = 0
        Width = 168
        Height = 31
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          82.020833333333330000
          373.062500000000000000
          0.000000000000000000
          444.500000000000000000)
        Shape = qrsRightAndLeft
        VertAdjust = 0
      end
      object QRShape16: TQRShape
        Left = 381
        Top = 0
        Width = 36
        Height = 31
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          82.020833333333330000
          1008.062500000000000000
          0.000000000000000000
          95.250000000000000000)
        Shape = qrsRightAndLeft
        VertAdjust = 0
      end
      object QRShape17: TQRShape
        Left = 417
        Top = 0
        Width = 125
        Height = 31
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          82.020833333333330000
          1103.312500000000000000
          0.000000000000000000
          330.729166666666700000)
        Shape = qrsRightAndLeft
        VertAdjust = 0
      end
      object QRShape21: TQRShape
        Left = 542
        Top = 0
        Width = 504
        Height = 31
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          82.020833333333330000
          1434.041666666667000000
          0.000000000000000000
          1333.500000000000000000)
        Shape = qrsRightAndLeft
        VertAdjust = 0
      end
      object qrsp_Cost: TQRShape
        Left = 0
        Top = 0
        Width = 141
        Height = 31
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          82.020833333333330000
          0.000000000000000000
          0.000000000000000000
          373.062500000000000000)
        Shape = qrsRightAndLeft
        VertAdjust = 0
      end
      object qred_CostUnt: TQRDBText
        Left = 4
        Top = 2
        Width = 49
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          10.583333333333330000
          5.291666666666667000
          129.645833333333300000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'COST_UNT'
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
      object qrdb_Equip_nm: TQRDBText
        Left = 146
        Top = 3
        Width = 156
        Height = 24
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          63.500000000000000000
          386.291666666666700000
          7.937500000000000000
          412.750000000000000000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'MED_EQUIP_NM'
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
        Left = 420
        Top = 2
        Width = 119
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          1111.250000000000000000
          5.291666666666667000
          314.854166666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'REQ_MONY'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        OnPrint = QRDBText4Print
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 9
      end
      object QRDBText5: TQRDBText
        Left = 386
        Top = 2
        Width = 28
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          1021.291666666667000000
          5.291666666666667000
          74.083333333333330000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'QTY'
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
      object qrlbl_Reason: TQRLabel
        Left = 547
        Top = 2
        Width = 491
        Height = 24
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          63.500000000000000000
          1447.270833333333000000
          5.291666666666667000
          1299.104166666667000000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = 'qrlbl_Reason'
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
      object qred_PL1: TQRDBText
        Left = 315
        Top = 3
        Width = 19
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          833.437500000000000000
          7.937500000000000000
          50.270833333333330000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataField = 'PRIOR_SEQ'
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
      object qrsp_PL4: TQRShape
        Left = 345
        Top = 0
        Width = 36
        Height = 31
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          82.020833333333330000
          912.812500000000000000
          0.000000000000000000
          95.250000000000000000)
        Shape = qrsRightAndLeft
        VertAdjust = 0
      end
      object qred_PL2: TQRDBText
        Left = 351
        Top = 2
        Width = 19
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          928.687500000000000000
          5.291666666666667000
          50.270833333333330000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'RNK'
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
      object qred_LuCostUnt: TQRDBText
        Left = 5
        Top = 16
        Width = 61
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          13.229166666666670000
          42.333333333333340000
          161.395833333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'LuCOST_UNT'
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
      object qred_Gita: TQRDBText
        Left = 334
        Top = 3
        Width = 19
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          883.708333333333300000
          7.937500000000000000
          50.270833333333330000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataField = 'PRIOR_SEQ'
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
    object CHBand1: TQRBand
      Left = 38
      Top = 111
      Width = 1047
      Height = 40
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
        105.833333333333300000
        2770.187500000000000000)
      BandType = rbColumnHeader
      object qrsp_Gita: TQRShape
        Left = 309
        Top = 0
        Width = 73
        Height = 40
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          105.833333333333300000
          817.562500000000000000
          0.000000000000000000
          193.145833333333300000)
        Shape = qrsRectangle
        VertAdjust = 0
      end
      object qrsp_PL2: TQRShape
        Left = 345
        Top = 0
        Width = 36
        Height = 40
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          105.833333333333300000
          912.812500000000100000
          0.000000000000000000
          95.250000000000000000)
        Shape = qrsRectangle
        VertAdjust = 0
      end
      object QRShape2: TQRShape
        Left = 140
        Top = 0
        Width = 170
        Height = 40
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          105.833333333333300000
          370.416666666666700000
          0.000000000000000000
          449.791666666666700000)
        Shape = qrsRectangle
        VertAdjust = 0
      end
      object qrsp_PL1: TQRShape
        Left = 309
        Top = 0
        Width = 37
        Height = 40
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          105.833333333333300000
          817.562500000000000000
          0.000000000000000000
          97.895833333333340000)
        Shape = qrsRectangle
        VertAdjust = 0
      end
      object QRShape1: TQRShape
        Left = -1
        Top = 0
        Width = 142
        Height = 40
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          105.833333333333300000
          -2.645833333333333000
          0.000000000000000000
          375.708333333333400000)
        Shape = qrsRectangle
        VertAdjust = 0
      end
      object QRShape5: TQRShape
        Left = 380
        Top = 0
        Width = 163
        Height = 20
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          52.916666666666660000
          1005.416666666667000000
          0.000000000000000000
          431.270833333333400000)
        Shape = qrsRectangle
        VertAdjust = 0
      end
      object QRShape6: TQRShape
        Left = 380
        Top = 19
        Width = 37
        Height = 21
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          55.562500000000000000
          1005.416666666667000000
          50.270833333333330000
          97.895833333333340000)
        Shape = qrsRectangle
        VertAdjust = 0
      end
      object QRShape7: TQRShape
        Left = 416
        Top = 19
        Width = 127
        Height = 21
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          55.562500000000000000
          1100.666666666667000000
          50.270833333333330000
          336.020833333333400000)
        Shape = qrsRectangle
        VertAdjust = 0
      end
      object QRShape12: TQRShape
        Left = 542
        Top = 0
        Width = 505
        Height = 40
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          105.833333333333300000
          1434.041666666667000000
          0.000000000000000000
          1336.145833333333000000)
        Shape = qrsRectangle
        VertAdjust = 0
      end
      object QRLabel2: TQRLabel
        Left = 44
        Top = 13
        Width = 50
        Height = 16
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          42.333333333333340000
          116.416666666666700000
          34.395833333333330000
          132.291666666666700000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #48512#49436#47749
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRLabel3: TQRLabel
        Left = 198
        Top = 12
        Width = 53
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          523.875000000000000000
          31.750000000000000000
          140.229166666666700000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #51109#48708#47749
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRLabel6: TQRLabel
        Left = 445
        Top = 2
        Width = 57
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          1177.395833333333000000
          5.291666666666667000
          150.812500000000000000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #49888#52397#54788#54889
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRLabel7: TQRLabel
        Left = 385
        Top = 22
        Width = 29
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          1018.645833333333000000
          58.208333333333330000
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
      object QRLabel8: TQRLabel
        Left = 488
        Top = 22
        Width = 43
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          1291.166666666667000000
          58.208333333333330000
          113.770833333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #49888#52397#50529
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRLabel13: TQRLabel
        Left = 739
        Top = 12
        Width = 113
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          1955.270833333333000000
          31.750000000000000000
          298.979166666666700000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #49888#52397#49324#50976' '#48143' '#48708#44256
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object qrlbl_PL1: TQRLabel
        Left = 313
        Top = 7
        Width = 30
        Height = 28
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          74.083333333333330000
          828.145833333333300000
          18.520833333333330000
          79.375000000000000000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #49888#52397' '#46321#44553
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object qrlbl_PL2: TQRLabel
        Left = 348
        Top = 7
        Width = 30
        Height = 28
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          74.083333333333330000
          920.750000000000000000
          18.520833333333330000
          79.375000000000000000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #51032#44277' '#46321#44553
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object qrlbl_Gita: TQRLabel
        Left = 329
        Top = 7
        Width = 30
        Height = 28
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          74.083333333333330000
          870.479166666666700000
          18.520833333333330000
          79.375000000000000000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #49888#52397' '#46321#44553
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
    end
    object QRGH1: TQRGroup
      Left = 38
      Top = 151
      Width = 1047
      Height = 14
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
        37.041666666666670000
        2770.187500000000000000)
      Expression = 'HOSPI'
      FooterBand = QRGF1
      Master = QuickRep1
      ReprintOnNewPage = False
    end
    object QRGF1: TQRBand
      Left = 38
      Top = 236
      Width = 1047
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
        2770.187500000000000000)
      BandType = rbGroupFooter
      object QRShape4: TQRShape
        Left = 0
        Top = 0
        Width = 309
        Height = 21
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          55.562500000000000000
          0.000000000000000000
          0.000000000000000000
          817.562500000000000000)
        Shape = qrsRightAndLeft
        VertAdjust = 0
      end
      object QRShape8: TQRShape
        Left = 309
        Top = 0
        Width = 72
        Height = 21
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          55.562500000000000000
          817.562500000000000000
          0.000000000000000000
          190.500000000000000000)
        Shape = qrsRightAndLeft
        VertAdjust = 0
      end
      object QRShape9: TQRShape
        Left = 381
        Top = 0
        Width = 36
        Height = 21
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          55.562500000000000000
          1008.062500000000000000
          0.000000000000000000
          95.250000000000000000)
        Shape = qrsRightAndLeft
        VertAdjust = 0
      end
      object QRShape10: TQRShape
        Left = 417
        Top = 0
        Width = 125
        Height = 21
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          55.562500000000000000
          1103.312500000000000000
          0.000000000000000000
          330.729166666666700000)
        Shape = qrsRightAndLeft
        VertAdjust = 0
      end
      object QRShape11: TQRShape
        Left = 542
        Top = 0
        Width = 504
        Height = 21
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          55.562500000000000000
          1434.041666666667000000
          0.000000000000000000
          1333.500000000000000000)
        Shape = qrsRightAndLeft
        VertAdjust = 0
      end
      object QRLabel9: TQRLabel
        Left = 208
        Top = 2
        Width = 69
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          550.333333333333300000
          5.291666666666667000
          182.562500000000000000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = ' '#49548' '#44228' '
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
      object QRExpr2: TQRExpr
        Left = 420
        Top = 4
        Width = 120
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          1111.250000000000000000
          10.583333333333330000
          317.500000000000000000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = True
        Transparent = False
        WordWrap = True
        Expression = 'Sum(CaALLO_MONY) '
        Mask = '#,##0'
        FontSize = 9
      end
      object QRExpr1: TQRExpr
        Left = 386
        Top = 2
        Width = 28
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          1021.291666666667000000
          5.291666666666667000
          74.083333333333330000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = True
        Transparent = False
        WordWrap = True
        Expression = 'Sum(QTY)'
        FontSize = 9
      end
      object QRDBText8: TQRDBText
        Left = 50
        Top = 0
        Width = 150
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          132.291666666666700000
          0.000000000000000000
          396.875000000000000000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'HOSPI_NM'
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
    end
    object PageFooterBand1: TQRBand
      Left = 38
      Top = 278
      Width = 1047
      Height = 18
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
        47.625000000000000000
        2770.187500000000000000)
      BandType = rbPageFooter
      object QRLabel10: TQRLabel
        Left = 0
        Top = 1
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
          2.645833333333333000
          187.854166666666700000)
        Alignment = taLeftJustify
        AlignToBand = True
        AutoSize = True
        AutoStretch = False
        Caption = '<GC5310S3>'
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRSysData1: TQRSysData
        Left = 899
        Top = 3
        Width = 148
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          2378.604166666667000000
          7.937500000000000000
          391.583333333333300000)
        Alignment = taRightJustify
        AlignToBand = True
        AutoSize = True
        Color = clWhite
        Data = qrsDateTime
        Text = #52636#47141#51068#49884': '
        Transparent = False
        FontSize = 10
      end
    end
    object QRGH2: TQRGroup
      Left = 38
      Top = 165
      Width = 1047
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
        2770.187500000000000000)
      Expression = 'COST_UNT'
      FooterBand = QRGF2
      Master = QuickRep1
      ReprintOnNewPage = False
    end
    object QRGF2: TQRBand
      Left = 38
      Top = 215
      Width = 1047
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
        2770.187500000000000000)
      BandType = rbGroupFooter
      object QRShape23: TQRShape
        Left = 381
        Top = 0
        Width = 36
        Height = 21
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          55.562500000000000000
          1008.062500000000000000
          0.000000000000000000
          95.250000000000000000)
        Shape = qrsRightAndLeft
        VertAdjust = 0
      end
      object QRShape26: TQRShape
        Left = 417
        Top = 0
        Width = 125
        Height = 21
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          55.562500000000000000
          1103.312500000000000000
          0.000000000000000000
          330.729166666666700000)
        Shape = qrsRightAndLeft
        VertAdjust = 0
      end
      object QRShape18: TQRShape
        Left = 0
        Top = 0
        Width = 309
        Height = 21
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          55.562500000000000000
          0.000000000000000000
          0.000000000000000000
          817.562500000000000000)
        Shape = qrsRightAndLeft
        VertAdjust = 0
      end
      object QRLabel12: TQRLabel
        Left = 208
        Top = 2
        Width = 69
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          550.333333333333300000
          5.291666666666667000
          182.562500000000000000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = ' '#49548' '#44228' '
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
      object QRShape20: TQRShape
        Left = 309
        Top = 0
        Width = 72
        Height = 21
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          55.562500000000000000
          817.562500000000000000
          0.000000000000000000
          190.500000000000000000)
        Shape = qrsRightAndLeft
        VertAdjust = 0
      end
      object QRExpr5: TQRExpr
        Left = 386
        Top = 5
        Width = 28
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          1021.291666666667000000
          13.229166666666670000
          74.083333333333330000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = True
        Transparent = False
        WordWrap = True
        Expression = 'Sum(QTY)'
        FontSize = 9
      end
      object QRExpr6: TQRExpr
        Left = 420
        Top = 5
        Width = 120
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          1111.250000000000000000
          13.229166666666670000
          317.500000000000000000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = True
        Transparent = False
        WordWrap = True
        Expression = 'Sum(CaALLO_MONY) '
        Mask = '#,##0'
        FontSize = 9
      end
      object QRShape29: TQRShape
        Left = 542
        Top = 0
        Width = 504
        Height = 21
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          55.562500000000000000
          1434.041666666667000000
          0.000000000000000000
          1333.500000000000000000)
        Shape = qrsRightAndLeft
        VertAdjust = 0
      end
      object QRDBText3: TQRDBText
        Left = 50
        Top = 3
        Width = 150
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          132.291666666666700000
          7.937500000000000000
          396.875000000000000000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'LuCOST_UNT'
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
    object PageHeaderBand1: TQRBand
      Left = 38
      Top = 38
      Width = 1047
      Height = 34
      Frame.Color = clBlack
      Frame.DrawTop = False
      Frame.DrawBottom = False
      Frame.DrawLeft = False
      Frame.DrawRight = False
      AlignToBottom = False
      BeforePrint = PageHeaderBand1BeforePrint
      Color = clWhite
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        89.958333333333330000
        2770.187500000000000000)
      BandType = rbPageHeader
      object qrlbl_title: TQRLabel
        Left = 393
        Top = 3
        Width = 261
        Height = 22
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = True
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          58.208333333333340000
          1039.812500000000000000
          7.937500000000000000
          690.562500000000000000)
        Alignment = taCenter
        AlignToBand = True
        AutoSize = False
        AutoStretch = False
        Caption = #51032#47308#44592#44592' '#50864#49440#44160#53664#45824#49345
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
    object ChildBand1: TQRChildBand
      Left = 38
      Top = 72
      Width = 1047
      Height = 39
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
        103.187500000000000000
        2770.187500000000000000)
      ParentBand = PageHeaderBand1
      object qrlbl_YR: TQRLabel
        Left = 66
        Top = 23
        Width = 29
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          174.625000000000000000
          60.854166666666680000
          76.729166666666670000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = '1999'
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRLabel16: TQRLabel
        Left = 0
        Top = 23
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
          60.854166666666680000
          169.333333333333300000)
        Alignment = taLeftJustify
        AlignToBand = True
        AutoSize = True
        AutoStretch = False
        Caption = #51312#54924#45380#46020':'
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object qrlbl_ExcRat: TQRLabel
        Left = 962
        Top = 23
        Width = 85
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          2545.291666666667000000
          60.854166666666680000
          224.895833333333300000)
        Alignment = taRightJustify
        AlignToBand = True
        AutoSize = True
        AutoStretch = False
        Caption = 'qrlbl_ExcRat'
        Color = clWhite
        OnPrint = qrlbl_ExcRatPrint
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRSysData3: TQRSysData
        Left = 934
        Top = 9
        Width = 113
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          2471.208333333333000000
          23.812500000000000000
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
    end
  end
  object CDSet2: TADOQuery
    Connection = GC7DMS.ADOConnection1
    DataSource = GC7DMS.DS02
    Parameters = <>
    Left = 606
    Top = 80
  end
  object CDSet1: TADOQuery
    Connection = GC7DMS.ADOConnection1
    Parameters = <>
    Left = 520
    Top = 80
    object CDSet1HOSPI: TStringField
      FieldName = 'HOSPI'
      Size = 1
    end
    object CDSet1COST_UNT: TStringField
      FieldName = 'COST_UNT'
      Size = 5
    end
    object CDSet1SEQNO: TIntegerField
      FieldName = 'SEQNO'
    end
    object CDSet1PRIOR_SEQ: TIntegerField
      FieldName = 'PRIOR_SEQ'
    end
    object CDSet1RQDTE: TStringField
      FieldName = 'RQDTE'
      Size = 8
    end
    object CDSet1VALID: TStringField
      FieldName = 'VALID'
      Size = 1
    end
    object CDSet1REGDTE: TStringField
      FieldName = 'REGDTE'
      Size = 10
    end
    object CDSet1REG_USR: TStringField
      FieldName = 'REG_USR'
      Size = 5
    end
    object CDSet1BUD_IN_YN: TStringField
      FieldName = 'BUD_IN_YN'
      Size = 1
    end
    object CDSet1CHK_YN: TStringField
      FieldName = 'CHK_YN'
      Size = 1
    end
    object CDSet1EQUIP_FRCT_CD: TStringField
      FieldName = 'EQUIP_FRCT_CD'
      Size = 6
    end
    object CDSet1MED_EQUIP_NM: TStringField
      FieldName = 'MED_EQUIP_NM'
      Size = 100
    end
    object CDSet1QTY: TBCDField
      FieldName = 'QTY'
      Precision = 10
      Size = 0
    end
    object CDSet1ALLO_MONY: TBCDField
      FieldName = 'ALLO_MONY'
      Precision = 16
      Size = 2
    end
    object CDSet1CUR_CD: TStringField
      FieldName = 'CUR_CD'
      Size = 2
    end
    object CDSet1REQ_MONY: TBCDField
      FieldName = 'REQ_MONY'
      Precision = 27
      Size = 13
    end
    object CDSet1REQ_CD: TStringField
      FieldName = 'REQ_CD'
      Size = 2
    end
    object CDSet1FUNDS_KND_CD: TStringField
      FieldName = 'FUNDS_KND_CD'
      Size = 2
    end
    object CDSet1CONT_CD: TStringField
      FieldName = 'CONT_CD'
      Size = 2
    end
    object CDSet1PURPOSE: TStringField
      FieldName = 'PURPOSE'
      Size = 10
    end
    object CDSet1BUD_AGRE_NO: TStringField
      FieldName = 'BUD_AGRE_NO'
      Size = 12
    end
    object CDSet1CONT_NO: TStringField
      FieldName = 'CONT_NO'
      Size = 19
    end
    object CDSet1FXASSET_MGTNO: TStringField
      FieldName = 'FXASSET_MGTNO'
      Size = 8
    end
    object CDSet1CONT_KND_CD: TIntegerField
      FieldName = 'CONT_KND_CD'
    end
    object CDSet1RNK: TStringField
      FieldName = 'RNK'
      Size = 1
    end
    object CDSet1COMMENTS: TStringField
      FieldName = 'COMMENTS'
      Size = 200
    end
    object CDSet1REASON: TStringField
      FieldName = 'REASON'
      Size = 800
    end
    object CDSet1SINGLE_YN: TStringField
      FieldName = 'SINGLE_YN'
      Size = 1
    end
    object CDSet1RPLC_FXASSET_NO: TStringField
      FieldName = 'RPLC_FXASSET_NO'
      Size = 50
    end
    object CDSet1COST_NM: TStringField
      FieldName = 'COST_NM'
    end
    object CDSet1HOSPI_NM: TStringField
      FieldName = 'HOSPI_NM'
      Size = 100
    end
    object CDSet1BUY_REQ_NO: TStringField
      FieldName = 'BUY_REQ_NO'
      Size = 15
    end
    object CDSet1LuCOST_UNT: TStringField
      DisplayLabel = #48512#49436#47749
      FieldKind = fkLookup
      FieldName = 'LuCOST_UNT'
      LookupDataSet = GC7DMS.CDSetCU
      LookupKeyFields = 'DEPT_CD'
      LookupResultField = 'DEPT_NM'
      KeyFields = 'COST_UNT'
      LookupCache = True
      Lookup = True
    end
    object CDSet1LuREQ_CD: TStringField
      DisplayLabel = #46020#51077#44396#48516
      DisplayWidth = 8
      FieldKind = fkLookup
      FieldName = 'LuREQ_CD'
      LookupDataSet = GC7DMS.CDSet21
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'REQ_CD'
      LookupCache = True
      Lookup = True
    end
    object CDSet1LuCUR_EXCRAT: TStringField
      DisplayLabel = #54872#50984
      FieldKind = fkLookup
      FieldName = 'LuCUR_EXCRAT'
      LookupDataSet = GC7DMS.CDSet12
      LookupKeyFields = 'CCD'
      LookupResultField = 'ETC'
      KeyFields = 'CUR_CD'
      LookupCache = True
      Lookup = True
    end
    object CDSet1LuFUNDS_KND_CD: TStringField
      DisplayLabel = #54924#44228#51088#44552#51333#47448
      DisplayWidth = 8
      FieldKind = fkLookup
      FieldName = 'LuFUNDS_KND_CD'
      LookupDataSet = GC7DMS.CDSet07
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'FUNDS_KND_CD'
      LookupCache = True
      Visible = False
      Lookup = True
    end
    object CDSet1LuCONT_CD: TStringField
      DisplayLabel = #51088#44552#51333#47448
      DisplayWidth = 8
      FieldKind = fkLookup
      FieldName = 'LuCONT_CD'
      LookupDataSet = GC7DMS.CDSet01
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'CONT_CD'
      LookupCache = True
      Lookup = True
    end
    object CDSet1LuCUR_CD: TStringField
      DisplayLabel = #54868#54224
      DisplayWidth = 4
      FieldKind = fkLookup
      FieldName = 'LuCUR_CD'
      LookupDataSet = GC7DMS.CDSet02
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'CUR_CD'
      LookupCache = True
      Lookup = True
    end
  end
end
