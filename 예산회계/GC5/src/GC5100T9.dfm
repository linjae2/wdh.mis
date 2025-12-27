object GC5100S9: TGC5100S9
  Left = 245
  Top = 269
  Width = 1012
  Height = 617
  Caption = 'GC5100S9 '#50696#49328#50836#44396#49436' ('#51204#45380#45824#48708')'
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
    Left = 1
    Top = 13
    Width = 1123
    Height = 794
    Frame.Color = clBlack
    Frame.DrawTop = False
    Frame.DrawBottom = False
    Frame.DrawLeft = False
    Frame.DrawRight = False
    DataSet = CDSet1
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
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
      Top = 195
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
      object QRShape30: TQRShape
        Left = 657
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
          1738.312500000000000000
          0.000000000000000000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRDBText10: TQRDBText
        Left = 659
        Top = 1
        Width = 200
        Height = 34
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          89.958333333333340000
          1743.604166666667000000
          2.645833333333333000
          529.166666666666700000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = 15395562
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
      object QRDBText6: TQRDBText
        Left = 863
        Top = 1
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
          2.645833333333333000
          171.979166666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = 15395562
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
      object QRDBText14: TQRDBText
        Left = 931
        Top = 1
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
          2.645833333333333000
          171.979166666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = 15395562
        DataSet = CDSet1
        DataField = 'REMD_MONY'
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
      object QRShape1: TQRShape
        Left = 248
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
          656.166666666666700000
          0.000000000000000000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRDBText1: TQRDBText
        Left = 250
        Top = 1
        Width = 200
        Height = 34
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          89.958333333333340000
          661.458333333333400000
          2.645833333333333000
          529.166666666666700000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = 15395562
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
      object QRShape2: TQRShape
        Left = 453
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
          1198.562500000000000000
          0.000000000000000000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRShape5: TQRShape
        Left = 521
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
          1378.479166666667000000
          0.000000000000000000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRShape7: TQRShape
        Left = 589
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
          1558.395833333333000000
          0.000000000000000000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRDBText2: TQRDBText
        Left = 455
        Top = 1
        Width = 65
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          1203.854166666667000000
          2.645833333333333000
          171.979166666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = 15395562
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
      object QRDBText4: TQRDBText
        Left = 523
        Top = 1
        Width = 65
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          1383.770833333333000000
          2.645833333333333000
          171.979166666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = 15395562
        DataSet = CDSet1
        DataField = 'PRE_USED_MONY'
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
        Left = 3
        Top = 1
        Width = 38
        Height = 34
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          89.958333333333340000
          7.937500000000000000
          2.645833333333333000
          100.541666666666700000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = 15395562
        DataSet = CDSet1
        DataField = 'ACCT_CD0'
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
      object QRShape17: TQRShape
        Left = 44
        Top = 0
        Width = 1
        Height = 43
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          113.770833333333300000
          116.416666666666700000
          0.000000000000000000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRShape18: TQRShape
        Left = 112
        Top = 0
        Width = 1
        Height = 43
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          113.770833333333300000
          296.333333333333400000
          0.000000000000000000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRShape19: TQRShape
        Left = 180
        Top = 0
        Width = 1
        Height = 43
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          113.770833333333300000
          476.250000000000000000
          0.000000000000000000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRDBText7: TQRDBText
        Left = 48
        Top = 1
        Width = 63
        Height = 34
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          89.958333333333340000
          127.000000000000000000
          2.645833333333333000
          166.687500000000000000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = True
        Color = 15395562
        DataSet = CDSet1
        DataField = 'ACCT_CD1'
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
      object QRDBText9: TQRDBText
        Left = 115
        Top = 1
        Width = 63
        Height = 34
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          89.958333333333340000
          304.270833333333400000
          2.645833333333333000
          166.687500000000000000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = True
        Color = 15395562
        DataSet = CDSet1
        DataField = 'ACCT_CD2'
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
        Left = 184
        Top = 1
        Width = 63
        Height = 34
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          89.958333333333340000
          486.833333333333400000
          2.645833333333333000
          166.687500000000000000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = True
        Color = 15395562
        DataSet = CDSet1
        DataField = 'ACCT_CD3'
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
      object QRExpr1: TQRExpr
        Left = 591
        Top = 1
        Width = 64
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          1563.687500000000000000
          2.645833333333333000
          169.333333333333300000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548#52404
        Font.Style = []
        Color = 15395562
        ParentFont = False
        ResetAfterPrint = False
        Transparent = True
        WordWrap = True
        Expression = 'CDSet1.PRE_ALLO_MONY - CDSet1.PRE_USED_MONY'
        Mask = '#,##0;'#9651'#,##0'
        FontSize = 8
      end
      object QRExpr2: TQRExpr
        Left = 1000
        Top = 1
        Width = 64
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          2645.833333333333000000
          2.645833333333333000
          169.333333333333300000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548#52404
        Font.Style = []
        Color = 15395562
        ParentFont = False
        ResetAfterPrint = False
        Transparent = True
        WordWrap = True
        Expression = '0'
        Mask = '#,##0;'#9651'#,##0'
        FontSize = 8
      end
    end
    object PageFooterBand1: TQRBand
      Left = 26
      Top = 274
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
        FontSize = 8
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
        Caption = '<GC5100S9>'
        Color = clWhite
        Transparent = False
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
        Left = 513
        Top = 2
        Width = 177
        Height = 22
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = True
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          58.208333333333340000
          1357.312500000000000000
          5.291666666666667000
          468.312500000000000000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = ' '#45380#46020' '#50696#49328#50836#44396#49436
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -21
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        Transparent = True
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
        FontSize = 8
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
        Alignment = taRightJustify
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
        Transparent = True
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
        FontSize = 8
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
      Color = 15395562
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        105.833333333333300000
        2820.458333333333000000)
      ParentBand = QRBand5
      object QRShape12: TQRShape
        Left = 657
        Top = 0
        Width = 1
        Height = 43
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          113.770833333333300000
          1738.312500000000000000
          0.000000000000000000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRLabel8: TQRLabel
        Left = 455
        Top = 5
        Width = 25
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          1203.854166666667000000
          13.229166666666670000
          66.145833333333340000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #45380#46020
        Color = 15395562
        Transparent = True
        WordWrap = True
        FontSize = 8
      end
      object QRLabel13: TQRLabel
        Left = 888
        Top = 5
        Width = 25
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          2349.500000000000000000
          13.229166666666670000
          66.145833333333340000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #45380#46020
        Color = 15395562
        Transparent = True
        WordWrap = True
        FontSize = 8
      end
      object QRLabel20: TQRLabel
        Left = 744
        Top = 22
        Width = 25
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          1968.500000000000000000
          58.208333333333340000
          66.145833333333340000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #45236#50669
        Color = 15395562
        Transparent = True
        WordWrap = True
        FontSize = 8
      end
      object qrlbl_pre: TQRLabel
        Left = 428
        Top = 5
        Width = 25
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          1132.416666666667000000
          13.229166666666670000
          66.145833333333340000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = '1999'
        Color = 15395562
        OnPrint = qrlbl_prePrint
        Transparent = True
        WordWrap = True
        FontSize = 8
      end
      object qrlbl_yr1: TQRLabel
        Left = 859
        Top = 5
        Width = 25
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          2272.770833333333000000
          13.229166666666670000
          66.145833333333340000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = '2000'
        Color = 15395562
        OnPrint = qrlbl_yr1Print
        Transparent = True
        WordWrap = True
        FontSize = 8
      end
      object QRLabel12: TQRLabel
        Left = 862
        Top = 23
        Width = 67
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          2280.708333333333000000
          60.854166666666670000
          177.270833333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #50696#49328#50836#44396'(B)'
        Color = 15395562
        Transparent = True
        WordWrap = True
        FontSize = 8
      end
      object QRLabel15: TQRLabel
        Left = 937
        Top = 23
        Width = 55
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          2479.145833333333000000
          60.854166666666670000
          145.520833333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #52264#51060'(B-A)'
        Color = 15395562
        Transparent = True
        WordWrap = True
        FontSize = 8
      end
      object QRLabel16: TQRLabel
        Left = 1013
        Top = 23
        Width = 37
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          2680.229166666667000000
          60.854166666666670000
          97.895833333333330000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #51312#51221#50529
        Color = 15395562
        Transparent = True
        WordWrap = True
        FontSize = 8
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
        Left = 4
        Top = 14
        Width = 37
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          10.583333333333330000
          37.041666666666670000
          97.895833333333330000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #44288#183#54637
        Color = 15395562
        Transparent = True
        WordWrap = True
        FontSize = 8
      end
      object QRShape9: TQRShape
        Left = 248
        Top = 0
        Width = 1
        Height = 43
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          113.770833333333300000
          656.166666666666700000
          0.000000000000000000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRLabel3: TQRLabel
        Left = 350
        Top = 23
        Width = 25
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          926.041666666666700000
          60.854166666666670000
          66.145833333333340000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #45236#50669
        Color = 15395562
        Transparent = True
        WordWrap = True
        FontSize = 8
      end
      object QRLabel4: TQRLabel
        Left = 466
        Top = 23
        Width = 43
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          1232.958333333333000000
          60.854166666666670000
          113.770833333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #50696#49328'(A)'
        Color = 15395562
        Transparent = True
        WordWrap = True
        FontSize = 8
      end
      object QRLabel5: TQRLabel
        Left = 522
        Top = 23
        Width = 67
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          1381.125000000000000000
          60.854166666666670000
          177.270833333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #51665#54665'(1~6'#50900')'
        Color = 15395562
        Transparent = True
        WordWrap = True
        FontSize = 8
      end
      object QRLabel6: TQRLabel
        Left = 612
        Top = 23
        Width = 25
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          1619.250000000000000000
          60.854166666666670000
          66.145833333333340000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #51092#50529
        Color = 15395562
        Transparent = True
        WordWrap = True
        FontSize = 8
      end
      object QRShape10: TQRShape
        Left = 248
        Top = 20
        Width = 818
        Height = 1
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          2.645833333333333000
          656.166666666666700000
          52.916666666666660000
          2164.291666666667000000)
        Shape = qrsHorLine
        VertAdjust = 0
      end
      object QRShape11: TQRShape
        Left = 453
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
          1198.562500000000000000
          52.916666666666660000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRShape13: TQRShape
        Left = 521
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
          1378.479166666667000000
          52.916666666666660000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRShape14: TQRShape
        Left = 589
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
          1558.395833333333000000
          52.916666666666660000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRShape3: TQRShape
        Left = 44
        Top = 0
        Width = 1
        Height = 43
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          113.770833333333300000
          116.416666666666700000
          0.000000000000000000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRShape15: TQRShape
        Left = 112
        Top = 0
        Width = 1
        Height = 43
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          113.770833333333300000
          296.333333333333400000
          0.000000000000000000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRShape16: TQRShape
        Left = 180
        Top = 0
        Width = 1
        Height = 43
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          113.770833333333300000
          476.250000000000000000
          0.000000000000000000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRLabel2: TQRLabel
        Left = 48
        Top = 14
        Width = 60
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          127.000000000000000000
          37.041666666666670000
          158.750000000000000000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #47785
        Color = 15395562
        Transparent = True
        WordWrap = True
        FontSize = 8
      end
      object QRLabel7: TQRLabel
        Left = 116
        Top = 14
        Width = 60
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          306.916666666666700000
          37.041666666666670000
          158.750000000000000000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #49464#47785
        Color = 15395562
        Transparent = True
        WordWrap = True
        FontSize = 8
      end
      object QRLabel9: TQRLabel
        Left = 185
        Top = 14
        Width = 60
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          489.479166666666600000
          37.041666666666670000
          158.750000000000000000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #48372#51312#44228#51221
        Color = 15395562
        Transparent = True
        WordWrap = True
        FontSize = 8
      end
    end
    object QRGroup1: TQRGroup
      Left = 26
      Top = 154
      Width = 1066
      Height = 21
      Frame.Color = clBlack
      Frame.DrawTop = False
      Frame.DrawBottom = True
      Frame.DrawLeft = False
      Frame.DrawRight = False
      AlignToBottom = False
      BeforePrint = QRGroup1BeforePrint
      Color = clWhite
      Enabled = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        55.562500000000000000
        2820.458333333333000000)
      Expression = 'CDSet1.ACCT_CD'
      FooterBand = QRBand1
      Master = QuickRep1
      ReprintOnNewPage = False
      object QRLabel11: TQRLabel
        Left = 18
        Top = 3
        Width = 43
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          47.625000000000000000
          7.937500000000000000
          113.770833333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #44228#51221' : '
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object QRDBText8: TQRDBText
        Left = 68
        Top = 3
        Width = 63
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          179.916666666666700000
          7.937500000000000000
          166.687500000000000000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = 15395562
        DataSet = CDSet1
        DataField = 'ACCT_CD'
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
      object QRDBText13: TQRDBText
        Left = 134
        Top = 4
        Width = 43
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          354.541666666666700000
          10.583333333333330000
          113.770833333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Color = 15395562
        DataSet = CDSet1
        DataField = 'ACCT_NM'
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
    end
    object QRBand1: TQRBand
      Left = 26
      Top = 254
      Width = 1066
      Height = 20
      Frame.Color = clBlack
      Frame.DrawTop = False
      Frame.DrawBottom = True
      Frame.DrawLeft = False
      Frame.DrawRight = False
      AlignToBottom = False
      BeforePrint = QRBand1BeforePrint
      Color = 15395562
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        52.916666666666660000
        2820.458333333333000000)
      BandType = rbGroupFooter
      object QRDBText15: TQRDBText
        Left = 252
        Top = 3
        Width = 58
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          666.750000000000000000
          7.937500000000000000
          153.458333333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = 15395562
        DataSet = CDSet2
        DataField = 'ACCT_CD'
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
      object QRDBText16: TQRDBText
        Left = 314
        Top = 3
        Width = 135
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          830.791666666666700000
          7.937500000000000000
          357.187500000000000000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = 15395562
        DataSet = CDSet2
        DataField = 'ACCT_NM'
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
      object QRDBText17: TQRDBText
        Left = 455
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
          1203.854166666667000000
          7.937500000000000000
          171.979166666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = 15395562
        DataSet = CDSet2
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
      object QRDBText18: TQRDBText
        Left = 523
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
          1383.770833333333000000
          7.937500000000000000
          171.979166666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = 15395562
        DataSet = CDSet2
        DataField = 'PRE_USED_MONY'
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
      object QRExpr3: TQRExpr
        Left = 591
        Top = 3
        Width = 64
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          1563.687500000000000000
          7.937500000000000000
          169.333333333333300000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548#52404
        Font.Style = []
        Color = 15395562
        ParentFont = False
        ResetAfterPrint = False
        Transparent = True
        WordWrap = True
        Expression = 'CDSet2.PRE_ALLO_MONY - CDSet2.PRE_USED_MONY'
        Mask = '#,##0;'#9651'#,##0'
        FontSize = 8
      end
      object QRDBText19: TQRDBText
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
        Color = 15395562
        DataSet = CDSet2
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
      object QRDBText20: TQRDBText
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
        Color = 15395562
        DataSet = CDSet2
        DataField = 'REMD_MONY'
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
      object QRShape21: TQRShape
        Left = 657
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
          1738.312500000000000000
          0.000000000000000000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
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
      object QRShape24: TQRShape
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
      object QRShape26: TQRShape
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
      object QRShape27: TQRShape
        Left = 248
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
          656.166666666666700000
          0.000000000000000000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRShape28: TQRShape
        Left = 453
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
          1198.562500000000000000
          0.000000000000000000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRShape29: TQRShape
        Left = 521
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
          1378.479166666667000000
          0.000000000000000000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRShape31: TQRShape
        Left = 589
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
          1558.395833333333000000
          0.000000000000000000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRShape32: TQRShape
        Left = 44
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
          116.416666666666700000
          0.000000000000000000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRShape33: TQRShape
        Left = 112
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
          296.333333333333400000
          0.000000000000000000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRShape34: TQRShape
        Left = 180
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
          476.250000000000000000
          0.000000000000000000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
    end
    object QRGroup2: TQRGroup
      Left = 26
      Top = 175
      Width = 1066
      Height = 20
      Frame.Color = clBlack
      Frame.DrawTop = False
      Frame.DrawBottom = True
      Frame.DrawLeft = False
      Frame.DrawRight = False
      AlignToBottom = False
      BeforePrint = QRGroup2BeforePrint
      Color = 15395562
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        52.916666666666670000
        2820.458333333333000000)
      Expression = 'CDSet1.COST_UNT'
      FooterBand = QRBand2
      Master = QuickRep1
      ReprintOnNewPage = False
      object QRLabel10: TQRLabel
        Left = 4
        Top = 3
        Width = 59
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          10.583333333333330000
          7.937500000000000000
          156.104166666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #48512#49436' : '
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object QRDBText3: TQRDBText
        Left = 127
        Top = 3
        Width = 55
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          336.020833333333400000
          7.937500000000000000
          145.520833333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Color = 15395562
        DataSet = CDSet1
        DataField = 'lu_DeptNM'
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
      object QRDBText12: TQRDBText
        Left = 67
        Top = 3
        Width = 56
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          177.270833333333300000
          7.937500000000000000
          148.166666666666700000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = 15395562
        DataSet = CDSet1
        DataField = 'COST_UNT'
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
    end
    object QRBand2: TQRBand
      Left = 26
      Top = 235
      Width = 1066
      Height = 19
      Frame.Color = clBlack
      Frame.DrawTop = False
      Frame.DrawBottom = True
      Frame.DrawLeft = False
      Frame.DrawRight = False
      AlignToBottom = False
      BeforePrint = QRBand2BeforePrint
      Color = clWhite
      Enabled = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        50.270833333333330000
        2820.458333333333000000)
      BandType = rbGroupFooter
    end
  end
  object CDSet1: TADOQuery
    Connection = GC7DMS.ADOConnection1
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      ' SELECT AA.ACCT_CD,'
      
        '        (CASE WHEN (AA.LEVL >= 4) AND (AA.IN_ACCT_YN = '#39'Y'#39') THEN' +
        ' CC.COST_UNT ELSE '#39#39' END) AS COST_UNT,'
      '        '#39'1'#39' AS SORT,'
      '        0 AS SEQNO,'
      '        RIGHT('#39#12288#12288#12288#12288#12288#39', (AA.LEVL-1) * 2) + AA.ACCT_NM AS ACCT_NM,'
      '        AA.LEVL,'
      
        '        CASE WHEN AA.LEVL < 3 THEN AA.ACCT_CD + '#39' '#39' + AA.ACCT_NM' +
        ' ELSE '#39#39' END AS ACCT_CD0,'
      
        '        CASE WHEN AA.LEVL = 3 THEN AA.ACCT_CD + '#39' '#39' + AA.ACCT_NM' +
        ' ELSE '#39#39' END AS ACCT_CD1,'
      
        '        CASE WHEN AA.LEVL = 4 THEN AA.ACCT_CD + '#39' '#39' + AA.ACCT_NM' +
        ' ELSE '#39#39' END AS ACCT_CD2,'
      
        '        CASE WHEN AA.LEVL > 4 THEN AA.ACCT_CD + '#39' '#39' + AA.ACCT_NM' +
        ' ELSE '#39#39' END AS ACCT_CD3,'
      '        '#39#39' AS PRE_COMMENTS,'
      '        '#39#39' AS COMMENTS,'
      '        SUM(ISNULL(CC.PRE_ALLO_MONY,0)     ) AS PRE_ALLO_MONY,'
      '        SUM(ISNULL(CC.PRE_USED_MONY,0)      ) AS PRE_USED_MONY,'
      '        SUM(ISNULL(CC.REQ_MONY,0)   ) AS REQ_MONY,'
      '        SUM(ISNULL(CC.REMD_MONY,0)   ) AS REMD_MONY'
      '   FROM GCCACCTT AA, GCCACCTT_CON BB,('
      '         SELECT'
      '         MM.COST_UNT,'
      '         MM.ACCT_CD,'
      '         '#39'1'#39' AS SORT,'
      '         0 AS SEQNO,'
      '         '#39#39' AS PRE_COMMENTS,'
      '         '#39#39' AS COMMENTS,'
      '         SUM(ROUND(MM.PRE_ALLO_MONY, 0)) AS PRE_ALLO_MONY,'
      '         SUM(ROUND(MM.PRE_USED_MONY, 0)) AS PRE_USED_MONY,'
      '         SUM(ROUND(MM.REQ_MONY, 0)) AS REQ_MONY,'
      
        '         SUM(ROUND(MM.REQ_MONY, 0) - ROUND(PRE_ALLO_MONY, 0)) AS' +
        ' REMD_MONY'
      '         FROM ('
      '                 SELECT'
      '                         M.COST_UNT,'
      '                         M.ACCT_CD,'
      
        '                         SUM(CASE WHEN M.FIS_YR = '#39'2006'#39' THEN IS' +
        'NULL(M.ALLO_MONY,0) ELSE 0 END) / 1000 AS PRE_ALLO_MONY,'
      '                         0 AS PRE_USED_MONY,'
      
        '                         SUM(CASE WHEN M.FIS_YR = '#39'2005'#39' THEN IS' +
        'NULL(M.REQ_MONY,0) ELSE 0 END) / 1000 AS REQ_MONY'
      '                 FROM GCBGBGTT M'
      '                 WHERE M.FIS_YR IN ('#39'2006'#39','#39'2005'#39')'
      '                 AND M.COST_UNT LIKE '#39'%'#39
      '                 AND M.ACCT_CD LIKE '#39'%'#39
      '                 GROUP BY  M.COST_UNT, M.ACCT_CD'
      '                 UNION ALL'
      '                 SELECT'
      '                         E.COST_UNT,'
      '                         E.ACCT_CD,'
      '                         0 AS PRE_ALLO_MONY,'
      
        '                         SUM(CASE WHEN E.BUD_DTE LIKE '#39'2006%'#39' TH' +
        'EN ISNULL(E.USED_MONY,0) ELSE 0 END) / 1000 AS PRE_USED_MONY,'
      '                         0 AS REQ_MONY'
      '                 FROM GCBGAGRT E'
      '                 WHERE E.FIS_YR IN ('#39'2006'#39','#39'2005'#39')'
      '                 AND E.BUD_DTE LIKE '#39'2006%'#39
      '                 AND E.BUD_DTE <= '#39'20060699'#39
      '                 AND E.COST_UNT LIKE '#39'%'#39
      '                 AND E.ACCT_CD LIKE '#39'%'#39
      '                 GROUP BY  E.COST_UNT, E.ACCT_CD'
      '         )MM'
      '         GROUP BY MM.COST_UNT, MM.ACCT_CD  ) CC'
      
        ' WHERE AA.ACCT_CD in (BB.ACCT0, BB.ACCT1,BB.ACCT2, BB.ACCT3,BB.A' +
        'CCT4, BB.ACCT5)'
      '   AND AA.LEVL <= 4'
      '   AND AA.BUD_CD LIKE '#39'2%'#39
      '   AND BB.ACCT_CD = CC.ACCT_CD'
      ' GROUP BY AA.ACCT_CD,AA.ACCT_NM,AA.LEVL'
      
        '        ,(CASE WHEN (AA.LEVL >= 4) AND (AA.IN_ACCT_YN = '#39'Y'#39') THE' +
        'N CC.COST_UNT ELSE '#39#39' END)'
      ' UNION ALL'
      ' SELECT'
      '         C.ACCT_CD,'
      '         D.COST_UNT,'
      '         '#39'2'#39' AS SORT,'
      '         D.SEQNO,'
      '         '#39#39' AS ACCT_NM,'
      '         9 LEVL,'
      '         '#39#39' AS ACCT_CD0,'
      '         '#39#39' AS ACCT_CD1,'
      '         '#39#39' AS ACCT_CD2,'
      '         '#39#39' AS ACCT_CD3,'
      
        '         MAX(CASE WHEN D.FIS_YR = '#39'2006'#39' THEN D.COMMENTS ELSE '#39#39 +
        ' END) AS PRE_COMMENTS,'
      
        '         MAX(CASE WHEN D.FIS_YR = '#39'2005'#39' THEN D.COMMENTS ELSE '#39#39 +
        ' END) AS COMMENTS,'
      
        '         SUM(CASE WHEN D.FIS_YR = '#39'2006'#39' THEN ROUND(ISNULL(REQ_M' +
        'ONY_T,0)/1000,0) ELSE 0 END) AS REQ_MONY_T,'
      '         0,'
      
        '         SUM(CASE WHEN D.FIS_YR = '#39'2005'#39' THEN ROUND(ISNULL(REQ_M' +
        'ONY,0)/1000,0) ELSE 0 END) AS REQ_MONY,'
      '         0'
      ' FROM GCBGBGDT D, GCCACCTT C'
      ' WHERE D.ACCT_CD = C.ACCT_CD'
      ' AND D.ACCT_CD LIKE '#39'%'#39
      ' AND C.BUD_CD LIKE '#39'2%'#39
      ' AND D.FIS_YR IN ('#39'2006'#39','#39'2005'#39')'
      ' AND D.COST_UNT LIKE '#39'%'#39
      ' GROUP BY D.COST_UNT, C.ACCT_CD, C.LEVL, D.SEQNO'
      ' ORDER BY 1,2,3,4')
    Left = 159
    Top = 48
    object CDSet1ACCT_CD: TStringField
      FieldName = 'ACCT_CD'
      Size = 9
    end
    object CDSet1COST_UNT: TStringField
      FieldName = 'COST_UNT'
      Size = 5
    end
    object CDSet1SORT: TStringField
      FieldName = 'SORT'
      Size = 1
    end
    object CDSet1SEQNO: TBCDField
      FieldName = 'SEQNO'
      Precision = 10
      Size = 0
    end
    object CDSet1ACCT_NM: TStringField
      FieldName = 'ACCT_NM'
      Size = 110
    end
    object CDSet1LEVL: TBCDField
      FieldName = 'LEVL'
      Precision = 10
      Size = 0
    end
    object CDSet1PRE_COMMENTS: TStringField
      FieldName = 'PRE_COMMENTS'
      Size = 200
    end
    object CDSet1COMMENTS: TStringField
      FieldName = 'COMMENTS'
      Size = 200
    end
    object CDSet1PRE_ALLO_MONY: TBCDField
      FieldName = 'PRE_ALLO_MONY'
      Precision = 32
      Size = 13
    end
    object CDSet1PRE_USED_MONY: TBCDField
      FieldName = 'PRE_USED_MONY'
      Precision = 32
      Size = 13
    end
    object CDSet1REQ_MONY: TBCDField
      FieldName = 'REQ_MONY'
      Precision = 32
      Size = 13
    end
    object CDSet1REMD_MONY: TBCDField
      FieldName = 'REMD_MONY'
      Precision = 32
      Size = 13
    end
    object CDSet1ACCT_CD0: TStringField
      FieldName = 'ACCT_CD0'
      Size = 110
    end
    object CDSet1ACCT_CD1: TStringField
      FieldName = 'ACCT_CD1'
      Size = 110
    end
    object CDSet1ACCT_CD2: TStringField
      FieldName = 'ACCT_CD2'
      Size = 110
    end
    object CDSet1ACCT_CD3: TStringField
      FieldName = 'ACCT_CD3'
      Size = 110
    end
    object CDSet1lu_DeptNM: TStringField
      FieldKind = fkLookup
      FieldName = 'lu_DeptNM'
      LookupDataSet = GC7DMS.CDSetCU2
      LookupKeyFields = 'DEPT_CD'
      LookupResultField = 'DEPT_NM'
      KeyFields = 'COST_UNT'
      LookupCache = True
      Lookup = True
    end
  end
  object CDSet2: TADOQuery
    Connection = GC7DMS.ADOConnection1
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      '         SELECT'
      '         MM.ACCT_CD,'
      '         CC.ACCT_NM + '#39' '#49548#44228#39' AS ACCT_NM,'
      '         '#39'1'#39' AS SORT,'
      '         0 AS SEQNO,'
      '         '#39#39' AS PRE_COMMENTS,'
      '         '#39#39' AS COMMENTS,'
      '         SUM(ROUND(MM.PRE_ALLO_MONY, 0)) AS PRE_ALLO_MONY,'
      '         SUM(ROUND(MM.PRE_USED_MONY, 0)) AS PRE_USED_MONY,'
      '         SUM(ROUND(MM.REQ_MONY, 0)) AS REQ_MONY,'
      
        '         SUM(ROUND(MM.REQ_MONY, 0) - ROUND(PRE_ALLO_MONY, 0)) AS' +
        ' REMD_MONY'
      '         FROM ('
      '                 SELECT'
      '                         M.ACCT_CD,'
      
        '                         SUM(CASE WHEN M.FIS_YR = '#39'2005'#39' THEN IS' +
        'NULL(M.ALLO_MONY,0) ELSE 0 END) / 1000 AS PRE_ALLO_MONY,'
      '                         0 AS PRE_USED_MONY,'
      
        '                         SUM(CASE WHEN M.FIS_YR = '#39'2006'#39' THEN IS' +
        'NULL(M.REQ_MONY,0) ELSE 0 END) / 1000 AS REQ_MONY'
      '                 FROM GCBGBGTT M'
      '                 WHERE M.FIS_YR IN ('#39'2006'#39','#39'2005'#39')'
      '                 AND M.COST_UNT LIKE '#39'%'#39
      '                 AND M.ACCT_CD LIKE '#39'51511%'#39
      '                 GROUP BY M.ACCT_CD'
      '                 UNION ALL'
      '                 SELECT'
      '                         E.ACCT_CD,'
      '                         0 AS PRE_ALLO_MONY,'
      
        '                         SUM(CASE WHEN E.BUD_DTE LIKE '#39'2005%'#39' TH' +
        'EN ISNULL(E.USED_MONY,0) ELSE 0 END) / 1000 AS PRE_USED_MONY,'
      '                         0 AS REQ_MONY'
      '                 FROM GCBGAGRT E'
      '                 WHERE E.FIS_YR IN ('#39'2006'#39','#39'2005'#39')'
      '                 AND E.BUD_DTE LIKE '#39'2005%'#39
      '                 AND E.BUD_DTE <= '#39'20050699'#39
      '                 AND E.COST_UNT LIKE '#39'%'#39
      '                 AND E.ACCT_CD LIKE '#39'51511%'#39
      '                 GROUP BY E.ACCT_CD'
      '         )MM, GCCACCTT CC'
      '         WHERE MM.ACCT_CD = CC.ACCT_CD'
      '         GROUP BY MM.ACCT_CD, CC.ACCT_NM')
    Left = 221
    Top = 52
    object CDSet2ACCT_CD: TStringField
      FieldName = 'ACCT_CD'
      Size = 9
    end
    object CDSet2SORT: TStringField
      FieldName = 'SORT'
      Size = 1
    end
    object CDSet2SEQNO: TIntegerField
      FieldName = 'SEQNO'
    end
    object CDSet2PRE_COMMENTS: TStringField
      FieldName = 'PRE_COMMENTS'
      Size = 1
    end
    object CDSet2COMMENTS: TStringField
      FieldName = 'COMMENTS'
      Size = 1
    end
    object CDSet2PRE_ALLO_MONY: TBCDField
      FieldName = 'PRE_ALLO_MONY'
      Precision = 32
      Size = 13
    end
    object CDSet2PRE_USED_MONY: TBCDField
      FieldName = 'PRE_USED_MONY'
      Precision = 32
      Size = 13
    end
    object CDSet2REQ_MONY: TBCDField
      FieldName = 'REQ_MONY'
      Precision = 32
      Size = 13
    end
    object CDSet2REMD_MONY: TBCDField
      FieldName = 'REMD_MONY'
      Precision = 32
      Size = 13
    end
    object CDSet2ACCT_NM: TStringField
      FieldName = 'ACCT_NM'
      Size = 105
    end
  end
end
