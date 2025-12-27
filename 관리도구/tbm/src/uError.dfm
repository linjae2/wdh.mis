object frmError: TfrmError
  Left = 149
  Top = 171
  Width = 484
  Height = 338
  Caption = #50640#47084' '#47700#49884#51648
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = #44404#47548#52404
  Font.Style = []
  FormStyle = fsStayOnTop
  OldCreateOrder = False
  Position = poScreenCenter
  Scaled = False
  Visible = True
  OnClose = FormClose
  OnDestroy = FormDestroy
  PixelsPerInch = 96
  TextHeight = 12
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 476
    Height = 266
    Align = alClient
    BevelInner = bvLowered
    BevelOuter = bvNone
    BorderWidth = 4
    Ctl3D = False
    ParentColor = True
    ParentCtl3D = False
    TabOrder = 0
    object Panel6: TPanel
      Left = 5
      Top = 5
      Width = 466
      Height = 256
      Align = alClient
      BevelOuter = bvNone
      TabOrder = 1
      object Panel7: TPanel
        Left = 0
        Top = 0
        Width = 466
        Height = 137
        Align = alTop
        BevelInner = bvLowered
        BorderWidth = 4
        TabOrder = 0
        object Panel9: TPanel
          Left = 6
          Top = 6
          Width = 454
          Height = 28
          Align = alTop
          Caption = #44592#48376#51221#48372
          TabOrder = 0
        end
        object m_system: TMemo
          Left = 6
          Top = 34
          Width = 454
          Height = 97
          Align = alClient
          BorderStyle = bsNone
          Color = clInfoBk
          Ctl3D = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = 6316287
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = []
          ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
          ParentCtl3D = False
          ParentFont = False
          ReadOnly = True
          ScrollBars = ssVertical
          TabOrder = 1
        end
      end
      object Panel4: TPanel
        Left = 0
        Top = 137
        Width = 466
        Height = 119
        Align = alClient
        BevelInner = bvLowered
        BorderWidth = 4
        TabOrder = 1
        object Panel5: TPanel
          Left = 6
          Top = 6
          Width = 454
          Height = 27
          Align = alTop
          Caption = #50836#52397#49324#54637#48143' '#51089#50629#44284#51221#49444#47749
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clRed
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = []
          ParentFont = False
          TabOrder = 0
        end
        object m_user: TMemo
          Left = 6
          Top = 33
          Width = 454
          Height = 80
          Align = alClient
          BorderStyle = bsNone
          Ctl3D = False
          ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
          ParentCtl3D = False
          ScrollBars = ssVertical
          TabOrder = 1
          OnEnter = m_userEnter
          OnExit = m_userExit
        end
        object st_msg: TStaticText
          Left = 19
          Top = 48
          Width = 378
          Height = 45
          AutoSize = False
          Caption = #50668#44592#47484' '#53364#47533#54616#49888#54980' '#51652#54665#51473#51060#45912' '#51089#50629#44284#51221#44284' '#44592#53440' '#49688#51221#50836#52397#49324#54637#46308#51012' '#44592#49696#54616#50668' '#51452#49884#44592' '#48148#46989#45768#45796'.'
          Color = clWhite
          Font.Charset = DEFAULT_CHARSET
          Font.Color = 4227327
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = []
          ParentColor = False
          ParentFont = False
          TabOrder = 2
          OnClick = st_msgClick
        end
      end
    end
    object Panel8: TPanel
      Left = 321
      Top = 25
      Width = 172
      Height = 134
      BevelInner = bvLowered
      BevelOuter = bvNone
      BorderWidth = 4
      Color = 16768477
      TabOrder = 0
      Visible = False
      object Image1: TImage
        Left = 5
        Top = 5
        Width = 162
        Height = 124
        Align = alClient
        Stretch = True
      end
    end
  end
  object Panel2: TPanel
    Left = 357
    Top = 226
    Width = 488
    Height = 361
    TabOrder = 1
    Visible = False
    object QuickRep1: TQuickRep
      Left = 16
      Top = 19
      Width = 449
      Height = 317
      Frame.Color = clBlack
      Frame.DrawTop = True
      Frame.DrawBottom = True
      Frame.DrawLeft = True
      Frame.DrawRight = True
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
      ReportTitle = #50640#47084#48372#44256#49436
      SnapToGrid = True
      Units = MM
      Zoom = 40
      PrevFormStyle = fsNormal
      PreviewInitialState = wsNormal
      object QRBand1: TQRBand
        Left = 15
        Top = 15
        Width = 419
        Height = 27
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
          178.593750000000000000
          2771.510416666667000000)
        BandType = rbTitle
        object QRSysData1: TQRSysData
          Left = 178
          Top = 7
          Width = 62
          Height = 8
          Frame.Color = clBlack
          Frame.DrawTop = False
          Frame.DrawBottom = True
          Frame.DrawLeft = False
          Frame.DrawRight = False
          Size.Values = (
            52.916666666666660000
            1177.395833333333000000
            46.302083333333340000
            410.104166666666800000)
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
          Transparent = False
          FontSize = 14
        end
      end
      object ChildBand1: TQRChildBand
        Left = 15
        Top = 42
        Width = 419
        Height = 257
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
          1699.947916666667000000
          2771.510416666667000000)
        ParentBand = QRBand1
        object QRImage1: TQRImage
          Left = 136
          Top = 46
          Width = 278
          Height = 207
          Frame.Color = clBlack
          Frame.DrawTop = False
          Frame.DrawBottom = False
          Frame.DrawLeft = False
          Frame.DrawRight = False
          Size.Values = (
            1369.218750000000000000
            899.583333333333400000
            304.270833333333400000
            1838.854166666667000000)
          Stretch = True
        end
        object QRLabel1: TQRLabel
          Left = 5
          Top = 4
          Width = 409
          Height = 35
          Frame.Color = clBlack
          Frame.DrawTop = False
          Frame.DrawBottom = False
          Frame.DrawLeft = False
          Frame.DrawRight = False
          Size.Values = (
            231.510416666666700000
            33.072916666666670000
            26.458333333333330000
            2705.364583333334000000)
          Alignment = taLeftJustify
          AlignToBand = False
          AutoSize = False
          AutoStretch = False
          Caption = 'QRLabel1'
          Color = clWhite
          Transparent = False
          WordWrap = True
          FontSize = 9
        end
        object QRShape1: TQRShape
          Left = 0
          Top = 42
          Width = 419
          Height = 1
          Frame.Color = clBlack
          Frame.DrawTop = False
          Frame.DrawBottom = False
          Frame.DrawLeft = False
          Frame.DrawRight = False
          Size.Values = (
            6.614583333333332000
            0.000000000000000000
            277.812500000000000000
            2771.510416666667000000)
          Shape = qrsHorLine
          VertAdjust = 0
        end
        object QRShape2: TQRShape
          Left = 132
          Top = 42
          Width = 1
          Height = 216
          Frame.Color = clBlack
          Frame.DrawTop = False
          Frame.DrawBottom = False
          Frame.DrawLeft = False
          Frame.DrawRight = False
          Size.Values = (
            1428.750000000000000000
            873.124999999999900000
            277.812500000000000000
            6.614583333333332000)
          Shape = qrsVertLine
          VertAdjust = 0
        end
        object QRLabel2: TQRLabel
          Left = 5
          Top = 67
          Width = 123
          Height = 108
          Frame.Color = clBlack
          Frame.DrawTop = False
          Frame.DrawBottom = False
          Frame.DrawLeft = False
          Frame.DrawRight = False
          Size.Values = (
            714.375000000000000000
            33.072916666666670000
            443.177083333333300000
            813.593750000000100000)
          Alignment = taLeftJustify
          AlignToBand = False
          AutoSize = False
          AutoStretch = False
          Caption = 'QRLabel1'
          Color = clWhite
          Transparent = False
          WordWrap = True
          FontSize = 9
        end
        object QRShape3: TQRShape
          Left = 0
          Top = 62
          Width = 133
          Height = 1
          Frame.Color = clBlack
          Frame.DrawTop = False
          Frame.DrawBottom = False
          Frame.DrawLeft = False
          Frame.DrawRight = False
          Size.Values = (
            6.614583333333332000
            0.000000000000000000
            410.104166666666800000
            879.739583333333500000)
          Shape = qrsHorLine
          VertAdjust = 0
        end
        object QRLabel3: TQRLabel
          Left = 37
          Top = 49
          Width = 69
          Height = 7
          Frame.Color = clBlack
          Frame.DrawTop = False
          Frame.DrawBottom = False
          Frame.DrawLeft = False
          Frame.DrawRight = False
          Size.Values = (
            46.302083333333340000
            244.739583333333400000
            324.114583333333300000
            456.406250000000100000)
          Alignment = taLeftJustify
          AlignToBand = False
          AutoSize = True
          AutoStretch = False
          Caption = #50836#52397#49324#54637#48143' '#50724#47448' '#49444#47749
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
        object QRLabel4: TQRLabel
          Left = 5
          Top = 181
          Width = 123
          Height = 70
          Frame.Color = clBlack
          Frame.DrawTop = False
          Frame.DrawBottom = False
          Frame.DrawLeft = False
          Frame.DrawRight = False
          Size.Values = (
            463.020833333333400000
            33.072916666666670000
            1197.239583333333000000
            813.593750000000100000)
          Alignment = taLeftJustify
          AlignToBand = False
          AutoSize = False
          AutoStretch = False
          Caption = 'QRLabel1'
          Color = clWhite
          Transparent = False
          WordWrap = True
          FontSize = 9
        end
      end
      object QRSysData2: TQRSysData
        Left = 369
        Top = 304
        Width = 63
        Height = 5
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          33.072916666666670000
          2440.781250000000000000
          2010.833333333333000000
          416.718750000000000000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        Color = clWhite
        Data = qrsDateTime
        Text = #52636#47141#51068#49884':'
        Transparent = False
        FontSize = 9
      end
    end
  end
  object Panel3: TPanel
    Left = 0
    Top = 266
    Width = 476
    Height = 45
    Align = alBottom
    TabOrder = 2
    object BitBtn2: TBitBtn
      Left = 129
      Top = 5
      Width = 100
      Height = 35
      Caption = #52636#47141
      TabOrder = 0
      OnClick = BitBtn2Click
    end
    object BitBtn3: TBitBtn
      Left = 230
      Top = 5
      Width = 100
      Height = 35
      Caption = #45803#44592
      TabOrder = 1
      OnClick = BitBtn3Click
    end
    object BitBtn4: TBitBtn
      Left = 6
      Top = 5
      Width = 122
      Height = 35
      Caption = #54868#47732#52897#52432#45236#50857#52636#47141
      TabOrder = 2
      OnClick = BitBtn4Click
    end
  end
end
