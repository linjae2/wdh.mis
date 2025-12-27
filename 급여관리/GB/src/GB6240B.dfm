object GB6240R: TGB6240R
  Left = 246
  Top = 199
  Width = 987
  Height = 575
  Caption = 'GB6240R-'#53748#51649#44552#51648#44553#47749#49464#49436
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
    Left = 0
    Top = 0
    Width = 1075
    Height = 806
    Frame.Color = clBlack
    Frame.DrawTop = False
    Frame.DrawBottom = False
    Frame.DrawLeft = False
    Frame.DrawRight = False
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
      0.000000000000000000
      2667.000000000000000000
      292.100000000000000000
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
      Top = 88
      Width = 1015
      Height = 115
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
        380.338541666666700000
        3356.901041666667000000)
      BandType = rbPageHeader
      object QRLabel36: TQRLabel
        Left = 5
        Top = 5
        Width = 46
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
          152.135416666666700000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = 'GB6240B'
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
        Left = 9
        Top = 55
        Width = 69
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          29.765625000000000000
          181.901041666666700000
          228.203125000000000000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #54637' '#47785' '#49692' : '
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
      object qrlb_Sequence: TQRLabel
        Left = 69
        Top = 55
        Width = 84
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          228.203125000000000000
          181.901041666666700000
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
      object QRShape2: TQRShape
        Left = 363
        Top = 15
        Width = 292
        Height = 30
        Frame.Color = clBlack
        Frame.DrawTop = True
        Frame.DrawBottom = True
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Frame.Style = psDash
        Size.Values = (
          99.218750000000000000
          1200.546875000000000000
          49.609375000000000000
          965.729166666666700000)
        Pen.Width = 5
        Shape = qrsTopAndBottom
        VertAdjust = 0
      end
      object QRLabel37: TQRLabel
        Left = 493
        Top = 22
        Width = 153
        Height = 16
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          52.916666666666660000
          1630.494791666667000000
          72.760416666666670000
          506.015625000000100000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #53748#51649#44552' '#51648#44553' '#47749#49464#49436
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
      object qrlb_Y_M: TQRLabel
        Left = 373
        Top = 22
        Width = 71
        Height = 16
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          52.916666666666660000
          1233.619791666667000000
          72.760416666666670000
          234.817708333333400000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = True
        Caption = 'grlb_Y_M'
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
      object QRLabel3: TQRLabel
        Left = 2
        Top = 75
        Width = 25
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          6.614583333333333000
          248.046875000000000000
          82.682291666666670000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #49692#48264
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
        Left = 78
        Top = 75
        Width = 50
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          257.968750000000000000
          248.046875000000000000
          165.364583333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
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
      object QRLabel5: TQRLabel
        Left = 139
        Top = 75
        Width = 25
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          459.713541666666700000
          248.046875000000000000
          82.682291666666670000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #51649#44553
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
        Left = 40
        Top = 75
        Width = 25
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          132.291666666666700000
          248.046875000000000000
          82.682291666666670000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #51649#51333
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
        Left = 177
        Top = 75
        Width = 62
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          585.390625000000000000
          248.046875000000000000
          205.052083333333400000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #51077'  '#49324'  '#51068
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
        Left = 239
        Top = 75
        Width = 62
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          790.442708333333400000
          248.046875000000000000
          205.052083333333400000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #53748'  '#49324'  '#51068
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
        Left = 308
        Top = 75
        Width = 73
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          1018.645833333333000000
          248.046875000000000000
          241.432291666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #53748#51649#52649#45817#44552#50529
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
        Left = 476
        Top = 75
        Width = 62
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          1574.270833333333000000
          248.046875000000000000
          205.052083333333400000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #55092#51068'  '#49688#45817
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
        Left = 547
        Top = 75
        Width = 74
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          1809.088541666667000000
          248.046875000000000000
          244.739583333333400000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #45380#50900#52264'  '#49688#45817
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
      object QRLabel13: TQRLabel
        Left = 632
        Top = 75
        Width = 73
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          2090.208333333333000000
          248.046875000000000000
          241.432291666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #49548#46301#49464#51669#49688#50529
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
      object QRLabel14: TQRLabel
        Left = 715
        Top = 75
        Width = 74
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          2364.713541666667000000
          248.046875000000000000
          244.739583333333400000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #51204#54872#44552'('#48376#50896')'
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
      object QRLabel19: TQRLabel
        Left = 78
        Top = 87
        Width = 49
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          257.968750000000000000
          287.734375000000000000
          162.057291666666700000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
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
      object QRLabel20: TQRLabel
        Left = 139
        Top = 87
        Width = 25
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          459.713541666666700000
          287.734375000000000000
          82.682291666666670000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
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
      object QRLabel22: TQRLabel
        Left = 177
        Top = 87
        Width = 86
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          585.390625000000000000
          287.734375000000000000
          284.427083333333400000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #51452#48124' '#46321#47197' '#48264#54840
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
      object QRLabel26: TQRLabel
        Left = 178
        Top = 99
        Width = 87
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          588.697916666666700000
          327.421875000000000000
          287.734375000000000000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #44228'  '#51340'  '#48264'  '#54840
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
      object QRLabel29: TQRLabel
        Left = 307
        Top = 87
        Width = 74
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          1015.338541666667000000
          287.734375000000000000
          244.739583333333400000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #53748' '#51649'  '#49688' '#45817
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
      object QRLabel31: TQRLabel
        Left = 308
        Top = 99
        Width = 73
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          1018.645833333333000000
          327.421875000000000000
          241.432291666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #48372#46972#47588#48512#45812#44552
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
      object QRLabel12: TQRLabel
        Left = 392
        Top = 75
        Width = 73
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          1296.458333333333000000
          248.046875000000000000
          241.432291666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #53748#51649#44553#50668#44552#50529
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
      object QRLabel18: TQRLabel
        Left = 392
        Top = 99
        Width = 73
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          1296.458333333333000000
          327.421875000000000000
          241.432291666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #52509#53748#51649#44553#50668#50529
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
      object QRLabel17: TQRLabel
        Left = 392
        Top = 87
        Width = 73
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          1296.458333333333000000
          287.734375000000000000
          241.432291666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #47749#50696#53748#51649#44552#50529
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
      object QRLabel21: TQRLabel
        Left = 477
        Top = 87
        Width = 61
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          1577.578125000000000000
          287.734375000000000000
          201.744791666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #49884#44036#50808#49688#45817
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
      object QRLabel23: TQRLabel
        Left = 476
        Top = 99
        Width = 62
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          1574.270833333333000000
          327.421875000000000000
          205.052083333333400000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #50556#44540'  '#49688#45817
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
      object QRLabel25: TQRLabel
        Left = 547
        Top = 87
        Width = 74
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          1809.088541666667000000
          287.734375000000000000
          244.739583333333400000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #49345#50668#44552'  '#51648#44553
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
      object QRLabel27: TQRLabel
        Left = 548
        Top = 99
        Width = 73
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          1812.395833333333000000
          327.421875000000000000
          241.432291666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #44060#51064#52509#51648#44553#50529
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
      object QRLabel28: TQRLabel
        Left = 632
        Top = 87
        Width = 73
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          2090.208333333333000000
          287.734375000000000000
          241.432291666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #51452#48124#49464#51669#49688#50529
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
      object QRLabel30: TQRLabel
        Left = 632
        Top = 99
        Width = 73
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          2090.208333333333000000
          327.421875000000000000
          241.432291666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #53748#51649#50672#44552#48372#54744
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
      object QRLabel32: TQRLabel
        Left = 715
        Top = 87
        Width = 74
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          2364.713541666667000000
          287.734375000000000000
          244.739583333333400000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #51204#54872#44552'('#54028#44204')'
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
        Left = 801
        Top = 75
        Width = 61
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          2649.140625000000000000
          248.046875000000000000
          201.744791666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #44553#49885#48708#54872#51077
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
      object QRLabel15: TQRLabel
        Left = 872
        Top = 75
        Width = 61
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          2883.958333333334000000
          248.046875000000000000
          201.744791666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #52292#44428#50517#47448#44552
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
      object QRLabel16: TQRLabel
        Left = 800
        Top = 99
        Width = 62
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          2645.833333333333000000
          327.421875000000000000
          205.052083333333400000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #50900#52264'  '#54872#51077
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
      object QRLabel34: TQRLabel
        Left = 715
        Top = 99
        Width = 74
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          2364.713541666667000000
          327.421875000000000000
          244.739583333333400000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #51032#47308'  '#48372#54744#47308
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
      object QRLabel35: TQRLabel
        Left = 801
        Top = 87
        Width = 61
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          2649.140625000000000000
          287.734375000000000000
          201.744791666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #44368#53685#48708#54872#51077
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
        Top = 112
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
          370.416666666666700000
          3356.901041666667000000)
        Pen.Width = 3
        Shape = qrsHorLine
        VertAdjust = 0
      end
      object QRLabel24: TQRLabel
        Left = 78
        Top = 99
        Width = 49
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          257.968750000000000000
          327.421875000000000000
          162.057291666666700000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #50672#44552#48264#54840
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
      object QRLabel41: TQRLabel
        Left = 2
        Top = 99
        Width = 25
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          6.614583333333333000
          327.421875000000000000
          82.682291666666670000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #45800#48264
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
      object QRLabel33: TQRLabel
        Left = 871
        Top = 99
        Width = 62
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          2880.651041666667000000
          327.421875000000000000
          205.052083333333400000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #44553#50668'  '#54872#51077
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
      object QRLabel42: TQRLabel
        Left = 943
        Top = 99
        Width = 68
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          3118.776041666667000000
          327.421875000000000000
          224.895833333333300000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #49892' '#51077' '#44552' '#50529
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
      object QRLabel43: TQRLabel
        Left = 943
        Top = 75
        Width = 68
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          3118.776041666667000000
          248.046875000000000000
          224.895833333333300000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #49464' '#50529' '#44277' '#51228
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
      object QRLabel44: TQRLabel
        Left = 872
        Top = 87
        Width = 61
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          2883.958333333334000000
          287.734375000000000000
          201.744791666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #44256#50857#48372#54744#47308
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
      object QRLabel38: TQRLabel
        Left = 446
        Top = 55
        Width = 62
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          1475.052083333333000000
          181.901041666666700000
          205.052083333333400000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Caption = #51221#49328#51068#51088' :'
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
      object QRDBText38: TQRDBText
        Left = 511
        Top = 55
        Width = 52
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          1690.026041666667000000
          181.901041666666700000
          171.979166666666700000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Color = clWhite
        DataField = 'ADJMT_DT'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        Mask = '#,###'
        ParentFont = False
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
    end
    object DetailBand1: TQRBand
      Left = 30
      Top = 203
      Width = 1015
      Height = 41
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
        135.598958333333300000
        3356.901041666667000000)
      BandType = rbDetail
      object QRSysData1: TQRSysData
        Left = 0
        Top = 2
        Width = 25
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333330000
          0.000000000000000000
          6.614583333333333000
          82.682291666666670000)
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
      object QRDBText1: TQRDBText
        Left = 43
        Top = 3
        Width = 24
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333330000
          142.213541666666700000
          9.921875000000000000
          79.375000000000000000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'JOBTYPE_CD'
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRDBText2: TQRDBText
        Left = 78
        Top = 3
        Width = 12
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          257.968750000000000000
          9.921875000000000000
          39.687500000000000000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'NM'
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRDBText3: TQRDBText
        Left = 78
        Top = 15
        Width = 12
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          257.968750000000000000
          49.609375000000000000
          39.687500000000000000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'ID'
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRDBText4: TQRDBText
        Left = 177
        Top = 27
        Width = 51
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          585.390625000000000000
          89.296875000000000000
          168.671875000000000000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'PY_BOOK_1'
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRDBText5: TQRDBText
        Left = 144
        Top = 3
        Width = 18
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333330000
          476.250000000000000000
          9.921875000000000000
          59.531250000000000000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'POSRK_CD'
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRDBText6: TQRDBText
        Left = 144
        Top = 15
        Width = 18
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333330000
          476.250000000000000000
          49.609375000000000000
          59.531250000000000000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'PYSTEP'
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRDBText7: TQRDBText
        Left = 177
        Top = 3
        Width = 62
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333330000
          585.390625000000000000
          9.921875000000000000
          205.052083333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'IN_HOSPI_DT'
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRDBText8: TQRDBText
        Left = 177
        Top = 15
        Width = 18
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          585.390625000000000000
          49.609375000000000000
          59.531250000000000000)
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
      object QRDBText9: TQRDBText
        Left = 239
        Top = 3
        Width = 62
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333330000
          790.442708333333300000
          9.921875000000000000
          205.052083333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'RET_DT'
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRDBText10: TQRDBText
        Left = 341
        Top = 15
        Width = 40
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          1127.786458333333000000
          49.609375000000000000
          132.291666666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'RET_ALW'
        Mask = '#,###'
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRDBText11: TQRDBText
        Left = 324
        Top = 3
        Width = 57
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          1071.562500000000000000
          9.921875000000000000
          188.515625000000000000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'RET_MN_DEV'
        Mask = '#,###'
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRDBText13: TQRDBText
        Left = 319
        Top = 27
        Width = 62
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          1055.026041666667000000
          89.296875000000000000
          205.052083333333400000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'BORA_RET_MN'
        Mask = '#,###'
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRDBText14: TQRDBText
        Left = 419
        Top = 3
        Width = 46
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          1385.755208333333000000
          9.921875000000000000
          152.135416666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'RET_MONY'
        Mask = '#,###'
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRDBText15: TQRDBText
        Left = 419
        Top = 15
        Width = 46
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          1385.755208333333000000
          49.609375000000000000
          152.135416666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'HRET_ALW'
        Mask = '#,###'
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRDBText16: TQRDBText
        Left = 408
        Top = 27
        Width = 57
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          1349.375000000000000000
          89.296875000000000000
          188.515625000000000000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'RET_MN_TOT'
        Mask = '#,###'
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRDBText17: TQRDBText
        Left = 497
        Top = 3
        Width = 40
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          1643.723958333333000000
          9.921875000000000000
          132.291666666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'HOLI_PY'
        Mask = '#,###'
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRDBText18: TQRDBText
        Left = 508
        Top = 15
        Width = 29
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          1680.104166666667000000
          49.609375000000000000
          95.911458333333340000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'OT_PY'
        Mask = '#,###'
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRDBText19: TQRDBText
        Left = 503
        Top = 27
        Width = 34
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          1663.567708333333000000
          89.296875000000000000
          112.447916666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'NGT_PY'
        Mask = '#,###'
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRDBText20: TQRDBText
        Left = 592
        Top = 3
        Width = 29
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          1957.916666666667000000
          9.921875000000000000
          95.911458333333340000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'YMVAC'
        Mask = '#,###'
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRDBText21: TQRDBText
        Left = 575
        Top = 15
        Width = 46
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          1901.692708333333000000
          49.609375000000000000
          152.135416666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'B_OTH_PY'
        Mask = '#,###'
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRDBText22: TQRDBText
        Left = 559
        Top = 27
        Width = 62
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          1848.776041666667000000
          89.296875000000000000
          205.052083333333400000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'RET_MN_TOT2'
        Mask = '#,###'
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRDBText23: TQRDBText
        Left = 676
        Top = 3
        Width = 29
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          2235.729166666667000000
          9.921875000000000000
          95.911458333333340000)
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
      object QRDBText24: TQRDBText
        Left = 665
        Top = 15
        Width = 40
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          2199.348958333333000000
          49.609375000000000000
          132.291666666666700000)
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
      object QRDBText25: TQRDBText
        Left = 648
        Top = 27
        Width = 57
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          2143.125000000000000000
          89.296875000000000000
          188.515625000000000000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'RINSU_MONY'
        Mask = '#,###'
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRDBText26: TQRDBText
        Left = 743
        Top = 3
        Width = 46
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          2457.317708333333000000
          9.921875000000000000
          152.135416666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'NPEN_BON'
        Mask = '#,###'
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRDBText27: TQRDBText
        Left = 749
        Top = 15
        Width = 40
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          2477.161458333333000000
          49.609375000000000000
          132.291666666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'NPEN_PA'
        Mask = '#,###'
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRDBText28: TQRDBText
        Left = 893
        Top = 15
        Width = 40
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          2953.411458333334000000
          49.609375000000000000
          132.291666666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'EMP_INS'
        Mask = '#,###'
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRDBText29: TQRDBText
        Left = 797
        Top = 3
        Width = 64
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333330000
          2635.911458333333000000
          9.921875000000000000
          211.666666666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'MEAL_SPRT_RET'
        Mask = '#,###'
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRDBText30: TQRDBText
        Left = 797
        Top = 15
        Width = 64
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333330000
          2635.911458333333000000
          49.609375000000000000
          211.666666666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'TRAF_SPRT_RET'
        Mask = '#,###'
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRDBText31: TQRDBText
        Left = 804
        Top = 27
        Width = 57
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          2659.062500000000000000
          89.296875000000000000
          188.515625000000000000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'NOREST_RET'
        Mask = '#,###'
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRDBText32: TQRDBText
        Left = 899
        Top = 27
        Width = 34
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          2973.255208333334000000
          89.296875000000000000
          112.447916666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'PY_RET'
        Mask = '#,###'
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRDBText33: TQRDBText
        Left = 732
        Top = 27
        Width = 57
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          2420.937500000000000000
          89.296875000000000000
          188.515625000000000000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'CAREINS_MN'
        Mask = '#,###'
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRDBText34: TQRDBText
        Left = 949
        Top = 27
        Width = 62
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          3138.619791666667000000
          89.296875000000000000
          205.052083333333400000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'REAL_RET_MN'
        Mask = '#,###'
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRShape5: TQRShape
        Left = 0
        Top = 41
        Width = 1015
        Height = 1
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          3.307291666666667000
          0.000000000000000000
          135.598958333333300000
          3356.901041666667000000)
        Shape = qrsHorLine
        VertAdjust = 0
      end
      object QRDBText12: TQRDBText
        Left = 78
        Top = 27
        Width = 40
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          257.968750000000000000
          89.296875000000000000
          132.291666666666700000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'RET_PNO'
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRDBText35: TQRDBText
        Left = 3
        Top = 27
        Width = 46
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          9.921875000000000000
          89.296875000000000000
          152.135416666666700000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'RINSU_NO'
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRDBText36: TQRDBText
        Left = 869
        Top = 3
        Width = 64
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333330000
          2874.036458333333000000
          9.921875000000000000
          211.666666666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'CREDIT_ATTMONY'
        Mask = '#,###'
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRDBText37: TQRDBText
        Left = 971
        Top = 3
        Width = 40
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          3211.380208333334000000
          9.921875000000000000
          132.291666666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = True
        AutoStretch = False
        Color = clWhite
        DataSet = CDSet1
        DataField = 'TAX_RET'
        Mask = '#,###'
        Transparent = False
        WordWrap = True
        FontSize = 10
      end
      object QRShape8: TQRShape
        Left = 0
        Top = 40
        Width = 1015
        Height = 1
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          3.307291666666667000
          0.000000000000000000
          132.291666666666700000
          3356.901041666667000000)
        Shape = qrsHorLine
        VertAdjust = 0
      end
    end
    object PageFooterBand1: TQRBand
      Left = 30
      Top = 289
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
      object QRLabel39: TQRLabel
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
    object SummaryBand1: TQRBand
      Left = 30
      Top = 244
      Width = 1015
      Height = 45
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
        148.828125000000000000
        3356.901041666667000000)
      BandType = rbSummary
      object QRShape6: TQRShape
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
      object QRShape7: TQRShape
        Left = 0
        Top = 42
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
          138.906250000000000000
          3356.901041666667000000)
        Pen.Width = 3
        Shape = qrsHorLine
        VertAdjust = 0
      end
      object QRLabel40: TQRLabel
        Left = 85
        Top = 15
        Width = 50
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333340000
          281.119791666666700000
          49.609375000000000000
          165.364583333333300000)
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = True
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
        Left = 288
        Top = 17
        Width = 93
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333330000
          952.500000000000000000
          56.223958333333330000
          307.578125000000000000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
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
        Expression = 'sum(CDSet1.RET_ALW)'
        Mask = '#,###'
        FontSize = 10
      end
      object QRExpr3: TQRExpr
        Left = 384
        Top = 5
        Width = 81
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333330000
          1270.000000000000000000
          16.536458333333330000
          267.890625000000000000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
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
        Expression = 'sum(CDSet1.RET_MONY)'
        Mask = '#,###'
        FontSize = 10
      end
      object QRExpr4: TQRExpr
        Left = 384
        Top = 17
        Width = 81
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333330000
          1270.000000000000000000
          56.223958333333330000
          267.890625000000000000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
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
        Expression = 'sum(CDSet1.HRET_ALW)'
        Mask = '#,###'
        FontSize = 10
      end
      object QRExpr5: TQRExpr
        Left = 469
        Top = 5
        Width = 69
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333330000
          1551.119791666667000000
          16.536458333333330000
          228.203125000000000000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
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
        Expression = 'sum(CDSet1.HOLI_PY)'
        Mask = '#,###'
        FontSize = 10
      end
      object QRExpr6: TQRExpr
        Left = 469
        Top = 17
        Width = 69
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333330000
          1551.119791666667000000
          56.223958333333330000
          228.203125000000000000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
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
        Expression = 'sum(CDSet1.OT_PY)'
        Mask = '#,###'
        FontSize = 10
      end
      object QRExpr7: TQRExpr
        Left = 469
        Top = 29
        Width = 69
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333330000
          1551.119791666667000000
          95.911458333333330000
          228.203125000000000000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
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
        Expression = 'sum(CDSet1.NGT_PY)'
        Mask = '#,###'
        FontSize = 10
      end
      object QRExpr8: TQRExpr
        Left = 539
        Top = 5
        Width = 82
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333330000
          1782.630208333333000000
          16.536458333333330000
          271.197916666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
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
        Expression = 'sum(CDSet1.YMVAC)'
        Mask = '#,###'
        FontSize = 10
      end
      object QRExpr9: TQRExpr
        Left = 539
        Top = 17
        Width = 82
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333330000
          1782.630208333333000000
          56.223958333333330000
          271.197916666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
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
        Expression = 'sum(CDSet1.B_OTH_PY)'
        Mask = '#,###'
        FontSize = 10
      end
      object QRExpr10: TQRExpr
        Left = 631
        Top = 17
        Width = 74
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333330000
          2086.901041666667000000
          56.223958333333330000
          244.739583333333300000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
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
        Expression = 'sum(CDSet1.RES_TAX)'
        Mask = '#,###'
        FontSize = 10
      end
      object QRExpr11: TQRExpr
        Left = 715
        Top = 5
        Width = 74
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333330000
          2364.713541666667000000
          16.536458333333330000
          244.739583333333300000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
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
        Expression = 'sum(CDSet1.NPEN_BON)'
        Mask = '#,###'
        FontSize = 10
      end
      object QRExpr12: TQRExpr
        Left = 715
        Top = 17
        Width = 74
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333330000
          2364.713541666667000000
          56.223958333333330000
          244.739583333333300000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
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
        Expression = 'sum(CDSet1.NPEN_PA)'
        Mask = '#,###'
        FontSize = 10
      end
      object QRExpr13: TQRExpr
        Left = 794
        Top = 29
        Width = 67
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333330000
          2625.989583333333000000
          95.911458333333330000
          221.588541666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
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
        Expression = 'sum(CDSet1.NOREST_RET)'
        Mask = '#,###'
        FontSize = 10
      end
      object QRExpr14: TQRExpr
        Left = 715
        Top = 29
        Width = 74
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333330000
          2364.713541666667000000
          95.911458333333330000
          244.739583333333300000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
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
        Expression = 'sum(CDSet1.CAREINS_MN)'
        Mask = '#,###'
        FontSize = 10
      end
      object QRExpr15: TQRExpr
        Left = 934
        Top = 29
        Width = 77
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333330000
          3089.010416666667000000
          95.911458333333330000
          254.661458333333300000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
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
        Expression = 'sum(CDSet1.REAL_RET_MN)'
        Mask = '#,###'
        FontSize = 10
      end
      object QRExpr2: TQRExpr
        Left = 794
        Top = 17
        Width = 67
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333330000
          2625.989583333333000000
          56.223958333333330000
          221.588541666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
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
        Expression = 'sum(CDSet1.TRAF_SPRT_RET)'
        Mask = '#,###'
        FontSize = 10
      end
      object QRExpr16: TQRExpr
        Left = 794
        Top = 5
        Width = 67
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333330000
          2625.989583333333000000
          16.536458333333330000
          221.588541666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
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
        Expression = 'sum(CDSet1.MEAL_SPRT_RET)'
        Mask = '#,###'
        FontSize = 10
      end
      object QRExpr18: TQRExpr
        Left = 934
        Top = 5
        Width = 77
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333330000
          3089.010416666667000000
          16.536458333333330000
          254.661458333333300000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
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
        Expression = 'sum(CDSet1.TAX_RET)'
        Mask = '#,###'
        FontSize = 10
      end
      object QRExpr19: TQRExpr
        Left = 288
        Top = 5
        Width = 93
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333330000
          952.500000000000000000
          16.536458333333330000
          307.578125000000000000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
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
        Expression = 'sum(CDSet1.RET_MN_DEV)'
        Mask = '#,###'
        FontSize = 10
      end
      object QRExpr20: TQRExpr
        Left = 288
        Top = 29
        Width = 93
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333330000
          952.500000000000000000
          95.911458333333330000
          307.578125000000000000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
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
        Expression = 'sum(CDSet1.BORA_RET_MN)'
        Mask = '#,###'
        FontSize = 10
      end
      object QRExpr21: TQRExpr
        Left = 384
        Top = 29
        Width = 81
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333330000
          1270.000000000000000000
          95.911458333333330000
          267.890625000000000000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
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
        Expression = 'sum(CDSet1.RET_MN_TOT)'
        Mask = '#,###'
        FontSize = 10
      end
      object QRExpr22: TQRExpr
        Left = 539
        Top = 29
        Width = 82
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333330000
          1782.630208333333000000
          95.911458333333330000
          271.197916666666700000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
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
        Expression = 'sum(CDSet1.RET_MN_TOT2)'
        Mask = '#,###'
        FontSize = 10
      end
      object QRExpr23: TQRExpr
        Left = 631
        Top = 5
        Width = 74
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333330000
          2086.901041666667000000
          16.536458333333330000
          244.739583333333300000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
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
        Expression = 'sum(CDSet1.GATAX)'
        Mask = '#,###'
        FontSize = 10
      end
      object QRExpr24: TQRExpr
        Left = 864
        Top = 29
        Width = 69
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333330000
          2857.500000000000000000
          95.911458333333330000
          228.203125000000000000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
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
        Expression = 'sum(CDSet1.PY_RET)'
        Mask = '#,###'
        FontSize = 10
      end
      object QRExpr25: TQRExpr
        Left = 864
        Top = 17
        Width = 69
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333330000
          2857.500000000000000000
          56.223958333333330000
          228.203125000000000000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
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
        Expression = 'sum(CDSet1.EMP_INS)'
        Mask = '#,###'
        FontSize = 10
      end
      object QRExpr26: TQRExpr
        Left = 864
        Top = 5
        Width = 69
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333330000
          2857.500000000000000000
          16.536458333333330000
          228.203125000000000000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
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
        Expression = 'sum(CDSet1.CREDIT_ATTMONY)'
        Mask = '#,###'
        FontSize = 10
      end
      object QRExpr17: TQRExpr
        Left = 631
        Top = 29
        Width = 74
        Height = 11
        Frame.Color = clBlack
        Frame.DrawTop = False
        Frame.DrawBottom = False
        Frame.DrawLeft = False
        Frame.DrawRight = False
        Size.Values = (
          36.380208333333330000
          2086.901041666667000000
          95.911458333333330000
          244.739583333333300000)
        Alignment = taRightJustify
        AlignToBand = False
        AutoSize = False
        AutoStretch = False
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
        Expression = 'sum(CDSet1.RINSU_MONY)'
        Mask = '#,###'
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
      
        '                                          SELECT    A.ID'#9#9#9'/*'#44060#51064#48264 +
        #54840'*/'#9#9#9#9'ID,           '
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
      
        '   '#9#9'     CASE ( CASE A.MID_RET_DT WHEN NULL THEN               ' +
        '      '
      
        '   '#9#9'            '#39'Y'#39' ELSE                                       ' +
        '    '
      
        '   '#9#9'            (CASE A.RET_DT WHEN A.MID_RET_DT THEN '#39'Y'#39' ELSE ' +
        #39'N'#39' END)  '
      
        '   '#9#9'           END )                                           ' +
        '          '
      
        '   '#9#9'     WHEN '#39'Y'#39' THEN A.IN_HOSPI_DT                           ' +
        '        '
      
        '   '#9#9'     ELSE                                                  ' +
        '          '
      
        '   '#9#9'     CONVERT(CHAR,CONVERT(INTEGER,SUBSTRING(A.MID_RET_DT,1,' +
        '4)) + 1)||'#39'0101'#39' END  '
      '   '#9#9'                    '#9#9#9'/*'#51077#49324#51068#51088'*/'#9#9'IN_HOSPI_DT,  '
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
      
        '  '#9#9'     '#9#9#9'/*'#53748#51649#52649#45817#44552'*/                                           ' +
        '    '
      
        '  '#9#9'     ((A.RET_MONY + A.HRET_ALW + A.RET_ALW) -               ' +
        '                     '
      
        '  '#9#9'      (A.RPT_BORA_RET_MONY + A.RPT_BORA_HRET_ALW + A.RPT_BOR' +
        'A_RET_ALW))'#9'RET_MN_DEV, '
      
        '  '#9#9'     '#9#9#9'/*'#48372#46972#47588#48512#45812#44552'*/                                          ' +
        '         '
      
        '  '#9#9'     (A.RPT_BORA_RET_MONY + A.RPT_BORA_HRET_ALW + A.RPT_BORA' +
        '_RET_ALW)'#9'BORA_RET_MN,     '
      '  '#9#9'     '#9#9#9'/*'#52509#53748#51649#44553#50668#50529'*/                                      '
      '  '#9#9'     (A.RET_MONY + A.HRET_ALW + A.RET_ALW)'#9#9#9#9'RET_MN_TOT,   '
      '  '#9#9'     '#9#9#9'/*'#44060#51064#52509#51648#44553#50529'*/                                      '
      
        '  '#9#9'     (A.RET_MONY + A.HRET_ALW + A.RET_ALW +                 ' +
        '              '
      
        '  '#9#9'     (CASE  (CASE A.JOBTYPE1_CD WHEN '#39'3'#39' THEN '#39'Y'#39'           ' +
        '          '
      
        '  '#9#9'                               WHEN '#39'4'#39' THEN '#39'Y'#39'            ' +
        '          '
      
        '  '#9#9'            ELSE   (CASE A.GB WHEN '#39'2'#39' THEN '#39'Y'#39' ELSE '#39'N'#39' END' +
        ')       '
      
        '  '#9#9'            END) WHEN '#39'Y'#39' THEN 0 ELSE A.HOLI_PY + A.OT_PY + ' +
        'A.NGT_PY    '
      
        '  '#9#9'      END) +                                                ' +
        '              '
      '  '#9#9'      A.YMVAC + A.B_OTH_PY)'#9#9#9#9#9#9#9'RET_MN_TOT2,  '
      '  '#9#9'     '#9#9#9'/*'#44277#51228#52509#50529'*/                                          '
      
        '  '#9#9'     (A.GATAX + A.RES_TAX + A.NPEN_BON + A.NPEN_PA + A.CAREI' +
        'NS_MN +       '
      
        '  '#9#9'      A.EMP_INS + A.TAX_RET + A.PY_RET + A.NOREST_RET + A.ME' +
        'AL_SPRT_RET + '
      
        '  '#9#9'      A.TRAF_SPRT_RET + A.CREDIT_ATTMONY + A.RINSU_MONY)'#9#9#9'M' +
        'INUS_MN_TOT, '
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
      '  '#9#9'  WHERE ADJMT_DT LIKE '#39'20040605%'#39'        '
      '  '#9#9'UNION                                                       '
      '  '#9#9'/*'#53748#51649#45236#50669'*/                                                '
      '  '#9#9'SELECT '#39'1'#39#9'GB,                '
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
      '  '#9#9'  WHERE ADJMT_DT LIKE '#39'20040605%'#39') A,   '
      '  '#9#9'(/*'#50672#47568#51221#49328' '#51452#49548'*/                                          '
      '  '#9#9'SELECT  ID,  RTRIM(RTRIM(ADDR2))||'#39' '#39'||      '
      '  '#9#9#9#9'RTRIM(RTRIM(ADDR))'#9#9'ADDR      '
      '  '#9#9'  FROM GBYRADJT                                             '
      '  '#9#9'  WHERE ADJMT_DT LIKE '#39'20040605%'#39') B    '
      '  '#9' WHERE A.ID = B.ID) A       '
      '  WHERE A.ID *= B.ID           '
      '    AND A.ID *= C.ID           ')
    Left = 72
    Top = 56
    object CDSet1Lu_JikJong: TStringField
      FieldKind = fkLookup
      FieldName = 'Lu_JikJong'
      LookupDataSet = GBDMS.CDSet005
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'JOBTYPE_CD'
      Lookup = True
    end
    object CDSet1Lu_JikGub: TStringField
      FieldKind = fkLookup
      FieldName = 'Lu_JikGub'
      LookupDataSet = GBDMS.CDSet007
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'POSRK_CD'
      Lookup = True
    end
    object CDSet1Lu_CostUntNm: TStringField
      FieldKind = fkLookup
      FieldName = 'Lu_CostUntNm'
      LookupDataSet = GBDMS.CDSet098
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'COST_UNT_CD'
      Lookup = True
    end
    object CDSet1ID: TStringField
      FieldName = 'ID'
      Size = 5
    end
    object CDSet1RET_DT: TStringField
      FieldName = 'RET_DT'
      Size = 10
    end
    object CDSet1ADJMT_DT: TStringField
      FieldName = 'ADJMT_DT'
      Size = 10
    end
    object CDSet1MID_RET_DT: TStringField
      FieldName = 'MID_RET_DT'
      Size = 10
    end
    object CDSet1JOBTYPE_CD: TStringField
      FieldName = 'JOBTYPE_CD'
      Size = 4
    end
    object CDSet1NM: TStringField
      FieldName = 'NM'
    end
    object CDSet1SSN: TStringField
      FieldName = 'SSN'
      Size = 13
    end
    object CDSet1JOBTYPE1_CD: TStringField
      FieldName = 'JOBTYPE1_CD'
      Size = 5
    end
    object CDSet1POSRK_CD: TStringField
      FieldName = 'POSRK_CD'
      Size = 4
    end
    object CDSet1COST_UNT_CD: TStringField
      FieldName = 'COST_UNT_CD'
      Size = 5
    end
    object CDSet1CU_DUTY_CD: TStringField
      FieldName = 'CU_DUTY_CD'
      Size = 4
    end
    object CDSet1PYSTEP: TStringField
      FieldName = 'PYSTEP'
      Size = 2
    end
    object CDSet1IN_HOSPI_DT: TStringField
      FieldName = 'IN_HOSPI_DT'
      Size = 34
    end
    object CDSet1TELEPHONE: TStringField
      FieldName = 'TELEPHONE'
    end
    object CDSet1ADDR: TStringField
      FieldName = 'ADDR'
      Size = 151
    end
    object CDSet1RET_RSN: TStringField
      FieldName = 'RET_RSN'
      Size = 100
    end
    object CDSet1RINSU_NO: TStringField
      FieldName = 'RINSU_NO'
      Size = 5
    end
    object CDSet1RET_PNO: TStringField
      FieldName = 'RET_PNO'
      Size = 10
    end
    object CDSet1PY_BOOK_1: TStringField
      FieldName = 'PY_BOOK_1'
    end
    object CDSet1T_WK_DAYS: TIntegerField
      FieldName = 'T_WK_DAYS'
    end
    object CDSet1RET_ALW: TBCDField
      FieldName = 'RET_ALW'
      Precision = 16
      Size = 2
    end
    object CDSet1RET_INCM_D: TBCDField
      FieldName = 'RET_INCM_D'
      Precision = 16
      Size = 2
    end
    object CDSet1RET_INCM_T: TBCDField
      FieldName = 'RET_INCM_T'
      Precision = 16
      Size = 2
    end
    object CDSet1AVR_TAXST: TBCDField
      FieldName = 'AVR_TAXST'
      Precision = 16
      Size = 2
    end
    object CDSet1EXP_WORKAT: TBCDField
      FieldName = 'EXP_WORKAT'
      Precision = 16
      Size = 2
    end
    object CDSet1COMPUT_TAX: TBCDField
      FieldName = 'COMPUT_TAX'
      Precision = 16
      Size = 2
    end
    object CDSet1TAXD: TBCDField
      FieldName = 'TAXD'
      Precision = 16
      Size = 2
    end
    object CDSet1GATAX: TBCDField
      FieldName = 'GATAX'
      Precision = 16
      Size = 2
    end
    object CDSet1RES_TAX: TBCDField
      FieldName = 'RES_TAX'
      Precision = 16
      Size = 2
    end
    object CDSet1DB_MON_CNT: TBCDField
      FieldName = 'DB_MON_CNT'
      Precision = 12
      Size = 0
    end
    object CDSet1PA_MON_CNT: TIntegerField
      FieldName = 'PA_MON_CNT'
    end
    object CDSet1ACCU_MON: TIntegerField
      FieldName = 'ACCU_MON'
    end
    object CDSet1ACCU_YR: TIntegerField
      FieldName = 'ACCU_YR'
    end
    object CDSet1RETMN_APP: TBCDField
      FieldName = 'RETMN_APP'
      Precision = 16
      Size = 2
    end
    object CDSet1YEAR_YN: TStringField
      FieldName = 'YEAR_YN'
      Size = 1
    end
    object CDSet1HRET_YN: TStringField
      FieldName = 'HRET_YN'
      Size = 1
    end
    object CDSet1HRET_ALW: TBCDField
      FieldName = 'HRET_ALW'
      Precision = 16
      Size = 2
    end
    object CDSet1RINSU_MONY: TBCDField
      FieldName = 'RINSU_MONY'
      Precision = 16
      Size = 2
    end
    object CDSet1YMVAC: TBCDField
      FieldName = 'YMVAC'
      Precision = 16
      Size = 2
    end
    object CDSet1AVR_SALARY: TBCDField
      FieldName = 'AVR_SALARY'
      Precision = 16
      Size = 2
    end
    object CDSet1RET_MONY: TBCDField
      FieldName = 'RET_MONY'
      Precision = 16
      Size = 2
    end
    object CDSet1B_OTH_PY: TBCDField
      FieldName = 'B_OTH_PY'
      Precision = 16
      Size = 2
    end
    object CDSet1HOLI_PY: TBCDField
      FieldName = 'HOLI_PY'
      Precision = 16
      Size = 2
    end
    object CDSet1OT_PY: TBCDField
      FieldName = 'OT_PY'
      Precision = 16
      Size = 2
    end
    object CDSet1NGT_PY: TBCDField
      FieldName = 'NGT_PY'
      Precision = 16
      Size = 2
    end
    object CDSet1NPEN_BON: TBCDField
      FieldName = 'NPEN_BON'
      Precision = 16
      Size = 2
    end
    object CDSet1NPEN_PA: TBCDField
      FieldName = 'NPEN_PA'
      Precision = 16
      Size = 2
    end
    object CDSet1MEAL_SPRT_RET: TBCDField
      FieldName = 'MEAL_SPRT_RET'
      Precision = 16
      Size = 2
    end
    object CDSet1TRAF_SPRT_RET: TBCDField
      FieldName = 'TRAF_SPRT_RET'
      Precision = 16
      Size = 2
    end
    object CDSet1NOREST_RET: TBCDField
      FieldName = 'NOREST_RET'
      Precision = 16
      Size = 2
    end
    object CDSet1CAREINS_MN: TBCDField
      FieldName = 'CAREINS_MN'
      Precision = 16
      Size = 2
    end
    object CDSet1PY_RET: TBCDField
      FieldName = 'PY_RET'
      Precision = 16
      Size = 2
    end
    object CDSet1TAX_RET: TBCDField
      FieldName = 'TAX_RET'
      Precision = 16
      Size = 2
    end
    object CDSet1CREDIT_ATTMONY: TBCDField
      FieldName = 'CREDIT_ATTMONY'
      Precision = 16
      Size = 2
    end
    object CDSet1EMP_INS: TBCDField
      FieldName = 'EMP_INS'
      Precision = 16
      Size = 2
    end
    object CDSet1NORMAL_SAL: TBCDField
      FieldName = 'NORMAL_SAL'
      Precision = 16
      Size = 2
    end
    object CDSet1REAL_RET_MN: TBCDField
      FieldName = 'REAL_RET_MN'
      Precision = 17
      Size = 2
    end
    object CDSet1RPT_MINUS_MONY: TBCDField
      FieldName = 'RPT_MINUS_MONY'
      Precision = 16
      Size = 2
    end
    object CDSet1RPT_BORA_RET_MONY: TBCDField
      FieldName = 'RPT_BORA_RET_MONY'
      Precision = 16
      Size = 2
    end
    object CDSet1RPT_BORA_HRET_ALW: TBCDField
      FieldName = 'RPT_BORA_HRET_ALW'
      Precision = 16
      Size = 2
    end
    object CDSet1RPT_BORA_RET_ALW: TBCDField
      FieldName = 'RPT_BORA_RET_ALW'
      Precision = 16
      Size = 2
    end
    object CDSet1RET_MN_DEV: TBCDField
      FieldName = 'RET_MN_DEV'
      Precision = 17
      Size = 2
    end
    object CDSet1BORA_RET_MN: TBCDField
      FieldName = 'BORA_RET_MN'
      Precision = 17
      Size = 2
    end
    object CDSet1RET_MN_TOT: TBCDField
      FieldName = 'RET_MN_TOT'
      Precision = 17
      Size = 2
    end
    object CDSet1RET_MN_TOT2: TBCDField
      FieldName = 'RET_MN_TOT2'
      Precision = 18
      Size = 2
    end
    object CDSet1MINUS_MN_TOT: TBCDField
      FieldName = 'MINUS_MN_TOT'
      Precision = 18
      Size = 2
    end
    object CDSet1EDIT_DT: TStringField
      FieldName = 'EDIT_DT'
      Size = 10
    end
    object CDSet1EDIT_ID: TStringField
      FieldName = 'EDIT_ID'
      Size = 5
    end
  end
end
