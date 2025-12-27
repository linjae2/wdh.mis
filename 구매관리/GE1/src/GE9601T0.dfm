object GE9601S: TGE9601S
  Left = 1553
  Top = 355
  BorderStyle = bsNone
  Caption = 'GE9601S-'#44264#46300#44288#47144
  ClientHeight = 372
  ClientWidth = 746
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
  OnDestroy = FormDestroy
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object PageControl2: TPageControl
    Left = 0
    Top = 0
    Width = 746
    Height = 372
    ActivePage = TabSheet1
    Align = alClient
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clWindowText
    Font.Height = -12
    Font.Name = #44404#47548#52404
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 0
    object TabSheet1: TTabSheet
      Caption = #44264#46300' '#51060#50900' '#51312#51221
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      object Panel36: TPanel
        Left = 0
        Top = 55
        Width = 337
        Height = 290
        Align = alLeft
        BevelOuter = bvNone
        TabOrder = 0
        object StringGrid1: TAdvColumnGrid
          Left = 0
          Top = 25
          Width = 337
          Height = 265
          Cursor = crDefault
          Align = alClient
          ColCount = 14
          DefaultRowHeight = 21
          FixedColor = 15132390
          FixedCols = 0
          RowCount = 2
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRangeSelect, goDrawFocusSelected, goTabs]
          ParentFont = False
          ScrollBars = ssBoth
          TabOrder = 0
          ActiveCellFont.Charset = DEFAULT_CHARSET
          ActiveCellFont.Color = clWindowText
          ActiveCellFont.Height = -11
          ActiveCellFont.Name = 'MS Sans Serif'
          ActiveCellFont.Style = [fsBold]
          ColumnHeaders.Strings = (
            'No.'
            #53076#46300
            #44264#46300#47749
            #51116#44256#47049
            'iodate'
            'serial'
            'goldcode'
            'iotype'
            'inqty'
            'retqty'
            'reqqty'
            'outqty'
            'modfqty'
            'remark')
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
          FilterDropDown.Height = 200
          FilterDropDown.Width = 200
          FilterDropDownClear = '(All)'
          FixedColWidth = 50
          FixedRowAlways = True
          FixedFont.Charset = DEFAULT_CHARSET
          FixedFont.Color = clWindowText
          FixedFont.Height = -11
          FixedFont.Name = 'Tahoma'
          FixedFont.Style = [fsBold]
          FloatFormat = '%.2f'
          Look = glSoft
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
          SelectionColor = 12937281
          SelectionTextColor = clWhite
          SortSettings.AutoColumnMerge = True
          SortSettings.Show = True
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
              ComboItems.Strings = (
                'Y'
                'N')
              DropDownCount = 8
              EditLength = 0
              Editor = edNormal
              FilterCaseSensitive = False
              Fixed = False
              Font.Charset = ANSI_CHARSET
              Font.Color = clWindowText
              Font.Height = -12
              Font.Name = 'Arial'
              Font.Style = []
              Header = 'No.'
              HeaderAlignment = taLeftJustify
              HeaderFont.Charset = ANSI_CHARSET
              HeaderFont.Color = clWindowText
              HeaderFont.Height = -12
              HeaderFont.Name = 'Arial'
              HeaderFont.Style = [fsBold]
              MinSize = 0
              MaxSize = 0
              Password = False
              PrintBorders = [cbTop, cbLeft, cbRight, cbBottom]
              PrintColor = clWhite
              PrintFont.Charset = ANSI_CHARSET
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
              Width = 50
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
              Font.Charset = ANSI_CHARSET
              Font.Color = clWindowText
              Font.Height = -12
              Font.Name = 'Arial'
              Font.Style = []
              Header = #53076#46300
              HeaderAlignment = taCenter
              HeaderFont.Charset = ANSI_CHARSET
              HeaderFont.Color = clWindowText
              HeaderFont.Height = -12
              HeaderFont.Name = 'Arial'
              HeaderFont.Style = [fsBold]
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
              Width = 47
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
              Font.Charset = ANSI_CHARSET
              Font.Color = clWindowText
              Font.Height = -12
              Font.Name = 'Arial'
              Font.Style = []
              Header = #44264#46300#47749
              HeaderAlignment = taCenter
              HeaderFont.Charset = ANSI_CHARSET
              HeaderFont.Color = clWindowText
              HeaderFont.Height = -12
              HeaderFont.Name = 'Arial'
              HeaderFont.Style = [fsBold]
              MinSize = 0
              MaxSize = 0
              Password = False
              PrintBorders = [cbTop, cbLeft, cbRight, cbBottom]
              PrintColor = clWhite
              PrintFont.Charset = ANSI_CHARSET
              PrintFont.Color = clWindowText
              PrintFont.Height = -13
              PrintFont.Name = #44404#47548#52404
              PrintFont.Style = []
              ReadOnly = True
              ShowBands = False
              SortStyle = ssAutomatic
              SpinMax = 0
              SpinMin = 0
              SpinStep = 1
              Tag = 0
              Width = 148
            end
            item
              AutoMinSize = 0
              AutoMaxSize = 0
              Alignment = taRightJustify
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
              Font.Charset = ANSI_CHARSET
              Font.Color = clWindowText
              Font.Height = -12
              Font.Name = 'Arial'
              Font.Style = []
              Header = #51116#44256#47049
              HeaderAlignment = taCenter
              HeaderFont.Charset = ANSI_CHARSET
              HeaderFont.Color = clWindowText
              HeaderFont.Height = -12
              HeaderFont.Name = 'Arial'
              HeaderFont.Style = [fsBold]
              MinSize = 0
              MaxSize = 0
              Password = False
              PrintBorders = [cbTop, cbLeft, cbRight, cbBottom]
              PrintColor = clWhite
              PrintFont.Charset = ANSI_CHARSET
              PrintFont.Color = clWindowText
              PrintFont.Height = -13
              PrintFont.Name = #44404#47548#52404
              PrintFont.Style = []
              ReadOnly = True
              ShowBands = False
              SortStyle = ssAutomatic
              SpinMax = 0
              SpinMin = 0
              SpinStep = 1
              Tag = 0
              Width = 80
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
              Font.Charset = ANSI_CHARSET
              Font.Color = clWindowText
              Font.Height = -13
              Font.Name = #44404#47548#52404
              Font.Style = []
              Header = 'iodate'
              HeaderAlignment = taLeftJustify
              HeaderFont.Charset = ANSI_CHARSET
              HeaderFont.Color = clWindowText
              HeaderFont.Height = -13
              HeaderFont.Name = #44404#47548#52404
              HeaderFont.Style = []
              MinSize = 0
              MaxSize = 0
              Password = False
              PrintBorders = [cbTop, cbLeft, cbRight, cbBottom]
              PrintColor = clWhite
              PrintFont.Charset = ANSI_CHARSET
              PrintFont.Color = clWindowText
              PrintFont.Height = -13
              PrintFont.Name = #44404#47548#52404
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
              Font.Charset = ANSI_CHARSET
              Font.Color = clWindowText
              Font.Height = -13
              Font.Name = #44404#47548#52404
              Font.Style = []
              Header = 'serial'
              HeaderAlignment = taLeftJustify
              HeaderFont.Charset = ANSI_CHARSET
              HeaderFont.Color = clWindowText
              HeaderFont.Height = -13
              HeaderFont.Name = #44404#47548#52404
              HeaderFont.Style = []
              MinSize = 0
              MaxSize = 0
              Password = False
              PrintBorders = [cbTop, cbLeft, cbRight, cbBottom]
              PrintColor = clWhite
              PrintFont.Charset = ANSI_CHARSET
              PrintFont.Color = clWindowText
              PrintFont.Height = -13
              PrintFont.Name = #44404#47548#52404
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
              Font.Charset = ANSI_CHARSET
              Font.Color = clWindowText
              Font.Height = -13
              Font.Name = #44404#47548#52404
              Font.Style = []
              Header = 'goldcode'
              HeaderAlignment = taLeftJustify
              HeaderFont.Charset = ANSI_CHARSET
              HeaderFont.Color = clWindowText
              HeaderFont.Height = -13
              HeaderFont.Name = #44404#47548#52404
              HeaderFont.Style = []
              MinSize = 0
              MaxSize = 0
              Password = False
              PrintBorders = [cbTop, cbLeft, cbRight, cbBottom]
              PrintColor = clWhite
              PrintFont.Charset = ANSI_CHARSET
              PrintFont.Color = clWindowText
              PrintFont.Height = -13
              PrintFont.Name = #44404#47548#52404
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
              Font.Charset = ANSI_CHARSET
              Font.Color = clWindowText
              Font.Height = -13
              Font.Name = #44404#47548#52404
              Font.Style = []
              Header = 'iotype'
              HeaderAlignment = taLeftJustify
              HeaderFont.Charset = ANSI_CHARSET
              HeaderFont.Color = clWindowText
              HeaderFont.Height = -13
              HeaderFont.Name = #44404#47548#52404
              HeaderFont.Style = []
              MinSize = 0
              MaxSize = 0
              Password = False
              PrintBorders = [cbTop, cbLeft, cbRight, cbBottom]
              PrintColor = clWhite
              PrintFont.Charset = ANSI_CHARSET
              PrintFont.Color = clWindowText
              PrintFont.Height = -13
              PrintFont.Name = #44404#47548#52404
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
              Font.Charset = ANSI_CHARSET
              Font.Color = clWindowText
              Font.Height = -13
              Font.Name = #44404#47548#52404
              Font.Style = []
              Header = 'inqty'
              HeaderAlignment = taLeftJustify
              HeaderFont.Charset = ANSI_CHARSET
              HeaderFont.Color = clWindowText
              HeaderFont.Height = -13
              HeaderFont.Name = #44404#47548#52404
              HeaderFont.Style = []
              MinSize = 0
              MaxSize = 0
              Password = False
              PrintBorders = [cbTop, cbLeft, cbRight, cbBottom]
              PrintColor = clWhite
              PrintFont.Charset = ANSI_CHARSET
              PrintFont.Color = clWindowText
              PrintFont.Height = -13
              PrintFont.Name = #44404#47548#52404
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
              Font.Charset = ANSI_CHARSET
              Font.Color = clWindowText
              Font.Height = -13
              Font.Name = #44404#47548#52404
              Font.Style = []
              Header = 'retqty'
              HeaderAlignment = taLeftJustify
              HeaderFont.Charset = ANSI_CHARSET
              HeaderFont.Color = clWindowText
              HeaderFont.Height = -13
              HeaderFont.Name = #44404#47548#52404
              HeaderFont.Style = []
              MinSize = 0
              MaxSize = 0
              Password = False
              PrintBorders = [cbTop, cbLeft, cbRight, cbBottom]
              PrintColor = clWhite
              PrintFont.Charset = ANSI_CHARSET
              PrintFont.Color = clWindowText
              PrintFont.Height = -13
              PrintFont.Name = #44404#47548#52404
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
              Font.Charset = ANSI_CHARSET
              Font.Color = clWindowText
              Font.Height = -13
              Font.Name = #44404#47548#52404
              Font.Style = []
              Header = 'reqqty'
              HeaderAlignment = taLeftJustify
              HeaderFont.Charset = ANSI_CHARSET
              HeaderFont.Color = clWindowText
              HeaderFont.Height = -13
              HeaderFont.Name = #44404#47548#52404
              HeaderFont.Style = []
              MinSize = 0
              MaxSize = 0
              Password = False
              PrintBorders = [cbTop, cbLeft, cbRight, cbBottom]
              PrintColor = clWhite
              PrintFont.Charset = ANSI_CHARSET
              PrintFont.Color = clWindowText
              PrintFont.Height = -13
              PrintFont.Name = #44404#47548#52404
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
              Font.Charset = ANSI_CHARSET
              Font.Color = clWindowText
              Font.Height = -13
              Font.Name = #44404#47548#52404
              Font.Style = []
              Header = 'outqty'
              HeaderAlignment = taLeftJustify
              HeaderFont.Charset = ANSI_CHARSET
              HeaderFont.Color = clWindowText
              HeaderFont.Height = -13
              HeaderFont.Name = #44404#47548#52404
              HeaderFont.Style = []
              MinSize = 0
              MaxSize = 0
              Password = False
              PrintBorders = [cbTop, cbLeft, cbRight, cbBottom]
              PrintColor = clWhite
              PrintFont.Charset = ANSI_CHARSET
              PrintFont.Color = clWindowText
              PrintFont.Height = -13
              PrintFont.Name = #44404#47548#52404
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
              Font.Charset = ANSI_CHARSET
              Font.Color = clWindowText
              Font.Height = -13
              Font.Name = #44404#47548#52404
              Font.Style = []
              Header = 'modfqty'
              HeaderAlignment = taLeftJustify
              HeaderFont.Charset = ANSI_CHARSET
              HeaderFont.Color = clWindowText
              HeaderFont.Height = -13
              HeaderFont.Name = #44404#47548#52404
              HeaderFont.Style = []
              MinSize = 0
              MaxSize = 0
              Password = False
              PrintBorders = [cbTop, cbLeft, cbRight, cbBottom]
              PrintColor = clWhite
              PrintFont.Charset = ANSI_CHARSET
              PrintFont.Color = clWindowText
              PrintFont.Height = -13
              PrintFont.Name = #44404#47548#52404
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
              Font.Charset = ANSI_CHARSET
              Font.Color = clWindowText
              Font.Height = -13
              Font.Name = #44404#47548#52404
              Font.Style = []
              Header = 'remark'
              HeaderAlignment = taLeftJustify
              HeaderFont.Charset = ANSI_CHARSET
              HeaderFont.Color = clWindowText
              HeaderFont.Height = -13
              HeaderFont.Name = #44404#47548#52404
              HeaderFont.Style = []
              MinSize = 0
              MaxSize = 0
              Password = False
              PrintBorders = [cbTop, cbLeft, cbRight, cbBottom]
              PrintColor = clWhite
              PrintFont.Charset = ANSI_CHARSET
              PrintFont.Color = clWindowText
              PrintFont.Height = -13
              PrintFont.Name = #44404#47548#52404
              PrintFont.Style = []
              ReadOnly = False
              ShowBands = False
              SortStyle = ssAutomatic
              SpinMax = 0
              SpinMin = 0
              SpinStep = 1
              Tag = 0
              Width = 0
            end>
          ColWidths = (
            50
            47
            148
            80
            0
            0
            0
            0
            0
            0
            0
            0
            0
            0)
        end
        object Panel3: TPanel
          Left = 0
          Top = 0
          Width = 337
          Height = 25
          Align = alTop
          Color = clCream
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clNavy
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 1
        end
      end
      object Panel1: TPanel
        Left = 337
        Top = 55
        Width = 401
        Height = 290
        Align = alClient
        BevelOuter = bvNone
        TabOrder = 1
        object StringGrid2: TAdvColumnGrid
          Left = 0
          Top = 25
          Width = 401
          Height = 265
          Cursor = crDefault
          Align = alClient
          ColCount = 4
          DefaultRowHeight = 21
          FixedColor = 15132390
          FixedCols = 0
          RowCount = 2
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRangeSelect, goDrawFocusSelected, goTabs]
          ParentFont = False
          ScrollBars = ssBoth
          TabOrder = 0
          ActiveCellFont.Charset = DEFAULT_CHARSET
          ActiveCellFont.Color = clWindowText
          ActiveCellFont.Height = -11
          ActiveCellFont.Name = 'MS Sans Serif'
          ActiveCellFont.Style = [fsBold]
          ColumnHeaders.Strings = (
            'No.'
            #53076#46300
            #44264#46300#47749
            #51116#44256#47049)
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
          FilterDropDown.Height = 200
          FilterDropDown.Width = 200
          FilterDropDownClear = '(All)'
          FixedColWidth = 50
          FixedRowAlways = True
          FixedFont.Charset = DEFAULT_CHARSET
          FixedFont.Color = clWindowText
          FixedFont.Height = -11
          FixedFont.Name = 'Tahoma'
          FixedFont.Style = [fsBold]
          FloatFormat = '%.2f'
          Look = glSoft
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
          SelectionColor = 12937281
          SelectionTextColor = clWhite
          SortSettings.AutoColumnMerge = True
          SortSettings.Show = True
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
              ComboItems.Strings = (
                'Y'
                'N')
              DropDownCount = 8
              EditLength = 0
              Editor = edNormal
              FilterCaseSensitive = False
              Fixed = False
              Font.Charset = ANSI_CHARSET
              Font.Color = clWindowText
              Font.Height = -12
              Font.Name = 'Arial'
              Font.Style = []
              Header = 'No.'
              HeaderAlignment = taLeftJustify
              HeaderFont.Charset = ANSI_CHARSET
              HeaderFont.Color = clWindowText
              HeaderFont.Height = -12
              HeaderFont.Name = 'Arial'
              HeaderFont.Style = [fsBold]
              MinSize = 0
              MaxSize = 0
              Password = False
              PrintBorders = [cbTop, cbLeft, cbRight, cbBottom]
              PrintColor = clWhite
              PrintFont.Charset = ANSI_CHARSET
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
              Width = 50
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
              Font.Charset = ANSI_CHARSET
              Font.Color = clWindowText
              Font.Height = -12
              Font.Name = 'Arial'
              Font.Style = []
              Header = #53076#46300
              HeaderAlignment = taCenter
              HeaderFont.Charset = ANSI_CHARSET
              HeaderFont.Color = clWindowText
              HeaderFont.Height = -12
              HeaderFont.Name = 'Arial'
              HeaderFont.Style = [fsBold]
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
              Width = 47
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
              Font.Charset = ANSI_CHARSET
              Font.Color = clWindowText
              Font.Height = -12
              Font.Name = 'Arial'
              Font.Style = []
              Header = #44264#46300#47749
              HeaderAlignment = taCenter
              HeaderFont.Charset = ANSI_CHARSET
              HeaderFont.Color = clWindowText
              HeaderFont.Height = -12
              HeaderFont.Name = 'Arial'
              HeaderFont.Style = [fsBold]
              MinSize = 0
              MaxSize = 0
              Password = False
              PrintBorders = [cbTop, cbLeft, cbRight, cbBottom]
              PrintColor = clWhite
              PrintFont.Charset = ANSI_CHARSET
              PrintFont.Color = clWindowText
              PrintFont.Height = -13
              PrintFont.Name = #44404#47548#52404
              PrintFont.Style = []
              ReadOnly = True
              ShowBands = False
              SortStyle = ssAutomatic
              SpinMax = 0
              SpinMin = 0
              SpinStep = 1
              Tag = 0
              Width = 148
            end
            item
              AutoMinSize = 0
              AutoMaxSize = 0
              Alignment = taRightJustify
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
              Font.Charset = ANSI_CHARSET
              Font.Color = clWindowText
              Font.Height = -12
              Font.Name = 'Arial'
              Font.Style = []
              Header = #51116#44256#47049
              HeaderAlignment = taCenter
              HeaderFont.Charset = ANSI_CHARSET
              HeaderFont.Color = clWindowText
              HeaderFont.Height = -12
              HeaderFont.Name = 'Arial'
              HeaderFont.Style = [fsBold]
              MinSize = 0
              MaxSize = 0
              Password = False
              PrintBorders = [cbTop, cbLeft, cbRight, cbBottom]
              PrintColor = clWhite
              PrintFont.Charset = ANSI_CHARSET
              PrintFont.Color = clWindowText
              PrintFont.Height = -13
              PrintFont.Name = #44404#47548#52404
              PrintFont.Style = []
              ReadOnly = True
              ShowBands = False
              SortStyle = ssAutomatic
              SpinMax = 0
              SpinMin = 0
              SpinStep = 1
              Tag = 0
              Width = 80
            end>
          ColWidths = (
            50
            47
            148
            80)
        end
        object Panel4: TPanel
          Left = 0
          Top = 0
          Width = 401
          Height = 25
          Align = alTop
          Color = clCream
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clFuchsia
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 1
        end
      end
      object Panel2: TPanel
        Left = 0
        Top = 0
        Width = 738
        Height = 55
        Align = alTop
        BevelInner = bvLowered
        TabOrder = 2
        object gbox_RqPrd: TGroupBox
          Left = 14
          Top = 5
          Width = 140
          Height = 41
          TabOrder = 0
          object Label4: TLabel
            Left = 12
            Top = 16
            Width = 52
            Height = 12
            Caption = #51312#51221#45380#46020
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clBlue
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = [fsBold]
            ParentFont = False
          end
          object spYear2: TSpinEdit
            Left = 71
            Top = 12
            Width = 54
            Height = 21
            Font.Charset = ANSI_CHARSET
            Font.Color = clWindowText
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = []
            MaxValue = 2090
            MinValue = 1990
            ParentFont = False
            TabOrder = 0
            Value = 2004
          end
        end
        object Bbt_Query: TBitBtn
          Left = 198
          Top = 10
          Width = 90
          Height = 27
          Caption = #51312#54924
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          ParentFont = False
          TabOrder = 1
          OnClick = Bbt_QueryClick
          Glyph.Data = {
            46050000424D4605000000000000360000002800000012000000120000000100
            20000000000010050000130B0000130B00000000000000000000FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF006383A5FF6383A5FF6383A5FF6383
            A5FF6383A5FF6383A5FF605B65FF605B65FF928789FFC9C3C4FFC9C3C4FFC9C3
            C4FFFFFFFF00FFFFFF00FFFFFF00FFFFFF006383A5FF6383A5FF55BFFFFF55BF
            FFFF55BFFFFF55BFFFFF55BFFFFF55BFFFFF6383A5FF6383A5FF605B65FF605B
            65FF928789FFC9C3C4FFFFFFFF00FFFFFF00FFFFFF006383A5FF55BFFFFF55BF
            FFFF55BFFFFF55BFFFFF55BFFFFF55BFFFFF55BFFFFF55BFFFFF55BFFFFF55BF
            FFFF6383A5FF182F43FFC9C3C4FFC9C3C4FFFFFFFF00FFFFFF006383A5FF55BF
            FFFF55BFFFFFAADFFFFF000079FF000079FF000079FF000079FF000079FF55BF
            FFFF55BFFFFF55BFFFFF45728DFF8CBFDDFF425D7AFFFFFFFF00FFFFFF006383
            A5FF55BFFFFF55BFFFFFAADFFFFF000079FFAADFFFFFAADFFFFFAADFFFFFAADF
            FFFFAADFFFFF000079FFAADFFFFF55BFFFFF8CBFDDFF8CBFDDFF8CBFDDFF182F
            43FFFFFFFF006383A5FF55BFFFFFAADFFFFF000079FFAADFFFFFAADFFFFFAADF
            FFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFF000079FFAADFFFFF8CBFDDFF182F
            43FF8CBFDDFF182F43FF6383A5FF55BFFFFFAADFFFFFAADFFFFFAADFFFFFAADF
            FFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADF
            FFFFAADFFFFF182F43FF8CBFDDFF182F43FF6383A5FFAADFFFFF0099E9FF0099
            E9FFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFF0099
            E9FF107DB6FF547485FF43474AFF627684FF36475CFF182F43FF6383A5FFAADF
            FFFF0099E9FF0099E9FFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADF
            FFFFAADFFFFF266281FFA1ACB2FFFEFEFEFFFEFEFEFFDAD9D8FFAAA8A6FFABAB
            ABFF6383A5FFAADFFFFFAADFFFFFAADFFFFF64565AFF000000FFAADFFFFFAADF
            FFFFAADFFFFF64565AFF181818FF5A5D5FFFFEFEFEFFFEFEFEFFFEFEFEFFFEFE
            FEFFFEFEFEFF595959FF6383A5FFAADFFFFFAADFFFFFAADFFFFF64565AFF0000
            00FFAADFFFFFAADFFFFFAADFFFFF64565AFF535353FFFEFEFEFFFEFEFEFFA7A7
            A7FFFEFEFEFFFEFEFEFFFEFEFEFF717171FF6383A5FFAADFFFFFAADFFFFFAADF
            FFFF64565AFF000000FFAADFFFFFAADFFFFFAADFFFFF64565AFF848484FFFEFE
            FEFFFEFEFEFF4C4C4CFFFEFEFEFFFEFEFEFFFEFEFEFF565656FFFFFFFF006383
            A5FFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADF
            FFFF7A7A7AFFFEFEFEFF7A7A7AFFFEFEFEFFFEFEFEFFFEFEFEFFFEFEFEFF5656
            56FFFFFFFF006383A5FFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADF
            FFFFAADFFFFFAADFFFFF7A7A7AFF7A7A7AFFFEFEFEFFFEFEFEFFFEFEFEFFFEFE
            FEFFFCFCFCFF565656FFFFFFFF00FFFFFF00000000FFAADFFFFFAADFFFFF0000
            00FFAADFFFFFAADFFFFFAADFFFFF000000FF535353FFFEFEFEFFFEFEFEFF6666
            66FFF4F4F4FF6C6C6CFFFEFEFEFF565656FFFFFFFF00FFFFFF00FFFFFF000000
            00FF000000FFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFF000000FF5353
            53FFFEFEFEFF565656FFF9F9F9FF808080FFFEFEFEFF808080FFFFFFFF00FFFF
            FF00FFFFFF00FFFFFF006383A5FF6383A5FFAADFFFFFAADFFFFFAADFFFFFAADF
            FFFF55BFFFFF535353FFFEFEFEFF404040FFF9F9F9FF808080FF404040FFFFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF006383A5FF6383
            A5FF6383A5FF6383A5FF6383A5FF6383A5FF535353FFF1F1F1FF404040FFFFFF
            FF00FFFFFF00FFFFFF00}
        end
        object Bbt_save: TBitBtn
          Left = 289
          Top = 10
          Width = 90
          Height = 27
          Caption = #51200#51109
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          ParentFont = False
          TabOrder = 2
          OnClick = Bbt_saveClick
          Glyph.Data = {
            46050000424D4605000000000000360000002800000012000000120000000100
            20000000000010050000130B0000130B00000000000000000000FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF006383A5FF6383A5FF6383A5FF6383
            A5FF6383A5FF6383A5FF605B65FF605B65FF928789FFC9C3C4FFC9C3C4FFC9C3
            C4FFFFFFFF00FFFFFF00FFFFFF00FFFFFF006383A5FF000079FF000079FF0000
            79FF000079FF000079FF000079FF55BFFFFF6383A5FF6383A5FF605B65FF605B
            65FF928789FFC9C3C4FFFFFFFF00FFFFFF00FFFFFF006383A5FF000079FF99A4
            C5FF99A4C5FF99A4C5FF99A4C5FF99A4C5FF99A4C5FF000079FF55BFFFFF55BF
            FFFF6383A5FF605B65FFC9C3C4FFC9C3C4FFFFFFFF00FFFFFF006383A5FF0000
            79FF99A4C5FF99A4C5FF99A4C5FF99A4C5FF99A4C5FF99A4C5FF99A4C5FF99A4
            C5FF000079FF55BFFFFF55BFFFFF6383A5FFFFFFFF00FFFFFF00FFFFFF006383
            A5FF000079FF99A4C5FFFEFEFEFF99A4C5FFFEFEFEFFFEFEFEFF99A4C5FFFEFE
            FEFFFEFEFEFF99A4C5FF99A4C5FF000079FF55BFFFFF55BFFFFF6383A5FFFFFF
            FF00FFFFFF006383A5FF000079FFFEFEFEFFFEFEFEFF99A4C5FFFEFEFEFFFEFE
            FEFF99A4C5FFFEFEFEFFFEFEFEFF99A4C5FFFEFEFEFF000079FF55BFFFFF55BF
            FFFF6383A5FFFFFFFF006383A5FF55BFFFFF000079FF000079FF000079FF0000
            79FF000079FF000079FF000079FF000079FF000079FF99A4C5FFFEFEFEFFFEFE
            FEFF000079FF55BFFFFF55BFFFFF6383A5FF6383A5FFAADFFFFF000079FFAADF
            FFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFF0000
            79FF000079FFFEFEFEFF000079FF55BFFFFF55BFFFFF6383A5FF6383A5FFAADF
            FFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADF
            FFFFAADFFFFFAADFFFFFAADFFFFF000079FF000079FF55BFFFFF55BFFFFF6383
            A5FF6383A5FFAADFFFFFAADFFFFFAADFFFFFAADFFFFF99CCFFFFAADFFFFFAADF
            FFFF99CCFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFF0099E9FF0099E9FF0099
            E9FF55BFFFFF6383A5FF6383A5FFAADFFFFFAADFFFFFAADFFFFFAADFFFFF0000
            00FF99CCFFFFAADFFFFF000000FF000000FFAADFFFFFAADFFFFFAADFFFFF0099
            E9FF0099E9FF0099E9FF55BFFFFF6383A5FF6383A5FFAADFFFFFAADFFFFF0000
            00FF000000FF605B65FFAADFFFFFAADFFFFFAADFFFFF605B65FF000000FF0000
            00FF000000FFAADFFFFFAADFFFFF55BFFFFF55BFFFFF6383A5FFFFFFFF006383
            A5FFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADF
            FFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFF55BFFFFF6383A5FFFFFF
            FF00FFFFFF006383A5FFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADF
            FFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFF55BFFFFF55BF
            FFFF6383A5FFFFFFFF00FFFFFF00FFFFFF006383A5FF000000FFAADFFFFFAADF
            FFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFF000000FF55BF
            FFFF55BFFFFF6383A5FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF003E5D
            79FF000000FFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFF000000FF0000
            00FF55BFFFFF55BFFFFF6383A5FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF006383A5FF6383A5FFAADFFFFFAADFFFFFAADFFFFFAADF
            FFFFAADFFFFF55BFFFFF6383A5FF6383A5FFFFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF006383A5FF6383
            A5FF6383A5FF6383A5FF6383A5FF6383A5FFFFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00}
        end
        object btn_close: TBitBtn
          Left = 380
          Top = 10
          Width = 90
          Height = 27
          Caption = #51333#47308
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          ParentFont = False
          TabOrder = 3
          OnClick = btn_closeClick
          Glyph.Data = {
            46050000424D4605000000000000360000002800000012000000120000000100
            20000000000010050000130B0000130B00000000000000000000FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00006699FF006699FF006699FF0066
            99FF006699FF006699FF605B65FF605B65FF928789FFC9C3C4FFC9C3C4FFC9C3
            C4FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00006699FF006699FF000079FF0000
            79FF000079FF000079FF000079FF000079FF006699FF006699FF605B65FF605B
            65FF928789FFC9C3C4FFFFFFFF00FFFFFF00FFFFFF00006699FFAADFFFFFAADF
            FFFF000079FF8089E3FF8089E3FF8089E3FF8089E3FF000079FFAADFFFFFAADF
            FFFF006699FF928789FFC9C3C4FFC9C3C4FFFFFFFF00FFFFFF00006699FFAADF
            FFFFAADFFFFFAADFFFFF000079FF8089E3FF8089E3FF8089E3FF8089E3FF0000
            79FFAADFFFFFAADFFFFFAADFFFFF006699FFFFFFFF00FFFFFF00FFFFFF000066
            99FFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFF000079FF000079FF0000
            79FF000079FFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFF006699FFFFFF
            FF00FFFFFF00006699FF98C8FEFF98C8FEFF98C8FEFF98C8FEFF98C8FEFF98C8
            FEFF98C8FEFF98C8FEFF98C8FEFF98C8FEFF98C8FEFF98C8FEFF98C8FEFF97C7
            FDFF006699FFFFFFFF00006699FF95C1FBFF95C1FBFF605B65FF605B65FF605B
            65FF95C1FBFF95C1FBFF95C1FBFF95C1FBFF95C1FBFF95C1FBFF605B65FF605B
            65FF605B65FF95C1FBFF95C1FBFF006699FF006699FF92B9F8FF605B65FFFEFE
            FEFFFEFEFEFFFEFEFEFF605B65FF92B9F8FF92B9F8FF92B9F8FF92B9F8FF605B
            65FFFEFEFEFFFEFEFEFFFEFEFEFF605B65FF92B9F8FF006699FF006699FF605B
            65FFFEFEFEFFFEFEFEFFABA4A7FFFEFEFEFFFEFEFEFF605B65FF8EB1F4FF8EB1
            F4FF605B65FFFEFEFEFFFEFEFEFFABA4A7FFFEFEFEFFFEFEFEFF605B65FF0066
            99FF006699FF605B65FFFEFEFEFFABA4A7FF000000FFABA4A7FFFEFEFEFF605B
            65FF8BA8F0FF8BA8F0FF605B65FFFEFEFEFFABA4A7FF000000FFABA4A7FFFEFE
            FEFF605B65FF006699FF006699FF605B65FFFEFEFEFFFEFEFEFFABA4A7FFFEFE
            FEFFFEFEFEFF605B65FF889FEDFF889FEDFF605B65FFFEFEFEFFFEFEFEFFABA4
            A7FFFEFEFEFFFEFEFEFF605B65FF006699FF006699FF8597E8FF605B65FFFEFE
            FEFFFEFEFEFFFEFEFEFF605B65FF828FE5FF828FE5FF828FE5FF828FE5FF605B
            65FFFEFEFEFFFEFEFEFF7B4200FF7B4200FF7B4200FF006699FFFFFFFF000066
            99FF828FE6FF605B65FF605B65FF605B65FF828FE5FF828FE5FF828FE5FF828F
            E5FF828FE5FF828FE5FF605B65FF7B4200FFF6B72BFFFBD191FFF3F2F2FF7B42
            00FFFFFFFF00006699FF7F89E3FF8089E3FF8089E3FF8089E3FF8089E3FF8089
            E3FF8089E3FF8089E3FF8089E3FF8089E3FF8089E3FF7B4200FFFBD191FFF3F2
            F2FFFBD191FF7B4200FFFFFFFF00FFFFFF00006699FF8089E3FF8089E3FF8089
            E3FF8089E3FF8089E3FF8089E3FF8089E3FF8089E3FF8089E3FF8089E3FF7B42
            00FFF6B72BFFFBD191FFF6B72BFF7B4200FFFFFFFF00FFFFFF00000000FF0066
            99FF7E84E1FF7E84E1FF000000FF7E84E1FF7E84E1FF7E84E1FF7E84E1FF0000
            00FF7E84E1FF7E84E1FF7B4200FFF6B72BFF7B4200FFFFFFFF00FFFFFF00FFFF
            FF00FFFFFF00000000FF000000FF000000FF8089E3FF7E84E1FF7E84E1FF7E84
            E1FF7E84E1FF7E84E1FF000000FF000000FF000000FF7B4200FFFFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00006699FF0066
            99FF006699FF006699FF006699FF006699FFFFFFFF00FFFFFF00FFFFFF007B42
            00FFFFFFFF00FFFFFF00}
        end
      end
    end
    object TabSheet2: TTabSheet
      Caption = #53076#46300#47560#49828#53552
      ImageIndex = 1
      object Panel5: TPanel
        Left = 0
        Top = 0
        Width = 361
        Height = 345
        Align = alLeft
        TabOrder = 0
        object GroupBox1: TGroupBox
          Left = 1
          Top = 1
          Width = 359
          Height = 98
          Align = alTop
          Color = clCream
          ParentColor = False
          TabOrder = 0
          object GroupBox2: TGroupBox
            Left = 2
            Top = 38
            Width = 273
            Height = 58
            Align = alLeft
            Caption = #49888#44508#53076#46300#46321#47197
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clNavy
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 0
            object ed_code: TEdit
              Left = 4
              Top = 25
              Width = 157
              Height = 21
              ImeName = 'Microsoft Office IME 2007'
              TabOrder = 0
            end
            object btn_codesave: TBitBtn
              Left = 171
              Top = 22
              Width = 90
              Height = 27
              Caption = #49888#44508#51200#51109
              Font.Charset = ANSI_CHARSET
              Font.Color = clBlack
              Font.Height = -12
              Font.Name = 'Arial'
              Font.Style = []
              ParentFont = False
              TabOrder = 1
              OnClick = btn_codesaveClick
              Glyph.Data = {
                46050000424D4605000000000000360000002800000012000000120000000100
                20000000000010050000130B0000130B00000000000000000000FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF006383A5FF6383A5FF6383A5FF6383
                A5FF6383A5FF6383A5FF605B65FF605B65FF928789FFC9C3C4FFC9C3C4FFC9C3
                C4FFFFFFFF00FFFFFF00FFFFFF00FFFFFF006383A5FF000079FF000079FF0000
                79FF000079FF000079FF000079FF55BFFFFF6383A5FF6383A5FF605B65FF605B
                65FF928789FFC9C3C4FFFFFFFF00FFFFFF00FFFFFF006383A5FF000079FF99A4
                C5FF99A4C5FF99A4C5FF99A4C5FF99A4C5FF99A4C5FF000079FF55BFFFFF55BF
                FFFF6383A5FF605B65FFC9C3C4FFC9C3C4FFFFFFFF00FFFFFF006383A5FF0000
                79FF99A4C5FF99A4C5FF99A4C5FF99A4C5FF99A4C5FF99A4C5FF99A4C5FF99A4
                C5FF000079FF55BFFFFF55BFFFFF6383A5FFFFFFFF00FFFFFF00FFFFFF006383
                A5FF000079FF99A4C5FFFEFEFEFF99A4C5FFFEFEFEFFFEFEFEFF99A4C5FFFEFE
                FEFFFEFEFEFF99A4C5FF99A4C5FF000079FF55BFFFFF55BFFFFF6383A5FFFFFF
                FF00FFFFFF006383A5FF000079FFFEFEFEFFFEFEFEFF99A4C5FFFEFEFEFFFEFE
                FEFF99A4C5FFFEFEFEFFFEFEFEFF99A4C5FFFEFEFEFF000079FF55BFFFFF55BF
                FFFF6383A5FFFFFFFF006383A5FF55BFFFFF000079FF000079FF000079FF0000
                79FF000079FF000079FF000079FF000079FF000079FF99A4C5FFFEFEFEFFFEFE
                FEFF000079FF55BFFFFF55BFFFFF6383A5FF6383A5FFAADFFFFF000079FFAADF
                FFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFF0000
                79FF000079FFFEFEFEFF000079FF55BFFFFF55BFFFFF6383A5FF6383A5FFAADF
                FFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADF
                FFFFAADFFFFFAADFFFFFAADFFFFF000079FF000079FF55BFFFFF55BFFFFF6383
                A5FF6383A5FFAADFFFFFAADFFFFFAADFFFFFAADFFFFF99CCFFFFAADFFFFFAADF
                FFFF99CCFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFF0099E9FF0099E9FF0099
                E9FF55BFFFFF6383A5FF6383A5FFAADFFFFFAADFFFFFAADFFFFFAADFFFFF0000
                00FF99CCFFFFAADFFFFF000000FF000000FFAADFFFFFAADFFFFFAADFFFFF0099
                E9FF0099E9FF0099E9FF55BFFFFF6383A5FF6383A5FFAADFFFFFAADFFFFF0000
                00FF000000FF605B65FFAADFFFFFAADFFFFFAADFFFFF605B65FF000000FF0000
                00FF000000FFAADFFFFFAADFFFFF55BFFFFF55BFFFFF6383A5FFFFFFFF006383
                A5FFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADF
                FFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFF55BFFFFF6383A5FFFFFF
                FF00FFFFFF006383A5FFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADF
                FFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFF55BFFFFF55BF
                FFFF6383A5FFFFFFFF00FFFFFF00FFFFFF006383A5FF000000FFAADFFFFFAADF
                FFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFF000000FF55BF
                FFFF55BFFFFF6383A5FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF003E5D
                79FF000000FFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFF000000FF0000
                00FF55BFFFFF55BFFFFF6383A5FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF006383A5FF6383A5FFAADFFFFFAADFFFFFAADFFFFFAADF
                FFFFAADFFFFF55BFFFFF6383A5FF6383A5FFFFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF006383A5FF6383
                A5FF6383A5FF6383A5FF6383A5FF6383A5FFFFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00}
            end
          end
          object Panel7: TPanel
            Left = 2
            Top = 14
            Width = 355
            Height = 24
            Align = alTop
            Caption = #44264#46300' '#51333#47448
            Color = clCream
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clNavy
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 1
          end
          object btn_search: TBitBtn
            Left = 278
            Top = 60
            Width = 73
            Height = 27
            Caption = #51312#54924
            Font.Charset = ANSI_CHARSET
            Font.Color = clBlack
            Font.Height = -12
            Font.Name = 'Arial'
            Font.Style = []
            ParentFont = False
            TabOrder = 2
            OnClick = btn_searchClick
            Glyph.Data = {
              46050000424D4605000000000000360000002800000012000000120000000100
              20000000000010050000130B0000130B00000000000000000000FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF006383A5FF6383A5FF6383A5FF6383
              A5FF6383A5FF6383A5FF605B65FF605B65FF928789FFC9C3C4FFC9C3C4FFC9C3
              C4FFFFFFFF00FFFFFF00FFFFFF00FFFFFF006383A5FF6383A5FF55BFFFFF55BF
              FFFF55BFFFFF55BFFFFF55BFFFFF55BFFFFF6383A5FF6383A5FF605B65FF605B
              65FF928789FFC9C3C4FFFFFFFF00FFFFFF00FFFFFF006383A5FF55BFFFFF55BF
              FFFF55BFFFFF55BFFFFF55BFFFFF55BFFFFF55BFFFFF55BFFFFF55BFFFFF55BF
              FFFF6383A5FF182F43FFC9C3C4FFC9C3C4FFFFFFFF00FFFFFF006383A5FF55BF
              FFFF55BFFFFFAADFFFFF000079FF000079FF000079FF000079FF000079FF55BF
              FFFF55BFFFFF55BFFFFF45728DFF8CBFDDFF425D7AFFFFFFFF00FFFFFF006383
              A5FF55BFFFFF55BFFFFFAADFFFFF000079FFAADFFFFFAADFFFFFAADFFFFFAADF
              FFFFAADFFFFF000079FFAADFFFFF55BFFFFF8CBFDDFF8CBFDDFF8CBFDDFF182F
              43FFFFFFFF006383A5FF55BFFFFFAADFFFFF000079FFAADFFFFFAADFFFFFAADF
              FFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFF000079FFAADFFFFF8CBFDDFF182F
              43FF8CBFDDFF182F43FF6383A5FF55BFFFFFAADFFFFFAADFFFFFAADFFFFFAADF
              FFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADF
              FFFFAADFFFFF182F43FF8CBFDDFF182F43FF6383A5FFAADFFFFF0099E9FF0099
              E9FFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFF0099
              E9FF107DB6FF547485FF43474AFF627684FF36475CFF182F43FF6383A5FFAADF
              FFFF0099E9FF0099E9FFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADF
              FFFFAADFFFFF266281FFA1ACB2FFFEFEFEFFFEFEFEFFDAD9D8FFAAA8A6FFABAB
              ABFF6383A5FFAADFFFFFAADFFFFFAADFFFFF64565AFF000000FFAADFFFFFAADF
              FFFFAADFFFFF64565AFF181818FF5A5D5FFFFEFEFEFFFEFEFEFFFEFEFEFFFEFE
              FEFFFEFEFEFF595959FF6383A5FFAADFFFFFAADFFFFFAADFFFFF64565AFF0000
              00FFAADFFFFFAADFFFFFAADFFFFF64565AFF535353FFFEFEFEFFFEFEFEFFA7A7
              A7FFFEFEFEFFFEFEFEFFFEFEFEFF717171FF6383A5FFAADFFFFFAADFFFFFAADF
              FFFF64565AFF000000FFAADFFFFFAADFFFFFAADFFFFF64565AFF848484FFFEFE
              FEFFFEFEFEFF4C4C4CFFFEFEFEFFFEFEFEFFFEFEFEFF565656FFFFFFFF006383
              A5FFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADF
              FFFF7A7A7AFFFEFEFEFF7A7A7AFFFEFEFEFFFEFEFEFFFEFEFEFFFEFEFEFF5656
              56FFFFFFFF006383A5FFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADF
              FFFFAADFFFFFAADFFFFF7A7A7AFF7A7A7AFFFEFEFEFFFEFEFEFFFEFEFEFFFEFE
              FEFFFCFCFCFF565656FFFFFFFF00FFFFFF00000000FFAADFFFFFAADFFFFF0000
              00FFAADFFFFFAADFFFFFAADFFFFF000000FF535353FFFEFEFEFFFEFEFEFF6666
              66FFF4F4F4FF6C6C6CFFFEFEFEFF565656FFFFFFFF00FFFFFF00FFFFFF000000
              00FF000000FFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFF000000FF5353
              53FFFEFEFEFF565656FFF9F9F9FF808080FFFEFEFEFF808080FFFFFFFF00FFFF
              FF00FFFFFF00FFFFFF006383A5FF6383A5FFAADFFFFFAADFFFFFAADFFFFFAADF
              FFFF55BFFFFF535353FFFEFEFEFF404040FFF9F9F9FF808080FF404040FFFFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF006383A5FF6383
              A5FF6383A5FF6383A5FF6383A5FF6383A5FF535353FFF1F1F1FF404040FFFFFF
              FF00FFFFFF00FFFFFF00}
          end
        end
        object StringGrid3: TAdvColumnGrid
          Left = 1
          Top = 99
          Width = 359
          Height = 245
          Cursor = crDefault
          Align = alClient
          ColCount = 3
          DefaultRowHeight = 21
          FixedColor = 15132390
          FixedCols = 0
          RowCount = 2
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRangeSelect, goDrawFocusSelected, goTabs]
          ParentFont = False
          ScrollBars = ssBoth
          TabOrder = 1
          ActiveCellFont.Charset = DEFAULT_CHARSET
          ActiveCellFont.Color = clWindowText
          ActiveCellFont.Height = -11
          ActiveCellFont.Name = 'MS Sans Serif'
          ActiveCellFont.Style = [fsBold]
          ColumnHeaders.Strings = (
            'No.'
            #53076#46300
            #44264#46300#47749)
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
          FilterDropDown.Height = 200
          FilterDropDown.Width = 200
          FilterDropDownClear = '(All)'
          FixedColWidth = 50
          FixedRowAlways = True
          FixedFont.Charset = DEFAULT_CHARSET
          FixedFont.Color = clWindowText
          FixedFont.Height = -11
          FixedFont.Name = 'Tahoma'
          FixedFont.Style = [fsBold]
          FloatFormat = '%.2f'
          Look = glSoft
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
          SelectionColor = 12937281
          SelectionTextColor = clWhite
          SortSettings.AutoColumnMerge = True
          SortSettings.Show = True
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
              ComboItems.Strings = (
                'Y'
                'N')
              DropDownCount = 8
              EditLength = 0
              Editor = edNormal
              FilterCaseSensitive = False
              Fixed = False
              Font.Charset = ANSI_CHARSET
              Font.Color = clWindowText
              Font.Height = -12
              Font.Name = 'Arial'
              Font.Style = []
              Header = 'No.'
              HeaderAlignment = taLeftJustify
              HeaderFont.Charset = ANSI_CHARSET
              HeaderFont.Color = clWindowText
              HeaderFont.Height = -12
              HeaderFont.Name = 'Arial'
              HeaderFont.Style = [fsBold]
              MinSize = 0
              MaxSize = 0
              Password = False
              PrintBorders = [cbTop, cbLeft, cbRight, cbBottom]
              PrintColor = clWhite
              PrintFont.Charset = ANSI_CHARSET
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
              Width = 50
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
              Font.Charset = ANSI_CHARSET
              Font.Color = clWindowText
              Font.Height = -12
              Font.Name = 'Arial'
              Font.Style = []
              Header = #53076#46300
              HeaderAlignment = taCenter
              HeaderFont.Charset = ANSI_CHARSET
              HeaderFont.Color = clWindowText
              HeaderFont.Height = -12
              HeaderFont.Name = 'Arial'
              HeaderFont.Style = [fsBold]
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
              Width = 62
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
              Font.Charset = ANSI_CHARSET
              Font.Color = clWindowText
              Font.Height = -12
              Font.Name = 'Arial'
              Font.Style = []
              Header = #44264#46300#47749
              HeaderAlignment = taCenter
              HeaderFont.Charset = ANSI_CHARSET
              HeaderFont.Color = clWindowText
              HeaderFont.Height = -12
              HeaderFont.Name = 'Arial'
              HeaderFont.Style = [fsBold]
              MinSize = 0
              MaxSize = 0
              Password = False
              PrintBorders = [cbTop, cbLeft, cbRight, cbBottom]
              PrintColor = clWhite
              PrintFont.Charset = ANSI_CHARSET
              PrintFont.Color = clWindowText
              PrintFont.Height = -13
              PrintFont.Name = #44404#47548#52404
              PrintFont.Style = []
              ReadOnly = True
              ShowBands = False
              SortStyle = ssAutomatic
              SpinMax = 0
              SpinMin = 0
              SpinStep = 1
              Tag = 0
              Width = 166
            end>
          ColWidths = (
            50
            62
            166)
        end
      end
      object Panel6: TPanel
        Left = 361
        Top = 0
        Width = 377
        Height = 345
        Align = alClient
        TabOrder = 1
        object GroupBox3: TGroupBox
          Left = 1
          Top = 1
          Width = 375
          Height = 98
          Align = alTop
          Color = clCream
          ParentColor = False
          TabOrder = 0
          object GroupBox4: TGroupBox
            Left = 2
            Top = 38
            Width = 273
            Height = 58
            Align = alLeft
            Caption = #49888#44508#53076#46300#46321#47197
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clNavy
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 0
            object ed_code1: TEdit
              Left = 4
              Top = 25
              Width = 157
              Height = 20
              ImeName = 'Microsoft Office IME 2007'
              TabOrder = 0
            end
            object btn_codesave1: TBitBtn
              Left = 171
              Top = 22
              Width = 90
              Height = 27
              Caption = #49888#44508#51200#51109
              Font.Charset = ANSI_CHARSET
              Font.Color = clBlack
              Font.Height = -12
              Font.Name = 'Arial'
              Font.Style = []
              ParentFont = False
              TabOrder = 1
              OnClick = btn_codesave1Click
              Glyph.Data = {
                46050000424D4605000000000000360000002800000012000000120000000100
                20000000000010050000130B0000130B00000000000000000000FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF006383A5FF6383A5FF6383A5FF6383
                A5FF6383A5FF6383A5FF605B65FF605B65FF928789FFC9C3C4FFC9C3C4FFC9C3
                C4FFFFFFFF00FFFFFF00FFFFFF00FFFFFF006383A5FF000079FF000079FF0000
                79FF000079FF000079FF000079FF55BFFFFF6383A5FF6383A5FF605B65FF605B
                65FF928789FFC9C3C4FFFFFFFF00FFFFFF00FFFFFF006383A5FF000079FF99A4
                C5FF99A4C5FF99A4C5FF99A4C5FF99A4C5FF99A4C5FF000079FF55BFFFFF55BF
                FFFF6383A5FF605B65FFC9C3C4FFC9C3C4FFFFFFFF00FFFFFF006383A5FF0000
                79FF99A4C5FF99A4C5FF99A4C5FF99A4C5FF99A4C5FF99A4C5FF99A4C5FF99A4
                C5FF000079FF55BFFFFF55BFFFFF6383A5FFFFFFFF00FFFFFF00FFFFFF006383
                A5FF000079FF99A4C5FFFEFEFEFF99A4C5FFFEFEFEFFFEFEFEFF99A4C5FFFEFE
                FEFFFEFEFEFF99A4C5FF99A4C5FF000079FF55BFFFFF55BFFFFF6383A5FFFFFF
                FF00FFFFFF006383A5FF000079FFFEFEFEFFFEFEFEFF99A4C5FFFEFEFEFFFEFE
                FEFF99A4C5FFFEFEFEFFFEFEFEFF99A4C5FFFEFEFEFF000079FF55BFFFFF55BF
                FFFF6383A5FFFFFFFF006383A5FF55BFFFFF000079FF000079FF000079FF0000
                79FF000079FF000079FF000079FF000079FF000079FF99A4C5FFFEFEFEFFFEFE
                FEFF000079FF55BFFFFF55BFFFFF6383A5FF6383A5FFAADFFFFF000079FFAADF
                FFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFF0000
                79FF000079FFFEFEFEFF000079FF55BFFFFF55BFFFFF6383A5FF6383A5FFAADF
                FFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADF
                FFFFAADFFFFFAADFFFFFAADFFFFF000079FF000079FF55BFFFFF55BFFFFF6383
                A5FF6383A5FFAADFFFFFAADFFFFFAADFFFFFAADFFFFF99CCFFFFAADFFFFFAADF
                FFFF99CCFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFF0099E9FF0099E9FF0099
                E9FF55BFFFFF6383A5FF6383A5FFAADFFFFFAADFFFFFAADFFFFFAADFFFFF0000
                00FF99CCFFFFAADFFFFF000000FF000000FFAADFFFFFAADFFFFFAADFFFFF0099
                E9FF0099E9FF0099E9FF55BFFFFF6383A5FF6383A5FFAADFFFFFAADFFFFF0000
                00FF000000FF605B65FFAADFFFFFAADFFFFFAADFFFFF605B65FF000000FF0000
                00FF000000FFAADFFFFFAADFFFFF55BFFFFF55BFFFFF6383A5FFFFFFFF006383
                A5FFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADF
                FFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFF55BFFFFF6383A5FFFFFF
                FF00FFFFFF006383A5FFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADF
                FFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFF55BFFFFF55BF
                FFFF6383A5FFFFFFFF00FFFFFF00FFFFFF006383A5FF000000FFAADFFFFFAADF
                FFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFF000000FF55BF
                FFFF55BFFFFF6383A5FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF003E5D
                79FF000000FFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFF000000FF0000
                00FF55BFFFFF55BFFFFF6383A5FFFFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF006383A5FF6383A5FFAADFFFFFAADFFFFFAADFFFFFAADF
                FFFFAADFFFFF55BFFFFF6383A5FF6383A5FFFFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF006383A5FF6383
                A5FF6383A5FF6383A5FF6383A5FF6383A5FFFFFFFF00FFFFFF00FFFFFF00FFFF
                FF00FFFFFF00FFFFFF00}
            end
          end
          object Panel8: TPanel
            Left = 2
            Top = 14
            Width = 371
            Height = 24
            Align = alTop
            Caption = #44592#44277#49548' '#47749
            Color = clCream
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clNavy
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 1
          end
          object btn_search1: TBitBtn
            Left = 278
            Top = 60
            Width = 73
            Height = 27
            Caption = #51312#54924
            Font.Charset = ANSI_CHARSET
            Font.Color = clBlack
            Font.Height = -12
            Font.Name = 'Arial'
            Font.Style = []
            ParentFont = False
            TabOrder = 2
            OnClick = btn_search1Click
            Glyph.Data = {
              46050000424D4605000000000000360000002800000012000000120000000100
              20000000000010050000130B0000130B00000000000000000000FFFFFF00FFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF006383A5FF6383A5FF6383A5FF6383
              A5FF6383A5FF6383A5FF605B65FF605B65FF928789FFC9C3C4FFC9C3C4FFC9C3
              C4FFFFFFFF00FFFFFF00FFFFFF00FFFFFF006383A5FF6383A5FF55BFFFFF55BF
              FFFF55BFFFFF55BFFFFF55BFFFFF55BFFFFF6383A5FF6383A5FF605B65FF605B
              65FF928789FFC9C3C4FFFFFFFF00FFFFFF00FFFFFF006383A5FF55BFFFFF55BF
              FFFF55BFFFFF55BFFFFF55BFFFFF55BFFFFF55BFFFFF55BFFFFF55BFFFFF55BF
              FFFF6383A5FF182F43FFC9C3C4FFC9C3C4FFFFFFFF00FFFFFF006383A5FF55BF
              FFFF55BFFFFFAADFFFFF000079FF000079FF000079FF000079FF000079FF55BF
              FFFF55BFFFFF55BFFFFF45728DFF8CBFDDFF425D7AFFFFFFFF00FFFFFF006383
              A5FF55BFFFFF55BFFFFFAADFFFFF000079FFAADFFFFFAADFFFFFAADFFFFFAADF
              FFFFAADFFFFF000079FFAADFFFFF55BFFFFF8CBFDDFF8CBFDDFF8CBFDDFF182F
              43FFFFFFFF006383A5FF55BFFFFFAADFFFFF000079FFAADFFFFFAADFFFFFAADF
              FFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFF000079FFAADFFFFF8CBFDDFF182F
              43FF8CBFDDFF182F43FF6383A5FF55BFFFFFAADFFFFFAADFFFFFAADFFFFFAADF
              FFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADF
              FFFFAADFFFFF182F43FF8CBFDDFF182F43FF6383A5FFAADFFFFF0099E9FF0099
              E9FFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFF0099
              E9FF107DB6FF547485FF43474AFF627684FF36475CFF182F43FF6383A5FFAADF
              FFFF0099E9FF0099E9FFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADF
              FFFFAADFFFFF266281FFA1ACB2FFFEFEFEFFFEFEFEFFDAD9D8FFAAA8A6FFABAB
              ABFF6383A5FFAADFFFFFAADFFFFFAADFFFFF64565AFF000000FFAADFFFFFAADF
              FFFFAADFFFFF64565AFF181818FF5A5D5FFFFEFEFEFFFEFEFEFFFEFEFEFFFEFE
              FEFFFEFEFEFF595959FF6383A5FFAADFFFFFAADFFFFFAADFFFFF64565AFF0000
              00FFAADFFFFFAADFFFFFAADFFFFF64565AFF535353FFFEFEFEFFFEFEFEFFA7A7
              A7FFFEFEFEFFFEFEFEFFFEFEFEFF717171FF6383A5FFAADFFFFFAADFFFFFAADF
              FFFF64565AFF000000FFAADFFFFFAADFFFFFAADFFFFF64565AFF848484FFFEFE
              FEFFFEFEFEFF4C4C4CFFFEFEFEFFFEFEFEFFFEFEFEFF565656FFFFFFFF006383
              A5FFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADF
              FFFF7A7A7AFFFEFEFEFF7A7A7AFFFEFEFEFFFEFEFEFFFEFEFEFFFEFEFEFF5656
              56FFFFFFFF006383A5FFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADF
              FFFFAADFFFFFAADFFFFF7A7A7AFF7A7A7AFFFEFEFEFFFEFEFEFFFEFEFEFFFEFE
              FEFFFCFCFCFF565656FFFFFFFF00FFFFFF00000000FFAADFFFFFAADFFFFF0000
              00FFAADFFFFFAADFFFFFAADFFFFF000000FF535353FFFEFEFEFFFEFEFEFF6666
              66FFF4F4F4FF6C6C6CFFFEFEFEFF565656FFFFFFFF00FFFFFF00FFFFFF000000
              00FF000000FFAADFFFFFAADFFFFFAADFFFFFAADFFFFFAADFFFFF000000FF5353
              53FFFEFEFEFF565656FFF9F9F9FF808080FFFEFEFEFF808080FFFFFFFF00FFFF
              FF00FFFFFF00FFFFFF006383A5FF6383A5FFAADFFFFFAADFFFFFAADFFFFFAADF
              FFFF55BFFFFF535353FFFEFEFEFF404040FFF9F9F9FF808080FF404040FFFFFF
              FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF006383A5FF6383
              A5FF6383A5FF6383A5FF6383A5FF6383A5FF535353FFF1F1F1FF404040FFFFFF
              FF00FFFFFF00FFFFFF00}
          end
        end
        object StringGrid4: TAdvColumnGrid
          Left = 1
          Top = 99
          Width = 375
          Height = 245
          Cursor = crDefault
          Align = alClient
          ColCount = 3
          DefaultRowHeight = 21
          FixedColor = 15132390
          FixedCols = 0
          RowCount = 2
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRangeSelect, goDrawFocusSelected, goTabs]
          ParentFont = False
          ScrollBars = ssBoth
          TabOrder = 1
          ActiveCellFont.Charset = DEFAULT_CHARSET
          ActiveCellFont.Color = clWindowText
          ActiveCellFont.Height = -11
          ActiveCellFont.Name = 'MS Sans Serif'
          ActiveCellFont.Style = [fsBold]
          ColumnHeaders.Strings = (
            'No.'
            #53076#46300
            #44264#46300#47749)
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
          FilterDropDown.Height = 200
          FilterDropDown.Width = 200
          FilterDropDownClear = '(All)'
          FixedColWidth = 50
          FixedRowAlways = True
          FixedFont.Charset = DEFAULT_CHARSET
          FixedFont.Color = clWindowText
          FixedFont.Height = -11
          FixedFont.Name = 'Tahoma'
          FixedFont.Style = [fsBold]
          FloatFormat = '%.2f'
          Look = glSoft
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
          SelectionColor = 12937281
          SelectionTextColor = clWhite
          SortSettings.AutoColumnMerge = True
          SortSettings.Show = True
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
              ComboItems.Strings = (
                'Y'
                'N')
              DropDownCount = 8
              EditLength = 0
              Editor = edNormal
              FilterCaseSensitive = False
              Fixed = False
              Font.Charset = ANSI_CHARSET
              Font.Color = clWindowText
              Font.Height = -12
              Font.Name = 'Arial'
              Font.Style = []
              Header = 'No.'
              HeaderAlignment = taLeftJustify
              HeaderFont.Charset = ANSI_CHARSET
              HeaderFont.Color = clWindowText
              HeaderFont.Height = -12
              HeaderFont.Name = 'Arial'
              HeaderFont.Style = [fsBold]
              MinSize = 0
              MaxSize = 0
              Password = False
              PrintBorders = [cbTop, cbLeft, cbRight, cbBottom]
              PrintColor = clWhite
              PrintFont.Charset = ANSI_CHARSET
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
              Width = 50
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
              Font.Charset = ANSI_CHARSET
              Font.Color = clWindowText
              Font.Height = -12
              Font.Name = 'Arial'
              Font.Style = []
              Header = #53076#46300
              HeaderAlignment = taCenter
              HeaderFont.Charset = ANSI_CHARSET
              HeaderFont.Color = clWindowText
              HeaderFont.Height = -12
              HeaderFont.Name = 'Arial'
              HeaderFont.Style = [fsBold]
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
              Width = 62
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
              Font.Charset = ANSI_CHARSET
              Font.Color = clWindowText
              Font.Height = -12
              Font.Name = 'Arial'
              Font.Style = []
              Header = #44264#46300#47749
              HeaderAlignment = taCenter
              HeaderFont.Charset = ANSI_CHARSET
              HeaderFont.Color = clWindowText
              HeaderFont.Height = -12
              HeaderFont.Name = 'Arial'
              HeaderFont.Style = [fsBold]
              MinSize = 0
              MaxSize = 0
              Password = False
              PrintBorders = [cbTop, cbLeft, cbRight, cbBottom]
              PrintColor = clWhite
              PrintFont.Charset = ANSI_CHARSET
              PrintFont.Color = clWindowText
              PrintFont.Height = -13
              PrintFont.Name = #44404#47548#52404
              PrintFont.Style = []
              ReadOnly = True
              ShowBands = False
              SortStyle = ssAutomatic
              SpinMax = 0
              SpinMin = 0
              SpinStep = 1
              Tag = 0
              Width = 166
            end>
          ColWidths = (
            50
            62
            166)
        end
      end
    end
  end
end
