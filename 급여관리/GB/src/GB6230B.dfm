object GB6230R: TGB6230R
  Left = 192
  Top = 31
  Width = 1027
  Height = 672
  HorzScrollBar.Position = 16
  VertScrollBar.Position = 127
  Caption = 'GB6230B - '#53748#51649#49548#46301#50896#52380#51669#49688#50689#49688#51613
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
    Left = -16
    Top = -127
    Width = 1058
    Height = 756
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
    Page.Orientation = poPortrait
    Page.PaperSize = Custom
    Page.Values = (
      100.000000000000000000
      2000.000000000000000000
      150.000000000000000000
      2800.000000000000000000
      50.000000000000000000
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
      Left = 19
      Top = 57
      Width = 1001
      Height = 718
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
        1899.708333333333000000
        2648.479166666667000000)
      BandType = rbDetail
      object QRLabel3: TQRLabel
        Left = 674
        Top = 637
        Width = 29
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          1783.291666666667000000
          1685.395833333333000000
          76.729166666666680000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = '===='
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
      object QRLabel4: TQRLabel
        Left = 703
        Top = 574
        Width = 29
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          1860.020833333333000000
          1518.708333333333000000
          76.729166666666680000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = '===='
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
      object QRLabel6: TQRLabel
        Left = 868
        Top = 166
        Width = 43
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          2296.583333333333000000
          439.208333333333400000
          113.770833333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #48149#50857#54788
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
      object QRDBText1: TQRDBText
        Left = 202
        Top = 212
        Width = 15
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          534.458333333333400000
          560.916666666666700000
          39.687500000000000000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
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
      object QRDBText2: TQRDBText
        Left = 545
        Top = 215
        Width = 28
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          1441.979166666667000000
          568.854166666666700000
          74.083333333333340000)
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
      object QRDBText3: TQRDBText
        Left = 202
        Top = 236
        Width = 29
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          534.458333333333400000
          624.416666666666800000
          76.729166666666680000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'ADDR'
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
      object QRExpr1: TQRExpr
        Left = 814
        Top = 215
        Width = 35
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          2153.708333333333000000
          568.854166666666700000
          92.604166666666680000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        ResetAfterPrint = False
        Transparent = False
        WordWrap = True
        Expression = 'Copy(CDSet1.ADJMT_DT,1,4)'
        FontSize = 10
      end
      object QRExpr2: TQRExpr
        Left = 870
        Top = 215
        Width = 20
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          2301.875000000000000000
          568.854166666666700000
          52.916666666666670000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        ResetAfterPrint = False
        Transparent = False
        WordWrap = True
        Expression = #39'01'#39
        FontSize = 10
      end
      object QRExpr3: TQRExpr
        Left = 908
        Top = 215
        Width = 20
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          2402.416666666667000000
          568.854166666666700000
          52.916666666666670000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        ResetAfterPrint = False
        Transparent = False
        WordWrap = True
        Expression = #39'01'#39
        FontSize = 10
      end
      object QRExpr4: TQRExpr
        Left = 814
        Top = 239
        Width = 35
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          2153.708333333333000000
          632.354166666666800000
          92.604166666666680000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        ResetAfterPrint = False
        Transparent = False
        WordWrap = True
        Expression = 'Copy(CDSet1.RET_DT,1,4)'
        FontSize = 10
      end
      object QRExpr5: TQRExpr
        Left = 870
        Top = 239
        Width = 20
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          2301.875000000000000000
          632.354166666666800000
          52.916666666666670000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        ResetAfterPrint = False
        Transparent = False
        WordWrap = True
        Expression = 'Copy(CDSet1.RET_DT,5,2)'
        FontSize = 10
      end
      object QRExpr6: TQRExpr
        Left = 908
        Top = 239
        Width = 20
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          2402.416666666667000000
          632.354166666666800000
          52.916666666666670000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        ResetAfterPrint = False
        Transparent = False
        WordWrap = True
        Expression = 'Copy(CDSet1.RET_DT,7,2)'
        FontSize = 10
      end
      object QRExpr7: TQRExpr
        Left = 448
        Top = 287
        Width = 113
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          1185.333333333333000000
          759.354166666666800000
          298.979166666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        ResetAfterPrint = False
        Transparent = False
        WordWrap = True
        Expression = 'CDSet1.RET_MONY + CDSet1.RET_ALW + CDSet1.HRET_ALW'
        Mask = '#,###'
        FontSize = 10
      end
      object QRExpr8: TQRExpr
        Left = 849
        Top = 287
        Width = 113
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          2246.312500000000000000
          759.354166666666800000
          298.979166666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        ResetAfterPrint = False
        Transparent = False
        WordWrap = True
        Expression = 'CDSet1.RET_MONY + CDSet1.HRET_ALW + CDSet1.RET_ALW'
        Mask = '#,###'
        FontSize = 10
      end
      object QRExpr10: TQRExpr
        Left = 849
        Top = 358
        Width = 113
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          2246.312500000000000000
          947.208333333333200000
          298.979166666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        ResetAfterPrint = False
        Transparent = False
        WordWrap = True
        Expression = 'CDSet1.RET_MONY + CDSet1.HRET_ALW + CDSet1.RET_ALW'
        Mask = '#,###'
        FontSize = 10
      end
      object QRDBText6: TQRDBText
        Left = 425
        Top = 406
        Width = 39
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          1124.479166666667000000
          1074.208333333333000000
          103.187500000000000000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'RPT_ACCU_MON'
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRDBText7: TQRDBText
        Left = 917
        Top = 408
        Width = 39
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          2426.229166666667000000
          1079.500000000000000000
          103.187500000000000000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'RPT_ACCU_YR'
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRDBText9: TQRDBText
        Left = 230
        Top = 478
        Width = 81
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          608.541666666666800000
          1264.708333333333000000
          214.312500000000000000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'RET_INCM_D'
        Mask = '#,###'
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRDBText10: TQRDBText
        Left = 232
        Top = 502
        Width = 79
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          613.833333333333400000
          1328.208333333333000000
          209.020833333333300000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'RET_INCM_T'
        Mask = '#,###'
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRDBText11: TQRDBText
        Left = 237
        Top = 526
        Width = 74
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          627.062500000000000000
          1391.708333333333000000
          195.791666666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'AVR_TAXST'
        Mask = '#,###'
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRDBText12: TQRDBText
        Left = 545
        Top = 454
        Width = 90
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          1441.979166666667000000
          1201.208333333333000000
          238.125000000000000000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'EXP_WORKAT'
        Mask = '#,###'
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRDBText13: TQRDBText
        Left = 549
        Top = 478
        Width = 86
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          1452.562500000000000000
          1264.708333333333000000
          227.541666666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'COMPUT_TAX'
        Mask = '#,###'
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRDBText14: TQRDBText
        Left = 602
        Top = 502
        Width = 33
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          1592.791666666667000000
          1328.208333333333000000
          87.312500000000000000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'TAXD'
        Mask = '#,###'
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRExpr11: TQRExpr
        Left = 200
        Top = 454
        Width = 113
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          529.166666666666700000
          1201.208333333333000000
          298.979166666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        ResetAfterPrint = False
        Transparent = False
        WordWrap = True
        Expression = 'CDSet1.RET_MONY + CDSet1.HRET_ALW + CDSet1.RET_ALW'
        Mask = '#,###'
        FontSize = 10
      end
      object QRExpr12: TQRExpr
        Left = 522
        Top = 526
        Width = 113
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          1381.125000000000000000
          1391.708333333333000000
          298.979166666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        ResetAfterPrint = False
        Transparent = False
        WordWrap = True
        Expression = 'CDSet1.COMPUT_TAX - CDSet1.TAXD'
        Mask = '#,###'
        FontSize = 10
      end
      object QRDBText8: TQRDBText
        Left = 248
        Top = 598
        Width = 43
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          656.166666666666800000
          1582.208333333333000000
          113.770833333333300000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'GATAX'
        Mask = '#,###'
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRDBText15: TQRDBText
        Left = 460
        Top = 598
        Width = 58
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          1217.083333333333000000
          1582.208333333333000000
          153.458333333333300000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'RES_TAX'
        Mask = '#,###'
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRExpr15: TQRExpr
        Left = 519
        Top = 598
        Width = 113
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          1373.187500000000000000
          1582.208333333333000000
          298.979166666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        ResetAfterPrint = False
        Transparent = False
        WordWrap = True
        Expression = 'CDSet1.GATAX + CDSet1.RES_TAX'
        Mask = '#,###'
        FontSize = 10
      end
      object QRExpr16: TQRExpr
        Left = 519
        Top = 647
        Width = 113
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          1373.187500000000000000
          1711.854166666667000000
          298.979166666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        ResetAfterPrint = False
        Transparent = False
        WordWrap = True
        Expression = 'CDSet1.GATAX + CDSet1.RES_TAX'
        Mask = '#,###'
        FontSize = 10
      end
      object QRExpr17: TQRExpr
        Left = 117
        Top = 94
        Width = 133
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          309.562500000000000000
          248.708333333333300000
          351.895833333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        ResetAfterPrint = False
        Transparent = False
        WordWrap = True
        Expression = 
          'CDSet1.JOBTYPE_CD + '#39#65293#39' + CDSet1.ID + '#39#65293#39' + FORMATNUMERIC('#39'0000'#39 +
          ', COUNT)'
        FontSize = 10
      end
      object QRExpr9: TQRExpr
        Left = 448
        Top = 358
        Width = 113
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          1185.333333333333000000
          947.208333333333200000
          298.979166666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        ResetAfterPrint = False
        Transparent = False
        WordWrap = True
        Expression = 'CDSet1.RET_MONY + CDSet1.RET_ALW + CDSet1.HRET_ALW'
        Mask = '#,###'
        FontSize = 10
      end
      object QRDBText16: TQRDBText
        Left = 248
        Top = 647
        Width = 43
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          656.166666666666800000
          1711.854166666667000000
          113.770833333333300000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'GATAX'
        Mask = '#,###'
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRDBText17: TQRDBText
        Left = 460
        Top = 647
        Width = 58
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          1217.083333333333000000
          1711.854166666667000000
          153.458333333333300000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'RES_TAX'
        Mask = '#,###'
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object qrlb_Y: TQRLabel
        Left = 706
        Top = 561
        Width = 37
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          1867.958333333333000000
          1484.312500000000000000
          97.895833333333320000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = 'qrlb_Y'
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object qrlb_M: TQRLabel
        Left = 784
        Top = 574
        Width = 25
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          2074.333333333333000000
          1518.708333333333000000
          66.145833333333320000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = 'qrlb_M'
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object qrlb_D: TQRLabel
        Left = 850
        Top = 574
        Width = 25
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          2248.958333333333000000
          1518.708333333333000000
          66.145833333333320000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = 'qrlb_D'
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRLabel1: TQRLabel
        Left = 759
        Top = 598
        Width = 197
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          2008.187500000000000000
          1582.208333333333000000
          521.229166666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #49436#50872#45824#54617#44368#52824#44284#48337#50896#51109'  '#48149#50857#54788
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
      object QRDBText4: TQRDBText
        Left = 212
        Top = 406
        Width = 83
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          560.916666666666700000
          1074.208333333333000000
          219.604166666666700000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'IN_HOSPI_DT'
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRDBText5: TQRDBText
        Left = 327
        Top = 406
        Width = 49
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          865.187500000000000000
          1074.208333333333000000
          129.645833333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'RET_DT'
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRLabel2: TQRLabel
        Left = 674
        Top = 624
        Width = 29
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          1783.291666666667000000
          1651.000000000000000000
          76.729166666666680000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #51333#47196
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
    end
  end
  object CDSet1: TADOQuery
    Connection = GBDMS.ADOConnection1
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    Parameters = <>
    SQL.Strings = (
      '  SELECT    A.ID'#9#9#9'/*'#44060#51064#48264#54840'*/'#9#9#9#9'ID,           '
      '  '#9#9#9'A.RET_DT'#9#9'/*'#53748#51649#51068#51088'*/'#9#9#9#9'RET_DT,       '
      '  '#9#9#9'A.ADJMT_DT'#9'/*'#51089#50629#51068#51088'*/'#9#9#9#9'ADJMT_DT,     '
      '  '#9#9#9'A.MID_RET_DT'#9'/*'#51473#44036#53748#51649#51068#51088'*/'#9#9#9'MID_RET_DT,   '
      '  '#9#9#9'A.JOBTYPE_CD'#9'/*'#51649#51333#53076#46300'*/'#9#9#9#9'JOBTYPE_CD,   '
      '  '#9#9#9'A.NM'#9#9#9'/*'#49457#47749'*/'#9#9#9#9#9'NM,           '
      '  '#9#9#9'A.SSN'#9#9'/*'#51452#48124#46321#47197#48264#54840'*/'#9#9#9'SSN,          '
      '  '#9#9#9'A.JOBTYPE1_CD'#9'/*'#51649#51333#44396#48516'*/'#9#9#9#9'JOBTYPE1_CD,  '
      '  '#9#9#9'A.POSRK_CD'#9'/*'#51649#44553#53076#46300'*/'#9#9#9#9'POSRK_CD,     '
      '  '#9#9#9'A.COST_UNT_CD'#9'/*'#52293#51076#54924#44228#45800#50948#53076#46300'*/'#9#9'COST_UNT_CD,  '
      '  '#9#9#9'A.CU_DUTY_CD'#9'/*'#54788#51116#51649#52293#53076#46300'*/'#9#9#9'CU_DUTY_CD,   '
      '  '#9#9#9'A.PYSTEP'#9#9'/*'#54840#48393'*/'#9#9#9#9#9'PYSTEP,       '
      '  '#9#9#9'CASE (CASE A.MID_RET_DT WHEN NULL                          '
      
        '  '#9#9'            THEN  '#39'Y'#39' ELSE                                  ' +
        '  '
      
        '  '#9#9'            (CASE A.MID_RET_DT WHEN A.RET_DT THEN '#39'Y'#39' ELSE '#39 +
        'N'#39' END)  '
      
        '  '#9#9'            END ) WHEN '#39'Y'#39'                                  ' +
        '           '
      
        '  '#9#9'     THEN  A.IN_HOSPI_DT                                    ' +
        '             '
      
        '  '#9#9'     ELSE  CONVERT(CHAR(4),CONVERT(INTEGER,SUBSTRING(A.MID_R' +
        'ET_DT,1,4)) + 1)||'#39'0101'#39' '
      '  '#9#9#9'END'#9#9'/*'#51077#49324#51068#51088'*/'#9#9#9#9#9'IN_HOSPI_DT,    '
      '  '#9#9#9'A.TELEPHONE'#9'/*'#50672#46973#52376#51204#54868#48264#54840'*/'#9#9#9'TELEPHONE,      '
      '  '#9#9#9'A.ADDR'#9#9'/*'#51452#49548'*/'#9#9#9#9#9'ADDR,           '
      '  '#9#9#9'A.RET_RSN'#9#9'/*'#53748#51649#49324#50976'*/'#9#9#9#9'RET_RSN,        '
      '  '#9#9#9'B.RINSU_NO'#9'/*'#45800#52404#53748#51649#48372#54744#48264#54840'*/'#9#9'RINSU_NO,       '
      '  '#9#9#9'C.RET_PNO'#9#9'/*'#53748#51649#50672#44552#48264#54840'*/'#9#9#9'RET_PNO,        '
      '  '#9#9#9'B.PY_BOOK_1'#9'/*'#44228#51340#48264#54840'*/'#9#9#9#9'PY_BOOK_1,      '
      '  '#9#9#9'A.T_WK_DAYS'#9'/*'#52509#44540#47924#51068#49688'*/'#9#9#9#9'T_WK_DAYS,      '
      '  '#9#9'     A.RET_ALW'#9#9'/*'#53748#51649#49688#45817'*/'#9#9#9'     RET_ALW,        '
      '  '#9#9'     A.RET_INCM_D'#9'/*'#53748#51649#49548#46301#44277#51228'*/'#9#9'     RET_INCM_D,     '
      '  '#9#9'     A.RET_INCM_T'#9'/*'#53748#51649#49548#46301#44284#49464#54364#51456'*/'#9'     RET_INCM_T,     '
      '  '#9#9'     A.AVR_TAXST'#9'/*'#54217#44512#44284#49464#54364#51456'*/'#9#9'     AVR_TAXST,      '
      '  '#9#9'     A.EXP_WORKAT'#9'/*'#50672#54217#44512#49328#52636#49464#50529'*/'#9#9#9'EXP_WORKAT,     '
      '  '#9#9'     A.COMPUT_TAX'#9'/*'#49328#52636#49464#50529'*/'#9#9#9#9'COMPUT_TAX,     '
      '  '#9#9'     A.TAXD'#9#9'/*'#49464#50529#44277#51228'*/'#9#9#9#9'TAXD,           '
      '  '#9#9'     A.GATAX'#9#9'/*'#44049#44540#49464'*/'#9#9#9#9'GATAX,          '
      '  '#9#9'     A.RES_TAX'#9#9'/*'#51452#48124#49464'*/'#9#9#9#9'RES_TAX,        '
      '  '#9#9#9'A.DB_MON_CNT'#9'/*'#44048#50529#50900#49688'*/'#9#9#9#9'DB_MON_CNT,     '
      '  '#9#9#9'A.PA_MON_CNT'#9'/*'#54028#44204#50900#49688'*/'#9#9#9#9'PA_MON_CNT,     '
      '  '#9#9#9'A.ACCU_MON'#9'/*'#45572#51201#50900#49688'*/'#9#9#9#9'ACCU_MON,       '
      '  '#9#9#9'A.ACCU_YR'#9#9'/*'#45572#51201#45380#49688'*/'#9#9#9#9'ACCU_YR,        '
      '  '#9#9'     A.RETMN_APP'#9'/*'#53748#51649#44552#51201#50857#50984'*/'#9#9#9'RETMN_APP,      '
      '  '#9#9#9'A.YEAR_YN'#9#9'/*'#51092#50668#44060#50900#51012' 1'#45380#51004#47196'*/'#9#9'YEAR_YN,        '
      '  '#9#9#9'A.HRET_YN'#9#9'/*'#47749#50696#53748#51649#50668#48512'*/'#9#9#9'HRET_YN,        '
      '  '#9#9'     A.HRET_ALW'#9'/*'#47749#50696#53748#51649#49688#45817'*/'#9#9#9'HRET_ALW,       '
      '  '#9#9'     A.RINSU_MONY'#9'/*'#53748#51649#50672#44552#48372#54744#44552'*/'#9#9#9'RINSU_MONY,     '
      '  '#9#9'     A.YMVAC'#9#9'/*'#45380#50900#52264'*/'#9#9#9#9'YMVAC,          '
      '  '#9#9'     A.AVR_SALARY'#9'/*'#54217#44512#51076#44552'*/'#9#9#9#9'AVR_SALARY,     '
      '  '#9#9'     A.RET_MONY'#9'/*'#53748#51649#44552'*/'#9#9#9#9'RET_MONY,       '
      '  '#9#9'     A.B_OTH_PY'#9'/*'#49345#50668#44552#48324#46020#51648#44553'*/'#9#9#9'B_OTH_PY,       '
      
        '  '#9#9'     CASE  (CASE A.JOBTYPE1_CD WHEN '#39'3'#39' THEN '#39'Y'#39'            ' +
        '  '
      
        '  '#9#9'                               WHEN '#39'4'#39' THEN '#39'Y'#39'            ' +
        '  '
      
        '  '#9#9'            ELSE   (CASE A.GB WHEN '#39'2'#39' THEN '#39'Y'#39' ELSE '#39'N'#39' END' +
        ')  '
      
        '  '#9#9'            END) WHEN '#39'Y'#39' THEN 0 ELSE A.HOLI_PY             ' +
        '       '
      '  '#9#9#9'END'#9#9'/*'#55092#51068#48324#46020#51648#44553'*/'#9#9#9#9'HOLI_PY,           '
      
        '  '#9#9'     CASE  (CASE A.JOBTYPE1_CD WHEN '#39'3'#39' THEN '#39'Y'#39'            ' +
        '     '
      
        '  '#9#9'                               WHEN '#39'4'#39' THEN '#39'Y'#39'            ' +
        '     '
      
        '  '#9#9'            ELSE   (CASE A.GB WHEN '#39'2'#39' THEN '#39'Y'#39' ELSE '#39'N'#39' END' +
        ')  '
      
        '  '#9#9'            END) WHEN '#39'Y'#39' THEN 0 ELSE A.OT_PY               ' +
        '       '
      '  '#9#9#9'END'#9#9'/*'#49884#44036#50808#48324#46020#51648#44553'*/'#9#9#9#9'OT_PY,             '
      
        '  '#9#9'     CASE  (CASE A.JOBTYPE1_CD WHEN '#39'3'#39' THEN '#39'Y'#39'            ' +
        '     '
      
        '  '#9#9'                               WHEN '#39'4'#39' THEN '#39'Y'#39'            ' +
        '     '
      
        '  '#9#9'            ELSE   (CASE A.GB WHEN '#39'2'#39' THEN '#39'Y'#39' ELSE '#39'N'#39' END' +
        ')  '
      
        '  '#9#9'            END) WHEN '#39'Y'#39' THEN 0 ELSE A.NGT_PY              ' +
        '       '
      '  '#9#9#9'END'#9#9'/*'#50556#44036#48324#46020#51648#44553'*/'#9#9#9#9'NGT_PY,            '
      '  '#9#9'     A.NPEN_BON'#9#9'/*'#44397#48124#50672#44552#53748#51649#51204#54872#44552#48376#50896#48512#45812'*/     NPEN_BON,'
      '  '#9#9'     A.NPEN_PA'#9#9'     /*'#44397#48124#50672#44552#53748#51649#51204#54872#44552#54028#44204#48512#45812'*/     NPEN_PA, '
      '  '#9#9'     A.MEAL_SPRT_RET'#9'/*'#44553#49885#48708' '#54872#51077'*/'#9#9#9#9'MEAL_SPRT_RET,   '
      '  '#9#9'     A.TRAF_SPRT_RET'#9'/*'#44368#53685#48708' '#54872#51077'*/'#9#9#9#9'TRAF_SPRT_RET,   '
      '  '#9#9'     A.NOREST_RET'#9#9'/*'#50900#52264#49688#45817' '#54872#51077'*/'#9#9#9#9'NOREST_RET,      '
      '  '#9#9'     A.CAREINS_MN'#9#9'/*'#51032#47308#48372#54744#47308'*/'#9#9#9#9#9'CAREINS_MN,      '
      '  '#9#9'     A.PY_RET'#9#9'     /*'#44553#50668' '#54872#51077'*/'#9#9#9#9#9'PY_RET,          '
      '  '#9#9'     A.TAX_RET'#9#9'     /*'#49464#50529#44277#51228'('#54872#51077')*/'#9#9#9#9'TAX_RET,         '
      '  '#9#9'     A.CREDIT_ATTMONY'#9'/*'#52292#44428#50517#47448#44552'*/'#9#9#9#9#9'CREDIT_ATTMONY,  '
      '  '#9#9'     A.EMP_INS'#9#9'     /*'#44256#50857#48372#54744#47308'*/'#9#9#9#9#9'EMP_INS,         '
      '  '#9#9'     A.NORMAL_SAL'#9#9'/*'#53685#49345#51076#44552'*/'#9#9#9#9#9'NORMAL_SAL,      '
      
        '  '#9#9'     A.REAL_RET_MN -                                        ' +
        '                 '
      '  '#9#9'     A.CREDIT_ATTMONY'#9'/*'#53748#51649#44552#49892#51077#44552#50529'*/'#9#9#9#9'REAL_RET_MN,     '
      '  '#9#9'     A.RPT_MINUS_MONY'#9'/*'#44048#50529#44552#50529'*/'#9#9#9#9#9'RPT_MINUS_MONY,  '
      
        '  '#9#9'     A.RPT_BORA_RET_MONY'#9'/*'#48372#46972#47588#48512#45812' '#53748#51649#44552'*/'#9#9#9'RPT_BORA_RET_MONY, ' +
        '  '
      
        '  '#9#9'     A.RPT_BORA_HRET_ALW'#9'/*'#48372#46972#47588#48512#45812' '#47749#50696#53748#51649#49688#45817'*/'#9#9'RPT_BORA_HRET_ALW' +
        ',   '
      
        '  '#9#9'     A.RPT_BORA_RET_ALW'#9'/*'#48372#46972#47588#48512#45812' '#53748#51649#49688#45817'*/'#9#9#9'RPT_BORA_RET_ALW,  ' +
        '  '
      '  '#9#9#9'A.EDIT_DT'#9#9'/*'#49688#51221#51068'*/'#9#9#9#9'EDIT_DT,          '
      '  '#9#9#9'A.EDIT_ID'#9#9#9#9#9#9#9#9'EDIT_ID           '
      '  FROM GBSALBCT B, GBRETNPT C,        '
      '  '#9'(/*'#53748#51649#45236#50669'*/                      '
      '  '#9'SELECT  A.*, B.ADDR'#9'ADDR  FROM     '
      '  '#9'   ( /*'#51473#44036#51221#49328' '#45236#50669'*/             '
      '  '#9#9'SELECT                        '
      '  '#9#9#9#39'2'#39#9'GB,            '
      '  '#9#9#9#9#9'ID,            '
      '  '#9#9#9'MID_RET_DT'#9'RET_DT,   '
      '  '#9#9#9#9#9'ADJMT_DT,      '
      '  '#9#9#9#9#9'MID_RET_DT,    '
      '  '#9#9#9#9#9'JOBTYPE_CD,    '
      '  '#9#9#9#9#9'NM,            '
      '  '#9#9#9#9#9'SSN,           '
      '  '#9#9#9#9#9'JOBTYPE1_CD,   '
      '  '#9#9#9#9#9'POSRK_CD,      '
      '  '#9#9#9#9#9'COST_UNT_CD,   '
      '  '#9#9#9#9#9'CU_DUTY_CD,    '
      '  '#9#9#9#9#9'PYSTEP,        '
      '  '#9#9#9#9#9'IN_HOSPI_DT,   '
      '  '#9#9#9#9#9'TELEPHONE,     '
      '  '#9#9#9'ADDR'#9#9'ADDRESS,       '
      '  '#9#9#9#9#9'RET_RSN,       '
      '  '#9#9#9#9#9'T_WK_DAYS,     '
      '  '#9#9#9#9#9'RET_ALW,       '
      '  '#9#9#9#9#9'RET_INCM_D,    '
      '  '#9#9#9#9#9'RET_INCM_T,    '
      '  '#9#9#9#9#9'AVR_TAXST,     '
      '  '#9#9#9#9#9'EXP_WORKAT,    '
      '  '#9#9#9#9#9'COMPUT_TAX,    '
      '  '#9#9#9#9#9'TAXD,          '
      '  '#9#9#9#9#9'GATAX,         '
      '  '#9#9#9#9#9'RES_TAX,       '
      '  '#9#9#9#9#9'DB_MON_CNT,    '
      '  '#9#9#9#9#9'PA_MON_CNT,    '
      '  '#9#9#9#9#9'ACCU_MON,      '
      '  '#9#9#9#9#9'ACCU_YR,       '
      '  '#9#9#9#9#9'RETMN_APP,     '
      '  '#9#9#9#39#39#9#9'YEAR_YN,       '
      '  '#9#9#9#39#39#9#9'HRET_YN,       '
      '  '#9#9#9'0'#9#9'HRET_ALW,      '
      '  '#9#9#9#9#9'RINSU_MONY,    '
      '  '#9#9#9#9#9'YMVAC,         '
      '  '#9#9#9#9#9'AVR_SALARY,    '
      '  '#9#9#9#9#9'RET_MONY,      '
      '  '#9#9#9#9#9'B_OTH_PY,      '
      '  '#9#9#9#9#9'HOLI_PY,       '
      '  '#9#9#9#9#9'OT_PY,         '
      '  '#9#9#9#9#9'NGT_PY,        '
      '  '#9#9#9#9#9'NPEN_BON,      '
      '  '#9#9#9#9#9'NPEN_PA,       '
      '  '#9#9#9#9#9'MEAL_SPRT_RET, '
      '  '#9#9#9#9#9'TRAF_SPRT_RET, '
      '  '#9#9#9#9#9'NOREST_RET,         '
      '  '#9#9#9#9#9'CAREINS_MN,         '
      '  '#9#9#9#9#9'PY_RET,             '
      '  '#9#9#9#9#9'TAX_RET,            '
      '  '#9#9#9#9#9'CREDIT_ATTMONY,     '
      '  '#9#9#9#9#9'EMP_INS,            '
      '  '#9#9#9#9#9'NORMAL_SAL,         '
      '  '#9#9#9#9#9'REAL_RET_MN,        '
      '  '#9#9#9#9#9'RPT_ACCU_MON,       '
      '  '#9#9#9#9#9'RPT_ACCU_YR,        '
      '  '#9#9#9#9#9'RPT_MON_MONY,       '
      '  '#9#9#9#9#9'RPT_MINUS_MONY,     '
      '  '#9#9#9'0'#9#9'RPT_96_TERM,        '
      '  '#9#9#9'0'#9#9'RPT_HRET_RMD_MON,   '
      '  '#9#9#9#9#9'RPT_RET_ALW_APP,    '
      '  '#9#9#9#9#9'RPT_BORA_RET_MONY,  '
      '  '#9#9#9#9#9'RPT_BORA_RET_ALW,   '
      '  '#9#9#9'0'#9#9'RPT_BORA_HRET_ALW,  '
      '  '#9#9#9#9#9'EDIT_DT,            '
      '  '#9#9#9#9#9'EDIT_ID             '
      '  '#9#9'  FROM  GBRETMIT                   '
      '  '#9#9' WHERE ID       = ISNULL('#39#39', ID)     '
      '  '#9#9'   AND ADJMT_DT LIKE '#39'20040605%'#39'        '
      '  '#9#9'UNION                                                       '
      '  '#9#9'/*'#53748#51649#45236#50669'*/                                                '
      '  '#9#9'SELECT '#39'1'#39#9'     GB,                '
      '  '#9#9#9#9#9'     ID,            '
      '  '#9#9#9'MID_RET_DT'#9'RET_DT,   '
      '  '#9#9#9#9#9'ADJMT_DT,      '
      '  '#9#9#9#9#9'MID_RET_DT,    '
      '  '#9#9#9#9#9'JOBTYPE_CD,    '
      '  '#9#9#9#9#9'NM,            '
      '  '#9#9#9#9#9'SSN,           '
      '  '#9#9#9#9#9'JOBTYPE1_CD,   '
      '  '#9#9#9#9#9'POSRK_CD,      '
      '  '#9#9#9#9#9'COST_UNT_CD,   '
      '  '#9#9#9#9#9'CU_DUTY_CD,    '
      '  '#9#9#9#9#9'PYSTEP,        '
      '  '#9#9#9#9#9'IN_HOSPI_DT,   '
      '  '#9#9#9#9#9'TELEPHONE,     '
      '  '#9#9#9#9#9'ADDR,          '
      '  '#9#9#9#9#9'RET_RSN,       '
      '  '#9#9#9#9#9'T_WK_DAYS,     '
      '  '#9#9#9#9#9'RET_ALW,       '
      '  '#9#9#9#9#9'RET_INCM_D,    '
      '  '#9#9#9#9#9'RET_INCM_T,    '
      '  '#9#9#9#9#9'AVR_TAXST,     '
      '  '#9#9#9#9#9'EXP_WORKAT,    '
      '  '#9#9#9#9#9'COMPUT_TAX,    '
      '  '#9#9#9#9#9'TAXD,          '
      '  '#9#9#9#9#9'GATAX,         '
      '  '#9#9#9#9#9'RES_TAX,       '
      '  '#9#9#9#9#9'DB_MON_CNT,    '
      '  '#9#9#9#9#9'PA_MON_CNT,    '
      '  '#9#9#9#9#9'ACCU_MON,      '
      '  '#9#9#9#9#9'ACCU_YR,       '
      '  '#9#9#9#9#9'RETMN_APP,     '
      '  '#9#9#9#9#9'YEAR_YN,       '
      '  '#9#9#9#9#9'HRET_YN,       '
      '  '#9#9#9#9#9'HRET_ALW,      '
      '  '#9#9#9#9#9'RINSU_MONY,    '
      '  '#9#9#9#9#9'YMVAC,         '
      '  '#9#9#9#9#9'AVR_SALARY,    '
      '  '#9#9#9#9#9'RET_MONY,      '
      '  '#9#9#9#9#9'B_OTH_PY,      '
      '  '#9#9#9#9#9'HOLI_PY,       '
      '  '#9#9#9#9#9'OT_PY,         '
      '  '#9#9#9#9#9'NGT_PY,        '
      '  '#9#9#9#9#9'NPEN_BON,      '
      '  '#9#9#9#9#9'NPEN_PA,       '
      '  '#9#9#9#9#9'MEAL_SPRT_RET, '
      '  '#9#9#9#9#9'TRAF_SPRT_RET, '
      '  '#9#9#9#9#9'NOREST_RET,         '
      '  '#9#9#9#9#9'CAREINS_MN,         '
      '  '#9#9#9#9#9'PY_RET,             '
      '  '#9#9#9#9#9'TAX_RET,            '
      '  '#9#9#9#9#9'CREDIT_ATTMONY,     '
      '  '#9#9#9#9#9'EMP_INS,            '
      '  '#9#9#9#9#9'NORMAL_SAL,         '
      '  '#9#9#9#9#9'REAL_RET_MN,        '
      '  '#9#9#9#9#9'RPT_ACCU_MON,       '
      '  '#9#9#9#9#9'RPT_ACCU_YR,        '
      '  '#9#9#9#9#9'RPT_MON_MONY,       '
      '  '#9#9#9#9#9'RPT_MINUS_MONY,     '
      '  '#9#9#9#9#9'RPT_96_TERM,        '
      '  '#9#9#9#9#9'RPT_HRET_RMD_MON,   '
      '  '#9#9#9#9#9'RPT_RET_ALW_APP,    '
      '  '#9#9#9#9#9'RPT_BORA_RET_MONY,  '
      '  '#9#9#9#9#9'RPT_BORA_RET_ALW,   '
      '  '#9#9#9#9#9'RPT_BORA_HRET_ALW,  '
      '  '#9#9#9#9#9'EDIT_DT,            '
      '  '#9#9#9#9#9'EDIT_ID             '
      '  '#9#9'  FROM  GBRETIRT                   '
      '  '#9#9' WHERE ID       = ISNULL('#39#39', ID)     '
      '  '#9#9'   AND ADJMT_DT LIKE '#39'20040605%'#39') A,   '
      '  '#9#9'(/*'#50672#47568#51221#49328' '#51452#49548'*/                                          '
      '  '#9#9'SELECT  ID,  RTRIM(RTRIM(ADDR2))||'#39' '#39'||      '
      '  '#9#9#9#9'RTRIM(RTRIM(ADDR))'#9#9'ADDR      '
      '  '#9#9'  FROM GBYRADJT                                             '
      '  '#9#9' WHERE ID       = ISNULL('#39#39', ID)     '
      '  '#9#9'   AND ADJMT_DT LIKE '#39'20040605%'#39') B    '
      '  '#9' WHERE A.ID = B.ID) A       '
      '  WHERE A.ID *= B.ID           '
      '    AND A.ID *= C.ID           ')
    Left = 112
    Top = 8
  end
end
