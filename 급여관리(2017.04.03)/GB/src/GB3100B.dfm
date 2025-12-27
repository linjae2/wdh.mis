object GB3100R: TGB3100R
  Left = 325
  Top = 125
  Width = 955
  Height = 634
  Caption = 'GB3100R-'#44553#50668#49464#47924#48372#44256#50857' '#53685#44228
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = True
  Scaled = False
  OnClose = FormClose
  PixelsPerInch = 96
  TextHeight = 13
  object QuickRep1: TQuickRep
    Tag = 1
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
      Height = 90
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
        297.656250000000000000
        2771.510416666667000000)
      BandType = rbPageHeader
      object QRShape2: TQRShape
        Left = 244
        Top = 15
        Width = 370
        Height = 30
        Frame.Color = clBlack
        Frame.DrawTop = True
        Frame.DrawBottom = True
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Frame.Style = psDash
        Size.Values = (
          99.218750000000000000
          806.979166666666700000
          49.609375000000000000
          1223.697916666667000000)
        Pen.Width = 5
        Shape = qrsTopAndBottom
        VertAdjust = 0
      end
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
        Caption = 'GB3100B'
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
        Left = 719
        Top = 43
        Width = 39
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          2377.942708333333000000
          142.213541666666700000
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
      object QRLabel1: TQRLabel
        Left = 334
        Top = 22
        Width = 170
        Height = 16
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          52.916666666666660000
          1104.635416666667000000
          72.760416666666670000
          562.239583333333400000)
        Alignment = taCenter
        AlignToBand = True
        AutoSize = False
        AutoStretch = False
        Caption = #44553#50668' '#49464#47924#48372#44256#50857' '#53685#44228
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
        Left = 259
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
          856.588541666666700000
          72.760416666666670000
          234.817708333333400000)
        Alignment = taRightJustify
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
      object qrlb_Sysdate: TQRLabel
        Left = 755
        Top = 43
        Width = 78
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          2497.005208333333000000
          142.213541666666700000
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
      object QRLabel11: TQRLabel
        Left = 671
        Top = 57
        Width = 163
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          2219.192708333333000000
          188.515625000000000000
          539.088541666666700000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = '( '#49548' '#46301' '#46321' '#44553' '#45800' '#50948' : '#52380' '#50896' )'
        Color = clWhite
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
      object qrlb_JobNm: TQRLabel
        Left = 508
        Top = 22
        Width = 89
        Height = 16
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          52.916666666666660000
          1680.104166666667000000
          72.760416666666670000
          294.348958333333400000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = True
        Caption = 'qrlb_JobNm'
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
        Left = 39
        Top = 74
        Width = 58
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          128.984375000000000000
          244.739583333333400000
          191.822916666666700000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #49548#46301' '#46321#44553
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
      object QRLabel4: TQRLabel
        Left = 4
        Top = 74
        Width = 25
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          13.229166666666670000
          244.739583333333400000
          82.682291666666670000)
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
      object QRLabel2: TQRLabel
        Left = 111
        Top = 74
        Width = 49
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          367.109375000000000000
          244.739583333333400000
          162.057291666666700000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #44284#49464#51064#50896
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
      object QRLabel6: TQRLabel
        Left = 175
        Top = 74
        Width = 104
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          578.776041666666700000
          244.739583333333400000
          343.958333333333400000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #44553'  '#50668'   '#52509'  '#50529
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
        Left = 590
        Top = 74
        Width = 107
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          1951.302083333333000000
          244.739583333333400000
          353.880208333333400000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #48120#44284#49464' '#44553#50668' '#52509#50529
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
        Left = 297
        Top = 74
        Width = 87
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          982.265625000000000000
          244.739583333333400000
          287.734375000000000000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #44049#44540#49464' '#51669#49688#50529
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
        Left = 408
        Top = 74
        Width = 87
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          1349.375000000000000000
          244.739583333333400000
          287.734375000000000000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #51452#48124#49464' '#51669#49688#50529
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
      object QRLabel8: TQRLabel
        Left = 517
        Top = 74
        Width = 61
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          1709.869791666667000000
          244.739583333333400000
          201.744791666666700000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #48120#44284#49464#51064#50896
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
        Left = 709
        Top = 74
        Width = 98
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          2344.869791666667000000
          244.739583333333400000
          324.114583333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #44553#52509' 53'#47564#50896#51060#49345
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
        Top = 70
        Width = 898
        Height = 3
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          9.921875000000000000
          0.000000000000000000
          231.510416666666700000
          2969.947916666667000000)
        Pen.Width = 3
        Shape = qrsHorLine
        VertAdjust = 0
      end
      object QRShape3: TQRShape
        Left = 0
        Top = 87
        Width = 898
        Height = 3
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          9.921875000000000000
          0.000000000000000000
          287.734375000000000000
          2969.947916666667000000)
        Pen.Width = 3
        Shape = qrsHorLine
        VertAdjust = 0
      end
    end
    object DetailBand1: TQRBand
      Left = 30
      Top = 120
      Width = 838
      Height = 30
      Frame.Color = clBlack
      Frame.DrawTop = False
      Frame.DrawBottom = False
      Frame.DrawLeft = False
      Frame.DrawRight = False
      Frame.Style = psDot
      AlignToBottom = False
      Color = clWhite
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        99.218750000000000000
        2771.510416666667000000)
      BandType = rbDetail
      object QRSysData1: TQRSysData
        Left = 5
        Top = 3
        Width = 22
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          16.536458333333340000
          9.921875000000000000
          72.760416666666670000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        Data = qrsDetailNo
        Transparent = False
        FontSize = 10
      end
      object qrdbtx_Grade: TQRDBText
        Left = 30
        Top = 3
        Width = 67
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          99.218750000000000000
          9.921875000000000000
          221.588541666666700000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'GRADE'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        Transparent = False
        WordWrap = False
        FontSize = 10
      end
      object qrdbtx_Py_Tax_Y_Cnt: TQRDBText
        Left = 114
        Top = 3
        Width = 46
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          377.031250000000000000
          9.921875000000000000
          152.135416666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = True
        Color = clWhite
        DataSet = CDSet1
        DataField = 'PY_TAX_Y_CNT'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        Mask = '##0'
        ParentFont = False
        Transparent = False
        WordWrap = False
        FontSize = 10
      end
      object qrdbtx_Bo_3: TQRDBText
        Left = 217
        Top = 3
        Width = 57
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          717.682291666666700000
          9.921875000000000000
          188.515625000000000000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = True
        Color = clWhite
        DataSet = CDSet1
        DataField = 'PY_COM_SUM'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        Mask = '#,##0'
        ParentFont = False
        Transparent = False
        WordWrap = False
        FontSize = 10
      end
      object qrdbtx_Bo_4: TQRDBText
        Left = 315
        Top = 3
        Width = 68
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          1041.796875000000000000
          9.921875000000000000
          224.895833333333300000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = True
        Color = clWhite
        DataSet = CDSet1
        DataField = 'PY_GATAX_SUM'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        Mask = '#,##0'
        ParentFont = False
        Transparent = False
        WordWrap = False
        FontSize = 10
      end
      object qrdbtx_Bo_5: TQRDBText
        Left = 414
        Top = 3
        Width = 79
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          1369.218750000000000000
          9.921875000000000000
          261.276041666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = True
        Color = clWhite
        DataSet = CDSet1
        DataField = 'PY_RES_TAX_SUM'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        Mask = '#,##0'
        ParentFont = False
        Transparent = False
        WordWrap = False
        FontSize = 10
      end
      object qrdbtx_Bo_6: TQRDBText
        Left = 516
        Top = 3
        Width = 61
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          1706.562500000000000000
          9.921875000000000000
          201.744791666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = True
        Color = clWhite
        DataSet = CDSet1
        DataField = 'PY_TAX_N_CNT'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        Mask = '##0'
        ParentFont = False
        Transparent = False
        WordWrap = False
        FontSize = 10
      end
      object QRDBText1: TQRDBText
        Left = 630
        Top = 3
        Width = 62
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          2083.593750000000000000
          9.921875000000000000
          205.052083333333400000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = True
        Color = clWhite
        DataSet = CDSet1
        DataField = 'PY_TAX_N_MN'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        Mask = '#,##0'
        ParentFont = False
        Transparent = False
        WordWrap = False
        FontSize = 10
      end
      object QRDBText2: TQRDBText
        Left = 114
        Top = 15
        Width = 46
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          377.031250000000000000
          49.609375000000000000
          152.135416666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = True
        Color = clWhite
        DataSet = CDSet1
        DataField = 'BNS_TAX_Y_CNT'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        Mask = '##0'
        ParentFont = False
        Transparent = False
        WordWrap = False
        FontSize = 10
      end
      object QRDBText3: TQRDBText
        Left = 212
        Top = 15
        Width = 62
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          701.145833333333500000
          49.609375000000000000
          205.052083333333400000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = True
        Color = clWhite
        DataSet = CDSet1
        DataField = 'BNS_COM_SUM'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        Mask = '#,##0'
        ParentFont = False
        Transparent = False
        WordWrap = False
        FontSize = 10
      end
      object QRDBText4: TQRDBText
        Left = 298
        Top = 15
        Width = 85
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          985.572916666666600000
          49.609375000000000000
          281.119791666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = True
        Color = clWhite
        DataSet = CDSet1
        DataField = 'BNS_GATAX_C_SUM'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        Mask = '#,##0'
        ParentFont = False
        Transparent = False
        WordWrap = False
        FontSize = 10
      end
      object QRDBText5: TQRDBText
        Left = 408
        Top = 15
        Width = 85
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          1349.375000000000000000
          49.609375000000000000
          281.119791666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = True
        Color = clWhite
        DataSet = CDSet1
        DataField = 'BNS_RES_TAX_SUM'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        Mask = '#,##0'
        ParentFont = False
        Transparent = False
        WordWrap = False
        FontSize = 10
      end
      object QRDBText6: TQRDBText
        Left = 510
        Top = 15
        Width = 67
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          1686.718750000000000000
          49.609375000000000000
          221.588541666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = True
        Color = clWhite
        DataSet = CDSet1
        DataField = 'BNS_TAX_N_CNT'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        Mask = '##0'
        ParentFont = False
        Transparent = False
        WordWrap = False
        FontSize = 10
      end
      object QRDBText7: TQRDBText
        Left = 624
        Top = 15
        Width = 68
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          2063.750000000000000000
          49.609375000000000000
          224.895833333333300000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = True
        Color = clWhite
        DataSet = CDSet1
        DataField = 'BNS_TAX_N_MN'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        Mask = '#,##0'
        ParentFont = False
        Transparent = False
        WordWrap = False
        FontSize = 10
      end
      object QRShape4: TQRShape
        Left = 0
        Top = 29
        Width = 1015
        Height = 1
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          3.307291666666667000
          0.000000000000000000
          95.911458333333330000
          3356.901041666667000000)
        Shape = qrsHorLine
        VertAdjust = 0
      end
      object QRDBText8: TQRDBText
        Left = 747
        Top = 3
        Width = 57
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          2470.546875000000000000
          9.921875000000000000
          188.515625000000000000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = True
        Color = clWhite
        DataSet = CDSet1
        DataField = 'OVER_530TH'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        Mask = '##0'
        ParentFont = False
        Transparent = False
        WordWrap = False
        FontSize = 10
      end
    end
    object SummaryBand1: TQRBand
      Left = 30
      Top = 150
      Width = 838
      Height = 33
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
        109.140625000000000000
        2771.510416666667000000)
      BandType = rbSummary
      object QRLabel10: TQRLabel
        Left = 27
        Top = 5
        Width = 50
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          89.296875000000000000
          16.536458333333340000
          165.364583333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #54633'  '#44228' :'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        WordWrap = False
        FontSize = 10
      end
      object QRExpr1: TQRExpr
        Left = 108
        Top = 5
        Width = 52
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          357.187500000000000000
          16.536458333333340000
          171.979166666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = True
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = False
        Transparent = False
        WordWrap = False
        Expression = 'SUM(CDSet1.PY_TAX_Y_CNT)'
        Mask = '##0'
        FontSize = 10
      end
      object QRExpr2: TQRExpr
        Left = 108
        Top = 17
        Width = 52
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          357.187500000000000000
          56.223958333333340000
          171.979166666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = True
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = False
        Transparent = False
        WordWrap = False
        Expression = 'SUM(CDSet1.BNS_TAX_Y_CNT)'
        Mask = '##0'
        FontSize = 10
      end
      object QRExpr3: TQRExpr
        Left = 165
        Top = 5
        Width = 110
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          545.703125000000000000
          16.536458333333340000
          363.802083333333400000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = True
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = False
        Transparent = False
        WordWrap = False
        Expression = 'SUM(CDSet1.PY_COM_SUM)'
        Mask = '#,##0'
        FontSize = 10
      end
      object QRExpr4: TQRExpr
        Left = 165
        Top = 17
        Width = 110
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          545.703125000000000000
          56.223958333333340000
          363.802083333333400000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = True
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = False
        Transparent = False
        WordWrap = False
        Expression = 'SUM(CDSet1.BNS_COM_SUM)'
        Mask = '#,##0'
        FontSize = 10
      end
      object QRExpr5: TQRExpr
        Left = 280
        Top = 5
        Width = 103
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          926.041666666666700000
          16.536458333333340000
          340.651041666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = True
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = False
        Transparent = False
        WordWrap = False
        Expression = 'SUM(CDSet1.PY_GATAX_SUM)'
        Mask = '#,##0'
        FontSize = 10
      end
      object QRExpr6: TQRExpr
        Left = 280
        Top = 17
        Width = 103
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          926.041666666666700000
          56.223958333333340000
          340.651041666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = True
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = False
        Transparent = False
        WordWrap = False
        Expression = 'SUM(CDSet1.BNS_GATAX_C_SUM)'
        Mask = '#,##0'
        FontSize = 10
      end
      object QRExpr7: TQRExpr
        Left = 395
        Top = 5
        Width = 99
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          1306.380208333333000000
          16.536458333333340000
          327.421875000000000000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = True
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = False
        Transparent = False
        WordWrap = False
        Expression = 'SUM(CDSet1.PY_RES_TAX_SUM)'
        Mask = '#,##0'
        FontSize = 10
      end
      object QRExpr8: TQRExpr
        Left = 395
        Top = 17
        Width = 99
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          1306.380208333333000000
          56.223958333333340000
          327.421875000000000000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = True
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = False
        Transparent = False
        WordWrap = False
        Expression = 'SUM(CDSet1.BNS_RES_TAX_SUM)'
        Mask = '#,##0'
        FontSize = 10
      end
      object QRExpr9: TQRExpr
        Left = 521
        Top = 5
        Width = 56
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          1723.098958333333000000
          16.536458333333340000
          185.208333333333300000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = True
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = False
        Transparent = False
        WordWrap = False
        Expression = 'SUM(CDSet1.PY_TAX_N_CNT)'
        Mask = '##0'
        FontSize = 10
      end
      object QRExpr10: TQRExpr
        Left = 521
        Top = 17
        Width = 56
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          1723.098958333333000000
          56.223958333333340000
          185.208333333333300000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = True
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = False
        Transparent = False
        WordWrap = False
        Expression = 'SUM(CDSet1.BNS_TAX_N_CNT)'
        Mask = '##0'
        FontSize = 10
      end
      object QRExpr11: TQRExpr
        Left = 596
        Top = 5
        Width = 97
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          1971.145833333333000000
          16.536458333333340000
          320.807291666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = True
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = False
        Transparent = False
        WordWrap = False
        Expression = 'SUM(CDSet1.PY_TAX_N_MN)'
        Mask = '#,##0'
        FontSize = 10
      end
      object QRExpr12: TQRExpr
        Left = 596
        Top = 17
        Width = 97
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          1971.145833333333000000
          56.223958333333340000
          320.807291666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = True
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = False
        Transparent = False
        WordWrap = False
        Expression = 'SUM(CDSet1.BNS_TAX_N_MN)'
        Mask = '#,##0'
        FontSize = 10
      end
      object QRExpr13: TQRExpr
        Left = 747
        Top = 5
        Width = 57
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          2470.546875000000000000
          16.536458333333340000
          188.515625000000000000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = True
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = False
        Transparent = False
        WordWrap = False
        Expression = 'SUM(CDSet1.OVER_530TH)'
        Mask = '##0'
        FontSize = 10
      end
      object QRShape7: TQRShape
        Left = 0
        Top = 0
        Width = 898
        Height = 3
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          9.921875000000000000
          0.000000000000000000
          0.000000000000000000
          2969.947916666667000000)
        Pen.Width = 3
        Shape = qrsHorLine
        VertAdjust = 0
      end
      object QRShape8: TQRShape
        Left = 0
        Top = 30
        Width = 1015
        Height = 3
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          9.921875000000000000
          0.000000000000000000
          99.218750000000000000
          3356.901041666667000000)
        Pen.Width = 3
        Shape = qrsHorLine
        VertAdjust = 0
      end
    end
    object PageFooterBand1: TQRBand
      Left = 30
      Top = 183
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
        66.145833333333340000
        2771.510416666667000000)
      BandType = rbPageFooter
      object QRLabel18: TQRLabel
        Left = 5
        Top = 5
        Width = 124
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
          410.104166666666700000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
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
      object QRShape5: TQRShape
        Left = 0
        Top = 0
        Width = 898
        Height = 3
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          9.921875000000000000
          0.000000000000000000
          0.000000000000000000
          2969.947916666667000000)
        Pen.Width = 3
        Shape = qrsHorLine
        VertAdjust = 0
      end
    end
  end
  object DS1: TDataSource
    DataSet = CDSet1
    Left = 204
    Top = 40
  end
  object CDSet1: TADOQuery
    Connection = GBDMS.ADOConnection1
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    Parameters = <>
    SQL.Strings = (
      
        '   SELECT    B.GRADE                                            ' +
        '     GRADE,'
      
        '             SUM(CASE A.PY_TAX_YN WHEN '#39'N'#39' THEN 1 ELSE 0 END)   ' +
        '       PY_TAX_Y_CNT,'
      
        '             SUM(CASE A.PY_TAX_YN WHEN '#39'N'#39' THEN A.WK_COM ELSE 0 ' +
        'END)   PY_COM_SUM,'
      
        '             SUM(A.PY_GATAX_C)                                  ' +
        '     PY_GATAX_SUM,'
      
        '             SUM(A.PY_RES_TAX)                                  ' +
        '     PY_RES_TAX_SUM,'
      
        '             SUM(CASE A.PY_TAX_YN WHEN '#39'N'#39' THEN 1 ELSE 0 END)   ' +
        '    PY_TAX_N_CNT,'
      
        '             SUM(CASE A.PY_TAX_YN WHEN '#39'N'#39' THEN WK_COM ELSE 0 EN' +
        'D)  PY_TAX_N_MN,'
      
        '             SUM(CASE A.BNS_TAX_YN WHEN '#39'N'#39' THEN 1 ELSE 0 END)  ' +
        '       BNS_TAX_Y_CNT,'
      '             SUM(CASE A.BNS_TAX_YN WHEN '#39'N'#39' THEN'
      '                       (A.BNS+A.SPC_BNS+A.PTRAIN_MN+'
      
        '                        A.ATT_ALW+A.INCNTIV+A.NOREST_ALW) ELSE 0' +
        ' END) BNS_COM_SUM,'
      
        '             SUM(A.BNS_GATAX_C)                                 ' +
        '      BNS_GATAX_C_SUM,'
      
        '             SUM(A.BNS_RES_TAX)                                 ' +
        '      BNS_RES_TAX_SUM,'
      
        '             SUM(CASE A.BNS_TAX_YN WHEN '#39'N'#39' THEN 1 ELSE 0 END)  ' +
        '    BNS_TAX_N_CNT,'
      '             SUM(CASE A.BNS_TAX_YN WHEN '#39'N'#39' THEN'
      '                       (A.BNS+A.SPC_BNS+A.PTRAIN_MN+'
      
        '                        A.ATT_ALW+A.INCNTIV+A.NOREST_ALW) ELSE 0' +
        ' END) BNS_TAX_N_MN,'
      
        '             SUM(CASE SIGN(ISNULL(A.WK_COM,0)-530000) WHEN -1 TH' +
        'EN 0 ELSE 1 END)     OVER_530TH'
      '     FROM ( SELECT ID,             /*'#44060#51064#48264#54840'*/'
      '                   PY_GATAX,       /*'#44553#50668#44049#44540#49464'*/'
      '                   PY_TAX_D,       /*'#44553#50668#49464#50529#44277#51228'*/'
      '                   BNS_GATAX,      /*'#49345#50668#44049#44540#49464'*/'
      '                   BNS_FUND_MN,    /*'#49345#50668#44592#44552#52636#50672'*/'
      '                   PY_GATAX_C,     /*'#44049#44540#49464#51669#49688#50529'*/'
      '                   PY_RES_TAX,     /*'#44553#50668#51452#48124#49464'*/'
      '                   BNS,            /*'#49345#50668#44552'*/'
      '                   SPC_BNS,        /*'#53945#48324#49345#50668#44552'*/'
      '                   PTRAIN_MN,      /*'#52404#47141#45800#47144#48708'*/'
      '                   ATT_ALW,        /*'#51221#44540#49688#45817'*/'
      '                   INCNTIV,        /*'#49457#44284#44553'*/'
      '                   NOREST_ALW,     /*'#50672#50900#52264#49688#45817'*/'
      '                   BNS_GATAX_C,    /*'#49345#50668#44049#44540#49464#51669#49688#50529'*/'
      '                   BNS_RES_TAX,    /*'#49345#50668#51452#48124#49464'*/'
      '                   CASE ISNULL(PY_T_SUM,0) WHEN 0 THEN '#39'N'#39' ELSE'
      '                          (CASE ISNULL(PY_GATAX,0) WHEN 0 THEN'
      
        '                                 (CASE ISNULL(PY_TAX_D,0) WHEN 0' +
        ' THEN '#39'N'#39' ELSE '#39'Y'#39' END) ELSE '#39'Y'#39' END) END   PY_TAX_YN,  /*'#44553#50668#44284#49464#50668#48512 +
        '(Y)*/'
      '                   CASE ISNULL((BNS+SPC_BNS+PTRAIN_MN+'
      
        '                               ATT_ALW+INCNTIV+NOREST_ALW),0) WH' +
        'EN 0 THEN '#39'N'#39' ELSE'
      
        '                               (CASE ISNULL(BNS_GATAX,0) WHEN 0 ' +
        'THEN'
      
        '                                      (CASE ISNULL(BNS_TAX_D,0) ' +
        'WHEN 0 THEN '#39'N'#39' ELSE '#39'Y'#39' END) ELSE '#39'Y'#39' END) END  BNS_TAX_YN, /*'#49345 +
        #50668#44284#49464#50668#48512'(Y)*/'
      '                   CASE SUBSTRING(JOBTYPE1_CD,1,1) WHEN '#39'3'#39' THEN'
      
        '                          (PY_T_SUM - (BNS + SPC_BNS + PTRAIN_MN' +
        ' + ATT_ALW +'
      
        '                                       INCNTIV + NOREST_ALW + AT' +
        'T_ALW)) ELSE'
      
        '                          (PY_T_SUM - (BNS + SPC_BNS + PTRAIN_MN' +
        ' + ATT_ALW +'
      
        '                                       INCNTIV + NOREST_ALW + TV' +
        'AC_BON)) END  WK_COM /*'#54217#44512#49548#46301'*/'
      '              FROM GBMOSALT'
      '             WHERE PY_DT       LIKE '#39'20040105%'#39
      '               AND PY_CD       = ISNULL('#39'1'#39',PY_CD)'
      '               AND HOSPI_CLS   = ISNULL('#39'1'#39',HOSPI_CLS)'
      '               AND JOBTYPE1_CD = ISNULL('#39'4'#39',JOBTYPE1_CD)'
      '               AND (PY_T_SUM > 0)'
      '           )     A,'
      '           (/*'#49548#46301' '#46321#44553' '#48143' '#46321#44553#48324' '#44552#50529' '#44032#51256#50724#44592'*/'
      
        '             SELECT '#39'0000-'#39' || (CASE SIGN(ITM_MN - 1000000) WHEN' +
        ' -1 THEN '#39'0'#39' ELSE '#39#39' END) || CONVERT(CHAR,(ITM_MN / 1000))  GRAD' +
        'E,'
      '                   0               FROM_MN,'
      '                   ITM_MN          TO_MN'
      '              FROM GBPYNMMT'
      '             WHERE ITM_LAR_CD = '#39'E2'#39
      '         /*      AND rownum = 1    */'
      '             UNION'
      '             /*'#45208#47672#51648' '#46321#44553'*/'
      
        '             SELECT  (CASE SIGN(A.ITM_MN - 1000000) WHEN -1 THEN' +
        ' '#39'0'#39' ELSE '#39#39' END) || CONVERT(CHAR,(A.ITM_MN / 1000)) || '#39'-'#39' ||'
      
        '                     (CASE SIGN(B.ITM_MN - 1000000) WHEN -1 THEN' +
        ' '#39'0'#39' ELSE '#39#39' END) || CONVERT(CHAR,(B.ITM_MN / 1000))         GRA' +
        'DE,'
      '                     A.ITM_MN        FROM_MN,'
      '                     B.ITM_MN        TO_MN'
      '              FROM GBPYNMMT A, GBPYNMMT B'
      '             WHERE A.ITM_LAR_CD = '#39'E2'#39
      '               AND B.ITM_LAR_CD = '#39'E2'#39
      '        /*     AND A.ITM_SMA_CD = chr(ascii(B.ITM_SMA_CD)-1) */'
      '             UNION'
      '             /*'#44592#53440' '#46321#44553'*/'
      '             SELECT  '#39#44592'      '#53440#39'  GRADE,'
      '                     8000001         FROM_MN,'
      '                     99999999        TO_MN  ) B'
      '   WHERE  A.WK_COM  >= B.FROM_MN'
      '     AND  A.WK_COM  <  B.TO_MN'
      '   GROUP BY B.GRADE')
    Left = 166
    Top = 40
    object CDSet1GRADE: TStringField
      FieldName = 'GRADE'
      Size = 63
    end
    object CDSet1PY_TAX_Y_CNT: TIntegerField
      FieldName = 'PY_TAX_Y_CNT'
    end
    object CDSet1PY_COM_SUM: TBCDField
      FieldName = 'PY_COM_SUM'
      Precision = 32
      Size = 2
    end
    object CDSet1PY_GATAX_SUM: TBCDField
      FieldName = 'PY_GATAX_SUM'
      Precision = 32
      Size = 2
    end
    object CDSet1PY_RES_TAX_SUM: TBCDField
      FieldName = 'PY_RES_TAX_SUM'
      Precision = 32
      Size = 2
    end
    object CDSet1PY_TAX_N_CNT: TIntegerField
      FieldName = 'PY_TAX_N_CNT'
    end
    object CDSet1PY_TAX_N_MN: TBCDField
      FieldName = 'PY_TAX_N_MN'
      Precision = 32
      Size = 2
    end
    object CDSet1BNS_TAX_Y_CNT: TIntegerField
      FieldName = 'BNS_TAX_Y_CNT'
    end
    object CDSet1BNS_COM_SUM: TBCDField
      FieldName = 'BNS_COM_SUM'
      Precision = 32
      Size = 2
    end
    object CDSet1BNS_GATAX_C_SUM: TBCDField
      FieldName = 'BNS_GATAX_C_SUM'
      Precision = 32
      Size = 2
    end
    object CDSet1BNS_RES_TAX_SUM: TBCDField
      FieldName = 'BNS_RES_TAX_SUM'
      Precision = 32
      Size = 2
    end
    object CDSet1BNS_TAX_N_CNT: TIntegerField
      FieldName = 'BNS_TAX_N_CNT'
    end
    object CDSet1BNS_TAX_N_MN: TBCDField
      FieldName = 'BNS_TAX_N_MN'
      Precision = 32
      Size = 2
    end
    object CDSet1OVER_530TH: TIntegerField
      FieldName = 'OVER_530TH'
    end
  end
end
