object GC2204R: TGC2204R
  Left = 215
  Top = 345
  Width = 1032
  Height = 538
  Caption = 'GC2204R '#45824#52264#45824#51312#54364'('#45817#50900#51613#44048#48143#45817#50900#51092#50529')'
  Color = clBtnFace
  Font.Charset = HANGEUL_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = #44404#47548#52404
  Font.Style = []
  OldCreateOrder = True
  Scaled = False
  PixelsPerInch = 96
  TextHeight = 13
  object QuickRep1: TQuickRep
    Left = -8
    Top = 8
    Width = 1123
    Height = 794
    Frame.Color = clBlack
    Frame.DrawTop = False
    Frame.DrawBottom = False
    Frame.DrawLeft = False
    Frame.DrawRight = False
    BeforePrint = QuickRep1BeforePrint
    DataSet = CDSet1
    Font.Charset = HANGEUL_CHARSET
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
      100.000000000000000000
      2100.000000000000000000
      100.000000000000000000
      2970.000000000000000000
      300.000000000000000000
      50.000000000000000000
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
    SnapToGrid = True
    Units = MM
    Zoom = 100
    PrevFormStyle = fsNormal
    PreviewInitialState = wsNormal
    object ColumnHeaderBand1: TQRBand
      Left = 113
      Top = 38
      Width = 991
      Height = 132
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
        349.250000000000000000
        2622.020833333333000000)
      BandType = rbColumnHeader
      object Label1: TLabel
        Left = 154
        Top = 91
        Width = 9
        Height = 16
        Caption = '-'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
      end
      object QRShape1: TQRShape
        Left = 2
        Top = 111
        Width = 991
        Height = 21
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          55.562500000000000000
          5.291666666666667000
          293.687500000000000000
          2622.020833333333000000)
        Pen.Width = 3
        Shape = qrsTopAndBottom
        VertAdjust = 0
      end
      object qrlbl_pre: TQRLabel
        Left = 306
        Top = 115
        Width = 84
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          809.625000000000000000
          304.270833333333400000
          222.250000000000000000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #51204#50900#47568' '#45572#44228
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
      object QRLabel6: TQRLabel
        Left = 6
        Top = 115
        Width = 189
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          15.875000000000000000
          304.270833333333400000
          500.062500000000000000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #44228'     '#51221'    '#44284'    '#47785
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
      object qrlbl_curr: TQRLabel
        Left = 505
        Top = 115
        Width = 61
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          1336.145833333333000000
          304.270833333333400000
          161.395833333333300000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #45817#50900#51613#44032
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
      object QRLabel2: TQRLabel
        Left = 932
        Top = 115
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
          304.270833333333400000
          132.291666666666700000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #44396#49457#48708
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
      object QRLabel8: TQRLabel
        Left = 825
        Top = 114
        Width = 84
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          2182.812500000000000000
          301.625000000000000000
          222.250000000000000000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #45817#50900#47568' '#45572#44228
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
      object QRLabel1: TQRLabel
        Left = 678
        Top = 115
        Width = 61
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          1793.875000000000000000
          304.270833333333400000
          161.395833333333300000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #45817#50900#44048#49548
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
      object qrme_term: TQRMemo
        Left = 313
        Top = 30
        Width = 365
        Height = 26
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          68.791666666666680000
          828.145833333333200000
          79.375000000000000000
          965.729166666666800000)
        Alignment = taCenter
        AlignToBand = True
        AutoSize = True
        AutoStretch = False
        Color = clWhite
        Lines.Strings = (
          #51228' XX '#44592' 1999'#45380' 04'#50900' 01'#51068' '#48512#53552' 1999'#45380' 04'#50900' 30'#51068' '#44620#51648
          #51228' XX '#44592' 1998'#45380' 04'#50900' 01'#51068' '#48512#53552' 1999'#45380' 04'#50900' 30'#51068' '#44620#51648)
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object qrlbl_title: TQRLabel
        Left = 424
        Top = 5
        Width = 143
        Height = 22
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          58.208333333333340000
          1121.833333333333000000
          13.229166666666670000
          378.354166666666700000)
        Alignment = taCenter
        AlignToBand = True
        AutoSize = True
        AutoStretch = False
        Caption = #45824' '#52264' '#45824' '#51312' '#54364
        Color = clWhite
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -21
        Font.Name = #44204#47749#51312
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 16
      end
      object QRLabel5: TQRLabel
        Left = 678
        Top = 93
        Width = 86
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          1793.875000000000000000
          246.062500000000000000
          227.541666666666700000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = '('#45800#50948' : '#50896')'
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
      object QRSysData2: TQRSysData
        Left = 679
        Top = 76
        Width = 129
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          1796.520833333334000000
          201.083333333333300000
          341.312500000000000000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        Color = clWhite
        Data = qrsPageNumber
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        Text = 'PAGE NO :'
        Transparent = False
        FontSize = 10
      end
      object QRSysData1: TQRSysData
        Left = 679
        Top = 61
        Width = 157
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          1796.520833333334000000
          161.395833333333300000
          415.395833333333400000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        Color = clWhite
        Data = qrsDateTime
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        Text = #52636#47141#51068#49884':'
        Transparent = False
        FontSize = 10
      end
      object QRLabel4: TQRLabel
        Left = 6
        Top = 93
        Width = 151
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          15.875000000000000000
          246.062500000000000000
          399.520833333333400000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #49436#50872#49884#51109#50528#51064#52824#44284#48337#50896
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
      object qrlbl_hospi: TQRLabel
        Left = 166
        Top = 93
        Width = 35
        Height = 16
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          42.333333333333340000
          439.208333333333400000
          246.062500000000000000
          92.604166666666680000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #48376#50896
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
    object DetailBand1: TQRBand
      Left = 113
      Top = 170
      Width = 991
      Height = 15
      Frame.Color = clBlack
      Frame.DrawTop = False
      Frame.DrawBottom = False
      Frame.DrawLeft = False
      Frame.DrawRight = False
      AlignToBottom = False
      BeforePrint = DetailBand1BeforePrint
      Color = clWhite
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        39.687500000000000000
        2622.020833333333000000)
      BandType = rbDetail
      object qrdbtxt_currtot: TQRDBText
        Left = 752
        Top = 1
        Width = 160
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          1989.666666666667000000
          2.645833333333333000
          423.333333333333300000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'curr_totamt'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        Mask = '#,##0'
        OnPrint = qrdbtxt_currtotPrint
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 9
      end
      object qrdbtxt_curamt: TQRDBText
        Left = 405
        Top = 1
        Width = 160
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          1071.562500000000000000
          2.645833333333333000
          423.333333333333300000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'curr_add'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        Mask = '#,##0'
        OnPrint = qrdbtxt_currtotPrint
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 9
      end
      object qrdbtxt_pretot: TQRDBText
        Left = 230
        Top = 1
        Width = 160
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          608.541666666666800000
          2.645833333333333000
          423.333333333333300000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'pre_totamt'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        Mask = '#,##0'
        OnPrint = qrdbtxt_currtotPrint
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 9
      end
      object QRDBText1: TQRDBText
        Left = 579
        Top = 1
        Width = 160
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          1531.937500000000000000
          2.645833333333333000
          423.333333333333300000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'curr_dis'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        Mask = '#,##0'
        OnPrint = qrdbtxt_currtotPrint
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 9
      end
      object QRExpr1: TQRExpr
        Left = 928
        Top = 1
        Width = 54
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          2455.333333333333000000
          2.645833333333333000
          142.875000000000000000)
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
        OnPrint = QRExpr1Print
        ParentFont = False
        ResetAfterPrint = False
        Transparent = False
        WordWrap = True
        FontSize = 9
      end
      object qrlbl_acctnm: TQRLabel
        Left = 12
        Top = 1
        Width = 73
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          31.750000000000000000
          2.645833333333333000
          193.145833333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = 'qrlbl_acctnm'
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
    end
    object PageFooterBand1: TQRBand
      Left = 113
      Top = 201
      Width = 991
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
        2622.020833333333000000)
      BandType = rbPageFooter
      object QRLabel7: TQRLabel
        Left = 0
        Top = 2
        Width = 64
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
          169.333333333333300000)
        Alignment = taLeftJustify
        AlignToBand = True
        AutoSize = True
        AutoStretch = False
        Caption = '<GC2204R>'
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
    object SummaryBand1: TQRBand
      Left = 113
      Top = 185
      Width = 991
      Height = 16
      Frame.Color = clBlack
      Frame.DrawTop = False
      Frame.DrawBottom = False
      Frame.DrawLeft = False
      Frame.DrawRight = False
      AlignToBottom = False
      BeforePrint = SummaryBand1BeforePrint
      Color = clWhite
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        42.333333333333340000
        2622.020833333333000000)
      BandType = rbSummary
      object QRLabel3: TQRLabel
        Left = 12
        Top = 1
        Width = 79
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          31.750000000000000000
          2.645833333333333000
          209.020833333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #48512#52292'.'#51088#48376#54633#44228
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
      object qrlbl_preTot: TQRLabel
        Left = 230
        Top = 1
        Width = 160
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          608.541666666666800000
          2.645833333333333000
          423.333333333333300000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #48512#52292'.'#51088#48376#54633#44228
        Color = clWhite
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        OnPrint = qrdbtxt_currtotPrint
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 9
      end
      object qrlbl_currAdd: TQRLabel
        Left = 405
        Top = 1
        Width = 160
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          1071.562500000000000000
          2.645833333333333000
          423.333333333333300000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #48512#52292'.'#51088#48376#54633#44228
        Color = clWhite
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        OnPrint = qrdbtxt_currtotPrint
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 9
      end
      object qrlbl_currTot: TQRLabel
        Left = 752
        Top = 1
        Width = 160
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          1989.666666666667000000
          2.645833333333333000
          423.333333333333300000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #48512#52292'.'#51088#48376#54633#44228
        Color = clWhite
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        OnPrint = qrdbtxt_currtotPrint
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 9
      end
      object qrlbl_currDis: TQRLabel
        Left = 579
        Top = 1
        Width = 160
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          1531.937500000000000000
          2.645833333333333000
          423.333333333333300000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #48512#52292'.'#51088#48376#54633#44228
        Color = clWhite
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        OnPrint = qrdbtxt_currtotPrint
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 9
      end
    end
  end
  object CDSet1: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      '/*gca_d_02.sql  gca_sel_GCSSSMNT_5*/'
      ''
      
        '     SELECT  PRE.ACCT_BLN                      ACCT_BLN,        ' +
        '                                             /* '#44228#51221#44396#48516'         */'
      
        '             PRE.ACCT_CDNM                     ACCT_CDNM,       ' +
        '                                             /* '#44228#51221#53076#46300#47749'       */'
      
        '             PRE.LEVL                          LEVL,            ' +
        '                                             /* '#44228#51221' LEVL        *' +
        '/'
      
        '             PRE.CD_YN                         CD_YN,           ' +
        '                                             /* '#52264#45824#44396#48516'         */'
      
        '             isnull(CURR.PREYR_AMT,0) + isnull(PRE.PREYR_AMT ,0)' +
        ' PREYR_TOTAMT,                               /* '#51204#44592#45817#50900#47568#45572#44228'   */'
      
        '             isnull(CURR.PREYR_AMT,0)          PREYR_AMT,       ' +
        '                                             /* '#51204#44592#45817#50900#48156#49373#50529'   */'
      
        '             isnull(PRE.CURYR_AMT ,0)          PRE_TOTAMT,      ' +
        '                                             /* '#45817#44592#51204#50900#51060#50900'     */'
      
        '             isnull(CURR.CURR_ADD,0)           CURR_ADD,        ' +
        '                                             /* '#45817#50900#51613#44032'         */'
      
        '             isnull(CURR.CURR_DIS,0)           CURR_DIS,        ' +
        '                                             /* '#45817#50900#44048#49548'         */'
      
        '             isnull(CURR.CURR_AMT,0)           CURR_AMT,        ' +
        '                                             /* '#45817#50900#48156#49373#50529'       */'
      
        '             isnull(CURR.CURR_AMT,0) + isnull(PRE.CURYR_AMT ,0) ' +
        'CURR_TOTAMT                                  /* '#45817#44592#45817#50900#47568' '#45572#44228'  */'
      '      FROM'
      
        '        /*------------------------------------------------------' +
        '-------------------'
      '          '#44228#51221#51032' '#51312#54924#49884#51089#50900' '#51204#44620#51648#51032' '#45572#44228#47484' '#44396#54616#45716' INLINE VIEW'
      
        '         -------------------------------------------------------' +
        '------------------*/'
      
        '        ( SELECT (case when CC.LEVL=0 then convert(varchar,CC.AC' +
        'CT_BLN)||'#39'9'#39' else convert(varchar,CC.ACCT_BLN) end)  ACCT_BLN,'
      '                 CC.ACCT_CD  ACCT_CD,'
      
        '                 (case when CC.LEVL=0 then CC.ACCT_NM ||'#39#52509#44228#39' els' +
        'e CC.ACCT_CD||replicate('#39' '#39', 9-len(CC.ACCT_CD))|| CC.ACCT_NM end' +
        ')  ACCT_CDNM,'
      '                 CC.LEVL   LEVL ,'
      '                 CC.CD_YN  CD_YN,'
      
        '                 (case CC.CD_YN when '#39'D'#39' then isnull(PREYR_MDSUM' +
        ',0) - isnull(PREYR_MCSUM,0)'
      
        '                                when '#39'C'#39' then isnull(PREYR_MCSUM' +
        ',0) - isnull(PREYR_MDSUM,0) end)  PREYR_AMT,'
      
        '                 (case CC.CD_YN when '#39'D'#39' then isnull(CURYR_MDSUM' +
        ',0) - isnull(CURYR_MCSUM,0)'
      
        '                                when '#39'C'#39' then isnull(CURYR_MCSUM' +
        ',0) - isnull(CURYR_MDSUM,0) end)  CURYR_AMT'
      
        '           FROM  GCCACCTT  CC , (SELECT ACCT_CD, SUM((case when ' +
        'FIS_YR ='#39'2004'#39' then 0 else MD_SUM end)) PREYR_MDSUM ,'
      
        '                                                 SUM((case when ' +
        'FIS_YR ='#39'2004'#39' then 0 else MC_SUM end)) PREYR_MCSUM ,'
      
        '                                                 SUM((case when ' +
        'FIS_YR ='#39'2004'#39' then MD_SUM else 0 end)) CURYR_MDSUM ,'
      
        '                                                 SUM((case when ' +
        'FIS_YR ='#39'2004'#39' then MC_SUM else 0 end)) CURYR_MCSUM'
      '                                   FROM GCSSSMNT  B'
      
        '                                  WHERE FIS_YR      IN ( '#39'2004'#39',' +
        ' convert(varchar,convert(int,'#39'2004'#39') -1) )'
      '                                    AND FIS_MONTH   <  '#39'04'#39
      
        '                                    AND HOSPI  LIKE isnull(rtrim' +
        '('#39#39'),'#39'%'#39')'
      '                                    AND MGTITEM1 IS NULL'
      '                                    AND MGTITEM2 IS NULL'
      '                                    AND MGTITEM3 IS NULL'
      '                               GROUP BY ACCT_CD    )  BB'
      '          WHERE  BB.ACCT_CD =* CC.ACCT_CD'
      '            AND  CC.LEVL <= 3'
      '            AND  BS_YN   = '#39'Y'#39' )   PRE,'
      
        '        /*------------------------------------------------------' +
        '------------------'
      '          '#44228#51221#51032' '#45817#54644#45380#46020#50752' '#51204#45380#46020' '#51312#54924#44592#44036'(FROM-TO)'#48156#49373#45236#50669#51012' '#44396#54616#45716' INLINE VIEW'
      
        '          ------------------------------------------------------' +
        '------------------*/'
      '        ( SELECT ACCT_BLN ,  ACCT_CD, ACCT_CDNM, LEVL, CD_YN,'
      '                 SUM(PRE_YR)   PREYR_AMT,'
      '                 SUM(CURR_ADD) CURR_ADD,'
      '                 SUM(CURR_DIS) CURR_DIS,'
      '                 SUM(AMT)      CURR_AMT'
      '           FROM'
      
        '                (SELECT (case when B.LEVL=0 then convert(varchar' +
        ',B.ACCT_BLN)||'#39'9'#39' else convert(varchar,B.ACCT_BLN) end)  ACCT_BL' +
        'N,'
      '                        B.ACCT_CD    ACCT_CD,'
      
        '                       (case when B.LEVL=0 then B.ACCT_NM ||'#39#52509#44228#39 +
        ' else B.ACCT_CD||replicate('#39' '#39', 9-len(B.ACCT_CD))|| B.ACCT_NM en' +
        'd)  ACCT_CDNM,'
      '                        B.LEVL   LEVL,'
      '                        B.CD_YN  CD_YN,'
      '                        (case when  A.FIS_YR = '#39'2004'#39' then 0'
      
        '                              else (case B.CD_YN when '#39'D'#39' then i' +
        'snull(MD_SUM,0) -isnull(MC_SUM,0)'
      
        '                                                 when '#39'C'#39' then i' +
        'snull(MC_SUM,0) -isnull(MD_SUM,0) end) end) PRE_YR,'
      ''
      
        '                        (case when  A.FIS_YR= convert(varchar,co' +
        'nvert(int,'#39'2004'#39')-1) then 0'
      
        '                              else (case B.CD_YN when '#39'D'#39' then i' +
        'snull(MD_SUM,0) else isnull(MC_SUM,0) end) end) CURR_ADD,'
      ''
      
        '                        (case when  A.FIS_YR= convert(varchar,co' +
        'nvert(int,'#39'2004'#39')-1) then 0'
      
        '                              else (case B.CD_YN when '#39'D'#39' then i' +
        'snull(MC_SUM,0) else isnull(MD_SUM,0) end) end) CURR_DIS,'
      ''
      
        '                        (case when  A.FIS_YR= convert(varchar,co' +
        'nvert(int,'#39'2004'#39')-1) then 0'
      
        '                              else (case B.CD_YN when '#39'D'#39' then i' +
        'snull(MD_SUM,0) -isnull(MC_SUM,0)'
      
        '                                                 when '#39'C'#39' then i' +
        'snull(MC_SUM,0) -isnull(MD_SUM,0) end) end) AMT'
      '                  FROM GCCACCTT B, GCSSSMNT  A'
      
        '                 WHERE A.FIS_YR      BETWEEN convert(varchar,con' +
        'vert(int,'#39'2004'#39')-1)  AND '#39'2004'#39
      '                   AND A.FIS_MONTH   BETWEEN '#39'04'#39' AND  '#39'05'#39
      '                   AND A.HOSPI LIKE  isnull(rtrim('#39#39'),'#39'%'#39')'
      '                   AND B.LEVL    <= 3'
      '                   AND BS_YN = '#39'Y'#39
      '                   AND B.ACCT_CD       = A.ACCT_CD'
      '                   AND A.MGTITEM1     IS NULL'
      '                   AND A.MGTITEM2     IS NULL'
      
        '                   AND A.MGTITEM3     IS NULL                   ' +
        '     )  KK'
      
        '              GROUP BY ACCT_BLN, ACCT_CD, ACCT_CDNM, LEVL, CD_YN' +
        '  ) CURR'
      '      WHERE CURR.ACCT_CD  =* PRE.ACCT_CD'
      '  ORDER BY ACCT_BLN, ACCT_CDNM')
    Left = 384
    Top = 96
  end
end
