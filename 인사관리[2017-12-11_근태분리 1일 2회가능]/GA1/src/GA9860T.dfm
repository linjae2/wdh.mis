object GA9860S: TGA9860S
  Left = 214
  Top = 301
  BorderStyle = bsSingle
  Caption = 'GA9860S-'#51221#54788#50896' '#51064#49604
  ClientHeight = 224
  ClientWidth = 872
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  FormStyle = fsMDIChild
  OldCreateOrder = False
  Position = poDefault
  Visible = True
  OnClose = FormClose
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Panel2: TPanel
    Left = 0
    Top = 0
    Width = 409
    Height = 224
    Align = alLeft
    TabOrder = 0
    object Panel3: TPanel
      Left = 1
      Top = 1
      Width = 407
      Height = 41
      Align = alTop
      Caption = #52636#47141#47932' '#44396#48516
      Color = clMoneyGreen
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
    end
    object Panel5: TPanel
      Left = 56
      Top = 64
      Width = 338
      Height = 41
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 1
      object rb_1: TRadioButton
        Left = 24
        Top = 8
        Width = 217
        Height = 17
        Caption = '*  '#51221#50896' '#48320#44221' '#51060#47141' - '#52392#48512' 1'
        Checked = True
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548
        Font.Style = []
        ParentFont = False
        TabOrder = 0
        TabStop = True
        OnClick = rb_1Click
      end
    end
    object Panel6: TPanel
      Left = 56
      Top = 114
      Width = 337
      Height = 41
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 2
      object rb_2: TRadioButton
        Left = 24
        Top = 8
        Width = 249
        Height = 17
        Caption = '*  '#51221#54788#50896' '#54788#54889' - '#52392#48512' 2.'
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548
        Font.Style = []
        ParentFont = False
        TabOrder = 0
        OnClick = rb_2Click
      end
    end
  end
  object Panel1: TPanel
    Left = 414
    Top = 0
    Width = 458
    Height = 224
    Align = alRight
    TabOrder = 1
    object Label2: TLabel
      Left = 0
      Top = 176
      Width = 448
      Height = 13
      Caption = '* '#51221#50896#48320#44221#51060#47141#47564' '#52636#47141#44032#45733#54616#47728'  '#48120#47532' '#48372#44592' '#48143' '#52636#47141#48260#53948#51008' '#44592#44036#51012' '#49440#53469#54616#49492#50556' '#54633#45768#45796'. '
    end
    object GroupBox2: TGroupBox
      Left = 48
      Top = 56
      Width = 351
      Height = 44
      TabOrder = 0
      object Button5: TButton
        Left = 42
        Top = 13
        Width = 75
        Height = 25
        Caption = 'excel'
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = #44404#47548
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 0
        OnClick = Button5Click
      end
      object Button4: TButton
        Left = 120
        Top = 13
        Width = 75
        Height = 25
        Caption = #48120#47532#48372#44592
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 1
        OnClick = Button4Click
      end
      object Button6: TButton
        Left = 200
        Top = 13
        Width = 75
        Height = 25
        Caption = #52636'   '#47141
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 2
        OnClick = Button6Click
      end
    end
    object Panel4: TPanel
      Left = 1
      Top = 1
      Width = 456
      Height = 41
      Align = alTop
      Caption = #51312' '#54924' '#51312' '#44148
      Color = clMoneyGreen
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 1
    end
    object Panel7: TPanel
      Left = 48
      Top = 106
      Width = 351
      Height = 63
      TabOrder = 2
      object Label1: TLabel
        Left = 8
        Top = 16
        Width = 61
        Height = 13
        Caption = '* '#51312#54924#44592#44036' :'
      end
      object Label3: TLabel
        Left = 179
        Top = 17
        Width = 7
        Height = 13
        Caption = '~'
      end
      object Label4: TLabel
        Left = 8
        Top = 40
        Width = 58
        Height = 13
        Caption = '*'#51312#54924#44396#48516' :'
        Visible = False
      end
      object cmb_sutkid: TComboBox
        Left = 82
        Top = 8
        Width = 83
        Height = 21
        ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
        ItemHeight = 13
        TabOrder = 0
        Text = '2005-02-28'
        OnChange = cmb_sutkidChange
      end
      object cmb_sutkid1: TComboBox
        Left = 194
        Top = 8
        Width = 83
        Height = 21
        ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
        ItemHeight = 13
        TabOrder = 1
        Text = '2008-03-21'
      end
      object cbx_1: TComboBox
        Left = 82
        Top = 36
        Width = 127
        Height = 21
        ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
        ItemHeight = 13
        TabOrder = 2
        Visible = False
        Items.Strings = (
          'ALL2 '#52509#44292
          '11AO '#51652#47308#52376
          '22BO '#44288#47532#48512
          'ALL1  '#50896#51109#49892' '#50808)
      end
      object DTP1: TDateTimePicker
        Left = 215
        Top = 37
        Width = 97
        Height = 21
        Date = 38139.555882754600000000
        Time = 38139.555882754600000000
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        ParentFont = False
        TabOrder = 3
        Visible = False
      end
    end
    object adv_1: TAdvColumnGrid
      Left = 11
      Top = 232
      Width = 286
      Height = 241
      Cursor = crDefault
      Align = alCustom
      ColCount = 4
      Ctl3D = False
      DefaultRowHeight = 23
      FixedCols = 0
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goDrawFocusSelected, goRowSelect]
      ParentCtl3D = False
      ParentFont = False
      ScrollBars = ssBoth
      TabOrder = 3
      Visible = False
      ActiveCellFont.Charset = DEFAULT_CHARSET
      ActiveCellFont.Color = clWindowText
      ActiveCellFont.Height = -11
      ActiveCellFont.Name = 'MS Sans Serif'
      ActiveCellFont.Style = [fsBold]
      AutoNumAlign = True
      ColumnHeaders.Strings = (
        #51649#51333
        #51649#44553)
      Filter = <>
      FixedColWidth = 129
      FixedRowHeight = 23
      FixedFont.Charset = DEFAULT_CHARSET
      FixedFont.Color = clMaroon
      FixedFont.Height = -11
      FixedFont.Name = 'Tahoma'
      FixedFont.Style = [fsBold]
      Flat = True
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
      ScrollSynch = True
      ScrollWidth = 16
      SearchFooter.FindNextCaption = 'Find &next'
      SearchFooter.FindPrevCaption = 'Find &previous'
      SearchFooter.Font.Charset = DEFAULT_CHARSET
      SearchFooter.Font.Color = clWindowText
      SearchFooter.Font.Height = -11
      SearchFooter.Font.Name = 'MS Sans Serif'
      SearchFooter.Font.Style = []
      SearchFooter.HighLightCaption = 'Highlight'
      SearchFooter.HintClose = 'Close'
      SearchFooter.HintFindNext = 'Find next occurence'
      SearchFooter.HintFindPrev = 'Find previous occurence'
      SearchFooter.HintHighlight = 'Highlight occurences'
      SearchFooter.MatchCaseCaption = 'Match case'
      SortSettings.AutoSortForGrouping = False
      SortSettings.Column = 10
      SortSettings.Show = True
      SortSettings.IndexShow = True
      SortSettings.BlankPos = blLast
      SortSettings.SortOnVirtualCells = False
      Version = '3.1.0.5'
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
          Font.Name = 'Tahoma'
          Font.Style = []
          Header = #51649#51333
          HeaderAlignment = taLeftJustify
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
          PrintFont.Name = 'Tahoma'
          PrintFont.Style = []
          ReadOnly = True
          ShowBands = False
          SortStyle = ssAutomatic
          SpinMax = 0
          SpinMin = 0
          SpinStep = 1
          Tag = 0
          Width = 129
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
          Header = #51649#44553
          HeaderAlignment = taCenter
          HeaderFont.Charset = ANSI_CHARSET
          HeaderFont.Color = clWindowText
          HeaderFont.Height = -12
          HeaderFont.Name = #44404#47548
          HeaderFont.Style = []
          MinSize = 0
          MaxSize = 0
          Password = False
          PrintBorders = [cbTop, cbLeft, cbRight, cbBottom]
          PrintColor = clWhite
          PrintFont.Charset = DEFAULT_CHARSET
          PrintFont.Color = clWindowText
          PrintFont.Height = -11
          PrintFont.Name = 'Tahoma'
          PrintFont.Style = []
          ReadOnly = True
          ShowBands = False
          SortStyle = ssAutomatic
          SpinMax = 0
          SpinMin = 0
          SpinStep = 1
          Tag = 0
          Width = 67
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
          HeaderAlignment = taLeftJustify
          HeaderFont.Charset = ANSI_CHARSET
          HeaderFont.Color = clWindowText
          HeaderFont.Height = -12
          HeaderFont.Name = #44404#47548
          HeaderFont.Style = []
          MinSize = 0
          MaxSize = 0
          Password = False
          PrintBorders = [cbTop, cbLeft, cbRight, cbBottom]
          PrintColor = clWhite
          PrintFont.Charset = DEFAULT_CHARSET
          PrintFont.Color = clWindowText
          PrintFont.Height = -11
          PrintFont.Name = 'Tahoma'
          PrintFont.Style = []
          ReadOnly = True
          ShowBands = False
          SortStyle = ssAutomatic
          SpinMax = 0
          SpinMin = 0
          SpinStep = 1
          Tag = 0
          Width = 48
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
          HeaderAlignment = taLeftJustify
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
          PrintFont.Name = 'Tahoma'
          PrintFont.Style = []
          ReadOnly = False
          ShowBands = False
          SortStyle = ssAutomatic
          SpinMax = 0
          SpinMin = 0
          SpinStep = 1
          Tag = 0
          Width = 51
        end>
      FilterDropDown.Color = clWindow
      FilterDropDown.ColumnWidth = False
      FilterDropDown.Font.Charset = DEFAULT_CHARSET
      FilterDropDown.Font.Color = clWindowText
      FilterDropDown.Font.Height = -11
      FilterDropDown.Font.Name = 'MS Sans Serif'
      FilterDropDown.Font.Style = []
      FilterDropDown.Height = 200
      FilterDropDown.Width = 200
      ColWidths = (
        129
        67
        48
        51)
    end
    object Button1: TButton
      Left = 188
      Top = 197
      Width = 77
      Height = 25
      Caption = 'excel'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 4
      Visible = False
      OnClick = Button1Click
    end
    object Button2: TButton
      Left = 101
      Top = 197
      Width = 76
      Height = 25
      Caption = #48120#47532#48372#44592
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 5
      Visible = False
      OnClick = Button2Click
    end
    object Button3: TButton
      Left = 24
      Top = 197
      Width = 73
      Height = 25
      Caption = #51064'  '#49604
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 6
      Visible = False
      OnClick = Button3Click
    end
    object Button7: TButton
      Left = 288
      Top = 192
      Width = 57
      Height = 25
      Caption = 'Button7'
      TabOrder = 7
      Visible = False
    end
  end
  object pl_Wait2: TPanel
    Left = 260
    Top = 59
    Width = 253
    Height = 56
    BevelInner = bvLowered
    BevelWidth = 2
    Color = 8421631
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -12
    Font.Name = 'Tahoma'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 2
    Visible = False
    object Label5: TLabel
      Left = 64
      Top = 24
      Width = 125
      Height = 14
      Caption = #51088#47308#47484' '#51312#54924#51473#51077#45768#45796'.'
    end
    object Animate1: TAnimate
      Left = 17
      Top = 5
      Width = 16
      Height = 16
      Active = True
      CommonAVI = aviFindComputer
      StopFrame = 8
    end
  end
  object b_Query: TADOQuery
    Connection = GADMCOS.ADOConn
    Parameters = <>
    Left = 680
    Top = 224
  end
  object aQuery: TADOQuery
    Connection = GADMCOS.ADOConn
    Parameters = <>
    Left = 800
    Top = 264
  end
  object c_Query: TADOQuery
    Connection = GADMCOS.ADOConn
    CursorType = ctStatic
    Parameters = <>
    Left = 536
    Top = 24
  end
  object Excel1: TExcel
    ExeName = 'Excel'
    FilterReturnedData = False
    StripCRLF = False
    Left = 112
    Top = 177
  end
  object dQuery: TADOQuery
    Connection = GADMCOS.ADOConn
    CursorType = ctStatic
    Parameters = <>
    Left = 672
    Top = 16
  end
end
