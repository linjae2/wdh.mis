object GB2511_1R: TGB2511_1R
  Left = 221
  Top = 243
  Width = 1222
  Height = 691
  Caption = 'GB2511R-'#44553#50668#47749#49464#49436
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = True
  Scaled = False
  OnClose = FormClose
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object QuickRep1: TQuickRep
    Tag = 1
    Left = 8
    Top = 5
    Width = 1123
    Height = 794
    Frame.Color = clBlack
    Frame.DrawTop = False
    Frame.DrawBottom = False
    Frame.DrawLeft = False
    Frame.DrawRight = False
    BeforePrint = QuickRep1BeforePrint
    DataSet = CDSet2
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
      76.200000000000000000
      2100.000000000000000000
      76.200000000000000000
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
    Units = Native
    Zoom = 100
    PrevFormStyle = fsNormal
    PreviewInitialState = wsNormal
    object QRBand4: TQRBand
      Left = 38
      Top = 162
      Width = 1047
      Height = 49
      Frame.Color = clBlack
      Frame.DrawTop = True
      Frame.DrawBottom = True
      Frame.DrawLeft = True
      Frame.DrawRight = True
      AlignToBottom = False
      Color = clWhite
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = #44404#47548#52404
      Font.Style = []
      ForceNewColumn = False
      ForceNewPage = False
      ParentFont = False
      Size.Values = (
        129.645833333333300000
        2770.187500000000000000)
      BandType = rbDetail
      object QRDBText3: TQRDBText
        Left = 301
        Top = 33
        Width = 78
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          796.395833333333400000
          87.312500000000000000
          206.375000000000000000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet2
        DataField = 'WFARE_ALW'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548#52404
        Font.Style = []
        Mask = '#,###'
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object QRDBText5: TQRDBText
        Left = 218
        Top = 33
        Width = 78
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          576.791666666666800000
          87.312500000000000000
          206.375000000000000000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet2
        DataField = 'SDAY_ALW'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548#52404
        Font.Style = []
        Mask = '#,###'
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object QRDBText10: TQRDBText
        Left = 467
        Top = 17
        Width = 78
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          1235.604166666667000000
          44.979166666666670000
          206.375000000000000000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet2
        DataField = 'NOREST_ALW'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548#52404
        Font.Style = []
        Mask = '#,###'
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object QRDBText14: TQRDBText
        Left = 135
        Top = 33
        Width = 78
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          357.187500000000000000
          87.312500000000000000
          206.375000000000000000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet2
        DataField = 'OTH5_ALW'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548#52404
        Font.Style = []
        Mask = '#,###'
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object QRDBText15: TQRDBText
        Left = 301
        Top = 17
        Width = 78
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          796.395833333333400000
          44.979166666666670000
          206.375000000000000000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet2
        DataField = 'HOLI_ALW'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548#52404
        Font.Style = []
        Mask = '#,###'
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object QRDBText17: TQRDBText
        Left = 467
        Top = 2
        Width = 78
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          1235.604166666667000000
          5.291666666666667000
          206.375000000000000000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet2
        DataField = 'PTM_PTMPY'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548#52404
        Font.Style = []
        Mask = '#,###'
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object QRDBText22: TQRDBText
        Left = 135
        Top = 17
        Width = 78
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          357.187500000000000000
          44.979166666666670000
          206.375000000000000000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet2
        DataField = 'DUTY_ALW'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548#52404
        Font.Style = []
        Mask = '#,###'
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object QRDBText25: TQRDBText
        Left = 301
        Top = 2
        Width = 78
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          796.395833333333400000
          5.291666666666667000
          206.375000000000000000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet2
        DataField = 'OT_ALW'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548#52404
        Font.Style = []
        Mask = '#,###'
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object QRDBText37: TQRDBText
        Left = 3
        Top = 2
        Width = 62
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          7.937500000000000000
          5.291666666666667000
          164.041666666666700000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet2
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
      object QRShape7: TQRShape
        Left = 0
        Top = 15
        Width = 1045
        Height = 1
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          2.645833333333333000
          0.000000000000000000
          39.687500000000000000
          2764.895833333333000000)
        Shape = qrsHorLine
        VertAdjust = 0
      end
      object QRDBText38: TQRDBText
        Left = 384
        Top = 17
        Width = 78
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          1016.000000000000000000
          44.979166666666670000
          206.375000000000000000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet2
        DataField = 'BNS_ALW'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548#52404
        Font.Style = []
        Mask = '#,###'
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object QRDBText40: TQRDBText
        Left = 384
        Top = 2
        Width = 78
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          1016.000000000000000000
          5.291666666666667000
          206.375000000000000000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet2
        DataField = 'FAMLY_ALW'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548#52404
        Font.Style = []
        Mask = '#,###'
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object QRDBText1: TQRDBText
        Left = 135
        Top = 2
        Width = 78
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          357.187500000000000000
          5.291666666666667000
          206.375000000000000000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet2
        DataField = 'PYMT_BON'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548#52404
        Font.Style = []
        Mask = '#,###'
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object QRDBText11: TQRDBText
        Left = 218
        Top = 2
        Width = 78
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          576.791666666666800000
          5.291666666666667000
          206.375000000000000000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet2
        DataField = 'BNS'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548#52404
        Font.Style = []
        Mask = '#,###'
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object QRDBText44: TQRDBText
        Left = 717
        Top = 17
        Width = 78
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          1897.062500000000000000
          44.979166666666670000
          206.375000000000000000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet2
        DataField = 'OTH_D_MN2'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548#52404
        Font.Style = []
        Mask = '-#,###'
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object QRDBText45: TQRDBText
        Left = 717
        Top = 2
        Width = 78
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          1897.062500000000000000
          5.291666666666667000
          206.375000000000000000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet2
        DataField = 'NPEN_MONY'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548#52404
        Font.Style = []
        Mask = '#,###'
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object QRDBText47: TQRDBText
        Left = 883
        Top = 33
        Width = 78
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          2336.270833333333000000
          87.312500000000000000
          206.375000000000000000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet2
        DataField = 'Calc_RES_TAX'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548#52404
        Font.Style = []
        Mask = '#,###'
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object QRDBText49: TQRDBText
        Left = 883
        Top = 17
        Width = 78
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          2336.270833333333000000
          44.979166666666670000
          206.375000000000000000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet2
        DataField = 'RETCOM_D_MN'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548#52404
        Font.Style = []
        Mask = '#,###'
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object QRDBText51: TQRDBText
        Left = 633
        Top = 17
        Width = 78
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          1674.812500000000000000
          44.979166666666670000
          206.375000000000000000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet2
        DataField = 'OTHER_PY3'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548#52404
        Font.Style = []
        Mask = '#,###'
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object QRDBText52: TQRDBText
        Left = 883
        Top = 2
        Width = 78
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          2336.270833333333000000
          5.291666666666667000
          206.375000000000000000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet2
        DataField = 'EMP_INS'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548#52404
        Font.Style = []
        Mask = '#,###'
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object QRDBText55: TQRDBText
        Left = 966
        Top = 17
        Width = 78
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          2555.875000000000000000
          44.979166666666670000
          206.375000000000000000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet2
        DataField = 'D_MONY_SUM'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548#52404
        Font.Style = []
        Mask = '#,###'
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object QRDBText62: TQRDBText
        Left = 966
        Top = 33
        Width = 78
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          2555.875000000000000000
          87.312500000000000000
          206.375000000000000000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet2
        DataField = 'NETINCOM'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548#52404
        Font.Style = []
        Mask = '#,###'
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object QRDBText63: TQRDBText
        Left = 800
        Top = 2
        Width = 78
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          2116.666666666667000000
          5.291666666666667000
          206.375000000000000000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet2
        DataField = 'SPARE_2'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548#52404
        Font.Style = []
        Mask = '#,###'
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object QRDBText64: TQRDBText
        Left = 800
        Top = 17
        Width = 78
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          2116.666666666667000000
          44.979166666666670000
          206.375000000000000000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet2
        DataField = 'RETCOM_ALW'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548#52404
        Font.Style = []
        Mask = '#,###'
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object NETINCOM: TQRDBText
        Left = 800
        Top = 33
        Width = 78
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          2116.666666666667000000
          87.312500000000000000
          206.375000000000000000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet2
        DataField = 'Calc_GATAX'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548#52404
        Font.Style = []
        Mask = '#,###'
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object QRDBText69: TQRDBText
        Left = 966
        Top = 2
        Width = 78
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          2555.875000000000000000
          5.291666666666667000
          206.375000000000000000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet2
        DataField = 'SPARE_1'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548#52404
        Font.Style = []
        Mask = '#,###'
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object QRDBText72: TQRDBText
        Left = 72
        Top = 2
        Width = 57
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          190.500000000000000000
          5.291666666666667000
          150.812500000000000000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet2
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
      object QRDBText74: TQRDBText
        Left = 3
        Top = 17
        Width = 126
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          7.937500000000000000
          44.979166666666670000
          333.375000000000000000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet2
        DataField = 'Lu_JobNm'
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
      object QRDBText76: TQRDBText
        Left = 3
        Top = 33
        Width = 126
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          7.937500000000000000
          87.312500000000000000
          333.375000000000000000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet2
        DataField = 'Lu_CostUntNm'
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
      object QRDBText21: TQRDBText
        Left = 218
        Top = 17
        Width = 78
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          576.791666666666800000
          44.979166666666670000
          206.375000000000000000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet2
        DataField = 'SPC_BNS'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548#52404
        Font.Style = []
        Mask = '#,###'
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object QRDBText79: TQRDBText
        Left = 633
        Top = 2
        Width = 78
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          1674.812500000000000000
          5.291666666666667000
          206.375000000000000000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet2
        DataField = 'NORMAL_SAL'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548#52404
        Font.Style = []
        Mask = '#,###'
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object QRDBText81: TQRDBText
        Left = 633
        Top = 33
        Width = 78
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          1674.812500000000000000
          87.312500000000000000
          206.375000000000000000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet2
        DataField = 'PY_T_SUM'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548#52404
        Font.Style = []
        Mask = '#,###'
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object QRShape33: TQRShape
        Left = 131
        Top = 0
        Width = 1
        Height = 47
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          124.354166666666700000
          346.604166666666700000
          0.000000000000000000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRShape34: TQRShape
        Left = 215
        Top = 0
        Width = 1
        Height = 47
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          124.354166666666700000
          568.854166666666800000
          0.000000000000000000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRShape35: TQRShape
        Left = 298
        Top = 0
        Width = 1
        Height = 47
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          124.354166666666700000
          788.458333333333400000
          0.000000000000000000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRShape36: TQRShape
        Left = 381
        Top = 0
        Width = 1
        Height = 47
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          124.354166666666700000
          1008.062500000000000000
          0.000000000000000000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRShape37: TQRShape
        Left = 464
        Top = 0
        Width = 1
        Height = 47
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          124.354166666666700000
          1227.666666666667000000
          0.000000000000000000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRShape38: TQRShape
        Left = 547
        Top = 0
        Width = 1
        Height = 47
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          124.354166666666700000
          1447.270833333333000000
          0.000000000000000000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRShape39: TQRShape
        Left = 630
        Top = 0
        Width = 1
        Height = 47
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          124.354166666666700000
          1666.875000000000000000
          0.000000000000000000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRShape40: TQRShape
        Left = 713
        Top = 0
        Width = 1
        Height = 47
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          124.354166666666700000
          1886.479166666667000000
          0.000000000000000000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRShape41: TQRShape
        Left = 132
        Top = 0
        Width = 1
        Height = 47
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          124.354166666666700000
          349.250000000000000000
          0.000000000000000000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRShape42: TQRShape
        Left = 714
        Top = 0
        Width = 1
        Height = 47
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          124.354166666666700000
          1889.125000000000000000
          0.000000000000000000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRShape43: TQRShape
        Left = 797
        Top = 0
        Width = 1
        Height = 47
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          124.354166666666700000
          2108.729166666667000000
          0.000000000000000000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRShape44: TQRShape
        Left = 880
        Top = 0
        Width = 1
        Height = 47
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          124.354166666666700000
          2328.333333333333000000
          0.000000000000000000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRShape45: TQRShape
        Left = 963
        Top = 0
        Width = 1
        Height = 47
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          124.354166666666700000
          2547.937500000000000000
          0.000000000000000000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRDBText4: TQRDBText
        Left = 550
        Top = 2
        Width = 78
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          1455.208333333333000000
          5.291666666666667000
          206.375000000000000000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet2
        DataField = 'TVAC_BON'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548#52404
        Font.Style = []
        Mask = '#,###'
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object QRDBText6: TQRDBText
        Left = 550
        Top = 17
        Width = 78
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          1455.208333333333000000
          44.979166666666670000
          206.375000000000000000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet2
        DataField = 'STVAC_BON'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548#52404
        Font.Style = []
        Mask = '#,###'
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object QRShape1: TQRShape
        Left = 0
        Top = 31
        Width = 1045
        Height = 1
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          2.645833333333333000
          0.000000000000000000
          82.020833333333340000
          2764.895833333333000000)
        Shape = qrsHorLine
        VertAdjust = 0
      end
      object QRLabel19: TQRLabel
        Left = 467
        Top = 33
        Width = 78
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          1235.604166666667000000
          87.312500000000000000
          206.375000000000000000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = '-'
        Color = clWhite
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548
        Font.Style = []
        ParentFont = False
        Transparent = True
        WordWrap = True
        FontSize = 8
      end
      object QRLabel20: TQRLabel
        Left = 550
        Top = 33
        Width = 78
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          1455.208333333333000000
          87.312500000000000000
          206.375000000000000000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = '-'
        Color = clWhite
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548
        Font.Style = []
        ParentFont = False
        Transparent = True
        WordWrap = True
        FontSize = 8
      end
      object QRDBText7: TQRDBText
        Left = 384
        Top = 33
        Width = 78
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          1016.000000000000000000
          87.312500000000000000
          206.375000000000000000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet2
        DataField = 'LTERM_ALW'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548#52404
        Font.Style = []
        Mask = '#,###'
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object QRExpr11: TQRExpr
        Left = 717
        Top = 32
        Width = 78
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          1897.062500000000000000
          84.666666666666680000
          206.375000000000000000)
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
        ResetAfterPrint = False
        Transparent = False
        WordWrap = True
        Expression = 'CDSet2.OTH_D_MN1+CDSet2.TEACH_MN'
        Mask = '#,###'
        FontSize = 8
      end
    end
    object PageFooterBand1: TQRBand
      Left = 38
      Top = 260
      Width = 1047
      Height = 24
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
        63.500000000000000000
        2770.187500000000000000)
      BandType = rbPageFooter
      object QRLabel6: TQRLabel
        Left = 4
        Top = 3
        Width = 248
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          10.583333333333330000
          7.937500000000000000
          656.166666666666800000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #49436#50872#53945#48324#49884#51109#50528#51064#52824#44284#48337#50896
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 12
      end
    end
    object QRBand1: TQRBand
      Left = 38
      Top = 29
      Width = 1047
      Height = 133
      Frame.Color = clBlack
      Frame.DrawTop = False
      Frame.DrawBottom = False
      Frame.DrawLeft = False
      Frame.DrawRight = False
      AlignToBottom = False
      Color = clWhite
      ForceNewColumn = True
      ForceNewPage = True
      Size.Values = (
        351.895833333333400000
        2770.187500000000000000)
      BandType = rbPageHeader
      object QRShape59: TQRShape
        Left = 0
        Top = 67
        Width = 1047
        Height = 66
        Frame.Color = clBlack
        Frame.DrawTop = True
        Frame.DrawBottom = False
        Frame.DrawLeft = True
        Frame.DrawRight = True
        Size.Values = (
          174.625000000000000000
          0.000000000000000000
          177.270833333333300000
          2770.187500000000000000)
        Brush.Color = 15724527
        Pen.Width = 3
        Shape = qrsRectangle
        VertAdjust = 0
      end
      object QRLabel4: TQRLabel
        Left = 3
        Top = 88
        Width = 62
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          7.937500000000000000
          232.833333333333400000
          164.041666666666700000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #44060#51064#48264#54840
        Color = clWhite
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548
        Font.Style = []
        ParentFont = False
        Transparent = True
        WordWrap = True
        FontSize = 8
      end
      object QRLabel5: TQRLabel
        Left = 72
        Top = 88
        Width = 57
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          190.500000000000000000
          232.833333333333400000
          150.812500000000000000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #49457'  '#47749
        Color = clWhite
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548
        Font.Style = []
        ParentFont = False
        Transparent = True
        WordWrap = True
        FontSize = 8
      end
      object QRLabel11: TQRLabel
        Left = 3
        Top = 118
        Width = 126
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          7.937500000000000000
          312.208333333333400000
          333.375000000000000000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #48512'    '#49436
        Color = clWhite
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548
        Font.Style = []
        ParentFont = False
        Transparent = True
        WordWrap = True
        FontSize = 8
      end
      object QRLabel25: TQRLabel
        Left = 135
        Top = 88
        Width = 78
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          357.187500000000000000
          232.833333333333400000
          206.375000000000000000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #44592' '#48376' '#44553' '#50668
        Color = clWhite
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548
        Font.Style = []
        ParentFont = False
        Transparent = True
        WordWrap = True
        FontSize = 8
      end
      object QRLabel13: TQRLabel
        Left = 218
        Top = 88
        Width = 78
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          576.791666666666800000
          232.833333333333400000
          206.375000000000000000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #51221#44592#49345#50668
        Color = clWhite
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548
        Font.Style = []
        ParentFont = False
        Transparent = True
        WordWrap = True
        FontSize = 8
      end
      object QRLabel38: TQRLabel
        Left = 218
        Top = 103
        Width = 78
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          576.791666666666800000
          272.520833333333400000
          206.375000000000000000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #53945#48324#49345#50668
        Color = clWhite
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548
        Font.Style = []
        ParentFont = False
        Transparent = True
        WordWrap = True
        FontSize = 8
      end
      object QRLabel39: TQRLabel
        Left = 135
        Top = 103
        Width = 78
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          357.187500000000000000
          272.520833333333400000
          206.375000000000000000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #51649' '#52293' '#49688' '#45817
        Color = clWhite
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548
        Font.Style = []
        ParentFont = False
        Transparent = True
        WordWrap = True
        FontSize = 8
      end
      object QRLabel30: TQRLabel
        Left = 301
        Top = 118
        Width = 78
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          796.395833333333400000
          312.208333333333400000
          206.375000000000000000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #49440#53469#51201#48373#51648
        Color = clWhite
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548
        Font.Style = []
        ParentFont = False
        Transparent = True
        WordWrap = True
        FontSize = 8
      end
      object QRLabel24: TQRLabel
        Left = 135
        Top = 118
        Width = 78
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          357.187500000000000000
          312.208333333333400000
          206.375000000000000000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #51109#50528#51064#51652#47308#49688#45817
        Color = clWhite
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548
        Font.Style = []
        ParentFont = False
        Transparent = True
        WordWrap = True
        FontSize = 8
      end
      object QRLabel28: TQRLabel
        Left = 218
        Top = 118
        Width = 78
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          576.791666666666800000
          312.208333333333400000
          206.375000000000000000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #54665#49324#51648#50896#49688#45817
        Color = clWhite
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548
        Font.Style = []
        ParentFont = False
        Transparent = True
        WordWrap = True
        FontSize = 8
      end
      object QRLabel17: TQRLabel
        Left = 301
        Top = 103
        Width = 78
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          796.395833333333400000
          272.520833333333400000
          206.375000000000000000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #55092#51068#49688#45817
        Color = clWhite
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548
        Font.Style = []
        ParentFont = False
        Transparent = True
        WordWrap = True
        FontSize = 8
      end
      object QRLabel40: TQRLabel
        Left = 301
        Top = 88
        Width = 78
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          796.395833333333400000
          232.833333333333400000
          206.375000000000000000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #49884#44036#50808#49688#45817
        Color = clWhite
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548
        Font.Style = []
        ParentFont = False
        Transparent = True
        WordWrap = True
        FontSize = 8
      end
      object QRLabel21: TQRLabel
        Left = 467
        Top = 88
        Width = 78
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          1235.604166666667000000
          232.833333333333400000
          206.375000000000000000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #49884#44036#51228#49884#44553
        Color = clWhite
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548
        Font.Style = []
        ParentFont = False
        Transparent = True
        WordWrap = True
        FontSize = 8
      end
      object QRLabel33: TQRLabel
        Left = 467
        Top = 103
        Width = 78
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          1235.604166666667000000
          272.520833333333400000
          206.375000000000000000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #50672#52264#49688#45817
        Color = clWhite
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548
        Font.Style = []
        ParentFont = False
        Transparent = True
        WordWrap = True
        FontSize = 8
      end
      object QRLabel1: TQRLabel
        Left = 539
        Top = 15
        Width = 150
        Height = 20
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          52.916666666666660000
          1426.104166666667000000
          39.687500000000000000
          396.875000000000000000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #44553' '#50668' '#47749' '#49464' '#49436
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
      object QRLabel12: TQRLabel
        Left = 6
        Top = 14
        Width = 57
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          15.875000000000000000
          37.041666666666670000
          150.812500000000000000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = 'GB8230B'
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
      object QRLabel66: TQRLabel
        Left = 384
        Top = 103
        Width = 78
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          1016.000000000000000000
          272.520833333333400000
          206.375000000000000000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #49345#50668#49688#45817
        Color = clWhite
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548
        Font.Style = []
        ParentFont = False
        Transparent = True
        WordWrap = True
        FontSize = 8
      end
      object QRLabel68: TQRLabel
        Left = 384
        Top = 88
        Width = 78
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          1016.000000000000000000
          232.833333333333400000
          206.375000000000000000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #44032#51313#49688#45817
        Color = clWhite
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548
        Font.Style = []
        ParentFont = False
        Transparent = True
        WordWrap = True
        FontSize = 8
      end
      object QRLabel3: TQRLabel
        Left = 633
        Top = 103
        Width = 78
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          1674.812500000000000000
          272.520833333333400000
          206.375000000000000000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #44553#50668#51312#51221#50529
        Color = clWhite
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548
        Font.Style = []
        ParentFont = False
        Transparent = True
        WordWrap = True
        FontSize = 8
      end
      object QRLabel37: TQRLabel
        Left = 717
        Top = 103
        Width = 78
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          1897.062500000000000000
          272.520833333333400000
          206.375000000000000000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #49373#55092#44277#51228
        Color = clWhite
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548
        Font.Style = []
        ParentFont = False
        Transparent = True
        WordWrap = True
        FontSize = 8
      end
      object QRLabel50: TQRLabel
        Left = 800
        Top = 103
        Width = 78
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          2116.666666666667000000
          272.520833333333400000
          206.375000000000000000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #52264#44048#44049#44540
        Color = clWhite
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548
        Font.Style = []
        ParentFont = False
        Transparent = True
        WordWrap = True
        FontSize = 8
      end
      object QRLabel52: TQRLabel
        Left = 883
        Top = 103
        Width = 78
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          2336.270833333333000000
          272.520833333333400000
          206.375000000000000000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #52264#44048#51452#48124
        Color = clWhite
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548
        Font.Style = []
        ParentFont = False
        Transparent = True
        WordWrap = True
        FontSize = 8
      end
      object QRLabel73: TQRLabel
        Left = 800
        Top = 88
        Width = 78
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          2116.666666666667000000
          232.833333333333400000
          206.375000000000000000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #44148#44053#48372#54744
        Color = clWhite
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548
        Font.Style = []
        ParentFont = False
        Transparent = True
        WordWrap = True
        FontSize = 8
      end
      object QRLabel75: TQRLabel
        Left = 883
        Top = 88
        Width = 78
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          2336.270833333333000000
          232.833333333333400000
          206.375000000000000000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #44256#50857#48372#54744
        Color = clWhite
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548
        Font.Style = []
        ParentFont = False
        Transparent = True
        WordWrap = True
        FontSize = 8
      end
      object QRLabel76: TQRLabel
        Left = 717
        Top = 88
        Width = 78
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          1897.062500000000000000
          232.833333333333400000
          206.375000000000000000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #44397#48124#50672#44552
        Color = clWhite
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548
        Font.Style = []
        ParentFont = False
        Transparent = True
        WordWrap = True
        FontSize = 8
      end
      object QRLabel81: TQRLabel
        Left = 966
        Top = 88
        Width = 78
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          2555.875000000000000000
          232.833333333333400000
          206.375000000000000000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #51109#44592#50836#50577#48372#54744
        Color = clWhite
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548
        Font.Style = []
        ParentFont = False
        Transparent = True
        WordWrap = True
        FontSize = 8
      end
      object QRLabel82: TQRLabel
        Left = 800
        Top = 118
        Width = 78
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          2116.666666666667000000
          312.208333333333400000
          206.375000000000000000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #44049#44540#49464
        Color = clWhite
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548
        Font.Style = []
        ParentFont = False
        Transparent = True
        WordWrap = True
        FontSize = 8
      end
      object QRLabel85: TQRLabel
        Left = 883
        Top = 118
        Width = 78
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          2336.270833333333000000
          312.208333333333400000
          206.375000000000000000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #51452#48124#49464
        Color = clWhite
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548
        Font.Style = []
        ParentFont = False
        Transparent = True
        WordWrap = True
        FontSize = 8
      end
      object QRLabel87: TQRLabel
        Left = 966
        Top = 103
        Width = 78
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          2555.875000000000000000
          272.520833333333400000
          206.375000000000000000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #44277#51228#52509#50529
        Color = clWhite
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548
        Font.Style = []
        ParentFont = False
        Transparent = True
        WordWrap = True
        FontSize = 8
      end
      object QRLabel88: TQRLabel
        Left = 966
        Top = 118
        Width = 78
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          2555.875000000000000000
          312.208333333333400000
          206.375000000000000000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #49892#49688#47161#50529
        Color = clWhite
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548
        Font.Style = []
        ParentFont = False
        Transparent = True
        WordWrap = True
        FontSize = 8
      end
      object QRLabel27: TQRLabel
        Left = 3
        Top = 103
        Width = 126
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          7.937500000000000000
          272.520833333333400000
          333.375000000000000000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #51649'    '#51333
        Color = clWhite
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548
        Font.Style = []
        ParentFont = False
        Transparent = True
        WordWrap = True
        FontSize = 8
      end
      object qrlb_YM: TQRLabel
        Left = 383
        Top = 15
        Width = 150
        Height = 20
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          52.916666666666660000
          1013.354166666667000000
          39.687500000000000000
          396.875000000000000000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = '2010'#45380' 12'#50900#48516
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
      object QRLabel16: TQRLabel
        Left = 633
        Top = 88
        Width = 78
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          1674.812500000000000000
          232.833333333333400000
          206.375000000000000000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #53685#49345#51076#44552
        Color = clWhite
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548
        Font.Style = []
        ParentFont = False
        Transparent = True
        WordWrap = True
        FontSize = 8
      end
      object QRLabel54: TQRLabel
        Left = 633
        Top = 118
        Width = 78
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          1674.812500000000000000
          312.208333333333400000
          206.375000000000000000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #44553#50668#52509#50529
        Color = clWhite
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548
        Font.Style = []
        ParentFont = False
        Transparent = True
        WordWrap = True
        FontSize = 8
      end
      object QRShape3: TQRShape
        Left = 376
        Top = 40
        Width = 321
        Height = 1
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          2.645833333333333000
          994.833333333333400000
          105.833333333333300000
          849.312499999999900000)
        Shape = qrsHorLine
        VertAdjust = 0
      end
      object QRShape11: TQRShape
        Left = 376
        Top = 44
        Width = 321
        Height = 2
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          5.291666666666667000
          994.833333333333400000
          116.416666666666700000
          849.312499999999900000)
        Pen.Width = 2
        Shape = qrsHorLine
        VertAdjust = 0
      end
      object QRLabel7: TQRLabel
        Left = 962
        Top = 48
        Width = 31
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          2545.291666666667000000
          127.000000000000000000
          82.020833333333340000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = 'PAGE:'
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
        Left = 550
        Top = 88
        Width = 78
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          1455.208333333333000000
          232.833333333333400000
          206.375000000000000000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #47749#51208#54952#46020#48708
        Color = clWhite
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548
        Font.Style = []
        ParentFont = False
        Transparent = True
        WordWrap = True
        FontSize = 8
      end
      object QRLabel9: TQRLabel
        Left = 550
        Top = 103
        Width = 78
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          1455.208333333333000000
          272.520833333333400000
          206.375000000000000000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #50668#47492#55092#44032#48708
        Color = clWhite
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548
        Font.Style = []
        ParentFont = False
        Transparent = True
        WordWrap = True
        FontSize = 8
      end
      object QRShape12: TQRShape
        Left = 131
        Top = 67
        Width = 1
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          171.979166666666700000
          346.604166666666700000
          177.270833333333300000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRShape13: TQRShape
        Left = 215
        Top = 85
        Width = 1
        Height = 47
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          124.354166666666700000
          568.854166666666800000
          224.895833333333300000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRShape17: TQRShape
        Left = 298
        Top = 85
        Width = 1
        Height = 47
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          124.354166666666700000
          788.458333333333400000
          224.895833333333300000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRShape18: TQRShape
        Left = 381
        Top = 85
        Width = 1
        Height = 47
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          124.354166666666700000
          1008.062500000000000000
          224.895833333333300000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRShape19: TQRShape
        Left = 464
        Top = 85
        Width = 1
        Height = 47
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          124.354166666666700000
          1227.666666666667000000
          224.895833333333300000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRShape23: TQRShape
        Left = 547
        Top = 85
        Width = 1
        Height = 47
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          124.354166666666700000
          1447.270833333333000000
          224.895833333333300000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRShape24: TQRShape
        Left = 630
        Top = 85
        Width = 1
        Height = 47
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          124.354166666666700000
          1666.875000000000000000
          224.895833333333300000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRShape25: TQRShape
        Left = 713
        Top = 67
        Width = 1
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          171.979166666666700000
          1886.479166666667000000
          177.270833333333300000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRShape26: TQRShape
        Left = 132
        Top = 67
        Width = 1
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          171.979166666666700000
          349.250000000000000000
          177.270833333333300000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRShape27: TQRShape
        Left = 714
        Top = 67
        Width = 1
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          171.979166666666700000
          1889.125000000000000000
          177.270833333333300000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRShape28: TQRShape
        Left = 797
        Top = 85
        Width = 1
        Height = 47
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          124.354166666666700000
          2108.729166666667000000
          224.895833333333300000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRShape29: TQRShape
        Left = 880
        Top = 85
        Width = 1
        Height = 47
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          124.354166666666700000
          2328.333333333333000000
          224.895833333333300000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRShape30: TQRShape
        Left = 963
        Top = 85
        Width = 1
        Height = 47
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          124.354166666666700000
          2547.937500000000000000
          224.895833333333300000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRLabel10: TQRLabel
        Left = 5
        Top = 71
        Width = 124
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          13.229166666666670000
          187.854166666666700000
          328.083333333333400000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #51064' '#51201' '#49324' '#54637
        Color = clWhite
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = True
        WordWrap = True
        FontSize = 9
      end
      object QRLabel14: TQRLabel
        Left = 141
        Top = 71
        Width = 572
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          373.062500000000000000
          187.854166666666700000
          1513.416666666667000000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #44592'    '#48376'    '#44553'    '#50668'    '#48143'    '#51228'    '#49688'    '#45817
        Color = clWhite
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = True
        WordWrap = True
        FontSize = 9
      end
      object QRLabel15: TQRLabel
        Left = 717
        Top = 71
        Width = 324
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          1897.062500000000000000
          187.854166666666700000
          857.250000000000000000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #44277'   '#51228'   '#48143'   '#52264'   '#51064'   '#51648'   '#44553'   '#50529
        Color = clWhite
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = True
        WordWrap = True
        FontSize = 9
      end
      object QRShape2: TQRShape
        Left = 0
        Top = 101
        Width = 1047
        Height = 1
        Enabled = False
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          2.645833333333333000
          0.000000000000000000
          267.229166666666700000
          2770.187500000000000000)
        Shape = qrsHorLine
        VertAdjust = 0
      end
      object QRShape8: TQRShape
        Left = 0
        Top = 116
        Width = 1047
        Height = 1
        Enabled = False
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          2.645833333333333000
          0.000000000000000000
          306.916666666666700000
          2770.187500000000000000)
        Shape = qrsHorLine
        VertAdjust = 0
      end
      object QRShape10: TQRShape
        Left = 0
        Top = 131
        Width = 1047
        Height = 1
        Enabled = False
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          2.645833333333333000
          0.000000000000000000
          346.604166666666700000
          2770.187500000000000000)
        Shape = qrsHorLine
        VertAdjust = 0
      end
      object QRShape31: TQRShape
        Left = 0
        Top = 85
        Width = 1047
        Height = 1
        Enabled = False
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          2.645833333333333000
          0.000000000000000000
          224.895833333333300000
          2770.187500000000000000)
        Shape = qrsHorLine
        VertAdjust = 0
      end
      object QRSysData1: TQRSysData
        Left = 994
        Top = 48
        Width = 50
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          2629.958333333333000000
          127.000000000000000000
          132.291666666666700000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        Color = clWhite
        Data = qrsPageNumber
        Transparent = False
        FontSize = 10
      end
      object QRLabel22: TQRLabel
        Left = 717
        Top = 118
        Width = 78
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          1897.062500000000000000
          312.208333333333400000
          206.375000000000000000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #44592#53440#44277#51228
        Color = clWhite
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548
        Font.Style = []
        ParentFont = False
        Transparent = True
        WordWrap = True
        FontSize = 8
      end
      object QRLabel18: TQRLabel
        Left = 384
        Top = 118
        Width = 78
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          1016.000000000000000000
          312.208333333333400000
          206.375000000000000000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #51109#44592#44540#49549
        Color = clWhite
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548
        Font.Style = []
        ParentFont = False
        Transparent = True
        WordWrap = True
        FontSize = 8
      end
    end
    object SummaryBand1: TQRBand
      Left = 38
      Top = 211
      Width = 1047
      Height = 49
      Frame.Color = clBlack
      Frame.DrawTop = True
      Frame.DrawBottom = True
      Frame.DrawLeft = True
      Frame.DrawRight = True
      AlignToBottom = False
      Color = clWhite
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        129.645833333333300000
        2770.187500000000000000)
      BandType = rbSummary
      object QRLabel2: TQRLabel
        Left = 34
        Top = 17
        Width = 63
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          89.958333333333340000
          44.979166666666670000
          166.687500000000000000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #54633'    '#44228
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
      object QRExpr1: TQRExpr
        Left = 135
        Top = 2
        Width = 78
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          357.187500000000000000
          5.291666666666667000
          206.375000000000000000)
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
        ResetAfterPrint = False
        Transparent = False
        WordWrap = True
        Expression = 'SUM(CDSet2.PYMT_BON)'
        Mask = '#,###'
        FontSize = 8
      end
      object QRExpr2: TQRExpr
        Left = 218
        Top = 2
        Width = 78
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          576.791666666666800000
          5.291666666666667000
          206.375000000000000000)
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
        ResetAfterPrint = False
        Transparent = False
        WordWrap = True
        Expression = 'SUM(CDSet2.BNS)'
        Mask = '#,###'
        FontSize = 8
      end
      object QRExpr3: TQRExpr
        Left = 218
        Top = 17
        Width = 78
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          576.791666666666800000
          44.979166666666670000
          206.375000000000000000)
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
        ResetAfterPrint = False
        Transparent = False
        WordWrap = True
        Expression = 'SUM(CDSet2.SPC_BNS)'
        Mask = '#,###'
        FontSize = 8
      end
      object QRExpr5: TQRExpr
        Left = 135
        Top = 17
        Width = 78
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          357.187500000000000000
          44.979166666666670000
          206.375000000000000000)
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
        ResetAfterPrint = False
        Transparent = False
        WordWrap = True
        Expression = 'SUM(CDSet2.DUTY_ALW)'
        Mask = '#,###'
        FontSize = 8
      end
      object QRExpr7: TQRExpr
        Left = 301
        Top = 32
        Width = 78
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          796.395833333333400000
          84.666666666666680000
          206.375000000000000000)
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
        ResetAfterPrint = False
        Transparent = False
        WordWrap = True
        Expression = 'SUM(CDSet2.WFARE_ALW)'
        Mask = '#,###'
        FontSize = 8
      end
      object QRExpr10: TQRExpr
        Left = 135
        Top = 32
        Width = 78
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          357.187500000000000000
          84.666666666666680000
          206.375000000000000000)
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
        ResetAfterPrint = False
        Transparent = False
        WordWrap = True
        Expression = 'SUM(CDSet2.OTH5_ALW)'
        Mask = '#,###'
        FontSize = 8
      end
      object QRExpr12: TQRExpr
        Left = 384
        Top = 17
        Width = 78
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          1016.000000000000000000
          44.979166666666670000
          206.375000000000000000)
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
        ResetAfterPrint = False
        Transparent = False
        WordWrap = True
        Expression = 'SUM(CDSet2.BNS_ALW)'
        Mask = '#,###'
        FontSize = 8
      end
      object QRExpr15: TQRExpr
        Left = 218
        Top = 32
        Width = 78
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          576.791666666666800000
          84.666666666666680000
          206.375000000000000000)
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
        ResetAfterPrint = False
        Transparent = False
        WordWrap = True
        Expression = 'SUM(CDSet2.SDAY_ALW)'
        Mask = '#,###'
        FontSize = 8
      end
      object QRExpr16: TQRExpr
        Left = 301
        Top = 17
        Width = 78
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          796.395833333333400000
          44.979166666666670000
          206.375000000000000000)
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
        ResetAfterPrint = False
        Transparent = False
        WordWrap = True
        Expression = 'SUM(CDSet2.HOLI_ALW)'
        Mask = '#,###'
        FontSize = 8
      end
      object QRExpr21: TQRExpr
        Left = 467
        Top = 17
        Width = 78
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          1235.604166666667000000
          44.979166666666670000
          206.375000000000000000)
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
        ResetAfterPrint = False
        Transparent = False
        WordWrap = True
        Expression = 'SUM(CDSet2.NOREST_ALW)'
        Mask = '#,###'
        FontSize = 8
      end
      object QRExpr25: TQRExpr
        Left = 717
        Top = 19
        Width = 78
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          1897.062500000000000000
          50.270833333333330000
          206.375000000000000000)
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
        ResetAfterPrint = False
        Transparent = False
        WordWrap = True
        Expression = 'SUM(CDSet2.OTH_D_MN2)'
        Mask = '-#,###'
        FontSize = 8
      end
      object QRExpr26: TQRExpr
        Left = 633
        Top = 17
        Width = 78
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          1674.812500000000000000
          44.979166666666670000
          206.375000000000000000)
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
        ResetAfterPrint = False
        Transparent = False
        WordWrap = True
        Expression = 'SUM(CDSet2.OTHER_PY3)'
        Mask = '#,###'
        FontSize = 8
      end
      object QRExpr29: TQRExpr
        Left = 800
        Top = 2
        Width = 78
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          2116.666666666667000000
          5.291666666666667000
          206.375000000000000000)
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
        ResetAfterPrint = False
        Transparent = False
        WordWrap = True
        Expression = 'SUM(CDSet2.SPARE_2)'
        Mask = '#,###'
        FontSize = 8
      end
      object QRExpr30: TQRExpr
        Left = 966
        Top = 2
        Width = 78
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          2555.875000000000000000
          5.291666666666667000
          206.375000000000000000)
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
        ResetAfterPrint = False
        Transparent = False
        WordWrap = True
        Expression = 'SUM(CDSet2.SPARE_1)'
        Mask = '#,###'
        FontSize = 8
      end
      object QRExpr31: TQRExpr
        Left = 717
        Top = 2
        Width = 78
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          1897.062500000000000000
          5.291666666666667000
          206.375000000000000000)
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
        ResetAfterPrint = False
        Transparent = False
        WordWrap = True
        Expression = 'SUM(CDSet2.NPEN_MONY)'
        Mask = '#,###'
        FontSize = 8
      end
      object QRExpr32: TQRExpr
        Left = 883
        Top = 2
        Width = 78
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          2336.270833333333000000
          5.291666666666667000
          206.375000000000000000)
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
        ResetAfterPrint = False
        Transparent = False
        WordWrap = True
        Expression = 'SUM(CDSet2.EMP_INS)'
        Mask = '#,###'
        FontSize = 8
      end
      object QRExpr36: TQRExpr
        Left = 384
        Top = 2
        Width = 78
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          1016.000000000000000000
          5.291666666666667000
          206.375000000000000000)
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
        ResetAfterPrint = False
        Transparent = False
        WordWrap = True
        Expression = 'SUM(CDSet2.FAMLY_ALW)'
        Mask = '#,###'
        FontSize = 8
      end
      object QRExpr40: TQRExpr
        Left = 800
        Top = 32
        Width = 78
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          2116.666666666667000000
          84.666666666666680000
          206.375000000000000000)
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
        ResetAfterPrint = False
        Transparent = False
        WordWrap = True
        Expression = 'SUM(CDSet2.Calc_GATAX)'
        Mask = '#,###'
        FontSize = 8
      end
      object QRExpr44: TQRExpr
        Left = 966
        Top = 17
        Width = 78
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          2555.875000000000000000
          44.979166666666670000
          206.375000000000000000)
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
        ResetAfterPrint = False
        Transparent = False
        WordWrap = True
        Expression = 'SUM(CDSet2.D_MONY_SUM)'
        Mask = '#,###'
        FontSize = 8
      end
      object QRExpr55: TQRExpr
        Left = 301
        Top = 2
        Width = 78
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          796.395833333333400000
          5.291666666666667000
          206.375000000000000000)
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
        ResetAfterPrint = False
        Transparent = False
        WordWrap = True
        Expression = 'SUM(CDSet2.OT_ALW)'
        Mask = '#,###'
        FontSize = 8
      end
      object QRExpr61: TQRExpr
        Left = 800
        Top = 17
        Width = 78
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          2116.666666666667000000
          44.979166666666670000
          206.375000000000000000)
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
        ResetAfterPrint = False
        Transparent = False
        WordWrap = True
        Expression = 'SUM(CDSet2.RETCOM_ALW)'
        Mask = '#,###'
        FontSize = 8
      end
      object QRExpr62: TQRExpr
        Left = 883
        Top = 17
        Width = 78
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          2336.270833333333000000
          44.979166666666670000
          206.375000000000000000)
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
        ResetAfterPrint = False
        Transparent = False
        WordWrap = True
        Expression = 'SUM(CDSet2.RETCOM_D_MN)'
        Mask = '#,###'
        FontSize = 8
      end
      object QRExpr66: TQRExpr
        Left = 467
        Top = 2
        Width = 78
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          1235.604166666667000000
          5.291666666666667000
          206.375000000000000000)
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
        ResetAfterPrint = False
        Transparent = False
        WordWrap = True
        Expression = 'SUM(CDSet2.PTM_PTMPY)'
        Mask = '#,###'
        FontSize = 8
      end
      object QRExpr67: TQRExpr
        Left = 883
        Top = 32
        Width = 78
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          2336.270833333333000000
          84.666666666666680000
          206.375000000000000000)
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
        ResetAfterPrint = False
        Transparent = False
        WordWrap = True
        Expression = 'SUM(CDSet2.Calc_RES_TAX)'
        Mask = '#,###'
        FontSize = 8
      end
      object QRExpr69: TQRExpr
        Left = 966
        Top = 32
        Width = 78
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          2555.875000000000000000
          84.666666666666680000
          206.375000000000000000)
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
        ResetAfterPrint = False
        Transparent = False
        WordWrap = True
        Expression = 'SUM(CDSet2.NETINCOM)'
        Mask = '#,###'
        FontSize = 8
      end
      object QRExpr77: TQRExpr
        Left = 633
        Top = 2
        Width = 78
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          1674.812500000000000000
          5.291666666666667000
          206.375000000000000000)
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
        ResetAfterPrint = False
        Transparent = False
        WordWrap = True
        Expression = 'SUM(CDSet2.NORMAL_SAL)'
        Mask = '#,###'
        FontSize = 8
      end
      object QRExpr79: TQRExpr
        Left = 633
        Top = 32
        Width = 78
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          1674.812500000000000000
          84.666666666666680000
          206.375000000000000000)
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
        ResetAfterPrint = False
        Transparent = False
        WordWrap = True
        Expression = 'SUM(CDSet2.PY_T_SUM)'
        Mask = '#,###'
        FontSize = 8
      end
      object QRShape46: TQRShape
        Left = 131
        Top = 1
        Width = 1
        Height = 47
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          124.354166666666700000
          346.604166666666700000
          2.645833333333333000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRShape47: TQRShape
        Left = 215
        Top = 1
        Width = 1
        Height = 47
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          124.354166666666700000
          568.854166666666800000
          2.645833333333333000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRShape48: TQRShape
        Left = 298
        Top = 1
        Width = 1
        Height = 47
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          124.354166666666700000
          788.458333333333400000
          2.645833333333333000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRShape49: TQRShape
        Left = 381
        Top = 1
        Width = 1
        Height = 47
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          124.354166666666700000
          1008.062500000000000000
          2.645833333333333000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRShape50: TQRShape
        Left = 464
        Top = 1
        Width = 1
        Height = 47
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          124.354166666666700000
          1227.666666666667000000
          2.645833333333333000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRShape51: TQRShape
        Left = 547
        Top = 1
        Width = 1
        Height = 47
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          124.354166666666700000
          1447.270833333333000000
          2.645833333333333000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRShape52: TQRShape
        Left = 630
        Top = 1
        Width = 1
        Height = 47
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          124.354166666666700000
          1666.875000000000000000
          2.645833333333333000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRShape53: TQRShape
        Left = 713
        Top = 1
        Width = 1
        Height = 47
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          124.354166666666700000
          1886.479166666667000000
          2.645833333333333000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRShape54: TQRShape
        Left = 132
        Top = 1
        Width = 1
        Height = 47
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          124.354166666666700000
          349.250000000000000000
          2.645833333333333000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRShape55: TQRShape
        Left = 714
        Top = 1
        Width = 1
        Height = 47
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          124.354166666666700000
          1889.125000000000000000
          2.645833333333333000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRShape56: TQRShape
        Left = 797
        Top = 1
        Width = 1
        Height = 47
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          124.354166666666700000
          2108.729166666667000000
          2.645833333333333000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRShape57: TQRShape
        Left = 880
        Top = 1
        Width = 1
        Height = 47
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          124.354166666666700000
          2328.333333333333000000
          2.645833333333333000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRShape58: TQRShape
        Left = 963
        Top = 1
        Width = 1
        Height = 47
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          124.354166666666700000
          2547.937500000000000000
          2.645833333333333000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRExpr4: TQRExpr
        Left = 550
        Top = 2
        Width = 78
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          1455.208333333333000000
          5.291666666666667000
          206.375000000000000000)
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
        ResetAfterPrint = False
        Transparent = False
        WordWrap = True
        Expression = 'SUM(CDSet2.TVAC_BON)'
        Mask = '#,###'
        FontSize = 8
      end
      object QRExpr6: TQRExpr
        Left = 550
        Top = 17
        Width = 78
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          1455.208333333333000000
          44.979166666666670000
          206.375000000000000000)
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
        ResetAfterPrint = False
        Transparent = False
        WordWrap = True
        Expression = 'SUM(CDSet2.STVAC_BON)'
        Mask = '#,###'
        FontSize = 8
      end
      object QRShape4: TQRShape
        Left = 136
        Top = 15
        Width = 909
        Height = 1
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          2.645833333333333000
          359.833333333333400000
          39.687500000000000000
          2405.062500000000000000)
        Shape = qrsHorLine
        VertAdjust = 0
      end
      object QRShape5: TQRShape
        Left = 136
        Top = 30
        Width = 909
        Height = 1
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          2.645833333333333000
          359.833333333333400000
          79.375000000000000000
          2405.062500000000000000)
        Shape = qrsHorLine
        VertAdjust = 0
      end
      object QRLabel29: TQRLabel
        Left = 467
        Top = 33
        Width = 78
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          1235.604166666667000000
          87.312500000000000000
          206.375000000000000000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = '-'
        Color = clWhite
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548
        Font.Style = []
        ParentFont = False
        Transparent = True
        WordWrap = True
        FontSize = 8
      end
      object QRLabel31: TQRLabel
        Left = 550
        Top = 33
        Width = 78
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          1455.208333333333000000
          87.312500000000000000
          206.375000000000000000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = '-'
        Color = clWhite
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548
        Font.Style = []
        ParentFont = False
        Transparent = True
        WordWrap = True
        FontSize = 8
      end
      object QRExpr8: TQRExpr
        Left = 717
        Top = 32
        Width = 78
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          1897.062500000000000000
          84.666666666666680000
          206.375000000000000000)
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
        ResetAfterPrint = False
        Transparent = False
        WordWrap = True
        Expression = 'SUM(CDSet2.OTH_D_MN1+CDSet2.TEACH_MN)'
        Mask = '#,###'
        FontSize = 8
      end
      object QRExpr9: TQRExpr
        Left = 384
        Top = 32
        Width = 78
        Height = 12
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          31.750000000000000000
          1016.000000000000000000
          84.666666666666680000
          206.375000000000000000)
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
        ResetAfterPrint = False
        Transparent = False
        WordWrap = True
        Expression = 'SUM(CDSet2.LTERM_ALW)'
        Mask = '#,###'
        FontSize = 8
      end
    end
  end
  object DS2: TDataSource
    DataSet = CDSet2
    Left = 140
    Top = 30
  end
  object CDSet2: TADOQuery
    Connection = GBDMS.ADOConnection1
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    OnCalcFields = CDSet2CalcFields
    ParamCheck = False
    Parameters = <>
    SQL.Strings = (
      ''
      ''
      '           SELECT  /*'#50900#48324#44553#50668' TABLE'#50640#49436' '#44552#50529' '#44032#51256#50724#44592'*/'
      '                   ID                    ID,'
      '                   NM                    NM,'
      '                   SSN                   SSN,'
      '                   JOBTYPE_CD            JOBTYPE_CD,'
      '                   JOBTYPE1_CD           JOBTYPE1_CD,'
      '                   POSRK_CD              POSRK_CD,'
      '                   NEW_PYSTEP            NEW_PYSTEP,'
      '                   OLD_PYSTEP            OLD_PYSTEP,'
      '                   CU_DUTY_CD            CU_DUTY_CD,'
      '                   COST_UNT_CD           COST_UNT_CD,'
      '                   IN_HOSPI_DT           IN_HOSPI_DT,'
      '                   PYBON_CLS             PYBON_CLS,'
      '                   OTH_CLS               OTH_CLS,'
      '                   SPSE                  SPSE,'
      '                   DTAX_SPRT             DTAX_SPRT,'
      '                   SPRT                  SPRT,'
      '                   SUM(PYMT_HUND)          PYMT_HUND,'
      '                   SUM(PYMT_BON)           PYMT_BON,'
      '                   SUM(DUTY_ALW)           DUTY_ALW,'
      '                   SUM(JOB_ALW)            JOB_ALW,'
      '                   SUM(TRT_ALW)            TRT_ALW,'
      '                   SUM(PRTRT_ALW)          PRTRT_ALW,'
      '                   SUM(TECH_ALW)           TECH_ALW,'
      
        '                   SUM(JD_ALW)             JD_ALW,              ' +
        '     '
      '                   SUM(MNTR_ALW)           MNTR_ALW,'
      '                   SUM(SPEC_ALW)           SPEC_ALW,'
      '                   SUM(AUDT_ALW)           AUDT_ALW,'
      '                   SUM(SEC_ALW)            SEC_ALW,'
      '                   SUM(LDR_ALW)            LDR_ALW,'
      '                   SUM(FXMN_ALW)           FXMN_ALW,'
      '                   SUM(LTERM_ALW)          LTERM_ALW,'
      '                   SUM(LVSPRT_ALW)         LVSPRT_ALW,'
      '                   SUM(MEAL_SPRT_M)        MEAL_SPRT_M,'
      '                   SUM(TRAF_SPRT_M)        TRAF_SPRT_M,'
      '                   SUM(FAMLY_ALW)          FAMLY_ALW,'
      '                   SUM(DNGR_ALW)           DNGR_ALW,'
      '                   SUM(DWOO_ALW)           DWOO_ALW,'
      '                   SUM(OTH1_ALW)           OTH1_ALW,'
      '                   SUM(OTH2_ALW)           OTH2_ALW,'
      '                   SUM(OTH3_ALW)           OTH3_ALW,'
      '                   SUM(OTH5_ALW)           OTH5_ALW,'
      '                   SUM(BNS_ALW)             BNS_ALW,'
      '                   SUM(SDAY_ALW)           SDAY_ALW,'
      '                   SUM(OTHER_PY1)          OTHER_PY1,'
      '                   SUM(OTHER_PY2)          OTHER_PY2,'
      
        '                   SUM(OTHER_PY3)          OTHER_PY3,           ' +
        '        '
      '                   SUM(WFARE_ALW)          WFARE_ALW,   '
      
        '                   SUM(OTH_WFARE)          OTH_WFARE,           ' +
        '                                              '
      '                   SUM(TEEN_FEE)           TEEN_FEE,'
      '                   SUM(UNIV_SPRT)          UNIV_SPRT,'
      '                   SUM(PRMT_ALW)           PRMT_ALW,'
      '                   SUM(HOLI_ALW)           HOLI_ALW,'
      '                   SUM(OT_ALW)             OT_ALW,'
      '                   SUM(NGT_ALW)            NGT_ALW,'
      '                   SUM(NNGT_ALW)           NNGT_ALW,'
      '                   SUM(PTM_PTMPY)          PTM_PTMPY,'
      '                   SUM(PTM_OTPY)           PTM_OTPY,'
      '                   SUM(BNS)                BNS,'
      '                   SUM(SPC_BNS)            SPC_BNS,'
      '                   SUM(PTRAIN_MN)          PTRAIN_MN,'
      '                   SUM(ATT_ALW)            ATT_ALW,'
      '                   SUM(INCNTIV)            INCNTIV,'
      '                   SUM(NOREST_ALW)         NOREST_ALW,'
      '                   SUM(PY_GATAX)           PY_GATAX,'
      '                   SUM(PY_TAX_D)           PY_TAX_D,'
      '                   SUM(PY_FUND_MN)         PY_FUND_MN,'
      '                   SUM(PY_GATAX_C)         PY_GATAX_C,'
      '                   SUM(PY_RES_TAX)         PY_RES_TAX,'
      '                   SUM(BNS_GATAX)          BNS_GATAX,'
      '                   SUM(BNS_TAX_D)          BNS_TAX_D,'
      '                   SUM(BNS_FUND_MN)        BNS_FUND_MN,'
      '                   SUM(BNS_GATAX_C)        BNS_GATAX_C,'
      '                   SUM(BNS_RES_TAX)        BNS_RES_TAX,'
      '                   SUM(JAEH_SVG)           JAEH_SVG,'
      '                   SUM(WKER_SVG)           WKER_SVG,'
      '                   SUM(RURAL_TAX)          RURAL_TAX,'
      '                   SUM(EXEMPT)             EXEMPT,'
      '                   SUM(TEACH_MN)           TEACH_MN,'
      '                   SUM(TEACH_LND)          TEACH_LND,'
      '                   SUM(NPEN_MONY)          NPEN_MONY,'
      '                   SUM(NPEN_DCSN)          NPEN_DCSN,'
      '                   SUM(CAREINS_MN)         CAREINS_MN,'
      '                   SUM(VILBNK_RPY)         VILBNK_RPY,'
      '                   SUM(UNFEE_DED)          UNFEE_DED,'
      '                   SUM(DON_DED)            DON_DED,'
      '                   SUM(LFUND_DED)          LFUND_DED,'
      '                   SUM(ASCN_DED)           ASCN_DED,'
      '                   SUM(HAMSU_DED)          HAMSU_DED,'
      '                   SUM(PARKI_DED)          PARKI_DED,'
      '                   SUM(BNKLN_DED)          BNKLN_DED,'
      '                   SUM(DONAT_MONY)         DONAT_MONY,'
      '                   SUM(OTH_TENNIS)         OTH_TENNIS,'
      '                   SUM(OTH_DR)             OTH_DR,'
      '                   SUM(OTH_INLAB)          OTH_INLAB,'
      '                   SUM(OTH_D_MN1)          OTH_D_MN1,'
      '                   SUM(OTH_D_MN2)          OTH_D_MN2,'
      '                   SUM(DEPOSIT)            DEPOSIT,'
      '                   SUM(BOOK_MAGA)          BOOK_MAGA,'
      '                   SUM(EMP_INS)            EMP_INS,'
      '                   SUM(INDI_INS)           INDI_INS,'
      '                   SUM(D_MONY_SUM)         D_MONY_SUM,'
      '                   SUM(PY_T_SUM)           PY_T_SUM,'
      '                   SUM(NETINCOM)           NETINCOM,'
      '                   SUM(CREDIT_FS)          CREDIT_FS,'
      '                   SUM(SPARE_1)            SPARE_1,'
      '                   SUM(SPARE_2)            SPARE_2,'
      '                   SUM(ONWTCH_MN)          ONWTCH_MN,'
      '                   SUM(TVAC_BON)           TVAC_BON,'
      '                   SUM(STVAC_BON)           STVAC_BON,'
      '                   SUM(RSRCH_ALW)          RSRCH_ALW,'
      '                   SUM(NT_TEACH_S)         NT_TEACH_S,'
      '                   SUM(FX_EDU_S)           FX_EDU_S,'
      '                   SUM(TEXT_RSRCH)         TEXT_RSRCH,'
      '                   SUM(PROF_RSRCH)         PROF_RSRCH,'
      '                   SUM(PROF_DENBN)         PROF_DENBN,'
      '                   SUM(TVAC_WKALW)         TVAC_WKALW,'
      '                   SUM(SP_C_ALW)           SP_C_ALW,'
      '                   SUM(SP_P_ALW)           SP_P_ALW,'
      '                   SUM(SP_E_ALW)           SP_E_ALW,'
      '                   SUM(COO_TRT_ALW)        COO_TRT_ALW,'
      '                   SUM(UNFEE_MN)           UNFEE_MN,'
      '                   SUM(RETCOM_ALW)         RETCOM_ALW,'
      '                   SUM(RETCOM_D_MN)        RETCOM_D_MN,'
      '                   SUM(NORMAL_SAL)         NORMAL_SAL,'
      '                   SUM(CON_TRT_ALW)        CON_TRT_ALW'
      '           FROM GBMOSALT'
      '           WHERE 1   =    1'
      '             AND   PY_DT       LIKE '#39'200602'#39' || '#39'%'#39
      '             AND   PY_CD       = ISNULL('#39'1'#39',PY_CD)'
      '             AND   HOSPI_CLS   = ISNULL('#39'1'#39',HOSPI_CLS)'
      '             AND   JOBTYPE1_CD = ISNULL('#39'3'#39',JOBTYPE1_CD)'
      '           GROUP BY ID,'
      'NM,'
      'JOBTYPE_CD,'
      'JOBTYPE1_CD,'
      'POSRK_CD,'
      'NEW_PYSTEP,'
      'OLD_PYSTEP,'
      'CU_DUTY_CD,'
      'COST_UNT_CD,'
      'IN_HOSPI_DT,'
      'PYBON_CLS,'
      'OTH_CLS,'
      'SPSE,'
      'DTAX_SPRT,'
      'SPRT')
    Left = 84
    Top = 22
    object CDSet2Calc_GATAX: TFloatField
      FieldKind = fkCalculated
      FieldName = 'Calc_GATAX'
      Calculated = True
    end
    object CDSet2Calc_RES_TAX: TFloatField
      FieldKind = fkCalculated
      FieldName = 'Calc_RES_TAX'
      Calculated = True
    end
    object CDSet2ID: TStringField
      FieldName = 'ID'
      Size = 7
    end
    object CDSet2NM: TStringField
      FieldName = 'NM'
    end
    object CDSet2JOBTYPE_CD: TStringField
      FieldName = 'JOBTYPE_CD'
      Size = 4
    end
    object CDSet2JOBTYPE1_CD: TStringField
      FieldName = 'JOBTYPE1_CD'
      Size = 5
    end
    object CDSet2POSRK_CD: TStringField
      FieldName = 'POSRK_CD'
      Size = 4
    end
    object CDSet2NEW_PYSTEP: TStringField
      FieldName = 'NEW_PYSTEP'
      Size = 2
    end
    object CDSet2OLD_PYSTEP: TStringField
      FieldName = 'OLD_PYSTEP'
      Size = 2
    end
    object CDSet2CU_DUTY_CD: TStringField
      FieldName = 'CU_DUTY_CD'
      Size = 4
    end
    object CDSet2COST_UNT_CD: TStringField
      FieldName = 'COST_UNT_CD'
      Size = 5
    end
    object CDSet2Lu_JobNm: TStringField
      FieldKind = fkLookup
      FieldName = 'Lu_JobNm'
      LookupDataSet = GBDMS.Lockup_Query
      LookupKeyFields = 'ID'
      LookupResultField = 'JOBTYPE_NAME'
      KeyFields = 'ID'
      LookupCache = True
      Size = 30
      Lookup = True
    end
    object CDSet2Lu_PosrkNm: TStringField
      FieldKind = fkLookup
      FieldName = 'Lu_PosrkNm'
      LookupDataSet = GBDMS.Lockup_Query
      LookupKeyFields = 'ID'
      LookupResultField = 'POSRK_NAME'
      KeyFields = 'ID'
      LookupCache = True
      Lookup = True
    end
    object CDSet2Lu_CostUntNm: TStringField
      FieldKind = fkLookup
      FieldName = 'Lu_CostUntNm'
      LookupDataSet = GBDMS.Lockup_Query
      LookupKeyFields = 'ID'
      LookupResultField = 'DEPT_NAME'
      KeyFields = 'ID'
      LookupCache = True
      Lookup = True
    end
    object CDSet2IN_HOSPI_DT: TStringField
      FieldName = 'IN_HOSPI_DT'
      EditMask = '!####-!##-##;0;_'
      Size = 8
    end
    object CDSet2PYBON_CLS: TStringField
      FieldName = 'PYBON_CLS'
      Size = 1
    end
    object CDSet2OTH_CLS: TStringField
      FieldName = 'OTH_CLS'
      Size = 1
    end
    object CDSet2SPSE: TStringField
      FieldName = 'SPSE'
      Size = 3
    end
    object CDSet2DTAX_SPRT: TIntegerField
      FieldName = 'DTAX_SPRT'
    end
    object CDSet2SPRT: TIntegerField
      FieldName = 'SPRT'
    end
    object CDSet2PYMT_HUND: TBCDField
      FieldName = 'PYMT_HUND'
      Precision = 32
      Size = 2
    end
    object CDSet2PYMT_BON: TBCDField
      FieldName = 'PYMT_BON'
      Precision = 32
      Size = 2
    end
    object CDSet2DUTY_ALW: TBCDField
      FieldName = 'DUTY_ALW'
      Precision = 32
      Size = 2
    end
    object CDSet2JOB_ALW: TBCDField
      FieldName = 'JOB_ALW'
      Precision = 32
      Size = 2
    end
    object CDSet2TRT_ALW: TBCDField
      FieldName = 'TRT_ALW'
      Precision = 32
      Size = 2
    end
    object CDSet2PRTRT_ALW: TBCDField
      FieldName = 'PRTRT_ALW'
      Precision = 32
      Size = 2
    end
    object CDSet2TECH_ALW: TBCDField
      FieldName = 'TECH_ALW'
      Precision = 32
      Size = 2
    end
    object CDSet2MNTR_ALW: TBCDField
      FieldName = 'MNTR_ALW'
      Precision = 32
      Size = 2
    end
    object CDSet2SPEC_ALW: TBCDField
      FieldName = 'SPEC_ALW'
      Precision = 32
      Size = 2
    end
    object CDSet2AUDT_ALW: TBCDField
      FieldName = 'AUDT_ALW'
      Precision = 32
      Size = 2
    end
    object CDSet2SEC_ALW: TBCDField
      FieldName = 'SEC_ALW'
      Precision = 32
      Size = 2
    end
    object CDSet2LDR_ALW: TBCDField
      FieldName = 'LDR_ALW'
      Precision = 32
      Size = 2
    end
    object CDSet2FXMN_ALW: TBCDField
      FieldName = 'FXMN_ALW'
      Precision = 32
      Size = 2
    end
    object CDSet2LTERM_ALW: TBCDField
      FieldName = 'LTERM_ALW'
      Precision = 32
      Size = 2
    end
    object CDSet2LVSPRT_ALW: TBCDField
      FieldName = 'LVSPRT_ALW'
      Precision = 32
      Size = 2
    end
    object CDSet2MEAL_SPRT_M: TBCDField
      FieldName = 'MEAL_SPRT_M'
      Precision = 32
      Size = 2
    end
    object CDSet2TRAF_SPRT_M: TBCDField
      FieldName = 'TRAF_SPRT_M'
      Precision = 32
      Size = 2
    end
    object CDSet2FAMLY_ALW: TBCDField
      FieldName = 'FAMLY_ALW'
      Precision = 32
      Size = 2
    end
    object CDSet2DNGR_ALW: TBCDField
      FieldName = 'DNGR_ALW'
      Precision = 32
      Size = 2
    end
    object CDSet2DWOO_ALW: TBCDField
      FieldName = 'DWOO_ALW'
      Precision = 32
      Size = 2
    end
    object CDSet2OTH1_ALW: TBCDField
      FieldName = 'OTH1_ALW'
      Precision = 32
      Size = 2
    end
    object CDSet2OTH2_ALW: TBCDField
      FieldName = 'OTH2_ALW'
      Precision = 32
      Size = 2
    end
    object CDSet2OTH3_ALW: TBCDField
      FieldName = 'OTH3_ALW'
      Precision = 32
      Size = 2
    end
    object CDSet2OTHER_PY1: TBCDField
      FieldName = 'OTHER_PY1'
      Precision = 32
      Size = 2
    end
    object CDSet2OTHER_PY2: TBCDField
      FieldName = 'OTHER_PY2'
      Precision = 32
      Size = 2
    end
    object CDSet2TEEN_FEE: TBCDField
      FieldName = 'TEEN_FEE'
      Precision = 32
      Size = 2
    end
    object CDSet2UNIV_SPRT: TBCDField
      FieldName = 'UNIV_SPRT'
      Precision = 32
      Size = 2
    end
    object CDSet2PRMT_ALW: TBCDField
      FieldName = 'PRMT_ALW'
      Precision = 32
      Size = 2
    end
    object CDSet2HOLI_ALW: TBCDField
      FieldName = 'HOLI_ALW'
      Precision = 32
      Size = 2
    end
    object CDSet2OT_ALW: TBCDField
      FieldName = 'OT_ALW'
      Precision = 32
      Size = 2
    end
    object CDSet2NGT_ALW: TBCDField
      FieldName = 'NGT_ALW'
      Precision = 32
      Size = 2
    end
    object CDSet2NNGT_ALW: TBCDField
      FieldName = 'NNGT_ALW'
      Precision = 32
      Size = 2
    end
    object CDSet2PTM_PTMPY: TBCDField
      FieldName = 'PTM_PTMPY'
      Precision = 32
      Size = 2
    end
    object CDSet2PTM_OTPY: TBCDField
      FieldName = 'PTM_OTPY'
      Precision = 32
      Size = 2
    end
    object CDSet2BNS: TBCDField
      FieldName = 'BNS'
      Precision = 32
      Size = 2
    end
    object CDSet2SPC_BNS: TBCDField
      FieldName = 'SPC_BNS'
      Precision = 32
      Size = 2
    end
    object CDSet2PTRAIN_MN: TBCDField
      FieldName = 'PTRAIN_MN'
      Precision = 32
      Size = 2
    end
    object CDSet2ATT_ALW: TBCDField
      FieldName = 'ATT_ALW'
      Precision = 32
      Size = 2
    end
    object CDSet2INCNTIV: TBCDField
      FieldName = 'INCNTIV'
      Precision = 32
      Size = 2
    end
    object CDSet2NOREST_ALW: TBCDField
      FieldName = 'NOREST_ALW'
      Precision = 32
      Size = 2
    end
    object CDSet2PY_GATAX: TBCDField
      FieldName = 'PY_GATAX'
      Precision = 32
      Size = 2
    end
    object CDSet2PY_TAX_D: TBCDField
      FieldName = 'PY_TAX_D'
      Precision = 32
      Size = 2
    end
    object CDSet2PY_FUND_MN: TBCDField
      FieldName = 'PY_FUND_MN'
      Precision = 32
      Size = 2
    end
    object CDSet2PY_GATAX_C: TBCDField
      FieldName = 'PY_GATAX_C'
      Precision = 32
      Size = 2
    end
    object CDSet2PY_RES_TAX: TBCDField
      FieldName = 'PY_RES_TAX'
      Precision = 32
      Size = 2
    end
    object CDSet2BNS_GATAX: TBCDField
      FieldName = 'BNS_GATAX'
      Precision = 32
      Size = 2
    end
    object CDSet2BNS_TAX_D: TBCDField
      FieldName = 'BNS_TAX_D'
      Precision = 32
      Size = 2
    end
    object CDSet2BNS_FUND_MN: TBCDField
      FieldName = 'BNS_FUND_MN'
      Precision = 32
      Size = 2
    end
    object CDSet2BNS_GATAX_C: TBCDField
      FieldName = 'BNS_GATAX_C'
      Precision = 32
      Size = 2
    end
    object CDSet2BNS_RES_TAX: TBCDField
      FieldName = 'BNS_RES_TAX'
      Precision = 32
      Size = 2
    end
    object CDSet2JAEH_SVG: TBCDField
      FieldName = 'JAEH_SVG'
      Precision = 32
      Size = 2
    end
    object CDSet2WKER_SVG: TBCDField
      FieldName = 'WKER_SVG'
      Precision = 32
      Size = 2
    end
    object CDSet2RURAL_TAX: TBCDField
      FieldName = 'RURAL_TAX'
      Precision = 32
      Size = 2
    end
    object CDSet2EXEMPT: TBCDField
      FieldName = 'EXEMPT'
      Precision = 32
      Size = 2
    end
    object CDSet2TEACH_MN: TBCDField
      FieldName = 'TEACH_MN'
      Precision = 32
      Size = 2
    end
    object CDSet2TEACH_LND: TBCDField
      FieldName = 'TEACH_LND'
      Precision = 32
      Size = 2
    end
    object CDSet2NPEN_MONY: TBCDField
      FieldName = 'NPEN_MONY'
      Precision = 32
      Size = 2
    end
    object CDSet2CAREINS_MN: TBCDField
      FieldName = 'CAREINS_MN'
      Precision = 32
      Size = 2
    end
    object CDSet2VILBNK_RPY: TBCDField
      FieldName = 'VILBNK_RPY'
      Precision = 32
      Size = 0
    end
    object CDSet2UNFEE_DED: TBCDField
      FieldName = 'UNFEE_DED'
      Precision = 32
      Size = 2
    end
    object CDSet2DON_DED: TBCDField
      FieldName = 'DON_DED'
      Precision = 32
      Size = 2
    end
    object CDSet2LFUND_DED: TBCDField
      FieldName = 'LFUND_DED'
      Precision = 32
      Size = 2
    end
    object CDSet2ASCN_DED: TBCDField
      FieldName = 'ASCN_DED'
      Precision = 32
      Size = 2
    end
    object CDSet2HAMSU_DED: TBCDField
      FieldName = 'HAMSU_DED'
      Precision = 32
      Size = 2
    end
    object CDSet2PARKI_DED: TBCDField
      FieldName = 'PARKI_DED'
      Precision = 32
      Size = 2
    end
    object CDSet2BNKLN_DED: TBCDField
      FieldName = 'BNKLN_DED'
      Precision = 32
      Size = 2
    end
    object CDSet2DONAT_MONY: TBCDField
      FieldName = 'DONAT_MONY'
      Precision = 32
      Size = 2
    end
    object CDSet2OTH_TENNIS: TBCDField
      FieldName = 'OTH_TENNIS'
      Precision = 32
      Size = 2
    end
    object CDSet2OTH_DR: TBCDField
      FieldName = 'OTH_DR'
      Precision = 32
      Size = 2
    end
    object CDSet2OTH_INLAB: TBCDField
      FieldName = 'OTH_INLAB'
      Precision = 32
      Size = 2
    end
    object CDSet2OTH_D_MN1: TBCDField
      FieldName = 'OTH_D_MN1'
      Precision = 32
      Size = 2
    end
    object CDSet2OTH_D_MN2: TBCDField
      FieldName = 'OTH_D_MN2'
      Precision = 32
      Size = 2
    end
    object CDSet2DEPOSIT: TBCDField
      FieldName = 'DEPOSIT'
      Precision = 32
      Size = 2
    end
    object CDSet2BOOK_MAGA: TBCDField
      FieldName = 'BOOK_MAGA'
      Precision = 32
      Size = 2
    end
    object CDSet2EMP_INS: TBCDField
      FieldName = 'EMP_INS'
      Precision = 32
      Size = 2
    end
    object CDSet2INDI_INS: TBCDField
      FieldName = 'INDI_INS'
      Precision = 32
      Size = 2
    end
    object CDSet2D_MONY_SUM: TBCDField
      FieldName = 'D_MONY_SUM'
      Precision = 32
      Size = 2
    end
    object CDSet2PY_T_SUM: TBCDField
      FieldName = 'PY_T_SUM'
      Precision = 32
      Size = 2
    end
    object CDSet2NETINCOM: TBCDField
      FieldName = 'NETINCOM'
      Precision = 32
      Size = 2
    end
    object CDSet2CREDIT_FS: TBCDField
      FieldName = 'CREDIT_FS'
      Precision = 32
      Size = 2
    end
    object CDSet2ONWTCH_MN: TBCDField
      FieldName = 'ONWTCH_MN'
      Precision = 32
      Size = 2
    end
    object CDSet2TVAC_BON: TBCDField
      FieldName = 'TVAC_BON'
      Precision = 32
      Size = 2
    end
    object CDSet2RSRCH_ALW: TBCDField
      FieldName = 'RSRCH_ALW'
      Precision = 32
      Size = 2
    end
    object CDSet2NT_TEACH_S: TBCDField
      FieldName = 'NT_TEACH_S'
      Precision = 32
      Size = 2
    end
    object CDSet2FX_EDU_S: TBCDField
      FieldName = 'FX_EDU_S'
      Precision = 32
      Size = 2
    end
    object CDSet2TEXT_RSRCH: TBCDField
      FieldName = 'TEXT_RSRCH'
      Precision = 32
      Size = 2
    end
    object CDSet2PROF_RSRCH: TBCDField
      FieldName = 'PROF_RSRCH'
      Precision = 32
      Size = 2
    end
    object CDSet2PROF_DENBN: TBCDField
      FieldName = 'PROF_DENBN'
      Precision = 32
      Size = 2
    end
    object CDSet2TVAC_WKALW: TBCDField
      FieldName = 'TVAC_WKALW'
      Precision = 32
      Size = 2
    end
    object CDSet2COO_TRT_ALW: TBCDField
      FieldName = 'COO_TRT_ALW'
      Precision = 32
      Size = 2
    end
    object CDSet2SP_C_ALW: TBCDField
      FieldName = 'SP_C_ALW'
      Precision = 32
      Size = 2
    end
    object CDSet2SP_P_ALW: TBCDField
      FieldName = 'SP_P_ALW'
      Precision = 32
      Size = 2
    end
    object CDSet2SP_E_ALW: TBCDField
      FieldName = 'SP_E_ALW'
      Precision = 32
      Size = 2
    end
    object CDSet2NORMAL_SAL: TBCDField
      FieldName = 'NORMAL_SAL'
      Precision = 32
      Size = 2
    end
    object CDSet2SSN: TStringField
      FieldName = 'SSN'
      EditMask = '######-#######;0;_'
      Size = 13
    end
    object CDSet2NPEN_DCSN: TBCDField
      FieldName = 'NPEN_DCSN'
      Precision = 32
      Size = 2
    end
    object CDSet2RETCOM_ALW: TBCDField
      FieldName = 'RETCOM_ALW'
      Precision = 32
      Size = 2
    end
    object CDSet2RETCOM_D_MN: TBCDField
      FieldName = 'RETCOM_D_MN'
      Precision = 32
      Size = 2
    end
    object CDSet2UNFEE_MN: TBCDField
      FieldName = 'UNFEE_MN'
      Precision = 32
      Size = 2
    end
    object CDSet2CON_TRT_ALW: TBCDField
      FieldName = 'CON_TRT_ALW'
      Precision = 32
      Size = 2
    end
    object CDSet2JD_ALW: TBCDField
      FieldName = 'JD_ALW'
      Precision = 32
      Size = 2
    end
    object CDSet2OTH5_ALW: TBCDField
      FieldName = 'OTH5_ALW'
      Precision = 32
      Size = 2
    end
    object CDSet2SDAY_ALW: TBCDField
      FieldName = 'SDAY_ALW'
      Precision = 32
      Size = 2
    end
    object CDSet2SPARE_1: TBCDField
      FieldName = 'SPARE_1'
      Precision = 32
      Size = 2
    end
    object CDSet2SPARE_2: TBCDField
      FieldName = 'SPARE_2'
      Precision = 32
      Size = 2
    end
    object CDSet2STVAC_BON: TBCDField
      FieldName = 'STVAC_BON'
      Precision = 32
      Size = 2
    end
    object CDSet2OTHER_PY3: TBCDField
      FieldName = 'OTHER_PY3'
      Precision = 32
      Size = 2
    end
    object CDSet2WFARE_ALW: TBCDField
      FieldName = 'WFARE_ALW'
      Precision = 32
      Size = 2
    end
    object CDSet2OTH_WFARE: TBCDField
      FieldName = 'OTH_WFARE'
      Precision = 32
      Size = 2
    end
    object CDSet2BNS_ALW: TBCDField
      FieldName = 'BNS_ALW'
      Precision = 32
      Size = 2
    end
  end
end
