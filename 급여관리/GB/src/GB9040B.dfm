object GB9040R: TGB9040R
  Left = 194
  Top = 94
  Width = 1005
  Height = 653
  Caption = 'GB9040R-'#44368#49688#53945#51652#47308' '#49345#51473#54616#54620#49440' '#48143' '#51064#50896#44552#50529' '#50900#48324#53685#44228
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
  OnCloseQuery = FormCloseQuery
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object QuickRep1: TQuickRep
    Tag = 1
    Left = 6
    Top = 2
    Width = 1075
    Height = 806
    Frame.Color = clBlack
    Frame.DrawTop = False
    Frame.DrawBottom = False
    Frame.DrawLeft = False
    Frame.DrawRight = False
    BeforePrint = QuickRep1BeforePrint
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
    Page.PaperSize = Custom
    Page.Values = (
      99.060000000000000000
      2667.000000000000000000
      99.060000000000000000
      3556.000000000000000000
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
      Width = 1015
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
        3356.901041666667000000)
      BandType = rbPageHeader
      object QRShape2: TQRShape
        Left = 370
        Top = 15
        Width = 282
        Height = 30
        Frame.Color = clBlack
        Frame.DrawTop = True
        Frame.DrawBottom = True
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Frame.Style = psDash
        Size.Values = (
          99.218750000000000000
          1223.697916666667000000
          49.609375000000000000
          932.656250000000000000)
        Pen.Width = 5
        Shape = qrsTopAndBottom
        VertAdjust = 0
      end
      object QRLabel14: TQRLabel
        Left = 4
        Top = 4
        Width = 46
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          13.229166666666670000
          13.229166666666670000
          152.135416666666700000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = 'GB9040B'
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
      object QRLabel1: TQRLabel
        Left = 481
        Top = 22
        Width = 161
        Height = 16
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          52.916666666666660000
          1590.807291666667000000
          72.760416666666670000
          532.473958333333400000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #44368#49688#53945#51652#47308' '#50900#48324#53685#44228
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
      object qrlb_YY: TQRLabel
        Left = 377
        Top = 22
        Width = 62
        Height = 16
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          52.916666666666660000
          1246.848958333333000000
          72.760416666666670000
          205.052083333333400000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = True
        Caption = 'qrlb_YY'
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
      object QRLabel64: TQRLabel
        Left = 5
        Top = 57
        Width = 62
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          16.536458333333340000
          188.515625000000000000
          205.052083333333400000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #54637' '#47785' '#49692' :'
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
        Left = 200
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
          661.458333333333400000
          244.739583333333400000
          162.057291666666700000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = True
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
      object QRLabel6: TQRLabel
        Left = 805
        Top = 74
        Width = 73
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          2662.369791666667000000
          244.739583333333400000
          241.432291666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = True
        Caption = #51648#51221#51652#47308#49688#45817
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
      object qrlbTitle: TQRLabel
        Left = 5
        Top = 44
        Width = 62
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          16.536458333333340000
          145.520833333333300000
          205.052083333333400000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = True
        Caption = #51649#51333#54924#44228' :'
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
      object lblTitle: TQRLabel
        Left = 66
        Top = 44
        Width = 52
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          218.281250000000000000
          145.520833333333300000
          171.979166666666700000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = 'lblTitle'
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
      object qrlb_Sequence: TQRLabel
        Left = 66
        Top = 57
        Width = 84
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          218.281250000000000000
          188.515625000000000000
          277.812500000000000000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = True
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
      object QRLabel2: TQRLabel
        Left = 915
        Top = 74
        Width = 85
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          3026.171875000000000000
          244.739583333333400000
          281.119791666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = True
        Caption = #51648#51221#51652#47308#50672#44396#48708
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
        Left = 720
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
          2381.250000000000000000
          244.739583333333400000
          162.057291666666700000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = True
        Caption = #51648#44553#45380#50900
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
        Left = 440
        Top = 74
        Width = 73
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          1455.208333333333000000
          244.739583333333400000
          241.432291666666700000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = True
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
      object QRLabel8: TQRLabel
        Left = 70
        Top = 74
        Width = 50
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          231.510416666666700000
          244.739583333333400000
          165.364583333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = True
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
      object QRLabel9: TQRLabel
        Left = 368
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
          1217.083333333333000000
          244.739583333333400000
          82.682291666666670000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = True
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
      object QRLabel10: TQRLabel
        Left = 558
        Top = 74
        Width = 110
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          1845.468750000000000000
          244.739583333333400000
          363.802083333333400000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = True
        Caption = #54924#44228#45800#50948'('#44540#47924#52376#47749')'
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
        Left = 14
        Top = 74
        Width = 31
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          46.302083333333340000
          244.739583333333400000
          102.526041666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = True
        Caption = #49692' '#48264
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
      object QRShape3: TQRShape
        Left = 0
        Top = 87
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
          287.734375000000000000
          3356.901041666667000000)
        Pen.Width = 3
        Shape = qrsHorLine
        VertAdjust = 0
      end
      object QRShape1: TQRShape
        Left = 0
        Top = 70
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
          231.510416666666700000
          3356.901041666667000000)
        Pen.Width = 3
        Shape = qrsHorLine
        VertAdjust = 0
      end
      object QRLabel5: TQRLabel
        Left = 284
        Top = 74
        Width = 50
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          939.270833333333500000
          244.739583333333400000
          165.364583333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = True
        Caption = #49457'    '#47749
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
        Left = 908
        Top = 41
        Width = 39
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          3003.020833333334000000
          135.598958333333300000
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
      object qrlb_Page: TQRLabel
        Left = 908
        Top = 54
        Width = 39
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          3003.020833333334000000
          178.593750000000000000
          128.984375000000000000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = 'PAGE :'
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
      object QRSysData_Page: TQRSysData
        Left = 946
        Top = 54
        Width = 41
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          3128.697916666667000000
          178.593750000000000000
          135.598958333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        Data = qrsPageNumber
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        FontSize = 10
      end
      object qrlb_Sysdate: TQRLabel
        Left = 946
        Top = 41
        Width = 69
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          3128.697916666667000000
          135.598958333333300000
          228.203125000000000000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = True
        Caption = 'qrlb_Sysdate'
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
    end
    object qrband_summary: TQRBand
      Left = 30
      Top = 169
      Width = 1015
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
        66.145833333333330000
        3356.901041666667000000)
      BandType = rbSummary
      object QRExpr3: TQRExpr
        Left = 770
        Top = 4
        Width = 108
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333330000
          2546.614583333333000000
          13.229166666666670000
          357.187500000000000000)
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
        WordWrap = True
        Expression = 'SUM(CDSet1.PRTRT_ALW)'
        Mask = '#,###'
        FontSize = 10
      end
      object QRLabel67: TQRLabel
        Left = 70
        Top = 4
        Width = 38
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          231.510416666666700000
          13.229166666666670000
          125.677083333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #54633'  '#44228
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
      object QRExpr27: TQRExpr
        Left = 899
        Top = 4
        Width = 101
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333330000
          2973.255208333333000000
          13.229166666666670000
          334.036458333333300000)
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
        WordWrap = True
        Expression = 'SUM(CDSet1.PROF_RSRCH)'
        Mask = '#,###'
        FontSize = 10
      end
      object QRShape7: TQRShape
        Left = 0
        Top = 0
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
          0.000000000000000000
          3356.901041666667000000)
        Pen.Width = 3
        Shape = qrsHorLine
        VertAdjust = 0
      end
      object QRShape8: TQRShape
        Left = 0
        Top = 17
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
          56.223958333333330000
          3356.901041666667000000)
        Pen.Width = 3
        Shape = qrsHorLine
        VertAdjust = 0
      end
    end
    object QRGroup1: TQRGroup
      Left = 30
      Top = 120
      Width = 1015
      Height = 14
      Frame.Color = clBlack
      Frame.DrawTop = False
      Frame.DrawBottom = False
      Frame.DrawLeft = False
      Frame.DrawRight = False
      AlignToBottom = False
      BeforePrint = QRGroup1BeforePrint
      Color = clWhite
      ForceNewColumn = False
      ForceNewPage = True
      Size.Values = (
        46.302083333333330000
        3356.901041666667000000)
      FooterBand = QRBand1
      Master = QuickRep1
      ReprintOnNewPage = False
    end
    object QRBand1: TQRBand
      Left = 30
      Top = 149
      Width = 1015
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
        66.145833333333330000
        3356.901041666667000000)
      BandType = rbGroupFooter
      object QRLabel68: TQRLabel
        Left = 70
        Top = 4
        Width = 58
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          231.510416666666700000
          13.229166666666670000
          191.822916666666700000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = 'SUB-TOTAL'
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
      object QRExpr68: TQRExpr
        Left = 782
        Top = 4
        Width = 96
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333330000
          2586.302083333333000000
          13.229166666666670000
          317.500000000000000000)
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
        ResetAfterPrint = True
        Transparent = False
        WordWrap = True
        Expression = 'SUM(CDSet1.PRTRT_ALW)'
        Mask = '#,###'
        FontSize = 10
      end
      object QRExpr83: TQRExpr
        Left = 905
        Top = 4
        Width = 95
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333330000
          2993.098958333333000000
          13.229166666666670000
          314.192708333333300000)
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
        ResetAfterPrint = True
        Transparent = False
        WordWrap = True
        Expression = 'SUM(CDSet1.PROF_RSRCH)'
        Mask = '#,###'
        FontSize = 10
      end
      object QRShape5: TQRShape
        Left = 0
        Top = 0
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
          0.000000000000000000
          3356.901041666667000000)
        Pen.Width = 3
        Shape = qrsHorLine
        VertAdjust = 0
      end
      object QRShape6: TQRShape
        Left = 0
        Top = 17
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
          56.223958333333330000
          3356.901041666667000000)
        Pen.Width = 3
        Shape = qrsHorLine
        VertAdjust = 0
      end
    end
    object DetailBand1: TQRBand
      Left = 30
      Top = 134
      Width = 1015
      Height = 15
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
        49.609375000000000000
        3356.901041666667000000)
      BandType = rbDetail
      object qrdbtx_Id: TQRDBText
        Left = 209
        Top = 2
        Width = 12
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          691.223958333333400000
          6.614583333333333000
          39.687500000000000000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = True
        Color = clWhite
        DataSet = CDSet1
        DataField = 'ID'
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
      object qrdbtx_Nm: TQRDBText
        Left = 284
        Top = 2
        Width = 12
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          939.270833333333500000
          6.614583333333333000
          39.687500000000000000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = True
        Color = clWhite
        DataSet = CDSet1
        DataField = 'NM'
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
      object QRDBText56: TQRDBText
        Left = 943
        Top = 2
        Width = 57
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          3118.776041666667000000
          6.614583333333333000
          188.515625000000000000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = True
        Color = clWhite
        DataSet = CDSet1
        DataField = 'PROF_RSRCH'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        Mask = '#,###'
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRDBText58: TQRDBText
        Left = 827
        Top = 2
        Width = 51
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          2735.130208333334000000
          6.614583333333333000
          168.671875000000000000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = True
        Color = clWhite
        DataSet = CDSet1
        DataField = 'PRTRT_ALW'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        Mask = '#,###'
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRDBText1: TQRDBText
        Left = 724
        Top = 2
        Width = 29
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          2394.479166666667000000
          6.614583333333333000
          95.911458333333340000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = True
        Color = clWhite
        DataSet = CDSet1
        DataField = 'PY_YM'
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
      object QRDBText2: TQRDBText
        Left = 436
        Top = 2
        Width = 18
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          1441.979166666667000000
          6.614583333333333000
          59.531250000000000000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = True
        Color = clWhite
        DataSet = CDSet1
        DataField = 'SSN'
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
      object QRDBText3: TQRDBText
        Left = 70
        Top = 2
        Width = 84
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333330000
          231.510416666666700000
          6.614583333333333000
          277.812500000000000000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = True
        Color = clWhite
        DataSet = CDSet1
        DataField = 'Lu_JobNm'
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
      object QRDBText4: TQRDBText
        Left = 373
        Top = 2
        Width = 21
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333330000
          1233.619791666667000000
          6.614583333333333000
          69.453125000000000000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = True
        Color = clWhite
        DataSet = CDSet1
        DataField = 'NEW_PYSTEP'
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
      object QRDBText5: TQRDBText
        Left = 558
        Top = 2
        Width = 148
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333330000
          1845.468750000000000000
          6.614583333333333000
          489.479166666666700000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = True
        Color = clWhite
        DataSet = CDSet1
        DataField = 'Lu_CostUntNm'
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
      object QRSysData1: TQRSysData
        Left = 12
        Top = 2
        Width = 32
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333330000
          39.687500000000000000
          6.614583333333333000
          105.833333333333300000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        Data = qrsDetailNo
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        Transparent = False
        FontSize = 10
      end
    end
    object PageFooterBand1: TQRBand
      Left = 30
      Top = 189
      Width = 1015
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
        66.145833333333330000
        3356.901041666667000000)
      BandType = rbPageFooter
      object QRLabel18: TQRLabel
        Left = 5
        Top = 5
        Width = 109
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
      object QRShape4: TQRShape
        Left = 0
        Top = 0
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
          0.000000000000000000
          3356.901041666667000000)
        Pen.Width = 3
        Shape = qrsHorLine
        VertAdjust = 0
      end
    end
  end
  object CDSet1: TADOQuery
    Connection = GBDMS.ADOConnection1
    LockType = ltBatchOptimistic
    Parameters = <>
    SQL.Strings = (
      '  SELECT       A.ID                    ID,'
      '               A.NM                    NM,'
      '               A.SSN                   SSN,'
      '               A.JOBTYPE_CD            JOBTYPE_CD,'
      '               C.CODNAME               JOBTYPE_NM,'
      '               A.JOBTYPE1_CD           JOBTYPE1_CD,'
      '               A.POSRK_CD              POSRK_CD,'
      '               A.NEW_PYSTEP            NEW_PYSTEP,'
      '               A.OLD_PYSTEP            OLD_PYSTEP,'
      '               A.CU_DUTY_CD            CU_DUTY_CD,'
      '               A.COST_UNT_CD           COST_UNT_CD,'
      '               A.IN_HOSPI_DT           IN_HOSPI_DT,'
      '               A.RET_DT                RET_DT,'
      '               A.SERIALNO              SERIALNO,'
      '               A.DEPT_NM               DEPT_NM,'
      '               B.PY_YM                 PY_YM,'
      '               B.PYMT_HUND             PYMT_HUND,'
      '               B.PYMT_BON              PYMT_BON,'
      '               B.DUTY_ALW              DUTY_ALW,'
      '               B.JOB_ALW               JOB_ALW,'
      '               B.TRT_ALW               TRT_ALW,'
      '               B.PRTRT_ALW             PRTRT_ALW,'
      '               B.TECH_ALW              TECH_ALW,'
      '               B.MNTR_ALW              MNTR_ALW,'
      '               B.SPEC_ALW              SPEC_ALW,'
      '               B.AUDT_ALW              AUDT_ALW,'
      '               B.SEC_ALW               SEC_ALW,'
      '               B.LDR_ALW               LDR_ALW,'
      '               B.FXMN_ALW              FXMN_ALW,'
      '               B.LTERM_ALW             LTERM_ALW,'
      '               B.LVSPRT_ALW            LVSPRT_ALW,'
      '               B.MEAL_SPRT_M           MEAL_SPRT_M,'
      '               B.TRAF_SPRT_M           TRAF_SPRT_M,'
      '               B.FAMLY_ALW             FAMLY_ALW,'
      '               B.DNGR_ALW              DNGR_ALW,'
      '               B.DWOO_ALW              DWOO_ALW,'
      '               B.OTH1_ALW              OTH1_ALW,'
      '               B.OTH2_ALW              OTH2_ALW,'
      '               B.OTH3_ALW              OTH3_ALW,'
      '               B.OTHER_PY1             OTHER_PY1,'
      '               B.OTHER_PY2             OTHER_PY2,'
      '               B.TEEN_FEE              TEEN_FEE,'
      '               B.UNIV_SPRT             UNIV_SPRT,'
      '               B.PRMT_ALW              PRMT_ALW,'
      '               B.HOLI_ALW              HOLI_ALW,'
      '               B.OT_ALW                OT_ALW,'
      '               B.NGT_ALW               NGT_ALW,'
      '               B.NNGT_ALW              NNGT_ALW,'
      '               B.PTM_PTMPY             PTM_PTMPY,'
      '               B.PTM_OTPY              PTM_OTPY,'
      '               B.BNS                   BNS,'
      '               B.SPC_BNS               SPC_BNS,'
      '               B.PTRAIN_MN             PTRAIN_MN,'
      '               B.ATT_ALW               ATT_ALW,'
      '               B.INCNTIV               INCNTIV,'
      '               B.NOREST_ALW            NOREST_ALW,'
      '               B.PY_GATAX              PY_GATAX,'
      '               B.PY_TAX_D              PY_TAX_D,'
      '               B.PY_FUND_MN            PY_FUND_MN,'
      '               B.PY_GATAX_C            PY_GATAX_C,'
      '               B.PY_RES_TAX            PY_RES_TAX,'
      '               B.BNS_GATAX             BNS_GATAX,'
      '               B.BNS_TAX_D             BNS_TAX_D,'
      '               B.BNS_FUND_MN           BNS_FUND_MN,'
      '               B.BNS_GATAX_C           BNS_GATAX_C,'
      '               B.BNS_RES_TAX           BNS_RES_TAX,'
      '               B.JAEH_SVG              JAEH_SVG,'
      '               B.WKER_SVG              WKER_SVG,'
      '               B.RURAL_TAX             RURAL_TAX,'
      '               B.EXEMPT                EXEMPT,'
      '               B.TEACH_MN              TEACH_MN,'
      '               B.TEACH_LND             TEACH_LND,'
      '               B.NPEN_MONY             NPEN_MONY,'
      '               B.CAREINS_MN            CAREINS_MN,'
      '               B.VILBNK_RPY            VILBNK_RPY,'
      '               B.UNFEE_DED             UNFEE_DED,'
      '               B.DON_DED               DON_DED,'
      '               B.LFUND_DED             LFUND_DED,'
      '               B.ASCN_DED              ASCN_DED,'
      '               B.HAMSU_DED             HAMSU_DED,'
      '               B.PARKI_DED             PARKI_DED,'
      '               B.BNKLN_DED             BNKLN_DED,'
      '               B.DONAT_MONY            DONAT_MONY,'
      '               B.OTH_TENNIS            OTH_TENNIS,'
      '               B.OTH_DR                OTH_DR,'
      '               B.OTH_INLAB             OTH_INLAB,'
      '               B.OTH_D_MN1             OTH_D_MN1,'
      '               B.OTH_D_MN2             OTH_D_MN2,'
      '               B.DEPOSIT               DEPOSIT,'
      '               B.BOOK_MAGA             BOOK_MAGA,'
      '               B.EMP_INS               EMP_INS,'
      '               B.INDI_INS              INDI_INS,'
      '               B.D_MONY_SUM            D_MONY_SUM,'
      '               B.PY_T_SUM              PY_T_SUM,'
      '               B.NETINCOM              NETINCOM,'
      '               B.CREDIT_FS             CREDIT_FS,'
      '               B.ONWTCH_MN             ONWTCH_MN,'
      '               B.TVAC_BON              TVAC_BON,'
      '               B.RSRCH_ALW             RSRCH_ALW,'
      '               B.NT_TEACH_S            NT_TEACH_S,'
      '               B.FX_EDU_S              FX_EDU_S,'
      '               B.TEXT_RSRCH            TEXT_RSRCH,'
      '               B.PROF_RSRCH            PROF_RSRCH,'
      '               B.PROF_DENBN            PROF_DENBN,'
      '               B.TVAC_WKALW            TVAC_WKALW,'
      '               B.SP_C_ALW              SP_C_ALW,'
      '               B.SP_P_ALW              SP_P_ALW,'
      '               B.SP_E_ALW              SP_E_ALW,'
      '               B.NORMAL_SAL            NORMAL_SAL'
      '  FROM    ( /*'#44553#50668#44592#48376#51221#48372' TABLE'#50640#49436' '#44060#51064#51221#48372' '#44032#51256#50724#44592'*/'
      '          SELECT  A.ID                    ID,'
      '                  A.NM                    NM,'
      '                  A.SSN                   SSN,'
      '                  A.JOBTYPE_CD            JOBTYPE_CD,'
      '                  A.JOBTYPE1_CD           JOBTYPE1_CD,'
      '                  A.POSRK_CD              POSRK_CD,'
      '                  A.NEW_PYSTEP            NEW_PYSTEP,'
      '                  A.OLD_PYSTEP            OLD_PYSTEP,'
      '                  A.CU_DUTY_CD            CU_DUTY_CD,'
      '                  A.COST_UNT_CD           COST_UNT_CD,'
      '                  A.IN_HOSPI_DT           IN_HOSPI_DT,'
      '                  A.RET_DT                RET_DT,'
      '                  B.SERIALNO              SERIALNO,'
      '                  B.DEPT_NM               DEPT_NM'
      '          FROM  GBSALBCT A, CCDEPART B'
      '          WHERE A.JOBTYPE1_CD = ISNULL('#39'3'#39',A.JOBTYPE1_CD)'
      '          AND   A.COST_UNT_CD *= B.DEPT_CD  ) A,'
      '          ( /*'#50900#48324#44553#50668' TABLE'#50640#49436' '#44552#50529' '#44032#51256#50724#44592'*/'
      '          SELECT  SUBSTRING(PY_DT,1,6)    PY_YM,'
      '                  ID                      ID,'
      '                  SUM(PYMT_HUND)          PYMT_HUND,'
      '                  SUM(PYMT_BON)           PYMT_BON,'
      '                  SUM(DUTY_ALW)           DUTY_ALW,'
      '                  SUM(JOB_ALW)            JOB_ALW,'
      '                  SUM(TRT_ALW)            TRT_ALW,'
      '                  SUM(PRTRT_ALW)          PRTRT_ALW,'
      '                  SUM(TECH_ALW)           TECH_ALW,'
      '                  SUM(MNTR_ALW)           MNTR_ALW,'
      '                  SUM(SPEC_ALW)           SPEC_ALW,'
      '                  SUM(AUDT_ALW)           AUDT_ALW,'
      '                  SUM(SEC_ALW)            SEC_ALW,'
      '                  SUM(LDR_ALW)            LDR_ALW,'
      '                  SUM(FXMN_ALW)           FXMN_ALW,'
      '                  SUM(LTERM_ALW)          LTERM_ALW,'
      '                  SUM(LVSPRT_ALW)         LVSPRT_ALW,'
      '                  SUM(MEAL_SPRT_M)        MEAL_SPRT_M,'
      '                  SUM(TRAF_SPRT_M)        TRAF_SPRT_M,'
      '                  SUM(FAMLY_ALW)          FAMLY_ALW,'
      '                  SUM(DNGR_ALW)           DNGR_ALW,'
      '                  SUM(DWOO_ALW)           DWOO_ALW,'
      '                  SUM(OTH1_ALW)           OTH1_ALW,'
      '                  SUM(OTH2_ALW)           OTH2_ALW,'
      '                  SUM(OTH3_ALW)           OTH3_ALW,'
      '                  SUM(OTHER_PY1)          OTHER_PY1,'
      '                  SUM(OTHER_PY2)          OTHER_PY2,'
      '                  SUM(TEEN_FEE)           TEEN_FEE,'
      '                  SUM(UNIV_SPRT)          UNIV_SPRT,'
      '                  SUM(PRMT_ALW)           PRMT_ALW,'
      '                  SUM(HOLI_ALW)           HOLI_ALW,'
      '                  SUM(OT_ALW)             OT_ALW,'
      '                  SUM(NGT_ALW)            NGT_ALW,'
      '                  SUM(NNGT_ALW)           NNGT_ALW,'
      '                  SUM(PTM_PTMPY)          PTM_PTMPY,'
      '                  SUM(PTM_OTPY)           PTM_OTPY,'
      '                  SUM(BNS)                BNS,'
      '                  SUM(SPC_BNS)            SPC_BNS,'
      '                  SUM(PTRAIN_MN)          PTRAIN_MN,'
      '                  SUM(ATT_ALW)            ATT_ALW,'
      '                  SUM(INCNTIV)            INCNTIV,'
      '                  SUM(NOREST_ALW)         NOREST_ALW,'
      '                  SUM(PY_GATAX)           PY_GATAX,'
      '                  SUM(PY_TAX_D)           PY_TAX_D,'
      '                  SUM(PY_FUND_MN)         PY_FUND_MN,'
      '                  SUM(PY_GATAX_C)         PY_GATAX_C,'
      '                  SUM(PY_RES_TAX)         PY_RES_TAX,'
      '                  SUM(BNS_GATAX)          BNS_GATAX,'
      '                  SUM(BNS_TAX_D)          BNS_TAX_D,'
      '                  SUM(BNS_FUND_MN)        BNS_FUND_MN,'
      '                  SUM(BNS_GATAX_C)        BNS_GATAX_C,'
      '                  SUM(BNS_RES_TAX)        BNS_RES_TAX,'
      '                  SUM(JAEH_SVG)           JAEH_SVG,'
      '                  SUM(WKER_SVG)           WKER_SVG,'
      '                  SUM(RURAL_TAX)          RURAL_TAX,'
      '                  SUM(EXEMPT)             EXEMPT,'
      '                  SUM(TEACH_MN)           TEACH_MN,'
      '                  SUM(TEACH_LND)          TEACH_LND,'
      '                  SUM(NPEN_MONY)          NPEN_MONY,'
      '                  SUM(CAREINS_MN)         CAREINS_MN,'
      '                  SUM(VILBNK_RPY)         VILBNK_RPY,'
      '                  SUM(UNFEE_DED)          UNFEE_DED,'
      '                  SUM(DON_DED)            DON_DED,'
      '                  SUM(LFUND_DED)          LFUND_DED,'
      '                  SUM(ASCN_DED)           ASCN_DED,'
      '                  SUM(HAMSU_DED)          HAMSU_DED,'
      '                  SUM(PARKI_DED)          PARKI_DED,'
      '                  SUM(BNKLN_DED)          BNKLN_DED,'
      '                  SUM(DONAT_MONY)         DONAT_MONY,'
      '                  SUM(OTH_TENNIS)         OTH_TENNIS,'
      '                  SUM(OTH_DR)             OTH_DR,'
      '                  SUM(OTH_INLAB)          OTH_INLAB,'
      '                  SUM(OTH_D_MN1)          OTH_D_MN1,'
      '                  SUM(OTH_D_MN2)          OTH_D_MN2,'
      '                  SUM(DEPOSIT)            DEPOSIT,'
      '                  SUM(BOOK_MAGA)          BOOK_MAGA,'
      '                  SUM(EMP_INS)            EMP_INS,'
      '                  SUM(INDI_INS)           INDI_INS,'
      '                  SUM(D_MONY_SUM)         D_MONY_SUM,'
      '                  SUM(PY_T_SUM)           PY_T_SUM,'
      '                  SUM(NETINCOM)           NETINCOM,'
      '                  SUM(CREDIT_FS)          CREDIT_FS,'
      '                  SUM(ONWTCH_MN)          ONWTCH_MN,'
      '                  SUM(TVAC_BON)           TVAC_BON,'
      '                  SUM(RSRCH_ALW)          RSRCH_ALW,'
      '                  SUM(NT_TEACH_S)         NT_TEACH_S,'
      '                  SUM(FX_EDU_S)           FX_EDU_S,'
      '                  SUM(TEXT_RSRCH)         TEXT_RSRCH,'
      '                  SUM(PROF_RSRCH)         PROF_RSRCH,'
      '                  SUM(PROF_DENBN)         PROF_DENBN,'
      '                  SUM(TVAC_WKALW)         TVAC_WKALW,'
      '                  SUM(SP_C_ALW)           SP_C_ALW,'
      '                  SUM(SP_P_ALW)           SP_P_ALW,'
      '                  SUM(SP_E_ALW)           SP_E_ALW,'
      '                  SUM(NORMAL_SAL)         NORMAL_SAL'
      '          FROM GBMOSALT'
      '          WHERE PY_DT  LIKE '#39'2004%'#39
      '          AND   JOBTYPE1_CD = ISNULL('#39'3'#39',JOBTYPE1_CD)'
      '          GROUP BY SUBSTRING(PY_DT,1,6), ID) B, CCCODEST C'
      '  WHERE A.ID = B.ID'
      '    AND C.CODEGUBN   = '#39'005'#39
      '    AND A.JOBTYPE_CD = C.CCD'
      '  ORDER BY A.JOBTYPE_CD, A.ID')
    Left = 300
    Top = 24
    object CDSet1Lu_CostUntNm: TStringField
      FieldKind = fkLookup
      FieldName = 'Lu_CostUntNm'
      LookupDataSet = GBDMS.CDSet098
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'COST_UNT_CD'
      Lookup = True
    end
    object CDSet1Lu_JobNm: TStringField
      FieldKind = fkLookup
      FieldName = 'Lu_JobNm'
      LookupDataSet = GBDMS.CDSet005
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'JOBTYPE_CD'
      Lookup = True
    end
    object CDSet1ID: TStringField
      FieldName = 'ID'
      Size = 5
    end
    object CDSet1NM: TStringField
      FieldName = 'NM'
    end
    object CDSet1SSN: TStringField
      FieldName = 'SSN'
      Size = 13
    end
    object CDSet1JOBTYPE_CD: TStringField
      FieldName = 'JOBTYPE_CD'
      Size = 4
    end
    object CDSet1JOBTYPE_NM: TStringField
      FieldName = 'JOBTYPE_NM'
      Size = 100
    end
    object CDSet1JOBTYPE1_CD: TStringField
      FieldName = 'JOBTYPE1_CD'
      Size = 5
    end
    object CDSet1POSRK_CD: TStringField
      FieldName = 'POSRK_CD'
      Size = 4
    end
    object CDSet1NEW_PYSTEP: TStringField
      FieldName = 'NEW_PYSTEP'
      Size = 2
    end
    object CDSet1OLD_PYSTEP: TStringField
      FieldName = 'OLD_PYSTEP'
      Size = 2
    end
    object CDSet1CU_DUTY_CD: TStringField
      FieldName = 'CU_DUTY_CD'
      Size = 4
    end
    object CDSet1COST_UNT_CD: TStringField
      FieldName = 'COST_UNT_CD'
      Size = 5
    end
    object CDSet1IN_HOSPI_DT: TStringField
      FieldName = 'IN_HOSPI_DT'
      Size = 8
    end
    object CDSet1RET_DT: TStringField
      FieldName = 'RET_DT'
      Size = 8
    end
    object CDSet1SERIALNO: TBCDField
      FieldName = 'SERIALNO'
      Precision = 12
      Size = 0
    end
    object CDSet1DEPT_NM: TStringField
      FieldName = 'DEPT_NM'
    end
    object CDSet1PY_YM: TStringField
      FieldName = 'PY_YM'
      Size = 6
    end
    object CDSet1PYMT_HUND: TBCDField
      FieldName = 'PYMT_HUND'
      Precision = 32
      Size = 2
    end
    object CDSet1PYMT_BON: TBCDField
      FieldName = 'PYMT_BON'
      Precision = 32
      Size = 2
    end
    object CDSet1DUTY_ALW: TBCDField
      FieldName = 'DUTY_ALW'
      Precision = 32
      Size = 2
    end
    object CDSet1JOB_ALW: TBCDField
      FieldName = 'JOB_ALW'
      Precision = 32
      Size = 2
    end
    object CDSet1TRT_ALW: TBCDField
      FieldName = 'TRT_ALW'
      Precision = 32
      Size = 2
    end
    object CDSet1PRTRT_ALW: TBCDField
      FieldName = 'PRTRT_ALW'
      Precision = 32
      Size = 2
    end
    object CDSet1TECH_ALW: TBCDField
      FieldName = 'TECH_ALW'
      Precision = 32
      Size = 2
    end
    object CDSet1MNTR_ALW: TBCDField
      FieldName = 'MNTR_ALW'
      Precision = 32
      Size = 2
    end
    object CDSet1SPEC_ALW: TBCDField
      FieldName = 'SPEC_ALW'
      Precision = 32
      Size = 2
    end
    object CDSet1AUDT_ALW: TBCDField
      FieldName = 'AUDT_ALW'
      Precision = 32
      Size = 2
    end
    object CDSet1SEC_ALW: TBCDField
      FieldName = 'SEC_ALW'
      Precision = 32
      Size = 2
    end
    object CDSet1LDR_ALW: TBCDField
      FieldName = 'LDR_ALW'
      Precision = 32
      Size = 2
    end
    object CDSet1FXMN_ALW: TBCDField
      FieldName = 'FXMN_ALW'
      Precision = 32
      Size = 2
    end
    object CDSet1LTERM_ALW: TBCDField
      FieldName = 'LTERM_ALW'
      Precision = 32
      Size = 2
    end
    object CDSet1LVSPRT_ALW: TBCDField
      FieldName = 'LVSPRT_ALW'
      Precision = 32
      Size = 2
    end
    object CDSet1MEAL_SPRT_M: TBCDField
      FieldName = 'MEAL_SPRT_M'
      Precision = 32
      Size = 2
    end
    object CDSet1TRAF_SPRT_M: TBCDField
      FieldName = 'TRAF_SPRT_M'
      Precision = 32
      Size = 2
    end
    object CDSet1FAMLY_ALW: TBCDField
      FieldName = 'FAMLY_ALW'
      Precision = 32
      Size = 2
    end
    object CDSet1DNGR_ALW: TBCDField
      FieldName = 'DNGR_ALW'
      Precision = 32
      Size = 2
    end
    object CDSet1DWOO_ALW: TBCDField
      FieldName = 'DWOO_ALW'
      Precision = 32
      Size = 2
    end
    object CDSet1OTH1_ALW: TBCDField
      FieldName = 'OTH1_ALW'
      Precision = 32
      Size = 2
    end
    object CDSet1OTH2_ALW: TBCDField
      FieldName = 'OTH2_ALW'
      Precision = 32
      Size = 2
    end
    object CDSet1OTH3_ALW: TBCDField
      FieldName = 'OTH3_ALW'
      Precision = 32
      Size = 2
    end
    object CDSet1OTHER_PY1: TBCDField
      FieldName = 'OTHER_PY1'
      Precision = 32
      Size = 2
    end
    object CDSet1OTHER_PY2: TBCDField
      FieldName = 'OTHER_PY2'
      Precision = 32
      Size = 2
    end
    object CDSet1TEEN_FEE: TBCDField
      FieldName = 'TEEN_FEE'
      Precision = 32
      Size = 2
    end
    object CDSet1UNIV_SPRT: TBCDField
      FieldName = 'UNIV_SPRT'
      Precision = 32
      Size = 2
    end
    object CDSet1PRMT_ALW: TBCDField
      FieldName = 'PRMT_ALW'
      Precision = 32
      Size = 2
    end
    object CDSet1HOLI_ALW: TBCDField
      FieldName = 'HOLI_ALW'
      Precision = 32
      Size = 2
    end
    object CDSet1OT_ALW: TBCDField
      FieldName = 'OT_ALW'
      Precision = 32
      Size = 2
    end
    object CDSet1NGT_ALW: TBCDField
      FieldName = 'NGT_ALW'
      Precision = 32
      Size = 2
    end
    object CDSet1NNGT_ALW: TBCDField
      FieldName = 'NNGT_ALW'
      Precision = 32
      Size = 2
    end
    object CDSet1PTM_PTMPY: TBCDField
      FieldName = 'PTM_PTMPY'
      Precision = 32
      Size = 2
    end
    object CDSet1PTM_OTPY: TBCDField
      FieldName = 'PTM_OTPY'
      Precision = 32
      Size = 2
    end
    object CDSet1BNS: TBCDField
      FieldName = 'BNS'
      Precision = 32
      Size = 2
    end
    object CDSet1SPC_BNS: TBCDField
      FieldName = 'SPC_BNS'
      Precision = 32
      Size = 2
    end
    object CDSet1PTRAIN_MN: TBCDField
      FieldName = 'PTRAIN_MN'
      Precision = 32
      Size = 2
    end
    object CDSet1ATT_ALW: TBCDField
      FieldName = 'ATT_ALW'
      Precision = 32
      Size = 2
    end
    object CDSet1INCNTIV: TBCDField
      FieldName = 'INCNTIV'
      Precision = 32
      Size = 2
    end
    object CDSet1NOREST_ALW: TBCDField
      FieldName = 'NOREST_ALW'
      Precision = 32
      Size = 2
    end
    object CDSet1PY_GATAX: TBCDField
      FieldName = 'PY_GATAX'
      Precision = 32
      Size = 2
    end
    object CDSet1PY_TAX_D: TBCDField
      FieldName = 'PY_TAX_D'
      Precision = 32
      Size = 2
    end
    object CDSet1PY_FUND_MN: TBCDField
      FieldName = 'PY_FUND_MN'
      Precision = 32
      Size = 2
    end
    object CDSet1PY_GATAX_C: TBCDField
      FieldName = 'PY_GATAX_C'
      Precision = 32
      Size = 2
    end
    object CDSet1PY_RES_TAX: TBCDField
      FieldName = 'PY_RES_TAX'
      Precision = 32
      Size = 2
    end
    object CDSet1BNS_GATAX: TBCDField
      FieldName = 'BNS_GATAX'
      Precision = 32
      Size = 2
    end
    object CDSet1BNS_TAX_D: TBCDField
      FieldName = 'BNS_TAX_D'
      Precision = 32
      Size = 2
    end
    object CDSet1BNS_FUND_MN: TBCDField
      FieldName = 'BNS_FUND_MN'
      Precision = 32
      Size = 2
    end
    object CDSet1BNS_GATAX_C: TBCDField
      FieldName = 'BNS_GATAX_C'
      Precision = 32
      Size = 2
    end
    object CDSet1BNS_RES_TAX: TBCDField
      FieldName = 'BNS_RES_TAX'
      Precision = 32
      Size = 2
    end
    object CDSet1JAEH_SVG: TBCDField
      FieldName = 'JAEH_SVG'
      Precision = 32
      Size = 2
    end
    object CDSet1WKER_SVG: TBCDField
      FieldName = 'WKER_SVG'
      Precision = 32
      Size = 2
    end
    object CDSet1RURAL_TAX: TBCDField
      FieldName = 'RURAL_TAX'
      Precision = 32
      Size = 2
    end
    object CDSet1EXEMPT: TBCDField
      FieldName = 'EXEMPT'
      Precision = 32
      Size = 2
    end
    object CDSet1TEACH_MN: TBCDField
      FieldName = 'TEACH_MN'
      Precision = 32
      Size = 2
    end
    object CDSet1TEACH_LND: TBCDField
      FieldName = 'TEACH_LND'
      Precision = 32
      Size = 2
    end
    object CDSet1NPEN_MONY: TBCDField
      FieldName = 'NPEN_MONY'
      Precision = 32
      Size = 2
    end
    object CDSet1CAREINS_MN: TBCDField
      FieldName = 'CAREINS_MN'
      Precision = 32
      Size = 2
    end
    object CDSet1VILBNK_RPY: TBCDField
      FieldName = 'VILBNK_RPY'
      Precision = 32
      Size = 0
    end
    object CDSet1UNFEE_DED: TBCDField
      FieldName = 'UNFEE_DED'
      Precision = 32
      Size = 2
    end
    object CDSet1DON_DED: TBCDField
      FieldName = 'DON_DED'
      Precision = 32
      Size = 2
    end
    object CDSet1LFUND_DED: TBCDField
      FieldName = 'LFUND_DED'
      Precision = 32
      Size = 2
    end
    object CDSet1ASCN_DED: TBCDField
      FieldName = 'ASCN_DED'
      Precision = 32
      Size = 2
    end
    object CDSet1HAMSU_DED: TBCDField
      FieldName = 'HAMSU_DED'
      Precision = 32
      Size = 2
    end
    object CDSet1PARKI_DED: TBCDField
      FieldName = 'PARKI_DED'
      Precision = 32
      Size = 2
    end
    object CDSet1BNKLN_DED: TBCDField
      FieldName = 'BNKLN_DED'
      Precision = 32
      Size = 2
    end
    object CDSet1DONAT_MONY: TBCDField
      FieldName = 'DONAT_MONY'
      Precision = 32
      Size = 2
    end
    object CDSet1OTH_TENNIS: TBCDField
      FieldName = 'OTH_TENNIS'
      Precision = 32
      Size = 2
    end
    object CDSet1OTH_DR: TBCDField
      FieldName = 'OTH_DR'
      Precision = 32
      Size = 2
    end
    object CDSet1OTH_INLAB: TBCDField
      FieldName = 'OTH_INLAB'
      Precision = 32
      Size = 2
    end
    object CDSet1OTH_D_MN1: TBCDField
      FieldName = 'OTH_D_MN1'
      Precision = 32
      Size = 2
    end
    object CDSet1OTH_D_MN2: TBCDField
      FieldName = 'OTH_D_MN2'
      Precision = 32
      Size = 2
    end
    object CDSet1DEPOSIT: TBCDField
      FieldName = 'DEPOSIT'
      Precision = 32
      Size = 2
    end
    object CDSet1BOOK_MAGA: TBCDField
      FieldName = 'BOOK_MAGA'
      Precision = 32
      Size = 2
    end
    object CDSet1EMP_INS: TBCDField
      FieldName = 'EMP_INS'
      Precision = 32
      Size = 2
    end
    object CDSet1INDI_INS: TBCDField
      FieldName = 'INDI_INS'
      Precision = 32
      Size = 2
    end
    object CDSet1D_MONY_SUM: TBCDField
      FieldName = 'D_MONY_SUM'
      Precision = 32
      Size = 2
    end
    object CDSet1PY_T_SUM: TBCDField
      FieldName = 'PY_T_SUM'
      Precision = 32
      Size = 2
    end
    object CDSet1NETINCOM: TBCDField
      FieldName = 'NETINCOM'
      Precision = 32
      Size = 2
    end
    object CDSet1CREDIT_FS: TBCDField
      FieldName = 'CREDIT_FS'
      Precision = 32
      Size = 2
    end
    object CDSet1ONWTCH_MN: TBCDField
      FieldName = 'ONWTCH_MN'
      Precision = 32
      Size = 2
    end
    object CDSet1TVAC_BON: TBCDField
      FieldName = 'TVAC_BON'
      Precision = 32
      Size = 2
    end
    object CDSet1RSRCH_ALW: TBCDField
      FieldName = 'RSRCH_ALW'
      Precision = 32
      Size = 2
    end
    object CDSet1NT_TEACH_S: TBCDField
      FieldName = 'NT_TEACH_S'
      Precision = 32
      Size = 2
    end
    object CDSet1FX_EDU_S: TBCDField
      FieldName = 'FX_EDU_S'
      Precision = 32
      Size = 2
    end
    object CDSet1TEXT_RSRCH: TBCDField
      FieldName = 'TEXT_RSRCH'
      Precision = 32
      Size = 2
    end
    object CDSet1PROF_RSRCH: TBCDField
      FieldName = 'PROF_RSRCH'
      Precision = 32
      Size = 2
    end
    object CDSet1PROF_DENBN: TBCDField
      FieldName = 'PROF_DENBN'
      Precision = 32
      Size = 2
    end
    object CDSet1TVAC_WKALW: TBCDField
      FieldName = 'TVAC_WKALW'
      Precision = 32
      Size = 2
    end
    object CDSet1SP_C_ALW: TBCDField
      FieldName = 'SP_C_ALW'
      Precision = 32
      Size = 2
    end
    object CDSet1SP_P_ALW: TBCDField
      FieldName = 'SP_P_ALW'
      Precision = 32
      Size = 2
    end
    object CDSet1SP_E_ALW: TBCDField
      FieldName = 'SP_E_ALW'
      Precision = 32
      Size = 2
    end
    object CDSet1NORMAL_SAL: TBCDField
      FieldName = 'NORMAL_SAL'
      Precision = 32
      Size = 2
    end
  end
end
