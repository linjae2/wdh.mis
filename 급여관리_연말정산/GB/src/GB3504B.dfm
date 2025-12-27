object GB3504R: TGB3504R
  Left = 246
  Top = 133
  Width = 917
  Height = 428
  Caption = 'GB3504R-'#44553#50668' '#54637#47785#48324' '#44552#50529' '#48143' '#51064#50896#49688#53685#44228' ('#49884#44036#51228')'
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
    Top = 0
    Width = 898
    Height = 635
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
    Page.Orientation = poLandscape
    Page.PaperSize = A4
    Page.Values = (
      0.000000000000000000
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
    Zoom = 80
    PrevFormStyle = fsNormal
    PreviewInitialState = wsNormal
    object PageHeaderBand1: TQRBand
      Left = 30
      Top = 30
      Width = 838
      Height = 131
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
        433.255208333333400000
        2771.510416666667000000)
      BandType = rbTitle
      object QRLabel14: TQRLabel
        Left = 5
        Top = 5
        Width = 46
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          16.536458333333340000
          16.536458333333340000
          152.135416666666700000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = 'GB3504B'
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
      object qrlb_Date: TQRLabel
        Left = 704
        Top = 61
        Width = 39
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          2328.333333333333000000
          201.744791666666700000
          128.984375000000000000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = 'DATE :'
        Color = clWhite
        Font.Charset = HANGEUL_CHARSET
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
        Left = 742
        Top = 61
        Width = 78
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          2454.010416666667000000
          201.744791666666700000
          257.968750000000000000)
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
      object QRShape2: TQRShape
        Left = 200
        Top = 15
        Width = 468
        Height = 30
        Frame.Color = clBlack
        Frame.DrawTop = True
        Frame.DrawBottom = True
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Frame.Style = psDash
        Size.Values = (
          99.218750000000000000
          661.458333333333400000
          49.609375000000000000
          1547.812500000000000000)
        Pen.Width = 5
        Shape = qrsTopAndBottom
        VertAdjust = 0
      end
      object QRLabel1: TQRLabel
        Left = 309
        Top = 22
        Width = 357
        Height = 16
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          52.916666666666660000
          1021.953125000000000000
          72.760416666666670000
          1180.703125000000000000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #44553#50668' '#54637#47785#48324' '#44552#50529' '#48143' '#51064#50896#49688' '#53685#44228' ('#45800#49884#44036#51228')'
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
      object qrlb_Y_M: TQRLabel
        Left = 203
        Top = 22
        Width = 71
        Height = 16
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          52.916666666666660000
          671.380208333333500000
          72.760416666666670000
          234.817708333333400000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = True
        Caption = 'qrlb_Y_M'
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
      object QRShape1: TQRShape
        Left = 1
        Top = 75
        Width = 836
        Height = 3
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          9.921875000000000000
          3.307291666666667000
          248.046875000000000000
          2764.895833333333000000)
        Pen.Width = 3
        Shape = qrsHorLine
        VertAdjust = 0
      end
      object QRShape3: TQRShape
        Left = 0
        Top = 124
        Width = 837
        Height = 4
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          13.229166666666670000
          0.000000000000000000
          410.104166666666700000
          2768.203125000000000000)
        Pen.Width = 3
        Shape = qrsHorLine
        VertAdjust = 0
      end
      object QRLabel22: TQRLabel
        Left = 152
        Top = 79
        Width = 130
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          502.708333333333400000
          261.276041666666700000
          429.947916666666700000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #45800' '#49884' '#44036' '#51228'('#53945#49688#51204#47928'1)'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 9
      end
      object QRLabel23: TQRLabel
        Left = 152
        Top = 95
        Width = 130
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          502.708333333333400000
          314.192708333333400000
          429.947916666666700000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #45800' '#49884' '#44036' '#51228'('#50868#50689#44592#45733'1)'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 9
      end
      object QRLabel2: TQRLabel
        Left = 707
        Top = 79
        Width = 118
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          2338.255208333333000000
          261.276041666666700000
          390.260416666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #54637'  '#47785'  '#48324'   '#49548'  '#44228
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
      object QRLabel5: TQRLabel
        Left = 152
        Top = 112
        Width = 130
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          502.708333333333400000
          370.416666666666700000
          429.947916666666700000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #45800' '#49884' '#44036' '#51228'('#49324#47924#44592#49696'1)'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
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
        Left = 7
        Top = 79
        Width = 138
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          23.151041666666670000
          261.276041666666700000
          456.406250000000100000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #44553'    '#50668'    '#54637'    '#47785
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
      object QRLabel3: TQRLabel
        Left = 285
        Top = 79
        Width = 130
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          942.578125000000000000
          261.276041666666700000
          429.947916666666700000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #45800' '#49884' '#44036' '#51228'('#53945#49688#51204#47928'2)'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 9
      end
      object QRLabel4: TQRLabel
        Left = 285
        Top = 95
        Width = 130
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          942.578125000000000000
          314.192708333333400000
          429.947916666666700000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #45800' '#49884' '#44036' '#51228'('#50868#50689#44592#45733'2)'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 9
      end
      object QRLabel6: TQRLabel
        Left = 285
        Top = 112
        Width = 130
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          942.578125000000000000
          370.416666666666700000
          429.947916666666700000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #45800' '#49884' '#44036' '#51228'('#49324#47924#44592#49696'2)'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 9
      end
      object QRLabel7: TQRLabel
        Left = 420
        Top = 79
        Width = 130
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          1389.062500000000000000
          261.276041666666700000
          429.947916666666700000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #45800' '#49884' '#44036' '#51228'('#53945#49688#51204#47928'3)'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 9
      end
      object QRLabel8: TQRLabel
        Left = 420
        Top = 95
        Width = 130
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          1389.062500000000000000
          314.192708333333400000
          429.947916666666700000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #45800' '#49884' '#44036' '#51228'('#50868#50689#44592#45733'3)'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 9
      end
      object QRLabel9: TQRLabel
        Left = 420
        Top = 112
        Width = 130
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          1389.062500000000000000
          370.416666666666700000
          429.947916666666700000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #45800' '#49884' '#44036' '#51228'('#49324#47924#44592#49696'3)'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 9
      end
      object QRLabel10: TQRLabel
        Left = 553
        Top = 79
        Width = 130
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          1828.932291666667000000
          261.276041666666700000
          429.947916666666700000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #45800' '#49884' '#44036' '#51228'('#53945#49688#51204#47928'4)'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 9
      end
      object QRLabel11: TQRLabel
        Left = 553
        Top = 95
        Width = 130
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          1828.932291666667000000
          314.192708333333400000
          429.947916666666700000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #45800' '#49884' '#44036' '#51228'('#50868#50689#44592#45733'4)'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 9
      end
      object QRLabel12: TQRLabel
        Left = 553
        Top = 112
        Width = 130
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          1828.932291666667000000
          370.416666666666700000
          429.947916666666700000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #45800' '#49884' '#44036' '#51228'('#49324#47924#44592#49696'4)'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 9
      end
    end
    object DetailBand1: TQRBand
      Left = 30
      Top = 225
      Width = 838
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
        2771.510416666667000000)
      BandType = rbDetail
    end
    object PageFooterBand1: TQRBand
      Left = 30
      Top = 205
      Width = 838
      Height = 20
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
        66.040000000000010000
        2771.510416666667000000)
      BandType = rbPageFooter
      object QRLabel18: TQRLabel
        Left = 5
        Top = 5
        Width = 109
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          42.994791666666670000
          16.536458333333340000
          16.536458333333340000
          360.494791666666700000)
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
    end
    object QRBand1: TQRBand
      Left = 30
      Top = 161
      Width = 838
      Height = 44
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
        145.520833333333300000
        2771.510416666667000000)
      BandType = rbDetail
      object QRShape5: TQRShape
        Left = 0
        Top = 40
        Width = 837
        Height = 1
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Frame.Style = psDot
        Size.Values = (
          3.307291666666667000
          0.000000000000000000
          132.291666666666700000
          2768.203125000000000000)
        Pen.Width = 3
        Shape = qrsHorLine
        VertAdjust = 0
      end
      object QRDBText2: TQRDBText
        Left = 154
        Top = 3
        Width = 103
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          509.322916666666700000
          9.921875000000000000
          340.651041666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'PAY_SUM71'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        Mask = '##,##0'
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRDBText3: TQRDBText
        Left = 154
        Top = 15
        Width = 103
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          509.322916666666700000
          49.609375000000000000
          340.651041666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'PAY_SUM81'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        Mask = '##,##0'
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRDBText5: TQRDBText
        Left = 154
        Top = 27
        Width = 103
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          509.322916666666700000
          89.296875000000000000
          340.651041666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'PAY_SUM61'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        Mask = '##,##0'
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRDBText6: TQRDBText
        Left = 259
        Top = 3
        Width = 21
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          856.588541666666700000
          9.921875000000000000
          69.453125000000000000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'C_CNT_SUM71'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        Mask = '##,##0'
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRDBText7: TQRDBText
        Left = 259
        Top = 15
        Width = 21
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          856.588541666666700000
          49.609375000000000000
          69.453125000000000000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'C_CNT_SUM81'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        Mask = '##,##0'
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRDBText8: TQRDBText
        Left = 259
        Top = 27
        Width = 21
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          856.588541666666700000
          89.296875000000000000
          69.453125000000000000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'C_CNT_SUM61'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        Mask = '##,##0'
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRDBText1: TQRDBText
        Left = 288
        Top = 3
        Width = 103
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          952.500000000000000000
          9.921875000000000000
          340.651041666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'PAY_SUM72'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        Mask = '##,##0'
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRDBText4: TQRDBText
        Left = 288
        Top = 15
        Width = 103
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          952.500000000000000000
          49.609375000000000000
          340.651041666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'PAY_SUM82'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        Mask = '##,##0'
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRDBText9: TQRDBText
        Left = 288
        Top = 27
        Width = 103
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          952.500000000000000000
          89.296875000000000000
          340.651041666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'PAY_SUM62'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        Mask = '##,##0'
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRDBText10: TQRDBText
        Left = 393
        Top = 3
        Width = 21
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          1299.765625000000000000
          9.921875000000000000
          69.453125000000000000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'C_CNT_SUM72'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        Mask = '##,##0'
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRDBText11: TQRDBText
        Left = 393
        Top = 15
        Width = 21
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          1299.765625000000000000
          49.609375000000000000
          69.453125000000000000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'C_CNT_SUM82'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        Mask = '##,##0'
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRDBText12: TQRDBText
        Left = 393
        Top = 27
        Width = 21
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          1299.765625000000000000
          89.296875000000000000
          69.453125000000000000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'C_CNT_SUM62'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        Mask = '##,##0'
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRDBText13: TQRDBText
        Left = 420
        Top = 3
        Width = 103
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          1389.062500000000000000
          9.921875000000000000
          340.651041666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'PAY_SUM73'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        Mask = '##,##0'
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRDBText14: TQRDBText
        Left = 420
        Top = 15
        Width = 103
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          1389.062500000000000000
          49.609375000000000000
          340.651041666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'PAY_SUM83'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        Mask = '##,##0'
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRDBText15: TQRDBText
        Left = 420
        Top = 27
        Width = 103
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          1389.062500000000000000
          89.296875000000000000
          340.651041666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'PAY_SUM63'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        Mask = '##,##0'
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRDBText16: TQRDBText
        Left = 525
        Top = 3
        Width = 21
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          1736.328125000000000000
          9.921875000000000000
          69.453125000000000000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'C_CNT_SUM73'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        Mask = '##,##0'
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRDBText17: TQRDBText
        Left = 525
        Top = 15
        Width = 21
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          1736.328125000000000000
          49.609375000000000000
          69.453125000000000000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'C_CNT_SUM83'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        Mask = '##,##0'
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRDBText18: TQRDBText
        Left = 525
        Top = 27
        Width = 21
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          1736.328125000000000000
          89.296875000000000000
          69.453125000000000000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'C_CNT_SUM63'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        Mask = '##,##0'
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRDBText19: TQRDBText
        Left = 554
        Top = 3
        Width = 103
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          1832.239583333333000000
          9.921875000000000000
          340.651041666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'PAY_SUM74'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        Mask = '##,##0'
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRDBText20: TQRDBText
        Left = 554
        Top = 15
        Width = 103
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          1832.239583333333000000
          49.609375000000000000
          340.651041666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'PAY_SUM84'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        Mask = '##,##0'
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRDBText21: TQRDBText
        Left = 554
        Top = 27
        Width = 103
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          1832.239583333333000000
          89.296875000000000000
          340.651041666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'PAY_SUM64'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        Mask = '##,##0'
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRDBText22: TQRDBText
        Left = 659
        Top = 3
        Width = 21
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          2179.505208333333000000
          9.921875000000000000
          69.453125000000000000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'C_CNT_SUM74'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        Mask = '##,##0'
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRDBText23: TQRDBText
        Left = 659
        Top = 15
        Width = 21
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          2179.505208333333000000
          49.609375000000000000
          69.453125000000000000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'C_CNT_SUM84'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        Mask = '##,##0'
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRDBText24: TQRDBText
        Left = 659
        Top = 27
        Width = 21
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          2179.505208333333000000
          89.296875000000000000
          69.453125000000000000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'C_CNT_SUM64'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        Mask = '##,##0'
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRDBText25: TQRDBText
        Left = 3
        Top = 3
        Width = 140
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          9.921875000000000000
          9.921875000000000000
          463.020833333333400000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'PAY_GBN'
        Font.Charset = DEFAULT_CHARSET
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
  end
  object DS1: TDataSource
    DataSet = CDSet1
    Left = 184
    Top = 6
  end
  object CDSet1: TADOQuery
    Active = True
    Connection = GBDMS.ADOConnection1
    CursorType = ctStatic
    ParamCheck = False
    Parameters = <>
    SQL.Strings = (
      '  SELECT '#39#48324#51221#49688#45817#39'  PAY_GBN ,'
      
        ' SUM(CASE POSRK_CD WHEN '#39'61'#39' THEN SPEC_ALW ELSE 0 END) PAY_SUM61' +
        ','
      
        ' SUM(CASE POSRK_CD WHEN '#39'61'#39' THEN (CASE SPEC_ALW WHEN 0 THEN 0 E' +
        'LSE 1 END) ELSE 0 END) C_CNT_SUM61,'
      
        ' SUM(CASE POSRK_CD WHEN '#39'62'#39' THEN SPEC_ALW ELSE 0 END) PAY_SUM62' +
        ','
      
        ' SUM(CASE POSRK_CD WHEN '#39'62'#39' THEN (CASE SPEC_ALW WHEN 0 THEN 0 E' +
        'LSE 1 END) ELSE 0 END) C_CNT_SUM62,'
      
        ' SUM(CASE POSRK_CD WHEN '#39'63'#39' THEN SPEC_ALW ELSE 0 END) PAY_SUM63' +
        ','
      
        ' SUM(CASE POSRK_CD WHEN '#39'63'#39' THEN (CASE SPEC_ALW WHEN 0 THEN 0 E' +
        'LSE 1 END) ELSE 0 END) C_CNT_SUM63,'
      
        ' SUM(CASE POSRK_CD WHEN '#39'64'#39' THEN SPEC_ALW ELSE 0 END) PAY_SUM64' +
        ','
      
        ' SUM(CASE POSRK_CD WHEN '#39'64'#39' THEN (CASE SPEC_ALW WHEN 0 THEN 0 E' +
        'LSE 1 END) ELSE 0 END) C_CNT_SUM64,'
      
        ' SUM(CASE POSRK_CD WHEN '#39'71'#39' THEN SPEC_ALW ELSE 0 END) PAY_SUM71' +
        ','
      
        ' SUM(CASE POSRK_CD WHEN '#39'71'#39' THEN (CASE SPEC_ALW WHEN 0 THEN 0 E' +
        'LSE 1 END) ELSE 0 END) C_CNT_SUM71,'
      
        ' SUM(CASE POSRK_CD WHEN '#39'72'#39' THEN SPEC_ALW ELSE 0 END) PAY_SUM72' +
        ','
      
        ' SUM(CASE POSRK_CD WHEN '#39'72'#39' THEN (CASE SPEC_ALW WHEN 0 THEN 0 E' +
        'LSE 1 END) ELSE 0 END) C_CNT_SUM72,'
      
        ' SUM(CASE POSRK_CD WHEN '#39'73'#39' THEN SPEC_ALW ELSE 0 END) PAY_SUM73' +
        ','
      
        ' SUM(CASE POSRK_CD WHEN '#39'73'#39' THEN (CASE SPEC_ALW WHEN 0 THEN 0 E' +
        'LSE 1 END) ELSE 0 END) C_CNT_SUM73,'
      
        ' SUM(CASE POSRK_CD WHEN '#39'74'#39' THEN SPEC_ALW ELSE 0 END) PAY_SUM74' +
        ','
      
        ' SUM(CASE POSRK_CD WHEN '#39'74'#39' THEN (CASE SPEC_ALW WHEN 0 THEN 0 E' +
        'LSE 1 END) ELSE 0 END) C_CNT_SUM74,'
      
        ' SUM(CASE POSRK_CD WHEN '#39'81'#39' THEN SPEC_ALW ELSE 0 END) PAY_SUM81' +
        ','
      
        ' SUM(CASE POSRK_CD WHEN '#39'81'#39' THEN (CASE SPEC_ALW WHEN 0 THEN 0 E' +
        'LSE 1 END) ELSE 0 END) C_CNT_SUM81,'
      
        ' SUM(CASE POSRK_CD WHEN '#39'82'#39' THEN SPEC_ALW ELSE 0 END) PAY_SUM82' +
        ','
      
        ' SUM(CASE POSRK_CD WHEN '#39'82'#39' THEN (CASE SPEC_ALW WHEN 0 THEN 0 E' +
        'LSE 1 END) ELSE 0 END) C_CNT_SUM82,'
      
        ' SUM(CASE POSRK_CD WHEN '#39'83'#39' THEN SPEC_ALW ELSE 0 END) PAY_SUM83' +
        ','
      
        ' SUM(CASE POSRK_CD WHEN '#39'83'#39' THEN (CASE SPEC_ALW WHEN 0 THEN 0 E' +
        'LSE 1 END) ELSE 0 END) C_CNT_SUM83,'
      
        ' SUM(CASE POSRK_CD WHEN '#39'84'#39' THEN SPEC_ALW ELSE 0 END) PAY_SUM84' +
        ','
      
        ' SUM(CASE POSRK_CD WHEN '#39'84'#39' THEN (CASE SPEC_ALW WHEN 0 THEN 0 E' +
        'LSE 1 END) ELSE 0 END) C_CNT_SUM84'
      '     FROM  GBMOSALT'
      '     WHERE  PY_DT       LIKE '#39'20041105%'#39'       /* '#51648#44553#51068#51088'*/'
      '       AND  PY_CD       = ISNULL('#39'1'#39',PY_CD)  /* '#51648#44553#53076#46300'(1:'#51068#48152') */'
      
        '       AND  HOSPI_CLS   = ISNULL('#39'1'#39',HOSPI_CLS)   /* '#48337#50896#44396#48516'(1:'#48376#50896') ' +
        '*/'
      
        '       AND  JOBTYPE1_CD = '#39'4'#39'                                   ' +
        '  /* '#51649#51333'(1:'#51068#48152',2:'#51204#44277#51032',3:'#44368#49688#51649',4:'#45800#49884#44036#44540#47924#51088') */'
      '  UNION ALL'
      '  SELECT '#39#55092#51068#44540#47924#49688#45817#39'  PAY_GBN ,'
      
        ' SUM(CASE POSRK_CD WHEN '#39'61'#39' THEN HOLI_ALW ELSE 0 END) PAY_SUM61' +
        ','
      
        ' SUM(CASE POSRK_CD WHEN '#39'61'#39' THEN (CASE HOLI_ALW WHEN 0 THEN 0 E' +
        'LSE 1 END) ELSE 0 END) C_CNT_SUM61,'
      
        ' SUM(CASE POSRK_CD WHEN '#39'62'#39' THEN HOLI_ALW ELSE 0 END) PAY_SUM62' +
        ','
      
        ' SUM(CASE POSRK_CD WHEN '#39'62'#39' THEN (CASE HOLI_ALW WHEN 0 THEN 0 E' +
        'LSE 1 END) ELSE 0 END) C_CNT_SUM62,'
      
        ' SUM(CASE POSRK_CD WHEN '#39'63'#39' THEN HOLI_ALW ELSE 0 END) PAY_SUM63' +
        ','
      
        ' SUM(CASE POSRK_CD WHEN '#39'63'#39' THEN (CASE HOLI_ALW WHEN 0 THEN 0 E' +
        'LSE 1 END) ELSE 0 END) C_CNT_SUM63,'
      
        ' SUM(CASE POSRK_CD WHEN '#39'64'#39' THEN HOLI_ALW ELSE 0 END) PAY_SUM64' +
        ','
      
        ' SUM(CASE POSRK_CD WHEN '#39'64'#39' THEN (CASE HOLI_ALW WHEN 0 THEN 0 E' +
        'LSE 1 END) ELSE 0 END) C_CNT_SUM64,'
      
        ' SUM(CASE POSRK_CD WHEN '#39'71'#39' THEN HOLI_ALW ELSE 0 END) PAY_SUM71' +
        ','
      
        ' SUM(CASE POSRK_CD WHEN '#39'71'#39' THEN (CASE HOLI_ALW WHEN 0 THEN 0 E' +
        'LSE 1 END) ELSE 0 END) C_CNT_SUM71,'
      
        ' SUM(CASE POSRK_CD WHEN '#39'72'#39' THEN HOLI_ALW ELSE 0 END) PAY_SUM72' +
        ','
      
        ' SUM(CASE POSRK_CD WHEN '#39'72'#39' THEN (CASE HOLI_ALW WHEN 0 THEN 0 E' +
        'LSE 1 END) ELSE 0 END) C_CNT_SUM72,'
      
        ' SUM(CASE POSRK_CD WHEN '#39'73'#39' THEN HOLI_ALW ELSE 0 END) PAY_SUM73' +
        ','
      
        ' SUM(CASE POSRK_CD WHEN '#39'73'#39' THEN (CASE HOLI_ALW WHEN 0 THEN 0 E' +
        'LSE 1 END) ELSE 0 END) C_CNT_SUM73,'
      
        ' SUM(CASE POSRK_CD WHEN '#39'74'#39' THEN HOLI_ALW ELSE 0 END) PAY_SUM74' +
        ','
      
        ' SUM(CASE POSRK_CD WHEN '#39'74'#39' THEN (CASE HOLI_ALW WHEN 0 THEN 0 E' +
        'LSE 1 END) ELSE 0 END) C_CNT_SUM74,'
      
        ' SUM(CASE POSRK_CD WHEN '#39'81'#39' THEN HOLI_ALW ELSE 0 END) PAY_SUM81' +
        ','
      
        ' SUM(CASE POSRK_CD WHEN '#39'81'#39' THEN (CASE HOLI_ALW WHEN 0 THEN 0 E' +
        'LSE 1 END) ELSE 0 END) C_CNT_SUM81,'
      
        ' SUM(CASE POSRK_CD WHEN '#39'82'#39' THEN HOLI_ALW ELSE 0 END) PAY_SUM82' +
        ','
      
        ' SUM(CASE POSRK_CD WHEN '#39'82'#39' THEN (CASE HOLI_ALW WHEN 0 THEN 0 E' +
        'LSE 1 END) ELSE 0 END) C_CNT_SUM82,'
      
        ' SUM(CASE POSRK_CD WHEN '#39'83'#39' THEN HOLI_ALW ELSE 0 END) PAY_SUM83' +
        ','
      
        ' SUM(CASE POSRK_CD WHEN '#39'83'#39' THEN (CASE HOLI_ALW WHEN 0 THEN 0 E' +
        'LSE 1 END) ELSE 0 END) C_CNT_SUM83,'
      
        ' SUM(CASE POSRK_CD WHEN '#39'84'#39' THEN HOLI_ALW ELSE 0 END) PAY_SUM84' +
        ','
      
        ' SUM(CASE POSRK_CD WHEN '#39'84'#39' THEN (CASE HOLI_ALW WHEN 0 THEN 0 E' +
        'LSE 1 END) ELSE 0 END) C_CNT_SUM84'
      '     FROM  GBMOSALT'
      '     WHERE  PY_DT       LIKE '#39'20041105%'#39'       /* '#51648#44553#51068#51088'*/'
      '       AND  PY_CD       = ISNULL('#39'1'#39',PY_CD)  /* '#51648#44553#53076#46300'(1:'#51068#48152') */'
      
        '       AND  HOSPI_CLS   = ISNULL('#39'1'#39',HOSPI_CLS)   /* '#48337#50896#44396#48516'(1:'#48376#50896') ' +
        '*/'
      
        '       AND  JOBTYPE1_CD = '#39'4'#39'                                   ' +
        '  /* '#51649#51333'(1:'#51068#48152',2:'#51204#44277#51032',3:'#44368#49688#51649',4:'#45800#49884#44036#44540#47924#51088') */'
      '  UNION ALL'
      '  SELECT '#39#49884#44036#51228#49884#44036#44553#39'  PAY_GBN ,'
      
        ' SUM(CASE POSRK_CD WHEN '#39'61'#39' THEN PTM_PTMPY ELSE 0 END) PAY_SUM6' +
        '1,'
      
        ' SUM(CASE POSRK_CD WHEN '#39'61'#39' THEN (CASE PTM_PTMPY WHEN 0 THEN 0 ' +
        'ELSE 1 END) ELSE 0 END) C_CNT_SUM61,'
      
        ' SUM(CASE POSRK_CD WHEN '#39'62'#39' THEN PTM_PTMPY ELSE 0 END) PAY_SUM6' +
        '2,'
      
        ' SUM(CASE POSRK_CD WHEN '#39'62'#39' THEN (CASE PTM_PTMPY WHEN 0 THEN 0 ' +
        'ELSE 1 END) ELSE 0 END) C_CNT_SUM62,'
      
        ' SUM(CASE POSRK_CD WHEN '#39'63'#39' THEN PTM_PTMPY ELSE 0 END) PAY_SUM6' +
        '3,'
      
        ' SUM(CASE POSRK_CD WHEN '#39'63'#39' THEN (CASE PTM_PTMPY WHEN 0 THEN 0 ' +
        'ELSE 1 END) ELSE 0 END) C_CNT_SUM63,'
      
        ' SUM(CASE POSRK_CD WHEN '#39'64'#39' THEN PTM_PTMPY ELSE 0 END) PAY_SUM6' +
        '4,'
      
        ' SUM(CASE POSRK_CD WHEN '#39'64'#39' THEN (CASE PTM_PTMPY WHEN 0 THEN 0 ' +
        'ELSE 1 END) ELSE 0 END) C_CNT_SUM64,'
      
        ' SUM(CASE POSRK_CD WHEN '#39'71'#39' THEN PTM_PTMPY ELSE 0 END) PAY_SUM7' +
        '1,'
      
        ' SUM(CASE POSRK_CD WHEN '#39'71'#39' THEN (CASE PTM_PTMPY WHEN 0 THEN 0 ' +
        'ELSE 1 END) ELSE 0 END) C_CNT_SUM71,'
      
        ' SUM(CASE POSRK_CD WHEN '#39'72'#39' THEN PTM_PTMPY ELSE 0 END) PAY_SUM7' +
        '2,'
      
        ' SUM(CASE POSRK_CD WHEN '#39'72'#39' THEN (CASE PTM_PTMPY WHEN 0 THEN 0 ' +
        'ELSE 1 END) ELSE 0 END) C_CNT_SUM72,'
      
        ' SUM(CASE POSRK_CD WHEN '#39'73'#39' THEN PTM_PTMPY ELSE 0 END) PAY_SUM7' +
        '3,'
      
        ' SUM(CASE POSRK_CD WHEN '#39'73'#39' THEN (CASE PTM_PTMPY WHEN 0 THEN 0 ' +
        'ELSE 1 END) ELSE 0 END) C_CNT_SUM73,'
      
        ' SUM(CASE POSRK_CD WHEN '#39'74'#39' THEN PTM_PTMPY ELSE 0 END) PAY_SUM7' +
        '4,'
      
        ' SUM(CASE POSRK_CD WHEN '#39'74'#39' THEN (CASE PTM_PTMPY WHEN 0 THEN 0 ' +
        'ELSE 1 END) ELSE 0 END) C_CNT_SUM74,'
      
        ' SUM(CASE POSRK_CD WHEN '#39'81'#39' THEN PTM_PTMPY ELSE 0 END) PAY_SUM8' +
        '1,'
      
        ' SUM(CASE POSRK_CD WHEN '#39'81'#39' THEN (CASE PTM_PTMPY WHEN 0 THEN 0 ' +
        'ELSE 1 END) ELSE 0 END) C_CNT_SUM81,'
      
        ' SUM(CASE POSRK_CD WHEN '#39'82'#39' THEN PTM_PTMPY ELSE 0 END) PAY_SUM8' +
        '2,'
      
        ' SUM(CASE POSRK_CD WHEN '#39'82'#39' THEN (CASE PTM_PTMPY WHEN 0 THEN 0 ' +
        'ELSE 1 END) ELSE 0 END) C_CNT_SUM82,'
      
        ' SUM(CASE POSRK_CD WHEN '#39'83'#39' THEN PTM_PTMPY ELSE 0 END) PAY_SUM8' +
        '3,'
      
        ' SUM(CASE POSRK_CD WHEN '#39'83'#39' THEN (CASE PTM_PTMPY WHEN 0 THEN 0 ' +
        'ELSE 1 END) ELSE 0 END) C_CNT_SUM83,'
      
        ' SUM(CASE POSRK_CD WHEN '#39'84'#39' THEN PTM_PTMPY ELSE 0 END) PAY_SUM8' +
        '4,'
      
        ' SUM(CASE POSRK_CD WHEN '#39'84'#39' THEN (CASE PTM_PTMPY WHEN 0 THEN 0 ' +
        'ELSE 1 END) ELSE 0 END) C_CNT_SUM84'
      '     FROM  GBMOSALT'
      '     WHERE  PY_DT       LIKE '#39'20041105%'#39'       /* '#51648#44553#51068#51088'*/'
      '       AND  PY_CD       = ISNULL('#39'1'#39',PY_CD)  /* '#51648#44553#53076#46300'(1:'#51068#48152') */'
      
        '       AND  HOSPI_CLS   = ISNULL('#39'1'#39',HOSPI_CLS)   /* '#48337#50896#44396#48516'(1:'#48376#50896') ' +
        '*/'
      
        '       AND  JOBTYPE1_CD = '#39'4'#39'                                   ' +
        '  /* '#51649#51333'(1:'#51068#48152',2:'#51204#44277#51032',3:'#44368#49688#51649',4:'#45800#49884#44036#44540#47924#51088') */'
      '  UNION ALL'
      '  SELECT '#39#49884#44036#51228'OT'#49688#45817#39'  PAY_GBN ,'
      
        ' SUM(CASE POSRK_CD WHEN '#39'61'#39' THEN PTM_OTPY ELSE 0 END) PAY_SUM61' +
        ','
      
        ' SUM(CASE POSRK_CD WHEN '#39'61'#39' THEN (CASE PTM_OTPY WHEN 0 THEN 0 E' +
        'LSE 1 END) ELSE 0 END) C_CNT_SUM61,'
      
        ' SUM(CASE POSRK_CD WHEN '#39'62'#39' THEN PTM_OTPY ELSE 0 END) PAY_SUM62' +
        ','
      
        ' SUM(CASE POSRK_CD WHEN '#39'62'#39' THEN (CASE PTM_OTPY WHEN 0 THEN 0 E' +
        'LSE 1 END) ELSE 0 END) C_CNT_SUM62,'
      
        ' SUM(CASE POSRK_CD WHEN '#39'63'#39' THEN PTM_OTPY ELSE 0 END) PAY_SUM63' +
        ','
      
        ' SUM(CASE POSRK_CD WHEN '#39'63'#39' THEN (CASE PTM_OTPY WHEN 0 THEN 0 E' +
        'LSE 1 END) ELSE 0 END) C_CNT_SUM63,'
      
        ' SUM(CASE POSRK_CD WHEN '#39'64'#39' THEN PTM_OTPY ELSE 0 END) PAY_SUM64' +
        ','
      
        ' SUM(CASE POSRK_CD WHEN '#39'64'#39' THEN (CASE PTM_OTPY WHEN 0 THEN 0 E' +
        'LSE 1 END) ELSE 0 END) C_CNT_SUM64,'
      
        ' SUM(CASE POSRK_CD WHEN '#39'71'#39' THEN PTM_OTPY ELSE 0 END) PAY_SUM71' +
        ','
      
        ' SUM(CASE POSRK_CD WHEN '#39'71'#39' THEN (CASE PTM_OTPY WHEN 0 THEN 0 E' +
        'LSE 1 END) ELSE 0 END) C_CNT_SUM71,'
      
        ' SUM(CASE POSRK_CD WHEN '#39'72'#39' THEN PTM_OTPY ELSE 0 END) PAY_SUM72' +
        ','
      
        ' SUM(CASE POSRK_CD WHEN '#39'72'#39' THEN (CASE PTM_OTPY WHEN 0 THEN 0 E' +
        'LSE 1 END) ELSE 0 END) C_CNT_SUM72,'
      
        ' SUM(CASE POSRK_CD WHEN '#39'73'#39' THEN PTM_OTPY ELSE 0 END) PAY_SUM73' +
        ','
      
        ' SUM(CASE POSRK_CD WHEN '#39'73'#39' THEN (CASE PTM_OTPY WHEN 0 THEN 0 E' +
        'LSE 1 END) ELSE 0 END) C_CNT_SUM73,'
      
        ' SUM(CASE POSRK_CD WHEN '#39'74'#39' THEN PTM_OTPY ELSE 0 END) PAY_SUM74' +
        ','
      
        ' SUM(CASE POSRK_CD WHEN '#39'74'#39' THEN (CASE PTM_OTPY WHEN 0 THEN 0 E' +
        'LSE 1 END) ELSE 0 END) C_CNT_SUM74,'
      
        ' SUM(CASE POSRK_CD WHEN '#39'81'#39' THEN PTM_OTPY ELSE 0 END) PAY_SUM81' +
        ','
      
        ' SUM(CASE POSRK_CD WHEN '#39'81'#39' THEN (CASE PTM_OTPY WHEN 0 THEN 0 E' +
        'LSE 1 END) ELSE 0 END) C_CNT_SUM81,'
      
        ' SUM(CASE POSRK_CD WHEN '#39'82'#39' THEN PTM_OTPY ELSE 0 END) PAY_SUM82' +
        ','
      
        ' SUM(CASE POSRK_CD WHEN '#39'82'#39' THEN (CASE PTM_OTPY WHEN 0 THEN 0 E' +
        'LSE 1 END) ELSE 0 END) C_CNT_SUM82,'
      
        ' SUM(CASE POSRK_CD WHEN '#39'83'#39' THEN PTM_OTPY ELSE 0 END) PAY_SUM83' +
        ','
      
        ' SUM(CASE POSRK_CD WHEN '#39'83'#39' THEN (CASE PTM_OTPY WHEN 0 THEN 0 E' +
        'LSE 1 END) ELSE 0 END) C_CNT_SUM83,'
      
        ' SUM(CASE POSRK_CD WHEN '#39'84'#39' THEN PTM_OTPY ELSE 0 END) PAY_SUM84' +
        ','
      
        ' SUM(CASE POSRK_CD WHEN '#39'84'#39' THEN (CASE PTM_OTPY WHEN 0 THEN 0 E' +
        'LSE 1 END) ELSE 0 END) C_CNT_SUM84'
      '     FROM  GBMOSALT'
      '     WHERE  PY_DT       LIKE '#39'20041105%'#39'       /* '#51648#44553#51068#51088'*/'
      '       AND  PY_CD       = ISNULL('#39'1'#39',PY_CD)  /* '#51648#44553#53076#46300'(1:'#51068#48152') */'
      
        '       AND  HOSPI_CLS   = ISNULL('#39'1'#39',HOSPI_CLS)   /* '#48337#50896#44396#48516'(1:'#48376#50896') ' +
        '*/'
      
        '       AND  JOBTYPE1_CD = '#39'4'#39'                                   ' +
        '  /* '#51649#51333'(1:'#51068#48152',2:'#51204#44277#51032',3:'#44368#49688#51649',4:'#45800#49884#44036#44540#47924#51088') */'
      '  UNION ALL'
      '  SELECT '#39#52292#44428#44032#50517#47448#39'  PAY_GBN ,'
      
        ' SUM(CASE POSRK_CD WHEN '#39'61'#39' THEN CREDIT_FS ELSE 0 END) PAY_SUM6' +
        '1,'
      
        ' SUM(CASE POSRK_CD WHEN '#39'61'#39' THEN (CASE CREDIT_FS WHEN 0 THEN 0 ' +
        'ELSE 1 END) ELSE 0 END) C_CNT_SUM61,'
      
        ' SUM(CASE POSRK_CD WHEN '#39'62'#39' THEN CREDIT_FS ELSE 0 END) PAY_SUM6' +
        '2,'
      
        ' SUM(CASE POSRK_CD WHEN '#39'62'#39' THEN (CASE CREDIT_FS WHEN 0 THEN 0 ' +
        'ELSE 1 END) ELSE 0 END) C_CNT_SUM62,'
      
        ' SUM(CASE POSRK_CD WHEN '#39'63'#39' THEN CREDIT_FS ELSE 0 END) PAY_SUM6' +
        '3,'
      
        ' SUM(CASE POSRK_CD WHEN '#39'63'#39' THEN (CASE CREDIT_FS WHEN 0 THEN 0 ' +
        'ELSE 1 END) ELSE 0 END) C_CNT_SUM63,'
      
        ' SUM(CASE POSRK_CD WHEN '#39'64'#39' THEN CREDIT_FS ELSE 0 END) PAY_SUM6' +
        '4,'
      
        ' SUM(CASE POSRK_CD WHEN '#39'64'#39' THEN (CASE CREDIT_FS WHEN 0 THEN 0 ' +
        'ELSE 1 END) ELSE 0 END) C_CNT_SUM64,'
      
        ' SUM(CASE POSRK_CD WHEN '#39'71'#39' THEN CREDIT_FS ELSE 0 END) PAY_SUM7' +
        '1,'
      
        ' SUM(CASE POSRK_CD WHEN '#39'71'#39' THEN (CASE CREDIT_FS WHEN 0 THEN 0 ' +
        'ELSE 1 END) ELSE 0 END) C_CNT_SUM71,'
      
        ' SUM(CASE POSRK_CD WHEN '#39'72'#39' THEN CREDIT_FS ELSE 0 END) PAY_SUM7' +
        '2,'
      
        ' SUM(CASE POSRK_CD WHEN '#39'72'#39' THEN (CASE CREDIT_FS WHEN 0 THEN 0 ' +
        'ELSE 1 END) ELSE 0 END) C_CNT_SUM72,'
      
        ' SUM(CASE POSRK_CD WHEN '#39'73'#39' THEN CREDIT_FS ELSE 0 END) PAY_SUM7' +
        '3,'
      
        ' SUM(CASE POSRK_CD WHEN '#39'73'#39' THEN (CASE CREDIT_FS WHEN 0 THEN 0 ' +
        'ELSE 1 END) ELSE 0 END) C_CNT_SUM73,'
      
        ' SUM(CASE POSRK_CD WHEN '#39'74'#39' THEN CREDIT_FS ELSE 0 END) PAY_SUM7' +
        '4,'
      
        ' SUM(CASE POSRK_CD WHEN '#39'74'#39' THEN (CASE CREDIT_FS WHEN 0 THEN 0 ' +
        'ELSE 1 END) ELSE 0 END) C_CNT_SUM74,'
      
        ' SUM(CASE POSRK_CD WHEN '#39'81'#39' THEN CREDIT_FS ELSE 0 END) PAY_SUM8' +
        '1,'
      
        ' SUM(CASE POSRK_CD WHEN '#39'81'#39' THEN (CASE CREDIT_FS WHEN 0 THEN 0 ' +
        'ELSE 1 END) ELSE 0 END) C_CNT_SUM81,'
      
        ' SUM(CASE POSRK_CD WHEN '#39'82'#39' THEN CREDIT_FS ELSE 0 END) PAY_SUM8' +
        '2,'
      
        ' SUM(CASE POSRK_CD WHEN '#39'82'#39' THEN (CASE CREDIT_FS WHEN 0 THEN 0 ' +
        'ELSE 1 END) ELSE 0 END) C_CNT_SUM82,'
      
        ' SUM(CASE POSRK_CD WHEN '#39'83'#39' THEN CREDIT_FS ELSE 0 END) PAY_SUM8' +
        '3,'
      
        ' SUM(CASE POSRK_CD WHEN '#39'83'#39' THEN (CASE CREDIT_FS WHEN 0 THEN 0 ' +
        'ELSE 1 END) ELSE 0 END) C_CNT_SUM83,'
      
        ' SUM(CASE POSRK_CD WHEN '#39'84'#39' THEN CREDIT_FS ELSE 0 END) PAY_SUM8' +
        '4,'
      
        ' SUM(CASE POSRK_CD WHEN '#39'84'#39' THEN (CASE CREDIT_FS WHEN 0 THEN 0 ' +
        'ELSE 1 END) ELSE 0 END) C_CNT_SUM84'
      '     FROM  GBMOSALT'
      '     WHERE  PY_DT       LIKE '#39'20041105%'#39'       /* '#51648#44553#51068#51088'*/'
      '       AND  PY_CD       = ISNULL('#39'1'#39',PY_CD)  /* '#51648#44553#53076#46300'(1:'#51068#48152') */'
      
        '       AND  HOSPI_CLS   = ISNULL('#39'1'#39',HOSPI_CLS)   /* '#48337#50896#44396#48516'(1:'#48376#50896') ' +
        '*/'
      
        '       AND  JOBTYPE1_CD = '#39'4'#39'                                   ' +
        '  /* '#51649#51333'(1:'#51068#48152',2:'#51204#44277#51032',3:'#44368#49688#51649',4:'#45800#49884#44036#44540#47924#51088') */'
      '')
    Left = 246
    Top = 6
    object CDSet1PAY_GBN: TStringField
      FieldName = 'PAY_GBN'
      Size = 12
    end
    object CDSet1PAY_SUM61: TBCDField
      FieldName = 'PAY_SUM61'
      Precision = 38
      Size = 2
    end
    object CDSet1C_CNT_SUM61: TIntegerField
      FieldName = 'C_CNT_SUM61'
    end
    object CDSet1PAY_SUM62: TBCDField
      FieldName = 'PAY_SUM62'
      Precision = 38
      Size = 2
    end
    object CDSet1C_CNT_SUM62: TIntegerField
      FieldName = 'C_CNT_SUM62'
    end
    object CDSet1PAY_SUM63: TBCDField
      FieldName = 'PAY_SUM63'
      Precision = 38
      Size = 2
    end
    object CDSet1C_CNT_SUM63: TIntegerField
      FieldName = 'C_CNT_SUM63'
    end
    object CDSet1PAY_SUM64: TBCDField
      FieldName = 'PAY_SUM64'
      Precision = 38
      Size = 2
    end
    object CDSet1C_CNT_SUM64: TIntegerField
      FieldName = 'C_CNT_SUM64'
    end
    object CDSet1PAY_SUM71: TBCDField
      FieldName = 'PAY_SUM71'
      Precision = 38
      Size = 2
    end
    object CDSet1C_CNT_SUM71: TIntegerField
      FieldName = 'C_CNT_SUM71'
    end
    object CDSet1PAY_SUM72: TBCDField
      FieldName = 'PAY_SUM72'
      Precision = 38
      Size = 2
    end
    object CDSet1C_CNT_SUM72: TIntegerField
      FieldName = 'C_CNT_SUM72'
    end
    object CDSet1PAY_SUM73: TBCDField
      FieldName = 'PAY_SUM73'
      Precision = 38
      Size = 2
    end
    object CDSet1C_CNT_SUM73: TIntegerField
      FieldName = 'C_CNT_SUM73'
    end
    object CDSet1PAY_SUM74: TBCDField
      FieldName = 'PAY_SUM74'
      Precision = 38
      Size = 2
    end
    object CDSet1C_CNT_SUM74: TIntegerField
      FieldName = 'C_CNT_SUM74'
    end
    object CDSet1PAY_SUM81: TBCDField
      FieldName = 'PAY_SUM81'
      Precision = 38
      Size = 2
    end
    object CDSet1C_CNT_SUM81: TIntegerField
      FieldName = 'C_CNT_SUM81'
    end
    object CDSet1PAY_SUM82: TBCDField
      FieldName = 'PAY_SUM82'
      Precision = 38
      Size = 2
    end
    object CDSet1C_CNT_SUM82: TIntegerField
      FieldName = 'C_CNT_SUM82'
    end
    object CDSet1PAY_SUM83: TBCDField
      FieldName = 'PAY_SUM83'
      Precision = 38
      Size = 2
    end
    object CDSet1C_CNT_SUM83: TIntegerField
      FieldName = 'C_CNT_SUM83'
    end
    object CDSet1PAY_SUM84: TBCDField
      FieldName = 'PAY_SUM84'
      Precision = 38
      Size = 2
    end
    object CDSet1C_CNT_SUM84: TIntegerField
      FieldName = 'C_CNT_SUM84'
    end
  end
end
