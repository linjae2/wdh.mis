object GC5211S1: TGC5211S1
  Left = 18
  Top = 92
  Width = 1018
  Height = 631
  Caption = 'GC5211S1 '#50696#49328#51204#50857' '#48143' '#45236#50669#48320#44221#54788#54889#52636#47141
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
    Left = 7
    Top = 1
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
    Font.Height = -12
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
    ReportTitle = #50696#49328#51204#50857' '#48143' '#45236#50669#48320#44221#54788#54889
    SnapToGrid = True
    Units = MM
    Zoom = 100
    PrevFormStyle = fsNormal
    PreviewInitialState = wsNormal
    object PageFooterBand1: TQRBand
      Left = 38
      Top = 212
      Width = 1047
      Height = 19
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
        50.270833333333330000
        2770.187500000000000000)
      BandType = rbPageFooter
      object QRLabel1: TQRLabel
        Left = 0
        Top = 2
        Width = 61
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
          161.395833333333300000)
        Alignment = taLeftJustify
        AlignToBand = True
        AutoSize = True
        AutoStretch = False
        Caption = '<GC5211S1>'
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 9
      end
      object QRSysData1: TQRSysData
        Left = 920
        Top = 3
        Width = 127
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          2434.166666666667000000
          7.937500000000000000
          336.020833333333400000)
        Alignment = taRightJustify
        AlignToBand = True
        AutoSize = True
        Color = clWhite
        Data = qrsDateTime
        Text = #52636#47141#51068#49884': '
        Transparent = False
        FontSize = 9
      end
    end
    object DetailBand1: TQRBand
      Left = 38
      Top = 141
      Width = 1047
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
        2770.187500000000000000)
      BandType = rbDetail
      object QRDBText1: TQRDBText
        Left = 111
        Top = 2
        Width = 36
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          293.687500000000000000
          5.291666666666667000
          95.250000000000000000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'COST_UNT'
        Transparent = False
        WordWrap = True
        FontSize = 9
      end
      object QRDBText2: TQRDBText
        Left = 150
        Top = 2
        Width = 61
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          396.875000000000000000
          5.291666666666667000
          161.395833333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'LuCOST_UNT'
        Transparent = False
        WordWrap = True
        FontSize = 9
      end
      object QRDBText8: TQRDBText
        Left = 557
        Top = 2
        Width = 61
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          1473.729166666667000000
          5.291666666666667000
          161.395833333333300000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'TRANS_MONY'
        Mask = '#,##0'
        Transparent = False
        WordWrap = True
        FontSize = 9
      end
      object QRDBText3: TQRDBText
        Left = 111
        Top = 19
        Width = 36
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          293.687500000000000000
          50.270833333333330000
          95.250000000000000000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'TO_COST_UNT'
        Transparent = False
        WordWrap = True
        FontSize = 9
      end
      object QRDBText4: TQRDBText
        Left = 150
        Top = 19
        Width = 79
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          396.875000000000000000
          50.270833333333330000
          209.020833333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'LuTO_COST_UNT'
        Transparent = False
        WordWrap = True
        FontSize = 9
      end
      object QRDBText5: TQRDBText
        Left = 17
        Top = 2
        Width = 55
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          44.979166666666670000
          5.291666666666667000
          145.520833333333300000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'TRANS_DTE'
        Transparent = False
        WordWrap = True
        FontSize = 9
      end
      object QRDBText6: TQRDBText
        Left = 316
        Top = 2
        Width = 43
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          836.083333333333400000
          5.291666666666667000
          113.770833333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'ACCT_CD'
        Transparent = False
        WordWrap = True
        FontSize = 9
      end
      object QRDBText7: TQRDBText
        Left = 362
        Top = 2
        Width = 55
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          957.791666666666700000
          5.291666666666667000
          145.520833333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'LuACCT_CD'
        Transparent = False
        WordWrap = True
        FontSize = 9
      end
      object QRDBText9: TQRDBText
        Left = 316
        Top = 19
        Width = 43
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          836.083333333333400000
          50.270833333333330000
          113.770833333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'TO_ACCT_CD'
        Transparent = False
        WordWrap = True
        FontSize = 9
      end
      object QRDBText10: TQRDBText
        Left = 362
        Top = 19
        Width = 55
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          957.791666666666700000
          50.270833333333330000
          145.520833333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'LuTO_ACCT'
        Transparent = False
        WordWrap = True
        FontSize = 9
      end
      object QRDBText12: TQRDBText
        Left = 640
        Top = 3
        Width = 401
        Height = 28
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          74.083333333333340000
          1693.333333333333000000
          7.937500000000000000
          1060.979166666667000000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'TRANS_RSN'
        Transparent = False
        WordWrap = True
        FontSize = 9
      end
    end
    object PageHeaderBand1: TQRBand
      Left = 38
      Top = 38
      Width = 1047
      Height = 73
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
        193.145833333333300000
        2770.187500000000000000)
      BandType = rbPageHeader
      object QRSysData2: TQRSysData
        Left = -98
        Top = 55
        Width = 113
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          2471.208333333333000000
          145.520833333333300000
          298.979166666666700000)
        Alignment = taRightJustify
        AlignToBand = True
        AutoSize = True
        Color = clWhite
        Data = qrsPageNumber
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        Text = 'PAGE NO :'
        Transparent = False
        FontSize = 10
      end
      object QRLabel8: TQRLabel
        Left = 0
        Top = 55
        Width = 49
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          0.000000000000000000
          145.520833333333300000
          129.645833333333300000)
        Alignment = taLeftJustify
        AlignToBand = True
        AutoSize = True
        AutoStretch = False
        Caption = 'QRLabel8'
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 9
      end
      object QRLabel22: TQRLabel
        Left = 954
        Top = 39
        Width = 79
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          2524.125000000000000000
          103.187500000000000000
          209.020833333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = '('#45800#50948' : '#52380#50896')'
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 9
      end
      object QRSysData3: TQRSysData
        Left = 439
        Top = 3
        Width = 169
        Height = 22
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          58.208333333333340000
          1161.520833333333000000
          7.937500000000000000
          447.145833333333400000)
        Alignment = taCenter
        AlignToBand = True
        AutoSize = True
        Color = clWhite
        Data = qrsReportTitle
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -21
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        FontSize = 16
      end
    end
    object QRGroup1: TQRGroup
      Left = 38
      Top = 134
      Width = 1047
      Height = 7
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
        18.520833333333340000
        2770.187500000000000000)
      Expression = 'CDSet1.COST_UNT'
      FooterBand = QRBand1
      Master = QuickRep1
      ReprintOnNewPage = False
    end
    object QRBand1: TQRBand
      Left = 38
      Top = 176
      Width = 1047
      Height = 18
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
        47.625000000000000000
        2770.187500000000000000)
      BandType = rbGroupFooter
      object QRExpr4: TQRExpr
        Left = 528
        Top = 3
        Width = 91
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          1397.000000000000000000
          7.937500000000000000
          240.770833333333300000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Color = clWhite
        ResetAfterPrint = True
        Transparent = False
        WordWrap = True
        Expression = 'sum(TRANS_MONY)'
        Mask = '#,##0'
        FontSize = 9
      end
      object QRLabel12: TQRLabel
        Left = 224
        Top = 3
        Width = 37
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          592.666666666666700000
          7.937500000000000000
          97.895833333333330000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #49548'  '#44228
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 9
      end
      object QRDBText11: TQRDBText
        Left = 150
        Top = 3
        Width = 61
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          396.875000000000000000
          7.937500000000000000
          161.395833333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'LuCOST_UNT'
        Transparent = False
        WordWrap = True
        FontSize = 9
      end
    end
    object SummaryBand1: TQRBand
      Left = 38
      Top = 194
      Width = 1047
      Height = 18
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
        47.625000000000000000
        2770.187500000000000000)
      BandType = rbSummary
      object QRExpr9: TQRExpr
        Left = 528
        Top = 2
        Width = 91
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          1397.000000000000000000
          5.291666666666667000
          240.770833333333300000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Color = clWhite
        ResetAfterPrint = True
        Transparent = False
        WordWrap = True
        Expression = 'sum(TRANS_MONY)'
        Mask = '#,##0'
        FontSize = 9
      end
      object QRLabel11: TQRLabel
        Left = 224
        Top = 3
        Width = 37
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333340000
          592.666666666666700000
          7.937500000000000000
          97.895833333333330000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #52509'  '#44228
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 9
      end
    end
    object QRBand2: TQRBand
      Left = 38
      Top = 111
      Width = 1047
      Height = 23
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
        60.854166666666680000
        2770.187500000000000000)
      BandType = rbColumnHeader
      object QRLabel3: TQRLabel
        Left = 17
        Top = 4
        Width = 49
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          44.979166666666670000
          10.583333333333330000
          129.645833333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #51204#50857#51068#51088
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 9
      end
      object QRLabel5: TQRLabel
        Left = 111
        Top = 4
        Width = 61
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          293.687500000000000000
          10.583333333333330000
          161.395833333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #48512'  '#49436'  '#47749
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 9
      end
      object QRLabel4: TQRLabel
        Left = 316
        Top = 4
        Width = 67
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          836.083333333333400000
          10.583333333333330000
          177.270833333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #44228' '#51221' '#44284' '#47785
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 9
      end
      object QRLabel7: TQRLabel
        Left = 544
        Top = 4
        Width = 67
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          1439.333333333333000000
          10.583333333333330000
          177.270833333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #51204' '#50857' '#44552' '#50529
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 9
      end
      object QRLabel6: TQRLabel
        Left = 657
        Top = 4
        Width = 67
        Height = 14
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          37.041666666666670000
          1738.312500000000000000
          10.583333333333330000
          177.270833333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #51204' '#50857' '#49324' '#50976
        Color = clWhite
        Transparent = False
        WordWrap = True
        FontSize = 9
      end
    end
  end
  object CDSet1: TADOQuery
    Connection = GC7DMS.ADOConnection1
    Parameters = <>
    Left = 152
    Top = 40
    object CDSet1TRANS_DTE: TStringField
      DisplayLabel = #51204#50857#51068#51088
      FieldName = 'TRANS_DTE'
      EditMask = '####-##-##;0;'
    end
    object CDSet1COST_UNT: TStringField
      DisplayLabel = #48512#49436
      FieldName = 'COST_UNT'
    end
    object CDSet1LuCOST_UNT: TStringField
      DisplayLabel = #48512#49436#47749
      FieldKind = fkLookup
      FieldName = 'LuCOST_UNT'
      LookupDataSet = GC7DMS.CDSetCU
      LookupKeyFields = 'DEPT_CD'
      LookupResultField = 'DEPT_NM'
      KeyFields = 'COST_UNT'
      Size = 30
      Lookup = True
    end
    object CDSet1TO_COST_UNT: TStringField
      DisplayLabel = #49345#45824' '#48512#49436
      FieldName = 'TO_COST_UNT'
    end
    object CDSet1LuTO_COST_UNT: TStringField
      DisplayLabel = #49345#45824#48512#49436#47749
      FieldKind = fkLookup
      FieldName = 'LuTO_COST_UNT'
      LookupDataSet = GC7DMS.CDSetCU
      LookupKeyFields = 'DEPT_CD'
      LookupResultField = 'DEPT_NM'
      KeyFields = 'TO_COST_UNT'
      Size = 30
      Lookup = True
    end
    object CDSet1ACCT_CD: TStringField
      DisplayLabel = #44228#51221#44284#47785
      FieldName = 'ACCT_CD'
    end
    object CDSet1LuACCT_CD: TStringField
      DisplayLabel = #44228#51221#44284#47785#47749
      FieldKind = fkLookup
      FieldName = 'LuACCT_CD'
      LookupDataSet = GC7DMS.CDSET_ACBUD
      LookupKeyFields = 'BUD_ACCT_CD'
      LookupResultField = 'ACCT_NM'
      KeyFields = 'ACCT_CD'
      Size = 30
      Lookup = True
    end
    object CDSet1TO_ACCT_CD: TStringField
      DisplayLabel = #49345#45824' '#44228#51221
      FieldName = 'TO_ACCT_CD'
    end
    object CDSet1LuTO_ACCT: TStringField
      DisplayLabel = #49345#45824#44228#51221#44284#47785#47749
      FieldKind = fkLookup
      FieldName = 'LuTO_ACCT'
      LookupDataSet = GC7DMS.CDSET_ACBUD
      LookupKeyFields = 'BUD_ACCT_CD'
      LookupResultField = 'ACCT_NM'
      KeyFields = 'TO_ACCT_CD'
      Size = 30
      Lookup = True
    end
    object CDSet1TRANS_MONY: TFloatField
      DisplayLabel = #51204#50857#44552#50529
      FieldName = 'TRANS_MONY'
      currency = True
    end
    object CDSet1TRANS_RSN: TStringField
      DisplayLabel = #51204#50857#49324#50976
      FieldName = 'TRANS_RSN'
      Size = 100
    end
    object CDSet1LuBUD_CD: TStringField
      DisplayLabel = #54200#49457#44396#48516
      FieldKind = fkLookup
      FieldName = 'LuBUD_CD'
      LookupDataSet = GC7DMS.CDSet03
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'BUD_CD'
      Size = 30
      Lookup = True
    end
    object CDSet1LuTO_BUD_CD: TStringField
      DisplayLabel = #49345#45824#54200#49457#44396#48516
      FieldKind = fkLookup
      FieldName = 'LuTO_BUD_CD'
      LookupDataSet = GC7DMS.CDSet03
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'TO_BUD_CD'
      Size = 30
      Lookup = True
    end
    object CDSet1LuBUD_KBN: TStringField
      FieldKind = fkLookup
      FieldName = 'LuBUD_KBN'
      LookupDataSet = GC7DMS.CDSET_ACBUD
      LookupKeyFields = 'ACCT_CD'
      LookupResultField = 'BUD_CD'
      KeyFields = 'ACCT_CD'
      Visible = False
      Size = 10
      Lookup = True
    end
    object CDSet1LuOld_BUD_KBN: TStringField
      FieldKind = fkLookup
      FieldName = 'LuOld_BUD_KBN'
      LookupDataSet = GC7DMS.CDSET_ACBUD
      LookupKeyFields = 'ACCT_CD'
      LookupResultField = 'BUD_CD'
      KeyFields = 'OLD_ACCT_CD'
      Visible = False
      Size = 10
      Lookup = True
    end
    object CDSet1LuTO_BUD_KBN: TStringField
      FieldKind = fkLookup
      FieldName = 'LuTO_BUD_KBN'
      LookupDataSet = GC7DMS.CDSET_ACBUD
      LookupKeyFields = 'ACCT_CD'
      LookupResultField = 'BUD_CD'
      KeyFields = 'ACCT_CD'
      Visible = False
      Size = 10
      Lookup = True
    end
    object CDSet1CaQUARTER: TStringField
      Alignment = taCenter
      DisplayLabel = #48516#44592
      FieldKind = fkCalculated
      FieldName = 'CaQUARTER'
      Visible = False
      Size = 10
      Calculated = True
    end
    object CDSet1FIS_YR: TStringField
      DisplayLabel = #54924#44228#45380#46020
      FieldName = 'FIS_YR'
    end
    object CDSet1FIS_MONTH: TStringField
      DisplayLabel = #54924#44228#50900
      FieldName = 'FIS_MONTH'
    end
    object CDSet1BUD_CD: TStringField
      DisplayLabel = #54200#49457#44396#48516
      FieldName = 'BUD_CD'
    end
    object CDSet1BUD_SEQNO: TStringField
      DisplayLabel = #50696#49328#54637#47785#48264#54840
      FieldName = 'BUD_SEQNO'
    end
    object CDSet1TRANS_SEQNO: TStringField
      DisplayLabel = #51204#50857#48264#54840
      FieldName = 'TRANS_SEQNO'
    end
    object CDSet1TO_BUD_CD: TStringField
      DisplayLabel = #49345#45824' '#54200#49457#44396#48516
      FieldName = 'TO_BUD_CD'
    end
    object CDSet1TO_BUD_SEQNO: TStringField
      DisplayLabel = #49345#45824' '#50696#49328#54637#47785#48264#54840
      FieldName = 'TO_BUD_SEQNO'
    end
    object CDSet1OLD_COST_UNT: TStringField
      FieldName = 'OLD_COST_UNT'
      Visible = False
    end
    object CDSet1OLD_BUD_CD: TStringField
      FieldName = 'OLD_BUD_CD'
      Visible = False
    end
    object CDSet1OLD_ACCT_CD: TStringField
      FieldName = 'OLD_ACCT_CD'
      Visible = False
    end
    object CDSet1OLD_BUD_SEQNO: TStringField
      FieldName = 'OLD_BUD_SEQNO'
      Visible = False
    end
    object CDSet1OLD_TRANS_MONY: TFloatField
      FieldName = 'OLD_TRANS_MONY'
      Visible = False
    end
    object CDSet1HOSPI: TStringField
      FieldName = 'HOSPI'
      Visible = False
    end
    object CDSet1LUHOSPI: TStringField
      FieldKind = fkLookup
      FieldName = 'LUHOSPI'
      LookupDataSet = GC7DMS.CDSet07
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'HOSPI'
      Visible = False
      Lookup = True
    end
  end
end
