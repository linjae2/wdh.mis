object GE4506R0: TGE4506R0
  Left = 56
  Top = 110
  Width = 1164
  Height = 660
  Caption = 'GE4506R0'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = True
  Scaled = False
  PixelsPerInch = 96
  TextHeight = 13
  object QuickRep1: TQuickRep
    Left = 1
    Top = -5
    Width = 1123
    Height = 794
    Frame.Color = clBlack
    Frame.DrawTop = False
    Frame.DrawBottom = False
    Frame.DrawLeft = False
    Frame.DrawRight = False
    DataSet = CDSet_MtrQry
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = #44404#47548#52404
    Font.Style = [fsBold]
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
    object DetailBand1: TQRBand
      Left = 38
      Top = 186
      Width = 1047
      Height = 36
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
        95.250000000000000000
        2770.187500000000000000)
      BandType = rbDetail
      object TQRDBText
        Left = 82
        Top = 81
        Width = 55
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          216.958333333333300000
          214.312500000000000000
          145.520833333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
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
      object TQRDBText
        Left = 140
        Top = 81
        Width = 16
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          370.416666666666700000
          214.312500000000000000
          42.333333333333330000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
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
      object TQRDBText
        Left = 82
        Top = 81
        Width = 55
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          216.958333333333300000
          214.312500000000000000
          145.520833333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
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
      object TQRDBText
        Left = 140
        Top = 81
        Width = 16
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          370.416666666666700000
          214.312500000000000000
          42.333333333333330000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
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
      object QRDBT1: TQRDBText
        Left = 4
        Top = 4
        Width = 57
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          10.583333333333330000
          10.583333333333330000
          150.812500000000000000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet_MtrQry
        DataField = 'MTR_CD'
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
      object QRDBT2: TQRDBText
        Left = 64
        Top = 4
        Width = 16
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          169.333333333333300000
          10.583333333333330000
          42.333333333333330000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet_MtrQry
        DataField = 'MTR_SUBCD'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        OnPrint = QRDBT2Print
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 9
      end
      object QRDBT5: TQRDBText
        Left = 231
        Top = 20
        Width = 126
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          611.187500000000000000
          52.916666666666670000
          333.375000000000000000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet_MtrQry
        DataField = 'SZ'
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
      object QRDBT6: TQRDBText
        Left = 459
        Top = 4
        Width = 91
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          1214.437500000000000000
          10.583333333333330000
          240.770833333333300000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet_MtrQry
        DataField = 'BASIC_QTY'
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
      object QRDBT7: TQRDBText
        Left = 459
        Top = 20
        Width = 91
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          1214.437500000000000000
          52.916666666666670000
          240.770833333333300000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet_MtrQry
        DataField = 'BASIC_MONY'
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
      object QRDBT8: TQRDBText
        Left = 551
        Top = 4
        Width = 90
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          1457.854166666667000000
          10.583333333333330000
          238.125000000000000000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet_MtrQry
        DataField = 'PUTIN_SUM_QTY'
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
      object QRDBT9: TQRDBText
        Left = 551
        Top = 20
        Width = 90
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          1457.854166666667000000
          52.916666666666670000
          238.125000000000000000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet_MtrQry
        DataField = 'PUTIN_SUM_MONY'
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
      object QRDBT10: TQRDBText
        Left = 642
        Top = 4
        Width = 94
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          1698.625000000000000000
          10.583333333333330000
          248.708333333333300000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet_MtrQry
        DataField = 'TOUT_SUM_QTY'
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
      object QRDBT11: TQRDBText
        Left = 642
        Top = 20
        Width = 94
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          1698.625000000000000000
          52.916666666666670000
          248.708333333333300000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet_MtrQry
        DataField = 'TOUT_SUM_MONY'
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
      object QRDBT12: TQRDBText
        Left = 738
        Top = 4
        Width = 95
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          1952.625000000000000000
          10.583333333333330000
          251.354166666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet_MtrQry
        DataField = 'caBACK_QTY'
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
      object QRDBT13: TQRDBText
        Left = 738
        Top = 20
        Width = 95
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          1952.625000000000000000
          52.916666666666670000
          251.354166666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet_MtrQry
        DataField = 'caBACK_MONY'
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
      object QRDBT14: TQRDBText
        Left = 833
        Top = 4
        Width = 105
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          2203.979166666667000000
          10.583333333333330000
          277.812500000000000000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet_MtrQry
        DataField = 'ADJ_SUM_QTY'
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
      object QRDBT15: TQRDBText
        Left = 833
        Top = 20
        Width = 105
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          2203.979166666667000000
          52.916666666666670000
          277.812500000000000000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet_MtrQry
        DataField = 'ADJ_SUM_MONY'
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
      object QRDBT16: TQRDBText
        Left = 940
        Top = 4
        Width = 105
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          2487.083333333333000000
          10.583333333333330000
          277.812500000000000000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet_MtrQry
        DataField = 'END_QTY'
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
      object QRDBT17: TQRDBText
        Left = 940
        Top = 20
        Width = 105
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          2487.083333333333000000
          52.916666666666670000
          277.812500000000000000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet_MtrQry
        DataField = 'END_MONY'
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
      object QRDBT3: TQRDBText
        Left = 88
        Top = 4
        Width = 272
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          232.833333333333300000
          10.583333333333330000
          719.666666666666800000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet_MtrQry
        DataField = 'MTR_NM_KOR'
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
      object QRDBT4: TQRDBText
        Left = 88
        Top = 20
        Width = 136
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          232.833333333333300000
          52.916666666666670000
          359.833333333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet_MtrQry
        DataField = 'VENDOR_NM'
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
      object DBEdit1: TDBEdit
        Left = 406
        Top = 36
        Width = 225
        Height = 21
        DataField = 'LST_PRC'
        ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
        TabOrder = 21
      end
      object DBEdit2: TDBEdit
        Left = 350
        Top = 38
        Width = 17
        Height = 21
        DataField = 'CONT_YN'
        ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
        TabOrder = 22
      end
      object QRDBT18: TQRDBText
        Left = 362
        Top = 21
        Width = 93
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          957.791666666666800000
          55.562500000000000000
          246.062500000000000000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet_MtrQry
        DataField = 'LST_PRC'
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
      object QRDBT19: TQRDBText
        Left = 380
        Top = 2
        Width = 57
        Height = 15
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          39.687500000000000000
          1005.416666666667000000
          5.291666666666667000
          150.812500000000000000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet_MtrQry
        DataField = 'CONT_YN'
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
    object TitleBand1: TQRBand
      Left = 38
      Top = 145
      Width = 1047
      Height = 39
      Frame.Color = clBlack
      Frame.DrawTop = True
      Frame.DrawBottom = True
      Frame.DrawLeft = True
      Frame.DrawRight = True
      AlignToBottom = False
      Color = clWhite
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = #44404#47548#52404
      Font.Style = []
      ForceNewColumn = False
      ForceNewPage = False
      ParentFont = False
      Size.Values = (
        103.187500000000000000
        2770.187500000000000000)
      BandType = rbColumnHeader
      object QRLabel9: TQRLabel
        Left = 6
        Top = 5
        Width = 53
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          15.875000000000000000
          13.229166666666670000
          140.229166666666700000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #47932#54408#53076#46300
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
      object QRLabel10: TQRLabel
        Left = 86
        Top = 5
        Width = 54
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          227.541666666666700000
          13.229166666666670000
          142.875000000000000000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #47932' '#54408' '#47749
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
      object QRLabel11: TQRLabel
        Left = 582
        Top = 5
        Width = 60
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          1539.875000000000000000
          13.229166666666670000
          158.750000000000000000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #51077#44256' '#49688#47049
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
      object QRLabel12: TQRLabel
        Left = 583
        Top = 24
        Width = 60
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          1542.520833333333000000
          63.500000000000000000
          158.750000000000000000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #51077#44256' '#44552#50529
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
      object QRLabel13: TQRLabel
        Left = 686
        Top = 5
        Width = 53
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          1815.041666666667000000
          13.229166666666670000
          140.229166666666700000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #48520#52636#49688#47049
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
      object QRLabel15: TQRLabel
        Left = 686
        Top = 24
        Width = 53
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          1815.041666666667000000
          63.500000000000000000
          140.229166666666700000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #48520#52636#44552#50529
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
      object QRLabel16: TQRLabel
        Left = 86
        Top = 24
        Width = 66
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          227.541666666666700000
          63.500000000000000000
          174.625000000000000000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #44277#44553#50629#52404#47749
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
      object QRLabel5: TQRLabel
        Left = 230
        Top = 23
        Width = 34
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          608.541666666666800000
          60.854166666666680000
          89.958333333333320000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #44508' '#44201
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
      object QRLabel6: TQRLabel
        Left = 471
        Top = 5
        Width = 79
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          1246.187500000000000000
          13.229166666666670000
          209.020833333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #50900#52488#51116#44256#49688#47049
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
      object QRLabel17: TQRLabel
        Left = 471
        Top = 24
        Width = 79
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          1246.187500000000000000
          63.500000000000000000
          209.020833333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #50900#52488#51116#44256#44552#50529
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
        Left = 774
        Top = 5
        Width = 60
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          2047.875000000000000000
          13.229166666666670000
          158.750000000000000000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #48152#45225' '#49688#47049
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
      object QRLabel21: TQRLabel
        Left = 774
        Top = 24
        Width = 60
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          2047.875000000000000000
          63.500000000000000000
          158.750000000000000000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #48152#45225' '#44552#50529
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
      object QRLabel22: TQRLabel
        Left = 964
        Top = 5
        Width = 79
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          2550.583333333333000000
          13.229166666666670000
          209.020833333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #50900#47568#51116#44256#49688#47049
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
      object QRLabel23: TQRLabel
        Left = 964
        Top = 24
        Width = 79
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          2550.583333333333000000
          63.500000000000000000
          209.020833333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #50900#47568#51116#44256#44552#50529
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
      object QRLabel14: TQRLabel
        Left = 880
        Top = 5
        Width = 60
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          2328.333333333333000000
          13.229166666666670000
          158.750000000000000000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #51312#51221' '#49688#47049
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
      object QRLabel18: TQRLabel
        Left = 880
        Top = 24
        Width = 60
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          2328.333333333333000000
          63.500000000000000000
          158.750000000000000000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #51312#51221' '#44552#50529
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
      object QRLabel27: TQRLabel
        Left = 395
        Top = 24
        Width = 27
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          1045.104166666667000000
          63.500000000000000000
          71.437500000000000000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #45800#44032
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
      object QRLabel28: TQRLabel
        Left = 369
        Top = 6
        Width = 79
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          976.312500000000000000
          15.875000000000000000
          209.020833333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #45800#44032#44228#50557#50668#48512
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
    end
    object SummaryBand1: TQRBand
      Left = 38
      Top = 252
      Width = 1047
      Height = 29
      Frame.Color = clBlack
      Frame.DrawTop = True
      Frame.DrawBottom = False
      Frame.DrawLeft = False
      Frame.DrawRight = False
      AlignToBottom = False
      Color = 14411752
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        76.729166666666680000
        2770.187500000000000000)
      BandType = rbSummary
      object QRLabel20: TQRLabel
        Left = 3
        Top = 7
        Width = 151
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          7.937500000000000000
          18.520833333333330000
          399.520833333333400000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #49436#50872#49884#51109#50528#51064#52824#44284#48337#50896
        Color = 14411752
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRExpr3: TQRExpr
        Left = 551
        Top = 7
        Width = 89
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          1457.854166666667000000
          18.520833333333340000
          235.479166666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        Color = 14411752
        ParentFont = False
        ResetAfterPrint = False
        Transparent = False
        WordWrap = True
        Expression = 'SUM(CDSet_MtrQry.PUTIN_SUM_MONY)'
        Mask = '#,##0.##'
        FontSize = 10
      end
      object QRExpr6: TQRExpr
        Left = 737
        Top = 7
        Width = 92
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          1949.979166666667000000
          18.520833333333330000
          243.416666666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        Color = 14411752
        ParentFont = False
        ResetAfterPrint = False
        Transparent = False
        WordWrap = True
        Expression = 'SUM(CDSet_MtrQry.caBACK_MONY)'
        Mask = '#,##0.##'
        FontSize = 10
      end
      object QRExpr8: TQRExpr
        Left = 837
        Top = 7
        Width = 101
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          2214.562500000000000000
          18.520833333333330000
          267.229166666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        Color = 14411752
        ParentFont = False
        ResetAfterPrint = False
        Transparent = False
        WordWrap = True
        Expression = 'SUM(CDSet_MtrQry.ADJ_SUM_MONY)'
        Mask = '#,##0.##'
        FontSize = 10
      end
      object QRExpr9: TQRExpr
        Left = 643
        Top = 7
        Width = 93
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          1701.270833333333000000
          18.520833333333330000
          246.062500000000000000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        Color = 14411752
        ParentFont = False
        ResetAfterPrint = False
        Transparent = False
        WordWrap = True
        Expression = 'SUM(CDSet_MtrQry.TOUT_SUM_MONY)'
        Mask = '#,##0.##'
        FontSize = 10
      end
      object QRLabel25: TQRLabel
        Left = 404
        Top = 8
        Width = 39
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          1068.916666666667000000
          21.166666666666670000
          103.187500000000000000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #52509' '#50529
        Color = 14411752
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRExpr1: TQRExpr
        Left = 458
        Top = 7
        Width = 89
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          1211.791666666667000000
          18.520833333333340000
          235.479166666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        Color = 14411752
        ParentFont = False
        ResetAfterPrint = False
        Transparent = False
        WordWrap = True
        Expression = 'SUM(CDSet_MtrQry.BASIC_MONY)'
        Mask = '#,##0.##'
        FontSize = 10
      end
      object QRExpr2: TQRExpr
        Left = 943
        Top = 7
        Width = 100
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          2495.020833333333000000
          18.520833333333340000
          264.583333333333400000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        Color = 14411752
        ParentFont = False
        ResetAfterPrint = False
        Transparent = False
        WordWrap = True
        Expression = 'SUM(CDSet_MtrQry.END_MONY)'
        Mask = '#,##0.##'
        FontSize = 10
      end
    end
    object PageHeaderBand1: TQRBand
      Left = 38
      Top = 38
      Width = 1047
      Height = 107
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
        283.104166666666700000
        2770.187500000000000000)
      BandType = rbPageHeader
      object QRLabel1: TQRLabel
        Left = 416
        Top = 22
        Width = 215
        Height = 20
        Frame.Color = clBlack
        Frame.DrawTop = True
        Frame.DrawBottom = True
        Frame.DrawLeft = True
        Frame.DrawRight = True
        Size.Values = (
          52.916666666666670000
          1100.666666666667000000
          58.208333333333340000
          568.854166666666700000)
        Alignment = taCenter
        AlignToBand = True
        AutoSize = True
        AutoStretch = False
        Caption = #47932#54408' '#48320#46041' '#51665#44228' '#45824#51109' '
        Color = clWhite
        Font.Charset = HANGEUL_CHARSET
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
        Left = 6
        Top = 81
        Width = 67
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          15.875000000000000000
          214.312500000000000000
          177.270833333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #44592#51456#45380#50900' :'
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
      object QRLabel4: TQRLabel
        Left = 6
        Top = 57
        Width = 69
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          15.875000000000000000
          150.812500000000000000
          182.562500000000000000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #48512'    '#49436' :'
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
      object QRLabel2: TQRLabel
        Left = 6
        Top = 8
        Width = 57
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          15.875000000000000000
          21.166666666666670000
          150.812500000000000000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = 'GE4506R0'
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
      object QRLabel7: TQRLabel
        Left = 859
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
          2272.770833333333000000
          150.812500000000000000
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
      object QRLabel8: TQRLabel
        Left = 859
        Top = 81
        Width = 43
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          2272.770833333333000000
          214.312500000000000000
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
      object QRSysData2: TQRSysData
        Left = 908
        Top = 56
        Width = 78
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          2402.416666666667000000
          148.166666666666700000
          206.375000000000000000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        Color = clWhite
        Data = qrsDateTime
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        FontSize = 9
      end
      object QRSysData3: TQRSysData
        Left = 909
        Top = 80
        Width = 50
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          2405.062500000000000000
          211.666666666666700000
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
      object qrlblFROM_DTE: TQRLabel
        Left = 80
        Top = 82
        Width = 80
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          211.666666666666700000
          216.958333333333300000
          211.666666666666700000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = 'qrlblFROM_DTE'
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
      object qrlblDept_nm: TQRLabel
        Left = 140
        Top = 59
        Width = 104
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          370.416666666666700000
          156.104166666666700000
          275.166666666666700000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = 'qrlblDept_nm'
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
      object qrlblTO_DTE: TQRLabel
        Left = 182
        Top = 82
        Width = 101
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          481.541666666666700000
          216.958333333333300000
          267.229166666666700000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = 'qrlblTO_DTE'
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
      object QRLb11: TQRLabel
        Left = 168
        Top = 82
        Width = 8
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          444.500000000000000000
          216.958333333333400000
          21.166666666666670000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = '~'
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
      object qrlblDept_cd: TQRLabel
        Left = 82
        Top = 58
        Width = 50
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          216.958333333333400000
          153.458333333333300000
          132.291666666666700000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = 'qrlblDept_cd'
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
    end
    object QRGroup1: TQRGroup
      Left = 38
      Top = 184
      Width = 1047
      Height = 2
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
        5.291666666666667000
        2770.187500000000000000)
      Expression = 'CDSet_MtrQry.ACCT_CD'
      FooterBand = QRBand1
      Master = QuickRep1
      ReprintOnNewPage = False
    end
    object QRBand1: TQRBand
      Left = 38
      Top = 222
      Width = 1047
      Height = 30
      Frame.Color = clBlack
      Frame.DrawTop = False
      Frame.DrawBottom = False
      Frame.DrawLeft = False
      Frame.DrawRight = False
      AlignToBottom = False
      Color = 14145495
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        79.375000000000000000
        2770.187500000000000000)
      BandType = rbGroupFooter
      object QRExpr4: TQRExpr
        Left = 552
        Top = 8
        Width = 87
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          1460.500000000000000000
          21.166666666666670000
          230.187500000000000000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        Color = 14145495
        ParentFont = False
        ResetAfterPrint = True
        Transparent = False
        WordWrap = True
        Expression = 'SUM(CDSet_MtrQry.PUTIN_SUM_MONY)'
        Mask = '#,##0.##'
        FontSize = 10
      end
      object QRExpr5: TQRExpr
        Left = 737
        Top = 7
        Width = 94
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          1949.979166666667000000
          18.520833333333330000
          248.708333333333300000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        Color = 14145495
        ParentFont = False
        ResetAfterPrint = True
        Transparent = False
        WordWrap = True
        Expression = 'SUM(CDSet_MtrQry.caBACK_MONY)'
        Mask = '#,##0.##'
        FontSize = 10
      end
      object QRExpr7: TQRExpr
        Left = 834
        Top = 7
        Width = 104
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          2206.625000000000000000
          18.520833333333330000
          275.166666666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        Color = 14145495
        ParentFont = False
        ResetAfterPrint = True
        Transparent = False
        WordWrap = True
        Expression = 'SUM(CDSet_MtrQry.ADJ_SUM_MONY)'
        Mask = '#,##0.##'
        FontSize = 10
      end
      object QRExpr10: TQRExpr
        Left = 642
        Top = 7
        Width = 93
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          1698.625000000000000000
          18.520833333333330000
          246.062500000000000000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        Color = 14145495
        ParentFont = False
        ResetAfterPrint = True
        Transparent = False
        WordWrap = True
        Expression = 'SUM(CDSet_MtrQry.TOUT_SUM_MONY)'
        Mask = '#,##0.##'
        FontSize = 10
      end
      object QRLabel24: TQRLabel
        Left = 404
        Top = 8
        Width = 39
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          1068.916666666667000000
          21.166666666666670000
          103.187500000000000000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #54633' '#44228
        Color = 14145495
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRExpr11: TQRExpr
        Left = 456
        Top = 7
        Width = 93
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          1206.500000000000000000
          18.520833333333340000
          246.062500000000000000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        Color = 14145495
        ParentFont = False
        ResetAfterPrint = True
        Transparent = False
        WordWrap = True
        Expression = 'SUM(CDSet_MtrQry.BASIC_MONY)'
        Mask = '#,##0.##'
        FontSize = 10
      end
      object QRExpr12: TQRExpr
        Left = 942
        Top = 7
        Width = 102
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          2492.375000000000000000
          18.520833333333340000
          269.875000000000000000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        Color = 14145495
        ParentFont = False
        ResetAfterPrint = True
        Transparent = False
        WordWrap = True
        Expression = 'SUM(CDSet_MtrQry.END_MONY)'
        Mask = '#,##0.##'
        FontSize = 10
      end
      object QRDBText1: TQRDBText
        Left = 152
        Top = 8
        Width = 81
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          402.166666666666700000
          21.166666666666670000
          214.312500000000000000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = 14145495
        DataSet = CDSet_MtrQry
        DataField = 'ACCT_CD'
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRLabel26: TQRLabel
        Left = 63
        Top = 8
        Width = 61
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          166.687500000000000000
          21.166666666666670000
          161.395833333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #44228#51221#44284#47785
        Color = 14145495
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
    end
  end
  object CDSet_MtrQry: TADOQuery
    Connection = DM0.ADOConnection1
    CursorType = ctStatic
    OnCalcFields = CDSet_MtrQryCalcFields
    Parameters = <>
    SQL.Strings = (
      ''
      ''
      'SELECT  C.ACCT_CD'
      '       ,C.ASSET_CLS'
      '       ,C.MTR_CD'
      '       ,C.MTR_SUBCD'
      '       ,B.MGT_DEPT'
      '       ,C.MTR_NM_KOR'
      '       ,C.MTR_NM_ENG2'
      '       ,C.SZ'
      '       ,C.UNT'
      '       ,C.MAKER_CD'
      
        '       ,(SELECT VENDOR_NM                                       ' +
        '          '
      
        '           FROM GEVNDIFT                                        ' +
        '       '
      
        '         WHERE VENDOR_CD = (SELECT VENDOR_CD                    ' +
        '      '
      
        '                                             FROM GEMTCDIT      ' +
        '                     '
      
        '                                           WHERE ASSET_CLS = C.A' +
        'SSET_CLS            '
      
        '                                                AND MTR_CD = C.M' +
        'TR_CD                  '
      
        '                                                AND MTR_SUBCD = ' +
        'C.MTR_SUBCD)) VENDOR_NM'
      '       ,(SELECT LST_PRC'
      '           FROM GEMTCDIT'
      '         WHERE ASSET_CLS = C.ASSET_CLS'
      '              AND MTR_CD = C.MTR_CD'
      '              AND MTR_SUBCD = C.MTR_SUBCD)  LST_PRC'
      '       ,(SELECT PRC_CONT_YN'
      '           FROM GEMTCDIT'
      '         WHERE ASSET_CLS = C.ASSET_CLS'
      '              AND MTR_CD = C.MTR_CD'
      '              AND MTR_SUBCD = C.MTR_SUBCD) CONT_YN'
      '       ,(SELECT MAKER_NM'
      '           FROM GEMANCOT'
      '          WHERE MAKER_CD = C.MAKER_CD)           MAKER_NM'
      '       ,(SELECT B_M_STCK_QTY'
      '           FROM GEMTSTDT'
      '          WHERE DTE    < '#39'2004-09'#39'||'#39'-01'#39
      '            AND ASSET_CLS = C.ASSET_CLS'
      '            AND MTR_CD    = C.MTR_CD'
      '            AND MTR_SUBCD = C.MTR_SUBCD'
      '       GROUP BY ASSET_CLS, MTR_CD, MTR_SUBCD'
      '         HAVING DTE = MAX(DTE) )                 BASIC_QTY'
      '       ,(SELECT B_M_STCK_MONY'
      '           FROM GEMTSTDT'
      '          WHERE DTE    < '#39'2004-09'#39'||'#39'-01'#39
      '            AND ASSET_CLS = C.ASSET_CLS'
      '            AND MTR_CD    = C.MTR_CD'
      '            AND MTR_SUBCD = C.MTR_SUBCD'
      '       GROUP BY ASSET_CLS, MTR_CD, MTR_SUBCD'
      '         HAVING DTE = MAX(DTE) )                 BASIC_MONY'
      
        '       ,COUNT(A.MTR_CD)                          INOUT_CNT      ' +
        '             '
      '       ,SUM(ISNULL(A.PUTIN_SUM_QTY        , 0))  PUTIN_SUM_QTY'
      '       ,SUM(ISNULL(A.TOUT_SUM_QTY         , 0))  TOUT_SUM_QTY'
      
        '       ,SUM(ISNULL(A.BACK_PUTIN_SUM_QTY   , 0))  BACK_PUTIN_SUM_' +
        'QTY'
      
        '       ,SUM(ISNULL(A.BACK_POUT_SUM_QTY    , 0))  BACK_POUT_SUM_Q' +
        'TY'
      '       ,SUM(ISNULL(A.ADJ_SUM_QTY          , 0))  ADJ_SUM_QTY'
      '       ,SUM(ISNULL(A.PUTIN_SUM_MONY       , 0))  PUTIN_SUM_MONY'
      '       ,SUM(ISNULL(A.TOUT_SUM_MONY        , 0))  TOUT_SUM_MONY'
      
        '       ,SUM(ISNULL(A.BACK_PUTIN_SUM_MONY  , 0))  BACK_PUTIN_SUM_' +
        'MONY'
      
        '       ,SUM(ISNULL(A.BACK_POUT_SUM_MONY   , 0))  BACK_POUT_SUM_M' +
        'ONY'
      '       ,SUM(ISNULL(A.ADJ_SUM_MONY         , 0))  ADJ_SUM_MONY'
      '       ,(SELECT B_M_STCK_QTY'
      '           FROM GEMTSTDT'
      '          WHERE DTE    <= '#39'2004-12'#39'||'#39'-31'#39
      '            AND ASSET_CLS = C.ASSET_CLS'
      '            AND MTR_CD    = C.MTR_CD'
      '            AND MTR_SUBCD = C.MTR_SUBCD'
      '       GROUP BY ASSET_CLS, MTR_CD, MTR_SUBCD'
      '         HAVING DTE = MAX(DTE)  )                END_QTY'
      '       ,(SELECT B_M_STCK_MONY'
      '           FROM GEMTSTDT'
      '          WHERE DTE    <= '#39'2004-12'#39'||'#39'-31'#39
      '            AND ASSET_CLS = C.ASSET_CLS'
      '            AND MTR_CD    = C.MTR_CD'
      '            AND MTR_SUBCD = C.MTR_SUBCD'
      '       GROUP BY ASSET_CLS, MTR_CD, MTR_SUBCD'
      '         HAVING DTE = MAX(DTE) )                 END_MONY'
      '  FROM (SELECT A.ASSET_CLS'
      '              ,A.MTR_CD'
      '              ,A.MTR_SUBCD'
      '              ,A.B_M_STCK_QTY'
      '              ,A.B_M_STCK_MONY'
      '              ,A.PUTIN_SUM_QTY'
      '              ,A.TOUT_SUM_QTY'
      '              ,A.BACK_PUTIN_SUM_QTY'
      '              ,A.BACK_POUT_SUM_QTY'
      '              ,A.ADJ_SUM_QTY'
      '              ,A.PUTIN_SUM_MONY'
      '              ,A.TOUT_SUM_MONY'
      '              ,A.BACK_PUTIN_SUM_MONY'
      '              ,A.BACK_POUT_SUM_MONY'
      '              ,A.ADJ_SUM_MONY'
      '          FROM GEMTSTDT A'
      '         WHERE A.DTE    BETWEEN'#39'2004-09'#39'||'#39'-01'#39
      '                            AND '#39'2004-12'#39'  ||'#39'-31'#39') A'
      
        '            ,( SELECT ASSET_CLS, MTR_CD, MTR_SUBCD, INIT_YM, MGT' +
        '_DEPT'
      '              FROM GEMTINIT'
      '             WHERE INIT_YM BETWEEN'#39'2004-09'#39
      '                               AND '#39'2004-12'#39
      '               AND MGT_DEPT   = '#39'22BB'#39
      '            GROUP BY  ASSET_CLS, MTR_CD, MTR_SUBCD'
      '            HAVING INIT_YM = MAX(INIT_YM)   ) B'
      '            ,GEMTCDIT C'
      'WHERE A.ASSET_CLS =* B.ASSET_CLS'
      '  AND A.MTR_CD    =* B.MTR_CD'
      '  AND A.MTR_SUBCD =* B.MTR_SUBCD'
      '  AND B.ASSET_CLS =  C.ASSET_CLS'
      '  AND B.MTR_CD    =  C.MTR_CD'
      '  AND B.MTR_SUBCD =  C.MTR_SUBCD'
      '  AND C.ASSET_CLS = '#39'1'#39
      '  AND C.MTR_CD  BETWEEN ISNULL(RTRIM('#39#39'),C.MTR_CD)'
      '                    AND ISNULL(RTRIM('#39#39')  ,C.MTR_CD)'
      '  AND C.ACCT_CD BETWEEN ISNULL(RTRIM('#39#39'),C.ACCT_CD)'
      '                    AND ISNULL(RTRIM('#39#39')  ,C.ACCT_CD)'
      'GROUP BY C.ACCT_CD'
      '       ,C.ASSET_CLS'
      '       ,C.MTR_CD'
      '       ,C.MTR_SUBCD'
      '       ,B.MGT_DEPT'
      '       ,C.MTR_NM_KOR'
      '       ,C.MTR_NM_ENG2'
      '       ,C.SZ'
      '       ,C.UNT'
      '       ,C.MAKER_CD')
    Left = 369
    Top = 401
    object CDSet_MtrQryACCT_CD: TStringField
      DisplayLabel = #44228#51221#44284#47785
      FieldName = 'ACCT_CD'
      Size = 9
    end
    object CDSet_MtrQryASSET_CLS: TStringField
      DisplayLabel = #51088#49328#44396#48516
      FieldName = 'ASSET_CLS'
      Size = 1
    end
    object CDSet_MtrQryMTR_CD: TStringField
      DisplayLabel = #47932#54408#53076#46300
      FieldName = 'MTR_CD'
      Size = 7
    end
    object CDSet_MtrQryMTR_SUBCD: TStringField
      DisplayLabel = #47932#54408#48512#53076#46300
      FieldName = 'MTR_SUBCD'
      Size = 2
    end
    object CDSet_MtrQryMGT_DEPT: TStringField
      DisplayLabel = #48512#49436
      FieldName = 'MGT_DEPT'
      Size = 5
    end
    object CDSet_MtrQryMTR_NM_KOR: TStringField
      DisplayLabel = #47932#54408#47749'('#54620#44544')'
      FieldName = 'MTR_NM_KOR'
      Size = 50
    end
    object CDSet_MtrQryMTR_NM_ENG2: TStringField
      DisplayLabel = #47932#54408#47749'('#50689#47928')'
      FieldName = 'MTR_NM_ENG2'
      Size = 50
    end
    object CDSet_MtrQrySZ: TStringField
      DisplayLabel = #44508#44201
      FieldName = 'SZ'
      Size = 40
    end
    object CDSet_MtrQryUNT: TStringField
      DisplayLabel = #45800#50948
      FieldName = 'UNT'
      Size = 4
    end
    object CDSet_MtrQryMAKER_CD: TStringField
      DisplayLabel = #51228#51312#54924#49324
      FieldName = 'MAKER_CD'
      Size = 5
    end
    object CDSet_MtrQryMAKER_NM: TStringField
      DisplayLabel = #51228#51312#54924#49324#47749
      FieldName = 'MAKER_NM'
      Size = 40
    end
    object CDSet_MtrQryBASIC_QTY: TBCDField
      DisplayLabel = #50900#52488#51116#44256#49688#47049
      FieldName = 'BASIC_QTY'
      DisplayFormat = '#,##0.##'
      Precision = 12
      Size = 2
    end
    object CDSet_MtrQryBASIC_MONY: TBCDField
      DisplayLabel = #50900#52488#51116#44256#44552#50529
      FieldName = 'BASIC_MONY'
      DisplayFormat = '#,##0.##'
      Precision = 16
      Size = 2
    end
    object CDSet_MtrQryPUTIN_SUM_QTY: TBCDField
      DisplayLabel = #51077#44256#49688#47049
      FieldName = 'PUTIN_SUM_QTY'
      DisplayFormat = '#,##0.##'
      Precision = 32
      Size = 2
    end
    object CDSet_MtrQryPUTIN_SUM_MONY: TBCDField
      DisplayLabel = #51077#44256#44552#50529
      FieldName = 'PUTIN_SUM_MONY'
      DisplayFormat = '#,##0.##'
      Precision = 32
      Size = 2
    end
    object CDSet_MtrQryTOUT_SUM_QTY: TBCDField
      DisplayLabel = #48520#52636#49688#47049
      FieldName = 'TOUT_SUM_QTY'
      DisplayFormat = '#,##0.##'
      Precision = 32
      Size = 2
    end
    object CDSet_MtrQryTOUT_SUM_MONY: TBCDField
      DisplayLabel = #48520#52636#44552#50529
      FieldName = 'TOUT_SUM_MONY'
      DisplayFormat = '#,##0.##'
      Precision = 32
      Size = 2
    end
    object CDSet_MtrQrycaBACK_QTY: TFloatField
      FieldKind = fkCalculated
      FieldName = 'caBACK_QTY'
      DisplayFormat = '#,##0.##'
      Calculated = True
    end
    object CDSet_MtrQrycaBACK_MONY: TFloatField
      FieldKind = fkCalculated
      FieldName = 'caBACK_MONY'
      DisplayFormat = '#,##0.##'
      Calculated = True
    end
    object CDSet_MtrQryADJ_SUM_QTY: TBCDField
      DisplayLabel = #51312#51221#49688#47049
      FieldName = 'ADJ_SUM_QTY'
      DisplayFormat = '#,##0.##'
      Precision = 32
      Size = 2
    end
    object CDSet_MtrQryADJ_SUM_MONY: TBCDField
      DisplayLabel = #51312#51221#44552#50529
      FieldName = 'ADJ_SUM_MONY'
      DisplayFormat = '#,##0.##'
      Precision = 32
      Size = 2
    end
    object CDSet_MtrQryEND_QTY: TBCDField
      DisplayLabel = #50900#47568#51116#44256#49688#47049
      FieldName = 'END_QTY'
      DisplayFormat = '#,##0.##'
      Precision = 12
      Size = 2
    end
    object CDSet_MtrQryEND_MONY: TBCDField
      DisplayLabel = #50900#47568#51116#44256#44552#50529
      FieldName = 'END_MONY'
      DisplayFormat = '#,##0.##'
      Precision = 16
      Size = 2
    end
    object CDSet_MtrQryBACK_POUT_SUM_QTY: TBCDField
      FieldName = 'BACK_POUT_SUM_QTY'
      Visible = False
      DisplayFormat = '#,##0.##'
      Precision = 32
      Size = 2
    end
    object CDSet_MtrQryBACK_PUTIN_SUM_QTY: TBCDField
      FieldName = 'BACK_PUTIN_SUM_QTY'
      Visible = False
      DisplayFormat = '#,##0.##'
      Precision = 32
      Size = 2
    end
    object CDSet_MtrQryBACK_POUT_SUM_MONY: TBCDField
      FieldName = 'BACK_POUT_SUM_MONY'
      Visible = False
      DisplayFormat = '#,##0.##'
      Precision = 32
      Size = 2
    end
    object CDSet_MtrQryBACK_PUTIN_SUM_MONY: TBCDField
      FieldName = 'BACK_PUTIN_SUM_MONY'
      Visible = False
      DisplayFormat = '#,##0.##'
      Precision = 32
      Size = 2
    end
    object CDSet_MtrQryZEROYN: TIntegerField
      DisplayLabel = #51077#52636#44256#44148#49688
      FieldName = 'INOUT_CNT'
      Visible = False
    end
    object CDSet_MtrQryLST_PRC: TBCDField
      DisplayLabel = #45800#44032
      FieldName = 'LST_PRC'
      Precision = 16
      Size = 2
    end
    object CDSet_MtrQryCONT_YN: TStringField
      DisplayLabel = #45800#44032#44228#50557#50668#48512
      FieldName = 'CONT_YN'
      Size = 1
    end
    object CDSet_MtrQryVENDOR_NM: TStringField
      DisplayLabel = #44277#44553#50629#52404#47749
      FieldName = 'VENDOR_NM'
      Size = 40
    end
  end
end
