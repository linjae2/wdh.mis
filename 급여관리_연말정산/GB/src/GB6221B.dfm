object GB6221R: TGB6221R
  Left = 372
  Top = 224
  Width = 836
  Height = 480
  VertScrollBar.Position = 21
  Caption = 'GB6221R - '#53748#51649#44552' '#45236#50669#49436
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
    Left = 0
    Top = -21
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
      200.000000000000000000
      2970.000000000000000000
      300.000000000000000000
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
    object DetailBand1: TQRBand
      Left = 76
      Top = 113
      Width = 643
      Height = 309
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
        817.562500000000000000
        1701.270833333333000000)
      BandType = rbDetail
      object QRLabel4: TQRLabel
        Left = 531
        Top = 86
        Width = 110
        Height = 22
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          58.208333333333330000
          1404.937500000000000000
          227.541666666666700000
          291.041666666666700000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = ' '
        Color = clSilver
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRLabel2: TQRLabel
        Left = 2
        Top = 62
        Width = 185
        Height = 24
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          63.500000000000000000
          5.291666666666667000
          164.041666666666700000
          489.479166666666700000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = ' '
        Color = clSilver
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRLabel1: TQRLabel
        Left = 264
        Top = 36
        Width = 117
        Height = 21
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          55.562500000000000000
          698.500000000000000000
          95.250000000000000000
          309.562500000000000000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #53748#51649#44552' '#45236#50669
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -20
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 15
      end
      object QRDBText1: TQRDBText
        Left = 6
        Top = 65
        Width = 80
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          15.875000000000000000
          171.979166666666700000
          211.666666666666700000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clSilver
        DataSet = CDSet1
        DataField = 'ID'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        Transparent = True
        WordWrap = True
        FontSize = 12
      end
      object QRDBText2: TQRDBText
        Left = 90
        Top = 65
        Width = 90
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          238.125000000000000000
          171.979166666666700000
          238.125000000000000000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clSilver
        DataSet = CDSet1
        DataField = 'NM'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 12
      end
      object QRLabel3: TQRLabel
        Left = 553
        Top = 65
        Width = 65
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          1463.145833333333000000
          171.979166666666700000
          171.979166666666700000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #49892#51077#44552#50529
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 12
      end
      object QRDBText3: TQRDBText
        Left = 537
        Top = 89
        Width = 100
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          1420.812500000000000000
          235.479166666666700000
          264.583333333333400000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Color = clSilver
        DataSet = CDSet1
        DataField = 'REAL_RET_MN'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        Mask = '#,###'
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 12
      end
      object QRShape4: TQRShape
        Left = 0
        Top = 60
        Width = 643
        Height = 2
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          5.291666666666667000
          0.000000000000000000
          158.750000000000000000
          1701.270833333333000000)
        Pen.Mode = pmBlack
        Shape = qrsRectangle
        VertAdjust = 0
      end
      object QRLabel5: TQRLabel
        Left = 290
        Top = 114
        Width = 65
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          767.291666666666700000
          301.625000000000000000
          171.979166666666700000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #51648#44553#54637#47785
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 12
      end
      object QRLabel6: TQRLabel
        Left = 290
        Top = 188
        Width = 65
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          767.291666666666700000
          497.416666666666700000
          171.979166666666700000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #44277#51228#54637#47785
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 12
      end
      object QRShape1: TQRShape
        Left = 0
        Top = 108
        Width = 643
        Height = 2
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          5.291666666666667000
          0.000000000000000000
          285.750000000000000000
          1701.270833333333000000)
        Pen.Mode = pmBlack
        Shape = qrsRectangle
        VertAdjust = 0
      end
      object QRShape5: TQRShape
        Left = 529
        Top = 61
        Width = 2
        Height = 49
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          129.645833333333300000
          1399.645833333333000000
          161.395833333333300000
          5.291666666666667000)
        Pen.Mode = pmBlack
        Shape = qrsRectangle
        VertAdjust = 0
      end
      object QRShape2: TQRShape
        Left = 530
        Top = 84
        Width = 111
        Height = 2
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          5.291666666666667000
          1402.291666666667000000
          222.250000000000000000
          293.687500000000000000)
        Pen.Mode = pmBlack
        Shape = qrsRectangle
        VertAdjust = 0
      end
      object QRShape3: TQRShape
        Left = 641
        Top = 61
        Width = 2
        Height = 49
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          129.645833333333300000
          1695.979166666667000000
          161.395833333333300000
          5.291666666666667000)
        Pen.Mode = pmBlack
        Shape = qrsRectangle
        VertAdjust = 0
      end
      object QRShape6: TQRShape
        Left = 0
        Top = 61
        Width = 2
        Height = 49
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          129.645833333333300000
          0.000000000000000000
          161.395833333333300000
          5.291666666666667000)
        Pen.Mode = pmBlack
        Shape = qrsRectangle
        VertAdjust = 0
      end
      object QRShape7: TQRShape
        Left = 0
        Top = 133
        Width = 643
        Height = 1
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          2.645833333333333000
          0.000000000000000000
          351.895833333333300000
          1701.270833333333000000)
        Pen.Mode = pmBlack
        Shape = qrsRectangle
        VertAdjust = 0
      end
      object QRShape8: TQRShape
        Left = 0
        Top = 158
        Width = 643
        Height = 1
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          2.645833333333333000
          0.000000000000000000
          418.041666666666700000
          1701.270833333333000000)
        Pen.Mode = pmBlack
        Shape = qrsRectangle
        VertAdjust = 0
      end
      object QRShape9: TQRShape
        Left = 0
        Top = 183
        Width = 643
        Height = 1
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          2.645833333333333000
          0.000000000000000000
          484.187500000000000000
          1701.270833333333000000)
        Pen.Mode = pmBlack
        Shape = qrsRectangle
        VertAdjust = 0
      end
      object QRShape10: TQRShape
        Left = 0
        Top = 208
        Width = 643
        Height = 1
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          2.645833333333333000
          0.000000000000000000
          550.333333333333300000
          1701.270833333333000000)
        Pen.Mode = pmBlack
        Shape = qrsRectangle
        VertAdjust = 0
      end
      object QRShape11: TQRShape
        Left = 0
        Top = 233
        Width = 643
        Height = 1
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          2.645833333333333000
          0.000000000000000000
          616.479166666666700000
          1701.270833333333000000)
        Pen.Mode = pmBlack
        Shape = qrsRectangle
        VertAdjust = 0
      end
      object QRShape12: TQRShape
        Left = 0
        Top = 258
        Width = 643
        Height = 1
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          2.645833333333333000
          0.000000000000000000
          682.625000000000000000
          1701.270833333333000000)
        Pen.Mode = pmBlack
        Shape = qrsRectangle
        VertAdjust = 0
      end
      object QRShape13: TQRShape
        Left = 0
        Top = 109
        Width = 1
        Height = 149
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          394.229166666666700000
          0.000000000000000000
          288.395833333333300000
          2.645833333333333000)
        Pen.Mode = pmBlack
        Shape = qrsRectangle
        VertAdjust = 0
      end
      object QRShape14: TQRShape
        Left = 642
        Top = 109
        Width = 1
        Height = 150
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          396.875000000000000000
          1698.625000000000000000
          288.395833333333300000
          2.645833333333333000)
        Pen.Mode = pmBlack
        Shape = qrsRectangle
        VertAdjust = 0
      end
      object QRShape15: TQRShape
        Left = 94
        Top = 133
        Width = 1
        Height = 51
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          134.937500000000000000
          248.708333333333300000
          351.895833333333300000
          2.645833333333333000)
        Pen.Mode = pmBlack
        Shape = qrsRectangle
        VertAdjust = 0
      end
      object QRShape16: TQRShape
        Left = 189
        Top = 133
        Width = 1
        Height = 51
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          134.937500000000000000
          500.062500000000000000
          351.895833333333300000
          2.645833333333333000)
        Pen.Mode = pmBlack
        Shape = qrsRectangle
        VertAdjust = 0
      end
      object QRShape17: TQRShape
        Left = 339
        Top = 133
        Width = 1
        Height = 51
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          134.937500000000000000
          896.937500000000000000
          351.895833333333300000
          2.645833333333333000)
        Pen.Mode = pmBlack
        Shape = qrsRectangle
        VertAdjust = 0
      end
      object QRShape18: TQRShape
        Left = 435
        Top = 133
        Width = 1
        Height = 51
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          134.937500000000000000
          1150.937500000000000000
          351.895833333333300000
          2.645833333333333000)
        Pen.Mode = pmBlack
        Shape = qrsRectangle
        VertAdjust = 0
      end
      object QRShape19: TQRShape
        Left = 529
        Top = 133
        Width = 1
        Height = 51
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          134.937500000000000000
          1399.645833333333000000
          351.895833333333300000
          2.645833333333333000)
        Pen.Mode = pmBlack
        Shape = qrsRectangle
        VertAdjust = 0
      end
      object QRShape20: TQRShape
        Left = 94
        Top = 208
        Width = 1
        Height = 51
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          134.937500000000000000
          248.708333333333300000
          550.333333333333300000
          2.645833333333333000)
        Pen.Mode = pmBlack
        Shape = qrsRectangle
        VertAdjust = 0
      end
      object QRShape21: TQRShape
        Left = 189
        Top = 208
        Width = 1
        Height = 51
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          134.937500000000000000
          500.062500000000000000
          550.333333333333300000
          2.645833333333333000)
        Pen.Mode = pmBlack
        Shape = qrsRectangle
        VertAdjust = 0
      end
      object QRShape22: TQRShape
        Left = 339
        Top = 208
        Width = 1
        Height = 51
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          134.937500000000000000
          896.937500000000000000
          550.333333333333300000
          2.645833333333333000)
        Pen.Mode = pmBlack
        Shape = qrsRectangle
        VertAdjust = 0
      end
      object QRShape23: TQRShape
        Left = 435
        Top = 208
        Width = 1
        Height = 51
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          134.937500000000000000
          1150.937500000000000000
          550.333333333333300000
          2.645833333333333000)
        Pen.Mode = pmBlack
        Shape = qrsRectangle
        VertAdjust = 0
      end
      object QRShape24: TQRShape
        Left = 529
        Top = 208
        Width = 1
        Height = 51
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          134.937500000000000000
          1399.645833333333000000
          550.333333333333300000
          2.645833333333333000)
        Pen.Mode = pmBlack
        Shape = qrsRectangle
        VertAdjust = 0
      end
      object QRLabel7: TQRLabel
        Left = 25
        Top = 138
        Width = 49
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          66.145833333333330000
          365.125000000000000000
          129.645833333333300000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #53748#51649#44552
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 12
      end
      object QRLabel8: TQRLabel
        Left = 116
        Top = 138
        Width = 65
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          306.916666666666700000
          365.125000000000000000
          171.979166666666700000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #53748#51649#49688#45817
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 12
      end
      object QRLabel9: TQRLabel
        Left = 216
        Top = 138
        Width = 97
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          571.500000000000000000
          365.125000000000000000
          256.645833333333300000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #47749#50696#53748#51649#49688#45817
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 12
      end
      object QRLabel10: TQRLabel
        Left = 356
        Top = 138
        Width = 65
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          941.916666666666700000
          365.125000000000000000
          171.979166666666700000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #44540#47196#49548#46301
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 12
      end
      object QRLabel11: TQRLabel
        Left = 442
        Top = 138
        Width = 81
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          1169.458333333333000000
          365.125000000000000000
          214.312500000000000000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #50672#50900#52264#49688#45817
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 12
      end
      object QRLabel12: TQRLabel
        Left = 553
        Top = 138
        Width = 65
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          1463.145833333333000000
          365.125000000000000000
          171.979166666666700000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #51648#44553#52509#50529
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 12
      end
      object QRLabel13: TQRLabel
        Left = 25
        Top = 213
        Width = 49
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          66.145833333333330000
          563.562500000000000000
          129.645833333333300000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #49548#46301#49464
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 12
      end
      object QRLabel14: TQRLabel
        Left = 124
        Top = 213
        Width = 49
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          328.083333333333300000
          563.562500000000000000
          129.645833333333300000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #51452#48124#49464
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 12
      end
      object QRLabel15: TQRLabel
        Left = 192
        Top = 213
        Width = 145
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          508.000000000000000000
          563.562500000000000000
          383.645833333333300000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #44397#48124#50672#44552#53748#51649#51204#54872#44552
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 12
      end
      object QRLabel16: TQRLabel
        Left = 356
        Top = 213
        Width = 65
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          941.916666666666700000
          563.562500000000000000
          171.979166666666700000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #44592#53440#44277#51228
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 12
      end
      object QRLabel17: TQRLabel
        Left = 442
        Top = 213
        Width = 81
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          1169.458333333333000000
          563.562500000000000000
          214.312500000000000000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #44256#50857#48372#54744#47308
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 12
      end
      object QRLabel18: TQRLabel
        Left = 553
        Top = 213
        Width = 65
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          1463.145833333333000000
          563.562500000000000000
          171.979166666666700000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #44277#51228#52509#50529
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 12
      end
      object QRLabel19: TQRLabel
        Left = 530
        Top = 159
        Width = 112
        Height = 24
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          63.500000000000000000
          1402.291666666667000000
          420.687500000000000000
          296.333333333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = ' '
        Color = clSilver
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRLabel20: TQRLabel
        Left = 530
        Top = 234
        Width = 112
        Height = 24
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          63.500000000000000000
          1402.291666666667000000
          619.125000000000000000
          296.333333333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = ' '
        Color = clSilver
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRDBText4: TQRDBText
        Left = 24
        Top = 163
        Width = 65
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          63.500000000000000000
          431.270833333333300000
          171.979166666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'RET_MONY'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = #44404#47548#52404
        Font.Style = []
        Mask = '#,###'
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 12
      end
      object QRDBText5: TQRDBText
        Left = 127
        Top = 163
        Width = 57
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          336.020833333333400000
          431.270833333333300000
          150.812500000000000000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'RET_ALW'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = #44404#47548#52404
        Font.Style = []
        Mask = '#,###'
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 12
      end
      object QRDBText6: TQRDBText
        Left = 269
        Top = 163
        Width = 65
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          711.729166666666700000
          431.270833333333300000
          171.979166666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'HRET_ALW'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = #44404#47548#52404
        Font.Style = []
        Mask = '#,###'
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 12
      end
      object QRDBText7: TQRDBText
        Left = 483
        Top = 163
        Width = 41
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          1277.937500000000000000
          431.270833333333300000
          108.479166666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'YMVAC'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = #44404#47548#52404
        Font.Style = []
        Mask = '#,###'
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 12
      end
      object QRDBText8: TQRDBText
        Left = 548
        Top = 163
        Width = 89
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          1449.916666666667000000
          431.270833333333300000
          235.479166666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Color = clSilver
        DataSet = CDSet1
        DataField = 'RET_MN_TOT2'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = #44404#47548#52404
        Font.Style = []
        Mask = '#,###'
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 12
      end
      object QRExpr1: TQRExpr
        Left = 342
        Top = 163
        Width = 88
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          904.875000000000000000
          431.270833333333300000
          232.833333333333300000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = #44404#47548#52404
        Font.Style = []
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = False
        Transparent = False
        WordWrap = True
        Expression = 'CDSet1.B_OTH_PY + CDSet1.HOLI_PY + CDSet1.OT_PY + CDSet1.NGT_PY'
        Mask = '#,###'
        FontSize = 12
      end
      object QRDBText9: TQRDBText
        Left = 48
        Top = 238
        Width = 41
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          127.000000000000000000
          629.708333333333300000
          108.479166666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'GATAX'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = #44404#47548#52404
        Font.Style = []
        Mask = '#,###'
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 12
      end
      object QRDBText10: TQRDBText
        Left = 127
        Top = 238
        Width = 57
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          336.020833333333400000
          629.708333333333300000
          150.812500000000000000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'RES_TAX'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = #44404#47548#52404
        Font.Style = []
        Mask = '#,###'
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 12
      end
      object QRExpr2: TQRExpr
        Left = 342
        Top = 238
        Width = 88
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          904.875000000000000000
          629.708333333333300000
          232.833333333333300000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = #44404#47548#52404
        Font.Style = []
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = False
        Transparent = False
        WordWrap = True
        Expression = 
          'CDSet1.MEAL_SPRT_RET + CDSet1.TRAF_SPRT_RET + CDSet1.NOREST_RET ' +
          '+ CDSet1.CAREINS_MN + CDSet1.PY_RET + CDSet1.TAX_RET + CDSet1.CR' +
          'EDIT_ATTMONY'
        Mask = '#,###'
        FontSize = 12
      end
      object QRDBText12: TQRDBText
        Left = 467
        Top = 238
        Width = 57
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          1235.604166666667000000
          629.708333333333300000
          150.812500000000000000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'EMP_INS'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = #44404#47548#52404
        Font.Style = []
        Mask = '#,###'
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 12
      end
      object QRExpr3: TQRExpr
        Left = 192
        Top = 238
        Width = 142
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          508.000000000000000000
          629.708333333333300000
          375.708333333333300000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = #44404#47548#52404
        Font.Style = []
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = False
        Transparent = False
        WordWrap = True
        Expression = 'CDSet1.NPEN_BON + CDSet1.NPEN_PA'
        Mask = '#,###'
        FontSize = 12
      end
      object QRExpr4: TQRExpr
        Left = 534
        Top = 238
        Width = 103
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          1412.875000000000000000
          629.708333333333300000
          272.520833333333300000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = #44404#47548#52404
        Font.Style = []
        Color = clSilver
        ParentFont = False
        ResetAfterPrint = False
        Transparent = False
        WordWrap = True
        Expression = 'CDSet1.MINUS_MN_TOT - CDSet1.RINSU_MONY'
        Mask = '#,###'
        FontSize = 12
      end
      object QRLabel21: TQRLabel
        Left = 380
        Top = 65
        Width = 113
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          1005.416666666667000000
          171.979166666666700000
          298.979166666666700000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #53748#51649#50672#44552#48372#54744#44552
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 12
      end
      object QRShape25: TQRShape
        Left = 339
        Top = 61
        Width = 1
        Height = 49
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          129.645833333333300000
          896.937500000000000000
          161.395833333333300000
          2.645833333333333000)
        Pen.Mode = pmBlack
        Shape = qrsRectangle
        VertAdjust = 0
      end
      object QRShape26: TQRShape
        Left = 339
        Top = 85
        Width = 191
        Height = 1
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          2.645833333333333000
          896.937500000000000000
          224.895833333333300000
          505.354166666666700000)
        Pen.Mode = pmBlack
        Shape = qrsRectangle
        VertAdjust = 0
      end
      object QRDBText11: TQRDBText
        Left = 443
        Top = 89
        Width = 81
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          1172.104166666667000000
          235.479166666666700000
          214.312500000000000000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'RINSU_MONY'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = #44404#47548#52404
        Font.Style = []
        Mask = '#,###'
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 12
      end
    end
  end
  object CDSet1: TADOQuery
    Connection = GBDMS.ADOConnection1
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    Parameters = <>
    SQL.Strings = (
      '  SELECT    A.ID'#9#9#9'/*'#44060#51064#48264#54840'*/'#9#9#9#9'ID,'
      '  '#9#9#9'A.RET_DT'#9#9'/*'#53748#51649#51068#51088'*/'#9#9#9#9'RET_DT,'
      '  '#9#9#9'A.ADJMT_DT'#9'/*'#51089#50629#51068#51088'*/'#9#9#9#9'ADJMT_DT,'
      '  '#9#9#9'A.MID_RET_DT'#9'/*'#51473#44036#53748#51649#51068#51088'*/'#9#9#9'MID_RET_DT,'
      '  '#9#9#9'A.JOBTYPE_CD'#9'/*'#51649#51333#53076#46300'*/'#9#9#9#9'JOBTYPE_CD,'
      '  '#9#9#9'A.NM'#9#9#9'/*'#49457#47749'*/'#9#9#9#9#9'NM,'
      '  '#9#9#9'A.SSN'#9#9'/*'#51452#48124#46321#47197#48264#54840'*/'#9#9#9'SSN,'
      '  '#9#9#9'A.JOBTYPE1_CD'#9'/*'#51649#51333#44396#48516'*/'#9#9#9#9'JOBTYPE1_CD,'
      '  '#9#9#9'A.POSRK_CD'#9'/*'#51649#44553#53076#46300'*/'#9#9#9#9'POSRK_CD,'
      '  '#9#9#9'A.COST_UNT_CD'#9'/*'#52293#51076#54924#44228#45800#50948#53076#46300'*/'#9#9'COST_UNT_CD,'
      '  '#9#9#9'A.CU_DUTY_CD'#9'/*'#54788#51116#51649#52293#53076#46300'*/'#9#9#9'CU_DUTY_CD,'
      '  '#9#9#9'A.PYSTEP'#9#9'/*'#54840#48393'*/'#9#9#9#9#9'PYSTEP,'
      '  '#9#9#9'CASE (CASE A.MID_RET_DT WHEN NULL'
      '  '#9#9'            THEN  '#39'Y'#39' ELSE'
      
        '  '#9#9'            (CASE A.MID_RET_DT WHEN A.RET_DT THEN '#39'Y'#39' ELSE '#39 +
        'N'#39' END)'
      '  '#9#9'            END ) WHEN '#39'Y'#39
      '  '#9#9'     THEN  A.IN_HOSPI_DT'
      
        '  '#9#9'     ELSE  CONVERT(CHAR(4),CONVERT(INTEGER,SUBSTRING(A.MID_R' +
        'ET_DT,1,4)) + 1)||'#39'0101'#39
      '  '#9#9#9'END'#9#9'/*'#51077#49324#51068#51088'*/'#9#9#9#9#9'IN_HOSPI_DT,'
      '  '#9#9#9'A.TELEPHONE'#9'/*'#50672#46973#52376#51204#54868#48264#54840'*/'#9#9#9'TELEPHONE,'
      '  '#9#9#9'A.ADDR'#9#9'/*'#51452#49548'*/'#9#9#9#9#9'ADDR,'
      '  '#9#9#9'A.RET_RSN'#9#9'/*'#53748#51649#49324#50976'*/'#9#9#9#9'RET_RSN,'
      '  '#9#9#9'B.RINSU_NO'#9'/*'#45800#52404#53748#51649#48372#54744#48264#54840'*/'#9#9'RINSU_NO,'
      '  '#9#9#9'C.RET_PNO'#9#9'/*'#53748#51649#50672#44552#48264#54840'*/'#9#9#9'RET_PNO,'
      '  '#9#9#9'B.PY_BOOK_1'#9'/*'#44228#51340#48264#54840'*/'#9#9#9#9'PY_BOOK_1,'
      '  '#9#9#9'A.T_WK_DAYS'#9'/*'#52509#44540#47924#51068#49688'*/'#9#9#9#9'T_WK_DAYS,'
      '  '#9#9'     A.RET_ALW'#9#9'/*'#53748#51649#49688#45817'*/'#9#9#9'     RET_ALW,'
      '  '#9#9'     A.RET_INCM_D'#9'/*'#53748#51649#49548#46301#44277#51228'*/'#9#9'     RET_INCM_D,'
      '  '#9#9'     A.RET_INCM_T'#9'/*'#53748#51649#49548#46301#44284#49464#54364#51456'*/'#9'     RET_INCM_T,'
      '  '#9#9'     A.AVR_TAXST'#9'/*'#54217#44512#44284#49464#54364#51456'*/'#9#9'     AVR_TAXST,'
      '  '#9#9'     A.EXP_WORKAT'#9'/*'#50672#54217#44512#49328#52636#49464#50529'*/'#9#9#9'EXP_WORKAT,'
      '  '#9#9'     A.COMPUT_TAX'#9'/*'#49328#52636#49464#50529'*/'#9#9#9#9'COMPUT_TAX,'
      '  '#9#9'     A.TAXD'#9#9'/*'#49464#50529#44277#51228'*/'#9#9#9#9'TAXD,'
      '  '#9#9'     A.GATAX'#9#9'/*'#44049#44540#49464'*/'#9#9#9#9'GATAX,'
      '  '#9#9'     A.RES_TAX'#9#9'/*'#51452#48124#49464'*/'#9#9#9#9'RES_TAX,'
      '  '#9#9#9'A.DB_MON_CNT'#9'/*'#44048#50529#50900#49688'*/'#9#9#9#9'DB_MON_CNT,'
      '  '#9#9#9'A.PA_MON_CNT'#9'/*'#54028#44204#50900#49688'*/'#9#9#9#9'PA_MON_CNT,'
      '  '#9#9#9'A.ACCU_MON'#9'/*'#45572#51201#50900#49688'*/'#9#9#9#9'ACCU_MON,'
      '  '#9#9#9'A.ACCU_YR'#9#9'/*'#45572#51201#45380#49688'*/'#9#9#9#9'ACCU_YR,'
      '  '#9#9'     A.RETMN_APP'#9'/*'#53748#51649#44552#51201#50857#50984'*/'#9#9#9'RETMN_APP,'
      '  '#9#9#9'A.YEAR_YN'#9#9'/*'#51092#50668#44060#50900#51012' 1'#45380#51004#47196'*/'#9#9'YEAR_YN,'
      '  '#9#9#9'A.HRET_YN'#9#9'/*'#47749#50696#53748#51649#50668#48512'*/'#9#9#9'HRET_YN,'
      '  '#9#9'     A.HRET_ALW'#9'/*'#47749#50696#53748#51649#49688#45817'*/'#9#9#9'HRET_ALW,'
      '  '#9#9'     A.RINSU_MONY'#9'/*'#53748#51649#50672#44552#48372#54744#44552'*/'#9#9#9'RINSU_MONY,'
      '  '#9#9'     A.YMVAC'#9#9'/*'#45380#50900#52264'*/'#9#9#9#9'YMVAC,'
      '  '#9#9'     A.AVR_SALARY'#9'/*'#54217#44512#51076#44552'*/'#9#9#9#9'AVR_SALARY,'
      '  '#9#9'     A.RET_MONY'#9'/*'#53748#51649#44552'*/'#9#9#9#9'RET_MONY,'
      '  '#9#9'     A.B_OTH_PY'#9'/*'#49345#50668#44552#48324#46020#51648#44553'*/'#9#9#9'B_OTH_PY,'
      '  '#9#9'     CASE  (CASE A.JOBTYPE1_CD WHEN '#39'3'#39' THEN '#39'Y'#39
      '  '#9#9'                               WHEN '#39'4'#39' THEN '#39'Y'#39
      
        '  '#9#9'            ELSE   (CASE A.GB WHEN '#39'2'#39' THEN '#39'Y'#39' ELSE '#39'N'#39' END' +
        ')'
      '  '#9#9'            END) WHEN '#39'Y'#39' THEN 0 ELSE A.HOLI_PY'
      '  '#9#9#9'END'#9#9'/*'#55092#51068#48324#46020#51648#44553'*/'#9#9#9#9'HOLI_PY,'
      '  '#9#9'     CASE  (CASE A.JOBTYPE1_CD WHEN '#39'3'#39' THEN '#39'Y'#39
      '  '#9#9'                               WHEN '#39'4'#39' THEN '#39'Y'#39
      
        '  '#9#9'            ELSE   (CASE A.GB WHEN '#39'2'#39' THEN '#39'Y'#39' ELSE '#39'N'#39' END' +
        ')'
      '  '#9#9'            END) WHEN '#39'Y'#39' THEN 0 ELSE A.OT_PY'
      '  '#9#9#9'END'#9#9'/*'#49884#44036#50808#48324#46020#51648#44553'*/'#9#9#9#9'OT_PY,'
      '  '#9#9'     CASE  (CASE A.JOBTYPE1_CD WHEN '#39'3'#39' THEN '#39'Y'#39
      '  '#9#9'                               WHEN '#39'4'#39' THEN '#39'Y'#39
      
        '  '#9#9'            ELSE   (CASE A.GB WHEN '#39'2'#39' THEN '#39'Y'#39' ELSE '#39'N'#39' END' +
        ')'
      '  '#9#9'            END) WHEN '#39'Y'#39' THEN 0 ELSE A.NGT_PY'
      '  '#9#9#9'END'#9#9'/*'#50556#44036#48324#46020#51648#44553'*/'#9#9#9#9'NGT_PY,'
      '  '#9#9'     A.NPEN_BON'#9#9'/*'#44397#48124#50672#44552#53748#51649#51204#54872#44552#48376#50896#48512#45812'*/     NPEN_BON,'
      '  '#9#9'     A.NPEN_PA'#9#9'     /*'#44397#48124#50672#44552#53748#51649#51204#54872#44552#54028#44204#48512#45812'*/     NPEN_PA,'
      '  '#9#9'     A.MEAL_SPRT_RET'#9'/*'#44553#49885#48708' '#54872#51077'*/'#9#9#9#9'MEAL_SPRT_RET,'
      '  '#9#9'     A.TRAF_SPRT_RET'#9'/*'#44368#53685#48708' '#54872#51077'*/'#9#9#9#9'TRAF_SPRT_RET,'
      '  '#9#9'     A.NOREST_RET'#9#9'/*'#50900#52264#49688#45817' '#54872#51077'*/'#9#9#9#9'NOREST_RET,'
      '  '#9#9'     A.CAREINS_MN'#9#9'/*'#51032#47308#48372#54744#47308'*/'#9#9#9#9#9'CAREINS_MN,'
      '  '#9#9'     A.PY_RET'#9#9'     /*'#44553#50668' '#54872#51077'*/'#9#9#9#9#9'PY_RET,'
      '  '#9#9'     A.TAX_RET'#9#9'     /*'#49464#50529#44277#51228'('#54872#51077')*/'#9#9#9#9'TAX_RET,'
      '  '#9#9'     A.CREDIT_ATTMONY'#9'/*'#52292#44428#50517#47448#44552'*/'#9#9#9#9#9'CREDIT_ATTMONY,'
      '  '#9#9'     A.EMP_INS'#9#9'     /*'#44256#50857#48372#54744#47308'*/'#9#9#9#9#9'EMP_INS,'
      '  '#9#9'     A.NORMAL_SAL'#9#9'/*'#53685#49345#51076#44552'*/'#9#9#9#9#9'NORMAL_SAL,'
      '  '#9#9'     A.REAL_RET_MN -'
      '  '#9#9'     A.CREDIT_ATTMONY'#9'/*'#53748#51649#44552#49892#51077#44552#50529'*/'#9#9#9#9'REAL_RET_MN,'
      '  '#9#9'     A.RPT_MINUS_MONY'#9'/*'#44048#50529#44552#50529'*/'#9#9#9#9#9'RPT_MINUS_MONY,'
      '  '#9#9'     A.RPT_BORA_RET_MONY'#9'/*'#48372#46972#47588#48512#45812' '#53748#51649#44552'*/'#9#9#9'RPT_BORA_RET_MONY,'
      
        '  '#9#9'     A.RPT_BORA_HRET_ALW'#9'/*'#48372#46972#47588#48512#45812' '#47749#50696#53748#51649#49688#45817'*/'#9#9'RPT_BORA_HRET_ALW' +
        ','
      '  '#9#9'     A.RPT_BORA_RET_ALW'#9'/*'#48372#46972#47588#48512#45812' '#53748#51649#49688#45817'*/'#9#9#9'RPT_BORA_RET_ALW,'
      '  '#9#9'     '#9#9#9'/*'#53748#51649#52649#45817#44552'*/'
      '  '#9#9'     ((A.RET_MONY + A.HRET_ALW + A.RET_ALW) -'
      
        '  '#9#9'      (A.RPT_BORA_RET_MONY + A.RPT_BORA_HRET_ALW + A.RPT_BOR' +
        'A_RET_ALW))'#9'RET_MN_DEV,'
      '  '#9#9'     '#9#9#9'/*'#48372#46972#47588#48512#45812#44552'*/'
      
        '  '#9#9'     (A.RPT_BORA_RET_MONY + A.RPT_BORA_HRET_ALW + A.RPT_BORA' +
        '_RET_ALW)'#9'BORA_RET_MN,'
      '  '#9#9'     '#9#9#9'/*'#52509#53748#51649#44553#50668#50529'*/'
      '  '#9#9'     (A.RET_MONY + A.HRET_ALW + A.RET_ALW)'#9#9#9#9'RET_MN_TOT,'
      '  '#9#9'     '#9#9#9'/*'#44060#51064#52509#51648#44553#50529'*/'
      '  '#9#9'     (A.RET_MONY + A.HRET_ALW + A.RET_ALW +'
      '  '#9#9'     (CASE  (CASE A.JOBTYPE1_CD WHEN '#39'3'#39' THEN '#39'Y'#39
      '  '#9#9'                               WHEN '#39'4'#39' THEN '#39'Y'#39
      
        '  '#9#9'            ELSE   (CASE A.GB WHEN '#39'2'#39' THEN '#39'Y'#39' ELSE '#39'N'#39' END' +
        ')'
      
        '  '#9#9'            END) WHEN '#39'Y'#39' THEN 0 ELSE A.HOLI_PY + A.OT_PY + ' +
        'A.NGT_PY'
      '  '#9#9'      END) +'
      '  '#9#9'      A.YMVAC + A.B_OTH_PY)'#9#9#9#9#9#9#9'RET_MN_TOT2,'
      '  '#9#9'     '#9#9#9'/*'#44277#51228#52509#50529'*/'
      
        '  '#9#9'     (A.GATAX + A.RES_TAX + A.NPEN_BON + A.NPEN_PA + A.CAREI' +
        'NS_MN +'
      
        '  '#9#9'      A.EMP_INS + A.TAX_RET + A.PY_RET + A.NOREST_RET + A.ME' +
        'AL_SPRT_RET +'
      
        '  '#9#9'      A.TRAF_SPRT_RET + A.CREDIT_ATTMONY + A.RINSU_MONY)'#9#9#9'M' +
        'INUS_MN_TOT,'
      '  '#9#9#9'A.EDIT_DT'#9#9'/*'#49688#51221#51068'*/'#9#9#9#9'EDIT_DT,'
      '  '#9#9#9'A.EDIT_ID'#9#9#9#9#9#9#9#9'EDIT_ID'
      '  FROM GBSALBCT B, GBRETNPT C,'
      '  '#9'(/*'#53748#51649#45236#50669'*/'
      '  '#9'SELECT  A.*, B.ADDR'#9'ADDR  FROM'
      '  '#9'   ( /*'#51473#44036#51221#49328' '#45236#50669'*/'
      '  '#9#9'SELECT'
      '  '#9#9#9#39'2'#39#9'GB,'
      '  '#9#9#9#9#9'ID,'
      '  '#9#9#9'MID_RET_DT'#9'RET_DT,'
      '  '#9#9#9#9#9'ADJMT_DT,'
      '  '#9#9#9#9#9'MID_RET_DT,'
      '  '#9#9#9#9#9'JOBTYPE_CD,'
      '  '#9#9#9#9#9'NM,'
      '  '#9#9#9#9#9'SSN,'
      '  '#9#9#9#9#9'JOBTYPE1_CD,'
      '  '#9#9#9#9#9'POSRK_CD,'
      '  '#9#9#9#9#9'COST_UNT_CD,'
      '  '#9#9#9#9#9'CU_DUTY_CD,'
      '  '#9#9#9#9#9'PYSTEP,'
      '  '#9#9#9#9#9'IN_HOSPI_DT,'
      '  '#9#9#9#9#9'TELEPHONE,'
      '  '#9#9#9'ADDR'#9#9'ADDR     ,'
      '  '#9#9#9#9#9'RET_RSN,'
      '  '#9#9#9#9#9'T_WK_DAYS,'
      '  '#9#9#9#9#9'RET_ALW,'
      '  '#9#9#9#9#9'RET_INCM_D,'
      '  '#9#9#9#9#9'RET_INCM_T,'
      '  '#9#9#9#9#9'AVR_TAXST,'
      '  '#9#9#9#9#9'EXP_WORKAT,'
      '  '#9#9#9#9#9'COMPUT_TAX,'
      '  '#9#9#9#9#9'TAXD,'
      '  '#9#9#9#9#9'GATAX,'
      '  '#9#9#9#9#9'RES_TAX,'
      '  '#9#9#9#9#9'DB_MON_CNT,'
      '  '#9#9#9#9#9'PA_MON_CNT,'
      '  '#9#9#9#9#9'ACCU_MON,'
      '  '#9#9#9#9#9'ACCU_YR,'
      '  '#9#9#9#9#9'RETMN_APP,'
      '  '#9#9#9#39#39#9#9'YEAR_YN,'
      '  '#9#9#9#39#39#9#9'HRET_YN,'
      '  '#9#9#9'0'#9#9'HRET_ALW,'
      '  '#9#9#9#9#9'RINSU_MONY,'
      '  '#9#9#9#9#9'YMVAC,'
      '  '#9#9#9#9#9'AVR_SALARY,'
      '  '#9#9#9#9#9'RET_MONY,'
      '  '#9#9#9#9#9'B_OTH_PY,'
      '  '#9#9#9#9#9'HOLI_PY,'
      '  '#9#9#9#9#9'OT_PY,'
      '  '#9#9#9#9#9'NGT_PY,'
      '  '#9#9#9#9#9'NPEN_BON,'
      '  '#9#9#9#9#9'NPEN_PA,'
      '  '#9#9#9#9#9'MEAL_SPRT_RET,'
      '  '#9#9#9#9#9'TRAF_SPRT_RET,'
      '  '#9#9#9#9#9'NOREST_RET,'
      '  '#9#9#9#9#9'CAREINS_MN,'
      '  '#9#9#9#9#9'PY_RET,'
      '  '#9#9#9#9#9'TAX_RET,'
      '  '#9#9#9#9#9'CREDIT_ATTMONY,'
      '  '#9#9#9#9#9'EMP_INS,'
      '  '#9#9#9#9#9'NORMAL_SAL,'
      '  '#9#9#9#9#9'REAL_RET_MN,'
      '  '#9#9#9#9#9'RPT_ACCU_MON,'
      '  '#9#9#9#9#9'RPT_ACCU_YR,'
      '  '#9#9#9#9#9'RPT_MON_MONY,'
      '  '#9#9#9#9#9'RPT_MINUS_MONY,'
      '  '#9#9#9'0'#9#9'RPT_96_TERM,'
      '  '#9#9#9'0'#9#9'RPT_HRET_RMD_MON,'
      '  '#9#9#9#9#9'RPT_RET_ALW_APP,'
      '  '#9#9#9#9#9'RPT_BORA_RET_MONY,'
      '  '#9#9#9#9#9'RPT_BORA_RET_ALW,'
      '  '#9#9#9'0'#9#9'RPT_BORA_HRET_ALW,'
      '  '#9#9#9#9#9'EDIT_DT,'
      '  '#9#9#9#9#9'EDIT_ID'
      '  '#9#9'  FROM  GBRETMIT'
      '  '#9#9' WHERE ADJMT_DT LIKE '#39'20040605%'#39
      '  '#9#9'UNION'
      '  '#9#9'/*'#53748#51649#45236#50669'*/'
      '  '#9#9'SELECT '#39'1'#39#9'     GB,'
      '  '#9#9#9#9#9'     ID,'
      '  '#9#9#9'MID_RET_DT'#9'RET_DT,'
      '  '#9#9#9#9#9'ADJMT_DT,'
      '  '#9#9#9#9#9'MID_RET_DT,'
      '  '#9#9#9#9#9'JOBTYPE_CD,'
      '  '#9#9#9#9#9'NM,'
      '  '#9#9#9#9#9'SSN,'
      '  '#9#9#9#9#9'JOBTYPE1_CD,'
      '  '#9#9#9#9#9'POSRK_CD,'
      '  '#9#9#9#9#9'COST_UNT_CD,'
      '  '#9#9#9#9#9'CU_DUTY_CD,'
      '  '#9#9#9#9#9'PYSTEP,'
      '  '#9#9#9#9#9'IN_HOSPI_DT,'
      '  '#9#9#9#9#9'TELEPHONE,'
      '  '#9#9#9#9#9'ADDR,'
      '  '#9#9#9#9#9'RET_RSN,'
      '  '#9#9#9#9#9'T_WK_DAYS,'
      '  '#9#9#9#9#9'RET_ALW,'
      '  '#9#9#9#9#9'RET_INCM_D,'
      '  '#9#9#9#9#9'RET_INCM_T,'
      '  '#9#9#9#9#9'AVR_TAXST,'
      '  '#9#9#9#9#9'EXP_WORKAT,'
      '  '#9#9#9#9#9'COMPUT_TAX,'
      '  '#9#9#9#9#9'TAXD,'
      '  '#9#9#9#9#9'GATAX,'
      '  '#9#9#9#9#9'RES_TAX,'
      '  '#9#9#9#9#9'DB_MON_CNT,'
      '  '#9#9#9#9#9'PA_MON_CNT,'
      '  '#9#9#9#9#9'ACCU_MON,'
      '  '#9#9#9#9#9'ACCU_YR,'
      '  '#9#9#9#9#9'RETMN_APP,'
      '  '#9#9#9#9#9'YEAR_YN,'
      '  '#9#9#9#9#9'HRET_YN,'
      '  '#9#9#9#9#9'HRET_ALW,'
      '  '#9#9#9#9#9'RINSU_MONY,'
      '  '#9#9#9#9#9'YMVAC,'
      '  '#9#9#9#9#9'AVR_SALARY,'
      '  '#9#9#9#9#9'RET_MONY,'
      '  '#9#9#9#9#9'B_OTH_PY,'
      '  '#9#9#9#9#9'HOLI_PY,'
      '  '#9#9#9#9#9'OT_PY,'
      '  '#9#9#9#9#9'NGT_PY,'
      '  '#9#9#9#9#9'NPEN_BON,'
      '  '#9#9#9#9#9'NPEN_PA,'
      '  '#9#9#9#9#9'MEAL_SPRT_RET,'
      '  '#9#9#9#9#9'TRAF_SPRT_RET,'
      '  '#9#9#9#9#9'NOREST_RET,'
      '  '#9#9#9#9#9'CAREINS_MN,'
      '  '#9#9#9#9#9'PY_RET,'
      '  '#9#9#9#9#9'TAX_RET,'
      '  '#9#9#9#9#9'CREDIT_ATTMONY,'
      '  '#9#9#9#9#9'EMP_INS,'
      '  '#9#9#9#9#9'NORMAL_SAL,'
      '  '#9#9#9#9#9'REAL_RET_MN,'
      '  '#9#9#9#9#9'RPT_ACCU_MON,'
      '  '#9#9#9#9#9'RPT_ACCU_YR,'
      '  '#9#9#9#9#9'RPT_MON_MONY,'
      '  '#9#9#9#9#9'RPT_MINUS_MONY,'
      '  '#9#9#9#9#9'RPT_96_TERM,'
      '  '#9#9#9#9#9'RPT_HRET_RMD_MON,'
      '  '#9#9#9#9#9'RPT_RET_ALW_APP,'
      '  '#9#9#9#9#9'RPT_BORA_RET_MONY,'
      '  '#9#9#9#9#9'RPT_BORA_RET_ALW,'
      '  '#9#9#9#9#9'RPT_BORA_HRET_ALW,'
      '  '#9#9#9#9#9'EDIT_DT,'
      '  '#9#9#9#9#9'EDIT_ID'
      '  '#9#9'  FROM  GBRETIRT'
      '  '#9#9' WHERE ADJMT_DT LIKE '#39'20040605%'#39') A,'
      '  '#9#9'(/*'#50672#47568#51221#49328' '#51452#49548'*/'
      '  '#9#9'SELECT  ID,  RTRIM(RTRIM(ADDR2))||'#39' '#39'||'
      '  '#9#9#9#9'RTRIM(RTRIM(ADDR))'#9#9'ADDR'
      '  '#9#9'  FROM GBYRADJT'
      '  '#9#9'WHERE  ADJMT_DT LIKE '#39'20040605%'#39') B'
      '  '#9' WHERE A.ID = B.ID) A'
      '  WHERE A.ID *= B.ID'
      '    AND A.ID *= C.ID')
    Left = 32
    Top = 32
    object CDSet1ID: TStringField
      FieldName = 'ID'
      Size = 5
    end
    object CDSet1RET_DT: TStringField
      FieldName = 'RET_DT'
      Size = 10
    end
    object CDSet1ADJMT_DT: TStringField
      FieldName = 'ADJMT_DT'
      Size = 10
    end
    object CDSet1MID_RET_DT: TStringField
      FieldName = 'MID_RET_DT'
      Size = 10
    end
    object CDSet1JOBTYPE_CD: TStringField
      FieldName = 'JOBTYPE_CD'
      Size = 4
    end
    object CDSet1NM: TStringField
      FieldName = 'NM'
    end
    object CDSet1SSN: TStringField
      FieldName = 'SSN'
      Size = 13
    end
    object CDSet1JOBTYPE1_CD: TStringField
      FieldName = 'JOBTYPE1_CD'
      Size = 5
    end
    object CDSet1POSRK_CD: TStringField
      FieldName = 'POSRK_CD'
      Size = 4
    end
    object CDSet1COST_UNT_CD: TStringField
      FieldName = 'COST_UNT_CD'
      Size = 5
    end
    object CDSet1CU_DUTY_CD: TStringField
      FieldName = 'CU_DUTY_CD'
      Size = 4
    end
    object CDSet1PYSTEP: TStringField
      FieldName = 'PYSTEP'
      Size = 2
    end
    object CDSet1IN_HOSPI_DT: TStringField
      FieldName = 'IN_HOSPI_DT'
      Size = 8
    end
    object CDSet1TELEPHONE: TStringField
      FieldName = 'TELEPHONE'
    end
    object CDSet1ADDR: TStringField
      FieldName = 'ADDR'
      Size = 50
    end
    object CDSet1RET_RSN: TStringField
      FieldName = 'RET_RSN'
      Size = 100
    end
    object CDSet1RINSU_NO: TStringField
      FieldName = 'RINSU_NO'
      Size = 5
    end
    object CDSet1RET_PNO: TStringField
      FieldName = 'RET_PNO'
      Size = 10
    end
    object CDSet1PY_BOOK_1: TStringField
      FieldName = 'PY_BOOK_1'
    end
    object CDSet1T_WK_DAYS: TIntegerField
      FieldName = 'T_WK_DAYS'
    end
    object CDSet1RET_ALW: TBCDField
      FieldName = 'RET_ALW'
      Precision = 16
      Size = 2
    end
    object CDSet1RET_INCM_D: TBCDField
      FieldName = 'RET_INCM_D'
      Precision = 16
      Size = 2
    end
    object CDSet1RET_INCM_T: TBCDField
      FieldName = 'RET_INCM_T'
      Precision = 16
      Size = 2
    end
    object CDSet1AVR_TAXST: TBCDField
      FieldName = 'AVR_TAXST'
      Precision = 16
      Size = 2
    end
    object CDSet1EXP_WORKAT: TBCDField
      FieldName = 'EXP_WORKAT'
      Precision = 16
      Size = 2
    end
    object CDSet1COMPUT_TAX: TBCDField
      FieldName = 'COMPUT_TAX'
      Precision = 16
      Size = 2
    end
    object CDSet1TAXD: TBCDField
      FieldName = 'TAXD'
      Precision = 16
      Size = 2
    end
    object CDSet1GATAX: TBCDField
      FieldName = 'GATAX'
      Precision = 16
      Size = 2
    end
    object CDSet1RES_TAX: TBCDField
      FieldName = 'RES_TAX'
      Precision = 16
      Size = 2
    end
    object CDSet1DB_MON_CNT: TBCDField
      FieldName = 'DB_MON_CNT'
      Precision = 12
      Size = 0
    end
    object CDSet1PA_MON_CNT: TIntegerField
      FieldName = 'PA_MON_CNT'
    end
    object CDSet1ACCU_MON: TIntegerField
      FieldName = 'ACCU_MON'
    end
    object CDSet1ACCU_YR: TIntegerField
      FieldName = 'ACCU_YR'
    end
    object CDSet1RETMN_APP: TBCDField
      FieldName = 'RETMN_APP'
      Precision = 16
      Size = 2
    end
    object CDSet1YEAR_YN: TStringField
      FieldName = 'YEAR_YN'
      Size = 1
    end
    object CDSet1HRET_YN: TStringField
      FieldName = 'HRET_YN'
      Size = 1
    end
    object CDSet1HRET_ALW: TBCDField
      FieldName = 'HRET_ALW'
      Precision = 16
      Size = 2
    end
    object CDSet1RINSU_MONY: TBCDField
      FieldName = 'RINSU_MONY'
      Precision = 16
      Size = 2
    end
    object CDSet1YMVAC: TBCDField
      FieldName = 'YMVAC'
      Precision = 16
      Size = 2
    end
    object CDSet1AVR_SALARY: TBCDField
      FieldName = 'AVR_SALARY'
      Precision = 16
      Size = 2
    end
    object CDSet1RET_MONY: TBCDField
      FieldName = 'RET_MONY'
      Precision = 16
      Size = 2
    end
    object CDSet1B_OTH_PY: TBCDField
      FieldName = 'B_OTH_PY'
      Precision = 16
      Size = 2
    end
    object CDSet1HOLI_PY: TBCDField
      FieldName = 'HOLI_PY'
      Precision = 16
      Size = 2
    end
    object CDSet1OT_PY: TBCDField
      FieldName = 'OT_PY'
      Precision = 16
      Size = 2
    end
    object CDSet1NGT_PY: TBCDField
      FieldName = 'NGT_PY'
      Precision = 16
      Size = 2
    end
    object CDSet1NPEN_BON: TBCDField
      FieldName = 'NPEN_BON'
      Precision = 16
      Size = 2
    end
    object CDSet1NPEN_PA: TBCDField
      FieldName = 'NPEN_PA'
      Precision = 16
      Size = 2
    end
    object CDSet1MEAL_SPRT_RET: TBCDField
      FieldName = 'MEAL_SPRT_RET'
      Precision = 16
      Size = 2
    end
    object CDSet1TRAF_SPRT_RET: TBCDField
      FieldName = 'TRAF_SPRT_RET'
      Precision = 16
      Size = 2
    end
    object CDSet1NOREST_RET: TBCDField
      FieldName = 'NOREST_RET'
      Precision = 16
      Size = 2
    end
    object CDSet1CAREINS_MN: TBCDField
      FieldName = 'CAREINS_MN'
      Precision = 16
      Size = 2
    end
    object CDSet1PY_RET: TBCDField
      FieldName = 'PY_RET'
      Precision = 16
      Size = 2
    end
    object CDSet1TAX_RET: TBCDField
      FieldName = 'TAX_RET'
      Precision = 16
      Size = 2
    end
    object CDSet1CREDIT_ATTMONY: TBCDField
      FieldName = 'CREDIT_ATTMONY'
      Precision = 16
      Size = 2
    end
    object CDSet1EMP_INS: TBCDField
      FieldName = 'EMP_INS'
      Precision = 16
      Size = 2
    end
    object CDSet1NORMAL_SAL: TBCDField
      FieldName = 'NORMAL_SAL'
      Precision = 16
      Size = 2
    end
    object CDSet1REAL_RET_MN: TBCDField
      FieldName = 'REAL_RET_MN'
      Precision = 17
      Size = 2
    end
    object CDSet1RPT_MINUS_MONY: TBCDField
      FieldName = 'RPT_MINUS_MONY'
      Precision = 16
      Size = 2
    end
    object CDSet1RPT_BORA_RET_MONY: TBCDField
      FieldName = 'RPT_BORA_RET_MONY'
      Precision = 16
      Size = 2
    end
    object CDSet1RPT_BORA_HRET_ALW: TBCDField
      FieldName = 'RPT_BORA_HRET_ALW'
      Precision = 16
      Size = 2
    end
    object CDSet1RPT_BORA_RET_ALW: TBCDField
      FieldName = 'RPT_BORA_RET_ALW'
      Precision = 16
      Size = 2
    end
    object CDSet1RET_MN_DEV: TBCDField
      FieldName = 'RET_MN_DEV'
      Precision = 17
      Size = 2
    end
    object CDSet1BORA_RET_MN: TBCDField
      FieldName = 'BORA_RET_MN'
      Precision = 17
      Size = 2
    end
    object CDSet1RET_MN_TOT: TBCDField
      FieldName = 'RET_MN_TOT'
      Precision = 17
      Size = 2
    end
    object CDSet1RET_MN_TOT2: TBCDField
      FieldName = 'RET_MN_TOT2'
      Precision = 18
      Size = 2
    end
    object CDSet1MINUS_MN_TOT: TBCDField
      FieldName = 'MINUS_MN_TOT'
      Precision = 18
      Size = 2
    end
    object CDSet1EDIT_DT: TStringField
      FieldName = 'EDIT_DT'
      Size = 10
    end
    object CDSet1EDIT_ID: TStringField
      FieldName = 'EDIT_ID'
      Size = 5
    end
  end
end
