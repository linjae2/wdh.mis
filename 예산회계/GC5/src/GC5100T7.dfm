object GC5100S7: TGC5100S7
  Left = 83
  Top = 119
  Width = 1012
  Height = 617
  Caption = 'GC5100S7 '#44228#51221#48324' '#50696#49328#50836#44396#49436' ('#49345#49464')'
  Color = clBtnFace
  Font.Charset = HANGEUL_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = #44404#47548#52404
  Font.Style = []
  OldCreateOrder = False
  Scaled = False
  PixelsPerInch = 96
  TextHeight = 13
  object QuickRep1: TQuickRep
    Left = 7
    Top = 12
    Width = 1123
    Height = 794
    Frame.Color = clBlack
    Frame.DrawTop = False
    Frame.DrawBottom = False
    Frame.DrawLeft = False
    Frame.DrawRight = False
    BeforePrint = QuickRep1BeforePrint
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
      70.000000000000000000
      80.000000000000000000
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
    PrintIfEmpty = False
    ReportTitle = #50696#49328#50836#44396#49436
    SnapToGrid = True
    Units = Native
    Zoom = 100
    PrevFormStyle = fsNormal
    PreviewInitialState = wsNormal
    object DBand1: TQRBand
      Left = 26
      Top = 179
      Width = 1066
      Height = 40
      Frame.Color = clBlack
      Frame.DrawTop = False
      Frame.DrawBottom = True
      Frame.DrawLeft = False
      Frame.DrawRight = False
      Frame.Style = psDot
      AlignToBottom = False
      BeforePrint = DBand1BeforePrint
      Color = clWhite
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        105.833333333333300000
        2820.458333333333000000)
      BandType = rbDetail
      object QRDBText2: TQRDBText
        Left = 1
        Top = 1
        Width = 108
        Height = 36
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          95.250000000000000000
          2.645833333333333000
          2.645833333333333000
          285.750000000000000000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = 8421631
        DataSet = CDSet1
        DataField = 'luSEMOK'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        Transparent = True
        WordWrap = True
        FontSize = 9
      end
      object QRDBText12: TQRDBText
        Left = 1
        Top = 1
        Width = 108
        Height = 36
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          95.250000000000000000
          2.645833333333333000
          2.645833333333333000
          285.750000000000000000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = 65408
        DataSet = CDSet1
        DataField = 'luMOK'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        Transparent = True
        WordWrap = True
        FontSize = 9
      end
      object QRDBText23: TQRDBText
        Left = 112
        Top = 3
        Width = 65
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          296.333333333333400000
          7.937500000000000000
          171.979166666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = 13303754
        DataSet = CDSet3
        DataField = 'PRE_ALLO_MONY'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548#52404
        Font.Style = []
        Mask = '#,##0;'#9651'#,##0'
        ParentFont = False
        Transparent = True
        WordWrap = True
        FontSize = 8
      end
      object QRShape30: TQRShape
        Left = 634
        Top = 0
        Width = 1
        Height = 40
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          105.833333333333300000
          1677.458333333333000000
          0.000000000000000000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRShape24: TQRShape
        Left = 110
        Top = 0
        Width = 1
        Height = 40
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          105.833333333333300000
          291.041666666666700000
          0.000000000000000000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRShape28: TQRShape
        Left = 565
        Top = 0
        Width = 1
        Height = 40
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          105.833333333333300000
          1494.895833333333000000
          0.000000000000000000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRShape26: TQRShape
        Left = 338
        Top = 0
        Width = 1
        Height = 40
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          105.833333333333300000
          894.291666666666800000
          0.000000000000000000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRDBText7: TQRDBText
        Left = 340
        Top = 3
        Width = 65
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          899.583333333333400000
          7.937500000000000000
          171.979166666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'REQ_MONY'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548#52404
        Font.Style = []
        Mask = '#,##0;'#9651'#,##0'
        ParentFont = False
        Transparent = True
        WordWrap = True
        FontSize = 8
      end
      object QRDBText5: TQRDBText
        Left = 112
        Top = 3
        Width = 65
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          296.333333333333400000
          7.937500000000000000
          171.979166666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'PRE_ALLO_MONY'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548#52404
        Font.Style = []
        Mask = '#,##0;'#9651'#,##0'
        ParentFont = False
        Transparent = True
        WordWrap = True
        FontSize = 8
      end
      object QRExpr8: TQRExpr
        Left = 567
        Top = 3
        Width = 65
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          1500.187500000000000000
          7.937500000000000000
          171.979166666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548#52404
        Font.Style = []
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = True
        Transparent = True
        WordWrap = True
        Expression = 'REQ_MONY-PRE_ALLO_MONY'
        Mask = '#,##0;'#9651'#,##0'
        FontSize = 8
      end
      object QRDBText10: TQRDBText
        Left = 636
        Top = 1
        Width = 155
        Height = 37
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          97.895833333333340000
          1682.750000000000000000
          2.645833333333333000
          410.104166666666800000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'CHG_RSN'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        Transparent = True
        WordWrap = True
        FontSize = 8
      end
      object QRShape18: TQRShape
        Left = 793
        Top = 0
        Width = 1
        Height = 40
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          105.833333333333300000
          2098.145833333333000000
          0.000000000000000000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRShape20: TQRShape
        Left = 861
        Top = 0
        Width = 1
        Height = 40
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          105.833333333333300000
          2278.062500000000000000
          0.000000000000000000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRShape23: TQRShape
        Left = 929
        Top = 0
        Width = 1
        Height = 40
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          105.833333333333300000
          2457.979166666667000000
          0.000000000000000000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRShape25: TQRShape
        Left = 997
        Top = 0
        Width = 1
        Height = 40
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          105.833333333333300000
          2637.895833333333000000
          0.000000000000000000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRDBText1: TQRDBText
        Left = 795
        Top = 3
        Width = 65
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          2103.437500000000000000
          7.937500000000000000
          171.979166666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'REQ_Q1'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548#52404
        Font.Style = []
        Mask = '#,##0;'#9651'#,##0'
        ParentFont = False
        Transparent = True
        WordWrap = True
        FontSize = 8
      end
      object QRDBText6: TQRDBText
        Left = 863
        Top = 3
        Width = 65
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          2283.354166666667000000
          7.937500000000000000
          171.979166666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'REQ_Q2'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548#52404
        Font.Style = []
        Mask = '#,##0;'#9651'#,##0'
        ParentFont = False
        Transparent = True
        WordWrap = True
        FontSize = 8
      end
      object QRDBText8: TQRDBText
        Left = 999
        Top = 3
        Width = 65
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          2643.187500000000000000
          7.937500000000000000
          171.979166666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'REQ_Q4'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548#52404
        Font.Style = []
        Mask = '#,##0;'#9651'#,##0'
        ParentFont = False
        Transparent = True
        WordWrap = True
        FontSize = 8
      end
      object QRDBText14: TQRDBText
        Left = 931
        Top = 3
        Width = 65
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          2463.270833333333000000
          7.937500000000000000
          171.979166666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'REQ_Q3'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548#52404
        Font.Style = []
        Mask = '#,##0;'#9651'#,##0'
        ParentFont = False
        Transparent = True
        WordWrap = True
        FontSize = 8
      end
      object QRShape16: TQRShape
        Left = 179
        Top = 0
        Width = 1
        Height = 40
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          105.833333333333300000
          473.604166666666700000
          0.000000000000000000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRDBText3: TQRDBText
        Left = 182
        Top = 1
        Width = 155
        Height = 37
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          97.895833333333340000
          481.541666666666700000
          2.645833333333333000
          410.104166666666800000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'PRE_COMMENTS'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        Transparent = True
        WordWrap = True
        FontSize = 8
      end
      object QRShape39: TQRShape
        Left = 407
        Top = 0
        Width = 1
        Height = 40
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          105.833333333333300000
          1076.854166666667000000
          0.000000000000000000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRDBText4: TQRDBText
        Left = 409
        Top = 1
        Width = 155
        Height = 37
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          97.895833333333340000
          1082.145833333333000000
          2.645833333333333000
          410.104166666666800000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'COMMENTS'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        Transparent = True
        WordWrap = True
        FontSize = 8
      end
      object QRDBText20: TQRDBText
        Left = 182
        Top = 1
        Width = 155
        Height = 37
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          97.895833333333340000
          481.541666666666700000
          2.645833333333333000
          410.104166666666800000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = 13303754
        DataSet = CDSet3
        DataField = 'PRE_COMMENTS'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        Transparent = True
        WordWrap = True
        FontSize = 8
      end
      object QRDBText21: TQRDBText
        Left = 409
        Top = 1
        Width = 155
        Height = 37
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          97.895833333333340000
          1082.145833333333000000
          2.645833333333333000
          410.104166666666800000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = 13303754
        DataSet = CDSet3
        DataField = 'COMMENTS'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        Transparent = True
        WordWrap = True
        FontSize = 8
      end
      object QRDBText22: TQRDBText
        Left = 636
        Top = 1
        Width = 155
        Height = 37
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          97.895833333333340000
          1682.750000000000000000
          2.645833333333333000
          410.104166666666800000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = 13303754
        DataSet = CDSet3
        DataField = 'CHG_RSN'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        Transparent = True
        WordWrap = True
        FontSize = 8
      end
      object QRDBText24: TQRDBText
        Left = 340
        Top = 3
        Width = 65
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          899.583333333333400000
          7.937500000000000000
          171.979166666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = 13303754
        DataSet = CDSet3
        DataField = 'REQ_MONY'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548#52404
        Font.Style = []
        Mask = '#,##0;'#9651'#,##0'
        ParentFont = False
        Transparent = True
        WordWrap = True
        FontSize = 8
      end
      object QRDBText11: TQRDBText
        Left = 4
        Top = 3
        Width = 44
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          10.583333333333330000
          7.937500000000000000
          116.416666666666700000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'COST_UNT'
        Transparent = True
        WordWrap = True
        FontSize = 9
      end
      object QRDBText13: TQRDBText
        Left = 3
        Top = 21
        Width = 104
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          7.937500000000000000
          55.562500000000000000
          275.166666666666700000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'LuCOST_UNT'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        Transparent = True
        WordWrap = True
        FontSize = 8
      end
    end
    object SBand1: TQRBand
      Left = 26
      Top = 259
      Width = 1066
      Height = 20
      Frame.Color = clBlack
      Frame.DrawTop = False
      Frame.DrawBottom = True
      Frame.DrawLeft = False
      Frame.DrawRight = False
      AlignToBottom = False
      BeforePrint = SBand1BeforePrint
      Color = 15658734
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        52.916666666666670000
        2820.458333333333000000)
      BandType = rbGroupFooter
      object QRShape15: TQRShape
        Left = 110
        Top = 0
        Width = 1
        Height = 21
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          55.562500000000000000
          291.041666666666700000
          0.000000000000000000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRShape17: TQRShape
        Left = 338
        Top = 0
        Width = 1
        Height = 21
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          55.562500000000000000
          894.291666666666800000
          0.000000000000000000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRLabel21: TQRLabel
        Left = 81
        Top = 2
        Width = 25
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          214.312500000000000000
          5.291666666666667000
          66.145833333333340000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #49548#44228
        Color = clWhite
        Transparent = True
        WordWrap = True
        FontSize = 9
      end
      object QRShape19: TQRShape
        Left = 565
        Top = 0
        Width = 1
        Height = 21
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          55.562500000000000000
          1494.895833333333000000
          0.000000000000000000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRShape21: TQRShape
        Left = 634
        Top = 0
        Width = 1
        Height = 21
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          55.562500000000000000
          1677.458333333333000000
          0.000000000000000000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRShape33: TQRShape
        Left = 793
        Top = 0
        Width = 1
        Height = 21
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          55.562500000000000000
          2098.145833333333000000
          0.000000000000000000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRShape47: TQRShape
        Left = 179
        Top = 0
        Width = 1
        Height = 21
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          55.562500000000000000
          473.604166666666700000
          0.000000000000000000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRShape52: TQRShape
        Left = 407
        Top = 0
        Width = 1
        Height = 21
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          55.562500000000000000
          1076.854166666667000000
          0.000000000000000000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRExpr19: TQRExpr
        Left = 112
        Top = 3
        Width = 65
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          296.333333333333400000
          7.937500000000000000
          171.979166666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548#52404
        Font.Style = []
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = True
        Transparent = True
        WordWrap = True
        Expression = 'SUM(CDSet1.S_PRE_ALLO_MONY)'
        Mask = '#,##0;'#9651'#,##0'
        FontSize = 8
      end
      object QRExpr20: TQRExpr
        Left = 340
        Top = 3
        Width = 65
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          899.583333333333400000
          7.937500000000000000
          171.979166666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548#52404
        Font.Style = []
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = True
        Transparent = True
        WordWrap = True
        Expression = 'sum(CDSet1.S_REQ_MONY)'
        Mask = '#,##0;'#9651'#,##0'
        FontSize = 8
      end
      object QRExpr21: TQRExpr
        Left = 567
        Top = 3
        Width = 65
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          1500.187500000000000000
          7.937500000000000000
          171.979166666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548#52404
        Font.Style = []
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = True
        Transparent = True
        WordWrap = True
        Expression = 'SUM(CDSet1.S_REQ_MONY-CDSet1.S_PRE_ALLO_MONY)'
        Mask = '#,##0;'#9651'#,##0'
        FontSize = 8
      end
      object QRExpr26: TQRExpr
        Left = 795
        Top = 3
        Width = 65
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          2103.437500000000000000
          7.937500000000000000
          171.979166666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548#52404
        Font.Style = []
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = True
        Transparent = True
        WordWrap = True
        Expression = 'SUM(CDSet1.S_REQ_Q1)'
        Mask = '#,##0;'#9651'#,##0'
        FontSize = 8
      end
      object QRExpr27: TQRExpr
        Left = 863
        Top = 3
        Width = 65
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          2283.354166666667000000
          7.937500000000000000
          171.979166666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548#52404
        Font.Style = []
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = True
        Transparent = True
        WordWrap = True
        Expression = 'SUM(CDSet1.S_REQ_Q2)'
        Mask = '#,##0;'#9651'#,##0'
        FontSize = 8
      end
      object QRExpr28: TQRExpr
        Left = 931
        Top = 3
        Width = 65
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          2463.270833333333000000
          7.937500000000000000
          171.979166666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548#52404
        Font.Style = []
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = True
        Transparent = True
        WordWrap = True
        Expression = 'SUM(CDSet1.S_REQ_Q3)'
        Mask = '#,##0;'#9651'#,##0'
        FontSize = 8
      end
      object QRExpr29: TQRExpr
        Left = 999
        Top = 3
        Width = 65
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          2643.187500000000000000
          7.937500000000000000
          171.979166666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548#52404
        Font.Style = []
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = True
        Transparent = True
        WordWrap = True
        Expression = 'SUM(CDSet1.S_REQ_Q4)'
        Mask = '#,##0;'#9651'#,##0'
        FontSize = 8
      end
      object QRShape22: TQRShape
        Left = 861
        Top = 0
        Width = 1
        Height = 20
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          52.916666666666660000
          2278.062500000000000000
          0.000000000000000000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRShape29: TQRShape
        Left = 929
        Top = 0
        Width = 1
        Height = 20
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          52.916666666666660000
          2457.979166666667000000
          0.000000000000000000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRShape31: TQRShape
        Left = 997
        Top = 0
        Width = 1
        Height = 20
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          52.916666666666660000
          2637.895833333333000000
          0.000000000000000000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRDBText9: TQRDBText
        Left = 2
        Top = 3
        Width = 77
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          5.291666666666667000
          7.937500000000000000
          203.729166666666700000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'LuACCT_CD'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        Transparent = True
        WordWrap = True
        FontSize = 9
      end
    end
    object PageFooterBand1: TQRBand
      Left = 26
      Top = 299
      Width = 1066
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
        2820.458333333333000000)
      BandType = rbPageFooter
      object QRSysData3: TQRSysData
        Left = 939
        Top = 2
        Width = 127
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          2484.437500000000000000
          5.291666666666667000
          336.020833333333400000)
        Alignment = taRightJustify
        AlignToBand = True
        AutoSize = True
        Color = clWhite
        Data = qrsDateTime
        Text = #52636#47141#51068#49884': '
        Transparent = False
        FontSize = 9
      end
      object QRLabel45: TQRLabel
        Left = 0
        Top = 2
        Width = 61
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
          161.395833333333300000)
        Alignment = taLeftJustify
        AlignToBand = True
        AutoSize = True
        AutoStretch = False
        Caption = '<GC5100S7>'
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 9
      end
    end
    object SBand2: TQRBand
      Left = 26
      Top = 279
      Width = 1066
      Height = 20
      Frame.Color = clBlack
      Frame.DrawTop = True
      Frame.DrawBottom = True
      Frame.DrawLeft = False
      Frame.DrawRight = False
      AlignToBottom = False
      Color = 15658734
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        52.916666666666670000
        2820.458333333333000000)
      BandType = rbSummary
      object QRShape50: TQRShape
        Left = 110
        Top = 0
        Width = 1
        Height = 21
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          55.562500000000000000
          291.041666666666700000
          0.000000000000000000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRShape46: TQRShape
        Left = 338
        Top = 0
        Width = 1
        Height = 21
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          55.562500000000000000
          894.291666666666800000
          0.000000000000000000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRShape51: TQRShape
        Left = 565
        Top = 0
        Width = 1
        Height = 21
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          55.562500000000000000
          1494.895833333333000000
          0.000000000000000000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRShape49: TQRShape
        Left = 634
        Top = 0
        Width = 1
        Height = 21
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          55.562500000000000000
          1677.458333333333000000
          0.000000000000000000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRLabel50: TQRLabel
        Left = 80
        Top = 2
        Width = 25
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          211.666666666666700000
          5.291666666666667000
          66.145833333333340000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #49548#44228
        Color = clWhite
        Transparent = True
        WordWrap = True
        FontSize = 9
      end
      object QRShape27: TQRShape
        Left = 793
        Top = 0
        Width = 1
        Height = 21
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          55.562500000000000000
          2098.145833333333000000
          0.000000000000000000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRShape45: TQRShape
        Left = 179
        Top = 0
        Width = 1
        Height = 21
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          55.562500000000000000
          473.604166666666700000
          0.000000000000000000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRShape48: TQRShape
        Left = 407
        Top = 0
        Width = 1
        Height = 21
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          55.562500000000000000
          1076.854166666667000000
          0.000000000000000000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRExpr16: TQRExpr
        Left = 567
        Top = 3
        Width = 65
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          1500.187500000000000000
          7.937500000000000000
          171.979166666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548#52404
        Font.Style = []
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = True
        Transparent = True
        WordWrap = True
        Expression = 'SUM(CDSet1.S_REQ_MONY-CDSet1.S_PRE_ALLO_MONY)'
        Mask = '#,##0;'#9651'#,##0'
        FontSize = 8
      end
      object QRExpr17: TQRExpr
        Left = 340
        Top = 3
        Width = 65
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          899.583333333333400000
          7.937500000000000000
          171.979166666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548#52404
        Font.Style = []
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = True
        Transparent = True
        WordWrap = True
        Expression = 'SUM(CDSet1.S_REQ_MONY)'
        Mask = '#,##0;'#9651'#,##0'
        FontSize = 8
      end
      object QRExpr18: TQRExpr
        Left = 112
        Top = 3
        Width = 65
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          296.333333333333400000
          7.937500000000000000
          171.979166666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548#52404
        Font.Style = []
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = True
        Transparent = True
        WordWrap = True
        Expression = 'SUM(CDSet1.S_PRE_ALLO_MONY)'
        Mask = '#,##0;'#9651'#,##0'
        FontSize = 8
      end
      object QRExpr22: TQRExpr
        Left = 795
        Top = 3
        Width = 65
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          2103.437500000000000000
          7.937500000000000000
          171.979166666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548#52404
        Font.Style = []
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = True
        Transparent = True
        WordWrap = True
        Expression = 'SUM(CDSet1.S_REQ_Q1)'
        Mask = '#,##0;'#9651'#,##0'
        FontSize = 8
      end
      object QRExpr23: TQRExpr
        Left = 863
        Top = 3
        Width = 65
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          2283.354166666667000000
          7.937500000000000000
          171.979166666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548#52404
        Font.Style = []
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = True
        Transparent = True
        WordWrap = True
        Expression = 'SUM(CDSet1.S_REQ_Q2)'
        Mask = '#,##0;'#9651'#,##0'
        FontSize = 8
      end
      object QRExpr24: TQRExpr
        Left = 931
        Top = 3
        Width = 65
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          2463.270833333333000000
          7.937500000000000000
          171.979166666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548#52404
        Font.Style = []
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = True
        Transparent = True
        WordWrap = True
        Expression = 'SUM(CDSet1.S_REQ_Q3)'
        Mask = '#,##0;'#9651'#,##0'
        FontSize = 8
      end
      object QRExpr25: TQRExpr
        Left = 999
        Top = 3
        Width = 65
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          2643.187500000000000000
          7.937500000000000000
          171.979166666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548#52404
        Font.Style = []
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = True
        Transparent = True
        WordWrap = True
        Expression = 'SUM(CDSet1.S_REQ_Q4)'
        Mask = '#,##0;'#9651'#,##0'
        FontSize = 8
      end
      object QRShape5: TQRShape
        Left = 861
        Top = 0
        Width = 1
        Height = 20
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          52.916666666666660000
          2278.062500000000000000
          0.000000000000000000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRShape7: TQRShape
        Left = 929
        Top = 0
        Width = 1
        Height = 20
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          52.916666666666660000
          2457.979166666667000000
          0.000000000000000000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRShape13: TQRShape
        Left = 997
        Top = 0
        Width = 1
        Height = 20
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          52.916666666666660000
          2637.895833333333000000
          0.000000000000000000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
    end
    object QRSubDetail1: TQRSubDetail
      Left = 26
      Top = 219
      Width = 1066
      Height = 40
      Frame.Color = clGray
      Frame.DrawTop = False
      Frame.DrawBottom = True
      Frame.DrawLeft = False
      Frame.DrawRight = False
      Frame.Style = psDot
      AlignToBottom = False
      BeforePrint = QRSubDetail1BeforePrint
      Color = clWhite
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        105.833333333333300000
        2820.458333333333000000)
      Master = QuickRep1
      DataSet = CDSet3
      PrintBefore = False
      PrintIfEmpty = True
      object QRShape11: TQRShape
        Left = 338
        Top = 0
        Width = 1
        Height = 40
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          105.833333333333300000
          894.291666666666800000
          0.000000000000000000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRShape9: TQRShape
        Left = 110
        Top = 0
        Width = 1
        Height = 40
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          105.833333333333300000
          291.041666666666700000
          0.000000000000000000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRDBText15: TQRDBText
        Left = 112
        Top = 3
        Width = 66
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          296.333333333333400000
          7.937500000000000000
          174.625000000000000000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet3
        DataField = 'PRE_ALLO_MONY'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 6250335
        Font.Height = -11
        Font.Name = #44417#49436#52404
        Font.Style = []
        Mask = '#,##0;'#9651'#,##0'
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object QRDBText17: TQRDBText
        Left = 340
        Top = 3
        Width = 66
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          899.583333333333400000
          7.937500000000000000
          174.625000000000000000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet3
        DataField = 'REQ_MONY'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 6250335
        Font.Height = -11
        Font.Name = #44417#49436#52404
        Font.Style = []
        Mask = '#,##0;'#9651'#,##0'
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object QRShape14: TQRShape
        Left = 634
        Top = 0
        Width = 1
        Height = 40
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          105.833333333333300000
          1677.458333333333000000
          0.000000000000000000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRDBText19: TQRDBText
        Left = 636
        Top = 1
        Width = 155
        Height = 37
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          97.895833333333340000
          1682.750000000000000000
          2.645833333333333000
          410.104166666666800000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet3
        DataField = 'CHG_RSN'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object QRShape40: TQRShape
        Left = 179
        Top = 0
        Width = 1
        Height = 40
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          105.833333333333300000
          473.604166666666700000
          0.000000000000000000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRDBText16: TQRDBText
        Left = 182
        Top = 1
        Width = 155
        Height = 37
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          97.895833333333340000
          481.541666666666700000
          2.645833333333333000
          410.104166666666800000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet3
        DataField = 'PRE_COMMENTS'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object QRShape41: TQRShape
        Left = 407
        Top = 0
        Width = 1
        Height = 40
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          105.833333333333300000
          1076.854166666667000000
          0.000000000000000000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRDBText18: TQRDBText
        Left = 409
        Top = 1
        Width = 155
        Height = 37
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          97.895833333333340000
          1082.145833333333000000
          2.645833333333333000
          410.104166666666800000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet3
        DataField = 'COMMENTS'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object QRLabel11: TQRLabel
        Left = 93
        Top = 2
        Width = 13
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          246.062500000000000000
          5.291666666666667000
          34.395833333333340000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #8251
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 9
      end
      object QRShape54: TQRShape
        Left = 793
        Top = 0
        Width = 1
        Height = 40
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          105.833333333333300000
          2098.145833333333000000
          0.000000000000000000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRShape42: TQRShape
        Left = 565
        Top = 0
        Width = 1
        Height = 40
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          105.833333333333300000
          1494.895833333333000000
          0.000000000000000000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object qrlbl_seq1: TQRLabel
        Left = 182
        Top = 1
        Width = 13
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          481.541666666666700000
          2.645833333333333000
          34.395833333333340000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #9312
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        Transparent = True
        WordWrap = True
        FontSize = 8
      end
      object qrlbl_seq2: TQRLabel
        Left = 409
        Top = 1
        Width = 13
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          1082.145833333333000000
          2.645833333333333000
          34.395833333333340000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #9312
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        Transparent = True
        WordWrap = True
        FontSize = 8
      end
    end
    object QRBand5: TQRBand
      Left = 26
      Top = 38
      Width = 1066
      Height = 76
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
        201.083333333333300000
        2820.458333333333000000)
      BandType = rbColumnHeader
      object QRLabel1: TQRLabel
        Left = 518
        Top = 2
        Width = 166
        Height = 22
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = True
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          58.208333333333340000
          1370.541666666667000000
          5.291666666666667000
          439.208333333333400000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #45380#46020' '#50696#49328#50836#44396#49436
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -21
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 16
      end
      object QRSysData2: TQRSysData
        Left = 969
        Top = 61
        Width = 97
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          2563.812500000000000000
          161.395833333333300000
          256.645833333333400000)
        Alignment = taRightJustify
        AlignToBand = True
        AutoSize = True
        Color = clWhite
        Data = qrsPageNumber
        Text = 'PAGE NO :'
        Transparent = False
        FontSize = 9
      end
      object qrlbl_YR: TQRLabel
        Left = 464
        Top = 2
        Width = 55
        Height = 22
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = True
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          58.208333333333340000
          1227.666666666667000000
          5.291666666666667000
          145.520833333333300000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = '2000'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -21
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 16
      end
      object QRLabel22: TQRLabel
        Left = 987
        Top = 48
        Width = 79
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          2611.437500000000000000
          127.000000000000000000
          209.020833333333300000)
        Alignment = taRightJustify
        AlignToBand = True
        AutoSize = True
        AutoStretch = False
        Caption = '('#45800#50948' : '#52380#50896')'
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 9
      end
      object qrlbl_BudCDNM1: TQRLabel
        Left = 5
        Top = 58
        Width = 208
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          13.229166666666670000
          153.458333333333300000
          550.333333333333400000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #50696#49328#54200#49457#44396#48516
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 9
      end
    end
    object ChildBand2: TQRChildBand
      Left = 26
      Top = 114
      Width = 1066
      Height = 40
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
        105.833333333333300000
        2820.458333333333000000)
      ParentBand = QRBand5
      object QRShape44: TQRShape
        Left = 179
        Top = 20
        Width = 1
        Height = 21
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          55.562500000000000000
          473.604166666666700000
          52.916666666666660000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRShape2: TQRShape
        Left = 110
        Top = 1
        Width = 1
        Height = 42
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          111.125000000000000000
          291.041666666666700000
          2.645833333333333000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRShape10: TQRShape
        Left = 565
        Top = 0
        Width = 1
        Height = 43
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          112.447916666666700000
          1494.895833333333000000
          0.000000000000000000
          3.307291666666666000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRShape12: TQRShape
        Left = 634
        Top = 0
        Width = 1
        Height = 43
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          112.447916666666700000
          1676.796875000000000000
          0.000000000000000000
          3.307291666666666000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRLabel8: TQRLabel
        Left = 207
        Top = 5
        Width = 25
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          547.687500000000000000
          13.229166666666670000
          66.145833333333340000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #50696#49328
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
      object QRLabel9: TQRLabel
        Left = 232
        Top = 5
        Width = 31
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          613.833333333333400000
          13.229166666666670000
          82.020833333333340000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = '( A )'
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
      object QRLabel13: TQRLabel
        Left = 439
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
          1161.520833333333000000
          13.229166666666670000
          66.145833333333340000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #50836#44396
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
      object QRLabel14: TQRLabel
        Left = 466
        Top = 5
        Width = 31
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          1232.958333333333000000
          13.229166666666670000
          82.020833333333340000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = '( B )'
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
      object QRLabel17: TQRLabel
        Left = 590
        Top = 5
        Width = 25
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          1561.041666666667000000
          13.229166666666670000
          66.145833333333340000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #51613#44048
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
      object QRLabel18: TQRLabel
        Left = 578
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
          1529.291666666667000000
          58.208333333333340000
          113.770833333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = '(B - A)'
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
      object QRLabel20: TQRLabel
        Left = 692
        Top = 14
        Width = 49
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          1830.916666666667000000
          37.041666666666670000
          129.645833333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #51613#44048#49324#50976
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
      object qrlbl_pre: TQRLabel
        Left = 180
        Top = 5
        Width = 25
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          476.250000000000000000
          13.229166666666670000
          66.145833333333340000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = '1999'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        OnPrint = qrlbl_prePrint
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 9
      end
      object qrlbl_yr1: TQRLabel
        Left = 412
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
          1090.083333333333000000
          13.229166666666670000
          66.145833333333340000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = '2000'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        OnPrint = qrlbl_yr1Print
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 9
      end
      object QRShape1: TQRShape
        Left = 793
        Top = 0
        Width = 1
        Height = 40
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          105.833333333333300000
          2096.822916666667000000
          0.000000000000000000
          3.307291666666666000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRLabel7: TQRLabel
        Left = 883
        Top = 5
        Width = 91
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          2336.270833333333000000
          13.229166666666670000
          240.770833333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #48516#44592#48324' '#50696#49328#50836#44396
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
      object QRLabel10: TQRLabel
        Left = 811
        Top = 22
        Width = 31
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          2145.770833333333000000
          58.208333333333340000
          82.020833333333340000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = '1'#48516#44592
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
      object QRLabel12: TQRLabel
        Left = 880
        Top = 22
        Width = 31
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          2328.333333333333000000
          58.208333333333340000
          82.020833333333340000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = '2'#48516#44592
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
      object QRLabel15: TQRLabel
        Left = 949
        Top = 22
        Width = 31
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          2510.895833333333000000
          58.208333333333340000
          82.020833333333340000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = '3'#48516#44592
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
      object QRLabel16: TQRLabel
        Left = 1017
        Top = 22
        Width = 31
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          2690.812500000000000000
          58.208333333333340000
          82.020833333333340000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = '4'#48516#44592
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
      object QRShape37: TQRShape
        Left = 110
        Top = 20
        Width = 456
        Height = 1
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          2.645833333333333000
          291.041666666666700000
          52.916666666666660000
          1206.500000000000000000)
        Shape = qrsHorLine
        VertAdjust = 0
      end
      object QRLabel2: TQRLabel
        Left = 133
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
          351.895833333333400000
          58.208333333333340000
          66.145833333333340000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #44552#50529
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
      object QRShape38: TQRShape
        Left = 338
        Top = 0
        Width = 1
        Height = 40
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          105.833333333333300000
          892.968750000000000000
          0.000000000000000000
          3.307291666666666000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRLabel6: TQRLabel
        Left = 362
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
          957.791666666666700000
          58.208333333333340000
          66.145833333333340000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #44552#50529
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
      object QRLabel3: TQRLabel
        Left = 248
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
          656.166666666666700000
          58.208333333333340000
          66.145833333333340000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #45236#50669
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
      object QRShape55: TQRShape
        Left = 407
        Top = 20
        Width = 1
        Height = 21
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          55.562500000000000000
          1076.854166666667000000
          52.916666666666660000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRLabel5: TQRLabel
        Left = 472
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
          1248.833333333333000000
          58.208333333333340000
          66.145833333333340000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #45236#50669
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
      object QRShape3: TQRShape
        Left = 793
        Top = 20
        Width = 273
        Height = 1
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          2.645833333333333000
          2098.145833333333000000
          52.916666666666660000
          722.312500000000000000)
        Shape = qrsHorLine
        VertAdjust = 0
      end
      object QRShape4: TQRShape
        Left = 861
        Top = 20
        Width = 1
        Height = 20
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          52.916666666666660000
          2278.062500000000000000
          52.916666666666660000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRShape6: TQRShape
        Left = 929
        Top = 20
        Width = 1
        Height = 20
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          52.916666666666660000
          2457.979166666667000000
          52.916666666666660000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRShape8: TQRShape
        Left = 997
        Top = 20
        Width = 1
        Height = 20
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          52.916666666666660000
          2637.895833333333000000
          52.916666666666660000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRLabel49: TQRLabel
        Left = 39
        Top = 14
        Width = 25
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          103.187500000000000000
          37.041666666666670000
          66.145833333333340000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #48512#49436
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
    end
    object QRGroup3: TQRGroup
      Left = 26
      Top = 154
      Width = 1066
      Height = 25
      Frame.Color = clBlack
      Frame.DrawTop = False
      Frame.DrawBottom = True
      Frame.DrawLeft = False
      Frame.DrawRight = False
      AlignToBottom = False
      BeforePrint = QRGroup3BeforePrint
      Color = 15658734
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        66.145833333333340000
        2820.458333333333000000)
      Expression = 'CDSet1.ACCT_CD3'
      FooterBand = SBand1
      Master = QuickRep1
      ReprintOnNewPage = False
      object QRLabel19: TQRLabel
        Left = 4
        Top = 5
        Width = 105
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          10.583333333333330000
          13.229166666666670000
          277.812500000000000000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #44228#51221#44284#47785'('#48372#51312'):'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = True
        WordWrap = True
        FontSize = 9
      end
      object QRDBtxtMOK: TQRDBText
        Left = 113
        Top = 5
        Width = 163
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          298.979166666666700000
          13.229166666666670000
          431.270833333333400000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'luMOK'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = True
        WordWrap = False
        FontSize = 9
      end
      object QRDBtxtSEMOK: TQRDBText
        Left = 279
        Top = 5
        Width = 177
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          738.187500000000000000
          13.229166666666670000
          468.312500000000100000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'luSEMOK'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = True
        WordWrap = False
        FontSize = 9
      end
      object QRDBtxtBOJO: TQRDBText
        Left = 460
        Top = 5
        Width = 170
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          1217.083333333333000000
          13.229166666666670000
          449.791666666666700000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'luBOJO'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = True
        WordWrap = False
        FontSize = 9
      end
    end
  end
  object CDSet1: TADOQuery
    Connection = GC7DMS.ADOConnection1
    AfterScroll = CDSet1AfterScroll
    Parameters = <>
    SQL.Strings = (
      ' SELECT'
      
        ' CC.COST_UNT ,CC.HOSPI    ,AA.ACCT_CD, CC.BUD_CD   ,CC.BUD_SEQNO' +
        ','
      
        ' MAX(CASE WHEN AA.IN_ACCT_YN = '#39'Y'#39' THEN AA.ACCT_CD ELSE '#39#39' END) ' +
        'AS ACCT_CD3,'
      
        ' MAX(BB.ACCT3 ) ACCTCDGROUP, MAX(AA.LEVL) LEVL, MAX(AA.IN_ACCT_Y' +
        'N) IN_ACCT_YN,'
      
        ' MAX(CC.COMMENTS ) COMMENTS,MAX(CC.PRE_COMMENTS) PRE_COMMENTS,MA' +
        'X(CC.CHG_RSN ) CHG_RSN,MAX(CC.CTRL_RSN) CTRL_RSN,'
      '          SUM(CC.PRE_ALLO_MONY) AS PRE_ALLO_MONY,'
      '          SUM(CC.REQ_MONY) AS REQ_MONY,'
      '          SUM(CC.CTRL_MONY) AS CTRL_MONY,'
      '          SUM(CC.ALLO_MONY) AS ALLO_MONY,'
      '          SUM(CC.REQ_Q1) AS REQ_Q1,'
      '          SUM(CC.REQ_Q2) AS REQ_Q2,'
      '          SUM(CC.REQ_Q3) AS REQ_Q3,'
      '          SUM(CC.REQ_Q4) AS REQ_Q4,'
      '          SUM(CC.BASE_BUD) AS BASE_BUD,'
      '          SUM(CC.ALLO_Q1) AS ALLO_Q1,'
      '          SUM(CC.ALLO_Q2) AS ALLO_Q2,'
      '          SUM(CC.ALLO_Q3) AS ALLO_Q3,'
      '          SUM(CC.ALLO_Q4) AS ALLO_Q4,'
      '          SUM(CC.ALLO_Q5) AS ALLO_Q5,'
      '          SUM(CC.PRE_ALLO_MONY) AS S_PRE_ALLO_MONY,'
      '          SUM(CC.REQ_MONY) AS S_REQ_MONY,'
      '          SUM(CC.CTRL_MONY) AS S_CTRL_MONY,'
      '          SUM(CC.ALLO_MONY) AS S_ALLO_MONY,'
      '          SUM(CC.REQ_Q1) AS S_REQ_Q1,'
      '          SUM(CC.REQ_Q2) AS S_REQ_Q2,'
      '          SUM(CC.REQ_Q3) AS S_REQ_Q3,'
      '          SUM(CC.REQ_Q4) AS S_REQ_Q4,'
      '          SUM(CC.BASE_BUD) AS S_BASE_BUD,'
      '          SUM(CC.ALLO_Q1) AS S_ALLO_Q1,'
      '          SUM(CC.ALLO_Q2) AS S_ALLO_Q2,'
      '          SUM(CC.ALLO_Q3) AS S_ALLO_Q3,'
      '          SUM(CC.ALLO_Q4) AS S_ALLO_Q4,'
      '          SUM(CC.ALLO_Q5) AS S_ALLO_Q5'
      '     FROM GCCACCTT AA, GCCACCTT_CON BB, ('
      
        ' SELECT C.COST_UNT                                      COST_UNT' +
        ' ,'
      
        '        C.HOSPI                                         HOSPI   ' +
        ' ,'
      
        '        C.ACCT_CD                                       ACCT_CD ' +
        ' ,'
      
        '        C.BUD_CD                                        BUD_CD  ' +
        ' ,'
      
        '        CONVERT(VARCHAR(4), C.BUD_SEQNO)                BUD_SEQN' +
        'O,'
      '        ISNULL(C.COMMENTS,'#39#39')                         COMMENTS ,'
      
        '        ISNULL(C.PRE_COMMENTS,'#39#39')                     PRE_COMMEN' +
        'TS,'
      '        ISNULL(C.CHG_RSN,'#39#39')                          CHG_RSN  ,'
      '        ISNULL(C.CTRL_RSN,'#39#39')                         CTRL_RSN ,'
      
        '        FLOOR(ISNULL(C.PRE_ALLO_MONY /1000, 0)) * (CASE WHEN A.B' +
        'UD_CD = '#39'1'#39' AND A.CD_YN = '#39'D'#39' THEN -1 ELSE 1 END) PRE_ALLO_MONY,'
      
        '        FLOOR(ISNULL(C.REQ_MONY /1000, 0)) * (CASE WHEN A.BUD_CD' +
        ' = '#39'1'#39' AND A.CD_YN = '#39'D'#39' THEN -1 ELSE 1 END) REQ_MONY ,'
      
        '        FLOOR(ISNULL(C.CTRL_MONY/1000, 0)) * (CASE WHEN A.BUD_CD' +
        ' = '#39'1'#39' AND A.CD_YN = '#39'D'#39' THEN -1 ELSE 1 END) CTRL_MONY,'
      
        '        FLOOR(ISNULL(C.ALLO_MONY/1000, 0)) * (CASE WHEN A.BUD_CD' +
        ' = '#39'1'#39' AND A.CD_YN = '#39'D'#39' THEN -1 ELSE 1 END) ALLO_MONY,'
      
        '        FLOOR(ISNULL(C.Q1/1000, 0)) * (CASE WHEN A.BUD_CD = '#39'1'#39' ' +
        'AND A.CD_YN = '#39'D'#39' THEN -1 ELSE 1 END) REQ_Q1   ,'
      
        '        FLOOR(ISNULL(C.Q2/1000, 0)) * (CASE WHEN A.BUD_CD = '#39'1'#39' ' +
        'AND A.CD_YN = '#39'D'#39' THEN -1 ELSE 1 END) REQ_Q2   ,'
      
        '        FLOOR(ISNULL(C.Q3/1000, 0)) * (CASE WHEN A.BUD_CD = '#39'1'#39' ' +
        'AND A.CD_YN = '#39'D'#39' THEN -1 ELSE 1 END) REQ_Q3   ,'
      
        '        FLOOR(ISNULL(C.Q4/1000, 0)) * (CASE WHEN A.BUD_CD = '#39'1'#39' ' +
        'AND A.CD_YN = '#39'D'#39' THEN -1 ELSE 1 END) REQ_Q4   ,'
      
        '        FLOOR(ISNULL(B.BASE_BUD/1000, 0)) * (CASE WHEN A.BUD_CD ' +
        '= '#39'1'#39' AND A.CD_YN = '#39'D'#39' THEN -1 ELSE 1 END) BASE_BUD ,'
      
        '        FLOOR(ISNULL(B.Q1/1000, 0)) * (CASE WHEN A.BUD_CD = '#39'1'#39' ' +
        'AND A.CD_YN = '#39'D'#39' THEN -1 ELSE 1 END) ALLO_Q1  ,'
      
        '        FLOOR(ISNULL(B.Q2/1000, 0)) * (CASE WHEN A.BUD_CD = '#39'1'#39' ' +
        'AND A.CD_YN = '#39'D'#39' THEN -1 ELSE 1 END) ALLO_Q2  ,'
      
        '        FLOOR(ISNULL(B.Q3/1000, 0)) * (CASE WHEN A.BUD_CD = '#39'1'#39' ' +
        'AND A.CD_YN = '#39'D'#39' THEN -1 ELSE 1 END) ALLO_Q3  ,'
      
        '        FLOOR(ISNULL(B.Q4/1000, 0)) * (CASE WHEN A.BUD_CD = '#39'1'#39' ' +
        'AND A.CD_YN = '#39'D'#39' THEN -1 ELSE 1 END) ALLO_Q4  ,'
      
        '        FLOOR(ISNULL(B.Q5/1000, 0)) * (CASE WHEN A.BUD_CD = '#39'1'#39' ' +
        'AND A.CD_YN = '#39'D'#39' THEN -1 ELSE 1 END) ALLO_Q5'
      '   FROM GCCACCTT A,'
      '       (SELECT COST_UNT                    COST_UNT,'
      '               ACCT_CD                     ACCT_CD ,'
      '                HOSPI                       HOSPI,'
      '               BUD_CD                      BUD_CD  ,'
      '               BUD_SEQNO                   BUD_SEQNO,'
      '               SUM(ISNULL(BASE_BUD,0))     BASE_BUD,'
      
        '               SUM(CASE FLOOR((CONVERT(NUMERIC,FIS_MONTH)-1)/3)*' +
        '3+1 WHEN 1  THEN ISNULL(BASE_BUD,0) ELSE 0 END) Q1,'
      
        '               SUM(CASE FLOOR((CONVERT(NUMERIC,FIS_MONTH)-1)/3)*' +
        '3+1 WHEN 4  THEN ISNULL(BASE_BUD,0) ELSE 0 END) Q2,'
      
        '               SUM(CASE FLOOR((CONVERT(NUMERIC,FIS_MONTH)-1)/3)*' +
        '3+1 WHEN 7  THEN ISNULL(BASE_BUD,0) ELSE 0 END) Q3,'
      
        '               SUM(CASE FLOOR((CONVERT(NUMERIC,FIS_MONTH)-1)/3)*' +
        '3+1 WHEN 10 THEN ISNULL(BASE_BUD,0) ELSE 0 END) Q4,'
      
        '               SUM(CASE FIS_MONTH WHEN '#39'99'#39' THEN ISNULL(BASE_BUD' +
        ',0) ELSE 0 END) Q5'
      '          FROM GCBGEXTT'
      '         WHERE FIS_YR       = '#39'2006'#39
      '           AND COST_UNT  LIKE '#39'22BB%'#39
      '           AND ACCT_CD   LIKE '#39'%'#39
      '           AND BUD_CD    LIKE '#39'4%'#39
      
        '         GROUP BY FIS_YR,COST_UNT,ACCT_CD,BUD_CD,BUD_SEQNO,HOSPI' +
        ' ) B,'
      '       (SELECT COST_UNT        COST_UNT,'
      '               ACCT_CD         ACCT_CD ,'
      '              HOSPI           HOSPI,'
      '               BUD_CD          BUD_CD  ,'
      '               BUD_SEQNO       BUD_SEQNO,'
      
        '               MAX(CASE FIS_YR WHEN '#39'2006'#39' THEN COMMENTS  ELSE n' +
        'ull       END)    COMMENTS,'
      
        '               MAX(CASE FIS_YR WHEN '#39'2006'#39' THEN null      ELSE C' +
        'OMMENTS   END)    PRE_COMMENTS,'
      
        '               MAX(CASE FIS_YR WHEN '#39'2006'#39' THEN CHG_RSN   ELSE n' +
        'ull       END)    CHG_RSN ,'
      
        '               MAX(CASE FIS_YR WHEN '#39'2006'#39' THEN CTRL_RSN  ELSE n' +
        'ull       END)    CTRL_RSN,'
      
        '               SUM(CASE FIS_YR WHEN '#39'2006'#39' THEN ISNULL(REQ_MONY,' +
        '0)  ELSE 0 END)   REQ_MONY,'
      
        '               SUM(CASE FIS_YR WHEN '#39'2006'#39' THEN ISNULL(CTRL_MONY' +
        ',0) ELSE 0 END)   CTRL_MONY,'
      
        '               SUM(CASE FIS_YR WHEN '#39'2006'#39' THEN (CASE ACT_STEP W' +
        'HEN '#39'1'#39' THEN 0 ELSE ISNULL(ALLO_MONY,0) END) ELSE 0 END) ALLO_MO' +
        'NY,'
      
        '               SUM(CASE FIS_YR WHEN '#39'2006'#39' THEN 0 ELSE (CASE ACT' +
        '_STEP WHEN '#39'1'#39' THEN 0 ELSE ISNULL(ALLO_MONY,0) END )END) PRE_ALL' +
        'O_MONY,'
      
        '               SUM(CASE FIS_YR WHEN '#39'2006'#39' THEN ISNULL(Q1,0) ELS' +
        'E 0 END)  Q1,'
      
        '               SUM(CASE FIS_YR WHEN '#39'2006'#39' THEN ISNULL(Q2,0) ELS' +
        'E 0 END)  Q2,'
      
        '               SUM(CASE FIS_YR WHEN '#39'2006'#39' THEN ISNULL(Q3,0) ELS' +
        'E 0 END)  Q3,'
      
        '               SUM(CASE FIS_YR WHEN '#39'2006'#39' THEN ISNULL(Q4,0) ELS' +
        'E 0 END)  Q4'
      '          FROM GCBGBGTT  A'
      '         WHERE FIS_YR    IN ('#39'2006'#39', '#39'2005'#39' )'
      '           AND COST_UNT  LIKE  '#39'22BB%'#39
      '           AND ACCT_CD   LIKE  '#39'%'#39
      '           AND ACT_STEP  LIKE  '#39'%'#39
      '           AND BUD_CD    LIKE  '#39'4%'#39
      
        '           AND COST_UNT IN (SELECT COST_UNT FROM GCBGBGTT WHERE ' +
        'FIS_YR IN ('#39'2006'#39','#39'2005'#39'))'
      
        '         GROUP BY COST_UNT, ACCT_CD, BUD_CD, BUD_SEQNO, HOSPI ) ' +
        'C'
      ' WHERE C.COST_UNT  *= B.COST_UNT'
      '   AND C.ACCT_CD   *= B.ACCT_CD'
      '   AND C.HOSPI     *= B.HOSPI'
      '   AND C.BUD_CD    *= B.BUD_CD'
      '   AND C.BUD_SEQNO *= B.BUD_SEQNO'
      '   AND C.ACCT_CD    = A.ACCT_CD'
      ' ) CC'
      
        ' WHERE AA.ACCT_CD in (BB.ACCT0, BB.ACCT1,BB.ACCT2, BB.ACCT3,BB.A' +
        'CCT4, BB.ACCT5)'
      '   AND AA.LEVL >= 3'
      '   AND BB.ACCT_CD = CC.ACCT_CD'
      
        ' GROUP BY AA.ACCT_CD,AA.ACCT_NM,AA.LEVL,CC.COST_UNT ,CC.HOSPI   ' +
        ' ,CC.HOSPI   ,CC.BUD_CD   ,CC.BUD_SEQNO'
      ' ORDER BY AA.ACCT_CD, CC.COST_UNT')
    Left = 159
    Top = 46
    object CDSet1LuBUD_CD: TStringField
      DisplayLabel = #54200#49457#44396#48516
      DisplayWidth = 8
      FieldKind = fkLookup
      FieldName = 'LuBUD_CD'
      LookupDataSet = GC7DMS.CDSet03
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'BUD_CD'
      LookupCache = True
      Lookup = True
    end
    object CDSet1LuCOST_UNT: TStringField
      DisplayLabel = #48512' '#49436' '#47749
      DisplayWidth = 10
      FieldKind = fkLookup
      FieldName = 'LuCOST_UNT'
      LookupDataSet = GC7DMS.CDSetCU
      LookupKeyFields = 'DEPT_CD'
      LookupResultField = 'DEPT_NM'
      KeyFields = 'COST_UNT'
      LookupCache = True
      Lookup = True
    end
    object CDSet1LuACCT_CD: TStringField
      DisplayLabel = #44228#51221#47749
      FieldKind = fkLookup
      FieldName = 'LuACCT_CD'
      LookupDataSet = GC7DMS.CDSET_ACBUD
      LookupKeyFields = 'ACCT_CD'
      LookupResultField = 'ACCT_NM'
      KeyFields = 'ACCT_CD'
      LookupCache = True
      Size = 50
      Lookup = True
    end
    object CDSet1luAcctGroup: TStringField
      FieldKind = fkLookup
      FieldName = 'luAcctGroup'
      LookupDataSet = GC7DMS.CDSET_ACBUD
      LookupKeyFields = 'ACCT_CD'
      LookupResultField = 'ACCT_NM'
      KeyFields = 'ACCTCDGROUP'
      LookupCache = True
      Lookup = True
    end
    object CDSet1COST_UNT: TStringField
      FieldName = 'COST_UNT'
      Size = 5
    end
    object CDSet1HOSPI: TStringField
      FieldName = 'HOSPI'
      Size = 1
    end
    object CDSet1ACCT_CD: TStringField
      FieldName = 'ACCT_CD'
      Size = 9
    end
    object CDSet1BUD_CD: TStringField
      FieldName = 'BUD_CD'
      Size = 1
    end
    object CDSet1BUD_SEQNO: TStringField
      FieldName = 'BUD_SEQNO'
      Size = 4
    end
    object CDSet1COMMENTS: TStringField
      FieldName = 'COMMENTS'
      Size = 200
    end
    object CDSet1PRE_COMMENTS: TStringField
      FieldName = 'PRE_COMMENTS'
      Size = 200
    end
    object CDSet1CHG_RSN: TStringField
      FieldName = 'CHG_RSN'
      Size = 100
    end
    object CDSet1CTRL_RSN: TStringField
      FieldName = 'CTRL_RSN'
      Size = 200
    end
    object CDSet1PRE_ALLO_MONY: TBCDField
      FieldName = 'PRE_ALLO_MONY'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 13
    end
    object CDSet1REQ_MONY: TBCDField
      FieldName = 'REQ_MONY'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 13
    end
    object CDSet1CTRL_MONY: TBCDField
      FieldName = 'CTRL_MONY'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 13
    end
    object CDSet1ALLO_MONY: TBCDField
      FieldName = 'ALLO_MONY'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 13
    end
    object CDSet1REQ_Q1: TBCDField
      FieldName = 'REQ_Q1'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 13
    end
    object CDSet1REQ_Q2: TBCDField
      FieldName = 'REQ_Q2'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 13
    end
    object CDSet1REQ_Q3: TBCDField
      FieldName = 'REQ_Q3'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 13
    end
    object CDSet1REQ_Q4: TBCDField
      FieldName = 'REQ_Q4'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 13
    end
    object CDSet1BASE_BUD: TBCDField
      FieldName = 'BASE_BUD'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 13
    end
    object CDSet1ALLO_Q1: TBCDField
      FieldName = 'ALLO_Q1'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 13
    end
    object CDSet1ALLO_Q2: TBCDField
      FieldName = 'ALLO_Q2'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 13
    end
    object CDSet1ALLO_Q3: TBCDField
      FieldName = 'ALLO_Q3'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 13
    end
    object CDSet1ALLO_Q4: TBCDField
      FieldName = 'ALLO_Q4'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 13
    end
    object CDSet1ALLO_Q5: TBCDField
      FieldName = 'ALLO_Q5'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 13
    end
    object CDSet1ACCTCDGROUP: TStringField
      FieldName = 'ACCTCDGROUP'
      Size = 9
    end
    object CDSet1LEVL: TIntegerField
      FieldName = 'LEVL'
    end
    object CDSet1IN_ACCT_YN: TStringField
      FieldName = 'IN_ACCT_YN'
      Size = 1
    end
    object CDSet1S_PRE_ALLO_MONY: TBCDField
      FieldName = 'S_PRE_ALLO_MONY'
      Precision = 32
      Size = 0
    end
    object CDSet1S_REQ_MONY: TBCDField
      FieldName = 'S_REQ_MONY'
      Precision = 32
      Size = 0
    end
    object CDSet1S_CTRL_MONY: TBCDField
      FieldName = 'S_CTRL_MONY'
      Precision = 32
      Size = 0
    end
    object CDSet1S_ALLO_MONY: TBCDField
      FieldName = 'S_ALLO_MONY'
      Precision = 32
      Size = 0
    end
    object CDSet1S_REQ_Q1: TBCDField
      FieldName = 'S_REQ_Q1'
      Precision = 32
      Size = 0
    end
    object CDSet1S_REQ_Q2: TBCDField
      FieldName = 'S_REQ_Q2'
      Precision = 32
      Size = 0
    end
    object CDSet1S_REQ_Q3: TBCDField
      FieldName = 'S_REQ_Q3'
      Precision = 32
      Size = 0
    end
    object CDSet1S_REQ_Q4: TBCDField
      FieldName = 'S_REQ_Q4'
      Precision = 32
      Size = 0
    end
    object CDSet1S_BASE_BUD: TBCDField
      FieldName = 'S_BASE_BUD'
      Precision = 32
      Size = 0
    end
    object CDSet1S_ALLO_Q1: TBCDField
      FieldName = 'S_ALLO_Q1'
      Precision = 32
      Size = 0
    end
    object CDSet1S_ALLO_Q2: TBCDField
      FieldName = 'S_ALLO_Q2'
      Precision = 32
      Size = 0
    end
    object CDSet1S_ALLO_Q3: TBCDField
      FieldName = 'S_ALLO_Q3'
      Precision = 32
      Size = 0
    end
    object CDSet1S_ALLO_Q4: TBCDField
      FieldName = 'S_ALLO_Q4'
      Precision = 32
      Size = 0
    end
    object CDSet1S_ALLO_Q5: TBCDField
      FieldName = 'S_ALLO_Q5'
      Precision = 32
      Size = 0
    end
    object CDSet1ACCT_CD3: TStringField
      FieldName = 'ACCT_CD3'
      Size = 9
    end
    object CDSet1luMOK: TStringField
      FieldKind = fkLookup
      FieldName = 'luMOK'
      LookupDataSet = GC5101S.CDSetAcctLevel
      LookupKeyFields = 'ACCT_CD'
      LookupResultField = 'MOK'
      KeyFields = 'ACCT_CD'
      Lookup = True
    end
    object CDSet1luSEMOK: TStringField
      FieldKind = fkLookup
      FieldName = 'luSEMOK'
      LookupDataSet = GC5101S.CDSetAcctLevel
      LookupKeyFields = 'ACCT_CD'
      LookupResultField = 'SEMOK'
      KeyFields = 'ACCT_CD'
      Lookup = True
    end
    object CDSet1luBOJO: TStringField
      FieldKind = fkLookup
      FieldName = 'luBOJO'
      LookupDataSet = GC5101S.CDSetAcctLevel
      LookupKeyFields = 'ACCT_CD'
      LookupResultField = 'BOJO'
      KeyFields = 'ACCT_CD'
      Lookup = True
    end
  end
  object CDSet3: TADOQuery
    Connection = GC7DMS.ADOConnection1
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT A.HOSPI                  HOSPI,'
      
        '       CASE WHEN A.FIS_YR = '#39'2005'#39' THEN '#39#39' ELSE A.COMMENTS END  ' +
        '            PRE_COMMENTS,'
      
        '       CASE WHEN A.FIS_YR = '#39'2005'#39' THEN A.COMMENTS ELSE '#39#39' END  ' +
        '            COMMENTS,'
      
        '       CASE WHEN A.FIS_YR = '#39'2005'#39' THEN 0 ELSE FLOOR(A.REQ_MONY/' +
        '1000) END'
      
        '       * (CASE WHEN C.BUD_CD = '#39'1'#39' AND C.CD_YN = '#39'D'#39' THEN -1 ELS' +
        'E 1 END)                       PRE_ALLO_MONY,'
      
        '       CASE WHEN A.FIS_YR = '#39'2005'#39' THEN FLOOR(A.REQ_MONY/1000) E' +
        'LSE 0 END'
      
        '       * (CASE WHEN C.BUD_CD = '#39'1'#39' AND C.CD_YN = '#39'D'#39' THEN -1 ELS' +
        'E 1 END)                       REQ_MONY,'
      
        '       CASE WHEN A.FIS_YR = '#39'2005'#39' THEN A.CHG_RSN ELSE '#39#39' END   ' +
        '            CHG_RSN'
      '  FROM GCBGBGDT A, GCCACCTT C'
      ' WHERE 1=0')
    Left = 222
    Top = 47
    object CDSet3HOSPI: TStringField
      FieldName = 'HOSPI'
      Size = 1
    end
    object CDSet3REQ_MONY: TBCDField
      FieldName = 'REQ_MONY'
      DisplayFormat = '#,##0'
      Precision = 27
      Size = 0
    end
    object CDSet3CHG_RSN: TStringField
      FieldName = 'CHG_RSN'
      Size = 100
    end
    object CDSet3COMMENTS: TStringField
      FieldName = 'COMMENTS'
      Size = 200
    end
    object CDSet3PRE_COMMENTS: TStringField
      FieldName = 'PRE_COMMENTS'
      Size = 200
    end
    object CDSet3PRE_ALLO_MONY: TBCDField
      FieldName = 'PRE_ALLO_MONY'
      Precision = 32
      Size = 0
    end
  end
end
