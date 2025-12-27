object GC8300S2N: TGC8300S2N
  Left = 233
  Top = 167
  Width = 817
  Height = 756
  Caption = 'GC8300S2N'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Scaled = False
  OnClose = FormClose
  OnDestroy = FormDestroy
  PixelsPerInch = 96
  TextHeight = 13
  object QuickRep1: TQuickRep
    Left = 1
    Top = 3
    Width = 794
    Height = 1123
    Frame.Color = clBlack
    Frame.DrawTop = False
    Frame.DrawBottom = False
    Frame.DrawLeft = False
    Frame.DrawRight = False
    DataSet = qry_BNK_ID
    Font.Charset = DEFAULT_CHARSET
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
    Page.Orientation = poPortrait
    Page.PaperSize = A4
    Page.Values = (
      100.000000000000000000
      2970.000000000000000000
      100.000000000000000000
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
    ReportTitle = #51077#44552#44228#51340#45236#50669
    SnapToGrid = True
    Units = MM
    Zoom = 100
    PrevFormStyle = fsStayOnTop
    PreviewInitialState = wsNormal
    object ColumnHeaderBand1: TQRBand
      Left = 38
      Top = 118
      Width = 718
      Height = 30
      Frame.Color = clBlack
      Frame.DrawTop = True
      Frame.DrawBottom = True
      Frame.DrawLeft = False
      Frame.DrawRight = False
      AlignToBottom = False
      Color = 15263976
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        79.375000000000000000
        1899.708333333333000000)
      BandType = rbColumnHeader
      object QRLabel3: TQRLabel
        Left = 489
        Top = 9
        Width = 49
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          1293.812500000000000000
          23.812500000000000000
          129.645833333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #44228#51340#48264#54840
        Color = clWhite
        Transparent = True
        WordWrap = True
        FontSize = 9
      end
      object QRLabel5: TQRLabel
        Left = 594
        Top = 9
        Width = 25
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          1571.625000000000000000
          23.812500000000000000
          66.145833333333330000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #44552#50529
        Color = clWhite
        Transparent = True
        WordWrap = True
        FontSize = 9
      end
      object QRLabel6: TQRLabel
        Left = 85
        Top = 9
        Width = 85
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          224.895833333333300000
          23.812500000000000000
          224.895833333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #51648#52636#44208#51032#49436#48264#54840
        Color = clWhite
        Transparent = True
        WordWrap = True
        FontSize = 9
      end
      object QRLabel8: TQRLabel
        Left = 270
        Top = 9
        Width = 37
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          714.375000000000000000
          23.812500000000000000
          97.895833333333330000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #44228#51221#47749
        Color = clWhite
        Transparent = True
        WordWrap = True
        FontSize = 9
      end
      object QRLabel9: TQRLabel
        Left = 186
        Top = 9
        Width = 49
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          492.125000000000000000
          23.812500000000000000
          129.645833333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #44228#51221#53076#46300
        Color = clWhite
        Transparent = True
        WordWrap = True
        FontSize = 9
      end
      object QRLabel10: TQRLabel
        Left = 668
        Top = 9
        Width = 37
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          1767.416666666667000000
          23.812500000000000000
          97.895833333333330000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #50696#44552#51452
        Color = clWhite
        Transparent = True
        WordWrap = True
        FontSize = 9
      end
      object QRLabel4: TQRLabel
        Left = 406
        Top = 9
        Width = 25
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          1074.208333333333000000
          23.812500000000000000
          66.145833333333330000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #51008#54665
        Color = clWhite
        Transparent = True
        WordWrap = True
        FontSize = 9
      end
      object QRLabel1: TQRLabel
        Left = 29
        Top = 9
        Width = 25
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          76.729166666666670000
          23.812500000000000000
          66.145833333333330000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #50672#48264
        Color = clWhite
        Transparent = True
        WordWrap = True
        FontSize = 9
      end
    end
    object DetailBand1: TQRBand
      Left = 38
      Top = 148
      Width = 718
      Height = 30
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
        79.375000000000000000
        1899.708333333333000000)
      BandType = rbDetail
      object QRDBText3: TQRDBText
        Left = 476
        Top = 8
        Width = 55
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          1259.416666666667000000
          21.166666666666670000
          145.520833333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Color = clWhite
        DataSet = qry_BNK_ID
        DataField = 'CREDIT_NO'
        Transparent = True
        WordWrap = True
        FontSize = 9
      end
      object QRDBText5: TQRDBText
        Left = 582
        Top = 8
        Width = 37
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          1539.875000000000000000
          21.166666666666670000
          97.895833333333330000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Color = clWhite
        DataSet = qry_BNK_ID
        DataField = 'AMOUNT'
        Mask = '#,##0'
        Transparent = True
        WordWrap = True
        FontSize = 9
      end
      object QRDBText6: TQRDBText
        Left = 81
        Top = 8
        Width = 37
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          214.312500000000000000
          21.166666666666670000
          97.895833333333330000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Color = clWhite
        DataSet = qry_BNK_ID
        DataField = 'REQ_NO'
        Transparent = True
        WordWrap = True
        FontSize = 9
      end
      object QRDBText8: TQRDBText
        Left = 256
        Top = 8
        Width = 43
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          677.333333333333300000
          21.166666666666670000
          113.770833333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Color = clWhite
        DataSet = qry_BNK_ID
        DataField = 'ACCT_NM'
        Transparent = True
        WordWrap = True
        FontSize = 9
      end
      object QRDBText4: TQRDBText
        Left = 189
        Top = 8
        Width = 43
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          500.062500000000000000
          21.166666666666670000
          113.770833333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Color = clWhite
        DataSet = qry_BNK_ID
        DataField = 'ACCT_CD'
        Transparent = True
        WordWrap = True
        FontSize = 9
      end
      object QRDBText9: TQRDBText
        Left = 660
        Top = 8
        Width = 49
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          1746.250000000000000000
          21.166666666666670000
          129.645833333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Color = clWhite
        DataSet = qry_BNK_ID
        DataField = 'SVG_OWNR'
        Transparent = True
        WordWrap = True
        FontSize = 9
      end
      object QRDBText10: TQRDBText
        Left = 413
        Top = 8
        Width = 37
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          1092.729166666667000000
          21.166666666666670000
          97.895833333333330000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Color = clWhite
        DataSet = qry_BNK_ID
        DataField = 'BNK_NM'
        Transparent = True
        WordWrap = True
        FontSize = 9
      end
      object QRSysData5: TQRSysData
        Left = -1
        Top = 8
        Width = 67
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          -2.645833333333333000
          21.166666666666670000
          177.270833333333300000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = True
        Color = clWhite
        Data = qrsDetailNo
        Transparent = False
        FontSize = 9
      end
    end
    object PageFooterBand1: TQRBand
      Left = 38
      Top = 208
      Width = 718
      Height = 40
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
        105.833333333333300000
        1899.708333333333000000)
      BandType = rbPageFooter
      object QRSysData3: TQRSysData
        Left = 585
        Top = 11
        Width = 133
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          1547.812500000000000000
          29.104166666666670000
          351.895833333333300000)
        Alignment = taRightJustify
        AlignToBand = True
        AutoSize = True
        Color = clWhite
        Data = qrsDateTime
        Text = #52636#47141#51068#49884' : '
        Transparent = True
        FontSize = 9
      end
      object QRSysData4: TQRSysData
        Left = 343
        Top = 12
        Width = 43
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          907.520833333333300000
          31.750000000000000000
          113.770833333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        Color = clWhite
        Data = qrsPageNumber
        Transparent = True
        FontSize = 9
      end
    end
    object PageHeaderBand1: TQRBand
      Left = 38
      Top = 38
      Width = 718
      Height = 40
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
        105.833333333333300000
        1899.708333333333000000)
      BandType = rbPageHeader
    end
    object SummaryBand1: TQRBand
      Left = 38
      Top = 178
      Width = 718
      Height = 30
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
        79.375000000000000000
        1899.708333333333000000)
      BandType = rbSummary
      object QRSysData2: TQRSysData
        Left = 8
        Top = 8
        Width = 151
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          21.166666666666670000
          21.166666666666670000
          399.520833333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        Color = clWhite
        Data = qrsDetailCount
        Text = #51204#52404#44148#49688' : '
        Transparent = True
        FontSize = 9
      end
      object QRExpr1: TQRExpr
        Left = 553
        Top = 9
        Width = 67
        Height = 13
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          34.395833333333330000
          1463.145833333333000000
          23.812500000000000000
          177.270833333333300000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Color = clWhite
        ResetAfterPrint = False
        Transparent = False
        WordWrap = True
        Expression = 'sum(AMOUNT)'
        Mask = '#,##0'
        FontSize = 9
      end
    end
    object TitleBand1: TQRBand
      Left = 38
      Top = 78
      Width = 718
      Height = 40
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
        105.833333333333300000
        1899.708333333333000000)
      BandType = rbTitle
      object QRSysData1: TQRSysData
        Left = 281
        Top = 8
        Width = 155
        Height = 20
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = True
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          52.916666666666670000
          743.479166666666700000
          21.166666666666670000
          410.104166666666700000)
        Alignment = taCenter
        AlignToBand = True
        AutoSize = True
        Color = clWhite
        Data = qrsReportTitle
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -19
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = True
        FontSize = 14
      end
    end
  end
  object qry_BNK_ID: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    CursorType = ctDynamic
    Filter = '(FLAG <> '#39'D'#39')'
    Filtered = True
    LockType = ltBatchOptimistic
    Parameters = <
      item
        Name = 'HOSPI'
        DataType = ftString
        Size = 1
        Value = ' '
      end
      item
        Name = 'REG_NO'
        DataType = ftString
        Size = 1
        Value = ' '
      end>
    SQL.Strings = (
      'SELECT'
      '    HOSPI,'
      '    REG_NO,'
      '    REQ_NO,'
      '    KIND,'
      '    SEQ,'
      '    SLIP_NO,'
      '    MAIN_NO,'
      '    MAIN_NM,'
      '    CREDIT_NO,'
      '    PUB_DTE,'
      '    REMARK,'
      '    AMOUNT,'
      '    TAX ,'
      '    ISNULL(AMOUNT,0) + ISNULL(TAX,0) SUMMONEY,'
      '    IN_YN,'
      '    '#39' '#39' FLAG,'
      '    ACCT_CD,'
      '    ACCT_NM,'
      '    ELECTTAX_DIV,'
      '    BNK_CD,'
      '    BNK_NM,'
      '   SVG_OWNR'
      'FROM GCATCHDC'
      'WHERE  HOSPI LIKE ISNULL(RTRIM(:HOSPI) + '#39'%'#39','#39'%'#39')'
      'AND REG_NO  = :REG_NO'
      'AND KIND in ('#39'4'#39', '#39'5'#39','#39'6'#39')'
      '')
    Left = 15
    Top = 182
    object StringField7: TStringField
      DisplayLabel = #49324#50629#51088#46321#47197#48264#54840'/'#49324#50896#48264#54840
      FieldName = 'MAIN_NO'
      Size = 13
    end
    object StringField12: TStringField
      DisplayLabel = #44144#47000#52376'/'#49324#50896#47749
      FieldName = 'MAIN_NM'
      Size = 40
    end
    object qry_BNK_IDBNK_NM: TStringField
      DisplayLabel = #51008#54665#47749
      FieldName = 'BNK_NM'
      Size = 50
    end
    object StringField30: TStringField
      DisplayLabel = #44228#51340#48264#54840
      FieldName = 'CREDIT_NO'
    end
    object BCDField1: TBCDField
      DisplayLabel = #44552#50529
      FieldName = 'AMOUNT'
      DisplayFormat = '#,##0'
      Precision = 15
      Size = 2
    end
    object qry_BNK_IDSVG_OWNR: TStringField
      DisplayLabel = #50696#44552#51452
      FieldName = 'SVG_OWNR'
      Size = 30
    end
    object StringField37: TStringField
      DisplayLabel = #44228#51221#53076#46300
      FieldName = 'ACCT_CD'
      Size = 9
    end
    object StringField38: TStringField
      DisplayLabel = #44228#51221#44284#47785
      FieldName = 'ACCT_NM'
      Size = 100
    end
    object StringField33: TStringField
      DisplayLabel = #54408#47749
      FieldName = 'REMARK'
      Size = 500
    end
    object StringField3: TStringField
      DisplayLabel = #44208#51032#50836#52397#49436
      FieldName = 'REQ_NO'
    end
    object StringField5: TStringField
      DisplayLabel = #44208#51032#49436
      FieldName = 'SLIP_NO'
    end
    object StringField4: TStringField
      DisplayLabel = #51333#47448
      FieldName = 'KIND'
      Visible = False
      Size = 1
    end
    object IntegerField1: TIntegerField
      DisplayLabel = #49692#48264
      FieldName = 'SEQ'
      Visible = False
    end
    object StringField31: TStringField
      DisplayLabel = #49324#50857#51068
      FieldName = 'PUB_DTE'
      Visible = False
      EditMask = '####-##-##;0;'
      Size = 8
    end
    object StringField32: TStringField
      DisplayLabel = #44396#48516
      FieldName = 'FLAG'
      Visible = False
      Size = 1
    end
    object BCDField6: TBCDField
      DisplayLabel = #49464#50529
      FieldName = 'TAX'
      Visible = False
      Precision = 13
      Size = 2
    end
    object BCDField7: TBCDField
      DisplayLabel = #54633#44228
      FieldName = 'SUMMONEY'
      Visible = False
      Precision = 16
      Size = 2
    end
    object StringField34: TStringField
      DisplayLabel = #49324#50629#51109#44396#48516
      FieldName = 'HOSPI'
      Visible = False
      Size = 1
    end
    object StringField35: TStringField
      DisplayLabel = #44208#51032#50836#52397#49436#46321#47197#48264#54840
      FieldName = 'REG_NO'
      Visible = False
    end
    object StringField36: TStringField
      DisplayLabel = #47588#52636#51077
      FieldName = 'IN_YN'
      Visible = False
      Size = 1
    end
    object qry_BNK_IDBNK_CD: TStringField
      DisplayLabel = #51008#54665#53076#46300
      FieldName = 'BNK_CD'
      Visible = False
      Size = 4
    end
  end
end
