object GA8100R: TGA8100R
  Left = -8
  Top = 92
  Width = 1013
  Height = 305
  HorzScrollBar.Position = 141
  Caption = 'GA8100R '#51064#49324#44592#48376#51221#48372' '#47749#49464#49436'('#44049')'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = True
  Position = poDefault
  Scaled = False
  OnClose = FormClose
  PixelsPerInch = 96
  TextHeight = 13
  object QuickRep1: TQuickRep
    Tag = 1
    Left = -134
    Top = 7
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
    object PageHeaderBand1: TQRBand
      Left = 38
      Top = 38
      Width = 1047
      Height = 115
      Frame.Color = clBlack
      Frame.DrawTop = False
      Frame.DrawBottom = True
      Frame.DrawLeft = False
      Frame.DrawRight = False
      Frame.Width = 2
      AlignToBottom = False
      Color = clWhite
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        304.270833333333300000
        2770.187500000000000000)
      BandType = rbPageHeader
      object QRLabel1: TQRLabel
        Left = -134
        Top = 14
        Width = 283
        Height = 27
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = True
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          71.437500000000000000
          1010.708333333333000000
          37.041666666666670000
          748.770833333333300000)
        Alignment = taCenter
        AlignToBand = True
        AutoSize = False
        AutoStretch = False
        Caption = #51064#49324#44592#48376#51221#48372' '#47749#49464#49436' ('#44049')'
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
        Top = 8
        Width = 50
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          21.166666666666670000
          21.166666666666670000
          132.291666666666700000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = 'GA8100R'
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRLabel2: TQRLabel
        Left = 53
        Top = 90
        Width = 31
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          140.229166666666700000
          238.125000000000000000
          82.020833333333340000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #49457#47749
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
      object QRLabel9: TQRLabel
        Left = 101
        Top = 90
        Width = 61
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          267.229166666666700000
          238.125000000000000000
          161.395833333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #44060#51064#48264#54840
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
      object QRShape1: TQRShape
        Left = 0
        Top = 80
        Width = 1047
        Height = 1
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          2.645833333333333000
          0.000000000000000000
          211.666666666666700000
          2770.187500000000000000)
        Pen.Width = 4
        Shape = qrsHorLine
        VertAdjust = 0
      end
      object QRLabel6: TQRLabel
        Left = 169
        Top = 90
        Width = 91
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          447.145833333333300000
          238.125000000000000000
          240.770833333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #51452#48124#46321#47197#48264#54840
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
      object QRLabel7: TQRLabel
        Left = 295
        Top = 90
        Width = 61
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          780.520833333333300000
          238.125000000000000000
          161.395833333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #49548#49549#48512#49436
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
      object QRLabel10: TQRLabel
        Left = 413
        Top = 90
        Width = 69
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          1092.729166666667000000
          238.125000000000000000
          182.562500000000000000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #51649#52293'/'#51649#47924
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
      object QRLabel11: TQRLabel
        Left = 548
        Top = 90
        Width = 63
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          1449.916666666667000000
          238.125000000000000000
          166.687500000000000000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #51649'    '#51333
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
      object QRLabel12: TQRLabel
        Left = 684
        Top = 90
        Width = 63
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          1809.750000000000000000
          238.125000000000000000
          166.687500000000000000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #51649'    '#44553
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
      object QRLabel13: TQRLabel
        Left = 775
        Top = 90
        Width = 31
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          2050.520833333333000000
          238.125000000000000000
          82.020833333333340000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #54840#48393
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
      object QRLabel14: TQRLabel
        Left = 823
        Top = 90
        Width = 46
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          2177.520833333333000000
          238.125000000000000000
          121.708333333333400000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #51077#49324#51068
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
      object QRLabel15: TQRLabel
        Left = 892
        Top = 90
        Width = 46
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          2360.083333333333000000
          238.125000000000000000
          121.708333333333400000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #51649#44553#51068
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
      object QRLabel16: TQRLabel
        Left = 957
        Top = 90
        Width = 91
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          2532.062500000000000000
          238.125000000000000000
          240.770833333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #54788#48512#49436#48156#47161#51068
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
      object QRShape37: TQRShape
        Left = 36
        Top = 81
        Width = 1
        Height = 32
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          84.666666666666670000
          95.250000000000000000
          213.430555555555600000
          3.527777777777778000)
        Shape = qrsRectangle
        VertAdjust = 0
      end
      object QRShape2: TQRShape
        Left = 0
        Top = 81
        Width = 1
        Height = 32
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          84.666666666666670000
          0.000000000000000000
          213.430555555555600000
          3.527777777777778000)
        Shape = qrsRectangle
        VertAdjust = 0
      end
      object QRShape3: TQRShape
        Left = 97
        Top = 81
        Width = 1
        Height = 32
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          84.666666666666670000
          257.527777777777800000
          213.430555555555600000
          3.527777777777778000)
        Shape = qrsRectangle
        VertAdjust = 0
      end
      object QRShape5: TQRShape
        Left = 265
        Top = 81
        Width = 1
        Height = 32
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          84.666666666666670000
          701.145833333333400000
          214.312500000000000000
          2.645833333333333000)
        Shape = qrsRectangle
        VertAdjust = 0
      end
      object QRShape6: TQRShape
        Left = 387
        Top = 81
        Width = 1
        Height = 32
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          84.666666666666670000
          1023.937500000000000000
          214.312500000000000000
          2.645833333333333000)
        Shape = qrsRectangle
        VertAdjust = 0
      end
      object QRShape7: TQRShape
        Left = 508
        Top = 81
        Width = 1
        Height = 32
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          84.666666666666670000
          1344.083333333333000000
          213.430555555555600000
          3.527777777777778000)
        Shape = qrsRectangle
        VertAdjust = 0
      end
      object QRShape8: TQRShape
        Left = 647
        Top = 81
        Width = 1
        Height = 32
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          84.666666666666670000
          1712.736111111111000000
          213.430555555555600000
          3.527777777777778000)
        Shape = qrsRectangle
        VertAdjust = 0
      end
      object QRShape9: TQRShape
        Left = 767
        Top = 81
        Width = 1
        Height = 32
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          84.666666666666670000
          2030.236111111111000000
          213.430555555555600000
          3.527777777777778000)
        Shape = qrsRectangle
        VertAdjust = 0
      end
      object QRShape10: TQRShape
        Left = 809
        Top = 81
        Width = 1
        Height = 32
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          84.666666666666670000
          2141.361111111111000000
          213.430555555555600000
          3.527777777777778000)
        Shape = qrsRectangle
        VertAdjust = 0
      end
      object QRShape11: TQRShape
        Left = 879
        Top = 81
        Width = 1
        Height = 32
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          84.666666666666670000
          2326.569444444444000000
          213.430555555555600000
          3.527777777777778000)
        Shape = qrsRectangle
        VertAdjust = 0
      end
      object QRShape12: TQRShape
        Left = 951
        Top = 81
        Width = 1
        Height = 32
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          84.666666666666670000
          2517.069444444444000000
          213.430555555555600000
          3.527777777777778000)
        Shape = qrsRectangle
        VertAdjust = 0
      end
      object QRShape13: TQRShape
        Left = 1046
        Top = 81
        Width = 1
        Height = 32
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          84.666666666666670000
          2767.541666666667000000
          213.430555555555600000
          3.527777777777778000)
        Shape = qrsRectangle
        VertAdjust = 0
      end
      object QRLabel5: TQRLabel
        Left = 4
        Top = 90
        Width = 31
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          10.583333333333330000
          238.125000000000000000
          82.020833333333340000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #49692#48264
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
        Left = 161
        Top = 81
        Width = 1
        Height = 32
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          84.666666666666670000
          425.097222222222200000
          213.430555555555600000
          3.527777777777778000)
        Shape = qrsRectangle
        VertAdjust = 0
      end
      object QRLabel17: TQRLabel
        Left = 787
        Top = 56
        Width = 64
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          2082.270833333333000000
          148.166666666666700000
          169.333333333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #51089#49457#51068#51088':'
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRLabelDate: TQRLabel
        Left = 857
        Top = 56
        Width = 78
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          2267.479166666667000000
          148.166666666666700000
          206.375000000000000000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = 'QRLabelDate'
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRLabel18: TQRLabel
        Left = 940
        Top = 56
        Width = 38
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          2487.083333333333000000
          148.166666666666700000
          100.541666666666700000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = 'PAGE:'
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRSysData3: TQRSysData
        Left = 981
        Top = 56
        Width = 50
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          2595.562500000000000000
          148.166666666666700000
          132.291666666666700000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        Color = clWhite
        Data = qrsPageNumber
        Transparent = False
        FontSize = 10
      end
    end
    object DetailBand1: TQRBand
      Left = 38
      Top = 153
      Width = 1047
      Height = 33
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
        87.312500000000000000
        2770.187500000000000000)
      BandType = rbDetail
      object QRDBText1: TQRDBText
        Left = 40
        Top = 8
        Width = 15
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          105.833333333333300000
          21.166666666666670000
          39.687500000000000000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'NM'
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRDBText2: TQRDBText
        Left = 115
        Top = 8
        Width = 15
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          304.270833333333300000
          21.166666666666670000
          39.687500000000000000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'ID'
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRDBText3: TQRDBText
        Left = 166
        Top = 8
        Width = 22
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          439.208333333333300000
          21.166666666666670000
          58.208333333333330000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'SSN'
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRDBText4: TQRDBText
        Left = 269
        Top = 8
        Width = 71
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          711.729166666666700000
          21.166666666666670000
          187.854166666666700000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'Lu_DEPT_CD'
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRDBText5: TQRDBText
        Left = 391
        Top = 8
        Width = 50
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          1034.520833333333000000
          21.166666666666670000
          132.291666666666700000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'Ca_DUTY'
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRDBText6: TQRDBText
        Left = 515
        Top = 8
        Width = 92
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          1362.604166666667000000
          21.166666666666670000
          243.416666666666700000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'Lu_JOBTYPE_CD'
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRDBText7: TQRDBText
        Left = 653
        Top = 8
        Width = 78
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          1727.729166666667000000
          21.166666666666670000
          206.375000000000000000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'Lu_POSRK_CD'
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRDBText8: TQRDBText
        Left = 768
        Top = 8
        Width = 43
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          2032.000000000000000000
          21.166666666666670000
          114.652777777777800000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'PYSTEP'
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRDBText9: TQRDBText
        Left = 812
        Top = 8
        Width = 43
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          2148.416666666667000000
          21.166666666666670000
          113.770833333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'IN_DTE'
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRDBText10: TQRDBText
        Left = 883
        Top = 8
        Width = 64
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          2336.270833333333000000
          21.166666666666670000
          169.333333333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'POSRK_DTE'
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRDBText11: TQRDBText
        Left = 953
        Top = 8
        Width = 93
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          2520.597222222222000000
          21.166666666666670000
          245.180555555555600000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'BLN_DTE'
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRShape14: TQRShape
        Left = 36
        Top = 0
        Width = 1
        Height = 32
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          84.666666666666670000
          95.250000000000000000
          0.000000000000000000
          3.527777777777778000)
        Shape = qrsRectangle
        VertAdjust = 0
      end
      object QRShape15: TQRShape
        Left = 0
        Top = 0
        Width = 1
        Height = 32
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          84.666666666666670000
          0.000000000000000000
          0.000000000000000000
          3.527777777777778000)
        Shape = qrsRectangle
        VertAdjust = 0
      end
      object QRShape16: TQRShape
        Left = 97
        Top = 0
        Width = 1
        Height = 32
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          84.666666666666670000
          257.527777777777800000
          0.000000000000000000
          3.527777777777778000)
        Shape = qrsRectangle
        VertAdjust = 0
      end
      object QRShape18: TQRShape
        Left = 387
        Top = 0
        Width = 1
        Height = 32
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          84.666666666666670000
          1023.937500000000000000
          0.000000000000000000
          2.645833333333333000)
        Shape = qrsRectangle
        VertAdjust = 0
      end
      object QRShape19: TQRShape
        Left = 508
        Top = 0
        Width = 1
        Height = 32
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          84.666666666666670000
          1344.083333333333000000
          0.000000000000000000
          3.527777777777778000)
        Shape = qrsRectangle
        VertAdjust = 0
      end
      object QRShape20: TQRShape
        Left = 161
        Top = 0
        Width = 1
        Height = 32
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          84.666666666666670000
          425.097222222222200000
          0.000000000000000000
          3.527777777777778000)
        Shape = qrsRectangle
        VertAdjust = 0
      end
      object QRShape17: TQRShape
        Left = 265
        Top = 0
        Width = 1
        Height = 32
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          84.666666666666670000
          701.145833333333400000
          0.000000000000000000
          2.645833333333333000)
        Shape = qrsRectangle
        VertAdjust = 0
      end
      object QRShape21: TQRShape
        Left = 647
        Top = 0
        Width = 1
        Height = 32
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          84.666666666666670000
          1712.736111111111000000
          0.000000000000000000
          3.527777777777778000)
        Shape = qrsRectangle
        VertAdjust = 0
      end
      object QRShape22: TQRShape
        Left = 767
        Top = 0
        Width = 1
        Height = 32
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          84.666666666666670000
          2030.236111111111000000
          0.000000000000000000
          3.527777777777778000)
        Shape = qrsRectangle
        VertAdjust = 0
      end
      object QRShape23: TQRShape
        Left = 809
        Top = 0
        Width = 1
        Height = 32
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          84.666666666666670000
          2141.361111111111000000
          0.000000000000000000
          3.527777777777778000)
        Shape = qrsRectangle
        VertAdjust = 0
      end
      object QRShape24: TQRShape
        Left = 879
        Top = 0
        Width = 1
        Height = 32
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          84.666666666666670000
          2326.569444444444000000
          0.000000000000000000
          3.527777777777778000)
        Shape = qrsRectangle
        VertAdjust = 0
      end
      object QRShape25: TQRShape
        Left = 951
        Top = 0
        Width = 1
        Height = 32
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          84.666666666666670000
          2517.069444444444000000
          0.000000000000000000
          3.527777777777778000)
        Shape = qrsRectangle
        VertAdjust = 0
      end
      object QRShape26: TQRShape
        Left = 1046
        Top = 0
        Width = 1
        Height = 32
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          84.666666666666670000
          2767.541666666667000000
          0.000000000000000000
          3.527777777777778000)
        Shape = qrsRectangle
        VertAdjust = 0
      end
      object QRSysData1: TQRSysData
        Left = 3
        Top = 8
        Width = 32
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          7.055555555555556000
          21.166666666666670000
          84.666666666666670000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        Data = qrsDetailNo
        Transparent = False
        FontSize = 10
      end
    end
    object PageFooterBand1: TQRBand
      Left = 38
      Top = 186
      Width = 1047
      Height = 30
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
        79.375000000000000000
        2770.187500000000000000)
      BandType = rbPageFooter
      object QRLabel8: TQRLabel
        Left = 892
        Top = 8
        Width = 153
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          2360.083333333333000000
          21.166666666666670000
          404.812500000000000000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = '-'#49436#50872#45824#54617#44368#52824#44284#48337#50896'-'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
    end
  end
  object CDSet1: TADOQuery
    Connection = GADMCOS.ADOConn
    CursorType = ctStatic
    OnCalcFields = CDSet1CalcFields
    Parameters = <>
    SQL.Strings = (
      'SELECT * FROM GAINSAMT')
    Left = 378
    Top = 9
    object CDSet1ID: TStringField
      DisplayLabel = #44060#51064#48264#54840
      FieldName = 'ID'
    end
    object CDSet1NM: TStringField
      DisplayLabel = #49457#47749
      FieldName = 'NM'
    end
    object CDSet1ENG_NM: TStringField
      DisplayLabel = #50689#47928#49457#47749
      FieldName = 'ENG_NM'
      Size = 50
    end
    object CDSet1HANMUN_NM: TStringField
      DisplayLabel = #54620#47928#49457#47749
      FieldName = 'HANMUN_NM'
      Size = 50
    end
    object CDSet1SSN: TStringField
      DisplayLabel = #51452#48124#46321#47197#48264#54840
      FieldName = 'SSN'
      EditMask = '999999-9999999;0;_'
    end
    object CDSet1BRTH: TStringField
      DisplayLabel = #49373#45380#50900#51068
      FieldName = 'BRTH'
      EditMask = '9999-99-99;0;_'
    end
    object CDSet1BRTH_CLS: TStringField
      FieldName = 'BRTH_CLS'
    end
    object CDSet1Lu_JOBTYPE_CD: TStringField
      DisplayLabel = #51649#51333
      FieldKind = fkLookup
      FieldName = 'Lu_JOBTYPE_CD'
      LookupDataSet = GADMCOS.CDSet005
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'JOBTYPE_CD'
      Lookup = True
    end
    object CDSet1Lu_POSRK_CD: TStringField
      DisplayLabel = #51649#44553
      FieldKind = fkLookup
      FieldName = 'Lu_POSRK_CD'
      LookupDataSet = GADMCOS.CDSet007
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'POSRK_CD'
      Lookup = True
    end
    object CDSet1PYSTEP: TStringField
      DisplayLabel = #54840#48393
      FieldName = 'PYSTEP'
    end
    object CDSet1Lu_DUTY_CD1: TStringField
      FieldKind = fkLookup
      FieldName = 'Lu_DUTY_CD1'
      LookupDataSet = GADMCOS.CDSet008
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'DUTY_CD1'
      Size = 100
      Lookup = True
    end
    object CDSet1POS_DTE1: TStringField
      DisplayLabel = #51649#52293#51068#51088'1'
      FieldName = 'POS_DTE1'
    end
    object CDSet1POS_EDTE1: TStringField
      FieldName = 'POS_EDTE1'
    end
    object CDSet1Lu_DUTY_CD2: TStringField
      FieldKind = fkLookup
      FieldName = 'Lu_DUTY_CD2'
      LookupDataSet = GADMCOS.CDSet008
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'DUTY_CD2'
      Size = 100
      Lookup = True
    end
    object CDSet1POS_DTE2: TStringField
      DisplayLabel = #51649#52293#51068#51088'2'
      FieldName = 'POS_DTE2'
    end
    object CDSet1POS_EDTE2: TStringField
      FieldName = 'POS_EDTE2'
    end
    object CDSet1Lu_DUTY_CD3: TStringField
      FieldKind = fkLookup
      FieldName = 'Lu_DUTY_CD3'
      LookupDataSet = GADMCOS.CDSet008
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'DUTY_CD3'
      Size = 100
      Lookup = True
    end
    object CDSet1POS_DTE3: TStringField
      DisplayLabel = #51649#52293#51068#51088'3'
      FieldName = 'POS_DTE3'
    end
    object CDSet1POS_EDTE3: TStringField
      FieldName = 'POS_EDTE3'
    end
    object CDSet1Lu_DUTY_CD4: TStringField
      FieldKind = fkLookup
      FieldName = 'Lu_DUTY_CD4'
      LookupDataSet = GADMCOS.CDSet008
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'DUTY_CD4'
      Size = 100
      Lookup = True
    end
    object CDSet1POS_DTE4: TStringField
      DisplayLabel = #51649#52293#51068#51088'4'
      FieldName = 'POS_DTE4'
    end
    object CDSet1POS_EDTE4: TStringField
      FieldName = 'POS_EDTE4'
    end
    object CDSet1Lu_DUTY_CD5: TStringField
      FieldKind = fkLookup
      FieldName = 'Lu_DUTY_CD5'
      LookupDataSet = GADMCOS.CDSet008
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'DUTY_CD5'
      Size = 100
      Lookup = True
    end
    object CDSet1POS_DTE5: TStringField
      DisplayLabel = #51649#52293#51068#51088'5'
      FieldName = 'POS_DTE5'
    end
    object CDSet1POS_EDTE5: TStringField
      FieldName = 'POS_EDTE5'
    end
    object CDSet1Lu_JOB_CD: TStringField
      DisplayLabel = #51649#47924
      FieldKind = fkLookup
      FieldName = 'Lu_JOB_CD'
      LookupDataSet = GADMCOS.CDSet009
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'JOB_CD'
      Lookup = True
    end
    object CDSet1Lu_BRANCH_CD: TStringField
      DisplayLabel = #48512#47928#49548#49549
      FieldKind = fkLookup
      FieldName = 'Lu_BRANCH_CD'
      LookupDataSet = GADMCOS.CDSet011
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'BRANCH_CD'
      Lookup = True
    end
    object CDSet1Lu_COST_UNT_CD: TStringField
      DisplayLabel = #44540#47924#51648#47749
      FieldKind = fkLookup
      FieldName = 'Lu_COST_UNT_CD'
      LookupDataSet = GADMCOS.CDSet_dept
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'COST_UNT_CD'
      Lookup = True
    end
    object CDSet1Lu_ENTR_CLS_CD: TStringField
      DisplayLabel = #48156#47161#44396#48516
      FieldKind = fkLookup
      FieldName = 'Lu_ENTR_CLS_CD'
      LookupDataSet = GADMCOS.CDSet010
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'ENTR_CLS_CD'
      Lookup = True
    end
    object CDSet1PYSTEP_DTE: TStringField
      DisplayLabel = #54840#48393#49849#44553#44592#51456#50900
      FieldName = 'PYSTEP_DTE'
      EditMask = '9999-99;0;_'
    end
    object CDSet1IN_DTE: TStringField
      DisplayLabel = #51077#49324#51068#51088
      FieldName = 'IN_DTE'
      EditMask = '9999-99-99;0;_'
    end
    object CDSet1BLN_DTE: TStringField
      DisplayLabel = #54788#49548#49549#48156#47161#51068#51088
      FieldName = 'BLN_DTE'
      EditMask = '9999-99-99;0;_'
    end
    object CDSet1POSRK_DTE: TStringField
      DisplayLabel = #54788#51649#44553#48156#47161#51068#51088
      FieldName = 'POSRK_DTE'
      EditMask = '9999-99-99;0;_'
    end
    object CDSet1Lu_BOHUN_CD: TStringField
      DisplayLabel = #48372#54984#46321#44553
      FieldKind = fkLookup
      FieldName = 'Lu_BOHUN_CD'
      LookupDataSet = GADMCOS.CDSet042
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'BOHUN_CD'
      Lookup = True
    end
    object CDSet1BOHUN_NO: TStringField
      DisplayLabel = #48372#54984#48264#54840
      FieldName = 'BOHUN_NO'
    end
    object CDSet1BOHUN_ORG: TStringField
      DisplayLabel = #48372#54984#51648#52397
      FieldName = 'BOHUN_ORG'
      Size = 50
    end
    object CDSet1Lu_HDC_CD: TStringField
      DisplayLabel = #51109#50528#45824#49345#51088#46321#44553#47749
      FieldKind = fkLookup
      FieldName = 'Lu_HDC_CD'
      LookupDataSet = GADMCOS.CDSet043
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'HDC_CD'
      Lookup = True
    end
    object CDSet1Lu_HDC_TYPE: TStringField
      DisplayLabel = #51109#50528#50976#54805#47749
      FieldKind = fkLookup
      FieldName = 'Lu_HDC_TYPE'
      LookupDataSet = GADMCOS.CDSet045
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'HDC_TYPE'
      Lookup = True
    end
    object CDSet1RET_DTE: TStringField
      DisplayLabel = #53748#51649#51068#51088
      FieldName = 'RET_DTE'
      EditMask = '9999-99-99;0;_'
    end
    object CDSet1Lu_ADDR1_CD: TStringField
      DisplayLabel = #50896#51201
      FieldKind = fkLookup
      FieldName = 'Lu_ADDR1_CD'
      LookupDataSet = GADMCOS.CDSet040
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'ADDR1_CD'
      Lookup = True
    end
    object CDSet1HOUSE_HNM: TStringField
      DisplayLabel = #54840#51452#49457#47749
      FieldName = 'HOUSE_HNM'
    end
    object CDSet1Lu_RELA_HCD: TStringField
      DisplayLabel = #54840#51452#50752#51032#44288#44228
      FieldKind = fkLookup
      FieldName = 'Lu_RELA_HCD'
      LookupDataSet = GADMCOS.CDSet012
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'RELA_HCD'
      Lookup = True
    end
    object CDSet1HOUSEH_NAM: TStringField
      DisplayLabel = #49464#45824#51452#49457#47749
      FieldName = 'HOUSEH_NAM'
    end
    object CDSet1BONKWAN: TStringField
      DisplayLabel = #48376#44288
      FieldName = 'BONKWAN'
      Size = 50
    end
    object CDSet1Lu_RLIGN_NM: TStringField
      DisplayLabel = #51333#44368
      FieldKind = fkLookup
      FieldName = 'Lu_RLIGN_NM'
      LookupDataSet = GADMCOS.CDSet027
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'RLIGN_NM'
      Lookup = True
    end
    object CDSet1Lu_HOBBY_CD: TStringField
      DisplayLabel = #52712#48120
      FieldKind = fkLookup
      FieldName = 'Lu_HOBBY_CD'
      LookupDataSet = GADMCOS.CDSet028
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'HOBBY_CD'
      Lookup = True
    end
    object CDSet1HOUSING_YN: TStringField
      DisplayLabel = #51452#53469#49548#50976#47924
      FieldName = 'HOUSING_YN'
    end
    object CDSet1MRY: TStringField
      DisplayLabel = #44208#54844#50668#48512
      FieldName = 'MRY'
    end
    object CDSet1ABO: TStringField
      DisplayLabel = #54792#50529#54805
      FieldName = 'ABO'
    end
    object CDSet1ADDR: TStringField
      DisplayLabel = #54788#51452#49548#51648
      FieldName = 'ADDR'
      Size = 100
    end
    object CDSet1Lu_ADDR_ZIP: TStringField
      DisplayLabel = #51452#49548#46041
      DisplayWidth = 100
      FieldKind = fkLookup
      FieldName = 'Lu_ADDR_ZIP'
      LookupDataSet = GADMCOS.CDSetZIP
      LookupKeyFields = 'ZIPCODE'
      LookupResultField = 'ZIPNM'
      KeyFields = 'ADDR_ZIP'
      Size = 100
      Lookup = True
    end
    object CDSet1HOUSE_TEL: TStringField
      DisplayLabel = #44144#51452#51648#51204#54868#48264#54840
      FieldName = 'HOUSE_TEL'
    end
    object CDSet1Lu_DEPT_CD: TStringField
      DisplayLabel = #49548#49549#48512#49436#47749
      FieldKind = fkLookup
      FieldName = 'Lu_DEPT_CD'
      LookupDataSet = GADMCOS.CDSet_dept
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'DEPT_CD'
      Lookup = True
    end
    object CDSet1PA_DUTY_YN: TStringField
      DisplayLabel = #54028#44204#44540#47924#50668#48512
      FieldName = 'PA_DUTY_YN'
    end
    object CDSet1Lu_PA_PLACE_CD: TStringField
      DisplayLabel = #54028#44204#51648#47749
      FieldKind = fkLookup
      FieldName = 'Lu_PA_PLACE_CD'
      LookupDataSet = GADMCOS.CDSet041
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'PA_PLACE_CD'
      Lookup = True
    end
    object CDSet1PA_FROM: TStringField
      DisplayLabel = #54028#44204#44540#47924#49884#51089#51068#51088
      FieldName = 'PA_FROM'
      EditMask = '9999-99-99;0;_'
    end
    object CDSet1PA_TO: TStringField
      DisplayLabel = #54028#44204#44540#47924#51333#47308#51068#51088
      FieldName = 'PA_TO'
      EditMask = '9999-99-99;0;_'
    end
    object CDSet1SUSPN_YN: TStringField
      DisplayLabel = #55092#51649#50668#48512
      FieldName = 'SUSPN_YN'
    end
    object CDSet1SUSPN_FROM: TStringField
      DisplayLabel = #55092#51649#49884#51089#51068#51088
      FieldName = 'SUSPN_FROM'
      EditMask = '9999-99-99;0;_'
    end
    object CDSet1SUSPN_TO: TStringField
      DisplayLabel = #55092#51649#51333#47308#51068#51088
      FieldName = 'SUSPN_TO'
      EditMask = '9999-99-99;0;_'
    end
    object CDSet1PPTIME_FROM: TStringField
      DisplayLabel = #49884#44036#51228#44228#50557#49884#51089#51068#51088
      FieldName = 'PPTIME_FROM'
      EditMask = '9999-99-99;0;_'
    end
    object CDSet1PPTIME_TO: TStringField
      DisplayLabel = #49884#44036#51228#44228#50557#51333#47308#51068#51088
      FieldName = 'PPTIME_TO'
      EditMask = '9999-99-99;0;_'
    end
    object CDSet1INTEL: TStringField
      DisplayLabel = #50896#45236#51204#54868#48264#54840
      FieldName = 'INTEL'
    end
    object CDSet1PAGER_NO: TStringField
      DisplayLabel = #54840#52636#44592#48264#54840
      FieldName = 'PAGER_NO'
    end
    object CDSet1HPHONE_NO: TStringField
      DisplayLabel = #55092#45824#54256#48264#54840
      FieldName = 'HPHONE_NO'
    end
    object CDSet1ADDR2: TStringField
      DisplayLabel = #48376#51201
      FieldName = 'ADDR2'
      Size = 100
    end
    object CDSet1PREV_ID: TStringField
      DisplayLabel = #51204#48264#44060#51064#48264#54840
      FieldName = 'PREV_ID'
    end
    object CDSet1UNION_YN: TStringField
      DisplayLabel = #45432#51312#44032#51077#50668#48512
      FieldName = 'UNION_YN'
    end
    object CDSet1LICNO: TStringField
      DisplayLabel = #47732#54728#48264#54840
      FieldName = 'LICNO'
    end
    object CDSet1REGIT_NO: TStringField
      DisplayLabel = #51204#44277#51032#46321#47197#48264#54840
      FieldName = 'REGIT_NO'
    end
    object CDSet1EMAIL_ADDR: TStringField
      FieldName = 'EMAIL_ADDR'
      Size = 100
    end
    object CDSet1JOB_CD: TStringField
      DisplayLabel = #51649#47749#53076#46300
      FieldName = 'JOB_CD'
    end
    object CDSet1BRANCH_CD: TStringField
      DisplayLabel = #48512#47928#49548#49549#53076#46300
      FieldName = 'BRANCH_CD'
    end
    object CDSet1COST_UNT_CD: TStringField
      DisplayLabel = #44540#47924#51648#53076#46300
      FieldName = 'COST_UNT_CD'
    end
    object CDSet1ENTR_CLS_CD: TStringField
      DisplayLabel = #48156#47161#44396#48516#53076#46300
      FieldName = 'ENTR_CLS_CD'
    end
    object CDSet1BOHUN_CD: TStringField
      DisplayLabel = #48372#54984#46181#44553#53076#46300
      FieldName = 'BOHUN_CD'
    end
    object CDSet1HDC_CD: TStringField
      DisplayLabel = #51109#50528#46321#44553#53076#46300
      FieldName = 'HDC_CD'
    end
    object CDSet1HDC_TYPE: TStringField
      DisplayLabel = #51109#50528#50976#54805#53076#46300
      FieldName = 'HDC_TYPE'
    end
    object CDSet1ADDR1_CD: TStringField
      DisplayLabel = #50896#51201#53076#46300
      FieldName = 'ADDR1_CD'
    end
    object CDSet1RELA_HCD: TStringField
      DisplayLabel = #54840#51452#50752#51032#44288#44228#53076#46300
      FieldName = 'RELA_HCD'
    end
    object CDSet1RLIGN_NM: TStringField
      DisplayLabel = #51333#44368#53076#46300
      FieldName = 'RLIGN_NM'
    end
    object CDSet1HOBBY_CD: TStringField
      DisplayLabel = #52712#48120#53076#46300
      FieldName = 'HOBBY_CD'
    end
    object CDSet1DEPT_CD: TStringField
      DisplayLabel = #49548#49549#48512#49436#53076#46300
      FieldName = 'DEPT_CD'
    end
    object CDSet1JIK_CD: TStringField
      DisplayLabel = #51649#47749
      FieldName = 'JIK_CD'
    end
    object CDSet1ADDR_ZIP: TStringField
      DisplayLabel = #50864#54200#48264#54840
      FieldName = 'ADDR_ZIP'
      EditMask = '999-999;0;_'
    end
    object CDSet1Ca_NO: TIntegerField
      DisplayLabel = 'NO'
      FieldKind = fkCalculated
      FieldName = 'Ca_NO'
      Calculated = True
    end
    object CDSet1JOBTYPE_CD: TStringField
      DisplayLabel = #51649#51333#53076#46300
      FieldName = 'JOBTYPE_CD'
    end
    object CDSet1POSRK_CD: TStringField
      DisplayLabel = #51649#44553#53076#46300
      FieldName = 'POSRK_CD'
    end
    object CDSet1PA_PLACE_CD: TStringField
      DisplayLabel = #54028#44204#51648#53076#46300
      FieldName = 'PA_PLACE_CD'
    end
    object CDSet1DUTY_CD2: TStringField
      DisplayLabel = #51649#52293#53076#46300'2'
      FieldName = 'DUTY_CD2'
    end
    object CDSet1DUTY_CD3: TStringField
      DisplayLabel = #51649#52293#53076#46300'3'
      FieldName = 'DUTY_CD3'
    end
    object CDSet1DUTY_CD4: TStringField
      DisplayLabel = #51649#52293#53076#46300'4'
      FieldName = 'DUTY_CD4'
    end
    object CDSet1DUTY_CD5: TStringField
      DisplayLabel = #51649#52293#53076#46300'5'
      FieldName = 'DUTY_CD5'
    end
    object CDSet1DUTY_CD1: TStringField
      DisplayLabel = #51649#52293#53076#46300'1'
      FieldName = 'DUTY_CD1'
    end
    object CDSet1Ca_DUTY: TStringField
      DisplayLabel = #51649#47924'/'#51649#52293
      FieldKind = fkCalculated
      FieldName = 'Ca_DUTY'
      Size = 100
      Calculated = True
    end
    object CDSet1SEX_CLS: TStringField
      FieldName = 'SEX_CLS'
    end
    object CDSet1HGHT: TBCDField
      FieldName = 'HGHT'
      Precision = 12
      Size = 0
    end
    object CDSet1BWT: TBCDField
      FieldName = 'BWT'
      Precision = 12
      Size = 0
    end
    object CDSet1PTM_WKTM: TBCDField
      FieldName = 'PTM_WKTM'
      Precision = 12
      Size = 0
    end
    object CDSet1BLN_DP: TStringField
      FieldName = 'BLN_DP'
    end
    object CDSet1BLN_DP1: TStringField
      FieldName = 'BLN_DP1'
    end
    object CDSet1BLN_DP2: TStringField
      FieldName = 'BLN_DP2'
    end
    object CDSet1BLN_DP3: TStringField
      FieldName = 'BLN_DP3'
    end
    object CDSet1PTR_ACT_YN: TStringField
      FieldName = 'PTR_ACT_YN'
    end
    object CDSet1CLNC_ACT_YN: TStringField
      FieldName = 'CLNC_ACT_YN'
    end
    object CDSet1EDIT_DTE: TStringField
      FieldName = 'EDIT_DTE'
      Size = 10
    end
    object CDSet1EDIT_ID: TStringField
      FieldName = 'EDIT_ID'
      Size = 5
    end
    object CDSet1PWD: TStringField
      FieldName = 'PWD'
    end
    object CDSet1INSA_CLS: TStringField
      FieldName = 'INSA_CLS'
      Size = 1
    end
    object CDSet1POS_SDTE1: TStringField
      FieldName = 'POS_SDTE1'
      Size = 10
    end
    object CDSet1POS_SDTE2: TStringField
      FieldName = 'POS_SDTE2'
      Size = 10
    end
    object CDSet1POS_SDTE3: TStringField
      FieldName = 'POS_SDTE3'
      Size = 10
    end
    object CDSet1POS_SDTE4: TStringField
      FieldName = 'POS_SDTE4'
      Size = 10
    end
    object CDSet1POS_SDTE5: TStringField
      FieldName = 'POS_SDTE5'
      Size = 10
    end
    object CDSet1GUN_BO: TStringField
      FieldName = 'GUN_BO'
      Size = 1
    end
    object CDSet1JOBTYPE_ENM: TStringField
      FieldName = 'JOBTYPE_ENM'
    end
    object CDSet1DUTY_OLDCD1: TStringField
      FieldName = 'DUTY_OLDCD1'
    end
    object CDSet1HOBBY: TStringField
      FieldName = 'HOBBY'
    end
    object CDSet1GAUN: TStringField
      FieldName = 'GAUN'
      Size = 5
    end
    object CDSet1GIJANG: TStringField
      FieldName = 'GIJANG'
      Size = 4
    end
    object CDSet1SOMEA: TStringField
      FieldName = 'SOMEA'
      Size = 5
    end
  end
end
