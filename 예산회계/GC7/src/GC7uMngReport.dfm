object MngReportF: TMngReportF
  Left = 518
  Top = 137
  Width = 1186
  Height = 828
  Caption = #44288#47532#45824#51109
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  FormStyle = fsMDIChild
  OldCreateOrder = False
  Position = poMainFormCenter
  Scaled = False
  Visible = True
  OnClose = FormClose
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 353
    Height = 790
    Align = alLeft
    BevelOuter = bvNone
    TabOrder = 0
    object Panel2: TPanel
      Left = 0
      Top = 0
      Width = 353
      Height = 57
      Align = alTop
      BevelOuter = bvNone
      TabOrder = 0
      object cbAcctList: TRzComboBox
        Left = 62
        Top = 19
        Width = 124
        Height = 21
        Style = csDropDownList
        Color = clWhite
        Ctl3D = False
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        FlatButtons = True
        FrameColor = 10910033
        FrameVisible = True
        ImeName = 'Microsoft IME 2003'
        ItemHeight = 13
        ParentCtl3D = False
        ParentFont = False
        TabOrder = 0
        TabStop = False
      end
      object RzPanel16: TRzPanel
        Left = 3
        Top = 19
        Width = 57
        Height = 21
        BorderOuter = fsFlat
        Caption = #44228#51221#44284#47785
        Color = 15722985
        FlatColor = 10910033
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        TabOrder = 2
      end
      object RzBitBtnPatRefresh: TRzBitBtn
        Left = 189
        Top = 18
        Width = 80
        Height = 23
        FrameColor = 7617536
        Caption = #51312#54924
        Color = 15791348
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        HotTrack = True
        ParentFont = False
        TabOrder = 1
        TabStop = False
        OnClick = RzBitBtnPatRefreshClick
        Glyph.Data = {
          36060000424D3606000000000000360400002800000020000000100000000100
          08000000000000020000930E0000930E00000001000000000000000000003300
          00006600000099000000CC000000FF0000000033000033330000663300009933
          0000CC330000FF33000000660000336600006666000099660000CC660000FF66
          000000990000339900006699000099990000CC990000FF99000000CC000033CC
          000066CC000099CC0000CCCC0000FFCC000000FF000033FF000066FF000099FF
          0000CCFF0000FFFF000000003300330033006600330099003300CC003300FF00
          330000333300333333006633330099333300CC333300FF333300006633003366
          33006666330099663300CC663300FF6633000099330033993300669933009999
          3300CC993300FF99330000CC330033CC330066CC330099CC3300CCCC3300FFCC
          330000FF330033FF330066FF330099FF3300CCFF3300FFFF3300000066003300
          66006600660099006600CC006600FF0066000033660033336600663366009933
          6600CC336600FF33660000666600336666006666660099666600CC666600FF66
          660000996600339966006699660099996600CC996600FF99660000CC660033CC
          660066CC660099CC6600CCCC6600FFCC660000FF660033FF660066FF660099FF
          6600CCFF6600FFFF660000009900330099006600990099009900CC009900FF00
          990000339900333399006633990099339900CC339900FF339900006699003366
          99006666990099669900CC669900FF6699000099990033999900669999009999
          9900CC999900FF99990000CC990033CC990066CC990099CC9900CCCC9900FFCC
          990000FF990033FF990066FF990099FF9900CCFF9900FFFF99000000CC003300
          CC006600CC009900CC00CC00CC00FF00CC000033CC003333CC006633CC009933
          CC00CC33CC00FF33CC000066CC003366CC006666CC009966CC00CC66CC00FF66
          CC000099CC003399CC006699CC009999CC00CC99CC00FF99CC0000CCCC0033CC
          CC0066CCCC0099CCCC00CCCCCC00FFCCCC0000FFCC0033FFCC0066FFCC0099FF
          CC00CCFFCC00FFFFCC000000FF003300FF006600FF009900FF00CC00FF00FF00
          FF000033FF003333FF006633FF009933FF00CC33FF00FF33FF000066FF003366
          FF006666FF009966FF00CC66FF00FF66FF000099FF003399FF006699FF009999
          FF00CC99FF00FF99FF0000CCFF0033CCFF0066CCFF0099CCFF00CCCCFF00FFCC
          FF0000FFFF0033FFFF0066FFFF0099FFFF00CCFFFF00FFFFFF00000080000080
          000000808000800000008000800080800000C0C0C00080808000191919004C4C
          4C00B2B2B200E5E5E500C8AC2800E0CC6600F2EABF00B59B2400D8E9EC009933
          6600D075A300ECC6D900646F710099A8AC00E2EFF10000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000E8E8E8E8E8E8
          E8E8E8E8E8E8E8E8E8E8E8E8E8E8E8E8E8E8E8E8E8E8E8E8E8E85E5E5E5E5E5E
          5E5E5E5E5E5E5E5E5E5E818181818181818181818181818181815ED7D7D7D7D7
          D7D7D7D7D7D7D7D7D75E81E8E8E8E8E8E8E8E8E8E8E8E8E8E8815ED75E5E5E5E
          D7D7D7D7D7D7D7D7D75E81E881818181E8E8E8E8E8E8E8E8E8815ED75ED7D75E
          D709090909090909D75E81E881E8E881E881818181818181E8815ED75ED7D75E
          D7D7D7D7D7D7D7D7D75E81E881E8E881E8E8E8E8E8E8E8E8E8815ED75E5E5E5E
          D7D7D7D7D7D7D7D7D75E81E881818181E8E8E8E8E8E8E8E8E8815ED7D7D7D7D7
          D7D7D7D7D7D7D7D7D75E81E8E8E8E8E8E8E8E8E8E8E8E8E8E8815ED75E5E5E5E
          D7D7D7D7D7D7D7D7D75E81E881818181E8E8E8E8E8E8E8E8E8815ED75ED7D75E
          D709090909090909D75E81E881E8E881E881818181818181E8815ED75ED7D75E
          D7D7D7D7D7D7D7D7D75E81E881E8E881E8E8E8E8E8E8E8E8E8815ED75E5E5E5E
          D7D7D7D7D7D7D7D7D75E81E881818181E8E8E8E8E8E8E8E8E8815ED7D7D7D7D7
          D7D7D7D7D7D7D7D7D75E81E8E8E8E8E8E8E8E8E8E8E8E8E8E8815ED7D7D7D7D7
          5E5E5E5E5E5E5E5E5E5E81E8E8E8E8E8818181818181818181815ED7D7D7D75E
          5EACACACAC5EE8E8E8E881E8E8E8E88181ACACACAC81E8E8E8E8E85E5E5E5EE8
          E85E5E5E5EE8E8E8E8E8E881818181E8E881818181E8E8E8E8E8}
        NumGlyphs = 2
      end
    end
    object acg_fxasd: TAdvColumnGrid
      Left = 0
      Top = 57
      Width = 353
      Height = 697
      Cursor = crDefault
      Align = alClient
      ColCount = 6
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRangeSelect, goRowSelect]
      ParentFont = False
      ScrollBars = ssBoth
      TabOrder = 1
      OnDblClickCell = acg_fxasdDblClickCell
      ActiveCellFont.Charset = DEFAULT_CHARSET
      ActiveCellFont.Color = clWindowText
      ActiveCellFont.Height = -11
      ActiveCellFont.Name = 'Tahoma'
      ActiveCellFont.Style = [fsBold]
      ColumnHeaders.Strings = (
        ''
        #44288#47532#48264#54840
        ''
        #47932#54408#47749
        #52712#46301#51068
        #44508#44201)
      ControlLook.FixedGradientHoverFrom = clGray
      ControlLook.FixedGradientHoverTo = clWhite
      ControlLook.FixedGradientDownFrom = clGray
      ControlLook.FixedGradientDownTo = clSilver
      ControlLook.DropDownHeader.Font.Charset = DEFAULT_CHARSET
      ControlLook.DropDownHeader.Font.Color = clWindowText
      ControlLook.DropDownHeader.Font.Height = -11
      ControlLook.DropDownHeader.Font.Name = 'Tahoma'
      ControlLook.DropDownHeader.Font.Style = []
      ControlLook.DropDownHeader.Visible = True
      ControlLook.DropDownHeader.Buttons = <>
      ControlLook.DropDownFooter.Font.Charset = DEFAULT_CHARSET
      ControlLook.DropDownFooter.Font.Color = clWindowText
      ControlLook.DropDownFooter.Font.Height = -11
      ControlLook.DropDownFooter.Font.Name = 'MS Sans Serif'
      ControlLook.DropDownFooter.Font.Style = []
      ControlLook.DropDownFooter.Visible = True
      ControlLook.DropDownFooter.Buttons = <>
      Filter = <>
      FilterDropDown.Font.Charset = DEFAULT_CHARSET
      FilterDropDown.Font.Color = clWindowText
      FilterDropDown.Font.Height = -11
      FilterDropDown.Font.Name = 'MS Sans Serif'
      FilterDropDown.Font.Style = []
      FilterDropDownClear = '(All)'
      FixedColWidth = 0
      FixedRowHeight = 22
      FixedFont.Charset = DEFAULT_CHARSET
      FixedFont.Color = clWindowText
      FixedFont.Height = -11
      FixedFont.Name = 'Tahoma'
      FixedFont.Style = [fsBold]
      FloatFormat = '%.2f'
      Look = glStandard
      PrintSettings.DateFormat = 'dd/mm/yyyy'
      PrintSettings.Font.Charset = DEFAULT_CHARSET
      PrintSettings.Font.Color = clWindowText
      PrintSettings.Font.Height = -11
      PrintSettings.Font.Name = 'MS Sans Serif'
      PrintSettings.Font.Style = []
      PrintSettings.FixedFont.Charset = DEFAULT_CHARSET
      PrintSettings.FixedFont.Color = clWindowText
      PrintSettings.FixedFont.Height = -11
      PrintSettings.FixedFont.Name = 'MS Sans Serif'
      PrintSettings.FixedFont.Style = []
      PrintSettings.HeaderFont.Charset = DEFAULT_CHARSET
      PrintSettings.HeaderFont.Color = clWindowText
      PrintSettings.HeaderFont.Height = -11
      PrintSettings.HeaderFont.Name = 'MS Sans Serif'
      PrintSettings.HeaderFont.Style = []
      PrintSettings.FooterFont.Charset = DEFAULT_CHARSET
      PrintSettings.FooterFont.Color = clWindowText
      PrintSettings.FooterFont.Height = -11
      PrintSettings.FooterFont.Name = 'MS Sans Serif'
      PrintSettings.FooterFont.Style = []
      PrintSettings.PageNumSep = '/'
      SearchFooter.Color = clBtnFace
      SearchFooter.FindNextCaption = 'Find &next'
      SearchFooter.FindPrevCaption = 'Find &previous'
      SearchFooter.Font.Charset = DEFAULT_CHARSET
      SearchFooter.Font.Color = clWindowText
      SearchFooter.Font.Height = -11
      SearchFooter.Font.Name = 'MS Sans Serif'
      SearchFooter.Font.Style = []
      SearchFooter.HighLightCaption = 'Highlight'
      SearchFooter.HintClose = 'Close'
      SearchFooter.HintFindNext = 'Find next occurrence'
      SearchFooter.HintFindPrev = 'Find previous occurrence'
      SearchFooter.HintHighlight = 'Highlight occurrences'
      SearchFooter.MatchCaseCaption = 'Match case'
      SelectionColor = clHighlight
      SelectionTextColor = clHighlightText
      Version = '3.1.2.2'
      Columns = <
        item
          AutoMinSize = 0
          AutoMaxSize = 0
          Alignment = taCenter
          Borders = []
          BorderPen.Color = clSilver
          CheckFalse = 'N'
          CheckTrue = 'Y'
          Color = clWindow
          ColumnPopupType = cpFixedCellsRClick
          DropDownCount = 8
          EditLength = 0
          Editor = edNormal
          FilterCaseSensitive = False
          Fixed = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          HeaderAlignment = taLeftJustify
          HeaderFont.Charset = DEFAULT_CHARSET
          HeaderFont.Color = clWindowText
          HeaderFont.Height = -11
          HeaderFont.Name = 'MS Sans Serif'
          HeaderFont.Style = []
          MinSize = 0
          MaxSize = 0
          Password = False
          PrintBorders = [cbTop, cbLeft, cbRight, cbBottom]
          PrintColor = clWhite
          PrintFont.Charset = DEFAULT_CHARSET
          PrintFont.Color = clWindowText
          PrintFont.Height = -11
          PrintFont.Name = 'MS Sans Serif'
          PrintFont.Style = []
          ReadOnly = False
          ShowBands = False
          SortStyle = ssAutomatic
          SpinMax = 0
          SpinMin = 0
          SpinStep = 1
          Tag = 0
          Width = 0
        end
        item
          AutoMinSize = 0
          AutoMaxSize = 0
          Alignment = taCenter
          Borders = []
          BorderPen.Color = clSilver
          CheckFalse = 'N'
          CheckTrue = 'Y'
          Color = clWindow
          ColumnPopupType = cpFixedCellsRClick
          DropDownCount = 8
          EditLength = 0
          Editor = edNormal
          FilterCaseSensitive = False
          Fixed = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          Header = #44288#47532#48264#54840
          HeaderAlignment = taCenter
          HeaderFont.Charset = DEFAULT_CHARSET
          HeaderFont.Color = clWindowText
          HeaderFont.Height = -11
          HeaderFont.Name = 'MS Sans Serif'
          HeaderFont.Style = [fsBold]
          MinSize = 0
          MaxSize = 0
          Password = False
          PrintBorders = [cbTop, cbLeft, cbRight, cbBottom]
          PrintColor = clWhite
          PrintFont.Charset = DEFAULT_CHARSET
          PrintFont.Color = clWindowText
          PrintFont.Height = -11
          PrintFont.Name = 'MS Sans Serif'
          PrintFont.Style = []
          ReadOnly = False
          ShowBands = False
          SortStyle = ssAutomatic
          SpinMax = 0
          SpinMin = 0
          SpinStep = 1
          Tag = 0
          Width = 63
        end
        item
          AutoMinSize = 0
          AutoMaxSize = 0
          Alignment = taCenter
          Borders = []
          BorderPen.Color = clSilver
          CheckFalse = 'N'
          CheckTrue = 'Y'
          Color = clWindow
          ColumnPopupType = cpFixedCellsRClick
          DropDownCount = 8
          EditLength = 0
          Editor = edNormal
          FilterCaseSensitive = False
          Fixed = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          HeaderAlignment = taLeftJustify
          HeaderFont.Charset = DEFAULT_CHARSET
          HeaderFont.Color = clWindowText
          HeaderFont.Height = -11
          HeaderFont.Name = 'MS Sans Serif'
          HeaderFont.Style = []
          MinSize = 0
          MaxSize = 0
          Password = False
          PrintBorders = [cbTop, cbLeft, cbRight, cbBottom]
          PrintColor = clWhite
          PrintFont.Charset = DEFAULT_CHARSET
          PrintFont.Color = clWindowText
          PrintFont.Height = -11
          PrintFont.Name = 'MS Sans Serif'
          PrintFont.Style = []
          ReadOnly = False
          ShowBands = False
          SortStyle = ssAutomatic
          SpinMax = 0
          SpinMin = 0
          SpinStep = 1
          Tag = 0
          Width = 37
        end
        item
          AutoMinSize = 0
          AutoMaxSize = 0
          Alignment = taLeftJustify
          Borders = []
          BorderPen.Color = clSilver
          CheckFalse = 'N'
          CheckTrue = 'Y'
          Color = clWindow
          ColumnPopupType = cpFixedCellsRClick
          DropDownCount = 8
          EditLength = 0
          Editor = edNormal
          FilterCaseSensitive = False
          Fixed = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          Header = #47932#54408#47749
          HeaderAlignment = taCenter
          HeaderFont.Charset = DEFAULT_CHARSET
          HeaderFont.Color = clWindowText
          HeaderFont.Height = -11
          HeaderFont.Name = 'MS Sans Serif'
          HeaderFont.Style = [fsBold]
          MinSize = 0
          MaxSize = 0
          Password = False
          PrintBorders = [cbTop, cbLeft, cbRight, cbBottom]
          PrintColor = clWhite
          PrintFont.Charset = DEFAULT_CHARSET
          PrintFont.Color = clWindowText
          PrintFont.Height = -11
          PrintFont.Name = 'MS Sans Serif'
          PrintFont.Style = []
          ReadOnly = False
          ShowBands = False
          SortStyle = ssAutomatic
          SpinMax = 0
          SpinMin = 0
          SpinStep = 1
          Tag = 0
          Width = 109
        end
        item
          AutoMinSize = 0
          AutoMaxSize = 0
          Alignment = taCenter
          Borders = []
          BorderPen.Color = clSilver
          CheckFalse = 'N'
          CheckTrue = 'Y'
          Color = clWindow
          ColumnPopupType = cpFixedCellsRClick
          DropDownCount = 8
          EditLength = 0
          Editor = edNormal
          FilterCaseSensitive = False
          Fixed = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          Header = #52712#46301#51068
          HeaderAlignment = taCenter
          HeaderFont.Charset = DEFAULT_CHARSET
          HeaderFont.Color = clWindowText
          HeaderFont.Height = -11
          HeaderFont.Name = 'MS Sans Serif'
          HeaderFont.Style = [fsBold]
          MinSize = 0
          MaxSize = 0
          Password = False
          PrintBorders = [cbTop, cbLeft, cbRight, cbBottom]
          PrintColor = clWhite
          PrintFont.Charset = DEFAULT_CHARSET
          PrintFont.Color = clWindowText
          PrintFont.Height = -11
          PrintFont.Name = 'MS Sans Serif'
          PrintFont.Style = []
          ReadOnly = False
          ShowBands = False
          SortStyle = ssAutomatic
          SpinMax = 0
          SpinMin = 0
          SpinStep = 1
          Tag = 0
          Width = 64
        end
        item
          AutoMinSize = 0
          AutoMaxSize = 0
          Alignment = taCenter
          Borders = []
          BorderPen.Color = clSilver
          CheckFalse = 'N'
          CheckTrue = 'Y'
          Color = clWindow
          ColumnPopupType = cpFixedCellsRClick
          DropDownCount = 8
          EditLength = 0
          Editor = edNormal
          FilterCaseSensitive = False
          Fixed = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          Header = #44508#44201
          HeaderAlignment = taCenter
          HeaderFont.Charset = DEFAULT_CHARSET
          HeaderFont.Color = clWindowText
          HeaderFont.Height = -11
          HeaderFont.Name = 'Tahoma'
          HeaderFont.Style = [fsBold]
          MinSize = 0
          MaxSize = 0
          Password = False
          PrintBorders = [cbTop, cbLeft, cbRight, cbBottom]
          PrintColor = clWhite
          PrintFont.Charset = DEFAULT_CHARSET
          PrintFont.Color = clWindowText
          PrintFont.Height = -11
          PrintFont.Name = 'MS Sans Serif'
          PrintFont.Style = []
          ReadOnly = False
          ShowBands = False
          SortStyle = ssAutomatic
          SpinMax = 0
          SpinMin = 0
          SpinStep = 1
          Tag = 0
          Width = 64
        end>
      ColWidths = (
        0
        63
        37
        109
        64
        64)
    end
    object cbAcctNm: TComboBox
      Left = 64
      Top = 20
      Width = 49
      Height = 21
      ItemHeight = 13
      TabOrder = 2
      Text = 'cbAcctNm'
      Visible = False
    end
    object Panel6: TPanel
      Left = 0
      Top = 754
      Width = 353
      Height = 36
      Align = alBottom
      BevelOuter = bvNone
      TabOrder = 3
      DesignSize = (
        353
        36)
      object Button1: TButton
        Left = 727
        Top = 0
        Width = 75
        Height = 25
        Anchors = [akTop, akRight]
        Caption = #51200#51109
        Enabled = False
        TabOrder = 0
        OnClick = btn_saveClick
      end
      object btn_print: TButton
        Left = 248
        Top = 8
        Width = 89
        Height = 25
        Anchors = [akTop, akRight]
        Caption = #44288#47532#45824#51109' '#52636#47141
        TabOrder = 1
        OnClick = btn_printClick
      end
    end
  end
  object Panel3: TPanel
    Left = 353
    Top = 0
    Width = 817
    Height = 790
    Align = alClient
    BevelOuter = bvNone
    TabOrder = 1
    object AdvColumnGrid2: TAdvColumnGrid
      Left = 0
      Top = 169
      Width = 817
      Height = 621
      Cursor = crDefault
      Align = alClient
      ColCount = 7
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      ScrollBars = ssBoth
      TabOrder = 0
      OnCanEditCell = AdvColumnGrid2CanEditCell
      ActiveCellFont.Charset = DEFAULT_CHARSET
      ActiveCellFont.Color = clWindowText
      ActiveCellFont.Height = -11
      ActiveCellFont.Name = 'Tahoma'
      ActiveCellFont.Style = [fsBold]
      ColumnHeaders.Strings = (
        ''
        #51216#44160#51068#51088
        #50696#48169#51216#44160' '#45236#50857
        #51216#44160#44208#44284
        #48708#44256)
      ControlLook.FixedGradientHoverFrom = clGray
      ControlLook.FixedGradientHoverTo = clWhite
      ControlLook.FixedGradientDownFrom = clGray
      ControlLook.FixedGradientDownTo = clSilver
      ControlLook.DropDownHeader.Font.Charset = DEFAULT_CHARSET
      ControlLook.DropDownHeader.Font.Color = clWindowText
      ControlLook.DropDownHeader.Font.Height = -11
      ControlLook.DropDownHeader.Font.Name = 'Tahoma'
      ControlLook.DropDownHeader.Font.Style = []
      ControlLook.DropDownHeader.Visible = True
      ControlLook.DropDownHeader.Buttons = <>
      ControlLook.DropDownFooter.Font.Charset = DEFAULT_CHARSET
      ControlLook.DropDownFooter.Font.Color = clWindowText
      ControlLook.DropDownFooter.Font.Height = -11
      ControlLook.DropDownFooter.Font.Name = 'MS Sans Serif'
      ControlLook.DropDownFooter.Font.Style = []
      ControlLook.DropDownFooter.Visible = True
      ControlLook.DropDownFooter.Buttons = <>
      Filter = <>
      FilterDropDown.Font.Charset = DEFAULT_CHARSET
      FilterDropDown.Font.Color = clWindowText
      FilterDropDown.Font.Height = -11
      FilterDropDown.Font.Name = 'MS Sans Serif'
      FilterDropDown.Font.Style = []
      FilterDropDownClear = '(All)'
      FixedColWidth = 0
      FixedRowHeight = 22
      FixedFont.Charset = DEFAULT_CHARSET
      FixedFont.Color = clWindowText
      FixedFont.Height = -11
      FixedFont.Name = 'Tahoma'
      FixedFont.Style = [fsBold]
      FloatFormat = '%.2f'
      PrintSettings.DateFormat = 'dd/mm/yyyy'
      PrintSettings.Font.Charset = DEFAULT_CHARSET
      PrintSettings.Font.Color = clWindowText
      PrintSettings.Font.Height = -11
      PrintSettings.Font.Name = 'MS Sans Serif'
      PrintSettings.Font.Style = []
      PrintSettings.FixedFont.Charset = DEFAULT_CHARSET
      PrintSettings.FixedFont.Color = clWindowText
      PrintSettings.FixedFont.Height = -11
      PrintSettings.FixedFont.Name = 'MS Sans Serif'
      PrintSettings.FixedFont.Style = []
      PrintSettings.HeaderFont.Charset = DEFAULT_CHARSET
      PrintSettings.HeaderFont.Color = clWindowText
      PrintSettings.HeaderFont.Height = -11
      PrintSettings.HeaderFont.Name = 'MS Sans Serif'
      PrintSettings.HeaderFont.Style = []
      PrintSettings.FooterFont.Charset = DEFAULT_CHARSET
      PrintSettings.FooterFont.Color = clWindowText
      PrintSettings.FooterFont.Height = -11
      PrintSettings.FooterFont.Name = 'MS Sans Serif'
      PrintSettings.FooterFont.Style = []
      PrintSettings.PageNumSep = '/'
      SearchFooter.FindNextCaption = 'Find &next'
      SearchFooter.FindPrevCaption = 'Find &previous'
      SearchFooter.Font.Charset = DEFAULT_CHARSET
      SearchFooter.Font.Color = clWindowText
      SearchFooter.Font.Height = -11
      SearchFooter.Font.Name = 'MS Sans Serif'
      SearchFooter.Font.Style = []
      SearchFooter.HighLightCaption = 'Highlight'
      SearchFooter.HintClose = 'Close'
      SearchFooter.HintFindNext = 'Find next occurrence'
      SearchFooter.HintFindPrev = 'Find previous occurrence'
      SearchFooter.HintHighlight = 'Highlight occurrences'
      SearchFooter.MatchCaseCaption = 'Match case'
      ShowDesignHelper = False
      Version = '3.1.2.2'
      Columns = <
        item
          AutoMinSize = 0
          AutoMaxSize = 0
          Alignment = taLeftJustify
          Borders = []
          BorderPen.Color = clSilver
          CheckFalse = 'N'
          CheckTrue = 'Y'
          Color = clWindow
          ColumnPopupType = cpFixedCellsRClick
          DropDownCount = 8
          EditLength = 0
          Editor = edNormal
          FilterCaseSensitive = False
          Fixed = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          HeaderAlignment = taLeftJustify
          HeaderFont.Charset = DEFAULT_CHARSET
          HeaderFont.Color = clWindowText
          HeaderFont.Height = -11
          HeaderFont.Name = 'MS Sans Serif'
          HeaderFont.Style = []
          MinSize = 0
          MaxSize = 0
          Password = False
          PrintBorders = [cbTop, cbLeft, cbRight, cbBottom]
          PrintColor = clWhite
          PrintFont.Charset = DEFAULT_CHARSET
          PrintFont.Color = clWindowText
          PrintFont.Height = -11
          PrintFont.Name = 'MS Sans Serif'
          PrintFont.Style = []
          ReadOnly = False
          ShowBands = False
          SortStyle = ssAutomatic
          SpinMax = 0
          SpinMin = 0
          SpinStep = 1
          Tag = 0
          Width = 0
        end
        item
          AutoMinSize = 0
          AutoMaxSize = 0
          Alignment = taCenter
          Borders = []
          BorderPen.Color = clSilver
          CheckFalse = 'N'
          CheckTrue = 'Y'
          Color = clWindow
          ColumnPopupType = cpFixedCellsRClick
          DropDownCount = 8
          EditLength = 0
          Editor = edDateEdit
          FilterCaseSensitive = False
          Fixed = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          Header = #51216#44160#51068#51088
          HeaderAlignment = taCenter
          HeaderFont.Charset = DEFAULT_CHARSET
          HeaderFont.Color = clWindowText
          HeaderFont.Height = -11
          HeaderFont.Name = 'MS Sans Serif'
          HeaderFont.Style = [fsBold]
          MinSize = 0
          MaxSize = 0
          Password = False
          PrintBorders = [cbTop, cbLeft, cbRight, cbBottom]
          PrintColor = clWhite
          PrintFont.Charset = DEFAULT_CHARSET
          PrintFont.Color = clWindowText
          PrintFont.Height = -11
          PrintFont.Name = 'MS Sans Serif'
          PrintFont.Style = []
          ReadOnly = False
          ShowBands = False
          SortStyle = ssAutomatic
          SpinMax = 0
          SpinMin = 0
          SpinStep = 1
          Tag = 0
          Width = 83
        end
        item
          AutoMinSize = 0
          AutoMaxSize = 0
          Alignment = taLeftJustify
          Borders = []
          BorderPen.Color = clSilver
          CheckFalse = 'N'
          CheckTrue = 'Y'
          Color = clWindow
          ColumnPopupType = cpFixedCellsRClick
          DropDownCount = 8
          EditLength = 0
          Editor = edNormal
          FilterCaseSensitive = False
          Fixed = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          Header = #50696#48169#51216#44160' '#45236#50857
          HeaderAlignment = taCenter
          HeaderFont.Charset = DEFAULT_CHARSET
          HeaderFont.Color = clWindowText
          HeaderFont.Height = -11
          HeaderFont.Name = 'Tahoma'
          HeaderFont.Style = [fsBold]
          MinSize = 0
          MaxSize = 0
          Password = False
          PrintBorders = [cbTop, cbLeft, cbRight, cbBottom]
          PrintColor = clWhite
          PrintFont.Charset = DEFAULT_CHARSET
          PrintFont.Color = clWindowText
          PrintFont.Height = -11
          PrintFont.Name = 'MS Sans Serif'
          PrintFont.Style = []
          ReadOnly = False
          ShowBands = False
          SortStyle = ssAutomatic
          SpinMax = 0
          SpinMin = 0
          SpinStep = 1
          Tag = 0
          Width = 213
        end
        item
          AutoMinSize = 0
          AutoMaxSize = 0
          Alignment = taLeftJustify
          Borders = []
          BorderPen.Color = clSilver
          CheckFalse = 'N'
          CheckTrue = 'Y'
          Color = clWindow
          ColumnPopupType = cpFixedCellsRClick
          DropDownCount = 8
          EditLength = 0
          Editor = edNormal
          FilterCaseSensitive = False
          Fixed = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          Header = #51216#44160#44208#44284
          HeaderAlignment = taCenter
          HeaderFont.Charset = DEFAULT_CHARSET
          HeaderFont.Color = clWindowText
          HeaderFont.Height = -11
          HeaderFont.Name = 'Tahoma'
          HeaderFont.Style = [fsBold]
          MinSize = 0
          MaxSize = 0
          Password = False
          PrintBorders = [cbTop, cbLeft, cbRight, cbBottom]
          PrintColor = clWhite
          PrintFont.Charset = DEFAULT_CHARSET
          PrintFont.Color = clWindowText
          PrintFont.Height = -11
          PrintFont.Name = 'MS Sans Serif'
          PrintFont.Style = []
          ReadOnly = False
          ShowBands = False
          SortStyle = ssAutomatic
          SpinMax = 0
          SpinMin = 0
          SpinStep = 1
          Tag = 0
          Width = 263
        end
        item
          AutoMinSize = 0
          AutoMaxSize = 0
          Alignment = taLeftJustify
          Borders = []
          BorderPen.Color = clSilver
          CheckFalse = 'N'
          CheckTrue = 'Y'
          Color = clWindow
          ColumnPopupType = cpFixedCellsRClick
          DropDownCount = 8
          EditLength = 0
          Editor = edNormal
          FilterCaseSensitive = False
          Fixed = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          Header = #48708#44256
          HeaderAlignment = taCenter
          HeaderFont.Charset = DEFAULT_CHARSET
          HeaderFont.Color = clWindowText
          HeaderFont.Height = -11
          HeaderFont.Name = 'Tahoma'
          HeaderFont.Style = [fsBold]
          MinSize = 0
          MaxSize = 0
          Password = False
          PrintBorders = [cbTop, cbLeft, cbRight, cbBottom]
          PrintColor = clWhite
          PrintFont.Charset = DEFAULT_CHARSET
          PrintFont.Color = clWindowText
          PrintFont.Height = -11
          PrintFont.Name = 'MS Sans Serif'
          PrintFont.Style = []
          ReadOnly = False
          ShowBands = False
          SortStyle = ssAutomatic
          SpinMax = 0
          SpinMin = 0
          SpinStep = 1
          Tag = 0
          Width = 228
        end
        item
          AutoMinSize = 0
          AutoMaxSize = 0
          Alignment = taLeftJustify
          Borders = []
          BorderPen.Color = clSilver
          CheckFalse = 'N'
          CheckTrue = 'Y'
          Color = clWindow
          ColumnPopupType = cpFixedCellsRClick
          DropDownCount = 8
          EditLength = 0
          Editor = edNormal
          FilterCaseSensitive = False
          Fixed = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          HeaderAlignment = taCenter
          HeaderFont.Charset = DEFAULT_CHARSET
          HeaderFont.Color = clWindowText
          HeaderFont.Height = -11
          HeaderFont.Name = 'Tahoma'
          HeaderFont.Style = []
          MinSize = 0
          MaxSize = 0
          Password = False
          PrintBorders = [cbTop, cbLeft, cbRight, cbBottom]
          PrintColor = clWhite
          PrintFont.Charset = DEFAULT_CHARSET
          PrintFont.Color = clWindowText
          PrintFont.Height = -11
          PrintFont.Name = 'MS Sans Serif'
          PrintFont.Style = []
          ReadOnly = False
          ShowBands = False
          SortStyle = ssAutomatic
          SpinMax = 0
          SpinMin = 0
          SpinStep = 1
          Tag = 0
          Width = 0
        end
        item
          AutoMinSize = 0
          AutoMaxSize = 0
          Alignment = taLeftJustify
          Borders = []
          BorderPen.Color = clSilver
          CheckFalse = 'N'
          CheckTrue = 'Y'
          Color = clWindow
          ColumnPopupType = cpFixedCellsRClick
          DropDownCount = 8
          EditLength = 0
          Editor = edNormal
          FilterCaseSensitive = False
          Fixed = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'Tahoma'
          Font.Style = []
          HeaderAlignment = taCenter
          HeaderFont.Charset = DEFAULT_CHARSET
          HeaderFont.Color = clWindowText
          HeaderFont.Height = -11
          HeaderFont.Name = 'Tahoma'
          HeaderFont.Style = []
          MinSize = 0
          MaxSize = 0
          Password = False
          PrintBorders = [cbTop, cbLeft, cbRight, cbBottom]
          PrintColor = clWhite
          PrintFont.Charset = DEFAULT_CHARSET
          PrintFont.Color = clWindowText
          PrintFont.Height = -11
          PrintFont.Name = 'MS Sans Serif'
          PrintFont.Style = []
          ReadOnly = False
          ShowBands = False
          SortStyle = ssAutomatic
          SpinMax = 0
          SpinMin = 0
          SpinStep = 1
          Tag = 0
          Width = 25
        end>
      ColWidths = (
        0
        83
        213
        263
        228
        0
        25)
    end
    object Panel5: TPanel
      Left = 0
      Top = 0
      Width = 817
      Height = 169
      Align = alTop
      BevelOuter = bvNone
      TabOrder = 1
      object RzPanel9: TRzPanel
        Left = 376
        Top = 20
        Width = 69
        Height = 22
        BorderOuter = fsGroove
        Caption = #44228#51221#44284#47785
        Color = 15328486
        FlatColor = 10910033
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        TabOrder = 0
      end
      object RzPanel8: TRzPanel
        Left = 192
        Top = 20
        Width = 69
        Height = 22
        BorderOuter = fsGroove
        Caption = #49324#50857#48512#49436
        Color = 15328486
        FlatColor = 10910033
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        TabOrder = 1
      end
      object RzPanel7: TRzPanel
        Left = 16
        Top = 20
        Width = 69
        Height = 22
        BorderOuter = fsGroove
        Caption = #44288#47532#48264#54840
        Color = 15328486
        FlatColor = 10910033
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        TabOrder = 2
      end
      object RzPanel6: TRzPanel
        Left = 427
        Top = 100
        Width = 69
        Height = 22
        BorderOuter = fsGroove
        Caption = #50672#46973#52376
        Color = 15328486
        FlatColor = 10910033
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        TabOrder = 3
      end
      object RzPanel5: TRzPanel
        Left = 217
        Top = 100
        Width = 95
        Height = 22
        BorderOuter = fsGroove
        Caption = #46972#48296#48512#52265' '#50976'/'#47924
        Color = 15328486
        FlatColor = 10910033
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        TabOrder = 4
      end
      object RzPanel4: TRzPanel
        Left = 16
        Top = 100
        Width = 69
        Height = 22
        BorderOuter = fsGroove
        Caption = #51116#47932#50948#52824
        Color = 15328486
        FlatColor = 10910033
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        TabOrder = 5
      end
      object RzPanel3: TRzPanel
        Left = 599
        Top = 76
        Width = 89
        Height = 22
        BorderOuter = fsGroove
        Caption = #51032#47308#44592#44592' '#46321#44553
        Color = 15328486
        FlatColor = 10910033
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        TabOrder = 6
      end
      object RzPanel2: TRzPanel
        Left = 427
        Top = 76
        Width = 69
        Height = 22
        BorderOuter = fsGroove
        Caption = #45824#47532#51216
        Color = 15328486
        FlatColor = 10910033
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        TabOrder = 7
      end
      object RzPanel15: TRzPanel
        Left = 599
        Top = 100
        Width = 89
        Height = 22
        BorderOuter = fsGroove
        Caption = #51032#47308#44592#44592' '#44396#48516
        Color = 15328486
        FlatColor = 10910033
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        TabOrder = 8
      end
      object RzPanel14: TRzPanel
        Left = 599
        Top = 51
        Width = 89
        Height = 22
        BorderOuter = fsGroove
        Caption = #47924#49345#48372#51613#44592#44036
        Color = 15328486
        FlatColor = 10910033
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        TabOrder = 9
      end
      object RzPanel13: TRzPanel
        Left = 238
        Top = 76
        Width = 75
        Height = 22
        BorderOuter = fsGroove
        Caption = #52712#46301#44552#50529
        Color = 15328486
        FlatColor = 10910033
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        TabOrder = 10
      end
      object RzPanel12: TRzPanel
        Left = 427
        Top = 52
        Width = 69
        Height = 22
        BorderOuter = fsGroove
        Caption = #52712#46301#44396#48516
        Color = 15328486
        FlatColor = 10910033
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        TabOrder = 11
      end
      object RzPanel11: TRzPanel
        Left = 238
        Top = 52
        Width = 75
        Height = 22
        BorderOuter = fsGroove
        Caption = #52712#46301#51068
        Color = 15328486
        FlatColor = 10910033
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        TabOrder = 12
      end
      object RzPanel10: TRzPanel
        Left = 16
        Top = 52
        Width = 69
        Height = 22
        BorderOuter = fsGroove
        Caption = #51109#48708#47749
        Color = 15328486
        FlatColor = 10910033
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        TabOrder = 13
      end
      object RzPanel1: TRzPanel
        Left = 16
        Top = 76
        Width = 69
        Height = 22
        BorderOuter = fsGroove
        Caption = #44508#44201
        Color = 15328486
        FlatColor = 10910033
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        TabOrder = 14
      end
      object rz_tel: TRzEdit
        Left = 497
        Top = 100
        Width = 100
        Height = 21
        TabStop = False
        AutoSize = False
        Color = clSilver
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        FocusColor = clInfoBk
        FrameColor = 33023
        FrameHotColor = 10910033
        FrameHotStyle = fsFlat
        FrameVisible = True
        ImeName = 'Microsoft IME 2003'
        ParentFont = False
        ReadOnly = True
        ReadOnlyColor = clSilver
        TabOrder = 15
      end
      object rz_loc: TRzEdit
        Left = 86
        Top = 100
        Width = 130
        Height = 21
        TabStop = False
        Text = #51204#49888#47560#52712#49892
        AutoSize = False
        Color = clSilver
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        FocusColor = clInfoBk
        FrameColor = clNone
        FrameHotColor = 10910033
        FrameHotStyle = fsFlat
        FrameVisible = True
        ImeName = 'Microsoft IME 2003'
        ParentFont = False
        ReadOnly = True
        ReadOnlyColor = clSilver
        TabOrder = 16
      end
      object rz_comp: TRzEdit
        Left = 497
        Top = 76
        Width = 100
        Height = 21
        TabStop = False
        Text = '('#51452')'#53076#51060#47700#46300
        AutoSize = False
        Color = clSilver
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        FocusColor = clInfoBk
        FrameColor = clNone
        FrameHotColor = 10910033
        FrameHotStyle = fsFlat
        FrameVisible = True
        ImeName = 'Microsoft IME 2003'
        ParentFont = False
        ReadOnly = True
        ReadOnlyColor = clSilver
        TabOrder = 17
      end
      object rz_acqmon: TRzEdit
        Left = 313
        Top = 77
        Width = 112
        Height = 21
        TabStop = False
        Text = '29,500,000'#50896
        AutoSize = False
        Color = clSilver
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        FocusColor = clInfoBk
        FrameColor = clNone
        FrameHotColor = 10910033
        FrameHotStyle = fsFlat
        FrameVisible = True
        ImeName = 'Microsoft IME 2003'
        ParentFont = False
        ReadOnly = True
        ReadOnlyColor = clSilver
        TabOrder = 18
      end
      object rz_acqsep: TRzEdit
        Left = 497
        Top = 52
        Width = 100
        Height = 21
        TabStop = False
        Text = #51088#48376#48372#51312#44552
        AutoSize = False
        Color = clSilver
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        FocusColor = clInfoBk
        FrameColor = clNone
        FrameHotColor = 10910033
        FrameHotStyle = fsFlat
        FrameVisible = True
        ImeName = 'Microsoft IME 2003'
        ParentFont = False
        ReadOnly = True
        ReadOnlyColor = clSilver
        TabOrder = 19
      end
      object rz_acqdt: TRzEdit
        Left = 313
        Top = 52
        Width = 112
        Height = 20
        TabStop = False
        Text = '2023.12.11'
        AutoSize = False
        Color = clSilver
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        FocusColor = clInfoBk
        FrameColor = clNone
        FrameHotColor = 10910033
        FrameHotStyle = fsFlat
        FrameVisible = True
        ImeName = 'Microsoft IME 2003'
        ParentFont = False
        ReadOnly = True
        ReadOnlyColor = clSilver
        TabOrder = 20
      end
      object rz_equipnm: TRzEdit
        Left = 86
        Top = 52
        Width = 150
        Height = 21
        TabStop = False
        Text = #51204#49888#55137#51077#44032#49828' '#47560#52712#44592
        AutoSize = False
        Color = clSilver
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        FocusColor = clInfoBk
        FrameColor = clNone
        FrameHotColor = 10910033
        FrameHotStyle = fsFlat
        FrameVisible = True
        ImeName = 'Microsoft IME 2003'
        ParentFont = False
        ReadOnly = True
        ReadOnlyColor = clSilver
        TabOrder = 21
      end
      object rz_sz: TRzEdit
        Left = 86
        Top = 76
        Width = 150
        Height = 21
        TabStop = False
        Text = 'S/5 Aespire'
        AutoSize = False
        Color = clSilver
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        FocusColor = clInfoBk
        FrameColor = clNone
        FrameHotColor = 10910033
        FrameHotStyle = fsFlat
        FrameVisible = True
        ImeName = 'Microsoft IME 2003'
        ParentFont = False
        ReadOnly = True
        ReadOnlyColor = clSilver
        TabOrder = 22
      end
      object Panel4: TPanel
        Left = 0
        Top = 133
        Width = 817
        Height = 36
        Align = alBottom
        BevelOuter = bvNone
        TabOrder = 23
        DesignSize = (
          817
          36)
        object btn_add: TButton
          Left = 23
          Top = 0
          Width = 75
          Height = 25
          Caption = #52628#44032
          Enabled = False
          TabOrder = 0
          OnClick = btn_addClick
        end
        object btn_del: TButton
          Left = 101
          Top = 0
          Width = 75
          Height = 25
          Caption = #49325#51228
          Enabled = False
          TabOrder = 1
          OnClick = btn_delClick
        end
        object btn_save: TButton
          Left = 727
          Top = 0
          Width = 75
          Height = 25
          Anchors = [akTop, akRight]
          Caption = #51200#51109
          Enabled = False
          TabOrder = 2
          OnClick = btn_saveClick
        end
      end
      object rz_depart: TRzEdit
        Left = 261
        Top = 20
        Width = 96
        Height = 21
        TabStop = False
        Text = #44036#54840#54016
        AutoSize = False
        Color = clAppWorkSpace
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        FocusColor = clInfoBk
        FrameColor = clSilver
        FrameHotColor = 10910033
        FrameHotStyle = fsFlat
        FrameVisible = True
        ImeName = 'Microsoft IME 2003'
        ParentFont = False
        ReadOnly = True
        ReadOnlyColor = clAppWorkSpace
        TabOrder = 24
      end
      object rz_equip: TRzEdit
        Left = 445
        Top = 20
        Width = 96
        Height = 21
        TabStop = False
        Text = #51032#47308#51109#48708
        AutoSize = False
        Color = clAppWorkSpace
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        FocusColor = clInfoBk
        FrameColor = clSilver
        FrameHotColor = 10910033
        FrameHotStyle = fsFlat
        FrameVisible = True
        ImeName = 'Microsoft IME 2003'
        ParentFont = False
        ReadOnly = True
        ReadOnlyColor = clAppWorkSpace
        TabOrder = 25
      end
      object tx_mgtno: TRzEdit
        Left = 87
        Top = 19
        Width = 96
        Height = 21
        Text = '1234556'
        AutoSize = False
        Color = clWhite
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        FocusColor = clInfoBk
        FrameColor = 33023
        FrameHotColor = 10910033
        FrameHotStyle = fsFlat
        FrameVisible = True
        ImeName = 'Microsoft IME 2003'
        ParentFont = False
        ReadOnlyColor = 16185078
        TabOrder = 26
        OnEnter = tx_mgtnoEnter
        OnExit = tx_mgtnoExit
        OnKeyUp = tx_mgtnoKeyUp
      end
      object rz_assprd: TRzEdit
        Left = 689
        Top = 51
        Width = 100
        Height = 21
        AutoSize = False
        Color = clWhite
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        FocusColor = clInfoBk
        FrameColor = 33023
        FrameHotColor = 10910033
        FrameHotStyle = fsFlat
        FrameVisible = True
        ImeName = 'Microsoft IME 2003'
        ParentFont = False
        ReadOnlyColor = 16185078
        TabOrder = 27
      end
      object rz_medgrd: TRzEdit
        Left = 689
        Top = 76
        Width = 100
        Height = 21
        Text = '3'#46321#44553
        AutoSize = False
        Color = clWhite
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        FocusColor = clInfoBk
        FrameColor = 33023
        FrameHotColor = 10910033
        FrameHotStyle = fsFlat
        FrameVisible = True
        ImeName = 'Microsoft IME 2003'
        ParentFont = False
        ReadOnlyColor = 16185078
        TabOrder = 28
      end
      object rz_rabel: TRzEdit
        Left = 313
        Top = 100
        Width = 112
        Height = 21
        Text = #44256#50948#54744#51032#47308#44592#44592
        AutoSize = False
        Color = clWhite
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        FocusColor = clInfoBk
        FrameColor = 33023
        FrameHotColor = 10910033
        FrameHotStyle = fsFlat
        FrameVisible = True
        ImeName = 'Microsoft IME 2003'
        ParentFont = False
        ReadOnlyColor = 16185078
        TabOrder = 29
      end
      object rz_medsep: TRzEdit
        Left = 689
        Top = 100
        Width = 100
        Height = 21
        Text = 'A06010.01'
        AutoSize = False
        Color = clWhite
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        FocusColor = clInfoBk
        FrameColor = 33023
        FrameHotColor = 10910033
        FrameHotStyle = fsFlat
        FrameVisible = True
        ImeName = 'Microsoft IME 2003'
        ParentFont = False
        ReadOnlyColor = 16185078
        TabOrder = 30
      end
    end
  end
end
