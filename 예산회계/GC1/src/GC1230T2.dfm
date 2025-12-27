object GC1230S2: TGC1230S2
  Left = 193
  Top = 3
  Width = 959
  Height = 777
  VertScrollBar.Position = 401
  Caption = 'GC1230S2 '#51648#52404#49345#44552#50689#49688#51613#52636#47141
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
    Left = 29
    Top = -380
    Width = 794
    Height = 1123
    Frame.Color = clBlack
    Frame.DrawTop = False
    Frame.DrawBottom = False
    Frame.DrawLeft = False
    Frame.DrawRight = False
    DataSet = CDSet1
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
    Page.Orientation = poPortrait
    Page.PaperSize = A4
    Page.Values = (
      400.000000000000000000
      2970.000000000000000000
      400.000000000000000000
      2100.000000000000000000
      200.000000000000000000
      200.000000000000000000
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
    object PageHeaderBand1: TQRBand
      Left = 76
      Top = 151
      Width = 643
      Height = 228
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
        603.250000000000000000
        1701.270833333333000000)
      BandType = rbPageHeader
      object QRLabel6: TQRLabel
        Left = 226
        Top = 8
        Width = 190
        Height = 30
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          79.375000000000000000
          597.958333333333400000
          21.166666666666670000
          502.708333333333400000)
        Alignment = taCenter
        AlignToBand = True
        AutoSize = True
        AutoStretch = False
        Caption = #50689'   '#49688'   '#51613
        Color = clWhite
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -29
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 22
      end
      object QRLabel2: TQRLabel
        Left = 21
        Top = 178
        Width = 260
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          55.562500000000000000
          470.958333333333400000
          687.916666666666800000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #50948#51032' '#44552#50529#51012' '#51648#52404#49345#44552#51004#47196' '#51221#55176' '#50689#49688#54632'.'
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRLabel3: TQRLabel
        Left = 8
        Top = 212
        Width = 49
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          21.166666666666670000
          560.916666666666700000
          129.645833333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #49328#52636#45236#50669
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
        Left = 9
        Top = 154
        Width = 616
        Height = 1
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          2.645833333333333000
          23.812500000000000000
          407.458333333333300000
          1629.833333333333000000)
        Shape = qrsHorLine
        VertAdjust = 0
      end
      object qrl_Mony: TQRLabel
        Left = 13
        Top = 137
        Width = 65
        Height = 16
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          42.333333333333340000
          34.395833333333340000
          362.479166666666700000
          171.979166666666700000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = '1000,000'
        Color = clWhite
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -15
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 11
      end
    end
    object QRBand3: TQRBand
      Left = 76
      Top = 641
      Width = 643
      Height = 264
      Frame.Color = clBlack
      Frame.DrawTop = False
      Frame.DrawBottom = False
      Frame.DrawLeft = False
      Frame.DrawRight = False
      AfterPrint = QRBand3AfterPrint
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
        698.500000000000000000
        1701.270833333333000000)
      BandType = rbPageFooter
      object QRLabel14: TQRLabel
        Left = 156
        Top = 228
        Width = 331
        Height = 30
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          79.375000000000000000
          412.750000000000100000
          603.250000000000000000
          875.770833333333400000)
        Alignment = taCenter
        AlignToBand = True
        AutoSize = True
        AutoStretch = False
        Caption = #49436#50872#49884#51109#50528#51064#52824#44284#48337#50896#51109
        Color = clWhite
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -29
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 22
      end
      object qrs_1: TQRShape
        Left = 336
        Top = 5
        Width = 1
        Height = 24
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          63.500000000000000000
          889.000000000000000000
          13.229166666666670000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object qrs_2: TQRShape
        Left = 488
        Top = 5
        Width = 1
        Height = 24
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          63.500000000000000000
          1291.166666666667000000
          13.229166666666670000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object qrs_3: TQRShape
        Left = 552
        Top = 5
        Width = 1
        Height = 24
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          63.500000000000000000
          1460.500000000000000000
          13.229166666666670000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object qrs_6: TQRShape
        Left = 0
        Top = 27
        Width = 644
        Height = 2
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          5.291666666666667000
          0.000000000000000000
          71.437500000000000000
          1703.916666666667000000)
        Shape = qrsHorLine
        VertAdjust = 0
      end
      object qrs_5: TQRShape
        Left = 1
        Top = 5
        Width = 1
        Height = 23
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          60.854166666666680000
          2.645833333333333000
          13.229166666666670000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object qrs_4: TQRShape
        Left = 641
        Top = 5
        Width = 1
        Height = 23
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          60.854166666666680000
          1695.979166666667000000
          13.229166666666670000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object qrl_SubTotal: TQRLabel
        Left = 17
        Top = 10
        Width = 302
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          44.979166666666670000
          26.458333333333330000
          799.041666666666800000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #49548'                                       '#44228
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRExpr3: TQRExpr
        Left = 342
        Top = 10
        Width = 141
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          904.875000000000000000
          26.458333333333330000
          373.062500000000000000)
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
        Expression = 'SUM(CDSet1.D_MONY)'
        Mask = '\#,##0'
        FontSize = 9
      end
      object QRExpr6: TQRExpr
        Left = 494
        Top = 10
        Width = 53
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          1307.041666666667000000
          26.458333333333330000
          140.229166666666700000)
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
        Expression = 'SUM(CDSet1.DELAY_DAYS)'
        Mask = '#,##0'
        FontSize = 9
      end
      object QRExpr9: TQRExpr
        Left = 556
        Top = 10
        Width = 81
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          1471.083333333333000000
          26.458333333333330000
          214.312500000000000000)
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
        Expression = 'SUM(CDSet1.DELAY_MONY)'
        Mask = '\#,##0'
        FontSize = 9
      end
      object qrs_7: TQRShape
        Left = 0
        Top = 3
        Width = 644
        Height = 2
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          5.291666666666667000
          0.000000000000000000
          7.937500000000000000
          1703.916666666667000000)
        Shape = qrsHorLine
        VertAdjust = 0
      end
      object QRLabel5: TQRLabel
        Left = 493
        Top = 153
        Width = 71
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          1304.395833333333000000
          404.812500000000000000
          187.854166666666700000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #54869#51064#51068#51088' :'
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
      object QRLabel16: TQRLabel
        Left = 493
        Top = 173
        Width = 71
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          1304.395833333333000000
          457.729166666666600000
          187.854166666666700000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #54869' '#51064' '#51088' :'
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
      object Qrl_RegDate: TQRLabel
        Left = 567
        Top = 153
        Width = 71
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          1500.187500000000000000
          404.812500000000000000
          187.854166666666700000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = '2004.10.20'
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
      object Qrl_Name: TQRLabel
        Left = 567
        Top = 173
        Width = 43
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          1500.187500000000000000
          457.729166666666600000
          113.770833333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #44608#51116#44221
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
    object QRBand1: TQRBand
      Left = 76
      Top = 379
      Width = 643
      Height = 27
      Frame.Color = clBlack
      Frame.DrawTop = True
      Frame.DrawBottom = True
      Frame.DrawLeft = True
      Frame.DrawRight = True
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
        71.437500000000000000
        1701.270833333333000000)
      BandType = rbColumnHeader
      object QRLabel7: TQRLabel
        Left = 375
        Top = 7
        Width = 85
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          992.187500000000000000
          18.520833333333330000
          224.895833333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #44552'        '#50529
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRLabel8: TQRLabel
        Left = 10
        Top = 7
        Width = 57
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          26.458333333333330000
          18.520833333333330000
          150.812500000000000000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #45225#54408#44592#54620
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRLabel9: TQRLabel
        Left = 95
        Top = 7
        Width = 43
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          251.354166666666700000
          18.520833333333330000
          113.770833333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #51077#44256#51068
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRLabel10: TQRLabel
        Left = 493
        Top = 7
        Width = 57
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          1304.395833333333000000
          18.520833333333330000
          150.812500000000000000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #51648#52404#51068#49688
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRLabel11: TQRLabel
        Left = 570
        Top = 7
        Width = 57
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          1508.125000000000000000
          18.520833333333330000
          150.812500000000000000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #51648#52404#49345#44552
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRLabel12: TQRLabel
        Left = 170
        Top = 7
        Width = 43
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          449.791666666666700000
          18.520833333333330000
          113.770833333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #51648#52636#51068
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRShape2: TQRShape
        Left = 75
        Top = 0
        Width = 1
        Height = 26
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          68.791666666666680000
          198.437500000000000000
          0.000000000000000000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRShape3: TQRShape
        Left = 152
        Top = 0
        Width = 1
        Height = 26
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          68.791666666666680000
          402.166666666666700000
          0.000000000000000000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRShape4: TQRShape
        Left = 229
        Top = 0
        Width = 1
        Height = 26
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          68.791666666666680000
          605.895833333333200000
          0.000000000000000000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRShape5: TQRShape
        Left = 488
        Top = 0
        Width = 1
        Height = 26
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          68.791666666666680000
          1291.166666666667000000
          0.000000000000000000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRShape6: TQRShape
        Left = 552
        Top = 0
        Width = 1
        Height = 26
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          68.791666666666680000
          1460.500000000000000000
          0.000000000000000000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRLabel1: TQRLabel
        Left = 255
        Top = 7
        Width = 57
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          674.687500000000000000
          18.520833333333330000
          150.812500000000000000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #51204#54364#48264#54840
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRShape14: TQRShape
        Left = 336
        Top = 0
        Width = 1
        Height = 26
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          68.791666666666680000
          889.000000000000000000
          0.000000000000000000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
    end
    object QRBand5: TQRBand
      Left = 76
      Top = 406
      Width = 643
      Height = 21
      Frame.Color = clBlack
      Frame.DrawTop = False
      Frame.DrawBottom = False
      Frame.DrawLeft = True
      Frame.DrawRight = True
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
        55.562500000000000000
        1701.270833333333000000)
      BandType = rbDetail
      object QRDBText2: TQRDBText
        Left = 4
        Top = 4
        Width = 66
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
          174.625000000000000000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'ORDER_DTE'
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
      object QRShape7: TQRShape
        Left = 75
        Top = -2
        Width = 1
        Height = 23
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          60.854166666666680000
          198.437500000000000000
          -5.291666666666667000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRDBText3: TQRDBText
        Left = 81
        Top = 4
        Width = 66
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          214.312500000000000000
          10.583333333333330000
          174.625000000000000000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'FIS_DTE'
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
      object QRShape8: TQRShape
        Left = 152
        Top = -2
        Width = 1
        Height = 23
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          60.854166666666680000
          402.166666666666700000
          -5.291666666666667000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRDBText6: TQRDBText
        Left = 158
        Top = 4
        Width = 66
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          418.041666666666700000
          10.583333333333330000
          174.625000000000000000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'OG_DTE'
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
      object QRShape11: TQRShape
        Left = 229
        Top = -2
        Width = 1
        Height = 23
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          60.854166666666680000
          605.895833333333200000
          -5.291666666666667000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRDBText1: TQRDBText
        Left = 342
        Top = 4
        Width = 141
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          904.875000000000000000
          10.583333333333330000
          373.062500000000000000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'D_MONY'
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
      object QRShape9: TQRShape
        Left = 488
        Top = -2
        Width = 1
        Height = 23
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          60.854166666666680000
          1291.166666666667000000
          -5.291666666666667000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRDBText4: TQRDBText
        Left = 494
        Top = 4
        Width = 53
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          1307.041666666667000000
          10.583333333333330000
          140.229166666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'DELAY_DAYS'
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
      object QRShape10: TQRShape
        Left = 552
        Top = -2
        Width = 1
        Height = 23
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          60.854166666666680000
          1460.500000000000000000
          -5.291666666666667000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRDBText5: TQRDBText
        Left = 556
        Top = 4
        Width = 81
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          1471.083333333333000000
          10.583333333333330000
          214.312500000000000000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'DELAY_MONY'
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
        Left = 235
        Top = 4
        Width = 96
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          621.770833333333200000
          10.583333333333330000
          254.000000000000000000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'SHEET_NO'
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
      object QRShape15: TQRShape
        Left = 336
        Top = -2
        Width = 1
        Height = 23
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          60.854166666666680000
          889.000000000000000000
          -5.291666666666667000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
    end
    object QRBand4: TQRBand
      Left = 76
      Top = 427
      Width = 643
      Height = 25
      Frame.Color = clBlack
      Frame.DrawTop = True
      Frame.DrawBottom = True
      Frame.DrawLeft = True
      Frame.DrawRight = True
      AfterPrint = QRBand4AfterPrint
      AlignToBottom = False
      BeforePrint = QRBand4BeforePrint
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
        66.145833333333340000
        1701.270833333333000000)
      BandType = rbSummary
      object QRShape20: TQRShape
        Left = 336
        Top = 0
        Width = 1
        Height = 23
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          60.854166666666680000
          889.000000000000000000
          0.000000000000000000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRShape21: TQRShape
        Left = 488
        Top = 0
        Width = 1
        Height = 23
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          60.854166666666680000
          1291.166666666667000000
          0.000000000000000000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRShape22: TQRShape
        Left = 552
        Top = 0
        Width = 1
        Height = 23
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          60.854166666666680000
          1460.500000000000000000
          0.000000000000000000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object qrl_Total: TQRLabel
        Left = 17
        Top = 5
        Width = 302
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          44.979166666666670000
          13.229166666666670000
          799.041666666666800000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #49548'                                       '#44228
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRExpr1: TQRExpr
        Left = 342
        Top = 5
        Width = 141
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          904.875000000000000000
          13.229166666666670000
          373.062500000000000000)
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
        Expression = 'SUM(CDSet1.D_MONY)'
        Mask = '\#,##0'
        FontSize = 9
      end
      object QRExpr4: TQRExpr
        Left = 494
        Top = 5
        Width = 53
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          1307.041666666667000000
          13.229166666666670000
          140.229166666666700000)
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
        Expression = 'SUM(CDSet1.DELAY_DAYS)'
        Mask = '#,##0'
        FontSize = 9
      end
      object QRExpr7: TQRExpr
        Left = 556
        Top = 5
        Width = 81
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          1471.083333333333000000
          13.229166666666670000
          214.312500000000000000)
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
        Expression = 'SUM(CDSet1.DELAY_MONY)'
        Mask = '\#,##0'
        FontSize = 9
      end
    end
    object QRChildBand1: TQRChildBand
      Left = 76
      Top = 452
      Width = 643
      Height = 24
      Frame.Color = clBlack
      Frame.DrawTop = False
      Frame.DrawBottom = False
      Frame.DrawLeft = True
      Frame.DrawRight = True
      AlignToBottom = False
      Color = clWhite
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        63.500000000000000000
        1701.270833333333000000)
      ParentBand = QRBand4
      object QRLabel4: TQRLabel
        Left = 17
        Top = 6
        Width = 302
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          44.979166666666670000
          15.875000000000000000
          799.041666666666800000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #54633'                                       '#44228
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
      object QRExpr2: TQRExpr
        Left = 342
        Top = 6
        Width = 141
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          904.875000000000000000
          15.875000000000000000
          373.062500000000000000)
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
        Expression = 'SUM(CDSet1.D_MONY)'
        Mask = '\#,##0'
        FontSize = 9
      end
      object QRShape19: TQRShape
        Left = 488
        Top = 1
        Width = 1
        Height = 23
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          60.854166666666680000
          1291.166666666667000000
          2.645833333333333000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRExpr5: TQRExpr
        Left = 494
        Top = 6
        Width = 53
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          1307.041666666667000000
          15.875000000000000000
          140.229166666666700000)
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
        Expression = 'SUM(CDSet1.DELAY_DAYS)'
        Mask = '#,##0'
        FontSize = 9
      end
      object QRShape23: TQRShape
        Left = 552
        Top = 1
        Width = 1
        Height = 23
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          60.854166666666680000
          1460.500000000000000000
          2.645833333333333000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRExpr8: TQRExpr
        Left = 556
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
          1471.083333333333000000
          15.875000000000000000
          214.312500000000000000)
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
        Expression = 'SUM(CDSet1.DELAY_MONY)'
        Mask = '\#,##0'
        FontSize = 9
      end
      object QRShape13: TQRShape
        Left = 336
        Top = 0
        Width = 1
        Height = 23
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          60.854166666666680000
          889.000000000000000000
          0.000000000000000000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
    end
    object QRChildBand2: TQRChildBand
      Left = 76
      Top = 476
      Width = 643
      Height = 165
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
        436.562499999999900000
        1701.270833333333000000)
      ParentBand = QRChildBand1
      object QRLabel13: TQRLabel
        Left = 13
        Top = 20
        Width = 71
        Height = 16
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          42.333333333333340000
          34.395833333333340000
          52.916666666666670000
          187.854166666666700000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #49328#52636#44540#44144' :'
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
      object qrl_Measure: TQRLabel
        Left = 88
        Top = 20
        Width = 141
        Height = 16
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          42.333333333333340000
          232.833333333333400000
          52.916666666666670000
          373.062500000000000000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #44552' '#50529' '#8553' '#51648#52404#51068#49688' '#8553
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
      object QRLabel15: TQRLabel
        Left = 13
        Top = 83
        Width = 70
        Height = 16
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          42.333333333333340000
          34.395833333333340000
          219.604166666666700000
          185.208333333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #45225#48512#51088' :'
        Color = clWhite
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -15
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 11
      end
      object qrl_Vendor: TQRLabel
        Left = 88
        Top = 107
        Width = 35
        Height = 16
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          42.333333333333340000
          232.833333333333400000
          283.104166666666700000
          92.604166666666680000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #49345#54840
        Color = clWhite
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -15
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 11
      end
      object qrl_Presi: TQRLabel
        Left = 88
        Top = 130
        Width = 52
        Height = 16
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          42.333333333333340000
          232.833333333333400000
          343.958333333333400000
          137.583333333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #45824#54364#51088
        Color = clWhite
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -15
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 11
      end
      object qrl_Small: TQRLabel
        Left = 240
        Top = 10
        Width = 53
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          635.000000000000000000
          26.458333333333330000
          140.229166666666700000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = '1.5'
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
      object QRShape12: TQRShape
        Left = 232
        Top = 28
        Width = 71
        Height = 1
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          2.645833333333333000
          613.833333333333200000
          74.083333333333320000
          187.854166666666700000)
        Shape = qrsHorLine
        VertAdjust = 0
      end
      object qrl_Big: TQRLabel
        Left = 240
        Top = 32
        Width = 53
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          635.000000000000000000
          84.666666666666680000
          140.229166666666700000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = '1000'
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
      object Qrl_VendorCd: TQRLabel
        Left = 88
        Top = 83
        Width = 86
        Height = 16
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          42.333333333333340000
          232.833333333333400000
          219.604166666666700000
          227.541666666666700000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #49324#50629#51088#48264#54840
        Color = clWhite
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -15
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 11
      end
    end
  end
  object CDSet1: TADOQuery
    Active = True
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
      #9'      '#9' D.PRESI'#9#9#9#9#9#9'                PRESI,'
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
        ' '#39'*'#39' else '#39'72999'#39' END, '#39'11291'#39')'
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
        '1'#39' THEN '#39'*'#39' else '#39'72999'#39' END,'#39'11291'#39')'
      
        '                          and SUBSTRING(VENDOR,1,1) between '#39'0'#39' ' +
        'and '#39'9'#39
      
        '                          and CHECK_NO like rtrim( :iCHECK_NO1 )' +
        '  +  '#39'%'#39' '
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
      '                          and ACCT_CD = '#39'612999'#39
      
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
        'eplace(b.CODNAME,'#39#51008#54665#39','#39#39')+'#39' '#39'+a.ACCNO   ACCNO, a.PRESI, a.PHONE1'
      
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
      '       '#9'     b.PRESI'#9#9#9#9'PRESI,'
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
        'place(b.CODNAME,'#39#51008#54665#39','#39#39')+'#39' '#39'+a.ACCNO   ACCNO, a.PRESI, a.PHONE1'
      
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
    Left = 24
    Top = 28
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
  end
end
