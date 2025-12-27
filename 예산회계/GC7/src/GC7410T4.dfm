object GC7410S4: TGC7410S4
  Left = 350
  Top = 134
  Width = 1229
  Height = 867
  Caption = 'GC7410S4 ('#44256#51221#51088#49328' '#51116#47932#51312#49324#54364'(A4))'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Scaled = False
  OnClose = FormClose
  PixelsPerInch = 96
  TextHeight = 13
  object QuickRep1: TQuickRep
    Left = 35
    Top = 8
    Width = 1123
    Height = 794
    Frame.Color = clBlack
    Frame.DrawTop = True
    Frame.DrawBottom = True
    Frame.DrawLeft = True
    Frame.DrawRight = True
    DataSet = CDSet1
    Font.Charset = HANGEUL_CHARSET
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
      200.000000000000000000
      2100.000000000000000000
      200.000000000000000000
      2970.000000000000000000
      99.099999999999990000
      99.099999999999990000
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
    ReportTitle = #44256#51221#51088#49328#51116#47932#51312#49324#54364
    SnapToGrid = True
    Units = MM
    Zoom = 100
    PrevFormStyle = fsNormal
    PreviewInitialState = wsNormal
    object Label2: TLabel
      Left = 40
      Top = 705
      Width = 48
      Height = 12
      Caption = 'GC7410S4'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clGray
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object QRBand1: TQRBand
      Left = 37
      Top = 76
      Width = 1048
      Height = 128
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
        338.666666666666700000
        2772.833333333333000000)
      BandType = rbPageHeader
      object Label1: TLabel
        Left = 22
        Top = 79
        Width = 36
        Height = 12
        Caption = 'Label1'
      end
      object QRLabel24: TQRLabel
        Left = 811
        Top = 104
        Width = 61
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          2145.770833333333000000
          275.166666666666700000
          161.395833333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #52636#47141#51068#51088' :'
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 9
      end
      object QRLabel2: TQRLabel
        Left = 313
        Top = 82
        Width = 331
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          828.145833333333300000
          216.958333333333300000
          875.770833333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #50868#50857#52293#51076#51088'('#48512#49436#51109') :                               ('#51064')'
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 9
      end
      object QRSysData1: TQRSysData
        Left = 874
        Top = 104
        Width = 37
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          2312.458333333333000000
          275.166666666666700000
          97.895833333333330000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        Color = clWhite
        Data = qrsDate
        Transparent = False
        FontSize = 9
      end
      object QRSysData2: TQRSysData
        Left = 994
        Top = 104
        Width = 50
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          2629.958333333333000000
          275.166666666666700000
          132.291666666666700000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        Data = qrsPageNumber
        Transparent = False
        FontSize = 9
      end
      object QRLabel1: TQRLabel
        Left = 219
        Top = 23
        Width = 610
        Height = 21
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          55.562500000000000000
          579.437500000000000000
          60.854166666666670000
          1613.958333333333000000)
        Alignment = taCenter
        AlignToBand = True
        AutoSize = True
        AutoStretch = False
        Caption = '2000'#45380#46020' '#44256#51221'('#48512#50808')'#51088#49328' '#51116#47932#51312#49324#54364' (2000'#45380' 6'#50900' 30'#51068' '#54788#51116')'
        Color = clWhite
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -19
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold, fsUnderline]
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 14
      end
      object QRLabel25: TQRLabel
        Left = 954
        Top = 104
        Width = 37
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          2524.125000000000000000
          275.166666666666700000
          97.895833333333330000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = 'Page :'
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 9
      end
      object QRLabel26: TQRLabel
        Left = 690
        Top = 82
        Width = 259
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          1825.625000000000000000
          216.958333333333300000
          685.270833333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #51312#49324#51088' :                               ('#51064')'
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 9
      end
      object QRLabel29: TQRLabel
        Left = 313
        Top = 104
        Width = 61
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          828.145833333333300000
          275.166666666666700000
          161.395833333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #44228#51221#44284#47785' :'
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 9
      end
      object QRDBText2: TQRDBText
        Left = 376
        Top = 104
        Width = 50
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          994.833333333333400000
          275.166666666666700000
          132.291666666666700000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'ACCT_CD'
        Transparent = False
        WordWrap = True
        FontSize = 9
      end
      object QRDBText12: TQRDBText
        Left = 429
        Top = 104
        Width = 43
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          1135.062500000000000000
          275.166666666666700000
          113.770833333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'ACCT_NM'
        Transparent = False
        WordWrap = True
        FontSize = 9
      end
      object QRLabel36: TQRLabel
        Left = 1
        Top = 104
        Width = 61
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          2.645833333333333000
          275.166666666666700000
          161.395833333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #49324#50857#48512#49436' :'
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 9
      end
      object QRDBText8: TQRDBText
        Left = 75
        Top = 104
        Width = 50
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          198.437500000000000000
          275.166666666666700000
          132.291666666666700000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'ASSET_OPER_DEPT'
        Transparent = False
        WordWrap = True
        FontSize = 9
      end
      object QRDBText9: TQRDBText
        Left = 135
        Top = 104
        Width = 67
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          357.187500000000000000
          275.166666666666700000
          177.270833333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'lu_use_dept'
        Transparent = False
        WordWrap = True
        FontSize = 9
      end
      object QRDBText13: TQRDBText
        Left = 75
        Top = 78
        Width = 50
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          198.437500000000000000
          206.375000000000000000
          132.291666666666700000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'ASSET_SENTA_DEPT'
        Transparent = False
        WordWrap = True
        FontSize = 9
      end
      object QRDBText16: TQRDBText
        Left = 135
        Top = 78
        Width = 49
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          357.187500000000000000
          206.375000000000000000
          129.645833333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'lu_senta'
        Transparent = False
        WordWrap = True
        FontSize = 9
      end
      object QRLabel40: TQRLabel
        Left = 0
        Top = 77
        Width = 61
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          0.000000000000000000
          203.729166666666700000
          161.395833333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #44288#47532#48512#49436' :'
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 9
      end
    end
    object QRBand2: TQRBand
      Left = 37
      Top = 204
      Width = 1048
      Height = 50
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
        132.291666666666700000
        2772.833333333333000000)
      BandType = rbColumnHeader
      object QRShape22: TQRShape
        Left = 745
        Top = 16
        Width = 202
        Height = 1
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          2.645833333333333000
          1971.145833333334000000
          42.333333333333340000
          534.458333333333400000)
        Shape = qrsHorLine
        VertAdjust = 0
      end
      object QRShape24: TQRShape
        Left = 745
        Top = 0
        Width = 1
        Height = 69
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          182.562500000000000000
          1971.145833333334000000
          0.000000000000000000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRShape21: TQRShape
        Left = 673
        Top = 0
        Width = 1
        Height = 69
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          182.562500000000000000
          1780.645833333333000000
          0.000000000000000000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRShape20: TQRShape
        Left = 638
        Top = 0
        Width = 1
        Height = 69
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          182.562500000000000000
          1688.041666666667000000
          0.000000000000000000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRShape3: TQRShape
        Left = 58
        Top = 0
        Width = 1
        Height = 69
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          182.562500000000000000
          153.458333333333300000
          0.000000000000000000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRShape8: TQRShape
        Left = 594
        Top = 0
        Width = 1
        Height = 69
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          182.562500000000000000
          1571.625000000000000000
          0.000000000000000000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRShape7: TQRShape
        Left = 503
        Top = 0
        Width = 1
        Height = 69
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          182.562500000000000000
          1330.854166666667000000
          0.000000000000000000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRShape6: TQRShape
        Left = 429
        Top = 0
        Width = 1
        Height = 69
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          182.562500000000000000
          1135.062500000000000000
          0.000000000000000000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRShape4: TQRShape
        Left = 107
        Top = 0
        Width = 1
        Height = 69
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          182.562500000000000000
          283.104166666666700000
          0.000000000000000000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRLabel4: TQRLabel
        Left = 4
        Top = 20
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
          52.916666666666670000
          129.645833333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #44288#47532#48264#54840
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 9
      end
      object QRLabel5: TQRLabel
        Left = 190
        Top = 17
        Width = 61
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          502.708333333333300000
          44.979166666666670000
          161.395833333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #47932'  '#54408'  '#47749
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 9
      end
      object QRLabel6: TQRLabel
        Left = 363
        Top = 20
        Width = 25
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          960.437500000000000000
          52.916666666666670000
          66.145833333333330000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #44508#44201
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 9
      end
      object QRLabel7: TQRLabel
        Left = 440
        Top = 20
        Width = 49
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          1164.166666666667000000
          52.916666666666670000
          129.645833333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #52712#46301#51068#51088
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 9
      end
      object QRLabel8: TQRLabel
        Left = 526
        Top = 20
        Width = 49
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          1391.708333333333000000
          52.916666666666670000
          129.645833333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #52712#46301#44552#50529
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 9
      end
      object QRLabel12: TQRLabel
        Left = 605
        Top = 10
        Width = 25
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          1600.729166666667000000
          26.458333333333330000
          66.145833333333330000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #50896#44032
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 9
      end
      object QRLabel13: TQRLabel
        Left = 685
        Top = 20
        Width = 43
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          1812.395833333333000000
          52.916666666666670000
          113.770833333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #9313' '#50948#52824
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 9
      end
      object QRLabel14: TQRLabel
        Left = 649
        Top = 3
        Width = 13
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          1717.145833333333000000
          7.937500000000000000
          34.395833333333330000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #9312
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 9
      end
      object QRLabel60: TQRLabel
        Left = 71
        Top = 20
        Width = 25
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          187.854166666666700000
          52.916666666666670000
          66.145833333333330000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #44228#51221
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 9
      end
      object QRLabel63: TQRLabel
        Left = 641
        Top = 29
        Width = 31
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          1695.979166666667000000
          76.729166666666670000
          82.020833333333330000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = '(O,X)'
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 9
      end
      object QRShape23: TQRShape
        Left = 947
        Top = 0
        Width = 1
        Height = 69
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          182.562500000000000000
          2505.604166666667000000
          0.000000000000000000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRShape25: TQRShape
        Left = 782
        Top = 32
        Width = 166
        Height = 1
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          2.645833333333333000
          2069.041666666667000000
          84.666666666666680000
          439.208333333333400000)
        Shape = qrsRectangle
        VertAdjust = 0
      end
      object QRShape26: TQRShape
        Left = 782
        Top = 16
        Width = 1
        Height = 53
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          140.229166666666700000
          2069.041666666667000000
          42.333333333333340000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRShape27: TQRShape
        Left = 837
        Top = 32
        Width = 1
        Height = 29
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          76.729166666666680000
          2214.562500000000000000
          84.666666666666680000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRShape28: TQRShape
        Left = 892
        Top = 32
        Width = 1
        Height = 29
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          76.729166666666680000
          2360.083333333333000000
          84.666666666666680000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRLabel15: TQRLabel
        Left = 816
        Top = 2
        Width = 67
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          2159.000000000000000000
          5.291666666666667000
          177.270833333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #9314' '#54876#50857#49345#53468
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 9
      end
      object QRLabel16: TQRLabel
        Left = 979
        Top = 21
        Width = 43
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          2590.270833333333000000
          55.562500000000000000
          113.770833333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #9315' '#48708#44256
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 9
      end
      object QRLabel17: TQRLabel
        Left = 751
        Top = 28
        Width = 25
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          1987.020833333333000000
          74.083333333333330000
          66.145833333333330000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #54876#50857
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 9
      end
      object QRLabel30: TQRLabel
        Left = 825
        Top = 18
        Width = 38
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          2182.812500000000000000
          47.625000000000000000
          100.541666666666700000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #48120#54876#50857
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 9
      end
      object QRLabel31: TQRLabel
        Left = 785
        Top = 34
        Width = 49
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          2076.979166666667000000
          89.958333333333330000
          129.645833333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #54876#50857#50696#51221
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 9
      end
      object QRLabel32: TQRLabel
        Left = 847
        Top = 34
        Width = 37
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          2241.020833333333000000
          89.958333333333330000
          97.895833333333330000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #50836#51221#48708
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 9
      end
      object QRLabel33: TQRLabel
        Left = 896
        Top = 34
        Width = 49
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          2370.666666666667000000
          89.958333333333330000
          129.645833333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #48520#50857#45824#49345
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 9
      end
      object QRLabel34: TQRLabel
        Left = 605
        Top = 26
        Width = 25
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          1600.729166666667000000
          68.791666666666670000
          66.145833333333330000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #53076#46300
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 9
      end
      object QRLabel35: TQRLabel
        Left = 642
        Top = 16
        Width = 25
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          1698.625000000000000000
          42.333333333333330000
          66.145833333333330000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #50976#47924
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 9
      end
      object QRShape18: TQRShape
        Left = 333
        Top = 0
        Width = 1
        Height = 60
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          158.750000000000000000
          881.062500000000000000
          0.000000000000000000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
    end
    object QRBand3: TQRBand
      Left = 37
      Top = 254
      Width = 1048
      Height = 30
      Frame.Color = clGray
      Frame.DrawTop = False
      Frame.DrawBottom = True
      Frame.DrawLeft = False
      Frame.DrawRight = False
      Frame.Style = psDot
      AlignToBottom = False
      Color = clWhite
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        79.375000000000000000
        2772.833333333333000000)
      BandType = rbDetail
      object QRDBText6: TQRDBText
        Left = 433
        Top = 3
        Width = 66
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          1145.645833333333000000
          7.937500000000000000
          174.625000000000000000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'ACQ_DTE'
        Transparent = False
        WordWrap = True
        FontSize = 9
      end
      object QRDBText3: TQRDBText
        Left = 2
        Top = 3
        Width = 54
        Height = 23
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          60.854166666666680000
          5.291666666666667000
          7.937500000000000000
          142.875000000000000000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'MGTNO'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        Transparent = True
        WordWrap = True
        FontSize = 8
      end
      object QRDBText4: TQRDBText
        Left = 111
        Top = 1
        Width = 219
        Height = 25
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          66.145833333333340000
          293.687500000000000000
          2.645833333333333000
          579.437500000000000000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'MODEL_NM'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object QRDBText5: TQRDBText
        Left = 337
        Top = 1
        Width = 89
        Height = 25
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          66.145833333333340000
          891.645833333333200000
          2.645833333333333000
          235.479166666666700000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'SZ'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object QRDBText7: TQRDBText
        Left = 506
        Top = 3
        Width = 80
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          1338.791666666667000000
          7.937500000000000000
          211.666666666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'ACQ_PRC'
        Transparent = False
        WordWrap = True
        FontSize = 9
      end
      object QRDBText10: TQRDBText
        Left = 596
        Top = 3
        Width = 40
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          1576.916666666667000000
          7.937500000000000000
          105.833333333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'ASSET_OPER_DEPT'
        Transparent = False
        WordWrap = True
        FontSize = 9
      end
      object QRDBText11: TQRDBText
        Left = 678
        Top = 11
        Width = 63
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          1793.875000000000000000
          29.104166666666670000
          166.687500000000000000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'POS_CD'
        Transparent = False
        WordWrap = True
        FontSize = 9
      end
      object QRDBText15: TQRDBText
        Left = 62
        Top = 3
        Width = 42
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          164.041666666666700000
          7.937500000000000000
          111.125000000000000000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'ACCT_CD'
        Transparent = False
        WordWrap = True
        FontSize = 9
      end
      object QRShape1: TQRShape
        Left = 745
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
          1971.145833333334000000
          0.000000000000000000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRShape2: TQRShape
        Left = 673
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
          1780.645833333333000000
          0.000000000000000000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRShape5: TQRShape
        Left = 638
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
          1688.041666666667000000
          0.000000000000000000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRShape9: TQRShape
        Left = 58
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
          153.458333333333300000
          0.000000000000000000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRShape10: TQRShape
        Left = 594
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
          1571.625000000000000000
          0.000000000000000000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRShape11: TQRShape
        Left = 503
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
          1330.854166666667000000
          0.000000000000000000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRShape12: TQRShape
        Left = 429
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
          1135.062500000000000000
          0.000000000000000000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRShape13: TQRShape
        Left = 107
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
          283.104166666666700000
          0.000000000000000000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRShape14: TQRShape
        Left = 947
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
          2505.604166666667000000
          0.000000000000000000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRShape15: TQRShape
        Left = 782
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
          2069.041666666667000000
          0.000000000000000000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRShape16: TQRShape
        Left = 837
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
          2214.562500000000000000
          0.000000000000000000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRShape17: TQRShape
        Left = 892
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
          2360.083333333333000000
          0.000000000000000000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRShape19: TQRShape
        Left = 333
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
          881.062500000000000000
          0.000000000000000000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRDBText17: TQRDBText
        Left = 676
        Top = 2
        Width = 69
        Height = 9
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          23.812500000000000000
          1788.583333333333000000
          5.291666666666667000
          182.562500000000000000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'POS'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -8
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 6
      end
    end
    object QRBand6: TQRBand
      Left = 37
      Top = 305
      Width = 1048
      Height = 21
      Frame.Color = clBlack
      Frame.DrawTop = False
      Frame.DrawBottom = True
      Frame.DrawLeft = False
      Frame.DrawRight = False
      AlignToBottom = False
      Color = clSilver
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        55.562500000000000000
        2772.833333333333000000)
      BandType = rbGroupFooter
      object QRLabel18: TQRLabel
        Left = 120
        Top = 3
        Width = 49
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          317.500000000000000000
          7.937500000000000000
          129.645833333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #44228#51221#44284#47785
        Color = clSilver
        Transparent = False
        WordWrap = True
        FontSize = 9
      end
      object QRLabel19: TQRLabel
        Left = 184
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
          486.833333333333300000
          7.937500000000000000
          113.770833333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #51216#49688' : '
        Color = clSilver
        Transparent = False
        WordWrap = True
        FontSize = 9
      end
      object QRLabel22: TQRLabel
        Left = 350
        Top = 3
        Width = 37
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          926.041666666666700000
          7.937500000000000000
          97.895833333333330000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #54633#44228' :'
        Color = clSilver
        Transparent = False
        WordWrap = True
        FontSize = 9
      end
      object QRExpr1: TQRExpr
        Left = 506
        Top = 3
        Width = 85
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          1338.791666666667000000
          7.937500000000000000
          224.895833333333300000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clSilver
        ResetAfterPrint = True
        Transparent = False
        WordWrap = True
        Expression = 'SUM(CDSet1.ACQ_PRC)'
        Mask = '#,##0'
        FontSize = 9
      end
      object QRExpr3: TQRExpr
        Left = 275
        Top = 3
        Width = 31
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          727.604166666666700000
          7.937500000000000000
          82.020833333333330000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Color = clSilver
        ResetAfterPrint = True
        Transparent = False
        WordWrap = True
        Expression = 'COUNT'
        Mask = '#,##0'
        FontSize = 9
      end
    end
    object QRBand5: TQRBand
      Left = 37
      Top = 326
      Width = 1048
      Height = 21
      Frame.Color = clBlack
      Frame.DrawTop = False
      Frame.DrawBottom = True
      Frame.DrawLeft = False
      Frame.DrawRight = False
      AlignToBottom = False
      Color = clSilver
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        55.562500000000000000
        2772.833333333333000000)
      BandType = rbGroupFooter
      object QRLabel20: TQRLabel
        Left = 184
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
          486.833333333333300000
          7.937500000000000000
          113.770833333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #51216#49688' : '
        Color = clSilver
        Transparent = False
        WordWrap = True
        FontSize = 9
      end
      object QRLabel21: TQRLabel
        Left = 120
        Top = 3
        Width = 49
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          317.500000000000000000
          7.937500000000000000
          129.645833333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #50868#50689#48512#49436
        Color = clSilver
        Transparent = False
        WordWrap = True
        FontSize = 9
      end
      object QRLabel23: TQRLabel
        Left = 350
        Top = 3
        Width = 37
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          926.041666666666700000
          7.937500000000000000
          97.895833333333330000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #54633#44228' :'
        Color = clSilver
        Transparent = False
        WordWrap = True
        FontSize = 9
      end
      object QRExpr2: TQRExpr
        Left = 506
        Top = 3
        Width = 85
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          1338.791666666667000000
          7.937500000000000000
          224.895833333333300000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clSilver
        ResetAfterPrint = True
        Transparent = False
        WordWrap = True
        Expression = 'SUM(CDSet1.ACQ_PRC)'
        Mask = '#,##0'
        FontSize = 9
      end
      object QRExpr4: TQRExpr
        Left = 274
        Top = 3
        Width = 31
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          724.958333333333300000
          7.937500000000000000
          82.020833333333330000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Color = clSilver
        ResetAfterPrint = True
        Transparent = False
        WordWrap = True
        Expression = 'COUNT'
        Mask = '#,##0'
        FontSize = 9
      end
    end
    object QRBand7: TQRBand
      Left = 37
      Top = 347
      Width = 1048
      Height = 21
      Frame.Color = clBlack
      Frame.DrawTop = False
      Frame.DrawBottom = False
      Frame.DrawLeft = False
      Frame.DrawRight = False
      AlignToBottom = False
      Color = clSilver
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        55.562500000000000000
        2772.833333333333000000)
      BandType = rbSummary
      object QRLabel59: TQRLabel
        Left = 120
        Top = 3
        Width = 31
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          317.500000000000000000
          7.937500000000000000
          82.020833333333330000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #52509#44228' '
        Color = clSilver
        Transparent = False
        WordWrap = True
        FontSize = 9
      end
      object QRLabel64: TQRLabel
        Left = 184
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
          486.833333333333300000
          7.937500000000000000
          113.770833333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #51216#49688' : '
        Color = clSilver
        Transparent = False
        WordWrap = True
        FontSize = 9
      end
      object QRExpr5: TQRExpr
        Left = 274
        Top = 3
        Width = 31
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          724.958333333333300000
          7.937500000000000000
          82.020833333333330000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Color = clSilver
        ResetAfterPrint = True
        Transparent = False
        WordWrap = True
        Expression = 'COUNT'
        Mask = '#,##0'
        FontSize = 9
      end
      object QRLabel65: TQRLabel
        Left = 350
        Top = 3
        Width = 37
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          926.041666666666700000
          7.937500000000000000
          97.895833333333330000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #54633#44228' :'
        Color = clSilver
        Transparent = False
        WordWrap = True
        FontSize = 9
      end
      object QRExpr6: TQRExpr
        Left = 506
        Top = 3
        Width = 85
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          1338.791666666667000000
          7.937500000000000000
          224.895833333333300000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clSilver
        ResetAfterPrint = True
        Transparent = False
        WordWrap = True
        Expression = 'SUM(CDSet1.ACQ_PRC)'
        Mask = '#,##0'
        FontSize = 9
      end
    end
    object QRBand4: TQRBand
      Left = 37
      Top = 368
      Width = 1048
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
        2772.833333333333000000)
      BandType = rbPageFooter
      object QRLabel3: TQRLabel
        Left = 10
        Top = 2
        Width = 85
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          26.458333333333330000
          5.291666666666667000
          224.895833333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #8251' '#51312#49324#54624' '#49324#54637
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 9
      end
      object QRLabel9: TQRLabel
        Left = 9
        Top = 16
        Width = 199
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          23.812500000000000000
          42.333333333333330000
          526.520833333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #9312' '#51088#49328#51060' '#51080#51004#47732' O, '#50630#51004#47732' X '#44592#51116
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 9
      end
      object QRLabel10: TQRLabel
        Left = 477
        Top = 16
        Width = 175
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          1262.062500000000000000
          42.333333333333330000
          463.020833333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #9314' '#54876#50857#50668#48512#47484' '#54644#45817#46976#50640' O '#54364#49884
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 9
      end
      object QRLabel27: TQRLabel
        Left = 218
        Top = 16
        Width = 253
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          576.791666666666700000
          42.333333333333330000
          669.395833333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #9313' '#49892#48324'('#50696' : OO'#44160#49324#49892', OO'#44284' '#49324#47924#49892')'#47196' '#44592#51116
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 9
      end
      object QRLabel28: TQRLabel
        Left = 662
        Top = 16
        Width = 379
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          1751.541666666667000000
          42.333333333333330000
          1002.770833333333000000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #9315' '#51088#49328#51060' '#50630#51004#47732' '#50630#45716' '#49324#50976'('#55036#49552', '#47581#49892' '#46321') '#48143' '#44592#53440' '#52280#44256#49324#54637' '#44592#51116
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 9
      end
    end
    object QRGroup1: TQRGroup
      Left = 37
      Top = 254
      Width = 1048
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
        2772.833333333333000000)
      Expression = 'CDSET1.ASSET_OPER_DEPT'
      FooterBand = QRBand5
      Master = QuickRep1
      ReprintOnNewPage = False
    end
    object QRGroup2: TQRGroup
      Left = 37
      Top = 254
      Width = 1048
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
        2772.833333333333000000)
      Expression = 'CDSET1.ACCT_CD'
      FooterBand = QRBand6
      Master = QuickRep1
      ReprintOnNewPage = False
    end
    object QRGroup3: TQRGroup
      Left = 37
      Top = 254
      Width = 1048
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
        2772.833333333333000000)
      Expression = 'CDSet1.ASSET_USE_DEPT'
      FooterBand = QRBand8
      Master = QuickRep1
      ReprintOnNewPage = False
    end
    object QRBand8: TQRBand
      Left = 37
      Top = 284
      Width = 1048
      Height = 21
      Frame.Color = clBlack
      Frame.DrawTop = False
      Frame.DrawBottom = True
      Frame.DrawLeft = False
      Frame.DrawRight = False
      AlignToBottom = False
      Color = clSilver
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        55.562500000000000000
        2772.833333333333000000)
      BandType = rbGroupFooter
      object QRLabel37: TQRLabel
        Left = 120
        Top = 3
        Width = 49
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          317.500000000000000000
          7.937500000000000000
          129.645833333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #49324#50857#48512#49436
        Color = clSilver
        Transparent = False
        WordWrap = True
        FontSize = 9
      end
      object QRLabel38: TQRLabel
        Left = 184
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
          486.833333333333300000
          7.937500000000000000
          113.770833333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #51216#49688' : '
        Color = clSilver
        Transparent = False
        WordWrap = True
        FontSize = 9
      end
      object QRLabel39: TQRLabel
        Left = 351
        Top = 3
        Width = 37
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          928.687500000000000000
          7.937500000000000000
          97.895833333333330000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #54633#44228' :'
        Color = clSilver
        Transparent = False
        WordWrap = True
        FontSize = 9
      end
      object QRExpr7: TQRExpr
        Left = 506
        Top = 3
        Width = 85
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          1338.791666666667000000
          7.937500000000000000
          224.895833333333300000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clSilver
        ResetAfterPrint = True
        Transparent = False
        WordWrap = True
        Expression = 'SUM(CDSet1.ACQ_PRC)'
        Mask = '#,##0'
        FontSize = 9
      end
      object QRExpr8: TQRExpr
        Left = 275
        Top = 3
        Width = 31
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          727.604166666666700000
          7.937500000000000000
          82.020833333333330000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Color = clSilver
        ResetAfterPrint = True
        Transparent = False
        WordWrap = True
        Expression = 'COUNT'
        Mask = '#,##0'
        FontSize = 9
      end
    end
    object QRImage1: TQRImage
      Left = 700
      Top = 723
      Width = 384
      Height = 59
      Frame.Color = clBlack
      Frame.DrawTop = False
      Frame.DrawBottom = False
      Frame.DrawLeft = False
      Frame.DrawRight = False
      Size.Values = (
        156.104166666666700000
        1852.083333333333000000
        1912.937500000000000000
        1016.000000000000000000)
      AutoSize = True
      Picture.Data = {
        0A544A504547496D61676559210000FFD8FFE000104A46494600010101009600
        960000FFDB0043000302020302020303030304030304050805050404050A0707
        06080C0A0C0C0B0A0B0B0D0E12100D0E110E0B0B1016101113141515150C0F17
        1816141812141514FFDB00430103040405040509050509140D0B0D1414141414
        1414141414141414141414141414141414141414141414141414141414141414
        14141414141414141414141414FFC0001108003B018003012200021101031101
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
        AAD79796FA75BB4F753C76D0AFDE92660AA33EA4D59AF35FDA23FE4926B5F587
        FF00462D65567ECE9CA7D95CECC1E1D62B134E8376E6697DEEC761FF00099681
        FF0041BD3BFF000293FC68FF0084CB40FF00A0DE9FFF008149FE35F0E58F836E
        B52D06DB51B74DC67BD6B3446DA89F2C61C9DEC401D718F6AEA747F84E2F358D
        66D248AF2E63B2B8F22278F11ABA82448FBCAB0CAF1F28EB9EBC57830CCABCED
        6A7BF99FA0D7E17CBF0FCDCF8A7A7F7577B77EE7D75FF099681FF41BD3BFF029
        3FC68FF84CB40FFA0DE9FF00F8149FE35F1AE97F0D63D42FB5BB596EA4B27B10
        F244D7291C41E300EC670EE19431DA320100B0CD4DAA7C33B2D1EF25175A9CB1
        DA4656332C76E247323CD244836861F2FEE89273EC3354B30C435CDECD5BD4CE
        5C3596C67ECFEB4EFA7D8EF6FF0033EC54F17687348891EB360EEC42AAADCA12
        49E80735AEBDEBE1C5F064DE11F15785D2E648DEE66D436BAC4EAEABE5DC2A70
        413D7AE0F22BEE41DEBD0C1E26788E6538D9AB1F379D657472D749D0A9CF19A7
        ADADB3B0B55E1BEB7B979D219E399A07F2E558DC318DB00ED6C743820E0F622B
        C23C7DF132F6D7E2C26A5A4C5712F87B41B1B8D2750D5B6BBD8DAEA170F1988C
        B1A906448FCBC3B27DCF34648E7191A4EA9ABE9FE15F8BBA7EB76175A9DF6A1A
        D5CDADF5EF8651228ED15F4FB71E70F3E55DA0291D58F20F415E89F347D09A3F
        89349F1019C697AA596A4606D930B3B8497CB6F46DA4E0FD6A7BAD56CECA4097
        17705BBE321659554E3D704D7C8DF02FE21A5D78E96F6D7C37F6ABBD2F4F3A10
        B3F0BDB5A40255578D9A69C1BA25B6E171B4155DCDF31CD53F8EDF63F1D7C529
        75CB18E6B9B45D361B031DD69170AEB2472CACC4799613020F98395C74EFC500
        7D971DC472223A3ABA38CAB2B021BE9EB4C9AFEDEDDE149678E269DFCB895DC0
        323609DABEA7009C0EC0D7CE5AC36A9E38F04F814F83A2D420BCF0A5C23EA1F6
        745D39E243692C64C4F750246C3279C478C6781C5701F0C3ED33F8DBE1D87F13
        69DAB8B6D62FAFEEAD60F124777244AE978E667823511E409177488DD5BEE81D
        181F69D43677906A16E9716D347710483292C2E1D587A823835E29F0D3E253EA
        5F147C4177776BA841E1CF14CF1A786F519831B6BAFB3C3B240A0F31EF219D32
        00755245759FB3BF1F057C278E3FD14FFE86D480F46A28A2800A28A2800A28A2
        800A28A2800A28A2800A816F606BC6B413466E9504A61DC37842480D8EB82411
        9F6353D7076BFF0025D353F5FF00846ED3FF004AAE2803BCA2B8EF8917D7FA6E
        996F716B79FD9F6892EEBBB8C850A8149019F07CB52700BE0EDE09E335C3DF7C
        788347D1CAACD15F4B1C8227BD9582795BB8512A01FEB431190BF2B282C0E38A
        DE1467515E2AE632AB183B48F669245894B3B055032598E001DCD558754B3B93
        07957504A674324212453E628C65979E472391EB5F2CBEB1E29F1178852DB65F
        6A32882689E56B769E411B3E51815FDD155FDD6E5C83BBA82B8A822F176B17AB
        A72C3A947A94DA5D9C8D1DB5B5BC1BA023E5014C6E58280B1B1201E801EAD5D9
        F5193FB472BC625D0FAE41CD2D7CD1E03F8ABAAF845218B5363259C2AB64B60C
        5A356B8DCE088DA501C744FBDC72F8E029AD2F097C45D634FD6B5144BCBABBB2
        BBB996F6DA1D5A452C636398E288615CE40E3697C6E53820E6B3960E71BEBB1A
        47150958FA168A45E40E3149B85701D83A8ACFBBF1069761A68D46E751B4B6D3
        8E08BC9A745879E9F3938FD6AE417115D431CD0C8B3432287492360CACA79041
        1D45004945567D4AD23B85B76B9856766DAB1190072DB77600CE73B413F419A4
        FED4B3F244DF6B83C9DCABE6798BB72C40519CF524803D734016A8A4A375002D
        150C7770C97124092A34F1856789581650D9DA48ED9C1C7D0D125E430CD142F2
        A24D2E7CB8D98067C0C9C0EF81E940135150CD7905B5BC93CD3471431A97791D
        805551C9624F403D69BFDA16C278A133C6269577C71EF1B9D7D40CF22802C515
        15BDD43791992095264DCC85A360C370241191DC1041F7152D0015E6DFB447FC
        924D6BEB0FFE8C5AF49AF36FDA23FE4926B5F587FF00462D7362BF8153D1FE47
        AD94FF00C8C30FFE38FE68F8FDBC45A8B69A34F6BA6362116316F81B301CB8E3
        1D771273D79AEFFC3FE3EBDB25D5F521E1BBE9D2FAE5AE0DC5BBB2A22950A533
        B08238EBEF59DF033C1B6BE36F8816B697C9E6595BC6D752C47A48171853EC49
        19F6AFB5A0B78ADEDD218A358E255DAB1AA80A07A015F3397E16AD78FB5E7B2E
        9D4FD4B89336C2602AAC2FB0E76F57AF2EEFCB76EC7C15ABF88AFBC49ABEA06C
        A19A3875095257B28543162A005076819C75C6315A9E22F1BEBD0EB0B74B6F3E
        85706268DA3743F3832B480E197B16E0E32319AFB3349F06E8BA0EA5797DA7E9
        96F697576DBA6962400B1FE9F41DEA9FC40F04D878EBC3777A75EC2AECD1B182
        623E68A4C70C0F6E7F3AEB796555093553DEDFFAEC78F1E2BC14AB538BC2FB8B
        4BB777B24F4B59ECB7EC7C63A0EB2FA8EB5E14B575F9AD6FD4994B125CC93AB1
        27DF35F798EF5F9FBE168CC3E32D1E36EABA842A7F0900AFD021DE9E4CDB8CF9
        BCBF233E378469D5C3A82D2D27F7BB89E5A0046D5C139231D6B8593E1A4D068F
        F106DECB52F26F3C5334D711CED1716AEF6B1C0BC67E6C18C376EB8AF3FF001F
        FED91E16F873E2DD57C3FA87873C557571A73EC96E6CF4D1240DF286CABEF191
        83D7DABA7F07FC7CD37E247C1DD77C7FE1DB1BB4B4D3E1BB68A1D49046657863
        2C7EEB1F949E339EC6BE8CFCCCE73E11FECFBACF803C6D6BAF6A9A8E9BA8BC16
        52D98921FB4F9B87D84901E42A325013C7D2BD1FC5DF097C2BE38BC37DACE8F0
        DF5F087C949A491C15519207CAC07526A87C06F89175F173E12F877C5D7D670D
        85D6A913C8F6F6EC5910AC8E9804F3D17F5AD83F14BC1CBE24FF008478F8A748
        1AE6EF2FFB3FEDB1F9FBBFBBB339DDEDD68023F03F842EFC2DF0CF49F0DCF7A2
        7BEB3D396CDAF10B105C26DDE33CF5F5E6BCAFE17FECF5E24F0778B741D635DD
        72C75E6D323913CF925BE79999E328CEAB24ED1A96CF3F2E31D315D16A9F1E1E
        C7E346BBE015D254FF0066F879F5C5BF331F9D863F76536F039EB9ACFF00873F
        B4BE9BAB7ECF563F13FC686D7C3B6D3191648ADCB48372CAC8A880FCCCCDB7A7
        D7B5007B6045550028017A0C74AE7FE1E7844780FC17A5787C5C9BC1631795E7
        94D9BFE62738C9C75AF2FF0086DFB61780BE24F8A6D7C3D0AEADA16A97A33631
        EB767F675BBF411B64824F60719ED9AD8F1F7C65BFF08FC72F87FE05834FB79E
        CBC4B1DC3CD7723B0921F2D491B40E0E71DE803D6A8AF2FF008C5FB44785BE06
        DD6951789A3D4D62D416468EE6CACDA68D369030E474273C0E7A1AD8F84BF18B
        C3BF1ABC3F71AD78665B996C20B96B576BAB7685B785563853DB0C39A00EE28A
        F14F851FB4545E2DF0AF8FFC43E2786D741D2FC2BAC5CE9F25C425DC793163F7
        8C304E79E80545FF000DAFF054F4F1D5A9FF00B76B8FFE37401EE14578AFC49F
        DA10786EE3E15CFE1D82D759D23C6DAA4766B772974290BED22441807386E8C2
        BAEF885F17F4AF86FE25F07689A8DB5DCF73E28BE3616925BAA948DC6DE64248
        C0F9874CD007794579DF8BBE37683E0BF895E1CF066A4B3C779ADDB4F7515EE5
        05B4291062C6462C31C29ED5CEC5FB4026A5FB45697F0F749FECDD5347BBD1A4
        D464D4ED6E7CD7495598797F292B8C007D79A00F66A2BC43E27FED34BE0DF1E7
        FC215E18F086ADE3DF14C36E2EAF2CF4B2112D23382A5DC83C9041C63B8E79C5
        6FFC12F8F5A67C68B5D5E18F4DBEF0F7883459841A9E89A92813DB31CE0FBA9C
        119C0E474E9401EA15C1DAFF00C974D4FF00EC5BB4FF00D2AB8AC4FD9BFE315F
        7C6DF05EA5ADDFE9F6FA6CB6BAB5C69CB15B3B32B2C7B70C777739ADBB5FF92E
        9A9FFD8B769FFA5571401B7E3DF1047E18F0A6A17EF03DC958CA2C51C61CB337
        032BDC7393EC0F5AF9522D2AF7C406FF00C8FB4B7D895ADA3D4A19A39C48A642
        61F39307CA670C76B1FB981C00457BAFC7ED42EED747B08ECE5B8B795DA57599
        066146551B4CA3A950C54F00E064F6C1C7F03EA31F847E0FDF6A735AADDDD5DC
        E6D824F6621121C88915D41FB80EE38CF42475C9AF5B0F2F634B9D2BB6CF36BA
        556A72BD92367E1FEB226BAD36CAEAD1AC21D32CEF6DD65997CB06349225CC80
        FDC7006594F1C860483C7CBDE30D0FC23E1FFDA43C07A87C2AB5D3A0D0354D07
        509B52BAD1F63432C4ACCB23BB13C0040048E457AFF8EBE16E89A8F84EC349D5
        BC4DFD9B1EB56A04D65A5BA595D5C5B931BB2A12E7CD0BB5530DF31438C92003
        CCE91FB3D7C3DF877F120F883C2DAD5D681697B6D3E96BA6EAA863B2B52C144E
        51A6DACCF85FF5633C9E4815E8612A51A3CF37277926AD6767A3DFE6F4D3A1C7
        88855A9CB1B2B269DEFAFC8F45F8A16A9E22D734ED6EE7493ACE971A1FB1692C
        84B5E95CB79922056210B6CDAD8ED83C4954BE17F8D25BAF880D75AFDB88EF6F
        09B58249ADBF7A5885C79582DE5C4BF74AE700B7CC77122BBBB6D42F7C21E3CD
        3AD2FEF21D5975DDCBF6B16FE5C91B00CD1A0C311E580A4631D4E7924E7CA3C5
        923F84BE276AABA735AD85B47334CD25BDA3B4D1BB049170B82B27CD96240380
        9E9B41E1A7FBC8BA76E9A7F5FD5CEA9FB9253F3D4FA86BC4F50BEF1BEA5F12B5
        5D434CB1BAD1F43BD8E2D16D350B8B633B43242F248F70F6C59710C85CC624CE
        7E4538DAC0D7B5C6E248D58670C323231436306BC73D43E3FF00136BDAD683F0
        47E1ADFC3A1477C9A5DAC5716970EDF688EE2730BA3C6F69E59CE0312ADBC60F
        43EBBDE19D4351D4BE0FF85A08B4AD53FE11AB7D614DC5D681793497171197B8
        33A88A08E3922459481B474000ED5EBDE27F817E19F15F85B41F0FCE2EEDB4ED
        11B7D9AC122B11F23261BCC560C30C7A8AE97C0FE10B1F0178760D134E96596C
        EDD98AF9DB370DCC588C22A8EA7D2803E705B4BAD67E335B41A4CF75A76952CE
        905BFDBE39E3D4629BFB1E7547679496031FDE52C7AE6B99F0FE82340D3B54F0
        D8D5BFB13C437177A35BBD8DD5EDA492C9A825EC6F713A451FCA55405281B048
        DC31CD7D6F71E09D12E3C4506B86CD46A90CFF0068FB423105A410B420B0CF38
        8D88E6A7F13786ECBC4D6115ADE974862BAB7BC0D190A77C32ACA9938E9B9067
        DA803C87E2F7883C2BA3EA9A6E9BAFDB5D6BFAD9B0541776B7ED6C59BED11418
        31C7228DC5E7DDD3A022B23E21685AB6B5F047C1FA1DB47A96B3E2C86C23296B
        671C53A1BA4814335C4EF9540A49CFCC1989C0CE78F63BFF00855E0AD5AFA7BD
        BDF08E87797970E6496E27D3A1792463D5998AE49F735AFA1786747F0BD9B5A6
        8DA559E936ACE64686C6DD2142C40058AA80338039F6A00F04BEF14E9561FF00
        09BEA3ADADE4E9278734768EDE68E6B3B8B8B945BC658D963C3C6CCC846071F5
        1583E0AD4A7B9F1B7852DFC39750DDCB26A9A95DC706A525DC91DADA496D12F9
        6B2BAE59C6C63B72402DCE2BE9AB5D02CECF5DD43578A32B7F7D14304F26E243
        2445CA0C7418F31FA75CD25F787ECF51D634DD52788B5E69DE68B67DE405F314
        2BF1D0E401D6803E2FF187827C53E12D06E742D6B5FF0026FA3F0D369F15BAEA
        534AACACE42E4C302086373851E7B1527AB706BBBF885A2F88749F8996B7C9E1
        77BC565B7D463915A37BA6FB088C18ADE55DCF1ABEE05A208C5879847535EDDE
        31F843A478DB5692FEEEEB51B5FB4DBC7697D6D6771E5C37F0239748E6182480
        59BEE95386209C568F8C3E1FD9F8CAEB4ABA9AF750D36F34C691ADAE34DB8F25
        D77AEC604E0E41140189F01AE1AF3E1E8BA7B79AD0DC6A7A8CDE4DC44D1BA6EB
        C99B0558020F3DC0AF44ACFD0B49FEC3D2E1B2FB6DE6A1E5E7FD22FA5F3266C9
        27E66C0CF5C7D2B42800AF36FDA23FE4926B5F587FF462D7A4D79B7ED0DCFC24
        D6BBF317FE8C5AE5C57F02A7A3FC8F5B29FF0091861FFC71FCD1F34FC12F18C3
        E09F885617974DE5D94E1AD6773D155F1863EC0807E95F6E2B86552086523208
        3906BF39EBDCFE0DFED0CDE19821D17C48649F4E40120BD51B9E01D9587F12FB
        F51EF5F3595E3A146F4AA3B27B33F53E2CC86AE39AC6E155E4959AEE9755E7E4
        7D4F5CC7C47F185BF81FC23A8EA970E03A4652042797948C2A8FC7F406B3BC49
        F193C2BE1BD163D4A5D561BB49D37DBC368C24926FA0EDCF738C57CA3F13BE29
        6A7F1335617175FE8F630922DACD0E5631EA7D58FAD7B38DC7D3C3C1A8BBC99F
        0D9170FE2332AF19D48B8D28BD5BD2F6E8BF5EC61F84DCC9E30D15DB966BF809
        FA9916BF40877AFCFCF0802DE2DD100193F6E83FF462D7E81AF7AE1C97584FD5
        1F43C75FC6C3A5D9FE68F92FE367C76D5FE34DD6A5F0A3E0F5ACDA9EA5387B6D
        635E65686DAC62E5644DE4704F2A5B1DC8193D29FC13F8856F6BFB3FF8E3E16E
        A3A0CDE19F17784741BD4BBB1910949D0C6E7CF57E9962D93CF39C8C8E9F47FC
        40D734FF00851E01F15F8AADB4B84B59DACDA8CD15BC610DCCAAB9CB903924E3
        24F35F24C9A37C66F147C1DBFF008C53FC41D3F17DA73DF4DE193A7A1B39AC40
        6CC12377F90B0C1CF5237679AFA43F2E2BFC11F01F8AFC1BFB2FC9F1274AF1EE
        B93AC7E1ED424B5F0CE4FD92DDFF007881D06EEAA4171C75AA63E08FC383FB0F
        9F1AF9509F13FD83FB44F883CE3F69FB7799FEAF767FBDF26DFC7AF35F597ECF
        FA968FE2CF81BE14BDD3743B6D1749BED3F77F64C2BFB98B716122283D54B6EE
        BD8D79D9FD837E197F6F7DB31AC0D27ED1F6AFF847FEDC7EC1BF3FDCC6EDBEDB
        BA71D2803E6F87C65F102E7E29586B3A368907883C457FF0DEDFFB463BE9C45B
        6168C6F9F248CB6029C77DD57B4EF0BEABAA7EC6DF09BC4163A54BE21D37C35A
        F49A96A5A4C2A59A7B713C993B7F8B1DFD98F6CD7AE6B16B0DBFED95E3082289
        22863F87AE891A001554150001D8638AECFF0060FE7F65FF0009FF00BD75FF00
        A5125303C8FE277C4ED27F6B2F187C38D0BE1D693A95C5F693ABC5A95EEB1736
        6D02E9B0290590B1EE70381C65540CE6BD07E35FFC9E47C0FF00FAF7BFFF00D0
        0D761E1EF89FABCDFB54788BE1E882CA1F0FD9E8716A71F9506D98CCCC809660
        791F31ED5B5E38F831278C3E347817C76BAAADAA78663B846B13016371E62919
        0FB86DC67D0D2038AFDA2BE1CF882F2EB50F169F8C97BE01F0B5ADAA79B6296E
        24855973961971966C8C00324815CF7EC13AA7897C55E11F12F8875DF145D6BD
        63717FF65D3E1BA9177C491E7748C8BF719F70E0F65F4C576DE3AFD976CFE297
        C4B1E20F18789B55D6FC376EC9259F855D825A45201F3162BF794919C633C904
        9156FC1FFB32E8BF0EFE2F4DE34F0A6A379E1FD36F2074BEF0E5A6059DC4A7EE
        BE3F840E4ED03AF42064100E23F62FB1B6D4B45F8B16B776F15D5B4BE31BE592
        19903A38F97820F045723F1E7C79E08D73E14FC6DD2AC3C19A7E8FA8F8525834
        B17BF648019A59A4C068CAAE57853553E01D9FC46BEF0B7C478FE1B6A3A469BA
        A2F8EEF4DCC9AC465E330EDE8A003CEEDB56BC33FB3CFED07E19D77C55AB59F8
        9BC171DE789AE92F35169ED5E74691776D2AAD110BF78D3118DF1D3EDBE03F87
        3FB311B6D326D5750D36EAD654D3A13892E2458622225E0F24F1D2B27F6A6F1C
        CFF1234CF861A8F8F3C21AE78174E875CBA8AF2D325EEFECE1212658C851C9C9
        038EA2B53E2A783FE21F863C7DF065FE2178BED7C537175E2EB7FB3456568208
        AD02ECDC0600CE491DBF86BEE478524FBE8AFE9B86690CFCC1D1F4FF0087F7DF
        1A3C3F07C3DD3FC4BE32D3E4D2F504BCD2B5E778E4BB90DBC988637C0DA18719
        1DEBD17F677D0D7C3FFB6068D6EBF0EA5F8661B40B97FEC99AEDAE4CBCE3CDDC
        DC8CE318FF0066BD43C6BE20F1EFC68FDA0BC41F0EBC1DE284F0068FE18B48A7
        BCD42DED964BBB99240A405E8428DC070474C9CE40A87F67B8F521FB48F8A7C3
        DE3C962F13F8D7C2DA6A25878A622D1BC9672104C52203B777EF01C919FBC327
        8354079D7C44F8DDA37C39F8F1E20F1DFC38F1AF86F54B9D5E15B1D6344D6A3B
        88CA4B0FCBB91C2723E5F5EB9EBDAFFECE7F1CFC15E1BF1B7893C4FE28F16C3A
        E78F3C69796F6ED63A0D84ED6F6AA0ED44DCCA01E5864F60BD4F35EF7FB4B7C2
        3F0A6B5F04FC66DFD9163A64D159497CD7B636108B8FDD1F34856C0E5B6919CF
        7AE17C37F046D3E39FC3BF01F8B7C35E24D5FE1CC4DA42426D74648E36999491
        E648CB8CB9DBFAD211A3FB020DBF0875F07B789AFF00F9A57ADDAFFC974D53FE
        C5BB4FFD2AB9AE47F64DF843AEFC15F86F7DA078864B79AF64D56E2F124B794C
        81A370814B1207CC769C8AEBAD7FE4BA6A7FF62DDA7FE955C52199FF001DF4DB
        9BCF0A4535B497AA629B615B309C6F52A1CEF207CA71DC67711919C8E0BC27AF
        DB5BFC35D7B42D5A44FB544EB35BC775B9A5725D1773023E56320DD81D378FAD
        7BDEB71DBCBA3DF25DCC6DAD5E175966593614420E486ED81DEBE49F13F867FB
        266D426B7B7B98635B959EDA2B73334F76EA84C6CD1838C91B59A2CA9008240E
        2BD6C2DAA43D9CB4B3BA3CDC4DE9CB9D75476FF19357D1AC6E3C016BA8D96B97
        37B756914367369AC9E4C7B9A312798ADF7B384CF5C003183D6B7ED1375A55AF
        846D06B29AD3DA36A9A8B16D2593626198EE955918300324670383CF4A8349BF
        83C53FD9D1788757FB2DF583ADBDA35DE949222E1164CE7EF228DAB90E382BEA
        0E3A1D6B4DB3B8B38FFB77C4FA75C45F6A90C4B1DBC7A9309246CBFDD8D760F9
        80E739C8E7B56F1B529534D3D2FDFF0003295EA29B5D6DFD33B1D72F34EB3F1B
        7836E2EDA1B4B55B591A333602C6442E4609E010A0FE46BCA0DFEA3E2EF898D7
        315CC96F05E5D79312FD9FED718DC5763EF030A86351943D76E0E57E618FAF78
        AB50F14788AC62B8B9BABA8A052F6DBECC2480ABC91118425181E484E4B01C15
        254D7AA7C03F0C5BE9F6D7179F689BED116F88D94E564F2F736EF31188DC15B9
        00617A10C370389947EAF4F9A5BDADF88D4BDB4F956D73D97B57CEBF153E205C
        DF78E74DF2751D43405D1AE98E9317FC23F7B70BA9DF18DD5965C44018847E68
        023249CEFCFCA057D1558DAFF85ED7C437DA1DDDCB4AB26917BF6E804640064F
        2A48B0DC7236CADF8815E21EB1F3E7C5CB9D57C6379E1DF1325B5EDAE851D83D
        BDDADC6FB448EEFCD438D93DC5AB6080C15CE723B574BE1CF115CC37BF117C43
        6F777571A15F5CC30C1168D662F6E2298D940A661246EC08420823040233BABD
        BEF74EB5D52DCC17B6B0DDC2482629E30EB91D0E0D731A7FC33D2F4DB1F16D95
        B8686D3C452BC93C30A2A2C5BADD202100181C2679EE4D007857C0ED4A5D2F5B
        D421B5D3756B29BEC91E8B33D8E957724325EF0FF6DBA328C23ED7563D787396
        3C573BE36D07C49E17F0E6A7A25EEACBA46AB7FA5ADB9D2DFC4F24B36B175F3A
        BDD20646C09090A22F937920646D19FA4BC07F0EE7F033141E22BED4ED0C4B1F
        D9AE6DADA3059555164668A256660A8AB924F03DAB3FC6BF06AD3C65AE5E5EB6
        AF7B616BA9416F6BAA58C091B25E450BB3C6BB994B4672CC0942320FAF3401DF
        59295B3815861822820F6E054F494B400514514005145140051451400550D734
        5B4F1169375A6DF45E759DD218E44F507FAD5FA29349AB32A32716A517668F9F
        66FD91F4E6BA6317882E92DCB711B40ACC07A673CFE55D6F867F66DF07682C92
        DC5BCDAC4EBCEEBD7CA7FDF2303F3CD7A91EB4E5E95C50C0E1A0F9A3047BD5B8
        8334AF0E49D795BCB4FCAC616B1E05F0FEBFA7258DFE91693DAC6311C7E505D8
        3FD923057F0AF2DD73F652F0E5F48CFA6EA17BA61273B0912A0FA679FD6BDC29
        BFC55AD5C351ADFC48A671E1735C7607FDDEAB8FCF4FB9E878E780FF0066CD23
        C1FAF41AB5CEA136AB35B36F82378C222B0E8C464E48ED5EC8B49DA9D55468D3
        A11E5A6AC8C7198EC4E6153DAE266E4F62A6ADA4DA6BDA5DE69BA84097563770
        BC13C120CAC91B02194FD4135F3137EC236AB13E870FC48F1443E0279BCD6F0C
        2CA3CBC6EDDB37E718CFFB3FAF35F54515B9C267F87F41B0F0B68761A46956C9
        67A758C2B6F6F6F1FDD4451802B428A28030EFBC13A1EA1A95E6A526976A355B
        BB46B1975048945C340460A7998CE3DBA550F863F0D746F847E0BB1F0B680B70
        BA55997310B997CC93E672C72D8E7926BABA2803C13E28FEC8FA4FC4EF88975E
        323E2CF10F87B53B8B68ED5C6913AC43620C019C679EFCD33C07FB25C3E05F17
        E97AFAFC44F18EACD612F9A2CB50BFDF04BC11875C7239FD2BDFA8A0028A28A0
        0E37E1BFC28D0BE1543ADC7A12DCAAEB1A8C9A9DD7DA26F33F7D26376DE381C7
        4AECA8A28038CF1F7C27D07E246ADE18D47581726E7C397E351B1F226D804C31
        8DE31F30E0715D952D1401E1FF00173F65EB3F885E348FC65A078A356F0278B7
        C916F3EA5A4B7FC7C46060075C8C900019CF40320E056EFC0FFD9FF48F82B0EA
        9751EA37DE20F116AEE24D475BD4DB74F3919C0F65C92719273D4F4AF53A2803
        1BC67E1983C69E12D6740BA96482DB54B396CE5921C6F45910A92B9E3383DEBE
        74D3FF0060FD3749B38AD2CBE25F8DECED625DB1C16F7EA8883D0285C01F4AFA
        928A00E13E0FFC2B4F847E1CB8D213C41ABF88C4D72D73F6AD667F3655CAA8D8
        0FF77E5CE3DCD6F45E1858FC6F73E22FB43179B4E8B4FF00B3ECE00496493767
        DFCCC63DAB768A00A3AD6910EB9A7BD9DC34891B32B868CE1959583291DB8207
        518AA927843499B481A6C9671C96CA1B0641B9C336773EE3CEF2493BBAE6B669
        2AB99AD85CA9EE7935E7ECF7A43DF69ED6D7061B2B201A385A2CB890127CCDCA
        543360FF00186E492739AA7A8FECEB6D7B6B6EABAB14B8B54B78EDE5F2180884
        09B226C071960339CE41CF41D6BD968ADFEB55BF98C3D853EC711E1CF847A0F8
        7EE24B83135E49218E4F2A64410A489D1D63550A1BA738EC3D335B12F826C7FE
        122875AB796E2C6F5589905BC988E7046087420839C039183900E6B7FD696B27
        526DDDB3554E295920A28A2B32C28A28A0028A28A0028A28A0028A28A0028A28
        A0028A28A00FFFD9}
    end
  end
  object CDSet1: TADOQuery
    Connection = GC7DMS.ADOConnection1
    Parameters = <>
    Left = 104
    Top = 9
    object CDSet1MGTNO: TStringField
      FieldName = 'MGTNO'
    end
    object CDSet1ACCT_CD: TStringField
      FieldName = 'ACCT_CD'
    end
    object CDSet1ACCT_NM: TStringField
      FieldName = 'ACCT_NM'
      Size = 40
    end
    object CDSet1ASSET_SENTA_DEPT: TStringField
      FieldName = 'ASSET_SENTA_DEPT'
    end
    object CDSet1ASSET_OPER_DEPT: TStringField
      FieldName = 'ASSET_OPER_DEPT'
    end
    object CDSet1ASSET_USE_DEPT: TStringField
      FieldName = 'ASSET_USE_DEPT'
    end
    object CDSet1SERIALNO: TStringField
      FieldName = 'SERIALNO'
    end
    object CDSet1POS_CD: TStringField
      FieldName = 'POS_CD'
    end
    object CDSet1MODEL_NM: TStringField
      FieldName = 'MODEL_NM'
      Size = 60
    end
    object CDSet1SZ: TStringField
      FieldName = 'SZ'
      Size = 40
    end
    object CDSet1ACQ_DTE: TStringField
      FieldName = 'ACQ_DTE'
      EditMask = '####/##/##;0;_'
    end
    object CDSet1ACQ_PRC: TFloatField
      FieldName = 'ACQ_PRC'
      DisplayFormat = '#,##0'
    end
    object CDSet1lu_senta: TStringField
      FieldKind = fkLookup
      FieldName = 'lu_senta'
      LookupDataSet = GC7DMS.CDSetCU
      LookupKeyFields = 'DEPT_CD'
      LookupResultField = 'DEPT_NM'
      KeyFields = 'ASSET_SENTA_DEPT'
      Size = 30
      Lookup = True
    end
    object CDSet1lu_dept_cd: TStringField
      FieldKind = fkLookup
      FieldName = 'lu_dept_cd'
      LookupDataSet = GC7DMS.CDSetCU
      LookupKeyFields = 'DEPT_CD'
      LookupResultField = 'DEPT_NM'
      KeyFields = 'ASSET_OPER_DEPT'
      Size = 30
      Lookup = True
    end
    object CDSet1lu_use_dept: TStringField
      FieldKind = fkLookup
      FieldName = 'lu_use_dept'
      LookupDataSet = GC7DMS.CDSetCU
      LookupKeyFields = 'DEPT_CD'
      LookupResultField = 'DEPT_NM'
      KeyFields = 'ASSET_OPER_DEPT'
      Size = 30
      Lookup = True
    end
    object CDSet1POS: TStringField
      FieldName = 'POS'
      Size = 50
    end
  end
end
