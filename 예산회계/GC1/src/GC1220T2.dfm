object GC1220S2: TGC1220S2
  Left = 291
  Top = 261
  Width = 1017
  Height = 640
  Caption = 'GC1220S2 '#47932#44148#48708#51648#52636#45236#50669'('#51008#54665#50857')'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Scaled = False
  PixelsPerInch = 96
  TextHeight = 13
  object QuickRep1: TQuickRep
    Left = -56
    Top = 16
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
    Font.Name = 'Arial'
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
      350.000000000000000000
      350.000000000000000000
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
    ReportTitle = #47932#44148#48708#51648#44553#45236#50669' ('#51008#54665#50857')'
    SnapToGrid = True
    Units = MM
    Zoom = 100
    PrevFormStyle = fsNormal
    PreviewInitialState = wsNormal
    object QRBand1: TQRBand
      Left = 132
      Top = 38
      Width = 858
      Height = 84
      Frame.Color = clBlack
      Frame.DrawTop = False
      Frame.DrawBottom = False
      Frame.DrawLeft = False
      Frame.DrawRight = False
      AlignToBottom = False
      Color = clWhite
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ForceNewColumn = False
      ForceNewPage = False
      ParentFont = False
      Size.Values = (
        222.250000000000000000
        2270.125000000000000000)
      BandType = rbPageHeader
      object qrl_OgDte: TQRLabel
        Left = 3
        Top = 67
        Width = 57
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          7.937500000000000000
          177.270833333333300000
          150.812500000000000000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #51648#52636#51068#51088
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
      object QRLabel10: TQRLabel
        Left = 657
        Top = 67
        Width = 55
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          1738.312500000000000000
          177.270833333333300000
          145.520833333333300000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #52636#47141#51068#49884':'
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
      object QRSysData1: TQRSysData
        Left = 715
        Top = 67
        Width = 67
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          1891.770833333333000000
          177.270833333333300000
          177.270833333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        Color = clWhite
        Data = qrsDateTime
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        Transparent = False
        FontSize = 9
      end
      object QRLabel1: TQRLabel
        Left = 284
        Top = 4
        Width = 290
        Height = 28
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          74.083333333333340000
          751.416666666666800000
          10.583333333333330000
          767.291666666666800000)
        Alignment = taCenter
        AlignToBand = True
        AutoSize = True
        AutoStretch = False
        Caption = #47932#44148#48708#51648#44553#45236#50669' ('#51008#54665#50857')'
        Color = clWhite
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -24
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 18
      end
    end
    object DetailBand: TQRBand
      Left = 132
      Top = 144
      Width = 858
      Height = 19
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
        50.270833333333330000
        2270.125000000000000000)
      BandType = rbDetail
      object QRDBText14: TQRDBText
        Left = 617
        Top = 4
        Width = 85
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          1632.479166666667000000
          10.583333333333330000
          224.895833333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'SVG_OWNR'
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
      object QRDBVendor: TQRDBText
        Left = 280
        Top = 4
        Width = 130
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          740.833333333333400000
          10.583333333333330000
          343.958333333333400000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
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
      object QRDBText13: TQRDBText
        Left = 505
        Top = 4
        Width = 110
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          1336.145833333333000000
          10.583333333333330000
          291.041666666666700000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'ACCNO'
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
      object QRDBText2: TQRDBText
        Left = 705
        Top = 4
        Width = 150
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          1865.312500000000000000
          10.583333333333330000
          396.875000000000000000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'C_MONY'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        Mask = '\#,##0'
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 9
      end
      object QRSysData2: TQRSysData
        Left = 1
        Top = 4
        Width = 25
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          2.645833333333333000
          10.583333333333330000
          66.145833333333340000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        Data = qrsDetailNo
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        Transparent = False
        FontSize = 9
      end
      object QRDBText1: TQRDBText
        Left = 413
        Top = 4
        Width = 90
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          1092.729166666667000000
          10.583333333333330000
          238.125000000000000000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'BNK_NM'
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
      object QRDBText16: TQRDBText
        Left = 187
        Top = 4
        Width = 90
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          494.770833333333400000
          10.583333333333330000
          238.125000000000000000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'VENDOR_CD'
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
      object QRDBText3: TQRDBText
        Left = 28
        Top = 4
        Width = 63
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          74.083333333333340000
          10.583333333333330000
          166.687500000000000000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'ACCT_CD'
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
      object QRDBText4: TQRDBText
        Left = 93
        Top = 4
        Width = 92
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          246.062500000000000000
          10.583333333333330000
          243.416666666666700000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'ACCT_NM'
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
      Left = 132
      Top = 184
      Width = 858
      Height = 34
      Frame.Color = clBlack
      Frame.DrawTop = True
      Frame.DrawBottom = False
      Frame.DrawLeft = False
      Frame.DrawRight = False
      AfterPrint = PageFooterBand1AfterPrint
      AlignToBottom = False
      BeforePrint = PageFooterBand1BeforePrint
      Color = clWhite
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        89.958333333333340000
        2270.125000000000000000)
      BandType = rbPageFooter
      object QRL_PayMony: TQRExpr
        Left = 705
        Top = 3
        Width = 150
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          1865.312500000000000000
          7.937500000000000000
          396.875000000000000000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        Color = cl3DLight
        Master = QuickRep1
        ParentFont = False
        ResetAfterPrint = True
        Transparent = False
        WordWrap = True
        Expression = 'SUM(CDSet1.C_MONY)'
        Mask = '\#,##0'
        FontSize = 9
      end
      object PAGE: TQRLabel
        Left = 410
        Top = 4
        Width = 37
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          1084.791666666667000000
          10.583333333333330000
          97.895833333333320000)
        Alignment = taCenter
        AlignToBand = True
        AutoSize = True
        AutoStretch = False
        Caption = 'PAGE :'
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
      object QRLabel7: TQRLabel
        Left = 617
        Top = 3
        Width = 85
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          1632.479166666667000000
          7.937500000000000000
          224.895833333333300000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #54168#51060#51648' '#54633#44228
        Color = cl3DLight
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
      object qrl_PageTot: TQRLabel
        Left = 617
        Top = 18
        Width = 85
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          1632.479166666667000000
          47.625000000000000000
          224.895833333333300000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #54168#51060#51648' '#45572#44228
        Color = cl3DLight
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
      object qrexp1: TQRExpr
        Left = 705
        Top = 18
        Width = 150
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          1865.312500000000000000
          47.625000000000000000
          396.875000000000000000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        Color = cl3DLight
        Master = QuickRep1
        ParentFont = False
        ResetAfterPrint = False
        Transparent = False
        WordWrap = True
        Expression = 'SUM(CDSet1.C_MONY)'
        Mask = '\#,##0'
        FontSize = 9
      end
      object QRLabel45: TQRLabel
        Left = 0
        Top = 2
        Width = 71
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
          187.854166666666700000)
        Alignment = taLeftJustify
        AlignToBand = True
        AutoSize = True
        AutoStretch = False
        Caption = '<GC1220S2>'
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
    object ChildBand1: TQRChildBand
      Left = 132
      Top = 122
      Width = 858
      Height = 22
      Frame.Color = clBlack
      Frame.DrawTop = True
      Frame.DrawBottom = True
      Frame.DrawLeft = False
      Frame.DrawRight = False
      AlignToBottom = False
      Color = clWhite
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        58.208333333333340000
        2270.125000000000000000)
      ParentBand = QRBand1
      object QRLabel4: TQRLabel
        Left = 280
        Top = 5
        Width = 130
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          740.833333333333400000
          13.229166666666670000
          343.958333333333400000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #49324#50629#51088#47749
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
      object QRLabel14: TQRLabel
        Left = 617
        Top = 5
        Width = 85
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          1632.479166666667000000
          13.229166666666670000
          224.895833333333300000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #50696#44552#51452#47749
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
      object QRLabel5: TQRLabel
        Left = 505
        Top = 5
        Width = 110
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          1336.145833333333000000
          13.229166666666670000
          291.041666666666700000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #44228#51340#48264#54840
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
      object QRLabel8: TQRLabel
        Left = 705
        Top = 5
        Width = 150
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          1865.312500000000000000
          13.229166666666670000
          396.875000000000000000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #51648#52636#44552#50529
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
      object QRLabel9: TQRLabel
        Left = 1
        Top = 5
        Width = 25
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          2.645833333333333000
          13.229166666666670000
          66.145833333333340000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = 'NO.'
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
      object QRLabel2: TQRLabel
        Left = 413
        Top = 5
        Width = 90
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          1092.729166666667000000
          13.229166666666670000
          238.125000000000000000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #51077#44552#51008#54665#47749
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
      object QRLabel3: TQRLabel
        Left = 28
        Top = 5
        Width = 63
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          74.083333333333340000
          13.229166666666670000
          166.687500000000000000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #44228#51221#53076#46300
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
      object QRLabel16: TQRLabel
        Left = 187
        Top = 5
        Width = 90
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          494.770833333333400000
          13.229166666666670000
          238.125000000000000000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #49324#50629#51088#46321#47197#48264#54840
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
      object QRLabel6: TQRLabel
        Left = 93
        Top = 5
        Width = 92
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          246.062500000000000000
          13.229166666666670000
          243.416666666666700000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #44228#51221#44284#47785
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
    object Summary_Band: TQRBand
      Left = 132
      Top = 163
      Width = 858
      Height = 21
      Frame.Color = clBlack
      Frame.DrawTop = False
      Frame.DrawBottom = True
      Frame.DrawLeft = False
      Frame.DrawRight = False
      AfterPrint = Summary_BandAfterPrint
      AlignToBottom = False
      Color = clWhite
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        55.562500000000000000
        2270.125000000000000000)
      BandType = rbSummary
      object QRText: TQRLabel
        Left = 617
        Top = 3
        Width = 85
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          1632.479166666667000000
          7.937500000000000000
          224.895833333333300000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #54633' '#44228' '#44552' '#50529
        Color = cl3DLight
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
      object QRExpr8: TQRExpr
        Left = 705
        Top = 3
        Width = 150
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          1865.312500000000000000
          7.937500000000000000
          396.875000000000000000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        Color = cl3DLight
        ParentFont = False
        ResetAfterPrint = True
        Transparent = False
        WordWrap = True
        Expression = 'SUM(CDSet1.C_MONY)'
        Mask = '\#,##0'
        FontSize = 9
      end
    end
  end
  object CDSet1: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    Parameters = <
      item
        Name = 'iOG_DTE1'
        Size = -1
        Value = Null
      end
      item
        Name = 'iOG_DTE2'
        Size = -1
        Value = Null
      end
      item
        Name = 'iCHECK_NO1'
        Size = -1
        Value = Null
      end
      item
        Name = 'iFIS_DTE1'
        Size = -1
        Value = Null
      end
      item
        Name = 'iFIS_DTE2'
        Size = -1
        Value = Null
      end
      item
        Name = 'iCHECK_NO2'
        Size = -1
        Value = Null
      end
      item
        Name = 'iOG_DTE3'
        Size = -1
        Value = Null
      end
      item
        Name = 'iOG_DTE4'
        Size = -1
        Value = Null
      end
      item
        Name = 'iCHECK_NO3'
        Size = -1
        Value = Null
      end>
    SQL.Strings = (
      'select          c.VENDOR    '#9#9#9'               VENDOR_CD,'
      ' '#9'    b.VENDOR_NM'#9#9#9#9'VENDOR_NM,'
      '                    b.SVG_OWNR'#9#9#9#9'SVG_OWNR,'
      #9'    b.ACCNO'#9#9#9#9'ACCNO,'
      ' '#9'    c.C_MONY '#9#9#9'                C_MONY,'
      '                    b.PHONE1'#9#9#9#9'PHONE1,'
      '                    c.CHECK_NO'#9#9#9#9'CHECK_NO,'
      ' '#9'    case b.ACCNO WHEN NULL THEN '#39'2'#39' else '#39'1'#39' END    ACCNO_YN,'
      '                    a.ACCT_CD,'
      '                    a.ACCT_NM,'
      '                    b.BNK_NM'
      '   from'
      ' '#9'   ('
      ' '#9'        select DISTINCT TEXT,'
      #9#9'           a.PUTIN_NO,'
      '                                           a.VENDOR_CD,'
      ' '#9#9'           a.OG_DTE,'
      ' '#9#9'           a.CHECK_NO,'
      #9#9'           a.ACCT_CD,'
      '                                           b.ACCT_NM'
      '              from GCSLNPYT a, GCCACCTT b'
      '           where a.OG_DTE IS NOT NULL'
      '               and a.OG_DTE between :iOG_DTE1  and :iOG_DTE2 '
      '               and a.CHECK_NO IS NOT NULL'
      '               and a.CHECK_NO like rtrim(:iCHECK_NO1)  + '#39'%'#39
      '               and a.RPLC_YN = '#39'Y'#39
      '               and a.COMP_YN = '#39'M'#39
      '               and a.ACCT_CD  = b.ACCT_CD'
      '        )  a, '
      '        ('
      '            select VENDOR_CD, '
      '                   VENDOR_NM, '
      '                   BIZSNO, '
      
        '--                   Str_replace(b.CODNAME,'#39#51008#54665#39','#39#39')+'#39' '#39'+ACCNO   ' +
        'ACCNO, '
      '                   ACCNO   ACCNO,'
      '                   b.CODNAME                BNK_NM,'
      '                   SVG_OWNR, '
      '                   PHONE1'
      
        '              from GEVNDIFT  a, (SELECT CCD, CODNAME FROM CCCODE' +
        'ST WHERE CODEGUBN = '#39'107'#39') b'
      '             where ISNULL(VALID, '#39'Y'#39') <> '#39'N'#39
      '               and  a.BNK_CD *= b.CCD'
      '        ) b,'
      ' '#9'    ('
      ' '#9'        select  DET_REQ_NO,'
      '                    VENDOR, '
      '                    CHECK_NO,'
      ' '#9#9'            FIS_DTE,'
      '                    TITLE,'
      
        #9#9'            case SLP_CD WHEN '#39'2'#39' THEN ACCT_CD else FUNDS_CD EN' +
        'D  ACCT_CD,'
      
        ' '#9'                (case C_MONY WHEN 0 THEN (-1*D_MONY) else C_MO' +
        'NY END)    C_MONY'
      #9'          from GCSLIPFT'
      ' '#9'         where FIS_DTE between :iFIS_DTE1  and :iFIS_DTE2 '
      ' '#9'           and ACCT_CD in ('#39'11113'#39', '#39'11114'#39')'
      ' '#9'           and SLP_CD in ('#39'2'#39', '#39'5'#39')'
      '               and CHECK_NO IS NOT NULL'
      '               and CHECK_NO like rtrim(:iCHECK_NO2)  + '#39'%'#39
      '               and LEN(VENDOR) > = 10'
      '               and SLP_ACT_CD >= '#39'7'#39
      '               and SUBSTRING(VENDOR,1,1) > '#39'0'#39
      '               AND SUBSTRING(VENDOR,1,1) < '#39'9'#39
      ' '#9'    ) c'
      ' where a.PUTIN_NO  =* c.DET_REQ_NO'
      '   and a.OG_DTE    =* c.FIS_DTE'
      '   and a.VENDOR_CD =* c.VENDOR'
      '   and a.TEXT      =* c.TITLE'
      '   and a.ACCT_CD   =* c.ACCT_CD'
      '   and c.VENDOR   *= b.BIZSNO'
      ''
      'UNION ALL'
      ''
      'select           a.VENDOR_CD    '#9#9#9'VENDOR_CD,'
      ' '#9'     b.VENDOR_NM'#9#9#9#9'VENDOR_NM,'
      '                     b.SVG_OWNR'#9#9#9#9'SVG_OWNR,'
      #9'     b.ACCNO'#9#9#9#9'ACCNO,'
      ' '#9'     ISNULL(a.COMMISSION, 0)'#9#9'C_MONY,'
      '                     b.PHONE1'#9#9#9#9'PHONE1,'
      '  '#9'     b.BIZSNO'#9#9#9#9'CHECK_NO,'
      
        ' '#9'     '#39'9'#39'                                                      ' +
        '                 ACCNO_YN,'
      
        '                     '#39#39'                                         ' +
        '                                ACCT_CD,'
      
        '                     '#39#39'                                         ' +
        '                                ACCT_NM,'
      '                    b.BNK_NM'
      'from ( select '#39#39' TEXT,'
      #9'            '#39#39' PUTIN_NO,'
      '              '#39'1018162216'#39' as VENDOR_CD ,'
      ' '#9'            '#39#39' OG_DTE,'
      ' '#9'            '#39#39' CHECK_NO,'
      #9'            '#39#39' ACCT_CD,'
      '              sum(COMMISSION) COMMISSION'
      '         from GCSLNPYT'
      ' '#9'      where OG_DTE IS NOT NULL'
      '          and OG_DTE between :iOG_DTE3  and :iOG_DTE4'
      '          and CHECK_NO IS NOT NULL'
      '          and CHECK_NO like rtrim(:iCHECK_NO3) + '#39'%'#39
      '          and RPLC_YN = '#39'Y'#39
      '          and COMP_YN = '#39'M'#39
      '        )  a,'
      '        ('
      '            select VENDOR_CD,'
      '                   VENDOR_NM,'
      '                   BIZSNO,'
      '                   ACCNO   ACCNO,'
      '                   b.CODNAME                BNK_NM,'
      
        '--                   Str_replace(b.CODNAME,'#39#51008#54665#39','#39#39')+'#39' '#39'+ACCNO   ' +
        'ACCNO,'
      '                   SVG_OWNR,'
      '                   PHONE1'
      
        '              from GEVNDIFT  a, (SELECT CCD, CODNAME FROM CCCODE' +
        'ST WHERE CODEGUBN = '#39'107'#39') b'
      '             where ISNULL(VALID, '#39'Y'#39') <> '#39'N'#39
      '               and a.BNK_CD *= b.CCD'
      '        ) b'
      'where a.VENDOR_CD = b.BIZSNO'
      'order by ACCNO_YN, b.VENDOR_NM, c.CHECK_NO')
    Left = 40
    Top = 24
    object CDSet1VENDOR_CD: TStringField
      FieldName = 'VENDOR_CD'
      EditMask = '999-99-99999;0;_'
    end
    object CDSet1VENDOR_NM: TStringField
      FieldName = 'VENDOR_NM'
      Size = 50
    end
    object CDSet1ACCNO: TStringField
      FieldName = 'ACCNO'
      Size = 50
    end
    object CDSet1C_MONY: TFloatField
      FieldName = 'C_MONY'
    end
    object CDSet1PHONE1: TStringField
      FieldName = 'PHONE1'
    end
    object CDSet1CHECK_NO: TStringField
      FieldName = 'CHECK_NO'
    end
    object CDSet1ACCNO_YN: TStringField
      FieldName = 'ACCNO_YN'
    end
    object CDSet1SVG_OWNR: TStringField
      FieldName = 'SVG_OWNR'
      Size = 30
    end
    object CDSet1BNK_NM: TStringField
      FieldName = 'BNK_NM'
      Size = 100
    end
    object CDSet1ACCT_CD: TStringField
      FieldName = 'ACCT_CD'
      Size = 9
    end
    object CDSet1ACCT_NM: TStringField
      FieldName = 'ACCT_NM'
      Size = 100
    end
  end
end
