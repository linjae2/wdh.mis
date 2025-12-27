object GC7410S4_2: TGC7410S4_2
  Left = 77
  Top = 180
  Width = 1036
  Height = 593
  HorzScrollBar.Position = 344
  VertScrollBar.Position = 415
  Caption = 'GC7410S4_2 ('#44256#51221#51088#49328' '#51116#47932#51312#49324#54364'(B4))'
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
    Left = -327
    Top = -403
    Width = 1338
    Height = 945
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
    Page.PaperSize = B4
    Page.Values = (
      200.000000000000000000
      2500.000000000000000000
      200.000000000000000000
      3540.000000000000000000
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
    ReportTitle = #44256#51221#51088#49328' '#51116#47932#51312#49324#54364'(B4)'
    SnapToGrid = True
    Units = MM
    Zoom = 100
    PrevFormStyle = fsNormal
    PreviewInitialState = wsNormal
    object QRBand1: TQRBand
      Left = 37
      Top = 76
      Width = 1263
      Height = 127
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
        336.020833333333400000
        3341.687499999999000000)
      BandType = rbPageHeader
      object Label2: TLabel
        Left = 5
        Top = 5
        Width = 72
        Height = 12
        Caption = 'GC7410S4(B4)'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clGray
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object QRLabel24: TQRLabel
        Left = 812
        Top = 104
        Width = 61
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          2148.416666666667000000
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
        Left = 312
        Top = 82
        Width = 331
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          825.500000000000100000
          216.958333333333400000
          875.770833333333400000)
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
        Left = 876
        Top = 104
        Width = 37
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          2317.750000000000000000
          275.166666666666700000
          97.895833333333340000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        Color = clWhite
        Data = qrsDate
        Transparent = False
        FontSize = 9
      end
      object QRSysData2: TQRSysData
        Left = 996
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
          2635.250000000000000000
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
        Left = 326
        Top = 22
        Width = 610
        Height = 21
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          55.562500000000000000
          862.541666666666900000
          58.208333333333340000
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
        Left = 956
        Top = 104
        Width = 37
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          2529.416666666667000000
          275.166666666666700000
          97.895833333333340000)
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
          34.395833333333340000
          1825.625000000000000000
          216.958333333333400000
          685.270833333333400000)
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
        Left = 312
        Top = 104
        Width = 61
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          825.500000000000100000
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
          34.395833333333340000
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
          34.395833333333340000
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
          34.395833333333340000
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
          34.395833333333340000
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
        Top = 78
        Width = 61
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          0.000000000000000000
          206.375000000000000000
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
      Top = 203
      Width = 1263
      Height = 60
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
        158.750000000000000000
        3341.687499999999000000)
      BandType = rbColumnHeader
      object QRShape22: TQRShape
        Left = 900
        Top = 20
        Width = 244
        Height = 1
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          3.307291666666667000
          2381.250000000000000000
          52.916666666666660000
          644.921875000000000000)
        Shape = qrsHorLine
        VertAdjust = 0
      end
      object QRShape24: TQRShape
        Left = 900
        Top = 0
        Width = 1
        Height = 69
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          181.901041666666700000
          2381.250000000000000000
          0.000000000000000000
          3.307291666666667000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRShape21: TQRShape
        Left = 818
        Top = 0
        Width = 1
        Height = 69
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          181.901041666666700000
          2162.968750000000000000
          0.000000000000000000
          3.307291666666667000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRShape20: TQRShape
        Left = 782
        Top = 0
        Width = 1
        Height = 69
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          181.901041666666700000
          2070.364583333333000000
          0.000000000000000000
          3.307291666666667000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRShape3: TQRShape
        Left = 68
        Top = 0
        Width = 1
        Height = 69
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          181.901041666666700000
          178.593750000000000000
          0.000000000000000000
          3.307291666666667000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRShape8: TQRShape
        Left = 729
        Top = 0
        Width = 1
        Height = 69
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          181.901041666666700000
          1928.151041666667000000
          0.000000000000000000
          3.307291666666667000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRShape7: TQRShape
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
          181.901041666666700000
          1686.718750000000000000
          0.000000000000000000
          3.307291666666667000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRShape6: TQRShape
        Left = 554
        Top = 0
        Width = 1
        Height = 69
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          181.901041666666700000
          1465.130208333333000000
          0.000000000000000000
          3.307291666666667000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRShape4: TQRShape
        Left = 127
        Top = 0
        Width = 1
        Height = 69
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          181.901041666666700000
          337.343750000000000000
          0.000000000000000000
          3.307291666666667000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRLabel4: TQRLabel
        Left = 10
        Top = 20
        Width = 49
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          26.458333333333330000
          52.916666666666660000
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
        Left = 261
        Top = 20
        Width = 61
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          690.562500000000000000
          52.916666666666660000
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
        Left = 480
        Top = 20
        Width = 25
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          1270.000000000000000000
          52.916666666666660000
          66.145833333333340000)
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
        Left = 571
        Top = 20
        Width = 49
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          1510.770833333333000000
          52.916666666666660000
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
        Left = 661
        Top = 20
        Width = 49
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          1748.895833333334000000
          52.916666666666660000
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
        Left = 744
        Top = 10
        Width = 25
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          1968.500000000000000000
          26.458333333333330000
          66.145833333333340000)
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
        Left = 838
        Top = 24
        Width = 43
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          2217.208333333333000000
          63.500000000000000000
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
        Left = 795
        Top = 5
        Width = 13
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          2103.437500000000000000
          13.229166666666670000
          34.395833333333340000)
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
        Left = 85
        Top = 20
        Width = 25
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          224.895833333333300000
          52.916666666666660000
          66.145833333333340000)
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
        Left = 786
        Top = 41
        Width = 31
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          2079.625000000000000000
          108.479166666666700000
          82.020833333333340000)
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
        Left = 1143
        Top = 0
        Width = 1
        Height = 69
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          181.901041666666700000
          3022.864583333334000000
          0.000000000000000000
          3.307291666666667000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRShape25: TQRShape
        Left = 947
        Top = 40
        Width = 196
        Height = 1
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          3.307291666666667000
          2506.927083333333000000
          105.833333333333300000
          519.244791666666700000)
        Shape = qrsRectangle
        VertAdjust = 0
      end
      object QRShape26: TQRShape
        Left = 947
        Top = 20
        Width = 1
        Height = 52
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          138.906250000000000000
          2506.927083333333000000
          52.916666666666660000
          3.307291666666667000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRShape27: TQRShape
        Left = 1012
        Top = 40
        Width = 1
        Height = 29
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          76.067708333333340000
          2678.906250000000000000
          105.833333333333300000
          3.307291666666667000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRShape28: TQRShape
        Left = 1078
        Top = 40
        Width = 1
        Height = 29
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          76.067708333333340000
          2850.885416666667000000
          105.833333333333300000
          3.307291666666667000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRLabel15: TQRLabel
        Left = 990
        Top = 4
        Width = 67
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          2619.375000000000000000
          10.583333333333330000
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
        Left = 1182
        Top = 22
        Width = 43
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          3127.375000000000000000
          58.208333333333340000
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
        Left = 913
        Top = 36
        Width = 25
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          2415.645833333333000000
          95.250000000000000000
          66.145833333333340000)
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
        Left = 1000
        Top = 22
        Width = 38
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          2645.833333333333000000
          58.208333333333340000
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
        Left = 960
        Top = 44
        Width = 49
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          2540.000000000000000000
          116.416666666666700000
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
        Left = 1029
        Top = 44
        Width = 37
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          2722.562500000000000000
          116.416666666666700000
          97.895833333333340000)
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
        Left = 1088
        Top = 44
        Width = 49
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          2878.666666666667000000
          116.416666666666700000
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
        Left = 744
        Top = 30
        Width = 25
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          1968.500000000000000000
          79.375000000000000000
          66.145833333333340000)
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
        Left = 788
        Top = 22
        Width = 25
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          2084.916666666667000000
          58.208333333333340000
          66.145833333333340000)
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
        Left = 429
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
          1134.401041666667000000
          0.000000000000000000
          3.307291666666667000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
    end
    object QRBand3: TQRBand
      Left = 37
      Top = 263
      Width = 1263
      Height = 38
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
        100.541666666666700000
        3341.687499999999000000)
      BandType = rbDetail
      object QRDBText6: TQRDBText
        Left = 559
        Top = 2
        Width = 75
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          1479.020833333333000000
          5.291666666666667000
          198.437500000000000000)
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
        Left = 4
        Top = 2
        Width = 61
        Height = 32
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          84.666666666666680000
          10.583333333333330000
          5.291666666666667000
          161.395833333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'MGTNO'
        Transparent = True
        WordWrap = True
        FontSize = 9
      end
      object QRDBText4: TQRDBText
        Left = 131
        Top = 1
        Width = 295
        Height = 31
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          82.682291666666680000
          347.265625000000000000
          3.307291666666667000
          780.520833333333500000)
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
        Left = 434
        Top = 1
        Width = 116
        Height = 31
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          82.682291666666680000
          1147.630208333333000000
          3.307291666666667000
          307.578125000000000000)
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
        Left = 643
        Top = 2
        Width = 82
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          1701.270833333333000000
          5.291666666666667000
          216.958333333333400000)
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
        Left = 734
        Top = 2
        Width = 45
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          1942.041666666667000000
          5.291666666666667000
          119.062500000000000000)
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
        Left = 823
        Top = 21
        Width = 73
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          2177.520833333333000000
          55.562500000000000000
          193.145833333333300000)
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
        Left = 73
        Top = 2
        Width = 51
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          193.145833333333300000
          5.291666666666667000
          134.937500000000000000)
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
        Left = 900
        Top = 0
        Width = 1
        Height = 38
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          99.218750000000000000
          2381.250000000000000000
          0.000000000000000000
          3.307291666666667000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRShape2: TQRShape
        Left = 818
        Top = 0
        Width = 1
        Height = 38
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          99.218750000000000000
          2162.968750000000000000
          0.000000000000000000
          3.307291666666667000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRShape5: TQRShape
        Left = 782
        Top = 0
        Width = 1
        Height = 38
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          99.218750000000000000
          2070.364583333333000000
          0.000000000000000000
          3.307291666666667000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRShape9: TQRShape
        Left = 68
        Top = 0
        Width = 1
        Height = 38
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          99.218750000000000000
          178.593750000000000000
          0.000000000000000000
          3.307291666666667000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRShape10: TQRShape
        Left = 729
        Top = 0
        Width = 1
        Height = 38
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          99.218750000000000000
          1928.151041666667000000
          0.000000000000000000
          3.307291666666667000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRShape11: TQRShape
        Left = 638
        Top = 0
        Width = 1
        Height = 38
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          99.218750000000000000
          1686.718750000000000000
          0.000000000000000000
          3.307291666666667000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRShape12: TQRShape
        Left = 554
        Top = 0
        Width = 1
        Height = 38
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          99.218750000000000000
          1465.130208333333000000
          0.000000000000000000
          3.307291666666667000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRShape13: TQRShape
        Left = 127
        Top = 0
        Width = 1
        Height = 38
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          99.218750000000000000
          337.343750000000000000
          0.000000000000000000
          3.307291666666667000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRShape14: TQRShape
        Left = 1143
        Top = 0
        Width = 1
        Height = 38
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          99.218750000000000000
          3022.864583333334000000
          0.000000000000000000
          3.307291666666667000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRShape15: TQRShape
        Left = 947
        Top = 0
        Width = 1
        Height = 38
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          99.218750000000000000
          2506.927083333333000000
          0.000000000000000000
          3.307291666666667000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRShape16: TQRShape
        Left = 1012
        Top = 0
        Width = 1
        Height = 38
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          99.218750000000000000
          2678.906250000000000000
          0.000000000000000000
          3.307291666666667000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRShape17: TQRShape
        Left = 1078
        Top = 0
        Width = 1
        Height = 38
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          99.218750000000000000
          2850.885416666667000000
          0.000000000000000000
          3.307291666666667000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRShape19: TQRShape
        Left = 429
        Top = 0
        Width = 1
        Height = 38
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          99.218750000000000000
          1134.401041666667000000
          0.000000000000000000
          3.307291666666667000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRDBText17: TQRDBText
        Left = 820
        Top = 3
        Width = 79
        Height = 18
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          47.625000000000000000
          2169.583333333333000000
          7.937500000000000000
          209.020833333333300000)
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
      Top = 322
      Width = 1263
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
        3341.687499999999000000)
      BandType = rbGroupFooter
      object QRLabel18: TQRLabel
        Left = 120
        Top = 2
        Width = 49
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          317.500000000000000000
          5.291666666666667000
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
        Top = 2
        Width = 43
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          486.833333333333400000
          5.291666666666667000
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
        Top = 2
        Width = 37
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          926.041666666666800000
          5.291666666666667000
          97.895833333333340000)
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
        Left = 640
        Top = 2
        Width = 85
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          1693.333333333333000000
          5.291666666666667000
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
        Top = 2
        Width = 31
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          727.604166666666800000
          5.291666666666667000
          82.020833333333340000)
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
      Top = 343
      Width = 1263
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
        3341.687499999999000000)
      BandType = rbGroupFooter
      object QRLabel20: TQRLabel
        Left = 184
        Top = 2
        Width = 43
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          486.833333333333400000
          5.291666666666667000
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
        Top = 2
        Width = 49
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          317.500000000000000000
          5.291666666666667000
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
        Top = 2
        Width = 37
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          926.041666666666800000
          5.291666666666667000
          97.895833333333340000)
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
        Left = 640
        Top = 2
        Width = 85
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          1693.333333333333000000
          5.291666666666667000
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
        Top = 2
        Width = 31
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          724.958333333333400000
          5.291666666666667000
          82.020833333333340000)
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
      Top = 364
      Width = 1263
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
        3341.687499999999000000)
      BandType = rbSummary
      object QRLabel59: TQRLabel
        Left = 120
        Top = 2
        Width = 31
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          317.500000000000000000
          5.291666666666667000
          82.020833333333340000)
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
        Top = 2
        Width = 43
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          486.833333333333400000
          5.291666666666667000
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
        Top = 2
        Width = 31
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          724.958333333333400000
          5.291666666666667000
          82.020833333333340000)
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
        Top = 2
        Width = 37
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          926.041666666666800000
          5.291666666666667000
          97.895833333333340000)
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
        Left = 640
        Top = 2
        Width = 85
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          1693.333333333333000000
          5.291666666666667000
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
      Top = 385
      Width = 1263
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
        3341.687499999999000000)
      BandType = rbPageFooter
      object QRLabel3: TQRLabel
        Left = 10
        Top = 1
        Width = 85
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          26.458333333333330000
          2.645833333333333000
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
        Top = 14
        Width = 199
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          23.812500000000000000
          37.041666666666670000
          526.520833333333400000)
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
        Left = 478
        Top = 14
        Width = 175
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          1264.708333333333000000
          37.041666666666670000
          463.020833333333400000)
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
        Top = 14
        Width = 253
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          576.791666666666800000
          37.041666666666670000
          669.395833333333400000)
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
        Top = 14
        Width = 379
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          1751.541666666667000000
          37.041666666666670000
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
      Top = 263
      Width = 1263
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
        3341.687499999999000000)
      Expression = 'CDSET1.ASSET_OPER_DEPT'
      FooterBand = QRBand5
      Master = QuickRep1
      ReprintOnNewPage = False
    end
    object QRGroup2: TQRGroup
      Left = 37
      Top = 263
      Width = 1263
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
        3341.687499999999000000)
      Expression = 'CDSET1.ACCT_CD'
      FooterBand = QRBand6
      Master = QuickRep1
      ReprintOnNewPage = False
    end
    object QRGroup3: TQRGroup
      Left = 37
      Top = 263
      Width = 1263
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
        3341.687499999999000000)
      Expression = 'CDSet1.ASSET_USE_DEPT'
      FooterBand = QRBand8
      Master = QuickRep1
      ReprintOnNewPage = False
    end
    object QRBand8: TQRBand
      Left = 37
      Top = 301
      Width = 1263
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
        3341.687499999999000000)
      BandType = rbGroupFooter
      object QRLabel37: TQRLabel
        Left = 120
        Top = 2
        Width = 49
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          317.500000000000000000
          5.291666666666667000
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
        Top = 2
        Width = 43
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          486.833333333333400000
          5.291666666666667000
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
        Top = 2
        Width = 37
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          928.687500000000000000
          5.291666666666667000
          97.895833333333340000)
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
        Left = 640
        Top = 2
        Width = 85
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          1693.333333333333000000
          5.291666666666667000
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
        Top = 2
        Width = 31
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          727.604166666666800000
          5.291666666666667000
          82.020833333333340000)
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
      Left = 1046
      Top = 870
      Width = 255
      Height = 49
      Frame.Color = clBlack
      Frame.DrawTop = False
      Frame.DrawBottom = False
      Frame.DrawLeft = False
      Frame.DrawRight = False
      Size.Values = (
        129.645833333333300000
        2767.541666666667000000
        2301.875000000000000000
        674.687500000000000000)
      Picture.Data = {
        0954474946496D616765474946383961FF003100F7000040A1D5CFE5F260B2DC
        60C4ED209AD57FB9DD3096CE50ABDA84D7D37FD6F6B9CCE4CFE8F540AADC007F
        C4EFF9FD70B2DA10AAE728B9B260B9E3BFEAFA409ED23873B5E9EAEA20A9E2FA
        FAFA40C3F3EFF7FB40BDED5D82BCD3D4D6108CCC30BEF29FDCF520B3EBA4C6E1
        8FC3E2509BCD3C81BECFEDF94C8BC260A5D20092D530ACE2109CDB72ABD47FCD
        EE4E78B7EEEFEF1082C4FDE9EB70BDE27FBDE070C4E96C9DCC8FD4F160AFDAD9
        D9DB009ADC50BCE9217DBDAFDDF2BFE4F4309AD23385C070D3F750A5D5008DD1
        30A2D940A5D81094D39FCAE5BFDCEE50C5F1DFEDF695BBDC308BC540B9E9E4E4
        E5208FCB7FB6DA9FCEE9448EC59FD1EA7798C80089CD70CEF2AFE5F9F1F5FA7F
        C8EA20A2DC30B5EA7FD1F2C3D9EB4092C8F7AAB430B9EE4099CE00ABEC8FCDEB
        0469B3DFF5FD60C8F080B4D9BFDFF0DFF0F94095CBBFE2F3AFD9EE9FD5EE70C9
        EE7FC0E29FDAF38FD1EE7FC4E68FD8F49FE0F840B0E2BFDAEC50B3E1E2EBF520
        B9F10076BDAFE2F760A9D650A0D150C1ED7FC7E85E93C760B5DF2093CEC6D7EA
        40B5E66392C5DFF3FB50C8F463A1CF5388C0C9D5E99CB8DA10B5F17FCBEC00A3
        E4BFE6F7AFD2E910B1ED40B7E89FD3EC30B1E50095D87CA6D00081C640ADE016
        71B62085C4308EC830A0D750B0DE89B1D68FC8E64090C6AFD7EDAFD4EA8EAFD5
        2879BA7FC2E484B2D7D3E2F04096CC78A8D20087CA1079BC1970B5B1D0E7208A
        C85995C81173B8F7F7F7E7E7E8EFEFF0999A9C898A8DD0D0D1BDBFC1919294B0
        B1B3B8B9BCADAEB1D7D8D9F4F4F5DEDFE000ACA4A9A9ABB2B4B6B8B9BBC8C9CB
        F6A1ACC3C4C6C8C8C9CECFD0CFF0FCBFE1F2BFE3F4DFEFF81087C8BFE0F1FEF9
        FA60BFE8F8B3BC7FCFF0BFE5F660CEF6AFE5E38FDCF87FBCDF80BFE25497C9DF
        F1FA9FE0DDFBD0D650A8D7CFEFEEDFF5F490BEDE9FD7F13077B710B1AAFCE0E3
        F9C4CB93ABD2009DDF40C1BB7FD4F400B0F02E67AE236CB260CBC650C6C030A9
        DF1263AD1B6FB4AEC0DDBFEAE8F8B9C1678FC370B8DF50BAE7107EC081A5CFAF
        D0E7D5E0EFA7A9ACA1A1A4C0C0C2DFE0E0818285FFFFFF21F90400000000002C
        00000000FF0031000008FF00FF091C48B0A0C18308132A5CC8B0A1C38710234A
        9C48B1A2C58B18336ADCC8B1A3C78F1E2D741066AB6449621D9A6000C9B2A5CB
        971E27FC3B660889C0321BC8FC2BC4B189305DFA820A1D1A3457AF9530932A5D
        AAD4C1B10C869E26982310C416262622E97050D0410F1E107B0113AA4B183061
        B9F4E1C0D1C41630A0FA747540EA52563F584CF3EA7548068834995D3F58F930
        27C107325FFEE9D1E38049A1482D6CD433F16D60B22C4592357C612B6859624D
        70F0EAD0D9422E59B946E7EA1CB789C458FD6411EC77D720AC7DFE7207C38B10
        B6EC81B479FF8345BB78F07FC709DAFDBD3CF9C062FBF6E1FA8DBC76417EFEF6
        CDB62ED07871D9CE89F7FF035EDBB94059B8A2F31BE8FB201E200EA451250804
        089E0950137C2903610393464CE8D0461BCEC0A1423B6009444011433010071A
        09E1E0592EC65860412FC28C66010E16D8D2C1511F36D18450C4D0D5106EEB0D
        94DB7805CD92DB8BBF248422412B02F7E28DE3D538502D2F06F30F76D8F9C3A2
        40B8DC484B2C02E9F84F2CD1DDE20F2DD121A9E43F37BEB89E92FDE4A6A23FC5
        64292441B1D072232E02CD58D004096470CC3FF209040419D218464D18789421
        47087D94D106131710A8420E2650C2C325FF60F38F1F9C3CB800116B1C244C50
        C0F0C28B3118D8924B07C40033565C6779C8CB3F120A95DA434EA698E49704ED
        925B31B014E90F750599FF79EA905E569923AAC8D90AA4923CFA730B6EBECE6A
        63955F4E49AC3F57E2EA6574C0E248D02F4FD602AD3F48CA3A109A0EA8F9CF07
        68E26188151910A6DF171B6CA1851ED04462C320176431081C74D0E087189935
        18071580687080418FEA535287220585928504E3F0933EC034B129309DE9F282
        43B9994A25AE026137CB9643C69A1D8D140B24E6C55BCEE2E33FD0CED28F8BBF
        EC8A2BB4B7E0554C6EB229C9E43E4E42B98F94147BE762B2B41EEBEC404ED622
        50A9FF583B909AD91E43467E19D89741181B9C0341154C04A8C3208338B3020D
        5864D1CE0A3CF881E8103278B0C0BEF414D4AF05B284661A304729D49650C060
        D08B31089B98506E6406FF13DD943F063B1CE00389A91DC605B98AEC961BFF23
        E62EFFA88AECE4B89A294B8D84E376B8B008CD8865C4FC04894B90193B59CC70
        629E6EB440D92600C42284CD61081E19CC31071221943181232040034D0BC047
        A3C23794D0900C0F7630C00611801021C301CCB8E106411DC4D5CB5C4D10A30B
        0E0F99E6AF4AFDE6C2D0E51B378B2B6C2FFBF3CBC9B9ED129B41B981CCF9924E
        FA1A7FCCFEE022F4C4BF456CFFCABEC24B90F097B132096E7E06F1DC8BBA03BA
        20FD8C484FE2C7B464B33AD67D801AD4C8C022ACB0084820610E1358D3160402
        8D7294230728FC071DFE8106384840020C20C02600C1C240082010A020880582
        D20B5EE8A217B9185543FF34A001813C2A254DE085848CB110C9D1E21F7E03D6
        90CC772C892D69818863A0FA60E1A262E12A37488285FF5E34242776F1708413
        933F84033820156D7137D2629546A72407DAAA82AC83CA04D0F12D2B5401123C
        F9C708FFD18213A290122A1C080FC836041AFE430A0708C4020A321662104318
        B2D0472EF4B6100AFC2387BD40186A76A88F872524182F42D2FCA8482C2BA6CF
        1F909B1F9384060B54F26D1637039A3F84C6235A60478A0451DC935409B858BC
        2896132BA01B15D8A58130CB7CBFC0A52A0377AC7EE0F11F6458C422B6058930
        84200C80F907340AE2084A50020B841208368A304381482110CC384341AA971A
        1CE402189B4C480C62D0FF8C82DC000A00D540F538648B4CDA2221B05063FEB2
        B8A4678AC9665122082CEAD7B8641E848AF283202D6AE1243A92AE20D2DAC76E
        182A906955B48D8B5360010562CB17CD4238FFB00B6D8A348B5DF063173B4B48
        060D3107485421011008C106B822CE8244C39C2948E73F86100702B8D3076EB8
        8113088201A0D802031668822E382990663C6318C3F0420C08020A2778621BD6
        F8073182D2B64759E020ECCB4EC408382C9F9DAF8BD3FA055D0B22B959482B37
        FB3B8F42A9A5B28CD9659A0C6D55FCF8B6D7812C138E1D8B69FC8A312D2BD642
        A4BFACD5E210028463E0E1030928034E3660022D70A50505E9012552900206B0
        8E008090426C0FE0866DFF04E106CA1848286D3129B1B806215F05EB30E44110
        653440AA9EAC6A2E44A2BD83265037098D98450532B367324B49C0C20517A54B
        3854B66C68EAE3AB936E01B9C212E49709CC65C5E2F78F2EF26C207629122ED8
        375FC2A58F37D0DADC7AF791D91B597120D430C43FE8F4852F38A0B40EB80013
        1C805A82F480B54270ED3F3621094078420A1ED8C6369C408119C85320693186
        6C489210710857B8631D48030C4081060824943FC480843EA5B191C582689FB3
        6BE5FC61E39C66AEA2E85588791D5BD184FC122FDB7DEF7A75BCD22053F33AD9
        39AC33376B900F6C1012E738C706B450850154CD048368F03F4CF08F070B21C2
        FF0084240402002900C0FF000668C00CAAF18011FC83176CBDB33EDE8A106D9C
        18ACDA18887157DC800F6B4A16B2D821F7F80AABC8DDAA67D9B12EB3A6B98B46
        D366BA04F12E6F9C142321532E634E4E483F902910F761DA8ED5344890F05BE4
        C0E9B72169FA4202366093D28E7912076EB03352C086649CF91F0C50B33B05F0
        CF1B78F801ADE043354025145B10437C25FEF330C431102834E0DA851648F580
        F86CE7424C593A8EEC4108D7D7BFEE7221435EB2CF563A6E5CC9D43BB4211CF9
        FC5A5928DBF5BF02E16915FAB381AA0CC0113650810318F18F5DB35602BF26C2
        9A1F2980819CA1153000030C925000B512A50304E186397CE18B087025B8607D
        C64034E0046C37A08831FFD5073178210B094124C7766537FCC48D5186A49B9A
        EB6E08E1DACDEE96C60FA6FF7865150D720C2B20C10A2198404E06F286494483
        072A6084C15370E6840F9B201A30C003C0008650D8392D43E1F33FB2C1F1B247
        E01FCD18871786318E7E0AE406265F06418072140999B221E681B777808E90D0
        355A20B57C9176C7171BF38847EFDC11323FFE0ED7C49F578DFBE07B7510FFF7
        09EC670377024141DEE08C7F7C830E2B484116D850042150810AFFD897141A5E
        105068E2080538C5231E10767D0C241E65CF3D0210027793DF80209DC181B3F7
        BC97E21BBF2092A7C804B4BC81A0EA80203418C40A5440872C2CE0125C594011
        4EAF010F00C01200A0C0FF0D50FE8F50682213A740411ABAA049ACBAFC1FDC08
        47EE73DF8D822823CE26CFF640F096A14C2EFAF800188017B10113D00803D006
        8E301036E00CD130106CE007072100CC40104110040391049AA0094BA00A47F0
        04FED2011DB01A021101F3977BD94010D6B00CF9D700DB304F6AF10FA6817102
        388334E81065A00572D00720E0180251080CD880032101625010029036043103
        06900403910647A00A46800201A0491F421A02917B11300DFF300DF2B77BFFB0
        00F8977F06407EDAA6722421173578866868101B50068D100910000109484859
        100D3D501062B00971400A32C028065100ADB06C02B1044BF0044FB003AFE02F
        FF8001DA2310D3800008FF808503D10DEBC00EFF00052AB882DB208663D80B20
        268317210BB5506919211EC93711A498861721077AC004D03000F540548C4007
        3D5087C0260432E05A0B00080BE066000005932410D500061517884BF0033B80
        02511014C21082B6C710A0B082D7E60908D119493422620752FC006A8B6710C2
        1458F0153AE0D80FB5908D7E57105E422BFCE08DE0B88EE0E88D5A848EEAC88E
        DB588E02318E2CD20FE9881CF948101C055D15B38D121579067159FB500B0669
        100E300926700120E00C81C4082B308B02A10642B000A8F70FA4201067D06106
        301005600FC3F80F2850075DF009757008F86401C4B0438C87759768724EF08B
        073116380082C4775154FF86694BA65005A459C88222D8452CDA116A3AA65FAC
        349445966A41992216D30F45A25F92032308140BD0820B88454DA1730B576902
        7A00192A700104271058900C9AF10F9240056B900A02313DFFD0001DF661FF10
        7B03110028D0052C5007517005B6A00BBCB0212FA810F4B08261981078B655CC
        9610444352FFC069C3C198B35125FC00943B5625486932BC5194047194AEC631
        B68269AC7423FAE524B3100BAE823319430BD3810B4F745EBF921E83471003A0
        158390038C000703319665590471E0016AF90FD3636D30D00A47E09169301047
        F003C8790DA5A004D553161D000CC4B0105F786D839910BBD50B59056DED2631
        80A323A1962BFE90999FFFB623BA614B42E34032B75FFCC80FAE323AE7D96A1C
        F36853562550E224FAA52398E36EEC082BBBC02CB7F05F8530088E307D523710
        7E4096020121684004029156D51600C4391075E00DAF300AA3E00A35F002FA80
        9D1680373476101AB082B9A510690182ABC14408C1376F444605215DFFF094E6
        A82553F651EB053239859E9EF66AE03924DF199F13530CAA841BF3E5944F4233
        45963A57E44543220BA1832C00495DFE896F9C170D3490051129107EA0066A20
        100BB08B6CE9A023500D01309C0251005D20101AB003D77008257007277007FF
        009D76D319C2901067907FBFA7103BB43D9FE230BD911BDA613E2C221EC0120C
        AE120C97A645E2C9A2F5FF084661C225816399393A90ED4364AFD61EF9D938B8
        F12B460A9AEC012CBFF050774138E1A97807510F56FA353C408B71A0A5024104
        81E00196201033F00F47D00A5C17924F70A6FF50073F3006A5200227600A0281
        373FC40B6BF5A10571A72607050B911609C30B6E9110BDF244E348A33E792CC3
        B2A84A125D2F420BB2F19D7E639022B59905614BA6F29D2A35319A4A2CE405A3
        06544D84836FDB71107040038C700976800532900CD80008C8800C6C06002A48
        ABB60A0379C007BA7AA61AC00AAC700235E00EE050010281671932299A8410CC
        8A6D707910D5A30F0A630C7093108A33243A525DFBD045B8C42CDB3A65C03410
        BBA0461BA59EE2D9A448FFA9A3F5233FEA0A59B702A4A5C62C83854B23B3A2C4
        728E1C51200B903C9C600771B009012B10A0B00C520B8CFF10007BB00779F004
        03518866C0023F500AAEF0A684200803F113CCA88C209A7F1D5B10A4E42F7D09
        0C09614C2FB2394A1245291B3FCC32B45E52B3DD3A6AA1E33EC6719528825EDF
        2974B1B4B3EF456EADD477C8221E6D5490B6510C90836809C106767009042001
        8942044FFB0FDB00007047B54790094FF00046B0B59F6006D7700225D0090A80
        080A405570D12F1B7A1025C7B108210B70910BDB630B9C7810B5F050AE924B41
        69579B738EC5B13330772CAF36B81B136A4162A4BE64AE336A51845333BB8053
        4F025397150C40A25919FF1326C5702405114DA8F99F08810DFA4A0004100744
        5004A9C00C13F80F1A00053300A1FF008847B0BF4A28106600ACA8800AE0F007
        8A700506112A160017FA50A705610D26279304A15542D10469E16DCFB54BDBC5
        B33B228FA1A339750599CB2B941A63B3D43B3147522BD40B1B2E525F5C62B42D
        7A6E3B7A5ED9012433332527335105B40F382526F4FA0F622001D820099C4004
        02603600107E1490C45CB707E8770A69B07E5D50929F20023F00B17F50013540
        08146B106B45149AA4AC9E7B6D46485578E3C586D939E40578D0A26444CBBCEC
        E133343A1C8807AF334AB849399AA5E624D4FB990FC45053F24BCBC1504C32B7
        88D54B12E48E05A1060CFF70009C20030270436E99C41400067CF0001A600474
        09C5528C09ABF00EA6D0BA82700F8860C006810160E7C519B21076A3C0447177
        07719531D55842CAC1FBD839E3896E15C5C773CB1E06311E4EA6CBA4CA630291
        3E88D5947A471DB77132E631342E929E02710044400491E406D6400FD6606703
        61040F50005048100EFB03AE800A25200815A008709A1055E5C5F8A4721C5210
        BC8021AC4C14BF3B11C5EB333ACAB7E206659B03CCF0A96AFD3C732B9557AE72
        0BF606C734024508D10F04EDBD0AB128442005CAE00906B00C50000330F00067
        D0BF05110049700898F0034A70024A5003882008E9300FAA7CCA418101BCA0D2
        5EAC0F1542BB9E31CFF4FF0C40C6AB1092E9CC34FB0FD74ACBB56C64FFFCC22B
        250B8345BE0421748BCB38322A51B4100CB4406A05A1019BD0A5502500060003
        14705B7BC00799F00004710524F00AD7E00DA3A004E0000E25400888E00282C0
        01A48CCEACA149BDA0BB9A6401FDE21665DC0B2B3714C0E0CA13B1CC14E11B80
        6D1052B61185BD10838D1EB4400BBF00CB1C110B3795101A40045D0A001A107E
        A070065000067B607EA76004DCFC0428F009F8F003D7A004A3800A9550098830
        051A900F1C90086ECD10380014BAD004CFA90BC6D00199A40F1F8201415150BD
        AD725C858AC68D8A94BD0096FD0F6770033710047910712390812840025A3B06
        DEF00398500A257002EAB55009A2400EE5FC0FB29D082ED010BC40BB6ED10B49
        A40BAB31D77BE62FC17D8DC75DDFC6ED036BB0DC0461007C7004A1700A99A00A
        D57DDD46300AAB50022270052250CE643B10F0C0012E30050E31290ABC97D0C9
        302ABD92F6BDE1F5BD006EA089553B020560040A9B04A2ADB53B10055CC005E0
        40D2884008B16B100A3005E4001122B1975E6C0BC210371CDEE33E4E108FC007
        283092FF60066690E0A8700210FBE34CDEE44EFEE4501EE5523EE5544EE50101
        003B}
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
