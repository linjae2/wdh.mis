object GC5310S1: TGC5310S1
  Left = 95
  Top = 109
  Width = 900
  Height = 600
  HorzScrollBar.Position = 149
  Caption = 'GC5310S1 - 의료기기검토현황출력'
  Color = clBtnFace
  Font.Charset = HANGEUL_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = '굴림체'
  Font.Style = []
  OldCreateOrder = True
  Scaled = False
  PixelsPerInch = 96
  TextHeight = 13
  object QuickRep1: TQuickRep
    Left = -149
    Top = 0
    Width = 1010
    Height = 714
    Frame.Color = clBlack
    Frame.DrawTop = False
    Frame.DrawBottom = False
    Frame.DrawLeft = False
    Frame.DrawRight = False
    DataSet = GC5310S.CDSet1
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = '굴림체'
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
    PrinterSettings.Duplex = False
    PrinterSettings.FirstPage = 0
    PrinterSettings.LastPage = 0
    PrinterSettings.OutputBin = Auto
    PrintIfEmpty = True
    SnapToGrid = True
    Units = MM
    Zoom = 90
    object TitleBand1: TQRBand
      Left = 34
      Top = 34
      Width = 942
      Height = 71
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
        208.726851851851900000
        2769.305555555556000000)
      BandType = rbTitle
      object QRLabel1: TQRLabel
        Left = 357
        Top = 14
        Width = 228
        Height = 21
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = True
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          61.736111111111110000
          1049.513888888889000000
          41.157407407407410000
          670.277777777777800000)
        Alignment = taCenter
        AlignToBand = True
        AutoSize = False
        AutoStretch = False
        Caption = '의료기기 검토내역서'
        Color = clWhite
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -21
        Font.Name = '굴림체'
        Font.Style = []
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 16
      end
      object QRShape22: TQRShape
        Left = -23733
        Top = 109
        Width = 59
        Height = 59
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          173.869047619047600000
          1664202.708333333000000000
          321.279761904761900000
          173.869047619047600000)
        Shape = qrsRectangle
      end
      object QRLabel14: TQRLabel
        Left = 0
        Top = 40
        Width = 51
        Height = 15
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.097222222222220000
          0.000000000000000000
          117.592592592592600000
          149.930555555555600000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = '신청기간'
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRLYR1: TQRLabel
        Left = 72
        Top = 40
        Width = 39
        Height = 15
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.097222222222220000
          211.666666666666700000
          117.592592592592600000
          114.652777777777800000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = 'QRLYR1'
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRLYR2: TQRLabel
        Left = 144
        Top = 40
        Width = 39
        Height = 15
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.097222222222220000
          423.333333333333300000
          117.592592592592600000
          114.652777777777800000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = 'QRLYR2'
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRLabel16: TQRLabel
        Left = 125
        Top = 41
        Width = 20
        Height = 15
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.097222222222220000
          367.476851851851900000
          120.532407407407400000
          58.796296296296300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = ' - '
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRSysData1: TQRSysData
        Left = 814
        Top = 48
        Width = 70
        Height = 15
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.097222222222220000
          2393.009259259259000000
          141.111111111111100000
          205.787037037037000000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        Color = clWhite
        Data = qrsDateTime
        Transparent = False
        FontSize = 10
      end
      object QRLabel17: TQRLabel
        Left = 750
        Top = 48
        Width = 64
        Height = 15
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.097222222222220000
          2204.861111111111000000
          141.111111111111100000
          188.148148148148100000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = '출력일시 :'
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
    end
    object CHBand1: TQRBand
      Left = 34
      Top = 105
      Width = 942
      Height = 59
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
        173.449074074074100000
        2769.305555555556000000)
      BandType = rbColumnHeader
      object QRShape2: TQRShape
        Left = 58
        Top = 0
        Width = 154
        Height = 60
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          176.388888888888900000
          170.509259259259300000
          0.000000000000000000
          452.731481481481500000)
        Shape = qrsRectangle
      end
      object QRShape1: TQRShape
        Left = 0
        Top = 0
        Width = 73
        Height = 60
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          176.388888888888900000
          0.000000000000000000
          0.000000000000000000
          214.606481481481500000)
        Shape = qrsRectangle
      end
      object QRShape3: TQRShape
        Left = 210
        Top = 0
        Width = 31
        Height = 60
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          176.388888888888900000
          617.361111111111100000
          0.000000000000000000
          91.134259259259260000)
        Shape = qrsRectangle
      end
      object QRShape4: TQRShape
        Left = 240
        Top = 0
        Width = 34
        Height = 60
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          176.388888888888900000
          705.555555555555600000
          0.000000000000000000
          99.953703703703700000)
        Shape = qrsRectangle
      end
      object QRShape5: TQRShape
        Left = 272
        Top = 0
        Width = 117
        Height = 31
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          91.134259259259260000
          799.629629629629600000
          0.000000000000000000
          343.958333333333300000)
        Shape = qrsRectangle
      end
      object QRShape6: TQRShape
        Left = 272
        Top = 29
        Width = 32
        Height = 31
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          91.134259259259260000
          799.629629629629600000
          85.254629629629630000
          94.074074074074070000)
        Shape = qrsRectangle
      end
      object QRShape7: TQRShape
        Left = 302
        Top = 29
        Width = 86
        Height = 31
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          91.134259259259260000
          887.824074074074100000
          85.254629629629630000
          252.824074074074100000)
        Shape = qrsRectangle
      end
      object QRShape8: TQRShape
        Left = 387
        Top = 0
        Width = 177
        Height = 31
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          91.134259259259260000
          1137.708333333333000000
          0.000000000000000000
          520.347222222222200000)
        Shape = qrsRectangle
      end
      object QRShape9: TQRShape
        Left = 387
        Top = 29
        Width = 32
        Height = 31
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          91.134259259259260000
          1137.708333333333000000
          85.254629629629630000
          94.074074074074070000)
        Shape = qrsRectangle
      end
      object QRShape10: TQRShape
        Left = 418
        Top = 29
        Width = 86
        Height = 31
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          91.134259259259260000
          1228.842592592593000000
          85.254629629629630000
          252.824074074074100000)
        Shape = qrsRectangle
      end
      object QRShape11: TQRShape
        Left = 503
        Top = 29
        Width = 62
        Height = 31
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          91.134259259259260000
          1478.726851851852000000
          85.254629629629630000
          182.268518518518500000)
        Shape = qrsRectangle
      end
      object QRShape12: TQRShape
        Left = 563
        Top = 0
        Width = 378
        Height = 60
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          176.388888888888900000
          1655.115740740741000000
          0.000000000000000000
          1111.250000000000000000)
        Shape = qrsRectangle
      end
      object QRLabel2: TQRLabel
        Left = 8
        Top = 9
        Width = 57
        Height = 15
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.097222222222220000
          23.518518518518520000
          26.458333333333330000
          167.569444444444400000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = '부서명'
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRLabel3: TQRLabel
        Left = 109
        Top = 9
        Width = 64
        Height = 15
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.097222222222220000
          320.439814814814800000
          26.458333333333330000
          188.148148148148100000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = '장비명'
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRLabel4: TQRLabel
        Left = 212
        Top = 9
        Width = 26
        Height = 32
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          94.074074074074070000
          623.240740740740700000
          26.458333333333330000
          76.435185185185190000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = '의공 등급'
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRLabel5: TQRLabel
        Left = 243
        Top = 9
        Width = 25
        Height = 32
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          94.074074074074070000
          714.375000000000000000
          26.458333333333330000
          73.495370370370370000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = '신청 등급'
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRLabel6: TQRLabel
        Left = 306
        Top = 3
        Width = 51
        Height = 15
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.097222222222220000
          899.583333333333300000
          8.819444444444444000
          149.930555555555600000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = '신청현황'
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRLabel7: TQRLabel
        Left = 275
        Top = 33
        Width = 26
        Height = 15
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.097222222222220000
          808.449074074074100000
          97.013888888888890000
          76.435185185185190000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = '수량'
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRLabel8: TQRLabel
        Left = 327
        Top = 33
        Width = 39
        Height = 15
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.097222222222220000
          961.319444444444400000
          97.013888888888890000
          114.652777777777800000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = '신청액'
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRLabel9: TQRLabel
        Left = 453
        Top = 3
        Width = 51
        Height = 15
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.097222222222220000
          1331.736111111111000000
          8.819444444444444000
          149.930555555555600000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = '처리계획'
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRLabel10: TQRLabel
        Left = 391
        Top = 35
        Width = 26
        Height = 15
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.097222222222220000
          1149.467592592593000000
          102.893518518518500000
          76.435185185185190000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = '수량'
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRLabel11: TQRLabel
        Left = 443
        Top = 36
        Width = 39
        Height = 15
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.097222222222220000
          1302.337962962963000000
          105.833333333333300000
          114.652777777777800000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = '합의액'
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRLabel12: TQRLabel
        Left = 516
        Top = 35
        Width = 39
        Height = 15
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.097222222222220000
          1516.944444444444000000
          102.893518518518500000
          114.652777777777800000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = '합의일'
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRLabel13: TQRLabel
        Left = 679
        Top = 23
        Width = 228
        Height = 15
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.097222222222220000
          1996.134259259259000000
          67.615740740740740000
          670.277777777777800000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = '비                                고'
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
    end
    object SBand1: TQRBand
      Left = 34
      Top = 358
      Width = 942
      Height = 79
      Frame.Color = clBlack
      Frame.DrawTop = False
      Frame.DrawBottom = False
      Frame.DrawLeft = False
      Frame.DrawRight = False
      AfterPrint = SBand1AfterPrint
      AlignToBottom = False
      Color = clWhite
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        232.245370370370400000
        2769.305555555556000000)
      BandType = rbSummary
      object QRShape35: TQRShape
        Left = 57
        Top = 1
        Width = 155
        Height = 77
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          226.365740740740700000
          167.569444444444400000
          2.939814814814815000
          455.671296296296300000)
        Shape = qrsRectangle
      end
      object QRShape34: TQRShape
        Left = 210
        Top = 1
        Width = 32
        Height = 77
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          226.365740740740700000
          617.361111111111100000
          2.939814814814815000
          94.074074074074070000)
        Shape = qrsRectangle
      end
      object QRShape36: TQRShape
        Left = 240
        Top = 1
        Width = 32
        Height = 77
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          226.365740740740700000
          705.555555555555600000
          2.939814814814815000
          94.074074074074070000)
        Shape = qrsRectangle
      end
      object QRShape37: TQRShape
        Left = 271
        Top = 1
        Width = 32
        Height = 77
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          226.365740740740700000
          796.689814814814800000
          2.939814814814815000
          94.074074074074070000)
        Shape = qrsRectangle
      end
      object QRShape38: TQRShape
        Left = 302
        Top = 1
        Width = 86
        Height = 77
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          226.785714285714300000
          888.244047619047600000
          3.779761904761905000
          253.244047619047600000)
        Shape = qrsRectangle
      end
      object QRShape39: TQRShape
        Left = 387
        Top = 1
        Width = 32
        Height = 77
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          226.785714285714300000
          1137.708333333333000000
          3.779761904761905000
          94.494047619047620000)
        Shape = qrsRectangle
      end
      object QRShape40: TQRShape
        Left = 418
        Top = 1
        Width = 85
        Height = 77
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          226.365740740740700000
          1228.842592592593000000
          2.939814814814815000
          249.884259259259300000)
        Shape = qrsRectangle
      end
      object QRShape41: TQRShape
        Left = 502
        Top = 1
        Width = 63
        Height = 77
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          226.365740740740700000
          1475.787037037037000000
          2.939814814814815000
          185.208333333333300000)
        Shape = qrsRectangle
      end
      object QRShape42: TQRShape
        Left = 563
        Top = 1
        Width = 378
        Height = 77
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          226.785714285714300000
          1655.535714285714000000
          3.779761904761905000
          1111.250000000000000000)
        Shape = qrsRectangle
      end
      object QRShape43: TQRShape
        Left = 0
        Top = 1
        Width = 73
        Height = 77
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          226.365740740740700000
          0.000000000000000000
          2.939814814814815000
          214.606481481481500000)
        Shape = qrsRectangle
      end
      object QRLabel19: TQRLabel
        Left = 120
        Top = 32
        Width = 37
        Height = 15
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.097222222222220000
          352.777777777777800000
          94.074074074074070000
          108.773148148148100000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = ' 계 '
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRExpr2: TQRExpr
        Left = 168
        Top = 32
        Width = 32
        Height = 15
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.097222222222220000
          493.888888888888900000
          94.074074074074070000
          94.074074074074070000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Color = clWhite
        ResetAfterPrint = False
        Transparent = False
        WordWrap = True
        Expression = 'Count'
        FontSize = 10
      end
      object QRExpr4: TQRExpr
        Left = 304
        Top = 32
        Width = 78
        Height = 15
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.097222222222220000
          893.703703703703700000
          94.074074074074070000
          229.305555555555600000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        OnPrint = QRExpr4Print
        ResetAfterPrint = False
        Transparent = False
        WordWrap = True
        Expression = 'SUM(REQ_MONY)'
        FontSize = 10
      end
    end
    object DBand1: TQRBand
      Left = 34
      Top = 201
      Width = 942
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
        229.305555555555600000
        2769.305555555556000000)
      BandType = rbDetail
      object QRShape14: TQRShape
        Left = 57
        Top = 0
        Width = 154
        Height = 79
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          232.245370370370400000
          167.569444444444400000
          0.000000000000000000
          452.731481481481500000)
        Shape = qrsRectangle
      end
      object QRShape13: TQRShape
        Left = 210
        Top = 0
        Width = 32
        Height = 79
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          232.245370370370400000
          617.361111111111100000
          0.000000000000000000
          94.074074074074070000)
        Shape = qrsRectangle
      end
      object QRShape15: TQRShape
        Left = 240
        Top = 0
        Width = 32
        Height = 79
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          232.245370370370400000
          705.555555555555600000
          0.000000000000000000
          94.074074074074070000)
        Shape = qrsRectangle
      end
      object QRShape16: TQRShape
        Left = 271
        Top = 0
        Width = 32
        Height = 79
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          232.245370370370400000
          796.689814814814800000
          0.000000000000000000
          94.074074074074070000)
        Shape = qrsRectangle
      end
      object QRShape17: TQRShape
        Left = 302
        Top = 0
        Width = 86
        Height = 79
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          232.245370370370400000
          887.824074074074100000
          0.000000000000000000
          252.824074074074100000)
        Shape = qrsRectangle
      end
      object QRShape18: TQRShape
        Left = 387
        Top = 0
        Width = 32
        Height = 79
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          232.245370370370400000
          1137.708333333333000000
          0.000000000000000000
          94.074074074074070000)
        Shape = qrsRectangle
      end
      object QRShape19: TQRShape
        Left = 418
        Top = 0
        Width = 86
        Height = 79
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          232.245370370370400000
          1228.842592592593000000
          0.000000000000000000
          252.824074074074100000)
        Shape = qrsRectangle
      end
      object QRShape20: TQRShape
        Left = 503
        Top = 0
        Width = 62
        Height = 79
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          232.245370370370400000
          1478.726851851852000000
          0.000000000000000000
          182.268518518518500000)
        Shape = qrsRectangle
      end
      object QRShape21: TQRShape
        Left = 563
        Top = 0
        Width = 378
        Height = 79
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          232.245370370370400000
          1655.115740740741000000
          0.000000000000000000
          1111.250000000000000000)
        Shape = qrsRectangle
      end
      object QRShape33: TQRShape
        Left = 0
        Top = 0
        Width = 73
        Height = 79
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          232.245370370370400000
          0.000000000000000000
          0.000000000000000000
          214.606481481481500000)
        Shape = qrsRectangle
      end
      object QRDBText1: TQRDBText
        Left = 3
        Top = 32
        Width = 66
        Height = 15
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.097222222222220000
          8.819444444444444000
          94.074074074074070000
          194.027777777777800000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = GC5310S.CDSet1
        DataField = 'LuCOST_UNT'
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRDBText2: TQRDBText
        Left = 76
        Top = 32
        Width = 131
        Height = 15
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.097222222222220000
          223.425925925925900000
          94.074074074074070000
          385.115740740740700000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = GC5310S.CDSet1
        DataField = 'MED_EQUIP_NM'
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRDBText3: TQRDBText
        Left = 213
        Top = 32
        Width = 25
        Height = 15
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.097222222222220000
          626.180555555555600000
          94.074074074074070000
          73.495370370370370000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = GC5310S.CDSet1
        DataField = 'RNK'
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRDBText4: TQRDBText
        Left = 275
        Top = 32
        Width = 24
        Height = 15
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.097222222222220000
          808.449074074074100000
          94.074074074074070000
          70.555555555555560000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = GC5310S.CDSet1
        DataField = 'QTY'
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRDBText5: TQRDBText
        Left = 243
        Top = 32
        Width = 25
        Height = 15
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.097222222222220000
          714.375000000000000000
          94.074074074074070000
          73.495370370370370000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = GC5310S.CDSet1
        DataField = 'PRIOR_SEQ'
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRDBText6: TQRDBText
        Left = 392
        Top = 32
        Width = 58
        Height = 15
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.097222222222220000
          1152.407407407407000000
          94.074074074074070000
          170.509259259259300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Color = clWhite
        DataSet = GC5310S.CDSet1
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRDBText7: TQRDBText
        Left = 305
        Top = 32
        Width = 76
        Height = 15
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.097222222222220000
          896.643518518518500000
          94.074074074074070000
          223.425925925925900000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = GC5310S.CDSet1
        DataField = 'REQ_MONY'
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRDBText8: TQRDBText
        Left = 424
        Top = 32
        Width = 72
        Height = 15
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.097222222222220000
          1246.481481481481000000
          94.074074074074070000
          211.666666666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = GC5310S.CDSet1
        DataField = 'ALLO_MONY'
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRDBText9: TQRDBText
        Left = 508
        Top = 32
        Width = 51
        Height = 15
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.097222222222220000
          1493.425925925926000000
          94.074074074074070000
          149.930555555555600000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = GC5310S.CDSet1
        DataField = 'BUD_AGRE_NO'
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRDBRichText1: TQRDBRichText
        Left = 571
        Top = 8
        Width = 356
        Height = 64
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          188.148148148148100000
          1678.634259259259000000
          23.518518518518520000
          1046.574074074074000000)
        Alignment = taLeftJustify
        AutoStretch = False
        Color = clWindow
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        DataField = 'PURPOSE'
        DataSet = GC5310S.CDSet1
      end
    end
    object QRGH1: TQRGroup
      Left = 34
      Top = 164
      Width = 942
      Height = 37
      Frame.Color = clBlack
      Frame.DrawTop = False
      Frame.DrawBottom = False
      Frame.DrawLeft = False
      Frame.DrawRight = False
      AlignToBottom = False
      BeforePrint = QRGH1BeforePrint
      Color = clWhite
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        108.773148148148100000
        2769.305555555556000000)
      Expression = 'COST_UNT'
      FooterBand = QRGF1
      Master = QuickRep1
      ReprintOnNewPage = False
    end
    object QRGF1: TQRBand
      Left = 34
      Top = 279
      Width = 942
      Height = 79
      Frame.Color = clBlack
      Frame.DrawTop = False
      Frame.DrawBottom = False
      Frame.DrawLeft = False
      Frame.DrawRight = False
      AfterPrint = QRGF1AfterPrint
      AlignToBottom = False
      Color = clWhite
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        232.245370370370400000
        2769.305555555556000000)
      BandType = rbGroupFooter
      object QRShape24: TQRShape
        Left = 58
        Top = 1
        Width = 153
        Height = 79
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          232.245370370370400000
          170.509259259259300000
          2.939814814814815000
          449.791666666666700000)
        Shape = qrsRectangle
      end
      object QRShape23: TQRShape
        Left = 0
        Top = 1
        Width = 73
        Height = 79
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          232.245370370370400000
          0.000000000000000000
          2.939814814814815000
          214.606481481481500000)
        Shape = qrsRectangle
      end
      object QRShape25: TQRShape
        Left = 210
        Top = 1
        Width = 32
        Height = 79
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          232.245370370370400000
          617.361111111111100000
          2.939814814814815000
          94.074074074074070000)
        Shape = qrsRectangle
      end
      object QRShape26: TQRShape
        Left = 240
        Top = 1
        Width = 32
        Height = 79
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          232.245370370370400000
          705.555555555555600000
          2.939814814814815000
          94.074074074074070000)
        Shape = qrsRectangle
      end
      object QRShape27: TQRShape
        Left = 271
        Top = 1
        Width = 32
        Height = 79
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          232.245370370370400000
          796.689814814814800000
          2.939814814814815000
          94.074074074074070000)
        Shape = qrsRectangle
      end
      object QRShape28: TQRShape
        Left = 302
        Top = 1
        Width = 86
        Height = 79
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          232.245370370370400000
          887.824074074074100000
          2.939814814814815000
          252.824074074074100000)
        Shape = qrsRectangle
      end
      object QRShape29: TQRShape
        Left = 387
        Top = 1
        Width = 32
        Height = 79
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          232.245370370370400000
          1137.708333333333000000
          2.939814814814815000
          94.074074074074070000)
        Shape = qrsRectangle
      end
      object QRShape30: TQRShape
        Left = 418
        Top = 1
        Width = 86
        Height = 79
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          232.245370370370400000
          1228.842592592593000000
          2.939814814814815000
          252.824074074074100000)
        Shape = qrsRectangle
      end
      object QRShape31: TQRShape
        Left = 503
        Top = 1
        Width = 61
        Height = 79
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          232.245370370370400000
          1478.726851851852000000
          2.939814814814815000
          179.328703703703700000)
        Shape = qrsRectangle
      end
      object QRShape32: TQRShape
        Left = 563
        Top = 1
        Width = 378
        Height = 79
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          232.245370370370400000
          1655.115740740741000000
          2.939814814814815000
          1111.250000000000000000)
        Shape = qrsRectangle
      end
      object QRLabel15: TQRLabel
        Left = 120
        Top = 32
        Width = 37
        Height = 15
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.097222222222220000
          352.777777777777800000
          94.074074074074070000
          108.773148148148100000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = ' 소 계 '
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRExpr1: TQRExpr
        Left = 168
        Top = 32
        Width = 32
        Height = 15
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.097222222222220000
          493.888888888888900000
          94.074074074074070000
          94.074074074074070000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Color = clWhite
        ResetAfterPrint = False
        Transparent = False
        WordWrap = True
        Expression = 'Count'
        FontSize = 10
      end
      object QRExpr3: TQRExpr
        Left = 304
        Top = 32
        Width = 78
        Height = 15
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.097222222222220000
          893.703703703703700000
          94.074074074074070000
          229.305555555555600000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        OnPrint = QRExpr3Print
        ResetAfterPrint = False
        Transparent = False
        WordWrap = True
        Expression = 'SUM(REQ_MONY)'
        FontSize = 10
      end
    end
  end
end
