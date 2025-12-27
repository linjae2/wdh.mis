object GA8490R: TGA8490R
  Left = 369
  Top = 153
  Width = 828
  Height = 714
  Caption = 'GA8490R '#50689#47928#51116#51649#51613#47749#49436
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
    Left = 8
    Top = 8
    Width = 794
    Height = 1123
    Frame.Color = clBlack
    Frame.DrawTop = False
    Frame.DrawBottom = False
    Frame.DrawLeft = False
    Frame.DrawRight = False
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
      100.000000000000000000
      2970.000000000000000000
      100.000000000000000000
      2100.000000000000000000
      100.000000000000000000
      100.000000000000000000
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
    PrintIfEmpty = True
    SnapToGrid = True
    Units = Native
    Zoom = 100
    PrevFormStyle = fsNormal
    PreviewInitialState = wsNormal
    object Band1: TQRBand
      Left = 38
      Top = 38
      Width = 718
      Height = 1039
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
        2749.020833333333000000
        1899.708333333333000000)
      BandType = rbDetail
      object QRLabel7: TQRLabel
        Left = 88
        Top = 220
        Width = 28
        Height = 20
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          52.916666666666670000
          232.833333333333300000
          582.083333333333300000
          74.083333333333330000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = 'No.'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -17
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 13
      end
      object Subject: TQRLabel
        Left = 88
        Top = 299
        Width = 146
        Height = 20
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          52.916666666666670000
          232.833333333333300000
          791.104166666666700000
          386.291666666666700000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = 'Subject                :'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -17
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 13
      end
      object QRLabel9: TQRLabel
        Left = 88
        Top = 366
        Width = 144
        Height = 20
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          52.916666666666670000
          232.833333333333300000
          968.375000000000000000
          381.000000000000000000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = 'Full Name            :'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -17
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 13
      end
      object QRLabel10: TQRLabel
        Left = 88
        Top = 433
        Width = 142
        Height = 20
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          52.916666666666670000
          232.833333333333300000
          1145.645833333333000000
          375.708333333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = 'Date of Birth       :'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -17
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 13
      end
      object QRLabel11: TQRLabel
        Left = 317
        Top = 881
        Width = 229
        Height = 20
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          52.916666666666670000
          838.729166666666700000
          2330.979166666667000000
          605.895833333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = 'Kum Kee Yeon, D.D.S., Ph.D.'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -17
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 13
      end
      object QRLabel8: TQRLabel
        Left = 22
        Top = 109
        Width = 304
        Height = 15
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          39.687500000000000000
          58.208333333333330000
          288.395833333333300000
          804.333333333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = '207, Majang-ro, sungdong-gu, Seoul, Republic of Korea, 04706'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object QRLabel13: TQRLabel
        Left = 22
        Top = 123
        Width = 207
        Height = 15
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          39.687500000000000000
          58.208333333333330000
          325.437500000000000000
          547.687500000000000000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = 'Tel (822) 2282-0001, Fax (822) 2282-0002'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object QRLabel14: TQRLabel
        Left = 466
        Top = 109
        Width = 233
        Height = 20
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          52.916666666666670000
          1232.958333333333000000
          288.395833333333300000
          616.479166666666700000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = '133-030, '#49436#50872#29305#21029#24066' '#22478#26481#21312' '#24344#30410#27934' 102 '#30058#22320
        Color = clWhite
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object QRLabel15: TQRLabel
        Left = 466
        Top = 123
        Width = 172
        Height = 20
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          52.916666666666670000
          1232.958333333333000000
          325.437500000000000000
          455.083333333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = '(02)2282-0001, Fax:(02)2282-0002'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object QRLabel3: TQRLabel
        Left = 166
        Top = 35
        Width = 346
        Height = 20
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          52.916666666666670000
          439.208333333333300000
          92.604166666666670000
          915.458333333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = 'SEOUL DENTAL HOSPITAL FOR THE DISABLED'
        Color = clWhite
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Height = -15
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 11
      end
      object QRLabel4: TQRLabel
        Left = 8
        Top = 0
        Width = 187
        Height = 18
        Enabled = False
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          47.625000000000000000
          21.166666666666670000
          0.000000000000000000
          494.770833333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #49436' '#50872' '#49884' '#51109' '#50528' '#51064' '#40786' '#31185' '#30149' '#38498
        Color = clWhite
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -15
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 11
      end
      object QRShape1: TQRShape
        Left = 0
        Top = 144
        Width = 715
        Height = 1
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          2.645833333333333000
          0.000000000000000000
          381.000000000000000000
          1891.770833333333000000)
        Shape = qrsHorLine
        VertAdjust = 0
      end
      object QRLabelNM: TQRLabel
        Left = 277
        Top = 366
        Width = 109
        Height = 20
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          52.916666666666670000
          732.895833333333300000
          968.375000000000000000
          288.395833333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = 'SUN-MI JEON'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -17
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 13
      end
      object QRLabelBirth: TQRLabel
        Left = 277
        Top = 433
        Width = 104
        Height = 20
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          52.916666666666670000
          732.895833333333300000
          1145.645833333333000000
          275.166666666666700000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = 'Mar. 17, 1983'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -17
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 13
      end
      object QRLabelDate: TQRLabel
        Left = 277
        Top = 220
        Width = 103
        Height = 20
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          52.916666666666670000
          732.895833333333300000
          582.083333333333300000
          272.520833333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = 'Apr. 29, 2010'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -17
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 13
      end
      object QRLabel1: TQRLabel
        Left = 96
        Top = 579
        Width = 536
        Height = 20
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          52.916666666666670000
          254.000000000000000000
          1531.937500000000000000
          1418.166666666667000000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = 
          'This is to certify that the above mentioned person has been work' +
          'ing'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -17
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 13
      end
      object QRLabelEJoptype: TQRLabel
        Left = 100
        Top = 616
        Width = 201
        Height = 20
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          52.916666666666670000
          264.583333333333400000
          1629.833333333333000000
          531.812500000000000000)
        Alignment = taCenter
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Caption = 'a Medical Technologist'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -17
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 13
      end
      object QRLabel5: TQRLabel
        Left = 305
        Top = 616
        Width = 327
        Height = 20
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          52.916666666666670000
          806.979166666666700000
          1629.833333333333000000
          865.187500000000000000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = 'at Seoul Dental Hospital For The Disabled'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -17
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 13
      end
      object QRLabel6: TQRLabel
        Left = 72
        Top = 651
        Width = 42
        Height = 20
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          52.916666666666670000
          190.500000000000000000
          1722.437500000000000000
          111.125000000000000000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = 'since'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -17
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 13
      end
      object QRLabel2: TQRLabel
        Left = 72
        Top = 616
        Width = 24
        Height = 20
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          52.916666666666670000
          190.500000000000000000
          1629.833333333333000000
          63.500000000000000000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = 'as '
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -17
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 13
      end
      object QRLabelIndate: TQRLabel
        Left = 129
        Top = 651
        Width = 101
        Height = 20
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          52.916666666666670000
          341.312500000000000000
          1722.437500000000000000
          267.229166666666700000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = 'Sep. 1, 2008.'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -17
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 13
      end
      object QRLabel16: TQRLabel
        Left = 317
        Top = 916
        Width = 76
        Height = 20
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          52.916666666666670000
          838.729166666666700000
          2423.583333333333000000
          201.083333333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = 'President'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -17
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 13
      end
      object QRLabel17: TQRLabel
        Left = 317
        Top = 946
        Width = 307
        Height = 20
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          52.916666666666670000
          838.729166666666700000
          2502.958333333333000000
          812.270833333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = 'Seoul Dental Hospital For The Disabled'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -17
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 13
      end
      object QRShape2: TQRShape
        Left = 316
        Top = 855
        Width = 293
        Height = 1
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          2.645833333333333000
          836.083333333333400000
          2262.187500000000000000
          775.229166666666700000)
        Shape = qrsHorLine
        VertAdjust = 0
      end
      object QRImage2: TQRImage
        Left = 92
        Top = 18
        Width = 70
        Height = 72
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          190.500000000000000000
          243.416666666666700000
          47.625000000000000000
          185.208333333333300000)
        AutoSize = True
        Picture.Data = {
          07544269746D6170D63B0000424DD63B00000000000036000000280000004600
          0000480000000100180000000000A03B00001017000010170000000000000000
          0000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0000FFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFEFEFEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFF0000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEFE
          FEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFFFFFFFFFFFFFFFFFFFEFEFEFFFFFFFE
          FEFEFEFEFEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF2020FFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEFE
          FEFBFBFBFBFBFBFCFCFCFCFCFCFDFDFDFEFEFEFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF2020FFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFEFEFEFEFEFEFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFF7F7F7E6E6E6D4D4D4C4C4C4B8B8B8B0B0B0A8A8A8A7A7A7A7A7A7A7A7
          A7AAAAAAB1B1B1BBBBBBC7C7C7D9D9D9EBEBEBFBFBFBFFFFFFFFFFFFFFFFFFFF
          FFFFFEFEFEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFF2020FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFEFEFEFEFEFEFFFFFFFFFFFFF0F0F0D3D3D3B7B7B7A2A2A2969696939393
          9191919292929595959696969393939595959797979090909393939292929393
          93949494999999A6A6A6BEBEBEDBDBDBF6F6F6FFFFFFFFFFFFFFFFFFFEFEFEFE
          FEFEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF2020FFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFBFBDDDDDDB6
          B6B69C9C9C9393939292929696969898989A9A9AA9A9A9A5A5A5969696979797
          C4C4C4A8A8A8969696BABABAA0A0A0A2A2A2A0A0A09898989595959595959393
          93949494A1A1A1C0C0C0E7E7E7FEFEFEFFFFFFFEFEFEFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFF2020FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEFEFEFEFE
          FEFEFEFEFFFFFFFCFCFCD9D9D9ABABAB949494939393979797989898A2A2A29C
          9C9C9C9C9CDFDFDFE0E0E0EDEDEDB4B4B4949494B8B8B8A4A4A49C9C9CE6E6E6
          9B9B9BD3D3D3C2C2C2959595C6C6C6A3A3A39797979595959292929393939999
          99B7B7B7E5E5E5FFFFFFFFFFFFFFFFFFFEFEFEFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          2020FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFEFEFEFEFEFEFFFFFFFFFFFFE3E3E3ACACAC9494
          949595959595959C9C9C999999969696CECECEADADAD959595E5E5E5ABABABB6
          B6B6E2E2E2969696959595959595A5A5A5F2F2F2D4D4D4EDEDEDB2B2B2969696
          B8B8B89C9C9CA1A1A1DCDCDCBFBFBF9A9A9A979797939393979797BABABAEEEE
          EEFFFFFFFEFEFEFEFEFEFEFEFEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF2020FFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FEFEFEFFFFFFF6F6F6BFBFBF979797949494999999989898C6C6C6E3E3E3D9D9
          D99D9D9D9A9A9A999999939393D1D1D1C5C5C5B5B5B5E7E7E796969698989896
          9696B0B0B0E9E9E9B7B7B7F0F0F0A8A8A8969696959595939393C4C4C4E1E1E1
          D9D9D9D0D0D09494949898989898989494949C9C9CD0D0D0FDFDFDFFFFFFFEFE
          FEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFF2020FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFEFEFEFEFEFEFEFEFEFFFFFFE5E5E5A6A6A6939393
          999999999999969696A9A9A9E3E3E3BBBBBBF0F0F0A1A1A19696969999999494
          94B8B8B8F0F0F0E0E0E0B4B4B4969696989898979797A8A8A8BBBBBB989898D3
          D3D3A1A1A1979797989898999999E5E5E5A6A6A6ACACACE4E4E4959595999999
          999999999999979797939393B4B4B4F2F2F2FFFFFFFEFEFEFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF2020FFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFE
          FEFEFEFEFEFFFFFFD5D5D59999999494949999999999999999999898989A9A9A
          BABABAE8E8E8C8C8C8C2C2C29696969999999898989B9B9BA3A3A39999999595
          95989898979797989898959595939393989898989898999999999999959595AA
          AAAAF4F4F4BEBEBEE3E3E3C8C8C8939393999999999999999999999999999999
          929292A3A3A3E6E6E6FFFFFFFFFFFFFEFEFEFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF2020FFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEFEFEC8C8C894949496
          96969999999999999999999999999A9A9A939393BABABAEAEAEAE2E2E2C3C3C3
          9494949999999897979394949191919595959898989A9A9AA0A0A0A2A2A29F9F
          9F9A9A9A9898989494949393939595959898989A9A9AADADADD3D3D3CBCBCB9A
          9A9A9898989999999999999999999999999A9A9A9999999595959B9B9BDCDCDC
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFF2020FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEFE
          FEFEFEFEFFFFFFFFFFFFC2C2C293939398989899999999999999999999999999
          9999999999989898999999B4B4B4AEAEAE959595949494949494A0A0A0B5B4B4
          CACBCBDCDCDDE8E9EAF1F1F2F5F6F6F7F6F6F5F5F4EFF0EFE5E6E6D8D8D8C6C5
          C6AFAFAF9C9C9C93939391919194949494949498989899999999999999999999
          9999999999999999999999999999969696989898D9D9D9FFFFFFFEFEFEFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF2020FFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDFDFDFDFDFDFFFFFFC6C6C69292
          9299999999999999999999999999999999999999999999999999999999999994
          94949090909A9A9AB6B6B6DBDBDBF4F4F4FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFBFFFFFEFFFEFFFFFFFFFFFFFFFFFFFFFFFFFEFEFEF1F1F1D2D2D2ADAD
          AD96969694949498989899999999999999999999999999999999999999999999
          9999999999969696989898DCDCDCFFFFFFFEFEFEFEFEFEFEFEFEFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFF2020FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFEFEFEFFFFFFD0D0D09494949898989999999999999999999999
          999999999999999999999A9A9A999999949494989898BDBDBDEBEBEBFFFFFFFF
          FFFFFFFFFFFDFFFDFEFEFDFFFEFFFFFFFFF8F7F5F9F6ECFFFEFBFEFFFFFDFFFC
          FEFFFDFFFFFCFFFFFDFFFFFFFFFFFFFFFFFFFDFDFDE1E1E1B0B0B09595959696
          969999999999999999999999999999999999999999999999999999999696969A
          9A9AE6E6E6FFFFFFFEFEFEFEFEFEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          2020FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEFEFEFEFEFEFFFFFFDFDFDF
          9797979797979898989999999999999999999999999999999999999999999898
          98939393B0B0B0E8E8E8FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFEFAFEFFFFFC
          F9EEC6A578A56C2CA76A26B2854EDFD2BCFFFFFFFDFEFEFDFEFEFCFEFFFFFEFE
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDADADAA3A3A39393939999999A9A9A9999
          99999999999999999999999999979797969696959595A2A2A2F1F1F1FFFFFFFE
          FEFEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF2020FFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFEFEFEFDFDFDFFFFFFF1F1F1A1A1A1959595999999A1A1A19C9C9C
          989898999999999999999999999999969696989898CCCCCCFDFDFDFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFDFDFEFBFEFFFEBA9461964B009D5704A758039D
          50009F5F16EEE2CFFFFFFFFDFEFCFDFEFEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFF5F5F5BCBCBC9494949999999999999999999999999999999898
          98A5A5A5A5A5A5999999949494B3B3B3FDFDFDFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFF2020FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEFEFEFEFEFEFF
          FFFFB8B8B8939393989898A0A0A0F5F5F5BEBEBE949494999999999999999999
          9595959F9F9FE0E0E0FFFFFFFFFFFFFEFEFEFEFEFEFEFEFEFFFFFFFFFFFFFFFF
          FDFFFFFFDECBB39E5300A95B03A65B0AA55B0AA75B0AA15000C9A272FFFFFFFE
          FEFDFFFFFDFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDFDFDFCFCFCFFFFFFFFFFFF
          CFCFCF979797979797999999999999999999949494DBDBDBE4E4E49595959797
          978F8F8FCFCFCFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF2020FFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFEFEFEFFFFFFD8D8D89494949898989898989B
          9B9BBDBDBDA7A7A79797979999999A9A9A959595A3A3A3EAEAEAFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEFFFFFFBA905BA05100A45C
          09AA5B08A75B09A6590C9E5202B88952FFFFFFFBFFFFFDFEFEFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEFEFEFFFFFFD9D9D9989898979797
          999999989898979797A7A7A7A9A9A9949494B3B3B3BABABA979797EEEEEEFFFF
          FFFEFEFEFEFEFEFFFFFFFFFFFFFFFFFF2020FFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFF7F7F7A5A5A594949498989898989898989893939397979799999999
          9999969696A0A0A0EBEBEBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFF9F7EFA66F31A35503A45C09A85B08A25B0BA55A0BA153
          00B7874FFFFFFEFCFFFFFDFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFDFDFDFEFEFEFFFFFFD8D8D8979797999999999999999999979797
          959595919191B9B9B9F4F4F49B9B9BB6B6B6FFFFFFFEFEFEFEFEFEFFFFFFFFFF
          FFFFFFFF2020FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFCACACA909090A7A7
          A7E5E5E5D6D6D69E9E9E9A9A9A9898989999999797979A9A9AE3E3E3FFFFFFFE
          FEFEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEDE6D4
          9B5C17A85906A55C07A45A0BA65C08A95B08A15300B68851FFFFFFFFFFFEFFFE
          FEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEFEFEFDFDFDFE
          FEFEFFFFFFCFCFCF949494989898999999989898A2A2A2D2D2D2EBEBEBE2E2E2
          CECECE909090E1E1E1FFFFFFFEFEFEFFFFFFFFFFFFFFFFFF2020FFFFFFFFFFFF
          FEFEFEFEFEFEFFFFFFF4F4F4A1A1A1909090D4D4D4CECECEE0E0E0CDCDCDC4C4
          C4959595989898949494D2D2D2FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFE3CDB09E5507A95A07A95C06A05B0B
          A65C07A75B089E5201B88C58FFFFFFFEFDFEFFFEFEFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBCBCBC93
          93939A9A9A959595C3C3C3DCDCDCA0A0A0939393AAAAAA969696B2B2B2FFFFFF
          FEFEFEFFFFFFFFFFFFFFFFFF2020FFFFFFFFFFFFFEFEFEFDFDFDFFFFFFCFCFCF
          949494939393C7C7C7D1D1D1DBDBDBCACACACECECE949494949494B7B7B7FFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFCDB2909E5000A85B07A85B08A15B0AA65B08A45B0B9D5100C0925D
          FFFFFFFCFDFFFEFEFEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFEFEFEFFFFFFF4F4F4A4A4A496969699999999999993
          9393999999B8B8B8DFDFDFBDBDBD929292E5E5E5FFFFFFFFFFFFFFFFFFFFFFFF
          2020FFFFFFFFFFFFFEFEFEFFFFFFFCFCFCA9A9A9949494A0A0A09999999F9F9F
          E3E3E3E2E2E2A3A3A39595959D9D9DEFEFEFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFCAAF8B9F5100A8
          5B08A45A0CA55C08A75A09A45B0AA45500AC7B3EFCFEF8FEFEFDFEFEFEFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEFE
          FEFDFDFDFFFFFFDADADA959595989898959595ABABABF6F6F6FAFAFAC9C9C9A1
          A1A1919191BEBEBEFFFFFFFFFFFFFFFFFFFFFFFF2020FFFFFFFFFFFFFEFEFEFF
          FFFFE2E2E2959595999999E3E3E3E8E8E8CACACAB0B0B09D9D9D969696939393
          C9C9C9FFFFFFFEFEFEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFDBC2A29D5301A75B09A75A09A55C08A45B09A5
          5B09A959039E5E16EEE6D4FFFFFFFDFEFEFFFFFFFEFFFFFDFEFFFFFEFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFB3B3
          B3949494989898A0A0A0BDBDBDC7C7C7E7E7E7FBFBFBB3B3B39C9C9CF5F5F5FF
          FFFFFFFFFFFFFFFF2020FFFFFFFFFFFFFEFEFEFFFFFFC1C1C18F8F8FB1B1B1DE
          DEDED8D8D8E5E5E5EDEDEDA2A2A2969696A0A0A0F4F4F4FFFFFFFDFDFDFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFECE0C99C5A0DA55A07A85B09A55B0AA35B09A55C07A75A0A9C5100CDAD81FF
          FFFFFCFDFFFFFFFFFEFFFEFDFFFEFFFEFFFEFFFEFFFFFEFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFE1E1E1969696989898959595A8A8
          A8DDDDDDE2E2E2C3C3C39D9D9D929292DADADAFFFFFFFFFFFFFFFFFF2020FFFF
          FFFFFFFFFFFFFFFAFAFAA7A7A7929292B6B6B6BDBDBDD3D3D3B8B8B8DDDDDD97
          9797929292C4C4C4FFFFFFFEFEFEFEFEFEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF7F5EEA96F29A45602A559
          0CA75A0AA75B09A45B0AA25A0BA35704A6641DF0E8D9FFFFFFFDFFFFFBFFFFFF
          FEFEFFFFFAFCFFFDFDFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFEFEFEAFAFAF959595979797AAAAAAB8B8B89B9B9B999999BEBE
          BE9C9C9CBABABAFFFFFFFEFEFEFFFFFF2020FFFFFFFFFFFFFFFFFFE8E8E89999
          99979797949494989898989898BBBBBBC1C1C1939393999999E7E7E7FFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFB6864DA15300A55B0BA65C07A75B08A65A0BA25C
          09A75A089F5101B68247FDFAEFFEFFFFFAFDFDF8FEFFFFFEFEFFFFFDFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEFEFEFFFFFFD2D2D2
          949494989898989898D2D2D2B3B3B3CFCFCFD3D3D3B3B3B3A1A1A1F9F9F9FFFF
          FFFFFFFF2020FFFFFFFFFFFFFFFFFFD4D4D4939393989898C8C8C8E9E9E9DDDD
          DDAAAAAA959595959695ACACACFDFDFDFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDFFFFFF
          CDAE89994F00A75B08A55C07A45B09A75B08A65B08A35B0BA95A099E5100B78C
          55FEFAEFFCFFFFFAFFFDFFFEFFFFFEFEFFFFFEFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFEFEFEFFFFFFEFEFEF9B9B9B989898969696D9D9D9
          C6C6C6E5E5E5E9E9E9C9C9C9939393EAEAEAFFFFFFFFFFFF2020FFFFFFFFFFFF
          FFFFFFBFBFBF909090B3B3B3E3E3E3A8A8A8C6C6C6E4E4E4999999939293C5C5
          C5FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFEFFFEFBFFFFF2EBDEA3641DA55704A55A0B
          A45B09A25B0AA95A09A55B0AA55C07A95B079B4F02B4864DF6F1E2FFFFFFFDFF
          FDFDFFFDFEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFAFAFAF959595949494BFBFBFEDEDEDD8D8D8C3C3C3A2A2A2
          929292D7D7D7FFFFFFFEFEFE2020FFFFFFFFFFFFFFFFFFB0B0B0909090B8B8B8
          E2E2E29A9A9AA7A7A7E5E5E59C9C9C939494DBDCDBFFFFFFFFFFFDFFFEFFFEFF
          FEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEFDFFFEFEFFFEFFFEFFFFFEFFFF
          FFFFFEFEFEF8FCFEFFFFFFCDAE839A4F00A85B09A55B09A45A0BA85B09A85B09
          A95D04A85B09A1590F9C5000A8712FE8D8C3FFFFFFFBFEFCFAFFFBFEFEFFFFFD
          FFFEFEFFFDFFFFFFFFFEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFC5C5C593
          93939898989F9F9FB3B3B3AFAFAFB3B3B3B7B7B7959595C6C6C6FFFFFFFEFEFE
          2020FFFFFFFFFFFFF9F9F9A5A5A59696969A9A9AD4D4D4EAEAEAECECECBEBEBE
          949494999C99ECEDEBFFFFFFFFFFFEFFFDFFFEFEFDFDFFFEFDFFFCFDFFFCFEFE
          FFFFFEFFFFFEFFFDFFFFFEFFFFFFFFFDFFFFFEFFFFFEFEFFFDFAFEFDFBFFFFFD
          F9F7B1854E9C4F00A85C06A65B0A9F5B0BA45B0AA65A0AA35C09A85B09A75B08
          A055019D5B0FCDB18CFDFDFAFEFFFFFCFDFFFBFCFFFEFEFFFFFFFDFFFFFEFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFD9D9D99393939797979F9F9FDADADAEB
          EBEBFFFFFFEDEDED979797B9B9B9FFFFFFFFFFFF2020FFFFFFFFFFFFF4F4F49D
          9D9D9797979B9B9B9C9C9CA9A9A9A2A2A2939393979797A3A3A2F9F7F9FFFFFF
          FEFEFCFFFEFFFFFFFFFFFFFFFFFFFFFFFFFFFEFFFFFCFFFFFDFFFEFFFFFDFFFF
          FDFEFFFEFDFDFEFEFEFFFFFFFFFCFFFFFCFFFDFFFFFFF5F0E4AC7842A15100A7
          5B06A55A0BA75C089E5C0BA35B0AAA5B06AB5A08A55D07A25A05985102B58851
          F4EBDFFFFFFFFCFEFBFCFFFFFFFEFFFCFFFFFEFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFE5E5E59797979898989B9B9BDCDCDCEBEBEBC8C8C8A5A5A5939393AF
          AFAFFFFFFFFFFFFF2020FFFFFFFFFFFFF0F0F09A9A9A939393C1C1C1EBEBEBE6
          E6E6E8E8E8AEAEAE929292ACA9ADFCFCFBFDFFFAFFFFFFF1F2DDC4CC90BCC67E
          C5CC93E2E5C4FDFDF4FFFFFFFBFDFFFEFDFFFCFFFAFBFEFBFCFAFFFFFFFFE4E6
          C5B2B65FA3AF58F2F7E6FFFFFFF7F4E6B58A569B4E00A75A03A65B09A65A0AA8
          5C06A65A09A25A0DA55B09A95D05A65C07A05000A66827E2D6BBFFFFFFFEFFFE
          FFFDFFFCFEFFFEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEDEDED9C9C9C9797
          979A9A9ACDCDCDE7E7E7F3F3F3F0F0F0A2A2A2A7A7A7FCFCFCFFFFFF2020FFFF
          FFFFFFFFEAEAEA9999999898989A9A9A9E9E9E9A9A9ACACACACECECE8E8E8FB2
          B1B0FFFFFEFEFFFFFDFDF398A946718A00778C00778D007C920595A837CDD49A
          FCFBF0FFFFFFFFFFFFFFFFFFFFFFF8C4CC887F920F758300A9B45FFEFFFFFEFB
          FEFFFEFFFEFEFBCBAF8B9F5B11A05300A65B07A55A0CA45B0AA85B08A65B0BA4
          5B0BA55B08A55B0BA35400995911D9C5AAFFFFFFFFFFFDFFFFFCFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFF4F4F49F9F9F9696969A9A9AC6C6C6D0D0D0CCCC
          CCC7C7C79C9C9CA7A7A7FAFAFAFFFFFF2020FFFFFFFFFFFFEAEAEA9999999494
          94BCBCBCDEDEDED9D9D9EBEBEBBBBBBB8F8F8FB4B5B1FFFFFFFFFFFFF1F1E17D
          930E8594008595018595018593027D90007A8C0197A436D6DDA8F6F7E1E3E6C6
          A3B1517B8E00818E008A9B20EFF3D3FFFFFFFCFCFFFEFDFBFDFFFCFFFFFFEADD
          C7B181459C5200A45604A55B09A65B08A85A0BA65A0BA45B09A55B09A65C09A7
          57019B570EDEC7A5FFFFFFFBFEFEFFFFFEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          F5F5F5A0A0A09797979B9B9BB6B6B6B3B3B3ADADADA6A6A6989898A8A8A8FBFB
          FBFFFFFF2020FFFFFFFFFFFFEAEAEA999999969696AAAAAAB8B8B8B9B9B9ADAD
          AD989898959494B1AFB3FFFEFFFFFFFFFFFFF9A3B0517D8C0085960083950183
          96028398008396017D91007E90068A9B197D92097A8F00839600819200B2BC58
          DDE1C6FFFFFFFEFFFEFFFFFDFFFFFDFEFEFEFFFFFFFFFCF6D5B697A1621CA051
          00A85A0AA85B0AA45C08A65B09A85B09A55A0AA65C08A35604A25C13EADDC6FF
          FFFFFEFFFEFEFFFEFFFFFEFFFFFFFFFEFFFFFFFFF4F4F4A0A0A0969696999999
          E0E0E0FFFFFFDCDCDCD9D9D99F9F9FA6A6A6FAFAFAFFFFFF2020FFFFFFFFFFFF
          EFEFEF999999969696A9A9A9CACACAD7D7D7E8E8E8C6C6C6919191ABABABFCFD
          FAFEFFFDFFFFFFF2F2DD949F337C900084960184950283960082950282950283
          9400809400819600849502859304839306919E2FEAEDD2FFFFFFFEFEFFFFFFFE
          FDFFFCFBFFFBFDFDFDFFFDFFFFFFFFF1E9D8B48A559B5102A45903A45D08A65B
          09A75B08A95B07A65C08A45B0BA05100AD7D44FDFEF7FFFFFFFEFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFEFEFEF9D9D9D9898989A9A9AA5A5A5D1D1D1DCDCDCA6A6A6
          949494A9A9A9FBFBFBFFFFFF2020FFFFFFFFFFFFF4F4F49D9D9D959595B0B0B0
          CECECEB9B9B9C5C5C5DBDBDB949394A3A2A3F9F9F7FEFFFFFBFEFDFFFFFFEDEF
          D18C9B207F910085950284960083950283970183960282960184960286950186
          9404778B00B4BF73FFFFFFFDFEFDFFFDFFFFFFFBFDFFFDFDFFFDFFFBFFFDFCFF
          FDFFFBFFFFFFFEFFFAD3B691A0580DA35601A95A0CA45A0CA4590BA95C05A35B
          0AA95B089B5302DDC9ACFFFFFFFFFEFFFFFEFFFFFEFFFFFFFFFFFFFFE6E6E698
          9898979797A2A2A2DDDDDDE0E0E0F9F9F9E5E5E5959595ADADADFFFFFFFFFFFF
          2020FFFFFFFFFFFFF8F8F8A5A5A5979797979797939393929292A1A1A1D8D8D8
          9998989A9B9BEFF0EFFFFFFFFBFEFEFBFEFEFFFFFFD5D8A9758C047F96008598
          008496018396028396018297008394028594047C8F008C9F2BF4F7E4FFFFFFFC
          FEFCFFFFFFFFFFFBFFFFFEFFFFFDFFFFFCFFFEFCFFFFFCFFFEFEFBFEFFFFFFFF
          E5D1B5A0621CA45500A75B089D5A0FA95B08A75C06A35B0BA15300B98F5BFFFF
          FFFEFEFFFEFDFFFFFEFFFFFFFFFFFFFFDBDBDB949494989898A7A7A7ABABAB9C
          9C9C9F9F9FA6A6A6959595B8B8B8FFFFFFFFFFFF2020FFFFFFFFFFFFFFFFFFAE
          AEAE9595959898989999999999999A9A9A9E9E9E999999939694DFDEDEFFFFFF
          FDFCFFFBFDFEFEFFFFFFFFFFC1C98D798E0B7E91008495028395028497008395
          028492077F92007C940BDFE3BCFFFFFFFDFEFEFBFCFCE8E5F9D6CAF9CABAF6CD
          C0F6EBE6FBFEFFFDFAFFFEFCFDFFFCFEFDFBFEFBFFFFFFE4D7BCA16013A35900
          A15B0BA65A0CA85D059F5B0BA65604A36824F7F2E4FFFFFFFFFFFFFFFEFFFEFF
          FFFFFFFFC7C7C7939393949494B8B8B8ECECECDBDBDBCECECE9D9D9D919191C6
          C6C6FFFFFFFFFFFF2020FFFFFFFFFFFFFFFFFFBDBDBD94949498989899999998
          9898999999989898999A9A929395C7C8C8FFFFFFFFFEFEFFFFFDFEFEFEFBFFFE
          FFFFFFDDE0B38F9D26788B007E91008494008395007C91007A9007CFD69DFFFF
          FFFDFFFBFAF6FDC2AFF2A28AF19B85F49982F89883F3A18CF1D4C6F9FFFFFDFE
          FEFAFDFEFDFFFDFEFDFDFEFFFFFFD3BAA19A5208AB5C02A55A0BA25C09A55D07
          A858099F5709E5D7BDFFFFFFFEFEFEFEFDFFFDFFFFFFFFFFB1B1B19494949A9A
          9A9B9B9BBDBDBDDCDCDCE1E1E1B8B8B88F8F8FD5D5D5FFFFFFFFFFFF200AFFFF
          FFFFFFFFFFFFFFD1D1D193939399999999999999999999999998989897979795
          9495AFAFAFFEFEFEFFFFFFFFFFFFFFFFFFFEFEFCFDFDFDFFFFFFF6F7E3BFC782
          92A030869111809306869927D3DAA8FFFFFFFEFDFFFFFEFFC4B6F19B80F6A185
          FEA089FA9F89F99F89F99E85FA9D85F4D6CDF7FFFFFBFFFEFDFEFDFFFFFFFEFD
          FFFFFFFFFFBB8C59A15300A65B0AA15B0AA55C04A659089E5301D3BE9DFFFFFF
          FDFEFEFCFDFDFFFFFFF1F1F29E9D9E9696969C9C9CDEDEDEF4F4F4DFDFDFE1E1
          E1A9A9A9969696E8E8E8FFFFFFFEFEFE2020FFFFFFFFFFFFFFFFFFE6E6E69898
          989898989999999999999696969393939F9F9F9B9B9B999999EAEAEAFFFFFFFF
          FFFFFFFFFFFFFDFEFEFEFBFEFFFCFFFEFFFFFFFFFBFBF1ECEDCCE6EBC1F8F8E5
          FFFFFFFFFEF9FFFFF9E6DFF8A08AEF9F87F9A189F9A187FB9E87FBA086FCA088
          F79D86F5A791F3F2EDFCFFFFFCFEFFFEFEFFFEFBFEFCFDFFFFEADEC79E5C10A6
          5907A45B0BA45B08A7590A995000C5AE89FFFFFFFDFEFEFBFDFFFFFFFFD6D5D5
          939393969696ACACACA9A9A9AAAAAAC9C9C9D1D1D1989898A3A3A3F8F8F8FFFF
          FFFFFFFF2020FFFFFFFFFFFFFFFFFFF9F9F9A4A4A4969696999999979797A3A3
          A3CBCBCBE4E4E4A7A7A7919191C7C7C7FFFFFFFEFEFEFEFDFEFFFDFFFFFEFFFF
          FFFEFEFEFEFCFEFEFCFFFEFFFFFFFFFFFFFFFFFEFFFEFDFFFCFFFFFFFFCABDF6
          9B81F69E87FAA188FAA187FCA18BF5A189F8A087FB9F8BF59B83F3D8CFF5FFFF
          FEFEFEFFFDFFFFFEFFFBFAFFFFFEFFFDB07F43A35300A25504B57229B3763491
          4900C1AA82FFFFFFFCFDFDFBFEFFFEFEFEB3B2B2949494989898DFDFDFB4B4B4
          B0B0B0979797979797949494B9B9B9FFFFFFFEFEFEFFFFFF2020FFFFFFFFFFFF
          FFFFFFFFFFFFBFBFBF939393959595C0C0C0FEFEFEF3F3F3E1E1E1CFCFCF9393
          93A3A3A3F6F6F6FFFFFFFDFDFDFDFFFFFEFFFEFFFEFEFFFEFFFFFEFFFFFEFEFE
          FEFFFEFEFFFEFEFFFFFFFDFFFFFCFFFFFFC3B5F39C84F59E88FCA086FDA189F9
          A18BF6A188F9A186FF9E88FA9A82F3D0C3F5FFFFFFFDFEFFFFFEFFFFFFFCFDFF
          FDFFFFFFC39C6FA25100A15C10B98647B78F61A15909C2AC85FFFFFFFDFDFDFF
          FFFFE4E4E4979797949494B6B6B6E2E2E2C4C4C4CDCDCDD5D5D5AAAAAA909090
          D7D7D7FFFFFFFFFFFFFFFFFF2020FFFFFFFFFFFFFFFFFFFFFFFFE0E0E0959595
          969696B0B0B0CCCCCCC3C3C3EBEBEBD9D9D9A7A7A7909090CECECEFFFFFFFEFE
          FEFEFFFEFEFFFDFFFFFCFEFFFCFFFEFEFFFEFFFFFEFFFFFFFEFFFFFFFFFFFEFF
          FFFEFFFFFFD0C5F49B84F19E87FBA188FAA188FA9F88FBA187FEA189FA9E86FC
          9D84F7DED7F6FFFFFFFFFEFEFFFFFFFEFFFFFDFFFDFFFFFFD1AA7F9A4F05D1AB
          73BC9861BA9A6FB7803FCEB896FFFFFFFDFEFDFFFFFFB8B7B6929495959595AC
          ABABDFDFDFF6F6F6E2E2E2DADADA9696969D9D9DF3F3F3FFFFFFFEFEFEFEFEFE
          2020FFFFFFFFFFFFFEFEFEFFFFFFF9F9F9A6A6A6969696939393ABABABF3F3F3
          F3F3F3E1E1E1ADADAD919191A0A0A0F3F3F3FFFFFFFFFFFEFFFEFFFEFEFFFDFF
          FFFEFFFFFEFFFFFEFFFDFEFFFFFFFFFFFFFEFFFFFEFFFFFFFEEDE8FBA38CF39D
          86F69F8BF5A188FC9F87F99F87FA9F8AF59B84F5B4A2F4FCFBFEFFFFFEFEFFFD
          FFFFFDFBFFFFF9FEFFFFFFFFD3A775995712CDBC94B29360C9A371AF8752E1CE
          B4FEFFFFFFFFFFE0E0DF9797959698999A9A9A959595919191A8A8A8D8D8D8B5
          B5B58F8F8FBABABAFFFFFFFFFFFFFFFFFFFFFFFF2020FFFFFFFFFFFFFFFFFFFE
          FEFEFFFFFFCBCBCB939393949494BBBBBBE7E7E7B2B2B29F9F9FD7D7D7BABABA
          8E8E8EBDBDBDFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFDFFFFFECDC3F39983F19C86FAA187FCA18AF89F
          89F79F86FB9E89F1E1DCF8FFFFFEFFFDFEFCFFFFFEFFFEFDFFFCFBFEFEFFFFFF
          BE8E5AAA722EDBC6A4B8986EC59E6BBE9B6DF2ECE0FEFFFFF8F9F9A8A8A89594
          94989898DDDDDDE6E6E6D1D1D1BDBDBD9F9F9F949494969696E2E2E2FFFFFFFF
          FFFFFFFFFFFFFFFF2020FFFFFFFFFFFFFFFFFFFEFEFEFFFFFFF2F2F29F9F9F97
          9797979797969696B1B1B1F2F2F2DDDDDDE5E5E5A4A4A4939393D8D8D8FFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FEFCFDFDFBFCFFC8BBF39E84F39C81F99D83FC9D83F99D7FF5C9BCF3FEFFFFFE
          FDFEFEFEFEFCFFFFFEFEFDFDFEFCFFFFFFFEFEFBA2703AC29B68E5D7C1C3A781
          C0A575C4B69AFFFFFFFFFFFFC1C1C1949494989898939393BEBEBEF2F2F2C2C2
          C2D6D6D6B5B5B5919191AFAFAFFEFEFEFFFFFFFFFFFFFFFFFFFFFFFF2020FFFF
          FFFFFFFFFFFFFFFFFFFFFEFEFEFFFFFFC6C6C6939393979797A5A5A5F2F2F2D9
          D9D9CCCCCCC2C2C2C5C5C59090909D9D9DE9E9E9FFFFFFFEFEFEFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEFEFEFDFFFEFEFFFEFEDBCF
          F8B5A7F2AD9BF3B5A1F5D1C4F5FCFAFDFFFFFFFEFEFEFDFEFFFEFFFFFFFFFDFD
          FEFCFFFFFFF2E6D2965A16E4D4B7FFFFFFCEB799D3C5A9E9E1D4FFFFFFD4D4D4
          9595959494949F9E9EA7A6A6909090C9C9C9DFDFDF989898969696959595DDDD
          DDFFFFFFFEFEFEFFFFFFFFFFFFFFFFFF2020FFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFF4F4F4A2A2A2969696959595CECECED1D1D1C0C0C09C9C9C9696969D
          9D9D979797A3A3A3F0F0F0FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFEFFFFFDFFFEFFFFFFFFFAFEFDF6FAFBFBFCFEFFFF
          FDFFFFFCFFFFFFFEFFFDFEFFFEFFFEFFFFFFFFFCFDFEFFFFFFD1B38CAA8049FF
          FFFFE2D7C9DFD1BFF8F9F7FFFFFFE1E0E0999999949494A9A9A9E3E4E4ECEEEE
          D3D3D3979797D0D0D0A9A9A9929292B3B3B3FFFFFFFEFEFEFEFEFEFFFFFFFFFF
          FFFFFFFF0A20FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEFEFEFFFFFFD4D4D49393
          939797979E9E9EC2C2C2959595909090ACACACEBEBEBA9A9A9909090A9A9A9F0
          F0F0FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEFFFFFEFE
          FEFFFFFDFEFEFDFEFCFFFFFEFFFFFCFFFEFDFEFDFEFEFFFDFFFEFFFFFEFEFFFF
          FCFFFFFFFEFFFFFEFEFFFDFDF6AC8A62E7DCCAFFFFFFD4C7B8F8F6F1FFFFFFE0
          DFE19D9B9D949494939393DCDCDCBDBEBE959797E3E3E3C3C3C3919191979797
          9A9A9AE9E9E9FFFFFFFEFEFEFFFFFFFFFFFFFFFFFFFFFFFF2020FFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDFDFDB3B3B3949494979797969696D0D0
          D0C3C3C3F0F0F0BEBEBE9393939E9E9E969696A3A3A3E8E8E8FFFFFFFEFEFEFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEFEFFFEFFFFFEFFFEFFFFFF
          FFFEFFFFFFFFFFFFFDFFFFFDFFFEFFFFFEFFFFFFFFFFFFFFFDFFFFFFFFFFEBE6
          DDDBCEBAFFFFFFFDFCF9FBFBFAFFFFFFD6D7D59A999A9392939E9E9E9D9D9DCC
          CDCDDDDEDE969797CECECECECECE939393939393CACACAFFFFFFFFFFFFFEFEFE
          FFFFFFFFFFFFFFFFFFFFFFFF2020FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEFEFE
          FEFEFEFFFFFFEEEEEE9E9E9E969696969696BABABAFFFFFFBEBEBE8D8D8DA7A7
          A7E6E6E6A2A2A28E8E8E9B9B9BD4D4D4FFFFFFFFFFFFFEFEFEFEFEFEFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFEFEFEFDFBFBFAFDFDFDFEFEFEFFFFFFF9F9
          F9C4C4C4949494949494A7A7A7DDDDDDE6E6E6A4A4A4D9D9D9EDEDEDDEDEDEA0
          A0A0929292AEAEAEFBFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          2020FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDADADA
          969696989898949494C1C1C1C1C1C1999999EFEFEFD7D7D7A7A7A7C8C8C89797
          97929292B8B8B8EEEEEEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFDFDFDFCFDFCFFFFFFFFFFFFE3E3E3AAAAAA9393939797979C9C9CE3E3
          E3C3C3C3EFEFEFBEBEBE959595A3A3A39A9A9A9494949F9F9FEDEDEDFFFFFFFE
          FEFEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF2020FFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFEFEFEFFFFFFCACACA939393989898969696
          989898DFDFDFD9D9D9D3D3D3F5F5F5C3C3C39A9A9AA8A8A89292929B9B9BC5C5
          C5F2F2F2FFFFFFFFFFFFFFFFFFFEFEFEFEFEFEFEFEFEFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFEFEFEFFFFFFFFFFFFFFFFFFFFFFFFE8E8E8
          B8B8B89696969494949898989797979F9F9FEAEAEAABABABA4A4A4E0E0E0ACAC
          AC959595969696989898DEDEDEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFF2020FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFEFEFEFEFEFEFFFFFFBFBFBF939393989898979797BDBDBDDFDFDFE6E6E6
          C4C4C49E9E9EE7E7E7E9E9E9D4D4D49898988F8F8F9B9B9BC0C0C0E4E4E4FAFA
          FAFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFF6F6F6DCDCDBB4B4B598979A929292949494999999999999
          999999959595C8C8C8EBEBEBD3D3D3DFDFDF9C9C9C979797959595D5D5D5FFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF2020FFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEFEFEFDFDFDFFFFFFFD
          FDFDBCBCBC929292999999939393AEAEAEC7C7C7989898DADADACCCCCC949494
          E4E4E4B2B2B2A6A6A6A4A4A4929292969696A6A6A6BCBCBCD4D4D4E4E4E4F0F0
          F0F8F8F8FAFAFAFBFBFBFAFAFAF6F6F6EDEDEDE1E1E1D0CFCFB8B8B6A2A1A192
          9191939292939294A4A3A4CACACA9B9B9B989898999999989898969696B4B4B4
          C2C2C29E9E9E959595959595D2D2D2FFFFFFFEFEFEFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF2C34FFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFEFEFEFFFFFFFFFFFFFDFDFDC1C1C194949499
          9999969696939393979797E4E4E4B0B0B09F9F9FEDEDEDABABABE2E2E2B1B1B1
          9494949898989393939494948F8F8F9797979B9B9B9D9D9DA4A4A4A7A7A7A3A3
          A39F9F9F99999994949492919191908F959494A5A4A4B2B1B1C5C4C4B2B2B2FF
          FFFFB1B1B1949494999999999999989898959595949494959595979797D4D4D4
          FFFFFFFEFEFEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFF3733FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFDFDFDFEFEFEFFFFFFCCCCCC9696969696969A9A9A959595B8
          B8B8E6E6E6EDEDEDC6C6C6ACACACF9F9F9CFCFCF9E9E9E989898D1D1D1E5E5E5
          C9C9C99797979F9F9FA8A8A8A1A1A19999999C9C9C969696A1A1A1A0A0A0ABAB
          ABBDBDBDA3A3A3E8E9E9B3B4B4E3E4E4CECECEE8E8E8D8D8D895959599999999
          99999999999999999494949E9E9EDFDFDFFFFFFFFFFFFFFEFEFEFEFEFEFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF696DFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEFEFEFEFE
          FEFEFEFEFFFFFFDEDEDEA1A1A1939393989898959595A3A3A3A8A8A8939393DB
          DBDBD1D1D1DADADACACACAB9B9B9E3E3E3A5A5A5E6E6E6B2B2B2CECECEEBEBEB
          DCDCDCBCBCBCDDDDDD939393C4C4C4D3D3D39F9F9FF3F3F3EAEAEAF0F0F09E9E
          9EC6C6C6FDFDFDBABABAE1E1E1A8A8A8969696999999979797929292AEAEAEEE
          EEEEFFFFFFFDFDFDFEFEFEFFFFFFFEFEFEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFF663AFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEFEFEFFFFFFF2F2
          F2B8B8B8959595959595979797969696979797C1C1C1E0E0E0EAEAEAADADADD1
          D1D1C3C3C3878787DDDDDDBCBCBCDADADAB7B7B7949494ACACACE6E6E6949494
          B8B8B8DEDEDE8B8B8BBBBBBBECECECE5E5E59D9D9DA4A4A4F1F1F1A9A9A9A1A1
          A19D9D9D989898939393989898C8C8C8FAFAFAFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          3C74FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFEFEFEFDFDFDFFFFFFFFFFFFDCDCDCA7A7A79393
          939696969999999494949C9C9CA0A0A0939393B9B9B9E9E9E9D1D1D1EAEAEAA0
          A0A0E3E3E3AFAFAF939393A4A4A4E4E4E49A9A9AB1B1B1EBEBEBAEAEAE979797
          D9D9D9EAEAEA999999989898A1A1A19A9A9A969696949494949494B1B1B1E7E7
          E7FFFFFFFEFEFEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF663DFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FEFEFEFEFEFEFEFEFEFFFFFFFFFFFFF9F9F9D0D0D0A5A5A59393939595959797
          97979797999999979797B1B1B1C6C6C6A6A6A6979797D7D7D7A7A7A7959595A3
          A3A3DEDEDEABABABE0E0E0E4E4E4D3D3D39E9E9E9A9A9AA1A1A1989898999999
          969696939393959595AEAEAEDEDEDEFEFEFEFFFFFFFFFFFFFEFEFEFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFF6F64FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFF8F8F8D6D6D6ADADAD9898989393939595959797979595
          959393939797979898989898989999999999999A9A9AA0A0A09B9B9B9D9D9D96
          96969797979999999898989696969494949393939C9C9CB8B8B8E0E0E0FDFDFD
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF2F65FFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEFEFEFFFFFF
          FFFFFFFDFDFDE9E9E9CACACAAFAFAF9D9D9D9595959393939494949494949696
          96969696979797969696959595969696949494949494949494939393969696A0
          A0A0B6B6B6D1D1D1F1F1F1FFFFFFFFFFFFFFFFFFFFFFFFFEFEFEFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF332DFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFEFEFEFEFEFEFEFEFEFFFFFFFFFFFFFFFFFF
          FEFEFEF3F3F3DFDFDFCDCDCDBBBBBBB0B0B0A8A8A8A3A3A3A0A0A0A1A1A1A2A2
          A2A5A5A5AAAAAAB2B2B2BFBFBFD0D0D0E3E3E3F6F6F6FFFFFFFFFFFFFFFFFFFE
          FEFEFEFEFEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFF2078FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFEFEFEFBFBFBF7F7F7F5F5F5F6F6F6F6F6F6F8F8F8FBFBFBFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF3135FFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEFEFEFEFEFEFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEFEFEFDFDFDFEFEFEFEFEFEFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFF6375FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FEFEFEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          7574}
        Stretch = True
      end
      object QRImage1: TQRImage
        Left = 543
        Top = 18
        Width = 72
        Height = 69
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          182.562500000000000000
          1436.687500000000000000
          47.625000000000000000
          190.500000000000000000)
        AutoSize = True
        Picture.Data = {
          07544269746D61706E3A0000424D6E3A00000000000036000000280000004800
          0000450000000100180000000000383A0000120B0000120B0000000000000000
          0000FFFFFFFFFFFFFFFEFDFDFEFEFCFFFEFDFFFDFCFEFFFFFEFBFCFFFEFCFCFF
          FEFEFDFCFEFEFFFEFEFEFFFDFDFFFFFFFFFEFFFFFFFFFEFFFEFDFFFDFEFCFEFE
          FAFAFFFCFEFDFEFCFEFEFEFFFFFFFFFFFFFFFFFEFFFFFFFFFFFEFDFFFAFDFDF9
          FEFEFEFEFFFFFFFEFCFEFFFBFFFFFFFDFDFCFDFDFEFEFDFDFFFFFFFFFFFFFFFF
          FDFFFFFDFFFFFEFEFCFCFDFDFDFDFFFEFEFEFFFFFDFEFEFDFDFFFEFCFFFFFFFD
          FFFEFEFFFEFFFFFEFFFFFCFFFFFDFFFFFEFFFEFCFFFEF9FFFDFEFFFEFDFFFFFC
          FEFFFEFDFEFCFFFEFEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFD
          FFFFFAF9FFFEFCFFFEFEFEFDFDFCFEFFFDFCFDFFFDF9FEFFFEFFFCFEFFFCFEFD
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFEFFFFFDFFFAFFFDFFFEFBFEFDFEFEFDFFFD
          FEFCFFFFFDFFF9F5EEE2D8F6EBE1FFFFFFFFFFFFFFFFFFFAFEFDFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFBFDFEFFFFFFFFFFFFFFF7F1EFDFDAF2E8E2FFFFFFFEFC
          FEFDFCFEFDFEFEFEFEFCFEFEFDFEFDFFFFFEFFFEFFFFFDFEFFFFFDFFFFFEFFFD
          FFFFFEFFFFFFFDFFFFFFFFFFFEFFFAFDFFFFFDFFFCFEFCF9FFFCFEFDFEFFFCFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEFFFDFEFFFFFFFFFF
          FAFFFFF8FBFEFDFAFFFBF9FEFDFCFDFCFFFDFCFAFDFFFDFEFDFFFFFEFFFEFEFE
          FEFEFDFEFEFDFDFDFDFEFDF9FEFDFEFCFFFBFEFEFAFEFAFBFFFEDED1C6A16644
          C5A17FBA9684AC8772BD9D81F6F1E6FFFFFFD3BFB4A87A63B08671A87C61EBE3
          E0FFFFFFD9BDB3AC7D6AA17C68B98E7DBD7E699A6856FAFBFAFFFFFFFFFFFFFF
          FFFFFDFFFFF9FFFFFDFCFDFFFEFEFCFFFDFCFEFFFDFFFFFFFFFFFFFEFFFDFEFE
          FCFEFFFCFFFFFEFEFBFDFEFCFBFFFEFFFFFFFFFFFFFDFEFEFEFFFEFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF8FEFFF9FFFFFEFEFBFDFFFFFCFBF9F6
          F2E9FBFCFAFFFFFCFDFEF7FBFEFFFFFFF9FFFFFEFEFFFFFDFFFFFCFEFEFCFDFC
          FEFDFBFFFFFFFCFAF9F6F4F0F7F4EFF7F3F1EFE8E4B18365B89570E7E0DCE4D9
          D6D6BDA6996F51D9C4B9C6A58FBFA08EE0D1CBB48064DFD0C0B4907AAC7C62E1
          CFC4DFD8D4D8C8BE995542C2A196E8E1D7C9AF9FC89C90CAB0A7E6D8D0F7F5F5
          F9FDFEFEFDFDFCFFFCFCFEFFFDFEFFFEFFFFFFFEFFFAFEFEF8FDFCFDFFFFFFFF
          FFFCFCFBFAF7F7DBC6C3B7908EFCF9F6FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFEFBFFFEFEFFF9FEFFFEF5F2EEB99769AD783BB69165F5F1EB
          FDFFFFFBFEFDF8FEFEFEFEFFFDFFFFFCFFFFFAFDFEFDFEFDFFFFFFC9B396AB7F
          55A27955A875529D6845B68C6DDACDB6C19E80AD855EE3D4CDFAF7F4FAF9EFA3
          7D59B87B56E1D6CEFFFFFFCCA893AE7155B89486F4EFECEEE4E0B98F7AA0624A
          C5A692A37761A1705DC1ABA2D5C7BABDA79689392FBC9290FFFFFFFFFFFFFDFF
          FFFEFEFEFDFEFFFFFFFFFEFFFFF9FEFDFFFFFFF1ECECD6C3C0C1A0998E413674
          1F1BDAC5C0FEFEFEFDFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEFFFF
          FEFFFEFFFFFDFFFFFFC8B189C9B592FFFFFFCFB390B78E58F8F4EEFFFFFDF8FE
          FBF6FDFEFCFDFBFAFEFFFFFFFFFFFFFFFFFFFFC0A582B88A5FE3DACFFFFFFFFF
          FFFFF5F0E5B49076C1A486B67F589A6037A66A43C8AC96FAF1E584391EE5DBCE
          FFFFFFC79D83914A32FCFFFEA5765D7F2F10AA6E5BB37F61A67B6FF4EDE9FFFF
          FFF2EEEBDAC3BBBA84709B664ECDC0B6CAB6B1DBCCCAFEFCFCFFFFFFFFFFFFFD
          FCFEFDFDFBFFFFFFEBDDDC9B6A659C6B62CBAEA19C635ADDCBC8FFFFFFFDFEFE
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFCFFFFFEFEFFFFFF
          FFD4C3A5B89C70FCFAF6FFFFFFCEB38EB19165F8F6F4FDFFFFFBFCFAFFFFFFFF
          FFFFD6C7B7B4987FC39F7CCDB38DA26B39995924CF9B73BA9A86C7B6A7E9DED2
          CCB6999C6135D4BB958B3503C8AA91DCCDBE91471BE2D9CEFFFFFFCDA28A9C58
          32E2D5CAC6A48E823514C09988955033EBDFD3BC978CBB9079BE907A9C4A3491
          4025C3A18FB39E8FB2978DB68C85B88775C2A296F4EDF1FCFDFEFFFFFFE8DCD8
          925651D1B6B2FFFDFE935E5BD0B9B3FFFFFFFAFCFFFDFDFDFEFFFEFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFDFFFFFCFFFEFEFFFAFFFEFDF9F7F6B8A178C5
          A67CFFFFFFFEFFFFC3AA87B28D58FCF9F7FFFFFFDDD3C7A67846C8A57ADFD2BA
          E9DDD2EAE0D7EEE5D7CAA47C9B612BD5C3A9BF8D5EB59274EBDDCCB98C67A662
          32CCA896FFFFFF987151C28D68DAC2AAF8F6F4CD9B83C09C80A2775DFFFFFFCA
          A5919B5A37BF9B83D6C8C2A98072BD8B73BFA392B07C69E6DAD6F8F3F0FFFFFF
          FCFCFBF2E0D59A604D884834F8EEEEFFFFFFEDE2E2985E54CAAFAAFEFFFF905E
          53D1B4AEFFFFFFFAFDFFFAFDFFFEFEFEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFBFFFFFCFFFCFFFFFCF8FDFFFDFFFFFDFDFCBA9568C0A579FEFEFD
          FFFFFFC9AD86B59668F9F9F7FEFCF1B2926BBA9069E0CFAFEBE1C9EDE1D4EBE1
          D9EEE8DBB8A589E0CCA8A77D55FDFBF9B48D71D2BC9CA98668F4EEEAA67B57D3
          BDA4DFCABFA47A5B9F8269A27966FAF1F2C5A796A87A59ECE0D7BD987EC19C7E
          BA9B85FDFCFAA97967C09381D4BBB1B29082B57963A3634D8A543BA37465CDAB
          A6E0D1CEF2E9E7EDE2DF915B4FC7A8A4F3EEED93594FCDABA3FFFFFFFCFCFFFF
          FDFCFDFFFBFEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFCFFFF
          FDFEFFFFFEFFF8FEFEFAFCFDFBFDFFFEFFFFB69971C4AB85FFFFFFFFFFFFC5AE
          8EBA9B73DDC9B1DBCBB4D6C4A2BD9B73A065329B5C1E965319C1A989CABCB2B7
          773FD7C5A8E4D6C8B79471B7946DBF9F79AC855ECEB19BFFFFFFFDFFFFFEFFFF
          FFFFFFFFFFFFFDFFFEFFFFFFCCAF9EA97765B98762AC816AB58E79CEB8ACEAD9
          D0832C08D9C6BADFC8BF984523AB715FB5836FC2A090C29288B89184B27C6E8F
          4B36C8AEA5F6F6F59D7168CBA6A4FFFFFFF6FCFDFCFEFDFEFFF9FCFFFCFCFEFF
          FFFEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEFEFFFEFEFDFDFEFEFEFD
          FDFCFEF7F9FCFCFFFFFFFCFBF8B89769CBB28EFFFFF9C8AB84A87837C4A479CD
          B68DCDBA9AC49A6DC3A16FC3A36CAE7336FEFBF5C4A077965727F5F2E7A2784E
          EAE2D1B58B6BB38D69DDD3C1FFFFFFFCFCFFFAFCF9F5FDFCF9FCFFFCFDFAFAFC
          FCF7FCFBFFFFFFE9DCD8B58C6DBEA292F0E5E39C6E52CAAC9EA26343B9886EFD
          FDFC915137B97B649F6750B19282F5EFEBF8F3EC98614EC7A89CFFFFFF9D5A4D
          AE7267FFFFFFFDFFFFFAFEFCFBFEFDFEFEFEFCFEFEFEFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFDFFFFFDFDFEFEFDFFFCFEFDFEFFF8FEFFFBFB
          FEFEFBFFFFF7F4EFB69158A67F33D7C4A4F1EBE0FBFBF9FFFFFEF7F2E6D4CAB5
          AF915AB58D4DB79569ECEAE4C39658A97240A27548DFC9B1FFFFFFF0E9E5FCFB
          F9FFFFFFFCFDFCFDFEFFFEFCFDFBF9F8FBF9F8FBF9F8FEFEFDFEFFFDFBFDFBFD
          FFFFFFFFFFF9F6F3FEFFFFEBE4DDA367519B6852A37052E3D3C4D8B9ABBD826E
          BC9885EAE6E095594694543CC7ADA2FFFFFFA76E6A750A01B37D71F8F8F7FEFF
          FFFFFBFDFEFCFFFDFEFFFDFEFFFFFEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFDFFFFFEFFFAFFFFF9FAFFFFFDFEFFFFFDFFFDFEFBF9FEFDF8F7F6
          B89060B7944CD5BF94D5C7A9C4B592B38B5AA46E35F1EBD1C3AD89C6B292D8CC
          AEC8B194D9C4A0B99976F0E4D2FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF7
          F2EEAA815DB28762AE8564A7805CB38E70FAF9F9FFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFBF7F4E4D8D3E8DCD9A4796CD5BFAFB49C7FC8B19EDCCDC78334
          15C29D8FFAF7F8A1675AAB7E6BDCCFCCF0EAE7FFFFFFFDFFFFFCFEFBFDFFFCFB
          FFFFFCFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFEFCFBFFFBFBFCFFFFFDFDFFFFFBFAFCFEFCFFFFFFFFFFE5E2D4C9AA71A05D
          08AE7C2EC7AE7BF2F1E1BA9B75FFFCF2BBA177AA8A59AA7D43A77D46DED7C6DD
          D6CCDCD3C7DBD0C4DACFC4DACFC4DBCFC5D8CDC2CAB9ACB68B6BC6AD91F5F5E6
          F4F3EAEDE9DFBE997FAF8A72C8BAADD6CBC4D6CBC5D6CCC2D5CBC3D5CAC4D8CB
          C5DACCC8D7CEC5BC95828C2D10A8856BA88073A16348C6A89BFEFFFFAB7E6C94
          4C39B4968CA08575B38B7DC7A8A1F7EEEFFFFFFFFEFDFDFDFEFFFEFEFFFDFEFF
          FEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEFFFEFEFEFDFDFFFEFC
          FFFDFDF8F7FDFAFCFFFFFAF8EEB9A275BCA46FD4BE9CE4D4BFE1D0BAAB8D60DC
          CCAE9A866BFCF6ECAE864AC7A06BCFAA79DDBD8DDCC5A5D6C09DD8C09AD9BE9B
          D8BD9CD8BE9CD9BE9ED6BB98C6B193DDCDC0FFFFFFEBDDCBC7A28AFFFFFFFFFF
          FFD6C2B0C4AE96D3B99AD3BA9CD3B89DD3B5A2D3B59FD4B59FD6B3A1D3B79FDC
          BEACC99D84D0AE99AC6C56BB8974FFFFFFA6725DAB7E62E7DCD2F9F3EBFFFFFF
          E5D3CEBD9D90A5746CE1D4D1FFFFFFFCFDFEFFFDFFFBFEFFFDFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFEFFFDFDFFFBFFFEFEFFFEFBFBFDFDFBFFFFF9
          F2DCAC9057D5C6A1F8F3E7FFFFFFE7DCBEC9B693E1D5BCCBAB6AA48B68E5D0B7
          A07331F3EDDEBAA180B9996FBA9566B6946AB8926CB69269B5926AB6936EB592
          6EB6916BB79875B091789F7B61A97849AD6D33967251A4826BB2907AB68F74B4
          8868B28868B0876BAF856CAF8864AF8568AB8469B0816CB1816AA58566D3C1B4
          DEC1B4DCC6AEBC9A8A86391ED7BDB3D4BBB691482F9A5D4FC6A193DDC6B9B180
          69823224DCCDC9FFFFFEFFFDFFFCFEFFFEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFEFEFEFDFFFFFDFCFEFCFBFDFFFBF9ECAA8339CDB979EBE2C4
          D9C295B78846A26710BCA169FFFFF4AD732AAD7729CC9F5DA57A40EAE5DB9E6D
          35F4EBD7ECDDC5ECDEC9EDDEC7EEE0CAF3E9D4F0E4CDEEDFC9F2E9D6EEE0CDEC
          DAC7F1EBE8E0CEBBCCAE8BEDE5DEF1E1D0ECD7C3EEE0D2F2E6DBF5E7DBF3E8DB
          F3E8DCF2E2D4E8D9C8E9D9CAEAD6CAEEDBCFD2B8A1B09081E9D6CC96502FB885
          71C9ACA0CCB0A5DCC7BC8E4329B77E65AC6A58CEB1A8D2BDB2D0B8B4F0E5E5FC
          FEFFFEFDFFFDFEFDFEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FDFEFDFEFFFEFCFDFEFAFEFCF3EFE8D7C7ABBFB491C2B38EBA9650C9A262C79C
          5BB7975CFFFFF7C39A63B98F47A76911B59256E6DFD3A3773EFFFFFFFEFFFFFF
          FFFFFFFFFFFDFBF8D6C0A3B99A71BA9767C9AA86F5ECE1FFFFFFFFFFFFE7D9C9
          C6A787FAF7F5FFFFFFFFFFFFEBDCCECEB4A0CBB09BC9B09CCCB09EDBCDC6FCFF
          FFFDFFFFFFFFFFFFFFFFE0D5CFB39684E7D4C0A65B40BF8E7AC7AC9DC5A99AE0
          C4C2A45940B68C71AF7662C39C90BC9D8FD8C6BFFFFFFFFFFEFFFAFDFBFAFEFA
          FEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEFFFEFEFFFFFDFFFBFF
          F9F7FDFAFFFFFFF5F3E9CCAE85CBBE89C2B480B58F3FC39852C1A372F2EDD7CA
          B284E8DFC9BD9962C5B383E0D8CBA5773EFFFFFFFEFFFFFFFFFFFFFFFFCCB396
          9A5B1ACDB39BD6BFAAB07949A6763EF8F6F2FFFFFFE7D8C7C6A986F8F5F2FFFF
          FFFDFFFF965B38A7673EBD9576BA9775B48058BB9A85FDFDFDFCFCFBFEFFFEFF
          FFFFDED3CCB29884DAC8B9D5AF9AB68C77CBB4AAC6B3A0B99F96BF9175895B4A
          EBE2D1E5DDD4BFA3989F7564AE897EFCFBFAFCFFFEFBFAFEFEFEFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFDFFFFFAFFFEFEFEFEFDFFFEFDFFFFD8C8ADB1
          9254DFCFA8E9E2D2E8E6D6D0C095B99955DACA9AC3A872E1CFA3E7DCC9BF9F6E
          C7BA8FE0D8CAA5793DFFFFFFFDFFFFFFFFFFFFFFFFE1D5BFAB7A32B78950AF8E
          5EA47336C9AA7EFBFAF8FFFFFFE7D9C8C9AA88F9F6F3FFFFFFFEFFFFC4A18AD6
          BEA6F1EEE4F1E6D5A36B3CC29E7CFEFFFFFFFDFEFFFEFEFFFFFFE0D3CEB69888
          DECAB9D3A489B58368EFEDECB27D63935F43CBA892D8C4BEBD9A8EAA7564FFFF
          FFF6F4F3B4887EB17C71FDFDFCFDFDFBFFFFFEFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFEFFFEFDFBFAFDFDFFFFFFD9CCACB9A05BF6F2E7F9F9F6D2B885
          B69356F0EEE4BA9E66DBC28C946413F1EBDFE9E4D39D7631B3955DE6DFD3A57A
          3DFFFFFFFDFFFFFFFFFFFFFFFFECE3D4C99F6AB67C3CC19256CCB48AC0A681F8
          F6F2FFFFFFE7D9C8C9A988F8F5F3FFFFFFF0E9E8DFC8AEB5814AAF7746D19E76
          8F3800B68C65FEFFFFFDFDFFFDFEFEFFFFFFDFD3CDB39884EAD4C09F5E45AE8D
          77FFFFFFB58576C8A18FAD8673FFFCF8AB8E7CBB8B759B6A57DCBEB2ECE5E3A6
          7565C09788FFFFFFFDFEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDFEFE
          FAFDFBFDFFFFF0E8CFC3A555EEE2C8DBD0BECAB279CDB486C7AB72E9E2D5C3B3
          8DD8CCA2D4C19DFAF8F1FEFFFCEFEACAB7A271E3DACCA77A3EFFFFFFFDFFFFFF
          FFFFFFFFFFBC9D6DAB7034C99C629F651DB18148A97536F6F2EAFFFFFFE7D9C8
          C9A988F8F5F3FEFFFFE8E4DEB68D64A25A1999531CBE9069AE6E3BB38D66FEFF
          FFFFFEFFFDFEFDFFFFFFE0D4CDB59B85DEC8B8D1B19DFFFFFCFEFEFEFCFCFBF5
          F2F28C6B5CFFFDFCB39683C6AFA8C3937D9542258E523CC79484924F40F6EFEA
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDFFFDFAFDFCFEFDFCBFA7
          6FB6953FDEC681B08224A78535D4CBB0C3AA6EEAE1C9D4C3A1E4D4B5FFFFFFF9
          FFFFFDFFFFFEFDF6B9A97FE1D8C9A87C3FFFFFFFFDFEFEFFFFFFFFFFFFC4A878
          9E6B2DBB8A46A3691CAB7E42B17C3BF7F3ECFFFFFFE8D9C7C9AA88F8F5F3FEFF
          FFF7F6F2B28762BA926DBA9C7AB88B5CBF8A5FB88E6BFDFDFEFEFEFEFEFFFCFF
          FFFFE1D4CEB79A8AE0C9B5CEB7A0FEFEFFFCFDFEFDFFFFF5F1F0997B6BE9DFD1
          B87B5EA16850D0B5A9C2ACA2B4826AAF8269ECE4DFF4F0EBFFFEFCFEFFFFFFFE
          FFFDFFFFFDFFFEFFFFFFFFFFFFFFFFFEFBFDFAFAFDFAE9E3D9D9C9A5B4903CDD
          C58DDCD3C4C7B383B88D36D4C486D8C79DE4D2B1FFFFFFFBFFFEFEFFFFFBFAF0
          B9AA7DE2D9CAA97E3EFFFFFFFDFEFEFFFFFFFFFFFFBDA16FAD895ACEB588A26D
          2ABC9D6FA9773BF7F1EBFFFFFFE8D9C7C9AA86F8F6F3FFFFFFF9F8EF9D6937B0
          7A49B28A53A16634B57952B78E69FCFEFDF9FDFEFFFEFDFFFFFFE0D4CDB79B87
          DFC8B6CFB3A0FEFFFEFCFEFEFDFDFEF9F8F8B28A72BF81638A401ADECABECDBC
          B2E6D7D4F0EEEAB38F7EB0877DFFFFFFFDFFFCFAFEFEFFFDFFFCFFFDFAFFFEFF
          FEFFFFFFFFFFFDFEFBFBFCFFFFFFF0E9D4BC9F5DE9DFC9FCFBF8CFBF89F4F2E0
          CDA564B28524BA9850E8E2C5FFFFFFFCFFFDFFFFFFFBFAEFBAAA7CE2D9C9A97F
          3EFFFFFFFDFEFEFFFFFFFFFFFFEFEADCF5F3ECFFFFFBEFE9D4FCFFFDF2ECE1FE
          FDFCFFFFFFE8DAC7C9AC88F8F6F3FEFFFFFEFFFFF7F2EBDDC4A9D9BCA1F3ECE5
          FAF5ECF2ECE0FBFEFBF8FEFDFDFFFDFFFFFFE0D5CDB69C87DFC8B6CFB3A0FEFE
          FEFCFEFDF9FDFCFFFFFFC7A6959F5E37C39177F2EDED9F6142944A2CE3CEC5FF
          FFFFB28D7AB69989FFFFFFFDFDFFFCFFFDFFFFFAFDFFFDFEFDFFFFFFFFFDFEFD
          FBFDFCFDFBF6B59D53E6E0C7FDFEFBC9A662A87600E6DEC7D6C7A1CDB36DBF9A
          62FAF8EEFFFFFFFCFFFDFFFFFFFBFAEFBAAA7DE2D9CAA97F3EFFFFFFFDFEFEFE
          FFFEFFFFFFFFFFFFF8FFFFFCFEFCFFFFFFEFEAE2DBCBADFBFAF6FFFFFFE8DAC8
          CAAC88F9F6F3FCFFFFFCFEFFFFFFFFFFFFFFFFFFFFFFFFFFD4C6B6E8E5DEFCFE
          FEFEFEFCFEFCFFFFFFFFE0D5CDB79C86E0C9B7D1B4A1FEFEFEFCFEFDFAFEF9FC
          FDFDFFFFFFCFBDA9C4A995F7EEE88E3D26C0876D94522BC5A290DDCCC4B48371
          EBD9D6FEFFFFF8FDFEFFFEFEFEFFFFFDFEFEFFFFFFFAFEFFFBFFFFD9C89ADECF
          9CEFEACFB79744C49C44CEA957BFA061F9FAEDBFAB70FEFFF8FEFFFCFEFEFFFC
          FEFDFEFFFFFBFAEFBAAB7DE3DACAAB813EFFFFFFFCFDFEFEFEFEF7F2EDDBC6A5
          F5F1E9FEFFFFD6CBB0C9A874A67431F4EFE8FFFFFFE8DAC9CAAD88F9F6F3FFFF
          FFF1E9E4D6C5ACD4C8ABD1C8AFD4C8B184491BD2BEA6FEFFFFFEFEFDFFFEFFFF
          FFFFE1D5CDB79E86E0CAB6D2B6A0FEFFFFFDFFFFFEFDFDFEFBFEFFFFFFC2A89E
          CCBAABBD9883AA715FAD856FAE7C66C39D91B9947B8E4B34AB8679FFFFFFFBFD
          FFFFFDFFFCFFFEFBFFFDFFFFFFFEFFFFFEFFFBA98B30C3AA61CDBA75DCC87EC5
          A64FCFB162B79741EAE3D1BC9E5DF8F5F0FDFEFEFEFEFFFCFEFDFFFFFFFBFAEF
          BBAA7CE3DAC9AC813EFFFFFFFCFDFCFFFFFFFBF9F2AE8342C4A575E4D4B3A270
          2FD1B380B18448F6F1E9FFFFFFE8DAC8CAAD89F8F6F3FFFFFFF0E5D5A16F309E
          6B2CA06E2EAD76359A521ADCC9B5FEFFFFFDFDFCFFFFFEFFFFFFE1D5CDB89E86
          E0CAB7D1B6A1FEFFFEFDFFFEFEFEFFFEFBFFFFFFFFC7B0A0A3664BBE9881C69F
          829B5F45C7A392AF8C77E7DBCED3BCB5E5D5CCFCFEFBFDFEFEFFFEFDFCFFFFFD
          FDFFFFFFFFFFFFFFF4F0E4D6CA90ECEACFE2D4B2BFA464D5BB76BA9C43DDD097
          CAB37DB2862DFBF7F3FEFDFFFEFEFFFEFEFEFFFFFFFFFFFEBFAF80E3DAC8AC83
          3EFFFFFFFDFFFEFEFEFEFFFFFFE8DCC6AA7C2A9B5F05D9C49EDBC8AFB07F39F8
          F2E8FFFFFFE8DAC7CCAE86F9F6F2FBFFFFFFFEFDB8956DBF9565C09B6ECAAC7F
          AD7E57DDC9B5FFFFFFFBFEFAFDFFFDFFFFFFE1D6CEB89E86E0C9B4DABEAAFFFF
          FFFBFEFCF9FFFDFDFFFCFFFFFFCDB6AA9C6A4CCCB496AB8870E8E0DDE2D7D0DB
          C5BA9E6E58FBF8F1FFFFFFFCFCFAFBFEF9FEFFFDFDFEFFFEFDFFFFFFFFFDFEFE
          FEFDFBFDFFFFE3D8BAC0A053F7EFDBE1DFCDEFE7C8BCA45DDCCEA0C29F59FBF8
          F5FBFDFEFEFEFEFFFEFEF9F8F1D5CBADB39F64E6DFCDAD853EFFFFFFFDFFFDFF
          FDFFFFFFFFFFFFFFC09A60A25D0CFFFFFFDAC6ACAF7E37F7F1E7FFFFFFE8DBC7
          CCAF87FAF6F3FCFFFFFFFFFFC2AA8EC5A982C29F74CCB083AC875CB28E72F1ED
          E8FDFEFCFBFEFFFFFFFFE1D6CFB89E87E5D0BAB89174E1D9CFFCFDFCFCFDFFFF
          FFFCFFFFFFFDF9F6FBF4F09B6C54FEFAF5B99884925432FFFFFFDAC3B49E705B
          F9F5F3F8FEFCFDFDFBFFFEFFFEFEFFFBFFFDFFFFFFFCFFFCFCFDFDFAF5E3B79B
          46F2EDDEEBE5D79E7D13F0EBD4DFD1A7C5B17BFFFFF6FCFEFEF9FDFDFFFEFCFF
          FFFFE6DEBEA2812FB5A35FE7E1D0AD853FFFFFFFFDFFFDFFFDFFFFFEFBFAF5E4
          C6A060B87F2FF5EED9DAC49DAF813EF6F2EAFFFFFFE8DBC6CAB086F9F7F4FEFF
          FEFEFDF9F1F0E1F5F7ECBB9667C9AF80B5906191572AE8E2D6FBFFFFFDFFFCFF
          FFFFE0D6CDB79F84E6D4C2AA754FA77F50FFFFFFF9FCFFFFFFFFFDFDFEFFFFFF
          C39E8BD4BBAAE3DACEA88368BF9985C59C8EFFFFFFB18C78C9B2A7FEFFFFF9FE
          FDFBFEFFFFFFFDFEFFFEFFFFFFFDFFFDFEFFFFCFC082DDD0A3FFFFFBB9A85BD8
          C893B9A462FFFFF8BBA565E7E1CDFFFFFFFEFBFFFEFDFEFFFFFFE6DCBECDAE6F
          CEC393E2DACAAF873FFFFFFFFDFFFDFFFFFFFCFCF9C6B187A36B0BA66704B294
          5CCCB37FB18640F7F4EDFFFFFFE9DDC9D1B58BFAF8F4FFFFFFECE7E2AB8A5DA0
          7941976129CFBE9AA67A4FD9C4A8FFFFFFFCFEFDFFFFF9FFFFFFE1D6CEB8A085
          DFCCB7E2B899BC8E5FFFFFFFFDFCFEFDFEFDFCFEFFFFFFFEAA8B6AE1D5B9AF82
          65CDAA95DAC4B3AA7860D1BCABD5C6BAB9987FFDFAF8FCFFFBFBFEFFFEFEFDFC
          FFFEFFFFFFFFFDFFFEFEFDBA9F4DFEFCF0D5BD81CEBA70E1DEBBD6BE77D7B97B
          D6C88ED7CA98FDFEFBFEFDFDFCFFFEFFFFFFE4DCBDBFA967CBBD8FE3DACCAF87
          3FFFFFFFFDFFFDFFFDFFFEFFFDF4F2EEE0D3B9DCC19AF1EDE7FCF8F3F6F0E3EA
          E4D8D2C2A1BF9B5DB28139BC996CCDB790E6D8C3E9E0D6F2ECDCF3ECDCF9FAF4
          F0EBE1F3F6F6FAFCFEFCFEFBFDFFFEFFFFFFE1D7CEB9A089E5CEB6D3AE93B089
          65FFFFFFFDFEFEFAFFFCFFFFFFF4E9E1AD7050A46944AE6A42B78D77C6A58BA5
          744EA36E53BE8F72B68A69EBE5E0FFFFFEFDFFFFFEFFFEFEFDFEFFFFFFFFFFFF
          EDE9D3CAAF5FD4C374CBAB4CC2AC5ACFC182C1AA5AC6A436C4A144BEA258FBFB
          F8FFFEFCFDFEFEFFFFFFE8E1C5B69541C3AB66E6DFCFB08740FFFFFFFDFFFDFF
          FDFFFEFFFEF9FFFEFAFFFFFDFFFFFEFFFFF1EADEC2AD82A78750CEB895EDE6D3
          FDF7EFF2EBDDD0BFA0B18854B99C6FE7DDCFFFFFFFFBFDFFFFFFFFFEFEFFFFFE
          F8FBFDFEFDFDFFFFFFFFE2D7CEB8A088EAD5BCBD8759B58965FFFFFFFCFFFEFC
          FFFEFFFEFEEAE2DDCEB39BB78961BE9C86F0ECE9E5DDD1DECBBCAC7A5FC8A48E
          8B5946EBE4E1FEFFFFF9FEFFFBFFFEFBFFFEFFFFFFFFFFFFE0DABBBAA145D0C0
          6AC8AC54EDE5C8DAD2C0FEFFF2C4B274D1BC69DECEA9FCFCFBFEFDFEFEFEFDFF
          FEFFFBF7F2DDCA9FB7A064E7E0CFAE8B3FFFFFFFFCFFFDFEFEFFFFFFFCFBFEFC
          FAFAFEFEFEFFEEE5CEB28D4ECEBB9BFFFFFFFFFFFFFBFFFFFDFFFFFFFFFFFFFF
          FFFFFFFFD9C7B0AC864DDECBB5FFFFFFF8FEFCFEFEFFFFFFF9FCFEFFFBFFFDFF
          FFFFE3D7CEBAA088E9D4BBB8906AEAD8C8FEFEFEFBFEFEFDFDFDFEFEFBFFFFFF
          DDCEBBB48D6CFFFFFFAE765FA26342FFFFFEC4AA98BDA490FBFCFCF8F6F4FAFF
          FBFEFDFFFFFDFFFFFFFDFFFFFFFDFEFFF5F5E9F4EEDAD6C88CDACE9EFFFFFFB6
          8D27D5BF86FBF9F6BEA55BF0EAD0FFFFFFFBFCFBFEFFFFFDFFFDFFFFFFFFFFFF
          C2B57CE5DEC9AA8B40FFFFFFFFFFFFFFFFFFFEFFFFFAFFFEFEFFFFFBF9ECAD89
          46E9DEC7FFFFFFFEFFFEFDFEFBFBFCFCFCFEFEFBFDFFFEFFFFFDFFFEFFFFFFED
          E7DBAD854EDED3C1FFFFFFFFFFFFFDFFFFFEFFFFFFFFFEFFFFFFE2D8D0B9A38F
          E5CFB6DCC2A8FFFFFFFDFBFCFDFFFAFBFEFEFFFFFEFAF4EEA78164E6DDD2C6A1
          86A25F2B9B5221E5CEBBF2EFEDAB8263F5ECE4FFFFFFF8FEF9FBFFFFFFFDFEFF
          FFFCFFFFFFFDFEFEFCFEFFFCFAF4C0A652FFFFFFDAC794BA941AB49427DAC797
          EAE8CDC2B062FDFCF8FEFEFEFDFFFFFBFFFCFAFDFEFEFEFDBCAC78CBB76EAB89
          2FF7F5EDF8F8F2F9F7F3F7F4EBF7F3EAF9F6EFB89F62DDCEA7FFFFFFFFFFFFF9
          FFFFFDFEF9FDFDF9FCFEFFFFFFFFF7F4F0F5F3EEF6F4F0FFFDFDE0D3C0B39059
          F6F1E9F6F2ECF7F4EFFBF9F4F6F1EBF7F2ECDED3C5B38C5AB18957DAC7B3FEFF
          FFFAFDFDFDFFFCFFFDFEFFFFFFD7BCACC19067BC9A7EA26437C19981B98D6997
          5F36FAF6F5C8AA90C6B2A3FFFFFFFAFCFDFDFFFDFFFFFBFEFFFDFFFFFFFDFEFE
          FEFEFFEFE4C6D8C482F6F4EDC1A03FD3BD66DBC76EB79428E0D695B9912CE7E3
          BEFCFFFFFCFFFFFDFEFEFDFEFFFBFEFEFFFFFFD0B888B9913DCFBB7EC5A754BC
          9D50C6A967C9AD68C3A358B79855FFFFFFD8C19CD6BF95FFFFFFFCFEFBFAFDFE
          FFFFFFE2D3B0A6712DA77327AC712BC99C6FFFFFFFCDAE82AE7C3FC1A26DB893
          5DAF8648BFA072BE9D6BB9925B9D6931DFD1BBFFFFFFFDFEFDFDFFFDFBFFFEFD
          FFFEFDFFFFD3C2A5996944BC9871CAA47B925846AA7E5BD1BDABB2896EB79A83
          C2AC9AFFFFFFFDFBFEFEFFFCFFFEFDFDFEFFFFFFFFFDFFFCFFFFFFD7CDA2DED9
          A3C4B36DEAE29DB8A23DCDB253D4BE6EC7A955D7BD75E1D7B0FFFFFFFAFFFEFE
          FFFFFEFDFDF8FEFEF9FBFFFEFFFFFDF9F0EFE7CDB5963FD5C38EF0E8D7F6F1E0
          C5AA6EE2D5B0DFCEAAA56906A56500D9BC90FFFFFFFFFFFFE0D2ADA6670BAA64
          00AE6900AA5F00B2823EFFFFFFDBCAB0C5A571F2EBDAE3D4BCA2773ED6C2A1F0
          E9DBEAE1D1F8F9F2FFFFFFFBFDFEFFFEFCFFFEFEFFFDFFF8FDFFFBFFFFFFFFF9
          D6B694B28E68DAD2C1FBFDEBBEA187C8AE98D4BAA68A4E25C3AC94FFFFFFFEFC
          FEFFFFFFFCFFFFFEFDFFFFFFFFFBFDFFFFFFFFCDC181B79C2BE2D8A3D1C693D6
          CC92EDEACFE7E0D3D1C186CABA6EFEFDFDFFFFFFF9FCFEFBFEFCFDFEF8FBFEFF
          FCFDFAFCFFFFFAF8F4C1A769D6C7A2FFFFFFFFFFFFEBE1CFAC7E2AE9DEB9AA79
          1AB06E00B57203A56804CEB988E1D4AEA5680EAB6601AD6E05AA6B09AB6500B7
          8A42FFFFFFEBDFCBC3AF85F8F8F7FFFFFFF0EADFAF8E60EDE1D0FFFFFFFFFFFF
          FCFEF9FCFEFDFEFEFEFEFEFCFBFEFCFCFDFFFFFFFFCAA98AB39273FEFCF6C0A1
          85AA7D62FFFFFD9F7654F6EFE4D8C6BDE3D7CCFDFFFFFAFEFDFFFEFFFCFFFEFE
          FFFDFFFFFFFBFFFDFDFFFFE1D9AEE9DEB0EEE6D3C9B46EF8F5E7C6AC5CD3C17E
          F6F4EDD6C796C2AD69FDFCFAFAFCFDFBFEFAFEFDFBFAFFFBFEFEFFFCF9F4BEA3
          51CCB672F4EFE3FAF5EEE6DBC5BEA15EC39C50F2EBD2E7DABBA6730CB16F00B2
          7202A86D05AA720BB06902AD6D00AB6800B16D0AAB6601B58B43FEFFFFF8EFDF
          CAAC83F1ECE7FCFFFFFFFFFFF3EBD9AA854DEADFCAFFFFFFFDFCFAFDFFFBFAFF
          FFFFFEFEFDFDFAFEFEFEDACBB5A27D59F3ECE6B79B79B0916ABF9874EEE5DED6
          C0ACC5A88BFFFFFFFFFFFFFDFFFFFDFFFEFFFFFFFEFFFFFEFFFEFFFFFFFFFEFE
          FEFBFAFFFDFFFEFFFFDBCD99DBCF99FFFFFFC3A960DECA84D1C26DEDE8CCCBBA
          72D0BD7FFFFEFCF7FCFEFBFCFEFBFFFFFAF8EFC3B066B99E44D0B475CFB57BBD
          933EAF8A31EEEEDBCFB989EBE2C8FFFFFFE6DABAAA7313B06D00B17505B57402
          AC6F00A67010C89A4CAB6702AC6700BB8D40FEFFFFFBF2E4BF9E6EF2EEE5FFFF
          FFFBFBFFFFFFFFF4ECDDA78358E5DBC8FFFFFFF8FEFDFBFDFFFDFEFEF7FDFEF8
          F8F7B08156CC9966A06837BB9068E1D2C6C69F7DD4BCA4FAF7ECAB8768FFFFFF
          FDFDFEFDFDFDFDFDFDFFFFFFFFFFFFFFFFFFFFFFFFFBFFFEFBFEFBFEFCFEF9FF
          FDDDCB81E4D8B4FCF8DDB9AC67E1D7ACC0AC49B1901CD9BC50C0AF57F5F1E4FE
          FEFFFFFDFFFAF8F0C6AF66CCBC81FFFFFFFFFFFFEBE7DCBC9D58E9E0C5FFFFFF
          CDB77EEBE2C7FFFEFFFFFFFFE9D9BBA87414B17200B57000A66F0ADFCDA9EDE6
          CB9F5D00B06B00BC8B43FEFFFFFEF9ECB08945B59665FFFFFEFDFEFEFAFCF9FF
          FFFFF4E8DAA88558E2D6C5FFFFFFFFFFFFFFFFFFFAFEFEFFFFFFCFB495A9743A
          C3A47AD3BEACBE9F869E6B38C5A375F3F1E99D7B61FFFFFFFFFEFEFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFCFFFFFDFDFFFCFFFEFCFCF9D7C883EEE6C5D3
          BF7DD3B244CCBC7DE2DAC8E4D28BBE9B39CEBD7DFBFBF8F9FFFFFBFCF7D0B97B
          D4C08BFFFFFFFFFFFFEAE1CCB79745E6DABEFFFFFFFFFFFAC1AA60E9E2C6FFFF
          FFF9FBFEFFFFFFE9DFBBA36D09A36B0ADAC79FFFFFFFE9D9BEA16000B16C00BE
          8F48FFFFFFF8F1E3CCB280C3A26BB49A6BFFFFFFFCFDFFFAFDFBFEFFFFEFE7DB
          AA8557EBE0CDE8E0C7B0906CFFFFFFDACDB4B29266DBD1C6FFFFFBD1BFADE8E0
          D3C9A47C935A27E1C3AAA98668FFFFFFFEFEFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFEFEFFFDFFFFFEFEFCDBD18FD7CD82CAB646C8B15CE9E5CE
          D6CE96F9F7E6F5F2EAD6C283CAB979F9F7E8CCB669C5AC47F3EFD5F3F2D9EBE3
          B9BDA14FBE9E3BF8F7EDFFFFFED3BD81A67D20F0E9D2FCFFFFFCFDFDFEFEFBFF
          FFFFE6DEBAD4C4A1FFFFFFFFFFFFEDD8B4A26100AE7001B78026D9C79DEEE4CB
          CAB689F4F2E6C9B38CB69F73FDFCFAF9FFFFF8FEFDFFFFFFF7F3EBA77F43AA82
          48D2B893A9814DAB8354E6DBD1EDE0CDAB774CA05714F5E8DADBC5B6C89D7AAD
          743CB3885CFFFFFFFDFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFD
          FEFEFCFCFEFEFFFFFFE2D495AF9524E4D576DACE9AF9F5DDBCA230B79720DBCB
          89EFE8CACBB45DBD9828C5AD60C9B985BFB28EB8A259AE8425EEE5C2D2C07DF6
          F2DDD0BD82D2C188D9BF7FEEE5C7FFFFFFFDFEFEFCFDFDFCFDFFFFFFFFFFFFFF
          FCFEFEFFFFFFE9D7BBA46100AF7409B06B00B07018E3D5B0C8B78EEFEEE8FFFF
          FFC8AC7BBFA06CFFFEFAFBFDFFFFFFFFE4DBC1AA8348F5F1E2F5F2E7B78B54C0
          9562B8966C9A6727B78D599B6125F0DFD1DCD3C7C0B192E6DCC8D6C8B5FEFFFD
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEFFFEFEFEFEFCFEFDFDFF
          FFE6E0C4E4DFB5DCCF92EBE2B4F7F7DBC7A630D9C782B29821CBB45BBE9C1AD8
          C785FFFFFFFFFFFFF4EEDCC7A94CECE3BEFFFFFFD7BF76C3AC5DC7B275FFFFFF
          CEB881ECE3C6FFFFFFFFFFFDFCFFFFFFFEFFFEFEFFFDFEFFFBFEFFFFFFFFE8DA
          BCA36300B77408AD6B00A56A10E1D4AFCAB98EEFECE3FFFFFFFEFEFAC4A578BA
          9F72FFFFFFE4DBCAA37D44EBE0D1FBF8ECA26B2BBE9B62D3B88EC6B188BD925F
          C19C70A97639D1BFA5E3DDD3B5A885F8F8F4FFFFFFF9FFF8FDFFFDFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFEFFFFFCFEFEFFFDFBFEFEFEFAFFFFFFFFD5
          CB87EAE5B9EFE6C6C3A72CC9B157CCB457D6CF91C0A93DC9B160F1EBD4F2EDDE
          CBAD57BF9A3AFFFFFFFFFEF5BE9E39C5AD60FFFFFBFFFFFFCEB97BECE3C7FFFF
          FFFEFFFDFDFFFEFFFDFFFFFFFFFEFEFFFCFDFFFFFFFFE9DBBBA96800B67501B5
          811DD9C27FF1E5C8CCB587F0ECE4FBFFFFFBFFFFFFFFFCCBB286B69357B18B52
          EBE2D4F9F8F0B08F5EDAC0A5A67434C9AD82E2E0D9E7E0CCAB7F4CCFAE7EBC9D
          72DED5CABFAA85FCFBF8FEFBFFFDFEFCFEFFFEFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFEFFFEFEFCFFFFFCFFFDFEFAFEFAFCFFFFEADEA1DDD5A2E4D5AC
          DDCD8ABAAC47F0E8CEE9E1C2F3EFE0F3EBCFC7BB66B7A137ECDFB4CAB972FFFE
          F6CCB676C5B268FFFFFBFFFCFFFFFFFFCEB97BECE3C8FFFFFFFEFFFDFDFFFEFF
          FDFFFFFFFFFEFEFFFCFDFFFFFFFFEADABBA86600B67705B27408BB8938E7D8BA
          D0B78BF0ECE4FCFFFFF8FEFDFDFFFFEFE8CD9E6D1FFAF4E3F9F7EBB08F5EE3D7
          BEFFFFFFECE3D4B3905BA77B3AC6B195DCCBB5D2BEA1B89A69C7A77ED1B596FF
          FFFFFCFDFFFFFEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FCFFFDFDFEFDFFFCFFFBFEFEFDFFFFFBF8DCBCA958E0D285D3CA8DDAD493EEE9
          D4B29536D7C480EDE1B5E7E1CFCEBC64CFB95FCFB85CD1C37EC6AD64FFFFF4FD
          FFFFFEFEFEFFFFFFCEB97AECE4C7FFFFFFFEFFFDFDFFFEFFFDFFFFFFFFFEFFFF
          FBFDFEFFFFFFE9DBB9A56700B67B05B07200B07210E2D5ADCDBB8EF0ECE5FFFF
          FFFCFDF9FFFFFEE6DAC1A88548DDD2C5B89357CCAD78FFFFFFFAFEFEFFFFFFEC
          E3CEA1671DD0AD88FEFDF3B1A07DD8C8A9935416E9D6C3FFFFFFFEFFFCFFFEFD
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFCFFFDFBFFFCFEFD
          FFFEFFFDFDFFFEFEFEFCC5AF4CD4C165D9C874E2D5A1EEEDDDCDC783EFE59CB4
          8E09B6A039BDA047D4BF66C8A020CFC375FFFFFCFAFFFFFEFAFEFBFDFEFFFFFF
          CFBA7AECE4C6FFFFFFFFFFFDFDFEFEFFFEFFFFFFFFFFFFFFFFFFFFFFFFFFEEE3
          CAA56B00B97D00B77A0BB98F41E5DAB7CABB8AEFEDE5FEFFFFFFFEF9FFFDFAFD
          FFFFEDE5CEB18D4ABE9350A16D20CFBA9AFFFFFFF9FCFDFFFFFFEBE2D3AB8856
          DECFA9B09C75EDE6E0D7C4A9FAFBF3FCFEFEFEFDFDFDFFFCFDFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFEFFFFFDFFFFFAFEFEFCFEFBFFFDFCFBFDFEFD
          FFFFF5F2D2D5C16AC1A026E7DCA6F5F2EBCDBF6CC3AE3FCDB24BEADD97EADD9E
          E0D389B89834DAC580FAF9DFFBFFFFFEFCFFFCFFFCFFFFFFD0BB78ECE5C8FFFF
          FFFFFFFCFEFFFFFDFBF4D7CBA1DACD9DDBCDA1DDCEA2D3BB7AAD7100B57600BB
          923DF3EFE0F7EED9CCB47FF1EEE5FFFFFFFBFFFCF9FBFEFCFDFFE0D4BABE9346
          D7C096DCCEBABF9D6ED2BB99FFFFFFFBFDFFFFFFFFE9E2D3A17435B99667FFFF
          FFFFFFFFFFFFFFFAFFFDFCFBFDFBFCFEFEFFFEFCFEFFFEFFFDFEFFFEFEFFFFFF
          FEFFFFFFFFFDFFFEFDFEFEFFFEFEFDFEFDFCFDFDFDFDFEFFFFFFE1D69FCFBE76
          E6E1ACD4CC8DF3F1E5BDA12FCAAD37F1EEC4F2EECFF8F9EBF5F1E0EDE9CBCCB5
          52B79F44F4F2E8FFFFFFFEFEFEFFFFFFD4BB7AEEE4C8FFFFFFFCFFFEFCFFFFFA
          F9E1A8790BBA8304B67F06B67E06B97F04BA7F04B57A00BE9D42FFFFFFF8F3E0
          C7B67BEFEEE4FFFEFFFDFEFBFFFFFFFFFFFFE7E2CBB68C52C6A570D0B683C096
          56A26912D6C099FFFFFFFBFEFFFFFFFFEDE5D3AE8959E5CEAAAE8754D5C6AEFF
          FFFFFDFFFFFDFCFBFFFFFDFCFDFFFEFFFBFDFEFDFDFEFDFEFEFEFFFFFFFEFEFE
          FEFDFCFFFCFEFEFEFEFBFDFEFFFFFFE7E0A6CCBB72FFFFFFFFFFFFCAAF5CF0EA
          C6C6AC3FE9DA96F4F1D4B2922ACAAB33B89A28D0C173D1CC95EFEBD0F9F8F1FF
          FFFFFFFFFFFFFFFFCFBB7FECE4C8FFFFFFFDFFFEFFFFFFFAFADEA17000B67500
          AE7600AB7800B27500AF7500AA6F00BD8F33FEFFFFF7F1E0CBB184F1EDE6FFFF
          FFFFFFFFF0EDE0E1D6BCE0D0B8DDCEB8E8DCBDB4944BC39E65B9791BAD833BD8
          C39FFFFFFFFCFDFAFFFFFFE8D6B89B6526E3CCA6AA8145D7C4AEFAF9F6FFFFFF
          FBFEFEFEFEFCFEFFFEFDFFFEFDFFFDFEFFFEFFFFFFFDFEFEFCFDFAF9FEFEFAFE
          FDFFFFFFE5DA98AD8C01DBCC7BDCCD94DDCB92C19E25D0BB4ECDBC68E3D691FE
          FCF0D3BB59D7BF4DD3C365DBC173DBCF95D1C37DD0C076D4C285D4C495F8F5E5
          D1C087ECE6C9FFFFFFFEFFFFFEFFFFFCFDEFC1A65ACCAA56C8A75AC6A85FC8A6
          59C5A658C6A15AD2B683FFFFFFF7F2E2D1B786F4F1EDE8E1CCD4BD92C7B780BF
          AB6FBF9F6EBDA07ACDB07CAB8330C4A26EAC7B27F7EED3C19D6EC4A77DFFFFFF
          ECE2D8B18B59DFD2C1C0A177A4732AC6A97EB99F7BD7C7B5FFFFFFFEFEFCFBFD
          FDFCFFFFFFFFFEFFFFFDFFFFFFFEFCFFFEFBFDF9FFFDFDFFFFE0D5A4C5B25BE4
          D4A2E1D5A7D8C986B89917DDCE88C6AA54FBF7E4DAC770F7F3E0E7E1A9B5A336
          D0B03FD7BB60E0D6ACEDE7C8EEE6C7E3D7B7D5C374C7A93CCAA538F0E7BDFAFB
          F0F7F9EBF4F6E4F6F6E7FCFCEBFCFDEDFDFCEEFBFBF2FDFDECFDFDEDFCFCF0FA
          FAEFFAF9EBF7EFD1C6AD6EE7DDC0C9A760A46E03DECC9AFEFEF6FFFFFFF5EFDB
          EDEAD7BF9B5CC9A863B8A270FAFAFCC6B089B8904BC1A378BC9868DACBB6C3AD
          84B59463EAE3D2FCFDF8DDCFBEAE8C5BD9CCBEFFFFFFFCFEFDFBFFFFFFFFFFFF
          FFFEFFFFFFFEFEFFFAFCFAFFFFFFE2DAADC3AF52F8F7E5FFFFFFF9F8F2C8B76B
          E2DBA6FEFFFFFBF9F7EAE1B6AE941BEFEABFEEEBD1C9BD77D6C169EEE8C9C4BE
          7BC8BE80C7BD91C9B45FBC9B27B39219D0A641CFAB4FBA972BB89538C6B05FC4
          AA53C5A653C5A951C6AC52BFA755C5AB51C4A652C2A249C3A459BDA35CB28826
          C5A04BD9C48FD4BA7CBE9748A77928B48C38D3B075B5872DD6CAAEE1CEADD9CA
          9EC9B587F3EED5B49966E9DEC5A7792FDECCB2C4AA829D6721FBFBF8FFFFFFCC
          C0A8FFFFFFD6C1A7C5A880FDFFFDFEFFFCFCFFFEFFFFFEFEFEFFFFFFFFFCFEFD
          FBFDFDF8F5E7BCAA4AF8F9E1FFFFFFF9F5E9BFAC51DCD1A0FDFFFFFFFFFFE1DB
          AFC4B45CEAE2ABCAB86AEDE5C5D9CB92D6CA7BEDE9D5E0CE8CDBC473E2DC91BF
          A237E9DDA9FFFFF2FBFBF2E2D9B3CEB059DACB92E2D6ABDAC685CCBB7FB8A147
          D5C38EFBFAF4B59E55B7A159C1B179D0BB7CDFD3A9CDBC85C6AC71E8D8BCEBE6
          D4F8F8F0F6EFD2BEA361D9C294C6AE71F2ECDFD0BC8FD7CA9FC8B178B79656E0
          D1ABB69459D7C39AC9B49BC8B690D4BD96D8BC8FC4A677A8864EFFFFFFE1D2BE
          CDAF81FCFCF9FFFFFBFDFFFFFFFEFFFBFDFFFFFFFFFCFEFFFFFFFFDBD4A0DACD
          8AFFFFFFFBF6E9CEB361DDD3A2FFFFFFFEFFFFE3D8B2BEAD4FF4F0DBFFFFFFD7
          C88FC6AB38D7C997D6C57DEEE9C8F4F1E0C8B566CCBB5EEBE9C5DAD0ABDBCC93
          BEA43EBDAE4CD8C77EC5B467C8B383ECE3C9F1E8AFC9A949E8DDC0FFFFFFD4C0
          8ACAAB4FFBF8D4F2E9D2C4AF8AC7AB69DAC67FB4822CB59130C6A54CD5C197FF
          F4D5BC9135B9A878FFFFFFBC935EF7F2E1B9975BBE9B64FAF8F5CAB28BB7924D
          CBAF7ADACAB2C6B197A16D22A87542F0E6CFFFFFFFCCB38EC8AB86FFFFFFFEFF
          FCFDFFFEFFFEFCFCFFFEFFFFFFFFFDFFFFFFFFCCC68EE2DCB3FAF7EBC9B45BDB
          CC96FFFFFFFFFFFFE6D9B4C3A950F2EDDBFFFFFFFEFDFEFFFFFCCABC67D9D3AE
          E8DEB5D3C67EFAFBFBD2C46DCCB03CEFECDCC3AE4CB09107D3C272D2B752C8B5
          6EF1F0E1FBFAE4D3BF7DC6A44CE9E2D6EFE8D2CAB675F8F6ECDBCDA5BA9A41C9
          B278F6F2D2F5F0D2BEA056C9AA54E4C57CA97007DFD1B1E7DFBFBE9125D2C5AA
          F1E7D4C1A36CFDFDFBF0E9D8F4F1E7FEFFFCFEFFFFC9B080BE9859D8C195CBBA
          A0D8CEBFFFFFFFFFFFFFD9C4A3AF8854EDE6DFFCFEFFF9FDFEFCFFFEFFFFFBFF
          FFFBFFFFFFFCFEFEFAFFFFF3EDCCC9AF51D2BE6EDBD19AFFFFFFFFFFFFE3DBB5
          C2B058F2EDD4FEFFFFFFFDFEFCFEFFF9FFFFFFFFFDF7FAF3FEFEFCBEA653F6F2
          D9F2E39CB6971CF2EFD8FAF7E1BFA62FCBB24DB9931EF6F1C8C6B46FC0A842D6
          C473C4AC5AC6AA50C5AE5DE7DDAABB9C3BC5A959CBB36BE4D696B29037DBCFB4
          DDC69CBFA04DB8943FC7AC71FFFFFFB9A170D3B05DE8DDC1C2AA6AE1D7B5FCFF
          FFFFFFFFFFFFFFFEFFFDEDE8DCBFA771E1D0A7CEBD90F9FCECF2EDDDCFB78DAE
          8A55BA9A68F0EADEFFFFFFFDFEFDFCFEFEFCFEFFFEFEFEFFFFFDFFFFFFFEFDFF
          FDFCFAFFFFFACDB760C9AD49EEE8D3F1EDDBDFD3A3C4AE50EEEBC9FFFFFFF9FC
          FDFCFDFEFCFFFEFCFEFEFFFBFFFDFDFFFFFFFFEEEACABFAC56E5D58BD5C36ECE
          C170FFFFFFDACF92D7C86FE3D9A5D8CB98F3F0E0C1AA49D3BC5ED3BD6EBB982E
          CAB25EE5D9B6BE952EBE9F3FD4BA6DBA982EC8B178FCFAF5C5B276E6DDC8C0A4
          5DF4F4EAEDE3C5C3A56BE1CD97AE8C3AD1BC8BFCFFFEFBFEFEFFFAFCFCFCFDFF
          FFFFDDCA98B58A39B3813CCCAA68BD995CB19163D6C8ACF5F0E0FAFBF9FCFFFF
          FCFDFEFFFFFDFFFEFFFEFDFFFEFCFFFEFDFFFFFFFFFDFEFFFDFDFDFEFEFFFCFE
          FADCC98AC9B86ECBBE73CDBB6CF4F2DDFEFFFFFCFDFDFBFCFCFCFDFDFCFFFEFE
          FDFEFBFDFEF9FEFCFEFDFCFFFFFFE6DDA9BD991AEBE1BACFC68CD8CE90FBFAE7
          CCC079EFECD4B9A64BF8F3E8EFEDD5B79C3CFCF7DBFFFFFFDDD6AFC0A45BEEE4
          CDFFFFFFEEE5C4BEA857FFFFFFE6D8ACCBB57BEDEAD4BFAE6CF1EDDDAC964DF2
          EDD4EADAB0B39B60FBFBF6FEFFFEFBFEFCFBFEF9FDFDFDFDFFFEC5A062B27E1D
          B9862FBB9651EFE6CEFFFFFFFFFFFFFCFFFFF8FBFCFEFDFCFFFFFDFAFDFEFEFF
          FCFDFEFEFDFFFDFEFEFEFFFFFFFCFFFFFDFFFFFFFEFFFCFFFFFFFFFFFCFDF5F8
          F8EAFFFFFFFEFFFFFDFDFEFFFFFEFFFEFEFEFFFFFDFFFDFFFEFFFDFFFDFBFFFE
          FDFEFFFCFEFEFFFFFFEAE4B8EEEDD9FFFFFDCABC6BD6CB8ECFC266EFEACEE5DB
          B6C7B05AFFFEF8E0D7A9C8B977FFFFFFFFFFFFFFFFFFFEFFFFFFFFF7C4AD66ED
          E5CBF3F0D8B69F4FF1ECDCE0D9ABC3A657B6A15AE2DBB4FFFFFFFBFDF7FCFCF8
          FEFFFFFEFEFDFFFFFEFBFFFFF9FEFCF9FAF8CCB485DFCC9CC6AE7DFBF7EEFFFF
          FFFDFFFFFFFEFFFDFFFFFFFEFFFFFFFEFFFFFEFBFEFFFFFFFEFEFFFEFEFFFEFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDFDFDFEFEFFFFFFFFFDFEFFFDFDFD
          FEFEFEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEFCFCFCFD
          FDFFFFFFFCFBFFFCFCFFFDFDF3E0D396B29217E8E0B4FFFFFFDCCF95C5AB5CF0
          E9CAC3AD54FAF5DBFEFEFFFCFCFFFFFFFFE3DEC5CFBD6FEBDEACB39C54E9E3C4
          FFFFFFD1C589BE9C4EEFEAD1FFFFFFFEFDFDF9FCFFFEFFFFFBFBFBFDFDFDFFFF
          FFFFFFFEFDFEFBF9FBFCF3F3EDFAFCF8F8F8EFFFFFFFFEFFFEFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFEFEFEFEFEFEFEFEFEFEFEFEFEFEFEFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFAFEFAFDFEF9FEFBFDFDFBFC
          FCFCFAFFFFFFFFFEF5ECD4F2F2DCFDFEFFFDFFFFEFE3BEBAA859C2A92EDED0A2
          FFFFFFFFFCFEFFFFFFDFD19EB79229C3AE6BF7F5E0FFFFFFFDFCFDFEFCEFFCFD
          FBFDFFFFFEFDFCFDFEFAF9FDFBFFFEFEFDFDFDFFFFFFFFFFFFFFFFFFFEFEFCFD
          FEFCFAFEFFFCFEFFFCFFFFFCFDFDFEFEFEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFCFFFCFEFFFEFDFEFDFFFEFEFFFCFFFBFFFDFBFEFC
          FEFFFFFCFEFFFFFCFEFEFEFBFFFFFFFFFFFBE1DBACDEDCC8FBFFFEFEFFFCFEFF
          FFE7E5CCEAE2C0FFFFFFFCFFFFFCFDFDFEFDFEFDFFFFFEFFFFFDFFFEFEFEFEFC
          FFFEFEFEFEFFFFFFFFFFFFFFFFFFFFFFFFFEFFFFFCFFFEFFFEFCFEFDFCFFFEFB
          FCFFFDFDFDFEFFFEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFAFFFBFFFEFDFFFEFEFDFEFEFEFDFEFFFEFCFDFDFFF9FFFDFEFCFFFDFE
          FBFCFFFEFFFDFFFAFDFFFFFFFFFFFFFFF9FFFEFFFDFEFCFEFFFEFFFFFFFFFFFF
          FBFDF7FFFBFAFEFFFDFEFFFCFEFCFFFDFCFFFEFEFCFEFFFCFFFDFFFEFCFFFFFF
          FFFFFFFFFFFFFFFFFFFEFFFFFDFFFEFFFEFFFDFFFEFDFDFFFBFDFDFEFEFDFFFD
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEFEFFFFFC
          FFFBFFFDF9FFFAFEFFFDFDFFFDFDFFFDFCFFFDFFFCFFFDFEFEFCFFFDFDFEFCFD
          FDFDFAFEFAFAFCFCFEFEFDFFFDFCFBFEFBFCFDFCFBFCFCF8FEFFFCFDFEFFFCFD
          FFFEFBFFFDFFFFFEFCFCFEFEFBFFFDFEFFFFFFFEFFFFFFFFFFFFFFFFFFFFFFFF
          FFFEFFFFFBFFFFFEFFFEFFFFFCFEFFFDFDFFFEFEFFFFFFFFFFFFFFFFFFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF}
        Stretch = True
      end
      object QRLabel12: TQRLabel
        Left = 166
        Top = 56
        Width = 376
        Height = 20
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          52.916666666666670000
          439.208333333333300000
          148.166666666666700000
          994.833333333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = 
          'Management in Thrust  by SEOUL NATIONAL UNIVERSITY DENTAL HOSPIT' +
          'AL'
        Color = clWhite
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 8
      end
      object QRLabel18: TQRLabel
        Left = 277
        Top = 299
        Width = 203
        Height = 20
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          52.916666666666670000
          732.895833333333300000
          791.104166666666700000
          537.104166666666700000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = 'Certificate of Employment'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -17
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 13
      end
    end
  end
end
