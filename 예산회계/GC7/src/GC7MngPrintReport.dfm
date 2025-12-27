object MngPrint: TMngPrint
  Left = 93
  Top = 55
  Width = 1187
  Height = 939
  VertScrollBar.Position = 222
  Caption = #44256#51221#51088#49328' '#44288#47532#45824#51109
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Scaled = False
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object QuickRep1: TQuickRep
    Left = 0
    Top = -222
    Width = 794
    Height = 1123
    Frame.Color = clBlack
    Frame.DrawTop = False
    Frame.DrawBottom = False
    Frame.DrawLeft = False
    Frame.DrawRight = False
    BeforePrint = QuickRep1BeforePrint
    DataSet = DS1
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
    OnNeedData = QuickRep1NeedData
    Options = [FirstPageHeader, LastPageFooter]
    Page.Columns = 1
    Page.Orientation = poPortrait
    Page.PaperSize = A4
    Page.Values = (
      200.000000000000000000
      2970.000000000000000000
      300.000000000000000000
      2100.000000000000000000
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
    object QRBand1: TQRBand
      Left = 38
      Top = 113
      Width = 718
      Height = 266
      Frame.Color = clBlack
      Frame.DrawTop = False
      Frame.DrawBottom = False
      Frame.DrawLeft = False
      Frame.DrawRight = False
      AfterPrint = QRBand1AfterPrint
      AlignToBottom = False
      BeforePrint = QRBand1BeforePrint
      Color = clWhite
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        703.791666666666700000
        1899.708333333333000000)
      BandType = rbPageHeader
      object QRShape2: TQRShape
        Left = 0
        Top = 142
        Width = 718
        Height = 120
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          317.500000000000000000
          0.000000000000000000
          375.708333333333300000
          1899.708333333333000000)
        Shape = qrsRectangle
        VertAdjust = 0
      end
      object QRShape10: TQRShape
        Left = 424
        Top = 142
        Width = 1
        Height = 119
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          314.854166666666700000
          1121.833333333333000000
          375.708333333333300000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRShape9: TQRShape
        Left = 359
        Top = 142
        Width = 1
        Height = 119
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          314.854166666666700000
          949.854166666666700000
          375.708333333333300000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRShape8: TQRShape
        Left = 244
        Top = 142
        Width = 1
        Height = 119
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          314.854166666666700000
          645.583333333333300000
          375.708333333333300000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRShape7: TQRShape
        Left = 179
        Top = 142
        Width = 1
        Height = 119
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          314.854166666666700000
          473.604166666666700000
          375.708333333333300000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRShape6: TQRShape
        Left = 65
        Top = 142
        Width = 1
        Height = 119
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          314.854166666666700000
          171.979166666666700000
          375.708333333333300000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRShape5: TQRShape
        Left = 0
        Top = 222
        Width = 717
        Height = 1
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          2.645833333333333000
          0.000000000000000000
          587.375000000000000000
          1897.062500000000000000)
        Shape = qrsHorLine
        VertAdjust = 0
      end
      object QRShape3: TQRShape
        Left = 0
        Top = 182
        Width = 717
        Height = 1
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          2.645833333333333000
          0.000000000000000000
          481.541666666666700000
          1897.062500000000000000)
        Shape = qrsHorLine
        VertAdjust = 0
      end
      object QRLabel1: TQRLabel
        Left = 245
        Top = 72
        Width = 227
        Height = 23
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          60.854166666666670000
          648.229166666666700000
          190.500000000000000000
          600.604166666666700000)
        Alignment = taCenter
        AlignToBand = True
        AutoSize = False
        AutoStretch = False
        Caption = #51032#47308#44592#44592' '#44288#47532#45824#51109
        Color = clWhite
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -19
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 14
      end
      object QRLabel3: TQRLabel
        Left = 16
        Top = 118
        Width = 69
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          42.333333333333330000
          312.208333333333300000
          182.562500000000000000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #49324#50857#48512#49436' :'
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRDBText3: TQRDBText
        Left = 88
        Top = 118
        Width = 62
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          232.833333333333300000
          312.208333333333300000
          164.041666666666700000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Color = clWhite
        DataSet = DS1
        DataField = 'DEPT_NM'
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRLabel2: TQRLabel
        Left = 208
        Top = 118
        Width = 69
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          550.333333333333300000
          312.208333333333300000
          182.562500000000000000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #44288#47532#48264#54840' :'
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRDBText1: TQRDBText
        Left = 280
        Top = 118
        Width = 48
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          740.833333333333300000
          312.208333333333300000
          127.000000000000000000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Color = clWhite
        DataSet = DS1
        DataField = 'MGTNO'
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRLabel4: TQRLabel
        Left = 376
        Top = 118
        Width = 69
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          994.833333333333300000
          312.208333333333300000
          182.562500000000000000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #44228#51221#44284#47785' :'
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRLabel9: TQRLabel
        Left = 0
        Top = 155
        Width = 63
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          0.000000000000000000
          410.104166666666700000
          166.687500000000000000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #51109#48708#47749
        Color = clWhite
        Transparent = True
        WordWrap = True
        FontSize = 10
      end
      object QRDBText9: TQRDBText
        Left = 68
        Top = 146
        Width = 110
        Height = 31
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          82.020833333333330000
          179.916666666666700000
          386.291666666666700000
          291.041666666666700000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = True
        Color = clWhite
        DataSet = DS1
        DataField = 'MODEL_NM'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = True
        WordWrap = True
        FontSize = 10
      end
      object QRLabel10: TQRLabel
        Left = 179
        Top = 155
        Width = 63
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          473.604166666666700000
          410.104166666666700000
          166.687500000000000000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #52712#46301#51068#51088
        Color = clWhite
        Transparent = True
        WordWrap = True
        FontSize = 10
      end
      object QRDBText10: TQRDBText
        Left = 247
        Top = 155
        Width = 111
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          653.520833333333300000
          410.104166666666700000
          293.687500000000000000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = DS1
        DataField = 'ACQ_DTE'
        Transparent = True
        WordWrap = True
        FontSize = 10
      end
      object QRLabel11: TQRLabel
        Left = 360
        Top = 155
        Width = 61
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          952.500000000000000000
          410.104166666666700000
          161.395833333333300000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #52712#46301#44396#48516
        Color = clWhite
        Transparent = True
        WordWrap = True
        FontSize = 10
      end
      object QRDBText11: TQRDBText
        Left = 427
        Top = 155
        Width = 110
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          1129.770833333333000000
          410.104166666666700000
          291.041666666666700000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = DS1
        DataField = 'CODNAME'
        Transparent = True
        WordWrap = True
        FontSize = 10
      end
      object QRLabel12: TQRLabel
        Left = 543
        Top = 149
        Width = 52
        Height = 32
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          84.666666666666670000
          1436.687500000000000000
          394.229166666666700000
          137.583333333333300000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #47924#49345#48372#51613' '#44592#44036
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = True
        WordWrap = True
        FontSize = 8
      end
      object QRDBText12: TQRDBText
        Left = 610
        Top = 155
        Width = 103
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          1613.958333333333000000
          410.104166666666700000
          272.520833333333300000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = DS1
        DataField = 'WARRANTY'
        Transparent = True
        WordWrap = True
        FontSize = 10
      end
      object QRLabel13: TQRLabel
        Left = 0
        Top = 195
        Width = 63
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          0.000000000000000000
          515.937500000000000000
          166.687500000000000000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #44508#44201
        Color = clWhite
        Transparent = True
        WordWrap = True
        FontSize = 10
      end
      object QRDBText13: TQRDBText
        Left = 67
        Top = 195
        Width = 110
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          177.270833333333300000
          515.937500000000000000
          291.041666666666700000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = DS1
        DataField = 'SZ'
        Transparent = True
        WordWrap = True
        FontSize = 10
      end
      object QRLabel14: TQRLabel
        Left = 179
        Top = 195
        Width = 63
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          473.604166666666700000
          515.937500000000000000
          166.687500000000000000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #52712#46301#44552#50529
        Color = clWhite
        Transparent = True
        WordWrap = True
        FontSize = 10
      end
      object QRDBText14: TQRDBText
        Left = 247
        Top = 195
        Width = 111
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          653.520833333333300000
          515.937500000000000000
          293.687500000000000000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = DS1
        DataField = 'ACQ_PRC'
        Mask = '#,##0'
        Transparent = True
        WordWrap = True
        FontSize = 10
      end
      object QRLabel15: TQRLabel
        Left = 360
        Top = 195
        Width = 61
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          952.500000000000000000
          515.937500000000000000
          161.395833333333300000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #45824#47532#51216
        Color = clWhite
        Transparent = True
        WordWrap = True
        FontSize = 10
      end
      object QRDBText15: TQRDBText
        Left = 427
        Top = 195
        Width = 110
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          1129.770833333333000000
          515.937500000000000000
          291.041666666666700000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = DS1
        DataField = 'VENDOR_NM'
        Transparent = True
        WordWrap = True
        FontSize = 10
      end
      object QRLabel16: TQRLabel
        Left = 539
        Top = 189
        Width = 61
        Height = 33
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          87.312500000000000000
          1426.104166666667000000
          500.062500000000000000
          161.395833333333300000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #51032#47308#44592#44592' '#46321#44553
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = True
        WordWrap = True
        FontSize = 8
      end
      object QRDBText16: TQRDBText
        Left = 610
        Top = 195
        Width = 103
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          1613.958333333333000000
          515.937500000000000000
          272.520833333333300000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = DS1
        DataField = 'MACHGRADE'
        Transparent = True
        WordWrap = True
        FontSize = 10
      end
      object QRLabel17: TQRLabel
        Left = 0
        Top = 234
        Width = 63
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          0.000000000000000000
          619.125000000000000000
          166.687500000000000000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #51116#47932#50948#52824
        Color = clWhite
        Transparent = True
        WordWrap = True
        FontSize = 10
      end
      object QRDBText17: TQRDBText
        Left = 67
        Top = 234
        Width = 110
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          177.270833333333300000
          619.125000000000000000
          291.041666666666700000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = DS1
        DataField = 'POS'
        Transparent = True
        WordWrap = True
        FontSize = 10
      end
      object QRLabel18: TQRLabel
        Left = 179
        Top = 228
        Width = 63
        Height = 33
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          87.312500000000000000
          473.604166666666700000
          603.250000000000000000
          166.687500000000000000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #46972#48296#48512#52265' '#50976'/'#47924
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = True
        WordWrap = True
        FontSize = 8
      end
      object QRDBText18: TQRDBText
        Left = 248
        Top = 226
        Width = 105
        Height = 30
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          79.375000000000000000
          656.166666666666700000
          597.958333333333300000
          277.812500000000000000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = True
        Color = clWhite
        DataSet = DS1
        DataField = 'LABEL'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = True
        WordWrap = True
        FontSize = 10
      end
      object QRLabel19: TQRLabel
        Left = 360
        Top = 234
        Width = 61
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          952.500000000000000000
          619.125000000000000000
          161.395833333333300000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #50672#46973#52376
        Color = clWhite
        Transparent = True
        WordWrap = True
        FontSize = 10
      end
      object QRDBText19: TQRDBText
        Left = 427
        Top = 234
        Width = 110
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          1129.770833333333000000
          619.125000000000000000
          291.041666666666700000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = DS1
        DataField = 'PHONE'
        Transparent = True
        WordWrap = True
        FontSize = 10
      end
      object QRLabel20: TQRLabel
        Left = 540
        Top = 228
        Width = 61
        Height = 33
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          87.312500000000000000
          1428.750000000000000000
          603.250000000000000000
          161.395833333333300000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #51032#47308#44592#44592' '#44396#48516
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = True
        WordWrap = True
        FontSize = 8
      end
      object QRDBText20: TQRDBText
        Left = 610
        Top = 234
        Width = 103
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          1613.958333333333000000
          619.125000000000000000
          272.520833333333300000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = DS1
        DataField = 'MACHCODE'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = True
        WordWrap = True
        FontSize = 10
      end
      object QRExpr1: TQRExpr
        Left = 451
        Top = 117
        Width = 255
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          1193.270833333333000000
          309.562500000000000000
          674.687500000000000000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        ResetAfterPrint = False
        Transparent = False
        WordWrap = True
        Expression = 'DS1.ACCT_CD + '#39'   ['#39' + DS1.ACCT_NM + '#39']'#39
        FontSize = 10
      end
      object QRI_SNUDHLogo: TQRImage
        Left = 464
        Top = 3
        Width = 236
        Height = 38
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          100.541666666666700000
          1227.666666666667000000
          7.937500000000000000
          624.416666666666700000)
        Picture.Data = {
          0954474946496D6167653B1E0000474946383961A70141000000002C00000000
          A701410087084AA518529C21529C215A9C295A9C31639C39639C42639C426B9C
          4A4A4A4A4A524A52524A6B9C4A739C52525252525A525A5A52739C5A5A5A5A5A
          635A63635A739C5A7B9C5A7BA563636363636B636B6B637B9C637BA56384A56B
          6B6B6B6B736B73736B84A573737373737B737B7B7384A5738CA57B7B7B7B7B84
          7B84847B8CA57B94A57B94AD84848484848C848C8C8494AD8C8C8C8C8C948C94
          948C94AD8C9CAD94949494949C949CAD949CB594A5B59C9C9C9C9CA59CA5B59C
          ADB5A5A5A5A5A5ADA5ADADA5ADB5A5ADBDADADADADB5BDB5B5B5B5B5BDB5B5C6
          B5BDC6BD8C84BD8C8CBD948CBD9494BD9C94BD9C9CBDA59CBDA5A5BDBDBDBDBD
          C6BDC6C6BDC6CEC6847BC68C84C68C8CC6A5A5C6ADADC6B5ADC6B5B5C6BDB5C6
          C6C6C6C6CEC6CECECE7B73CE8473CE847BCEBDBDCEC6BDCEC6C6CECECECECED6
          CED6D6D67B6BD67B73D6CEC6D6CECED6D6D6D6D6DED6DEDEDE736BDE7B6BDED6
          D6DEDEDEDEDEE7DEE7E7E77363E7736BE7E7E7E7E7EFEF7363EFE7E7EFEFE7EF
          EFEFEFF7F7F77363F7736BF77B6BF77B73F78473F7847BF78C7BF78C84F79484
          F7948CF79C8CF79C94F7A59CF7AD9CF7ADA5F7F7F7F7FFFFFFADA5FFB5ADFFBD
          B5FFBDBDFFC6BDFFC6C6FFCEC6FFCECEFFD6CEFFD6D6FFDED6FFDEDEFFE7DEFF
          E7E7FFEFE7FFEFEFFFF7EFFFF7F7FFFFF7FFFFFF000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          000000000008FE0049091C48B0A0C18308132A5CC8B0A1C38710234A9C48B1A2
          C58B18336ADCC8B1A3C78F20438A1C49B2A4C9932853AA5CC9B2A5CB973063CA
          9C49B3A6CD9B3873EADCC9B3A7CF9F40830A1D4AB4A8D1A348932A5DCAB4A9D3
          A72A1F3D824A55E4953D58B36ADDCAB5ABD7AF144FC428284382030C460E12F9
          C1B62D413A5349F9C9337042DA84364454CD68A385464802E998482230C90A3F
          7B975EFDCAB8B1E33D771AE6B18178A008BF035B40F8E1258602290627389040
          5A0206820E8808B4715A606A8236DC108C9121F1C51D982F0AD940AAC8101D95
          F3F4A8818654083A07A7C6B59D530956407BA04B8F4E7DBAF5EAD8AF5FDFD3F0
          4C82E29653FEA0FE31F083DE821462B859EF06F940073CF2D06991618708110B
          540B7C9400C86C0FCC55D4D742695476900EA4E4E00671453C42034130905283
          1F35E8700629740D048610160498D355DA6527628824661719436824209B65B9
          91E2C00E0379708241122460A38D00BE67A302096840440C2E28A01F29FCDD25
          106D1E4E74438B05B96102153D0C71500F211C010618553C58C10A42A8A0C210
          25AC400A0E3A3898460319924207030CA8F04592352D466220D40D6209279614
          F21C76740E32E21E7442B7C77209499100622DDCF7408B362810C30FF8796110
          0632E491871D96A2B6C31B69B4D0DA28AF05A680A403C5A0019C110D88100C2A
          20F68594FE04BD51440D359082800A38D4A082AEACAA406511309440C3232518
          0661126F8051030C69A2DA929C5839E208758B70F2DC239218E2082981DEC989
          B59E1CE249227B14A28927D3EEC18826CF9DB8906717B670C209123049840718
          9C706168A39536016A3678E1C509199C90008F410C044402469282A4B30EE196
          1082AD9232451102E930AB8439C07040082BA4F1480E495CEA430F7EB811410F
          06B8B102105F8081C65442C080830F7C9002C31F10B764C59E805042C973EB46
          370829850072B49E7B0C52C822A4EC31EE278900028A238980B288BA985037E8
          427E38E00004EE912282783FC6A0F6DA6C0FB9565B3FC0F81E8F0B24E0011D02
          3B6024FE050E2C40AAC339F6BC90AA073D488A0A532591C41749E080831F3DA8
          90C723C00201430D0C9CA14309CBE65A0315755C9EE00A3520D1030C7D988080
          1E79602CB84AD0EE8189244D173209BB5849220A1FA23822E8229254D2BB2889
          8CBB0828D031C2C9229664B227A1078920411E1E485087409701FE8107F82AC0
          FDF61FD820850D3BD87083F9E8974FDE237D48E5C77212DCD58203749CA0C0BE
          0FBF9ED09209A5D10391888344114AF0871EE06056353080054C108208E82057
          8EA3150E1A40031DA8A0002A88401E1C47053084C00D0DA8831FD0908784E90F
          25D00284282621BBA9B08B119288E1EC262109DF3942127FD084EE1031AE4674
          6D0FFE891005263AF143AC408F207E1081032EF4080C4800312068111DE84084
          049C618AA5C28016B7C8450A048E143FB08118C528B71628E02E4A948DA94E88
          172615040C2AD0410D1AB0813CF8E00C1558D917A88003CE2D44076860807BE8
          1001139062034358C11B246707181C71228F64A3417E461D4680E2118748DE26
          D475434940A28635C44A234421883D8082878940C4234A49894AA88B5D828AA4
          5C44B022B9C4602AD99B5B02EA9600091804125209E62309A6810C688034443A
          C1DF1C8698FC4992201253C81784F00828A9A00A35B00007D2700634F00C4102
          890000C6394E388C492EC3A901990C50048C3D4205816C904462D0A2F9290003
          FBFE520B8C30001A3AC4800844D8D7096C50910C0CA9207448C0404895328140
          6A203B104B865A30968EC869108F4884243C913C58828277447A041F929751AC
          4C2D117738D72544A12747388F3AB254C8D90862A99AB6E05F0571C0C176AA80
          23D2E10C6D00AA66DEF5C567AEC68D06B9580E481101210C010D0B32A4407030
          900A002000E30C806CC049A4076E0001AECBC30A06E3103F4C6039F41CC80F26
          40971D3880204688AB1126830252F0134331008107E4365082CC6B047FFD9B14
          16601A5279202D6768816229AA2605884A204668CD43493182C3B64002537141
          4539B2983D1C827680A8041E00E108DC2D22128E680423261135201E222BE31A
          FE57746E68883BA8EBA5469C482E05220105D44D01A33188C086BB8304F4C120
          1EE0692FDF551BA312847F0BA1433675C6005A85007103E12A1DAE44857126E1
          1154DDCF0A72D003C2602802D77B481E0E55AADC3096480970CF7A3190017CDA
          6046FC048208462082130096147D1D080F7640E01D48E0A07990C2148E4B0A83
          92E20C31B0410C4EF0563A38B6B146F811064820B6F3C497B7927A2F477E26A8
          AC0042935859A1B4565C62E978021154EB4AD162A95BF10CA45EC3F5423E11E2
          859E22F7047EE8C31FDEF7AE53397720844B480D68502B137809061B38CE40C2
          8B44726A6E206E088109C2EA263488C9216E50681E001AC58110E1015270C3FE
          4D07B25ED888879F5E98DFA35A00231248C04707F1C090CC22B6E6EAB9205E78
          809A143A68EE5120037970435E044201189D4101C8519B47E4349DAC2CC2957B
          108541FC54E94A18C212AF35717416C14298EAB645A4E122066A79102FB0B720
          1E38CB1629D00685C4A0A8468DA642C834043710660A1128826032C4D581F8E1
          AA00B8B2404AE0872354E1BC341042115450B68510C1017E3803F7EA054D0C40
          400465CBC3855773960580A6AF7E48005DFC6B0456C7684853A403062A9A0123
          9DE11141388D85D902870B47F60731308F40DA3001E09287149A9DB4D7B60334
          EC88BAC4B68D4EA545FD358C944F063690C10C62D02C83B841044724C2C6FE33
          1E613B1CF9214946880EBEB0010ED46003248C801D1E8100BA50D9D8E3D46078
          FDB00215F4C1370C80831F4250834708C12118780006E29256B639FD9F6D46B2
          07A4208173BF402E0E78038009CA664919E11113000D4180E0800C3958200F38
          C3A2137A9F306F8FBE00F7805EA410D71F106107119674472859E91075A5EF0E
          17D4891D1ED3930305BA0829021870408706306082C5C9C3837270989B0BE4D8
          58BD32CF1FF107C4F5A008340876878A9D90173C917B5369BADA5A300207AC1E
          EA845E4D5DEF8A86B33CE03C0186EC6954F461B58AEDE07F160804CE60847E5E
          F8110005A8D81F8A02EE25E032369882883792C2855B5FF07FCAFE750AFE6F78
          9FA4BC203880010CD0803A24F800CAB452272956102136CB659C08A0030EDE39
          903A44800E08F0C10A0CC0AC1EF0C6D612801C8FE00163915602313E14264619
          B25E62A374F7655762E70746904F442076BA470A0940042430107420020F9037
          33D0606961290E90665E0050E346103F20165230247F90008F4007A4E10032A0
          70D7B7707710065610061107787110066110070D077815D77D46A16B07F13816
          D00335E33A8C470A8B24105F460A153000748079B2C12A71C1737E0003A34003
          67E00745D00326502B0A910706F2087AE030B961048B654616E80668C00669F0
          0636F06616C81AF4455FCB1459A4006934650371F10669810101B523FE0BE000
          13B0570B601037B50323F04403210A2EE0068F90066D20161EC1772312075C20
          15FB610661B02771F00495011873800577807D13C77D46B813DF47105455034E
          02032130103000077CA02C09124EE3340060304EB2D1005BA8020481061C0003
          9153044B354F6D382FF3E200CB041BF86581C42757F14324F791742290002070
          1F227070C8D5306F9182F0E51E18208EA4601FC66620D4D7705EB30409A105B6
          650591C40642E877AEF88A398178069107548006E1F70887411044E75406C454
          C8866C01A075E0C47308B50251425596E71006480AAC316004D67148367B1608
          6B77C1037133923F20923B308D03717606915005C11F2B7260D074FE1E21113B
          D3D1040B3107517093B6C58A58010AFC5814B1281008F0052C40077A406D0601
          0388E1412A90733EB0906E0009FFE307C6681043000669B001E0D50726071112
          86640EE001E0233706C13EA4307508516F152102E4C88110601031B0281AB074
          D0D42FA471757B37847B1006FBB8105C008F8070073EF99343818405F1403DC0
          00ECF73F04510760500131C36C051001022104C8E6065FC00355B00132935E03
          F1083DD0037900035510026F52116740044060773FB06311F103EE361252F028
          D0930739E60573608313979B1A318A3C39981781025AE48E92213019822FB8D6
          1022405F1411035AC4910C819C16A1457535113BA045B1795409FE4155065003
          215004E051991580063273064590047E300A1A320442F0073070255F10334D45
          1054C00113B402349004D546981641937B10077DC91051C070C06911C9A500D0
          A910C59581AEA1006F2911BDF55613310207939D0BF10009206804118357B8A1
          53E48EFC61376AE1010F301A28109B2D7030AE3910FEB8A1C2E60321200A5338
          55A457036B681047709AD965793550051580008F6086FC89119C2828F2B8117C
          3084822953BE055C4DEA000AA08EC9A56E11B1030B10A568B75C04E106F44258
          FA72103522A104E12932607719B603D063300BB09F0D01010920A60768239B45
          0A8692002EB0A10753540348373C459602D10275B3A2DA7910FEE26702749007
          71B41CCC58912B109E02F17906F140544010E0390438201C3C33A417517D80C0
          051DB1937B624A32B553BFB54B09B04C1EC023099A103BC023FAD1371A2A1056
          AA5C0930A7BC055C0601A53BB5231D47A180882118E001F525ACC13AAC5C470A
          250AA774CA23733A050733A7FCB100456530C025236671300D63465684108639
          10424007C2628BFF470A90A04EA45718EAE4399E49103A90038623105176066F
          60022B50029ABAA9A10A1D64D011F9581D4B9A1097E5444E74AD0E4028C9B500
          D079064AA400F592263FB04B0787A1BE045907331AD5E35B0970030511A12D49
          617483B11D6730BD9750A6CAA7BF951B50AAAC86B200733AFE58B5EA053B5092
          AD2AA21C783010504B33DB1A7F1AA808119476200476902B1432893DF04003D1
          0304B0014980317680317F5001163005523555644210126441C271AF1651A4D1
          B1AF1CD1835E53A00CF1030AA000322910A94AA50531B3A52A8D02C10307F3AA
          0E10ABBA7AACC5055CCDC2B10621810516B3D033027533483BA5533AC5233A95
          1B3512AB07C8231E703EE5633FB50AB9A4FA450FAB007E6A57BB6420DA2AA8A4
          D0A256EB073A900442504B90600155BB1F0C80064540556228107CC08C04E03A
          A4E055B248901382320DF1083FC07D36705018523E9C0B4D26B4179C9A059F8A
          7D3D091135B200E478A02D907136801C4660AAA6D13778FEBB8E3AA51F120B59
          3CB2817E55377EAAB7037106E45BBEE6EB8E22C0236C5A100BE3280381A10F3A
          1086C2A765FBA68E9202BB64B8342B1037B04BBE9BB66902A8DB7A104129102A
          7006500273EC7A7301206D54D53A0251013E900308C0AEC5E60769401C425007
          158910EBD5711E9088898818B907850E7002F3E3A780EA00EE65AB50E19F47AA
          116DA0A462AB103670303A1B23A67A23A0D15BB57A79073A23708BA52EB2001A
          7AC3CC0B680733233786AB35AB5C3CE2AA7E7530EB0B4D7573AC615A1052A0BF
          864B37316006C947B6DE03573CC2C49797B2994A0A9BCBAD48450A4250024360
          021CB00245C06A466BC03D800042502B109C0706B001FE1B6000B2586C9B2904
          1349AE0DD1AAAEB957743007E6B475638A195320A6D7B91E1360600773AC55C1
          B5FFC9114F2022A2DA105BBC4B6E74A0507AA55230BF46161857EA00A300B7F9
          91A5132B03D85A10DE61B60421BE8366B2A6BAA60441A10BC09B78C12364F900
          89A8C5BBC49671150437ECBE9F89231BDA3709A04C6E600435A20066ACC63C4B
          C06D1CA46B12023880BBD9C55560400A702004AC7B747E300554300515BCA304
          113373CC641B30050CF1060EA04407C53D2880C2027102F972179AF8608D883D
          07671F737102219818D58715B5A6116A707DFFBA105E5037857BB9695B81C5D7
          07B49C00978B013C7206B30A5CD23CB10FEB7A6BBBFE4B73AACB7E7002297002
          FDDC7C653BB10341AD559C196F3A24295B537031CA73CA05751303301B37AD2A
          AD056104BACA230743580CF6A7218D109E3B108BF308152056943965E7FA0888
          01C16FB1C0F13C042F17028FD07E0A41757E21050E70A702A101233003E4F3CF
          8DBB2F151D0306B659F2F2CF2D1004F7A2C9544193D061051A41068039D10941
          B6151BC59A7CB0CD92A2493CC5E636B349CDB002216E6F9A4F70A0ABACA6CBD1
          F3A6970BCCEE6607F55551E97BAA37B6AB0793CA2A4D9FCF4AAD258B6B54F7B1
          CFD77102CCB905ECC63E60075320C19E79C76E5C072BF00518A307AEC340A463
          203AC0556710018D1A2138F0C809E10714208E79FE200295C1C873E006EBC6D7
          89850207650761E9447970021F20012EFC149C0C1D161A116BA097A1ECC1C07C
          4F7D700275B300C70AC0632AC50431DA5250B9FDA253F1ABAD2C8C1B3AB500D9
          4C0A9A5D1044C023985510365D10EB35C6A44001BB9426180AA54A8DDA0C0B8E
          2290012A8D0225FBA6C9490A30DBBB70A107C4078952B0C607D1AD03314021B0
          01CCA89FF02C102610010310014BF5BA02D19D0760016972BABDE1061C500453
          000369B01089D6C870E0C873400769801CB126366109C99DDBB7560E1A7C0004
          41B01C2DB0D0C4CBDE61801151A0978159C397170384FB7CEAA9C63B555107DA
          2C955BE0D69B0733ABBD5A4A24A91AC507E33DFE9A96CB4E7C10CE0AA5BE4B59
          BBE46EEBB5007AF1083CA2B8CB7B1FFC7506A37CA5A4FAAC5ED0166EB5BFA501
          0112A0E925CA4B4A9D0041303F036C10B5BD0294A34E3D400518B3BA5C954104
          100154D5B418F2A316400069F24074E10743E0073890041B8039370D607D2336
          6F9A88C1751033E01F66038DDDF85727A08E0F069B76671BFE29283659117300
          985961E6448201AD7CB96644DF683BE13465B838CB23A7F1B0B15CC48A8B91D6
          DB4B977BABCA6A6603DE4BCEFDCF54ECE0073377204E1018DAEE2B3BB8FA0BAD
          793A107AAEE7169EBF574A042A6E10516D6CAD920760603335F0071542657E50
          021610025AE7074767CE2A70040390331983FE0386B43260600234F00767002B
          0EB100D9F9032D90022D80022DC006047106F2618E048102F9EC007C4D155C5B
          695E2B117E10D1644ED80E2E01E076107A77963612B216DDBB1E0EA56931C411
          7BE75BEA05E97DE07EE0E1BF65D11FE9D9FA3EC66750926690CB6FFA8F79C007
          35F5F637BA1F052F10026B1A66E15BC12A163BC0057421EAB4DDC6EC5A0326F0
          EB6562405C452559C603A420DC3B9E03381002C64D26BEB62C70C18411A10038
          6F104620616204010DA3672C791067806DA4E006084AEDDA0E1D77F0D010F108
          A31878614B1174507C6DA558C4D90713C04B258B19B32AB7EDEE10BAFC083B80
          A175D3026750A2105BD3F94E53C98C108FFE00AB10919A44201BD11AE206BEF6
          748F0173E96D2ACAC60BF105EA948C3020041C80E33717E30221EBA57F065570
          068051F21C20047EA0DC71B4AA0901F30CA1019FAF1A91447503A12200414AE0
          4082050D1E449850E1428607AFECD90308A2448911F7DC39D370E0A330142D7A
          8C780794468246282450902081073709FD8858A020A5031B0377A42422F04102
          0924094A50E060E01907331DE424950743CA043F048E48B0A0E519AA67A4A0F4
          70C68B911F334E60701063A7D0863F76A24C80410A152E69124A58409614DA94
          0A1624C878D0468B8579563C7A5303468F103874D4C86158318E1A3A8EC0509C
          38318EC48D6BA87814E1008C1A25FCF8FE24A5A0E5C20C46087AF080E2448A13
          5E0A3E72D0A288080CA06DDFC6CDD0CAC48FBD01DD21A3314FC73B167D5B1CE9
          3346DDA82917984E4887C80E238F08FE40E9949483050F123A7050DB2050B9A4
          4E043D9187E023110A3058378F92CE9CBBCCEFAA646A37818D07E01B9E882AC0
          FAB47B2BA881C043D00194F232E806BE16F2830621F27063051DF288A0070D37
          ECC1872F48A10287A47CE8D0071F8438D1870D4809818A291E79A487226CFBE1
          B3855A706D20226CE091470607A2E3AB166CCCAD48236D7BA837252B7A82A136
          E2E00D2490F60005BE868868CE831D6C002A0107DEB08D072F91DAA927846432
          B3A016443861BD18463368873E0682FE6A013AF240EB2E05ED72AE2E098828AA
          3C847EA84B841F76582AAA1F0DA2430A23E838A885BB161D682F8DD030A08229
          44BCEC2F183F0583063AE818A2073F3E3DD58F12705061051655D00107228FA4
          B5565B6F5528C98AA4EC2D0C3B127202A2E378A5D2A72E7720082A05DA040DBB
          048210083CEF10BA8B025CE313CD8F135A384135D55A6821061B7E30C20DF876
          8280A12E0924A505944458E824050E8A013C4A05DAE1C1851E31000C38BE5021
          0F1570486205150AA2238924AA28C88FC1E0F021071A5654A1875FAFC538638D
          41DB6D58E32ABA480B83DA5843D85DA35432B986F05C608286554A93243115D0
          AECC84528AB956A81C8014340912FE983621965D26C80F9C17C240A5DB2C6568
          082A7A584161156A2880940A9250C18F1AAC24288F2A041E38890D4C18150652
          2C186263B5D7665BA0258EF3B82235CC10288F24E346F937951972032B838A5A
          80C6A890E22EE8BF15C899560015E8D9A7B116EA5B010FFE8E0BE9946E7390A1
          22A620A50A20EA38A307031010A2861ADE104205161A17A8871A58F583813C42
          30616A566B1005B3B677E7BDD62C78F3584988ACD8A23893F35E728F38F686D0
          4B07B83E03A5C4191233013279BA39AD6BA14A80758DC8837026AE23273AA1A4
          E7B58DE9841426050C2148E9C104F59252A188C06485A1601C4A7FC3303A6A58
          411E840004C1B8E50D3A78840AFE20D13B0636D02779381EAFA4048838888C14
          66D88D478835A525708D211E488908E0F306B8EC4770348B96030C57100541E0
          072F84610CE7079AF374CF36DC11D4413C709713C04729298901D254124322FE
          004E05C99742DC470A34F46020A5630C0358B03FC134A00F0C80D405A6508408
          70C00D21A041087A800630E4A004A360A2A90EE64036B6F1206FD360F27E1386
          E020AC09508A631E2FA207D09C413F0EF00006EA23010FDEC66667A24B22EB22
          85DBC0C486A0D9C90A0F123D3D792003775900212DC71C4EA204597AD1D7417A
          A0073888A8612568C9234AD7000E4C2104602A401E38608110BC4F952698021A
          B806861A50618D6E04261B45FE1106E0C5F10E7168821E0A49103360014A1FFB
          187096B9104071D20112F01E6E44E0017821444145F152801474971C81C606A8
          992149B6D94D6ACA2491123822429286C9E608A82908C99C42F677903F082131
          3A00830AEA408A22A800522A301B1D60A0031A986E05EF3BC8145460826056D4
          815988C31D287287635A410B9E381549E690052B84C17812B94318DE304D8604
          692C12B0014B71B5831DDC80A636BD294D77904D8B92224810F0124C67959020
          E8D4A847BD1729D4979B47908E3169F8C20A7270A115D4A0070C708B46FED053
          AEB6ED11A0980326EAE0093D2853A6FB028527C23AD62A1D09465D85EB41DE1A
          57843C62A80D9B135DF50A3BCCB3E2A6AF7B056C60053B58C216D6B087456C62
          15BB58C636D6B18F856C64253B59CA56D6B297C56C6635BB59CE76D6B39F056D
          68453B5A070604003B}
        Stretch = True
      end
      object QRShape13: TQRShape
        Left = 538
        Top = 142
        Width = 1
        Height = 119
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          314.854166666666700000
          1423.458333333333000000
          375.708333333333300000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRShape14: TQRShape
        Left = 603
        Top = 142
        Width = 1
        Height = 119
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          314.854166666666700000
          1595.437500000000000000
          375.708333333333300000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRLabel21: TQRLabel
        Left = 16
        Top = 8
        Width = 161
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          42.333333333333330000
          21.166666666666670000
          425.979166666666700000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #51032#47308#44592#44592#50504#51204#44288#47532#51648#52840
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
      object QRLabel22: TQRLabel
        Left = 16
        Top = 48
        Width = 46
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          42.333333333333330000
          127.000000000000000000
          121.708333333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = '('#48324#52392'6)'
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
    end
    object QRBand2: TQRBand
      Left = 38
      Top = 379
      Width = 718
      Height = 42
      Frame.Color = clBlack
      Frame.DrawTop = False
      Frame.DrawBottom = False
      Frame.DrawLeft = False
      Frame.DrawRight = False
      AlignToBottom = False
      Color = clSilver
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = 0
      Font.Name = 'Arial'
      Font.Style = []
      ForceNewColumn = False
      ForceNewPage = False
      ParentFont = False
      Size.Values = (
        111.125000000000000000
        1899.708333333333000000)
      BandType = rbColumnHeader
      object QRLabel5: TQRLabel
        Left = 576
        Top = 10
        Width = 129
        Height = 19
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          50.270833333333330000
          1524.000000000000000000
          26.458333333333330000
          341.312500000000000000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #48708#44256
        Color = clWhite
        Transparent = True
        WordWrap = True
        FontSize = 0
      end
      object QRLabel6: TQRLabel
        Left = 304
        Top = 10
        Width = 265
        Height = 19
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          50.270833333333330000
          804.333333333333300000
          26.458333333333330000
          701.145833333333300000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #51216#44160#44208#44284
        Color = clWhite
        Transparent = True
        WordWrap = True
        FontSize = 0
      end
      object QRLabel7: TQRLabel
        Left = 96
        Top = 10
        Width = 201
        Height = 19
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          50.270833333333330000
          254.000000000000000000
          26.458333333333330000
          531.812500000000000000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #50696#48169#51216#44160' '#45236#50857
        Color = clWhite
        Transparent = True
        WordWrap = True
        FontSize = 0
      end
      object QRLabel8: TQRLabel
        Left = 8
        Top = 10
        Width = 81
        Height = 19
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          50.270833333333330000
          21.166666666666670000
          26.458333333333330000
          214.312500000000000000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = #51216#44160#51068#51088
        Color = clWhite
        Transparent = True
        WordWrap = True
        FontSize = 0
      end
      object QRShape11: TQRShape
        Left = 0
        Top = 41
        Width = 717
        Height = 1
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          2.645833333333333000
          0.000000000000000000
          108.479166666666700000
          1897.062500000000000000)
        Shape = qrsHorLine
        VertAdjust = 0
      end
      object QRShape1: TQRShape
        Left = 92
        Top = 0
        Width = 1
        Height = 41
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          108.479166666666700000
          243.416666666666700000
          0.000000000000000000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRShape4: TQRShape
        Left = 300
        Top = 0
        Width = 1
        Height = 41
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          108.479166666666700000
          793.750000000000000000
          0.000000000000000000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRShape15: TQRShape
        Left = 572
        Top = 0
        Width = 1
        Height = 41
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          108.479166666666700000
          1513.416666666667000000
          0.000000000000000000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
    end
    object QRBand3: TQRBand
      Left = 38
      Top = 422
      Width = 718
      Height = 35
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
        92.604166666666670000
        1899.708333333333000000)
      BandType = rbDetail
      object QRDBText2: TQRDBText
        Left = 8
        Top = 9
        Width = 81
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          21.166666666666670000
          23.812500000000000000
          214.312500000000000000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = DS1
        DataField = 'MGDATE'
        OnPrint = QRDBText2Print
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRDBText4: TQRDBText
        Left = 96
        Top = 9
        Width = 201
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          254.000000000000000000
          23.812500000000000000
          531.812500000000000000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = DS1
        DataField = 'CHCONTENT'
        OnPrint = QRDBText2Print
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRDBText5: TQRDBText
        Left = 576
        Top = 9
        Width = 129
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          1524.000000000000000000
          23.812500000000000000
          341.312500000000000000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = DS1
        DataField = 'MACHETC'
        OnPrint = QRDBText2Print
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRDBText6: TQRDBText
        Left = 304
        Top = 9
        Width = 265
        Height = 17
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          44.979166666666670000
          804.333333333333300000
          23.812500000000000000
          701.145833333333300000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = DS1
        DataField = 'CHRESULT'
        OnPrint = QRDBText2Print
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRShape12: TQRShape
        Left = 0
        Top = 34
        Width = 717
        Height = 1
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          2.645833333333333000
          0.000000000000000000
          89.958333333333330000
          1897.062500000000000000)
        Shape = qrsHorLine
        VertAdjust = 0
      end
      object QRShape16: TQRShape
        Left = 300
        Top = -1
        Width = 1
        Height = 35
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          92.604166666666670000
          793.750000000000000000
          -2.645833333333333000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRShape17: TQRShape
        Left = 91
        Top = -1
        Width = 3
        Height = 35
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          92.604166666666670000
          240.770833333333300000
          -2.645833333333333000
          7.937500000000000000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
      object QRShape18: TQRShape
        Left = 572
        Top = -1
        Width = 1
        Height = 35
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          92.604166666666670000
          1513.416666666667000000
          -2.645833333333333000
          2.645833333333333000)
        Shape = qrsVertLine
        VertAdjust = 0
      end
    end
    object QRGroup1: TQRGroup
      Left = 38
      Top = 421
      Width = 718
      Height = 1
      Frame.Color = clBlack
      Frame.DrawTop = False
      Frame.DrawBottom = False
      Frame.DrawLeft = False
      Frame.DrawRight = False
      AlignToBottom = False
      Color = clWhite
      ForceNewColumn = False
      ForceNewPage = True
      Size.Values = (
        2.645833333333333000
        1899.708333333333000000)
      Expression = 'DS1.MGTNO'
      Master = QuickRep1
      ReprintOnNewPage = False
    end
  end
  object DS1: TQuery
    Left = 70
    Top = 24
  end
  object Query1: TQuery
    Left = 70
    Top = 24
  end
  object Query2: TQuery
    Left = 70
    Top = 24
  end
end
