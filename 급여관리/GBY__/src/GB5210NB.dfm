object GB5210RN: TGB5210RN
  Left = 156
  Top = 170
  Width = 1187
  Height = 733
  Caption = 'GB5210RN'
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
    Tag = 1
    Left = 1
    Top = -3
    Width = 1123
    Height = 794
    Frame.Color = clBlack
    Frame.DrawTop = False
    Frame.DrawBottom = False
    Frame.DrawLeft = False
    Frame.DrawRight = False
    DataSet = CDSET1
    Font.Charset = DEFAULT_CHARSET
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
    Options = [FirstPageHeader]
    Page.Columns = 1
    Page.Orientation = poLandscape
    Page.PaperSize = A4
    Page.Values = (
      99.060000000000000000
      2100.000000000000000000
      99.060000000000000000
      2970.000000000000000000
      99.060000000000000000
      99.060000000000000000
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
    Units = Inches
    Zoom = 100
    PrevFormStyle = fsNormal
    PreviewInitialState = wsNormal
    object PageHeaderBand1: TQRBand
      Left = 37
      Top = 37
      Width = 1048
      Height = 160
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
        423.333333333333300000
        2772.833333333333000000)
      BandType = rbPageHeader
      object QRShape2: TQRShape
        Left = 339
        Top = 6
        Width = 376
        Height = 38
        Frame.Color = clBlack
        Frame.DrawTop = True
        Frame.DrawBottom = True
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Frame.Style = psDash
        Size.Values = (
          100.541666666666700000
          896.937500000000000000
          15.875000000000000000
          994.833333333333200000)
        Pen.Width = 5
        Shape = qrsTopAndBottom
        VertAdjust = 0
      end
      object QRLabel1: TQRLabel
        Left = 360
        Top = 16
        Width = 328
        Height = 20
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          52.916666666666670000
          952.500000000000000000
          42.333333333333340000
          867.833333333333500000)
        Alignment = taCenter
        AlignToBand = True
        AutoSize = True
        AutoStretch = False
        Caption = #50672#47568#51221#49328#50857' '#44277#51228#51088#47308' '#44552#50529' '#47749#49464#49436
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -19
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 14
      end
      object QRLabel3: TQRLabel
        Left = 8
        Top = 24
        Width = 57
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          21.166666666666670000
          63.500000000000000000
          150.812500000000000000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = 'GB5210B'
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
      object qrlb_Sequence1: TQRLabel
        Left = 8
        Top = 56
        Width = 62
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          21.166666666666670000
          148.166666666666700000
          164.041666666666700000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #54637#47785#49692' :'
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
      object QRLabel17: TQRLabel
        Left = 876
        Top = 34
        Width = 43
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          2317.750000000000000000
          89.958333333333340000
          113.770833333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = 'DATE :'
        Color = clWhite
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 9
      end
      object QRLabel19: TQRLabel
        Left = 876
        Top = 57
        Width = 43
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          2317.750000000000000000
          150.812500000000000000
          113.770833333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = 'PAGE :'
        Color = clWhite
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 9
      end
      object QRSysData4: TQRSysData
        Left = 932
        Top = 57
        Width = 50
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          2465.916666666667000000
          150.812500000000000000
          132.291666666666700000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        Color = clWhite
        Data = qrsPageNumber
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        FontSize = 9
      end
      object qrlb_Sequence: TQRLabel
        Left = 80
        Top = 56
        Width = 105
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          211.666666666666700000
          148.166666666666700000
          277.812500000000000000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = 'qrlb_Sequence'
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
      object qrlb_Sysdate: TQRLabel
        Left = 929
        Top = 33
        Width = 97
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          2457.979166666667000000
          87.312500000000000000
          256.645833333333400000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = True
        Caption = 'qrlb_Sysdate'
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
      object QRLabel47: TQRLabel
        Left = 4
        Top = 99
        Width = 29
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          10.583333333333330000
          261.937500000000000000
          76.729166666666680000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #51649#51333
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRLabel48: TQRLabel
        Left = 42
        Top = 99
        Width = 57
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          111.125000000000000000
          261.937500000000000000
          150.812500000000000000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #44060#51064#48264#54840
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRLabel49: TQRLabel
        Left = 40
        Top = 115
        Width = 57
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          105.833333333333300000
          304.270833333333400000
          150.812500000000000000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #49457'    '#47749
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRLabel50: TQRLabel
        Left = 106
        Top = 99
        Width = 85
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          280.458333333333400000
          261.937500000000000000
          224.895833333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #51452#48124#46321#47197#48264#54840
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRLabel51: TQRLabel
        Left = 113
        Top = 115
        Width = 71
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          298.979166666666700000
          304.270833333333400000
          187.854166666666700000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #48176'  '#48512'  '#51109
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRLabel52: TQRLabel
        Left = 206
        Top = 99
        Width = 43
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          545.041666666666700000
          261.937500000000000000
          113.770833333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #54840'  '#48393
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRLabel53: TQRLabel
        Left = 206
        Top = 115
        Width = 43
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          545.041666666666700000
          304.270833333333400000
          113.770833333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #51077#49324#51068
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRLabel57: TQRLabel
        Left = 259
        Top = 129
        Width = 99
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          685.270833333333400000
          341.312500000000000000
          261.937500000000000000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #48376#51064'/'#44221#47196'/'#51109#50528#51032#47308#48708
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -9
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 7
      end
      object QRLabel58: TQRLabel
        Left = 259
        Top = 114
        Width = 99
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          685.270833333333400000
          301.625000000000000000
          261.937500000000000000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #51109#50528#51064#51204#50857
        Color = clWhite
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
      object QRLabel59: TQRLabel
        Left = 259
        Top = 99
        Width = 99
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          685.270833333333400000
          261.937500000000000000
          261.937500000000000000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #51068#48152#48372#51109#49457
        Color = clWhite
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
      object QRLabel60: TQRLabel
        Left = 259
        Top = 144
        Width = 99
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          685.270833333333400000
          381.000000000000000000
          261.937500000000000000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #51068#48152#51032#47308#48708
        Color = clWhite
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
      object QRLabel63: TQRLabel
        Left = 368
        Top = 129
        Width = 85
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          973.666666666666900000
          341.312500000000000000
          224.895833333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #52488#51473#44256#44368#50977#48708
        Color = clWhite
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
      object QRLabel64: TQRLabel
        Left = 368
        Top = 114
        Width = 85
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          973.666666666666900000
          301.625000000000000000
          224.895833333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #52712#54617#51204#44368#50977#48708
        Color = clWhite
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
      object QRLabel65: TQRLabel
        Left = 368
        Top = 99
        Width = 85
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          973.666666666666900000
          261.937500000000000000
          224.895833333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #48376#51064#44368#50977#48708
        Color = clWhite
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
      object QRLabel66: TQRLabel
        Left = 368
        Top = 144
        Width = 85
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          973.666666666666900000
          381.000000000000000000
          224.895833333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #45824#54617#44368#44368#50977#48708
        Color = clWhite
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
      object QRLabel68: TQRLabel
        Left = 456
        Top = 99
        Width = 107
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          1206.500000000000000000
          261.937500000000000000
          283.104166666666700000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #51109#50528#51064#53945#49688#44368#50977
        Color = clWhite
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
      object QRShape5: TQRShape
        Left = 0
        Top = 157
        Width = 1048
        Height = 1
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          2.645833333333333000
          0.000000000000000000
          415.395833333333400000
          2772.833333333333000000)
        Pen.Style = psDot
        Pen.Width = 3
        Shape = qrsHorLine
        VertAdjust = 0
      end
      object QRShape6: TQRShape
        Left = 0
        Top = 95
        Width = 1048
        Height = 1
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          2.645833333333333000
          0.000000000000000000
          251.354166666666700000
          2772.833333333333000000)
        Pen.Style = psDot
        Pen.Width = 3
        Shape = qrsHorLine
        VertAdjust = 0
      end
      object QRLabel74: TQRLabel
        Left = 456
        Top = 114
        Width = 107
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          1206.500000000000000000
          301.625000000000000000
          283.104166666666700000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #51452#53469#51076#52264#52264#51077#44552
        Color = clWhite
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
      object QRLabel2: TQRLabel
        Left = 456
        Top = 129
        Width = 107
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          1206.500000000000000000
          341.312500000000000000
          283.104166666666700000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #50900'   '#49464'   '#50529
        Color = clWhite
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
      object QRLabel73: TQRLabel
        Left = 456
        Top = 144
        Width = 107
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          1206.500000000000000000
          381.000000000000000000
          283.104166666666700000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #51109#44592#51452#53469#51200#45817'15'#45380#48120#47564
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -9
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 7
      end
      object QRLabel5: TQRLabel
        Left = 564
        Top = 99
        Width = 107
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          1492.250000000000000000
          261.937500000000000000
          283.104166666666700000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #51109#44592#51452#53469#51200#45817'15'#45380#51060#49345
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -9
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 7
      end
      object QRLabel6: TQRLabel
        Left = 564
        Top = 114
        Width = 107
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          1492.250000000000000000
          301.625000000000000000
          283.104166666666700000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #51109#44592#51452#53469#51200#45817'30'#45380#51060#49345
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -9
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 7
      end
      object QRLabel7: TQRLabel
        Left = 564
        Top = 129
        Width = 107
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          1492.250000000000000000
          341.312500000000000000
          283.104166666666700000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #51221#52824#51088#44552
        Color = clWhite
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
      object QRLabel76: TQRLabel
        Left = 564
        Top = 144
        Width = 107
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          1492.250000000000000000
          381.000000000000000000
          283.104166666666700000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #48277#51221#44592#48512#44552
        Color = clWhite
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
      object QRLabel75: TQRLabel
        Left = 678
        Top = 99
        Width = 88
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          1793.875000000000000000
          261.937500000000000000
          232.833333333333400000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = '50%'#44592#48512#44552
        Color = clWhite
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
      object QRLabel78: TQRLabel
        Left = 678
        Top = 114
        Width = 88
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          1793.875000000000000000
          301.625000000000000000
          232.833333333333400000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #51333#44368#45800#52404#50808
        Color = clWhite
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
      object QRLabel8: TQRLabel
        Left = 678
        Top = 129
        Width = 88
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          1793.875000000000000000
          341.312500000000000000
          232.833333333333400000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #51333#44368#45800#52404
        Color = clWhite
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
      object QRLabel81: TQRLabel
        Left = 678
        Top = 144
        Width = 88
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          1793.875000000000000000
          381.000000000000000000
          232.833333333333400000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #44060#51064#50672#44552#48520#51077
        Color = clWhite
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
      object QRLabel80: TQRLabel
        Left = 775
        Top = 99
        Width = 91
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          2050.520833333333000000
          261.937500000000000000
          240.770833333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #50672#44552#51200#52629
        Color = clWhite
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
      object QRLabel71: TQRLabel
        Left = 775
        Top = 114
        Width = 91
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          2050.520833333333000000
          301.625000000000000000
          240.770833333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #52397#50557#51200#52629
        Color = clWhite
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
      object QRLabel70: TQRLabel
        Left = 775
        Top = 129
        Width = 91
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          2050.520833333333000000
          341.312500000000000000
          240.770833333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #44540#47196#51088#51452#53469#47560#47144
        Color = clWhite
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
      object QRLabel9: TQRLabel
        Left = 775
        Top = 144
        Width = 91
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          2050.520833333333000000
          381.000000000000000000
          240.770833333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #51452#53469#52397#50557#51333#54633
        Color = clWhite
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
      object QRLabel69: TQRLabel
        Left = 869
        Top = 99
        Width = 91
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          2299.229166666667000000
          261.937500000000000000
          240.770833333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #51109#44592#51452#53469#47560#47144
        Color = clWhite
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
      object QRLabel85: TQRLabel
        Left = 869
        Top = 114
        Width = 91
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          2299.229166666667000000
          301.625000000000000000
          240.770833333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #49888#50857#52852#46300#49324#50857
        Color = clWhite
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
      object QRLabel10: TQRLabel
        Left = 965
        Top = 99
        Width = 91
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          2553.229166666667000000
          261.937500000000000000
          240.770833333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #51649#48520#52852#46300#46321#49324#50857
        Color = clWhite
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
      object QRLabel84: TQRLabel
        Left = 869
        Top = 129
        Width = 91
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          2299.229166666667000000
          341.312500000000000000
          240.770833333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #54788#44552#50689#49688#51613
        Color = clWhite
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
      object QRLabel83: TQRLabel
        Left = 965
        Top = 114
        Width = 81
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          2553.229166666667000000
          301.625000000000000000
          214.312500000000000000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #51109#44592#51452#49885#54805'1'#45380#52264
        Color = clWhite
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
        Left = 965
        Top = 129
        Width = 81
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          2553.229166666667000000
          341.312500000000000000
          214.312500000000000000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #51109#44592#51452#49885#54805'2'#45380#52264
        Color = clWhite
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
      object QRLabel12: TQRLabel
        Left = 965
        Top = 145
        Width = 81
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          2553.229166666667000000
          383.645833333333400000
          214.312500000000000000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #51109#44592#51452#49885#54805'3'#45380#52264
        Color = clWhite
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
      object QRLabel13: TQRLabel
        Left = 869
        Top = 145
        Width = 91
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          2299.229166666667000000
          383.645833333333400000
          240.770833333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #51648#47196#45225#48512
        Color = clWhite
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
    end
    object DetailBand1: TQRBand
      Left = 37
      Top = 197
      Width = 1048
      Height = 57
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
        150.812500000000000000
        2772.833333333333000000)
      BandType = rbDetail
      object QRDBText1: TQRDBText
        Left = 5
        Top = 3
        Width = 31
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          13.229166666666670000
          7.937500000000000000
          82.020833333333320000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSET1
        DataField = 'JOBTYPE_CD'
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
      object QRDBText2: TQRDBText
        Left = 41
        Top = 3
        Width = 53
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          108.479166666666700000
          7.937500000000000000
          140.229166666666700000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSET1
        DataField = 'ID'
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
      object QRDBText3: TQRDBText
        Left = 39
        Top = 19
        Width = 59
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          103.187500000000000000
          50.270833333333330000
          156.104166666666700000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = True
        Color = clWhite
        DataSet = CDSET1
        DataField = 'NM'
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
      object QRDBText4: TQRDBText
        Left = 96
        Top = 3
        Width = 105
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          254.000000000000000000
          7.937500000000000000
          277.812500000000000000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = True
        Color = clWhite
        DataSet = CDSET1
        DataField = 'SSN'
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
      object QRDBText5: TQRDBText
        Left = 80
        Top = 37
        Width = 133
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          211.666666666666700000
          97.895833333333340000
          351.895833333333400000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = True
        Color = clWhite
        DataSet = CDSET1
        DataField = 'CAL'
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
      object QRDBText6: TQRDBText
        Left = 214
        Top = 3
        Width = 28
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          566.208333333333400000
          7.937500000000000000
          74.083333333333340000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = True
        Color = clWhite
        DataSet = CDSET1
        DataField = 'PYSTEP'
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
      object QRDBText7: TQRDBText
        Left = 190
        Top = 19
        Width = 62
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          502.708333333333400000
          50.270833333333330000
          164.041666666666700000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = True
        Color = clWhite
        DataSet = CDSET1
        DataField = 'IN_HOSPI_DT'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548#52404
        Font.Style = []
        Mask = '####-##-##'
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object QRDBText9: TQRDBText
        Left = 293
        Top = 3
        Width = 64
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          775.229166666666800000
          7.937500000000000000
          169.333333333333300000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = True
        Color = clWhite
        DataSet = CDSET1
        DataField = 'INSUR02'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548#52404
        Font.Style = []
        Mask = '###,##0'
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object QRDBText10: TQRDBText
        Left = 292
        Top = 42
        Width = 65
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          772.583333333333400000
          111.125000000000000000
          171.979166666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = True
        Color = clWhite
        DataSet = CDSET1
        DataField = 'MEDI02'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548#52404
        Font.Style = []
        Mask = '###,##0'
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object QRDBText11: TQRDBText
        Left = 389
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
          1029.229166666667000000
          7.937500000000000000
          171.979166666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = True
        Color = clWhite
        DataSet = CDSET1
        DataField = 'EDUC01'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548#52404
        Font.Style = []
        Mask = '###,##0'
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object QRDBText12: TQRDBText
        Left = 389
        Top = 42
        Width = 65
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          1029.229166666667000000
          111.125000000000000000
          171.979166666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = True
        Color = clWhite
        DataSet = CDSET1
        DataField = 'EDUC04'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548#52404
        Font.Style = []
        Mask = '###,##0'
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object QRDBText15: TQRDBText
        Left = 293
        Top = 16
        Width = 64
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          775.229166666666800000
          42.333333333333340000
          169.333333333333300000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = True
        Color = clWhite
        DataSet = CDSET1
        DataField = 'INSUR01'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548#52404
        Font.Style = []
        Mask = '###,##0'
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object QRDBText17: TQRDBText
        Left = 389
        Top = 16
        Width = 65
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          1029.229166666667000000
          42.333333333333340000
          171.979166666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = True
        Color = clWhite
        DataSet = CDSET1
        DataField = 'EDUC02'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548#52404
        Font.Style = []
        Mask = '###,##0'
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object QRDBText18: TQRDBText
        Left = 497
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
          1314.979166666667000000
          7.937500000000000000
          171.979166666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = True
        Color = clWhite
        DataSet = CDSET1
        DataField = 'EDUC05'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548#52404
        Font.Style = []
        Mask = '###,##0'
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object QRDBText23: TQRDBText
        Left = 389
        Top = 29
        Width = 65
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          1029.229166666667000000
          76.729166666666680000
          171.979166666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = True
        Color = clWhite
        DataSet = CDSET1
        DataField = 'EDUC03'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548#52404
        Font.Style = []
        Mask = '###,##0'
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object QRShape3: TQRShape
        Left = 0
        Top = 55
        Width = 1048
        Height = 1
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          2.645833333333333000
          0.000000000000000000
          145.520833333333300000
          2772.833333333333000000)
        Pen.Style = psDot
        Pen.Width = 3
        Shape = qrsHorLine
        VertAdjust = 0
      end
      object QRDBText14: TQRDBText
        Left = 293
        Top = 29
        Width = 64
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          775.229166666666800000
          76.729166666666680000
          169.333333333333300000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = True
        Color = clWhite
        DataSet = CDSET1
        DataField = 'MEDI01'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548#52404
        Font.Style = []
        Mask = '###,##0'
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object QRDBText8: TQRDBText
        Left = 497
        Top = 16
        Width = 65
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          1314.979166666667000000
          42.333333333333340000
          171.979166666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = True
        Color = clWhite
        DataSet = CDSET1
        DataField = 'HFUND05'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548#52404
        Font.Style = []
        Mask = '###,##0'
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object QRDBText13: TQRDBText
        Left = 497
        Top = 29
        Width = 65
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          1314.979166666667000000
          76.729166666666680000
          171.979166666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = True
        Color = clWhite
        DataSet = CDSET1
        DataField = 'HFUND10'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548#52404
        Font.Style = []
        Mask = '###,##0'
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object QRDBText16: TQRDBText
        Left = 497
        Top = 42
        Width = 65
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          1314.979166666667000000
          111.125000000000000000
          171.979166666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = True
        Color = clWhite
        DataSet = CDSET1
        DataField = 'HFUND07'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548#52404
        Font.Style = []
        Mask = '###,##0'
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object QRDBText19: TQRDBText
        Left = 605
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
          1600.729166666667000000
          7.937500000000000000
          171.979166666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = True
        Color = clWhite
        DataSet = CDSET1
        DataField = 'HFUND08'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548#52404
        Font.Style = []
        Mask = '###,##0'
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object QRDBText20: TQRDBText
        Left = 605
        Top = 16
        Width = 65
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          1600.729166666667000000
          42.333333333333340000
          171.979166666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = True
        Color = clWhite
        DataSet = CDSET1
        DataField = 'HFUND09'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548#52404
        Font.Style = []
        Mask = '###,##0'
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object QRDBText21: TQRDBText
        Left = 605
        Top = 29
        Width = 65
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          1600.729166666667000000
          76.729166666666680000
          171.979166666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = True
        Color = clWhite
        DataSet = CDSET1
        DataField = 'GIFT20'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548#52404
        Font.Style = []
        Mask = '###,##0'
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object QRDBText22: TQRDBText
        Left = 605
        Top = 42
        Width = 65
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          1600.729166666667000000
          111.125000000000000000
          171.979166666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = True
        Color = clWhite
        DataSet = CDSET1
        DataField = 'GIFT10'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548#52404
        Font.Style = []
        Mask = '###,##0'
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object QRDBText24: TQRDBText
        Left = 701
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
          1854.729166666667000000
          7.937500000000000000
          171.979166666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = True
        Color = clWhite
        DataSet = CDSET1
        DataField = 'GIFT30'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548#52404
        Font.Style = []
        Mask = '###,##0'
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object QRDBText25: TQRDBText
        Left = 701
        Top = 16
        Width = 65
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          1854.729166666667000000
          42.333333333333340000
          171.979166666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = True
        Color = clWhite
        DataSet = CDSET1
        DataField = 'GIFT40'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548#52404
        Font.Style = []
        Mask = '###,##0'
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object QRDBText26: TQRDBText
        Left = 701
        Top = 29
        Width = 65
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          1854.729166666667000000
          76.729166666666680000
          171.979166666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = True
        Color = clWhite
        DataSet = CDSET1
        DataField = 'GIFT41'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548#52404
        Font.Style = []
        Mask = '###,##0'
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object QRDBText27: TQRDBText
        Left = 701
        Top = 42
        Width = 65
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          1854.729166666667000000
          111.125000000000000000
          171.979166666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = True
        Color = clWhite
        DataSet = CDSET1
        DataField = 'PEMP02'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548#52404
        Font.Style = []
        Mask = '###,##0'
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object QRDBText28: TQRDBText
        Left = 800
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
          2116.666666666667000000
          7.937500000000000000
          171.979166666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = True
        Color = clWhite
        DataSet = CDSET1
        DataField = 'PEMP01'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548#52404
        Font.Style = []
        Mask = '###,##0'
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object QRDBText29: TQRDBText
        Left = 800
        Top = 16
        Width = 65
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          2116.666666666667000000
          42.333333333333340000
          171.979166666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = True
        Color = clWhite
        DataSet = CDSET1
        DataField = 'HFUND02'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548#52404
        Font.Style = []
        Mask = '###,##0'
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object QRDBText30: TQRDBText
        Left = 800
        Top = 29
        Width = 65
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          2116.666666666667000000
          76.729166666666680000
          171.979166666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = True
        Color = clWhite
        DataSet = CDSET1
        DataField = 'HFUND03'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548#52404
        Font.Style = []
        Mask = '###,##0'
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object QRDBText31: TQRDBText
        Left = 800
        Top = 42
        Width = 65
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          2116.666666666667000000
          111.125000000000000000
          171.979166666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = True
        Color = clWhite
        DataSet = CDSET1
        DataField = 'HFUND01'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548#52404
        Font.Style = []
        Mask = '###,##0'
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object QRDBText32: TQRDBText
        Left = 896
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
          2370.666666666667000000
          7.937500000000000000
          171.979166666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = True
        Color = clWhite
        DataSet = CDSET1
        DataField = 'HFUND04'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548#52404
        Font.Style = []
        Mask = '###,##0'
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object QRDBText33: TQRDBText
        Left = 896
        Top = 16
        Width = 65
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          2370.666666666667000000
          42.333333333333340000
          171.979166666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = True
        Color = clWhite
        DataSet = CDSET1
        DataField = 'CARD01'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548#52404
        Font.Style = []
        Mask = '###,##0'
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object QRDBText34: TQRDBText
        Left = 896
        Top = 29
        Width = 65
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          2370.666666666667000000
          76.729166666666680000
          171.979166666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = True
        Color = clWhite
        DataSet = CDSET1
        DataField = 'CARD05'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548#52404
        Font.Style = []
        Mask = '###,##0'
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object QRDBText35: TQRDBText
        Left = 980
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
          2592.916666666667000000
          7.937500000000000000
          171.979166666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = True
        Color = clWhite
        DataSet = CDSET1
        DataField = 'CARD02'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548#52404
        Font.Style = []
        Mask = '###,##0'
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object QRDBText36: TQRDBText
        Left = 980
        Top = 16
        Width = 65
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          2592.916666666667000000
          42.333333333333340000
          171.979166666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = True
        Color = clWhite
        DataSet = CDSET1
        DataField = 'FUND1'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548#52404
        Font.Style = []
        Mask = '###,##0'
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object QRDBText37: TQRDBText
        Left = 980
        Top = 29
        Width = 65
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          2592.916666666667000000
          76.729166666666680000
          171.979166666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = True
        Color = clWhite
        DataSet = CDSET1
        DataField = 'FUND2'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548#52404
        Font.Style = []
        Mask = '###,##0'
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object QRDBText38: TQRDBText
        Left = 980
        Top = 42
        Width = 65
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          2592.916666666667000000
          111.125000000000000000
          171.979166666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = True
        Color = clWhite
        DataSet = CDSET1
        DataField = 'FUND3'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548#52404
        Font.Style = []
        Mask = '###,##0'
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object QRDBText39: TQRDBText
        Left = 896
        Top = 42
        Width = 65
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          2370.666666666667000000
          111.125000000000000000
          171.979166666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = True
        Color = clWhite
        DataSet = CDSET1
        DataField = 'CARD04'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548#52404
        Font.Style = []
        Mask = '###,##0'
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
    end
    object QRBand1: TQRBand
      Left = 37
      Top = 254
      Width = 1048
      Height = 27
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
        71.437500000000000000
        2772.833333333333000000)
      BandType = rbPageFooter
      object QRLabel4: TQRLabel
        Left = 11
        Top = 9
        Width = 136
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          29.104166666666670000
          23.812500000000000000
          359.833333333333400000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #49436#50872#45824#54617#44368#52824#44284#48337#50896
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
      object QRShape4: TQRShape
        Left = 0
        Top = 0
        Width = 1048
        Height = 4
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          10.583333333333330000
          0.000000000000000000
          0.000000000000000000
          2772.833333333333000000)
        Pen.Width = 2
        Shape = qrsHorLine
        VertAdjust = 0
      end
    end
  end
  object DS1: TDataSource
    DataSet = CDSET1
    Left = 197
    Top = 114
  end
  object CDSET1: TADOQuery
    Connection = GBDMS.ADOConnection1
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    OnCalcFields = CDSET1CalcFields
    Parameters = <>
    SQL.Strings = (
      
        '                SELECT AA.ID,AA.JOBTYPE_CD,AA.NM,AA.SSN,AA.JOBTY' +
        'PE1_CD,AA.POSRK_CD,AA.PYSTEP,AA.COST_UNT_CD,AA.IN_HOSPI_DT,AA.WO' +
        'MAN_CHK,'
      
        '                       AA.SPSE_VAL,AA.SPRT_VAL,AA.CHILD_VAL,AA.M' +
        'ATE_VAL,AA.OLD60_VAL, AA.OLD70_VAL,AA.CHILD_VAL_ADD,AA.CHILDBIRT' +
        'H_VAL,BB.INSUR01,BB.INSUR02,'
      
        '                       MEDI01,MEDI02,EDUC01,EDUC02,EDUC03,EDUC04' +
        ',EDUC05,'
      ''
      
        '                       HFUND01, HFUND02,HFUND03,HFUND04,HFUND05,' +
        'HFUND06,HFUND07,HFUND08,HFUND09,HFUND10,'
      ''
      
        '                       GIFT10,GIFT20,GIFT21,GIFT30,GIFT40,GIFT41' +
        ',GIFT42,'
      
        '                       ( case when HMOVE =0 then null else HMOVE' +
        ' end) HMOVE,'
      '                       PEMP01,PEMP02,PEMP03,'
      '                       CARD01,CARD02,/*CARD03,*/ CARD04,CARD05'
      '                       ,FUND1,FUND2,FUND3'
      '                     -- ,FD.FUND  CARD03'
      '                FROM GBYRADJMT AA,'
      
        '                (SELECT C.ID ,SUM(INSUR01) INSUR01,SUM(INSUR02) ' +
        'INSUR02 FROM ('
      '                SELECT A.ID,'
      
        '                    CASE WHEN ISNULL(RTRIM(CRIPPLE_YN),'#39'N'#39') = '#39'Y' +
        #39' THEN SUM(ADJ_AMT) ELSE 0 END INSUR01,'
      
        '                    CASE WHEN ISNULL(RTRIM(CRIPPLE_YN),'#39'N'#39') = '#39'N' +
        #39' THEN SUM(ADJ_AMT) ELSE 0 END INSUR02'
      '                FROM GBYRADJT_INSUR A, GBYFAMLLY B'
      '                WHERE ADJMT_YR LIKE '#39'2011%'#39
      '                AND ADJMT_YR = YEAR'
      '                AND A.ID = B.ID'
      '                AND A.SSN = B.SSN'
      '                GROUP BY A.ID, ISNULL(RTRIM(CRIPPLE_YN),'#39'N'#39')) C'
      '                GROUP BY C.ID ) BB,'
      '                ('
      '               SELECT A.ID,'
      
        '                      sum(case when ((ISNULL(RTRIM(B.OLD_SPRT1_Y' +
        'N),'#39'N'#39') ='#39'Y'#39') or (ISNULL(RTRIM(B.OLD_SPRT2_YN),'#39'N'#39') ='#39'Y'#39') or'
      
        '                                      (ISNULL(RTRIM(B.CRIPPLE_YN' +
        '),'#39'N'#39') ='#39'Y'#39') or (B.FAMLY_CD ='#39'01'#39') or (A.SIX ='#39'Y'#39')) then A.ADJ_A' +
        'MT else 0 end  ) MEDI01 ,'
      
        '                      sum(case when ((ISNULL(RTRIM(B.OLD_SPRT1_Y' +
        'N),'#39'N'#39') <> '#39'Y'#39') and (ISNULL(RTRIM(B.OLD_SPRT2_YN),'#39'N'#39') <>'#39'Y'#39') an' +
        'd'
      
        '                                      (ISNULL(RTRIM(B.CRIPPLE_YN' +
        '),'#39'N'#39') <> '#39'Y'#39') and (B.FAMLY_CD <> '#39'01'#39') and (A.SIX <>'#39'Y'#39')) then ' +
        'A.ADJ_AMT else 0 end ) MEDI02'
      '                FROM'
      '                ('
      '                SELECT ID,ADJMT_YR,SSN,SUM(ADJ_AMT) ADJ_AMT'
      
        '                     , case when ((substring(SSN,7,1) in ('#39'1'#39','#39'2' +
        #39','#39'5'#39','#39'6'#39')) and'
      
        '                                 ( (convert(int,ADJMT_YR)) -(con' +
        'vert(int,'#39'19'#39'+substring(SSN,1,2)))>= 65)) then '#39'Y'#39
      '                                   else '#39'N'#39' end SIX'
      '                FROM GBYRADJT_MEDI'
      '                where ADJMT_YR LIKE '#39'2011%'#39
      '                GROUP BY ID,ADJMT_YR,SSN'
      
        '                    ,  case when ((substring(SSN,7,1) in ('#39'1'#39','#39'2' +
        #39','#39'5'#39','#39'6'#39')) and'
      
        '                                 ( (convert(int,ADJMT_YR)) -(con' +
        'vert(int,'#39'19'#39'+substring(SSN,1,2)))>= 65)) then '#39'Y'#39
      '                                   else '#39'N'#39' end'
      '                     ) A, GBYFAMLLY B'
      '                WHERE  A.SSN *= B.SSN'
      '                AND ADJMT_YR LIKE '#39'2011%'#39
      '                AND A.ADJMT_YR *= B.YEAR'
      '                AND A.ID *= B.ID'
      '               group by A.ID   ) CC,'
      '                ('
      
        '                SELECT ID,SUM(EDUC01) EDUC01,SUM(EDUC02) EDUC02,' +
        'SUM(EDUC03) EDUC03,SUM(EDUC04) EDUC04,SUM(EDUC05) EDUC05 FROM ('
      
        '                SELECT A.ID,SUM(ADJ_AMT) EDUC01, 0 EDUC02,0 EDUC' +
        '03,0 EDUC04, 0 EDUC05'
      '                FROM GBYFAMLLY A,GBYRADJT_EDUC B'
      '                WHERE A.SSN = B.SSN'
      '                AND ADJMT_YR = YEAR'
      '                AND ADJMT_YR  LIKE '#39'2011%'#39
      '                AND A.ID = B.ID'
      '                AND (ISNULL(FAMLY_CD,'#39'00'#39') = '#39'01'#39') -- '#48376#51064
      '                GROUP BY A.ID'
      '                UNION ALL'
      
        '                SELECT A.ID,0 EDUC01, SUM(ADJ_AMT) EDUC02,0 EDUC' +
        '03,0 EDUC04, 0 EDUC05'
      '                FROM GBYFAMLLY A,GBYRADJT_EDUC B'
      '                WHERE A.SSN = B.SSN'
      '                AND ADJMT_YR = YEAR'
      '                AND ADJMT_YR  LIKE '#39'2011%'#39
      '                AND A.ID = B.ID'
      
        '                AND (ISNULL(FAMLY_CD,'#39'00'#39') <> '#39'01'#39' AND EDU_CLS =' +
        ' '#39'06'#39') -- '#50976#50500
      '                GROUP BY A.ID'
      '                UNION ALL'
      
        '                SELECT A.ID,0 EDUC01, 0 EDUC02,SUM(ADJ_AMT) EDUC' +
        '03,0 EDUC04, 0 EDUC05'
      '                FROM GBYFAMLLY A,GBYRADJT_EDUC B'
      '                WHERE A.SSN = B.SSN'
      '                AND ADJMT_YR = YEAR'
      '                AND ADJMT_YR  LIKE '#39'2011%'#39
      '                AND A.ID = B.ID'
      '                AND (ISNULL(FAMLY_CD,'#39'00'#39') <> '#39'01'#39')'
      
        '                AND (EDU_CLS = '#39'03'#39' OR EDU_CLS = '#39'04'#39' OR EDU_CLS' +
        ' = '#39'05'#39')'
      '                GROUP BY A.ID'
      '                UNION ALL'
      
        '                SELECT A.ID,0 EDUC01, 0 EDUC02,0 EDUC03, SUM(ADJ' +
        '_AMT) EDUC04, 0 EDUC05'
      '                FROM GBYFAMLLY A,GBYRADJT_EDUC B'
      '                WHERE A.SSN = B.SSN'
      '                AND ADJMT_YR = YEAR'
      '                AND ADJMT_YR  LIKE '#39'2011%'#39
      '                AND A.ID = B.ID'
      '                AND (ISNULL(FAMLY_CD,'#39'00'#39') <> '#39'01'#39')'
      '                AND (EDU_CLS = '#39'02'#39') --'#45824#54617
      '                GROUP BY A.ID'
      '                UNION ALL'
      
        '                SELECT A.ID,0 EDUC01, 0 EDUC02,0 EDUC04, 0 K4,SU' +
        'M(ADJ_AMT) EDUC05'
      '                FROM GBYFAMLLY A,GBYRADJT_EDUC B'
      '                WHERE A.SSN = B.SSN'
      '                AND ADJMT_YR = YEAR'
      '                AND ADJMT_YR  LIKE '#39'2011%'#39
      '                AND A.ID = B.ID'
      '                AND (ISNULL(FAMLY_CD,'#39'00'#39') <> '#39'01'#39')'
      '                AND (EDU_CLS = '#39'07'#39') --'#53945#49688','
      '                GROUP BY A.ID) A  GROUP BY ID ) DD,'
      
        '                (                                    /*'#51452#53469#52397#50557#51333#54633#51200#52629'*' +
        '/               /*'#52397#50557#51200#52629'*/                   /*'#44540#47196#51088#51452#53469#47560#47144#51200#52629'*/'
      ''
      ''
      
        '                SELECT ID,/*SUM(STOC_INST1) HFUND01*/SUM(STOC_HL' +
        'SA1) HFUND01 ,  SUM(STOC_INST2) HFUND02,  SUM(STOC_INST3) HFUND0' +
        '3,'
      
        '                        /*'#51109#44592#51452#53469#47560#47144#51200#52629'+'#51109#44592#51452#53469#47560#47144#51200#52629'1*/                  ' +
        '           /*'#51452#53469#51076#52264#52264#51077#50896#47532#44552#49345#54872'('#45824#52636#44592#44288')*/      /*'#51452#53469#52712#46301' '#52264#51077#44552' '#50896#47532#44552#49345#54872'*/'
      
        '                         SUM(STOC_SAVE1 + isnull(STOC_SAVE11,0))' +
        ' HFUND04,  SUM(STOC_SAVE2) HFUND05,  SUM(STOC_SAVE3)  HFUND06,'
      
        '                         /*'#51060#51088#49345#54872'(10'#45380')*/           /*'#51060#51088#49345#54872'(15'#45380')*/  ' +
        '         /*'#51060#51088#49345#54872'(30'#45380')*/              /*'#50900#49464'*/'
      
        '                         SUM(STOC_HLSA2) HFUND07,SUM(STOC_HSAV1)' +
        ' HFUND08,SUM(STOC_HSAV4) HFUND09 ,  SUM(STOC_HSAV3) HFUND10'
      '                FROM GBYRADJT_HFUND'
      '                WHERE ADJMT_YR  LIKE '#39'2011%'#39
      '                GROUP BY ID ) EE,'
      ''
      '                ('
      
        '                SELECT ID,CASE WHEN SUM(GIFT20) > 100000 THEN (S' +
        'UM(GIFT20) - 100000) + SUM(GIFT10) ELSE SUM(GIFT10) END GIFT10,'
      
        '                       CASE WHEN SUM(GIFT20) > 100000 THEN 10000' +
        '0 ELSE SUM(GIFT20) END GIFT20, SUM(GIFT21) GIFT21,'
      
        '                       SUM(GIFT30) GIFT30,SUM(GIFT40) GIFT40,SUM' +
        '(GIFT41) GIFT41,SUM(GIFT42) GIFT42'
      '                FROM ('
      '                SELECT ID,GIFT_CLS,'
      
        '                      CASE WHEN GIFT_CLS = '#39'10'#39' THEN SUM(ADJMT_A' +
        'MT) ELSE 0 END GIFT10,'
      
        '                      CASE WHEN GIFT_CLS = '#39'20'#39' THEN SUM(ADJMT_A' +
        'MT) ELSE 0 END GIFT20,'
      
        '                      CASE WHEN GIFT_CLS = '#39'21'#39' THEN SUM(ADJMT_A' +
        'MT) ELSE 0 END GIFT21,'
      
        '                      CASE WHEN GIFT_CLS = '#39'30'#39' THEN SUM(ADJMT_A' +
        'MT) ELSE 0 END GIFT30,'
      
        '                      CASE WHEN GIFT_CLS = '#39'40'#39' THEN SUM(ADJMT_A' +
        'MT) ELSE 0 END GIFT40,'
      
        '                      CASE WHEN GIFT_CLS = '#39'41'#39' THEN SUM(ADJMT_A' +
        'MT) ELSE 0 END GIFT41,'
      
        '                      CASE WHEN GIFT_CLS = '#39'42'#39' THEN SUM(ADJMT_A' +
        'MT) ELSE 0 END GIFT42'
      '                FROM GBYRADJT_MGIFT'
      '                WHERE ADJMT_YR LIKE '#39'2011%'#39
      '                GROUP BY ID,GIFT_CLS ) A  GROUP BY ID ) FF,'
      '                ('
      
        '                SELECT ID,(SUM(ADJMT_MQTY + ADJMT_DQTY + ADJMT_H' +
        'QTY) * 1000000) HMOVE FROM GBYRADJT_HMOV'
      '                WHERE 1   =  1'
      '                AND ADJMT_YR LIKE '#39'2011%'#39
      '                  GROUP BY ID    ) GG,'
      '                ('
      '                SELECT ID,'
      '                SUM(EMP_SAV1 + EMP_SAV2 + EMP_SAV3) PEMP01,'
      '                SUM(EMP_ESA1 + EMP_ESA2 + EMP_ESA3) PEMP02,'
      '                SUM(EMP_INV1 + EMP_INV2 + EMP_INV3) PEMP03'
      '                FROM GBYRADJT_PEMP'
      '                WHERE ADJMT_YR LIKE '#39'2011%'#39
      '                GROUP BY ID ) HH,'
      '                ('
      '                SELECT ID,'
      ''
      
        '                (FUND_INST1 +FUND_INST11+FUND_INST12+FUND_INST13' +
        '+FUND_INST14) FUND1,/*1'#45380#52264'*/'
      
        '                (FUND_INST2 +FUND_INST21+FUND_INST22+FUND_INST23' +
        '+FUND_INST24) FUND2,/*2'#45380#52264'*/'
      
        '                (FUND_INST3 +FUND_INST31+FUND_INST32+FUND_INST33' +
        '+FUND_INST34) FUND3 /*3'#45380#52264'*/'
      ''
      '                FROM GBYRADJT_FUND'
      '                WHERE ADJMT_YR LIKE '#39'2011%'#39
      '                 ) FD,'
      
        '                (SELECT C.ID ,SUM(CARD01) CARD01,SUM(CARD02) CAR' +
        'D02,SUM(CARD03) CARD03 ,SUM(CARD04) CARD04 ,SUM(CARD05) CARD05'
      '                FROM (SELECT A.ID,'
      
        '                    CASE WHEN ISNULL(RTRIM(CARD_CLS),'#39'99'#39') < '#39'A0' +
        #39' THEN SUM(ADJMT_AMT) ELSE 0 END CARD01,'
      
        '                    CASE WHEN ISNULL(RTRIM(CARD_CLS),'#39'99'#39') in ( ' +
        #39'A0'#39','#39'B0'#39')  THEN SUM(ADJMT_AMT) ELSE 0 END CARD02,  0 CARD03 ,'
      ''
      
        '                    CASE WHEN ISNULL(RTRIM(CARD_CLS),'#39'99'#39') = '#39'C0' +
        #39' THEN SUM(ADJMT_AMT) ELSE 0 END CARD04,'
      
        '                    CASE WHEN ISNULL(RTRIM(CARD_CLS),'#39'99'#39') = '#39'D0' +
        #39' THEN SUM(ADJMT_AMT) ELSE 0 END CARD05'
      '                FROM GBYRADJT_CARD A, GBYFAMLLY B'
      '                WHERE ADJMT_YR LIKE '#39'2011%'#39
      '                AND ADJMT_YR = YEAR'
      '                AND A.ID = B.ID'
      '                AND A.SSN = B.SSN'
      '                GROUP BY A.ID, ISNULL(RTRIM(CARD_CLS),'#39'99'#39')'
      '                ) C GROUP BY C.ID ) II'
      '                WHERE 1 = 1'
      '                AND AA.ADJMT_DT LIKE '#39'2011%'#39
      '               AND AA.ID *= BB.ID'
      '                AND AA.ID *= CC.ID'
      '                AND AA.ID *= DD.ID'
      '                AND AA.ID *= EE.ID'
      '                AND AA.ID *= FF.ID'
      '                AND AA.ID *= GG.ID'
      '                AND AA.ID *= HH.ID'
      '                AND AA.ID *= II.ID'
      '                AND AA.ID *= FD.ID'
      '')
    Left = 132
    Top = 114
    object CDSET1CAL: TStringField
      Tag = 1
      DisplayWidth = 15
      FieldKind = fkCalculated
      FieldName = 'CAL'
      Size = 15
      Calculated = True
    end
    object CDSET1Ca_Serial: TIntegerField
      Tag = 1
      FieldKind = fkCalculated
      FieldName = 'Ca_Serial'
      Calculated = True
    end
    object CDSET1ID: TStringField
      DisplayLabel = #44060#51064#48264#54840
      FieldName = 'ID'
      Size = 5
    end
    object CDSET1JOBTYPE_CD: TStringField
      DisplayLabel = #51649#51333#53076#46300
      FieldName = 'JOBTYPE_CD'
      Size = 4
    end
    object CDSET1NM: TStringField
      DisplayLabel = #49457#47749
      FieldName = 'NM'
    end
    object CDSET1SSN: TStringField
      DisplayLabel = #51452#48124#46321#47197#48264#54840
      FieldName = 'SSN'
      EditMask = '000000-0000000;0;_'
      Size = 13
    end
    object CDSET1JOBTYPE1_CD: TStringField
      DisplayLabel = #51649#51333#44396#48516
      FieldName = 'JOBTYPE1_CD'
      Size = 5
    end
    object CDSET1POSRK_CD: TStringField
      DisplayLabel = #51649#44553#53076#46300
      FieldName = 'POSRK_CD'
      Size = 4
    end
    object CDSET1PYSTEP: TStringField
      DisplayLabel = #54840#48393
      FieldName = 'PYSTEP'
      Size = 2
    end
    object CDSET1COST_UNT_CD: TStringField
      DisplayLabel = #49548#49549#48512#49436
      FieldName = 'COST_UNT_CD'
      Size = 5
    end
    object CDSET1IN_HOSPI_DT: TStringField
      DisplayLabel = #51077#49324#51068#51088
      FieldName = 'IN_HOSPI_DT'
      EditMask = '!0000-!90-90;0;_'
      Size = 8
    end
    object CDSET1WOMAN_CHK: TIntegerField
      DisplayLabel = #48512#45376#51088#44277#51228
      FieldName = 'WOMAN_CHK'
    end
    object CDSET1SPSE_VAL: TIntegerField
      DisplayLabel = #48512#50577#44032#51313
      FieldName = 'SPSE_VAL'
    end
    object CDSET1SPRT_VAL: TIntegerField
      DisplayLabel = #51109#50528
      FieldName = 'SPRT_VAL'
    end
    object CDSET1MATE_VAL: TIntegerField
      DisplayLabel = #48176#50864#51088
      FieldName = 'MATE_VAL'
    end
    object CDSET1CHILD_VAL: TIntegerField
      DisplayLabel = #51088#45376#50577#50977
      FieldName = 'CHILD_VAL'
    end
    object CDSET1OLD70_VAL: TIntegerField
      DisplayLabel = #44221#47196'(70)'
      FieldName = 'OLD70_VAL'
    end
    object CDSET1INSUR02: TBCDField
      DisplayLabel = #51068#48152#48372#51109#49457
      FieldName = 'INSUR02'
      Precision = 32
      Size = 2
    end
    object CDSET1INSUR01: TBCDField
      DisplayLabel = #51109#50528#51064#51204#50857
      FieldName = 'INSUR01'
      Precision = 32
      Size = 2
    end
    object CDSET1MEDI01: TBCDField
      DisplayLabel = #48376#51064'/'#44221#47196'/'#51109#50528
      FieldName = 'MEDI01'
      Precision = 32
      Size = 2
    end
    object CDSET1MEDI02: TBCDField
      DisplayLabel = #51068#48152#51032#47308#48708
      FieldName = 'MEDI02'
      Precision = 32
      Size = 2
    end
    object CDSET1EDUC01: TBCDField
      DisplayLabel = #48376#51064#44368#50977#48708
      FieldName = 'EDUC01'
      Precision = 32
      Size = 2
    end
    object CDSET1EDUC02: TBCDField
      DisplayLabel = #52712#54617#51204#44368#50977#48708
      FieldName = 'EDUC02'
      Precision = 32
      Size = 2
    end
    object CDSET1EDUC03: TBCDField
      DisplayLabel = #52488#51473#44256#44368#50977#48708
      FieldName = 'EDUC03'
      Precision = 32
      Size = 2
    end
    object CDSET1EDUC04: TBCDField
      DisplayLabel = #45824#54617#44368#44368#50977#48708
      FieldName = 'EDUC04'
      Precision = 32
      Size = 2
    end
    object CDSET1EDUC05: TBCDField
      DisplayLabel = #51109#50528#51064#53945#49688#44368#50977#48708
      FieldName = 'EDUC05'
      Precision = 32
      Size = 2
    end
    object CDSET1HFUND05: TBCDField
      DisplayLabel = #51452#53469#51076#52264#52264#51077#50896#47532#44552#49345#54872'('#45824#52636#44592#44288')'
      FieldName = 'HFUND05'
      Precision = 32
      Size = 2
    end
    object CDSET1HFUND10: TBCDField
      DisplayLabel = #50900#49464
      FieldName = 'HFUND10'
      Precision = 38
      Size = 2
    end
    object CDSET1HFUND07: TBCDField
      DisplayLabel = #51109#44592#51452#53469#51200#45817'15'#45380#48120#47564
      FieldName = 'HFUND07'
      Precision = 32
      Size = 2
    end
    object CDSET1HFUND08: TBCDField
      DisplayLabel = #51109#44592#51452#53469#51200#45817'15'#45380#51060#49345
      FieldName = 'HFUND08'
      Precision = 38
      Size = 2
    end
    object CDSET1HFUND09: TBCDField
      DisplayLabel = #51109#44592#51452#53469#51200#45817'30'#45380
      FieldName = 'HFUND09'
      Precision = 38
      Size = 2
    end
    object CDSET1GIFT20: TBCDField
      DisplayLabel = #51221#52824#51088#44552
      FieldName = 'GIFT20'
      Precision = 32
      Size = 2
    end
    object CDSET1GIFT10: TBCDField
      DisplayLabel = #48277#51221#44592#48512#44552
      FieldName = 'GIFT10'
      Precision = 32
      Size = 2
    end
    object CDSET1GIFT30: TBCDField
      DisplayLabel = '50%'#44592#48512#44552
      FieldName = 'GIFT30'
      Precision = 32
      Size = 2
    end
    object CDSET1GIFT40: TBCDField
      DisplayLabel = #51333#44368#45800#52404#50808
      FieldName = 'GIFT40'
      Precision = 32
      Size = 2
    end
    object CDSET1GIFT41: TBCDField
      DisplayLabel = #51333#44368#45800#52404
      FieldName = 'GIFT41'
      Precision = 32
      Size = 2
    end
    object CDSET1PEMP02: TBCDField
      DisplayLabel = #44060#51064#50672#44552
      FieldName = 'PEMP02'
      Precision = 32
      Size = 2
    end
    object CDSET1PEMP01: TBCDField
      DisplayLabel = #50672#44552#51200#52629
      FieldName = 'PEMP01'
      Precision = 32
      Size = 2
    end
    object CDSET1HFUND02: TBCDField
      DisplayLabel = #52397#50557#51200#52629
      FieldName = 'HFUND02'
      Precision = 32
      Size = 2
    end
    object CDSET1HFUND03: TBCDField
      DisplayLabel = #44540#47196#51088#51452#53469#47560#47144
      FieldName = 'HFUND03'
      Precision = 32
      Size = 2
    end
    object CDSET1HFUND01: TBCDField
      DisplayLabel = #51452#53469#52397#50557#51333#54633#51200#52629
      FieldName = 'HFUND01'
      Precision = 32
      Size = 2
    end
    object CDSET1HFUND04: TBCDField
      DisplayLabel = #51109#44592#51452#53469#47560#47144
      FieldName = 'HFUND04'
      Precision = 32
      Size = 2
    end
    object CDSET1CARD01: TBCDField
      DisplayLabel = #49888#50857#52852#46300#49324#50857
      FieldName = 'CARD01'
      Precision = 32
      Size = 2
    end
    object CDSET1CARD05: TBCDField
      DisplayLabel = #54788#44552#50689#49688#51613
      FieldName = 'CARD05'
      Precision = 32
      Size = 2
    end
    object CDSET1CARD04: TBCDField
      DisplayLabel = #51648#47196#45225#48512
      FieldName = 'CARD04'
      Precision = 32
      Size = 2
    end
    object CDSET1CARD02: TBCDField
      DisplayLabel = #51649#48520#52852#46300#46321
      FieldName = 'CARD02'
      Precision = 32
      Size = 2
    end
    object CDSET1FUND1: TBCDField
      DisplayLabel = #51109#44592#51452#49885#54805#51200#52629'1'#45380#52264
      FieldName = 'FUND1'
      Precision = 17
      Size = 2
    end
    object CDSET1FUND2: TBCDField
      DisplayLabel = #51109#44592#51452#49885#54805#51200#52629'2'#45380#52264
      FieldName = 'FUND2'
      Precision = 17
      Size = 2
    end
    object CDSET1FUND3: TBCDField
      DisplayLabel = #51109#44592#51452#49885#54805#51200#52629'3'#45380#52264
      FieldName = 'FUND3'
      Precision = 17
      Size = 2
    end
    object CDSET1HFUND06: TBCDField
      DisplayLabel = #51452#53469#52712#46301' '#52264#51077#44552' '#50896#47532#44552#49345#54872
      FieldName = 'HFUND06'
      Precision = 32
      Size = 2
    end
    object CDSET1CHILD_VAL_ADD: TIntegerField
      DisplayLabel = #45796#51088#45376
      FieldName = 'CHILD_VAL_ADD'
    end
    object CDSET1CHILDBIRTH_VAL: TIntegerField
      DisplayLabel = #52636#49328
      FieldName = 'CHILDBIRTH_VAL'
    end
    object CDSET1GIFT21: TBCDField
      FieldName = 'GIFT21'
      Precision = 32
      Size = 2
    end
    object CDSET1GIFT42: TBCDField
      FieldName = 'GIFT42'
      Precision = 32
      Size = 2
    end
    object CDSET1HMOVE: TIntegerField
      FieldName = 'HMOVE'
    end
    object CDSET1PEMP03: TBCDField
      FieldName = 'PEMP03'
      Precision = 32
      Size = 2
    end
    object CDSET1OLD60_VAL: TIntegerField
      FieldName = 'OLD60_VAL'
    end
  end
end
