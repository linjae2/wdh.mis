object GC1900S8: TGC1900S8
  Left = 250
  Top = 221
  BorderStyle = bsNone
  Caption = 'GC1900S8 '#44144#47000#52376#50896#51109' '#51312#54924
  ClientHeight = 623
  ClientWidth = 915
  Color = clBtnFace
  Font.Charset = ANSI_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = #44404#47548#52404
  Font.Style = []
  FormStyle = fsMDIChild
  KeyPreview = True
  OldCreateOrder = False
  Position = poScreenCenter
  Visible = True
  OnClose = FormClose
  OnKeyDown = FormKeyDown
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 12
  object PageControl1: TPageControl
    Left = 0
    Top = 0
    Width = 915
    Height = 581
    ActivePage = ts_data1
    Align = alClient
    TabOrder = 0
    object ts_data1: TTabSheet
      Caption = #44144#47000#52376#50896#51109'('#51092#50529')'
      object AdvColumnGrid1: TAdvColumnGrid
        Left = 0
        Top = 175
        Width = 907
        Height = 379
        Cursor = crDefault
        Align = alClient
        ColCount = 8
        DefaultRowHeight = 21
        FixedCols = 0
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Tahoma'
        Font.Style = []
        Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRangeSelect, goDrawFocusSelected]
        ParentFont = False
        ScrollBars = ssBoth
        TabOrder = 0
        OnDblClick = AdvColumnGrid1DblClick
        OnGetCellColor = AdvColumnGrid1GetCellColor
        OnCanEditCell = AdvColumnGrid1CanEditCell
        ActiveCellFont.Charset = DEFAULT_CHARSET
        ActiveCellFont.Color = clWindowText
        ActiveCellFont.Height = -11
        ActiveCellFont.Name = 'Tahoma'
        ActiveCellFont.Style = [fsBold]
        ColumnHeaders.Strings = (
          #53076#46300
          #44144#47000#52376#47749
          #44228#51221#53076#46300
          #44228#51221#47749
          #51204#44592'('#50900')'#51060#50900
          #51613' '#44032
          #44048' '#49548
          #51092' '#50529)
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
        FixedColWidth = 53
        FixedFont.Charset = DEFAULT_CHARSET
        FixedFont.Color = clWindowText
        FixedFont.Height = -11
        FixedFont.Name = 'Tahoma'
        FixedFont.Style = [fsBold]
        FloatFormat = '%.On'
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
        SearchFooter.HintFindNext = 'Find next occurence'
        SearchFooter.HintFindPrev = 'Find previous occurence'
        SearchFooter.HintHighlight = 'Highlight occurences'
        SearchFooter.MatchCaseCaption = 'Match case'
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
            Font.Charset = ANSI_CHARSET
            Font.Color = clWindowText
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = []
            Header = #53076#46300
            HeaderAlignment = taCenter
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
            Width = 53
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
            FloatFormat = '%.0n'
            Font.Charset = ANSI_CHARSET
            Font.Color = clWindowText
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = []
            Header = #44144#47000#52376#47749
            HeaderAlignment = taCenter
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
            Width = 105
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
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = []
            Header = #44228#51221#53076#46300
            HeaderAlignment = taCenter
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
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = []
            Header = #44228#51221#47749
            HeaderAlignment = taCenter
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
            FloatFormat = '%.0n'
            Font.Charset = ANSI_CHARSET
            Font.Color = clWindowText
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = []
            Header = #51204#44592'('#50900')'#51060#50900
            HeaderAlignment = taCenter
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
            Width = 171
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
            FloatFormat = '%.0n'
            Font.Charset = ANSI_CHARSET
            Font.Color = clWindowText
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = []
            Header = #51613' '#44032
            HeaderAlignment = taCenter
            HeaderFont.Charset = ANSI_CHARSET
            HeaderFont.Color = clWindowText
            HeaderFont.Height = -12
            HeaderFont.Name = 'Tahoma'
            HeaderFont.Style = []
            MinSize = 0
            MaxSize = 0
            Password = False
            PrintBorders = [cbTop, cbLeft, cbRight, cbBottom]
            PrintColor = clWhite
            PrintFont.Charset = ANSI_CHARSET
            PrintFont.Color = clWindowText
            PrintFont.Height = -12
            PrintFont.Name = 'Tahoma'
            PrintFont.Style = []
            ReadOnly = False
            ShowBands = False
            SortStyle = ssAutomatic
            SpinMax = 0
            SpinMin = 0
            SpinStep = 1
            Tag = 0
            Width = 152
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
            FloatFormat = '%.0n'
            Font.Charset = ANSI_CHARSET
            Font.Color = clWindowText
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = []
            Header = #44048' '#49548
            HeaderAlignment = taCenter
            HeaderFont.Charset = ANSI_CHARSET
            HeaderFont.Color = clWindowText
            HeaderFont.Height = -12
            HeaderFont.Name = 'Tahoma'
            HeaderFont.Style = []
            MinSize = 0
            MaxSize = 0
            Password = False
            PrintBorders = [cbTop, cbLeft, cbRight, cbBottom]
            PrintColor = clWhite
            PrintFont.Charset = ANSI_CHARSET
            PrintFont.Color = clWindowText
            PrintFont.Height = -12
            PrintFont.Name = 'Tahoma'
            PrintFont.Style = []
            ReadOnly = False
            ShowBands = False
            SortStyle = ssAutomatic
            SpinMax = 0
            SpinMin = 0
            SpinStep = 1
            Tag = 0
            Width = 150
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
            FloatFormat = '%.0n'
            Font.Charset = ANSI_CHARSET
            Font.Color = clWindowText
            Font.Height = -12
            Font.Name = 'Tahoma'
            Font.Style = []
            Header = #51092' '#50529
            HeaderAlignment = taCenter
            HeaderFont.Charset = ANSI_CHARSET
            HeaderFont.Color = clWindowText
            HeaderFont.Height = -12
            HeaderFont.Name = 'Tahoma'
            HeaderFont.Style = []
            MinSize = 0
            MaxSize = 0
            Password = False
            PrintBorders = [cbTop, cbLeft, cbRight, cbBottom]
            PrintColor = clWhite
            PrintFont.Charset = ANSI_CHARSET
            PrintFont.Color = clWindowText
            PrintFont.Height = -12
            PrintFont.Name = 'Tahoma'
            PrintFont.Style = []
            ReadOnly = False
            ShowBands = False
            SortStyle = ssAutomatic
            SpinMax = 0
            SpinMin = 0
            SpinStep = 1
            Tag = 0
            Width = 173
          end>
        ColWidths = (
          53
          105
          0
          0
          171
          152
          150
          173)
      end
      object Panel2: TPanel
        Left = 0
        Top = 0
        Width = 907
        Height = 175
        Align = alTop
        BevelOuter = bvNone
        TabOrder = 1
        object Label2: TLabel
          Left = 1
          Top = 159
          Width = 624
          Height = 12
          AutoSize = False
          Caption = #51312#54924#51088#47308#47484' '#45908#48660#53364#47533#54616#49884#47732' '#44288#47144' '#51068#51088#48324' '#50896#51109#51060' '#51312#54924#46121#45768#45796'.'
        end
        object Panel1: TPanel
          Left = 0
          Top = 0
          Width = 907
          Height = 157
          Align = alTop
          BevelOuter = bvNone
          TabOrder = 0
          object Label1: TLabel
            Left = 73
            Top = 29
            Width = 51
            Height = 12
            Alignment = taRightJustify
            AutoSize = False
            Caption = #51312#54924#44592#44036
          end
          object Label7: TLabel
            Left = 214
            Top = 29
            Width = 24
            Height = 12
            Caption = #48512#53552
          end
          object Label3: TLabel
            Left = 73
            Top = 53
            Width = 51
            Height = 12
            Alignment = taRightJustify
            AutoSize = False
            Caption = #44228#51221#44284#47785
          end
          object Label4: TLabel
            Left = 76
            Top = 75
            Width = 48
            Height = 12
            Alignment = taRightJustify
            AutoSize = False
            Caption = #44144#47000#52376
          end
          object Label12: TLabel
            Left = 363
            Top = 75
            Width = 48
            Height = 12
            AutoSize = False
            Caption = #48512#53552
          end
          object Label13: TLabel
            Left = 363
            Top = 53
            Width = 48
            Height = 12
            AutoSize = False
            Caption = #48512#53552
          end
          object Bevel3: TBevel
            Left = 4
            Top = 154
            Width = 875
            Height = 2
          end
          object Bevel4: TBevel
            Left = 4
            Top = 95
            Width = 875
            Height = 2
          end
          object Label18: TLabel
            Left = 76
            Top = 114
            Width = 48
            Height = 12
            Alignment = taRightJustify
            AutoSize = False
            Caption = '('#47785')'
          end
          object Label19: TLabel
            Left = 413
            Top = 114
            Width = 36
            Height = 12
            AutoSize = False
            Caption = '('#49464#47785')'
          end
          object bbt_back1: TSpeedButton
            Left = 808
            Top = 109
            Width = 35
            Height = 22
            Hint = #51060#51204#44228#51221
            Enabled = False
            Flat = True
            Glyph.Data = {
              F6050000424DF60500000000000036040000280000001A000000100000000100
              080000000000C0010000CE0E0000D80E00000001000000000000FFFFFF00FFFF
              FF00F3DC9A00CFA4630079540000000000000000000000000000000000000000
              0000000000000000000000000000000000000000000000000000000070005B00
              2E00F7BF47001684000000001600AF1BC400000000004602000074840200B83C
              0000771600003F2727000000AF003F2727007A84840097160400000000000000
              F900B77F7100B4000000000084000000840010000000010000006684E500FFFF
              AF007A84CB009716FF00AF1B01000000AF0000004C00BC8400000300F900B77F
              15005F1700007100B400000084005409000000004C0002007700942547000000
              7100B400000084004C0002004C0002000000000000000000DC00582547000100
              A000AF1B7100B4004C0002009400020000000000E8004C695F007685AF000002
              03002F2F0400B40537007685AF0000020300104F4800000000007685AF00AF1B
              23005A6A5F007685AF00000203005409B200A1265F0001000000F3C31F002A00
              2E00000000005409F400AF1B0A000A800200432000007100B4000000F3001F02
              7100B400000000000000000000000000EF007685C2005F174C000200110003E1
              0000000000000000EF00EF510000010084004C695F00F485AF00020000002F2F
              A000AA083700F485AF0002000000304F48000A800A00F485AF00AF1BBF005A6A
              5F00F485AF0002000000771630000A8002000A200200EF510000D68533005F17
              F400AF1B020000004C00000077000000EF001C86D8003F170000010002000002
              000000000000F485AF000000EF005D005400000200002A002E00F3C31F007100
              B4000000A400020088000094DB0000000000EF514C0002001200AE4200001287
              C3005717C800120100000C005D004C54020077169C0000000C00000000005409
              2000880E88002000540000000100315B4C0002006E0039035F00000000000002
              880020004C0002003E009C865D009716000000000000880E20008C078C002000
              8800000000000002000000000200DAC400000600A2009716D600F7BF37000000
              AC005B003F0000004400F7BF8800000074005D0020000000E0005B005D00B77F
              010000008C0000000000000020000000880000000000000274005D0090005B00
              4700B77F20000000880000000000000274005D008900B77F000000028A00B77F
              DC005D000000000005000000EF00F0430000F84301002887620017016500F843
              01002F016A00F34A170064132F00F0430000F84301006A875B0052875B000000
              000001003B0001000000F84301004F032F00EF00000000326A00688700000C00
              0100FC43EF00624E9900400000004F03BF000000000060650000B86A3000E22B
              20000200FE008D31BB002000FE00FF05A2000054E8005D00F0000000AE00627F
              1700657FF000177EEE00AE5DAE00FF05F000AC114700EEDDAE00000000000000
              0000000000000000030300000000000000000000000000000000000000000000
              0000040402020000000000000000000000000000000000000000000004040303
              0202000000000000000000000000000000000000000004040303030302020000
              0000000000000000000000000000000004040303030303030404040404040404
              0404030300000000000004040303030303030303030303030303030303030202
              0000000004040303030303030303030303030303030303030303020200000404
              0303030303030303030303030303030303030303030302020000020203030303
              0303030303030303030303030303030303030202000000000202030303030303
              0303030303030303030303030303020200000000000002020303030303030303
              0303030303030303030302020000000000000000020203030303030302020202
              0202020202020202000000000000000000000202030303030202000000000000
              0000000000000000000000000000000002020303020200000000000000000000
              0000000000000000000000000000020202020000000000000000000000000000
              0000000000000000000000000202000000000000000000000000}
            Margin = 0
            ParentShowHint = False
            ShowHint = True
            OnClick = bbt_back1Click
          end
          object bbt_next1: TSpeedButton
            Left = 845
            Top = 109
            Width = 35
            Height = 22
            Hint = #45796#51020#44228#51221
            Enabled = False
            Flat = True
            Glyph.Data = {
              F6050000424DF60500000000000036040000280000001A000000100000000100
              080000000000C0010000CE0E0000D80E00000001000000000000FFFFFF00FFFF
              FF00F3DC9A00CFA4630079540000000000000000000000000000000000000000
              0000000000000000000000000000000000000000000000000000000070005B00
              2E00F7BF47001684000000001600AF1BC400000000004602000074840200B83C
              0000771600003F2727000000AF003F2727007A84840097160400000000000000
              F900B77F7100B4000000000084000000840010000000010000006684E500FFFF
              AF007A84CB009716FF00AF1B01000000AF0000004C00BC8400000300F900B77F
              15005F1700007100B400000084005409000000004C0002007700942547000000
              7100B400000084004C0002004C0002000000000000000000DC00582547000100
              A000AF1B7100B4004C0002009400020000000000E8004C695F007685AF000002
              03002F2F0400B40537007685AF0000020300104F4800000000007685AF00AF1B
              23005A6A5F007685AF00000203005409B200A1265F0001000000F3C31F002A00
              2E00000000005409F400AF1B0A000A800200432000007100B4000000F3001F02
              7100B400000000000000000000000000EF007685C2005F174C000200110003E1
              0000000000000000EF00EF510000010084004C695F00F485AF00020000002F2F
              A000AA083700F485AF0002000000304F48000A800A00F485AF00AF1BBF005A6A
              5F00F485AF0002000000771630000A8002000A200200EF510000D68533005F17
              F400AF1B020000004C00000077000000EF001C86D8003F170000010002000002
              000000000000F485AF000000EF005D005400000200002A002E00F3C31F007100
              B4000000A400020088000094DB0000000000EF514C0002001200AE4200001287
              C3005717C800120100000C005D004C54020077169C0000000C00000000005409
              2000880E88002000540000000100315B4C0002006E0039035F00000000000002
              880020004C0002003E009C865D009716000000000000880E20008C078C002000
              8800000000000002000000000200DAC400000600A2009716D600F7BF37000000
              AC005B003F0000004400F7BF8800000074005D0020000000E0005B005D00B77F
              010000008C0000000000000020000000880000000000000274005D0090005B00
              4700B77F20000000880000000000000274005D008900B77F000000028A00B77F
              DC005D000000000005000000EF00F0430000F84301002887620017016500F843
              01002F016A00F34A170064132F00F0430000F84301006A875B0052875B000000
              000001003B0001000000F84301004F032F00EF00000000326A00688700000C00
              0100FC43EF00624E9900400000004F03BF000000000060650000B86A3000E22B
              20000200FE008D31BB002000FE00FF05A2000054E8005D00F0000000AE00627F
              1700657FF000177EEE00AE5DAE00FF05F000AC114700EEDDAE00010101010101
              0101010103030101010101010101010101010101000001010101010101010101
              0202040401010101010101010101010100000101010101010101010102020303
              0404010101010101010101010000010101010101010101010202030303030404
              0101010101010101000003030404040404040404040403030303030304040101
              0101010100000202030303030303030303030303030303030303040401010101
              0000020203030303030303030303030303030303030303030404010100000202
              0303030303030303030303030303030303030303030304040000020203030303
              0303030303030303030303030303030303030202000002020303030303030303
              0303030303030303030303030202010100000202030303030303030303030303
              0303030303030202010101010000020202020202020202020202030303030303
              0202010101010101000001010101010101010101020203030303020201010101
              0101010100000101010101010101010102020303020201010101010101010101
              0000010101010101010101010202020201010101010101010101010100000101
              0101010101010101020201010101010101010101010101010000}
            Margin = 0
            ParentShowHint = False
            ShowHint = True
            OnClick = bbt_next1Click
          end
          object dtp_from_dte: TDateTimePicker
            Tag = 1
            Left = 127
            Top = 25
            Width = 87
            Height = 20
            Date = 36130.448076273150000000
            Time = 36130.448076273150000000
            ImeName = #54620#44397#50612'('#54620#44544')'
            TabOrder = 0
          end
          object dtp_to_dte: TDateTimePicker
            Tag = 1
            Left = 250
            Top = 25
            Width = 87
            Height = 20
            Date = 36130.448076273150000000
            Time = 36130.448076273150000000
            ImeName = #54620#44397#50612'('#54620#44544')'
            TabOrder = 1
          end
          object bbt_select: TBitBtn
            Tag = 1
            Left = 712
            Top = 1
            Width = 90
            Height = 25
            Caption = #51312#54924'(&F)'
            TabOrder = 2
            OnClick = bbt_selectClick
            Glyph.Data = {
              36030000424D3603000000000000360000002800000010000000100000000100
              18000000000000030000120B0000120B00000000000000000000FFFFFFE2E2E2
              CBCBCBC9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9
              C993ABBE598FBD508ABAFFFFFFCBCBCBF9F9F9FCFCFCFCFCFCFCFCFCFCFCFCFC
              FCFCFCFCFCFCFCFCFCFCFCFCFCFCB5CADE6C9ECC92B9DE5088B9FFFFFFC9C9C9
              FCFCFCFCFCFCFCFCFCFCFCFCFCFCFCF8F3EEEEDBCBE6C6ABE6C5A9DFBB9CB6A3
              979CB8D36397C8B6CCE0FFFFFFC9C9C9FCFCFCFCFCFCFCFCFCFCFCFCFCFCFCE7
              D3C1F2DCC9F8E3CEF7E0C7F8E2CBF3D1B3B2A39997ADC3FFFFFFFFFFFFC9C9C9
              FCFCFCFCFCFCFCFCFCFCFCFCFBFBFBE5C4A8F5E5D6F4DAC1F3D8BDF3D8BDF8E3
              CCD9B69AC9C9C9FFFFFFFFFFFFC9C9C9FCFCFCFCFCFCFCFCFCFCFCFCFBFBFBE0
              BD9EF8EADCF4DDC6F4DCC4F3D8BDF8E2CDE4C1A4C9C9C9FFFFFFFFFFFFC9C9C9
              FCFCFCFCFCFCFCFCFCFCFCFCFCFCFCE6C6AAF3E4D6F6E0CAF5DEC6F5DEC5F8E6
              D3E0C2A8C9C9C9FFFFFFFFFFFFC9C9C9FCFCFCFCFCFCFCFCFCFCFCFCFCFCFCE1
              D2C2E9CDB4F5E7DBF8ECDFF2DDC9EBD0B8E2CFBDC9C9C9FFFFFFFFFFFFC9C9C9
              FCFCFCFCFCFCFCFCFCFCFCFCFCFCFCFBFCFCE2D3C1DAC6ACE1BFA0E5C4A7E3CD
              B6F5F9FAC9C9C9FFFFFFFFFFFFC9C9C9FCFCFCFCFCFCFCFCFCFCFCFCFCFCFCFB
              FBFBF8F8F8F5F5F5F2F2F2EFEFEFEDEDEDFCFCFCC9C9C9FFFFFFFFFFFFC9C9C9
              FCFCFCFBFBFBFCFCFCFCFCFCFBFBFBF8F8F8F5F5F5F1F1F1ECECECEAEAEAE6E6
              E6FCFCFCC9C9C9FFFFFFFFFFFFC9C9C9FCFCFCF9F9F9F9F9F9F9F9F9F7F7F7F6
              F6F6F2F2F2EBEBEBFCFCFCFCFCFCFCFCFCFCFCFCC9C9C9FFFFFFFFFFFFC9C9C9
              FCFCFCF7F7F7F9F9F9F7F7F7F7F7F7F3F3F3F0F0F0EAEAEAFCFCFCF6F6F6F4F4
              F4C5C5C5DFDFDFFFFFFFFFFFFFC9C9C9FBFBFBF4F4F4F5F5F5F5F5F5F5F5F5F1
              F1F1EFEFEFE9E9E9FCFCFCE7E7E7C3C3C3DFDFDFFFFFFFFFFFFFFFFFFFCCCCCC
              F8F8F8FBFBFBFCFCFCFCFCFCFCFCFCFCFCFCFCFCFCFCFCFCF8F8F8C2C2C2DFDF
              DFFFFFFFFFFFFFFFFFFFFFFFFFE3E3E3CCCCCCC9C9C9C9C9C9C9C9C9C9C9C9C9
              C9C9C9C9C9C9C9C9C9C9C9DFDFDFFFFFFFFFFFFFFFFFFFFFFFFF}
          end
          object bbtnDateSelector: TBitBtn
            Tag = 1
            Left = 338
            Top = 25
            Width = 20
            Height = 20
            Hint = 'getSearchDateRange(DTPR1, DTPR2);'
            Caption = #9679#9679#9679
            Font.Charset = HANGEUL_CHARSET
            Font.Color = 4227327
            Font.Height = -4
            Font.Name = #44404#47548#52404
            Font.Style = []
            ParentFont = False
            TabOrder = 3
            OnClick = bbtnDateSelectorClick
          end
          object bbt_exit: TBitBtn
            Tag = 1
            Left = 804
            Top = 1
            Width = 90
            Height = 25
            Cursor = crHandPoint
            Caption = #51333#47308'(&X)'
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clWindowText
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = []
            ParentFont = False
            TabOrder = 4
            OnClick = bbt_exitClick
            Glyph.Data = {
              36060000424D3606000000000000360400002800000020000000100000000100
              08000000000000020000730B0000730B00000001000000000000000000003300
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
              EEE8E8E8E8E8E8E8E8E8E8E8E8E8E8E8EEE8E8E8E8E8E8E8E8E8E8E8E8EEE3AC
              E3EEE8E8E8E8E8E8E8E8E8E8E8EEE8ACE3EEE8E8E8E8E8E8E8E8E8EEE3E28257
              57E2ACE3EEE8E8E8E8E8E8EEE8E2818181E2ACE8EEE8E8E8E8E8E382578282D7
              578181E2E3E8E8E8E8E8E881818181D7818181E2E8E8E8E8E8E857828989ADD7
              57797979EEE8E8E8E8E88181DEDEACD781818181EEE8E8E8E8E857898989ADD7
              57AAAAA2D7ADE8E8E8E881DEDEDEACD781DEDE81D7ACE8E8E8E857898989ADD7
              57AACEA3AD10E8E8E8E881DEDEDEACD781DEAC81AC81E8E8E8E85789825EADD7
              57ABCFE21110E8E8E8E881DE8181ACD781ACACE28181E8E8E8E8578957D7ADD7
              57ABDE101010101010E881DE56D7ACD781ACDE818181818181E857898257ADD7
              57E810101010101010E881DE8156ACD781E381818181818181E857898989ADD7
              57E882101010101010E881DEDEDEACD781E381818181818181E857898989ADD7
              57ACEE821110E8E8E8E881DEDEDEACD781ACEE818181E8E8E8E857898989ADD7
              57ABE8AB8910E8E8E8E881DEDEDEACD781ACE3ACDE81E8E8E8E857828989ADD7
              57ACE8A3E889E8E8E8E88181DEDEACD781ACE381E8DEE8E8E8E8E8DE5E8288D7
              57A2A2A2E8E8E8E8E8E8E8DE8181DED781818181E8E8E8E8E8E8E8E8E8AC8257
              57E8E8E8E8E8E8E8E8E8E8E8E8AC818181E8E8E8E8E8E8E8E8E8}
            NumGlyphs = 2
          end
          object cb_acctcd1: TComboBox
            Tag = 1
            Left = 176
            Top = 49
            Width = 184
            Height = 20
            Hint = 'edt_acctcd1'
            Style = csDropDownList
            ImeName = #54620#44397#50612'('#54620#44544')'
            ItemHeight = 12
            TabOrder = 5
            OnChange = cb_acctcd1Change
          end
          object cb_vendorcd1: TComboBox
            Tag = 1
            Left = 176
            Top = 71
            Width = 184
            Height = 20
            Hint = 'edt_Vendorcd1'
            Style = csDropDownList
            ImeName = #54620#44397#50612'('#54620#44544')'
            ItemHeight = 12
            TabOrder = 6
            OnChange = cb_acctcd1Change
          end
          object edt_acctcd1: TEdit
            Tag = 1
            Left = 127
            Top = 49
            Width = 48
            Height = 20
            Hint = 'cb_acctcd1'
            ImeName = 'Microsoft IME 2003'
            TabOrder = 7
            Text = 'edt_acctcd1'
            OnChange = edt_acctcd1Change
          end
          object edt_Vendorcd1: TEdit
            Tag = 1
            Left = 127
            Top = 71
            Width = 48
            Height = 20
            Hint = 'cb_vendorcd1'
            ImeName = 'Microsoft IME 2003'
            TabOrder = 8
            Text = 'Edit1'
            OnChange = edt_acctcd1Change
          end
          object edt_acctcd2: TEdit
            Tag = 1
            Left = 452
            Top = 49
            Width = 48
            Height = 20
            Hint = 'cb_acctcd2'
            ImeName = 'Microsoft IME 2003'
            TabOrder = 9
            Text = 'edt_acctcd'
            OnChange = edt_acctcd1Change
          end
          object cb_acctcd2: TComboBox
            Tag = 1
            Left = 501
            Top = 49
            Width = 184
            Height = 20
            Hint = 'edt_acctcd2'
            Style = csDropDownList
            ImeName = #54620#44397#50612'('#54620#44544')'
            ItemHeight = 12
            TabOrder = 10
            OnChange = cb_acctcd1Change
          end
          object edt_Vendorcd2: TEdit
            Tag = 1
            Left = 452
            Top = 71
            Width = 48
            Height = 20
            Hint = 'cb_vendorcd2'
            ImeName = 'Microsoft IME 2003'
            TabOrder = 11
            Text = 'Edit1'
            OnChange = edt_acctcd1Change
          end
          object cb_vendorcd2: TComboBox
            Tag = 1
            Left = 501
            Top = 71
            Width = 184
            Height = 20
            Hint = 'edt_Vendorcd2'
            Style = csDropDownList
            ImeName = #54620#44397#50612'('#54620#44544')'
            ItemHeight = 12
            TabOrder = 12
            OnChange = cb_acctcd1Change
          end
          object ed_sup_acct_nm1: TEdit
            Left = 127
            Top = 111
            Width = 232
            Height = 20
            TabStop = False
            Color = 14342874
            ImeName = #54620#44397#50612'('#54620#44544')'
            ReadOnly = True
            TabOrder = 13
          end
          object ed_acct_nm1: TEdit
            Left = 452
            Top = 111
            Width = 232
            Height = 20
            TabStop = False
            Color = 14342874
            ImeName = #54620#44397#50612'('#54620#44544')'
            ReadOnly = True
            TabOrder = 14
          end
        end
      end
    end
    object TabSheet1: TTabSheet
      Caption = #44144#47000#52376#50896#51109'('#50896#51109')'
      ImageIndex = 2
      object Panel4: TPanel
        Left = 0
        Top = 0
        Width = 907
        Height = 175
        Align = alTop
        BevelOuter = bvNone
        TabOrder = 0
        object Label14: TLabel
          Left = 1
          Top = 159
          Width = 624
          Height = 12
          AutoSize = False
          Caption = #51312#54924#51088#47308#47484' '#45908#48660#53364#47533#54616#49884#47732' '#44288#47144' '#44208#49328#51204#54364#47484' '#50672#44208#54616#50668' '#51312#54924#54633#45768#45796'.'
        end
        object Panel5: TPanel
          Left = 0
          Top = 0
          Width = 907
          Height = 157
          Align = alTop
          BevelOuter = bvNone
          TabOrder = 0
          object Label5: TLabel
            Tag = 2
            Left = 73
            Top = 29
            Width = 51
            Height = 12
            Alignment = taRightJustify
            AutoSize = False
            Caption = #51312#54924#44592#44036
          end
          object Label6: TLabel
            Tag = 2
            Left = 214
            Top = 29
            Width = 24
            Height = 12
            Caption = #48512#53552
          end
          object Label8: TLabel
            Tag = 2
            Left = 73
            Top = 53
            Width = 51
            Height = 12
            Alignment = taRightJustify
            AutoSize = False
            Caption = #44228#51221#44284#47785
          end
          object Label9: TLabel
            Tag = 2
            Left = 76
            Top = 75
            Width = 48
            Height = 12
            Alignment = taRightJustify
            AutoSize = False
            Caption = #44144#47000#52376
          end
          object Label10: TLabel
            Tag = 2
            Left = 363
            Top = 75
            Width = 48
            Height = 12
            AutoSize = False
            Caption = #48512#53552
          end
          object Label11: TLabel
            Tag = 2
            Left = 363
            Top = 53
            Width = 48
            Height = 12
            AutoSize = False
            Caption = #48512#53552
          end
          object Bevel1: TBevel
            Left = 4
            Top = 154
            Width = 875
            Height = 2
          end
          object Bevel2: TBevel
            Left = 4
            Top = 95
            Width = 875
            Height = 2
          end
          object Label15: TLabel
            Left = 76
            Top = 103
            Width = 48
            Height = 12
            Alignment = taRightJustify
            AutoSize = False
            Caption = '('#47785')'
          end
          object Label16: TLabel
            Left = 413
            Top = 103
            Width = 36
            Height = 12
            AutoSize = False
            Caption = '('#49464#47785')'
          end
          object bbt_back: TSpeedButton
            Left = 808
            Top = 98
            Width = 35
            Height = 22
            Hint = #51060#51204#44228#51221
            Enabled = False
            Flat = True
            Glyph.Data = {
              F6050000424DF60500000000000036040000280000001A000000100000000100
              080000000000C0010000CE0E0000D80E00000001000000000000FFFFFF00FFFF
              FF00F3DC9A00CFA4630079540000000000000000000000000000000000000000
              0000000000000000000000000000000000000000000000000000000070005B00
              2E00F7BF47001684000000001600AF1BC400000000004602000074840200B83C
              0000771600003F2727000000AF003F2727007A84840097160400000000000000
              F900B77F7100B4000000000084000000840010000000010000006684E500FFFF
              AF007A84CB009716FF00AF1B01000000AF0000004C00BC8400000300F900B77F
              15005F1700007100B400000084005409000000004C0002007700942547000000
              7100B400000084004C0002004C0002000000000000000000DC00582547000100
              A000AF1B7100B4004C0002009400020000000000E8004C695F007685AF000002
              03002F2F0400B40537007685AF0000020300104F4800000000007685AF00AF1B
              23005A6A5F007685AF00000203005409B200A1265F0001000000F3C31F002A00
              2E00000000005409F400AF1B0A000A800200432000007100B4000000F3001F02
              7100B400000000000000000000000000EF007685C2005F174C000200110003E1
              0000000000000000EF00EF510000010084004C695F00F485AF00020000002F2F
              A000AA083700F485AF0002000000304F48000A800A00F485AF00AF1BBF005A6A
              5F00F485AF0002000000771630000A8002000A200200EF510000D68533005F17
              F400AF1B020000004C00000077000000EF001C86D8003F170000010002000002
              000000000000F485AF000000EF005D005400000200002A002E00F3C31F007100
              B4000000A400020088000094DB0000000000EF514C0002001200AE4200001287
              C3005717C800120100000C005D004C54020077169C0000000C00000000005409
              2000880E88002000540000000100315B4C0002006E0039035F00000000000002
              880020004C0002003E009C865D009716000000000000880E20008C078C002000
              8800000000000002000000000200DAC400000600A2009716D600F7BF37000000
              AC005B003F0000004400F7BF8800000074005D0020000000E0005B005D00B77F
              010000008C0000000000000020000000880000000000000274005D0090005B00
              4700B77F20000000880000000000000274005D008900B77F000000028A00B77F
              DC005D000000000005000000EF00F0430000F84301002887620017016500F843
              01002F016A00F34A170064132F00F0430000F84301006A875B0052875B000000
              000001003B0001000000F84301004F032F00EF00000000326A00688700000C00
              0100FC43EF00624E9900400000004F03BF000000000060650000B86A3000E22B
              20000200FE008D31BB002000FE00FF05A2000054E8005D00F0000000AE00627F
              1700657FF000177EEE00AE5DAE00FF05F000AC114700EEDDAE00000000000000
              0000000000000000030300000000000000000000000000000000000000000000
              0000040402020000000000000000000000000000000000000000000004040303
              0202000000000000000000000000000000000000000004040303030302020000
              0000000000000000000000000000000004040303030303030404040404040404
              0404030300000000000004040303030303030303030303030303030303030202
              0000000004040303030303030303030303030303030303030303020200000404
              0303030303030303030303030303030303030303030302020000020203030303
              0303030303030303030303030303030303030202000000000202030303030303
              0303030303030303030303030303020200000000000002020303030303030303
              0303030303030303030302020000000000000000020203030303030302020202
              0202020202020202000000000000000000000202030303030202000000000000
              0000000000000000000000000000000002020303020200000000000000000000
              0000000000000000000000000000020202020000000000000000000000000000
              0000000000000000000000000202000000000000000000000000}
            Margin = 0
            ParentShowHint = False
            ShowHint = True
            OnClick = bbt_backClick
          end
          object bbt_next: TSpeedButton
            Left = 845
            Top = 98
            Width = 35
            Height = 22
            Hint = #45796#51020#44228#51221
            Enabled = False
            Flat = True
            Glyph.Data = {
              F6050000424DF60500000000000036040000280000001A000000100000000100
              080000000000C0010000CE0E0000D80E00000001000000000000FFFFFF00FFFF
              FF00F3DC9A00CFA4630079540000000000000000000000000000000000000000
              0000000000000000000000000000000000000000000000000000000070005B00
              2E00F7BF47001684000000001600AF1BC400000000004602000074840200B83C
              0000771600003F2727000000AF003F2727007A84840097160400000000000000
              F900B77F7100B4000000000084000000840010000000010000006684E500FFFF
              AF007A84CB009716FF00AF1B01000000AF0000004C00BC8400000300F900B77F
              15005F1700007100B400000084005409000000004C0002007700942547000000
              7100B400000084004C0002004C0002000000000000000000DC00582547000100
              A000AF1B7100B4004C0002009400020000000000E8004C695F007685AF000002
              03002F2F0400B40537007685AF0000020300104F4800000000007685AF00AF1B
              23005A6A5F007685AF00000203005409B200A1265F0001000000F3C31F002A00
              2E00000000005409F400AF1B0A000A800200432000007100B4000000F3001F02
              7100B400000000000000000000000000EF007685C2005F174C000200110003E1
              0000000000000000EF00EF510000010084004C695F00F485AF00020000002F2F
              A000AA083700F485AF0002000000304F48000A800A00F485AF00AF1BBF005A6A
              5F00F485AF0002000000771630000A8002000A200200EF510000D68533005F17
              F400AF1B020000004C00000077000000EF001C86D8003F170000010002000002
              000000000000F485AF000000EF005D005400000200002A002E00F3C31F007100
              B4000000A400020088000094DB0000000000EF514C0002001200AE4200001287
              C3005717C800120100000C005D004C54020077169C0000000C00000000005409
              2000880E88002000540000000100315B4C0002006E0039035F00000000000002
              880020004C0002003E009C865D009716000000000000880E20008C078C002000
              8800000000000002000000000200DAC400000600A2009716D600F7BF37000000
              AC005B003F0000004400F7BF8800000074005D0020000000E0005B005D00B77F
              010000008C0000000000000020000000880000000000000274005D0090005B00
              4700B77F20000000880000000000000274005D008900B77F000000028A00B77F
              DC005D000000000005000000EF00F0430000F84301002887620017016500F843
              01002F016A00F34A170064132F00F0430000F84301006A875B0052875B000000
              000001003B0001000000F84301004F032F00EF00000000326A00688700000C00
              0100FC43EF00624E9900400000004F03BF000000000060650000B86A3000E22B
              20000200FE008D31BB002000FE00FF05A2000054E8005D00F0000000AE00627F
              1700657FF000177EEE00AE5DAE00FF05F000AC114700EEDDAE00010101010101
              0101010103030101010101010101010101010101000001010101010101010101
              0202040401010101010101010101010100000101010101010101010102020303
              0404010101010101010101010000010101010101010101010202030303030404
              0101010101010101000003030404040404040404040403030303030304040101
              0101010100000202030303030303030303030303030303030303040401010101
              0000020203030303030303030303030303030303030303030404010100000202
              0303030303030303030303030303030303030303030304040000020203030303
              0303030303030303030303030303030303030202000002020303030303030303
              0303030303030303030303030202010100000202030303030303030303030303
              0303030303030202010101010000020202020202020202020202030303030303
              0202010101010101000001010101010101010101020203030303020201010101
              0101010100000101010101010101010102020303020201010101010101010101
              0000010101010101010101010202020201010101010101010101010100000101
              0101010101010101020201010101010101010101010101010000}
            Margin = 0
            ParentShowHint = False
            ShowHint = True
            OnClick = bbt_nextClick
          end
          object Label17: TLabel
            Left = 76
            Top = 124
            Width = 48
            Height = 12
            Alignment = taRightJustify
            AutoSize = False
            Caption = #44144#47000#52376
          end
          object bbt_back_v: TSpeedButton
            Left = 808
            Top = 124
            Width = 35
            Height = 22
            Hint = #51060#51204#44144#47000#52376
            Enabled = False
            Flat = True
            Glyph.Data = {
              F6050000424DF60500000000000036040000280000001A000000100000000100
              080000000000C0010000CE0E0000D80E00000001000000000000FFFFFF00FFFF
              FF00F3DC9A00CFA4630079540000000000000000000000000000000000000000
              0000000000000000000000000000000000000000000000000000000070005B00
              2E00F7BF47001684000000001600AF1BC400000000004602000074840200B83C
              0000771600003F2727000000AF003F2727007A84840097160400000000000000
              F900B77F7100B4000000000084000000840010000000010000006684E500FFFF
              AF007A84CB009716FF00AF1B01000000AF0000004C00BC8400000300F900B77F
              15005F1700007100B400000084005409000000004C0002007700942547000000
              7100B400000084004C0002004C0002000000000000000000DC00582547000100
              A000AF1B7100B4004C0002009400020000000000E8004C695F007685AF000002
              03002F2F0400B40537007685AF0000020300104F4800000000007685AF00AF1B
              23005A6A5F007685AF00000203005409B200A1265F0001000000F3C31F002A00
              2E00000000005409F400AF1B0A000A800200432000007100B4000000F3001F02
              7100B400000000000000000000000000EF007685C2005F174C000200110003E1
              0000000000000000EF00EF510000010084004C695F00F485AF00020000002F2F
              A000AA083700F485AF0002000000304F48000A800A00F485AF00AF1BBF005A6A
              5F00F485AF0002000000771630000A8002000A200200EF510000D68533005F17
              F400AF1B020000004C00000077000000EF001C86D8003F170000010002000002
              000000000000F485AF000000EF005D005400000200002A002E00F3C31F007100
              B4000000A400020088000094DB0000000000EF514C0002001200AE4200001287
              C3005717C800120100000C005D004C54020077169C0000000C00000000005409
              2000880E88002000540000000100315B4C0002006E0039035F00000000000002
              880020004C0002003E009C865D009716000000000000880E20008C078C002000
              8800000000000002000000000200DAC400000600A2009716D600F7BF37000000
              AC005B003F0000004400F7BF8800000074005D0020000000E0005B005D00B77F
              010000008C0000000000000020000000880000000000000274005D0090005B00
              4700B77F20000000880000000000000274005D008900B77F000000028A00B77F
              DC005D000000000005000000EF00F0430000F84301002887620017016500F843
              01002F016A00F34A170064132F00F0430000F84301006A875B0052875B000000
              000001003B0001000000F84301004F032F00EF00000000326A00688700000C00
              0100FC43EF00624E9900400000004F03BF000000000060650000B86A3000E22B
              20000200FE008D31BB002000FE00FF05A2000054E8005D00F0000000AE00627F
              1700657FF000177EEE00AE5DAE00FF05F000AC114700EEDDAE00000000000000
              0000000000000000030300000000000000000000000000000000000000000000
              0000040402020000000000000000000000000000000000000000000004040303
              0202000000000000000000000000000000000000000004040303030302020000
              0000000000000000000000000000000004040303030303030404040404040404
              0404030300000000000004040303030303030303030303030303030303030202
              0000000004040303030303030303030303030303030303030303020200000404
              0303030303030303030303030303030303030303030302020000020203030303
              0303030303030303030303030303030303030202000000000202030303030303
              0303030303030303030303030303020200000000000002020303030303030303
              0303030303030303030302020000000000000000020203030303030302020202
              0202020202020202000000000000000000000202030303030202000000000000
              0000000000000000000000000000000002020303020200000000000000000000
              0000000000000000000000000000020202020000000000000000000000000000
              0000000000000000000000000202000000000000000000000000}
            Margin = 0
            ParentShowHint = False
            ShowHint = True
            OnClick = bbt_back_vClick
          end
          object bbt_next_v: TSpeedButton
            Left = 845
            Top = 124
            Width = 35
            Height = 22
            Hint = #45796#51020#44144#47000#52376
            Enabled = False
            Flat = True
            Glyph.Data = {
              F6050000424DF60500000000000036040000280000001A000000100000000100
              080000000000C0010000CE0E0000D80E00000001000000000000FFFFFF00FFFF
              FF00F3DC9A00CFA4630079540000000000000000000000000000000000000000
              0000000000000000000000000000000000000000000000000000000070005B00
              2E00F7BF47001684000000001600AF1BC400000000004602000074840200B83C
              0000771600003F2727000000AF003F2727007A84840097160400000000000000
              F900B77F7100B4000000000084000000840010000000010000006684E500FFFF
              AF007A84CB009716FF00AF1B01000000AF0000004C00BC8400000300F900B77F
              15005F1700007100B400000084005409000000004C0002007700942547000000
              7100B400000084004C0002004C0002000000000000000000DC00582547000100
              A000AF1B7100B4004C0002009400020000000000E8004C695F007685AF000002
              03002F2F0400B40537007685AF0000020300104F4800000000007685AF00AF1B
              23005A6A5F007685AF00000203005409B200A1265F0001000000F3C31F002A00
              2E00000000005409F400AF1B0A000A800200432000007100B4000000F3001F02
              7100B400000000000000000000000000EF007685C2005F174C000200110003E1
              0000000000000000EF00EF510000010084004C695F00F485AF00020000002F2F
              A000AA083700F485AF0002000000304F48000A800A00F485AF00AF1BBF005A6A
              5F00F485AF0002000000771630000A8002000A200200EF510000D68533005F17
              F400AF1B020000004C00000077000000EF001C86D8003F170000010002000002
              000000000000F485AF000000EF005D005400000200002A002E00F3C31F007100
              B4000000A400020088000094DB0000000000EF514C0002001200AE4200001287
              C3005717C800120100000C005D004C54020077169C0000000C00000000005409
              2000880E88002000540000000100315B4C0002006E0039035F00000000000002
              880020004C0002003E009C865D009716000000000000880E20008C078C002000
              8800000000000002000000000200DAC400000600A2009716D600F7BF37000000
              AC005B003F0000004400F7BF8800000074005D0020000000E0005B005D00B77F
              010000008C0000000000000020000000880000000000000274005D0090005B00
              4700B77F20000000880000000000000274005D008900B77F000000028A00B77F
              DC005D000000000005000000EF00F0430000F84301002887620017016500F843
              01002F016A00F34A170064132F00F0430000F84301006A875B0052875B000000
              000001003B0001000000F84301004F032F00EF00000000326A00688700000C00
              0100FC43EF00624E9900400000004F03BF000000000060650000B86A3000E22B
              20000200FE008D31BB002000FE00FF05A2000054E8005D00F0000000AE00627F
              1700657FF000177EEE00AE5DAE00FF05F000AC114700EEDDAE00010101010101
              0101010103030101010101010101010101010101000001010101010101010101
              0202040401010101010101010101010100000101010101010101010102020303
              0404010101010101010101010000010101010101010101010202030303030404
              0101010101010101000003030404040404040404040403030303030304040101
              0101010100000202030303030303030303030303030303030303040401010101
              0000020203030303030303030303030303030303030303030404010100000202
              0303030303030303030303030303030303030303030304040000020203030303
              0303030303030303030303030303030303030202000002020303030303030303
              0303030303030303030303030202010100000202030303030303030303030303
              0303030303030202010101010000020202020202020202020202030303030303
              0202010101010101000001010101010101010101020203030303020201010101
              0101010100000101010101010101010102020303020201010101010101010101
              0000010101010101010101010202020201010101010101010101010100000101
              0101010101010101020201010101010101010101010101010000}
            Margin = 0
            ParentShowHint = False
            ShowHint = True
            OnClick = bbt_next_vClick
          end
          object dtp_from_dte1: TDateTimePicker
            Tag = 2
            Left = 127
            Top = 25
            Width = 87
            Height = 20
            Date = 36130.448076273150000000
            Time = 36130.448076273150000000
            ImeName = #54620#44397#50612'('#54620#44544')'
            TabOrder = 0
          end
          object dtp_to_dte1: TDateTimePicker
            Tag = 2
            Left = 250
            Top = 25
            Width = 87
            Height = 20
            Date = 36130.448076273150000000
            Time = 36130.448076273150000000
            ImeName = #54620#44397#50612'('#54620#44544')'
            TabOrder = 1
          end
          object BitBtn1: TBitBtn
            Tag = 2
            Left = 712
            Top = 1
            Width = 90
            Height = 25
            Caption = #51312#54924'(&F)'
            TabOrder = 2
            OnClick = BitBtn1Click
            Glyph.Data = {
              36030000424D3603000000000000360000002800000010000000100000000100
              18000000000000030000120B0000120B00000000000000000000FFFFFFE2E2E2
              CBCBCBC9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9
              C993ABBE598FBD508ABAFFFFFFCBCBCBF9F9F9FCFCFCFCFCFCFCFCFCFCFCFCFC
              FCFCFCFCFCFCFCFCFCFCFCFCFCFCB5CADE6C9ECC92B9DE5088B9FFFFFFC9C9C9
              FCFCFCFCFCFCFCFCFCFCFCFCFCFCFCF8F3EEEEDBCBE6C6ABE6C5A9DFBB9CB6A3
              979CB8D36397C8B6CCE0FFFFFFC9C9C9FCFCFCFCFCFCFCFCFCFCFCFCFCFCFCE7
              D3C1F2DCC9F8E3CEF7E0C7F8E2CBF3D1B3B2A39997ADC3FFFFFFFFFFFFC9C9C9
              FCFCFCFCFCFCFCFCFCFCFCFCFBFBFBE5C4A8F5E5D6F4DAC1F3D8BDF3D8BDF8E3
              CCD9B69AC9C9C9FFFFFFFFFFFFC9C9C9FCFCFCFCFCFCFCFCFCFCFCFCFBFBFBE0
              BD9EF8EADCF4DDC6F4DCC4F3D8BDF8E2CDE4C1A4C9C9C9FFFFFFFFFFFFC9C9C9
              FCFCFCFCFCFCFCFCFCFCFCFCFCFCFCE6C6AAF3E4D6F6E0CAF5DEC6F5DEC5F8E6
              D3E0C2A8C9C9C9FFFFFFFFFFFFC9C9C9FCFCFCFCFCFCFCFCFCFCFCFCFCFCFCE1
              D2C2E9CDB4F5E7DBF8ECDFF2DDC9EBD0B8E2CFBDC9C9C9FFFFFFFFFFFFC9C9C9
              FCFCFCFCFCFCFCFCFCFCFCFCFCFCFCFBFCFCE2D3C1DAC6ACE1BFA0E5C4A7E3CD
              B6F5F9FAC9C9C9FFFFFFFFFFFFC9C9C9FCFCFCFCFCFCFCFCFCFCFCFCFCFCFCFB
              FBFBF8F8F8F5F5F5F2F2F2EFEFEFEDEDEDFCFCFCC9C9C9FFFFFFFFFFFFC9C9C9
              FCFCFCFBFBFBFCFCFCFCFCFCFBFBFBF8F8F8F5F5F5F1F1F1ECECECEAEAEAE6E6
              E6FCFCFCC9C9C9FFFFFFFFFFFFC9C9C9FCFCFCF9F9F9F9F9F9F9F9F9F7F7F7F6
              F6F6F2F2F2EBEBEBFCFCFCFCFCFCFCFCFCFCFCFCC9C9C9FFFFFFFFFFFFC9C9C9
              FCFCFCF7F7F7F9F9F9F7F7F7F7F7F7F3F3F3F0F0F0EAEAEAFCFCFCF6F6F6F4F4
              F4C5C5C5DFDFDFFFFFFFFFFFFFC9C9C9FBFBFBF4F4F4F5F5F5F5F5F5F5F5F5F1
              F1F1EFEFEFE9E9E9FCFCFCE7E7E7C3C3C3DFDFDFFFFFFFFFFFFFFFFFFFCCCCCC
              F8F8F8FBFBFBFCFCFCFCFCFCFCFCFCFCFCFCFCFCFCFCFCFCF8F8F8C2C2C2DFDF
              DFFFFFFFFFFFFFFFFFFFFFFFFFE3E3E3CCCCCCC9C9C9C9C9C9C9C9C9C9C9C9C9
              C9C9C9C9C9C9C9C9C9C9C9DFDFDFFFFFFFFFFFFFFFFFFFFFFFFF}
          end
          object BitBtn2: TBitBtn
            Tag = 2
            Left = 338
            Top = 25
            Width = 20
            Height = 20
            Hint = 'getSearchDateRange(DTPR1, DTPR2);'
            Caption = #9679#9679#9679
            Font.Charset = HANGEUL_CHARSET
            Font.Color = 4227327
            Font.Height = -4
            Font.Name = #44404#47548#52404
            Font.Style = []
            ParentFont = False
            TabOrder = 3
            OnClick = bbtnDateSelectorClick
          end
          object BitBtn3: TBitBtn
            Tag = 2
            Left = 804
            Top = 1
            Width = 90
            Height = 25
            Cursor = crHandPoint
            Caption = #51333#47308'(&X)'
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clWindowText
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = []
            ParentFont = False
            TabOrder = 4
            OnClick = bbt_exitClick
            Glyph.Data = {
              36060000424D3606000000000000360400002800000020000000100000000100
              08000000000000020000730B0000730B00000001000000000000000000003300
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
              EEE8E8E8E8E8E8E8E8E8E8E8E8E8E8E8EEE8E8E8E8E8E8E8E8E8E8E8E8EEE3AC
              E3EEE8E8E8E8E8E8E8E8E8E8E8EEE8ACE3EEE8E8E8E8E8E8E8E8E8EEE3E28257
              57E2ACE3EEE8E8E8E8E8E8EEE8E2818181E2ACE8EEE8E8E8E8E8E382578282D7
              578181E2E3E8E8E8E8E8E881818181D7818181E2E8E8E8E8E8E857828989ADD7
              57797979EEE8E8E8E8E88181DEDEACD781818181EEE8E8E8E8E857898989ADD7
              57AAAAA2D7ADE8E8E8E881DEDEDEACD781DEDE81D7ACE8E8E8E857898989ADD7
              57AACEA3AD10E8E8E8E881DEDEDEACD781DEAC81AC81E8E8E8E85789825EADD7
              57ABCFE21110E8E8E8E881DE8181ACD781ACACE28181E8E8E8E8578957D7ADD7
              57ABDE101010101010E881DE56D7ACD781ACDE818181818181E857898257ADD7
              57E810101010101010E881DE8156ACD781E381818181818181E857898989ADD7
              57E882101010101010E881DEDEDEACD781E381818181818181E857898989ADD7
              57ACEE821110E8E8E8E881DEDEDEACD781ACEE818181E8E8E8E857898989ADD7
              57ABE8AB8910E8E8E8E881DEDEDEACD781ACE3ACDE81E8E8E8E857828989ADD7
              57ACE8A3E889E8E8E8E88181DEDEACD781ACE381E8DEE8E8E8E8E8DE5E8288D7
              57A2A2A2E8E8E8E8E8E8E8DE8181DED781818181E8E8E8E8E8E8E8E8E8AC8257
              57E8E8E8E8E8E8E8E8E8E8E8E8AC818181E8E8E8E8E8E8E8E8E8}
            NumGlyphs = 2
          end
          object cb_acctcd3: TComboBox
            Tag = 2
            Left = 176
            Top = 49
            Width = 184
            Height = 20
            Hint = 'edt_acctcd3'
            Style = csDropDownList
            ImeName = #54620#44397#50612'('#54620#44544')'
            ItemHeight = 12
            TabOrder = 5
            OnChange = cb_acctcd1Change
          end
          object cb_vendorcd3: TComboBox
            Tag = 2
            Left = 176
            Top = 71
            Width = 184
            Height = 20
            Hint = 'edt_Vendorcd3'
            Style = csDropDownList
            ImeName = #54620#44397#50612'('#54620#44544')'
            ItemHeight = 12
            TabOrder = 6
            OnChange = cb_acctcd1Change
          end
          object edt_acctcd3: TEdit
            Tag = 2
            Left = 127
            Top = 49
            Width = 48
            Height = 20
            Hint = 'cb_acctcd3'
            ImeName = 'Microsoft IME 2003'
            TabOrder = 7
            Text = 'edt_acctcd'
            OnChange = edt_acctcd1Change
          end
          object edt_Vendorcd3: TEdit
            Tag = 2
            Left = 127
            Top = 71
            Width = 48
            Height = 20
            Hint = 'cb_vendorcd3'
            ImeName = 'Microsoft IME 2003'
            TabOrder = 8
            Text = 'Edit1'
            OnChange = edt_acctcd1Change
          end
          object edt_acctcd4: TEdit
            Tag = 2
            Left = 452
            Top = 49
            Width = 48
            Height = 20
            Hint = 'cb_acctcd4'
            ImeName = 'Microsoft IME 2003'
            TabOrder = 9
            Text = 'edt_acctcd'
            OnChange = edt_acctcd1Change
          end
          object cb_acctcd4: TComboBox
            Tag = 2
            Left = 501
            Top = 49
            Width = 184
            Height = 20
            Hint = 'edt_acctcd4'
            Style = csDropDownList
            ImeName = #54620#44397#50612'('#54620#44544')'
            ItemHeight = 12
            TabOrder = 10
            OnChange = cb_acctcd1Change
          end
          object edt_Vendorcd4: TEdit
            Tag = 2
            Left = 452
            Top = 71
            Width = 48
            Height = 20
            Hint = 'cb_vendorcd4'
            ImeName = 'Microsoft IME 2003'
            TabOrder = 11
            Text = 'Edit1'
            OnChange = edt_acctcd1Change
          end
          object cb_vendorcd4: TComboBox
            Tag = 2
            Left = 501
            Top = 71
            Width = 184
            Height = 20
            Hint = 'edt_Vendorcd4'
            Style = csDropDownList
            ImeName = #54620#44397#50612'('#54620#44544')'
            ItemHeight = 12
            TabOrder = 12
            OnChange = cb_acctcd1Change
          end
          object ed_sup_acct_nm: TEdit
            Left = 127
            Top = 100
            Width = 232
            Height = 20
            TabStop = False
            Color = 14342874
            ImeName = #54620#44397#50612'('#54620#44544')'
            ReadOnly = True
            TabOrder = 13
          end
          object ed_acct_nm: TEdit
            Left = 452
            Top = 100
            Width = 232
            Height = 20
            TabStop = False
            Color = 14342874
            ImeName = #54620#44397#50612'('#54620#44544')'
            ReadOnly = True
            TabOrder = 14
          end
          object edt_Vendor: TEdit
            Left = 127
            Top = 121
            Width = 232
            Height = 20
            TabStop = False
            Color = 14342874
            ImeName = #54620#44397#50612'('#54620#44544')'
            ReadOnly = True
            TabOrder = 15
          end
        end
      end
      object AdvColumnGrid2: TAdvColumnGrid
        Left = 0
        Top = 175
        Width = 907
        Height = 379
        Cursor = crDefault
        Align = alClient
        ColCount = 8
        DefaultRowHeight = 21
        FixedCols = 0
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Tahoma'
        Font.Style = []
        Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRangeSelect, goDrawFocusSelected]
        ParentFont = False
        ScrollBars = ssBoth
        TabOrder = 1
        OnDblClick = AdvColumnGrid2DblClick
        OnGetCellColor = AdvColumnGrid2GetCellColor
        OnCanEditCell = AdvColumnGrid2CanEditCell
        ActiveCellFont.Charset = DEFAULT_CHARSET
        ActiveCellFont.Color = clWindowText
        ActiveCellFont.Height = -11
        ActiveCellFont.Name = 'Tahoma'
        ActiveCellFont.Style = [fsBold]
        ColumnHeaders.Strings = (
          #45216#51676
          #51201#50836
          #51204#54364#48264#54840
          #52264#48320
          #45824#48320
          #51092' '#50529
          #51008#54665#44288#47532#48264#54840
          #44048' '#49548)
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
        FixedColWidth = 69
        FixedFont.Charset = DEFAULT_CHARSET
        FixedFont.Color = clWindowText
        FixedFont.Height = -11
        FixedFont.Name = 'Tahoma'
        FixedFont.Style = [fsBold]
        FloatFormat = '%.On'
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
        SearchFooter.HintFindNext = 'Find next occurence'
        SearchFooter.HintFindPrev = 'Find previous occurence'
        SearchFooter.HintHighlight = 'Highlight occurences'
        SearchFooter.MatchCaseCaption = 'Match case'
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
            Font.Charset = ANSI_CHARSET
            Font.Color = clWindowText
            Font.Height = -12
            Font.Name = #44404#47548
            Font.Style = []
            Header = #45216#51676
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
            PrintFont.Charset = ANSI_CHARSET
            PrintFont.Color = clWindowText
            PrintFont.Height = -12
            PrintFont.Name = 'Tahoma'
            PrintFont.Style = []
            ReadOnly = False
            ShowBands = False
            SortStyle = ssAutomatic
            SpinMax = 0
            SpinMin = 0
            SpinStep = 1
            Tag = 0
            Width = 69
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
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = []
            Header = #51201#50836
            HeaderAlignment = taCenter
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
            Width = 254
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
            FloatFormat = '%.0n'
            Font.Charset = ANSI_CHARSET
            Font.Color = clWindowText
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = []
            Header = #51204#54364#48264#54840
            HeaderAlignment = taCenter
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
            Width = 61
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
            FloatFormat = '%.0n'
            Font.Charset = ANSI_CHARSET
            Font.Color = clWindowText
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = []
            Header = #52264#48320
            HeaderAlignment = taCenter
            HeaderFont.Charset = ANSI_CHARSET
            HeaderFont.Color = clWindowText
            HeaderFont.Height = -12
            HeaderFont.Name = 'Tahoma'
            HeaderFont.Style = []
            MinSize = 0
            MaxSize = 0
            Password = False
            PrintBorders = [cbTop, cbLeft, cbRight, cbBottom]
            PrintColor = clWhite
            PrintFont.Charset = ANSI_CHARSET
            PrintFont.Color = clWindowText
            PrintFont.Height = -12
            PrintFont.Name = 'Tahoma'
            PrintFont.Style = []
            ReadOnly = False
            ShowBands = False
            SortStyle = ssAutomatic
            SpinMax = 0
            SpinMin = 0
            SpinStep = 1
            Tag = 0
            Width = 138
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
            FloatFormat = '%.0n'
            Font.Charset = ANSI_CHARSET
            Font.Color = clWindowText
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = []
            Header = #45824#48320
            HeaderAlignment = taCenter
            HeaderFont.Charset = ANSI_CHARSET
            HeaderFont.Color = clWindowText
            HeaderFont.Height = -12
            HeaderFont.Name = 'Tahoma'
            HeaderFont.Style = []
            MinSize = 0
            MaxSize = 0
            Password = False
            PrintBorders = [cbTop, cbLeft, cbRight, cbBottom]
            PrintColor = clWhite
            PrintFont.Charset = ANSI_CHARSET
            PrintFont.Color = clWindowText
            PrintFont.Height = -12
            PrintFont.Name = 'Tahoma'
            PrintFont.Style = []
            ReadOnly = False
            ShowBands = False
            SortStyle = ssAutomatic
            SpinMax = 0
            SpinMin = 0
            SpinStep = 1
            Tag = 0
            Width = 143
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
            FloatFormat = '%.0n'
            Font.Charset = ANSI_CHARSET
            Font.Color = clWindowText
            Font.Height = -12
            Font.Name = 'Tahoma'
            Font.Style = []
            Header = #51092' '#50529
            HeaderAlignment = taCenter
            HeaderFont.Charset = ANSI_CHARSET
            HeaderFont.Color = clWindowText
            HeaderFont.Height = -12
            HeaderFont.Name = 'Tahoma'
            HeaderFont.Style = []
            MinSize = 0
            MaxSize = 0
            Password = False
            PrintBorders = [cbTop, cbLeft, cbRight, cbBottom]
            PrintColor = clWhite
            PrintFont.Charset = ANSI_CHARSET
            PrintFont.Color = clWindowText
            PrintFont.Height = -12
            PrintFont.Name = 'Tahoma'
            PrintFont.Style = []
            ReadOnly = False
            ShowBands = False
            SortStyle = ssAutomatic
            SpinMax = 0
            SpinMin = 0
            SpinStep = 1
            Tag = 0
            Width = 130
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
            Font.Name = 'Tahoma'
            Font.Style = []
            Header = #51008#54665#44288#47532#48264#54840
            HeaderAlignment = taCenter
            HeaderFont.Charset = ANSI_CHARSET
            HeaderFont.Color = clWindowText
            HeaderFont.Height = -12
            HeaderFont.Name = 'Tahoma'
            HeaderFont.Style = []
            MinSize = 0
            MaxSize = 0
            Password = False
            PrintBorders = [cbTop, cbLeft, cbRight, cbBottom]
            PrintColor = clWhite
            PrintFont.Charset = ANSI_CHARSET
            PrintFont.Color = clWindowText
            PrintFont.Height = -12
            PrintFont.Name = 'Tahoma'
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
            Font.Charset = ANSI_CHARSET
            Font.Color = clWindowText
            Font.Height = -12
            Font.Name = 'Tahoma'
            Font.Style = []
            Header = #44048' '#49548
            HeaderAlignment = taLeftJustify
            HeaderFont.Charset = ANSI_CHARSET
            HeaderFont.Color = clWindowText
            HeaderFont.Height = -12
            HeaderFont.Name = 'Tahoma'
            HeaderFont.Style = []
            MinSize = 0
            MaxSize = 0
            Password = False
            PrintBorders = [cbTop, cbLeft, cbRight, cbBottom]
            PrintColor = clWhite
            PrintFont.Charset = ANSI_CHARSET
            PrintFont.Color = clWindowText
            PrintFont.Height = -12
            PrintFont.Name = 'Tahoma'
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
          69
          254
          61
          138
          143
          130
          83
          0)
        object Memo1: TMemo
          Left = 112
          Top = 120
          Width = 705
          Height = 177
          ImeName = 'Microsoft IME 2003'
          Lines.Strings = (
            'Memo1')
          TabOrder = 3
          Visible = False
        end
      end
    end
  end
  object Panel3: TPanel
    Left = 0
    Top = 581
    Width = 915
    Height = 42
    Align = alBottom
    TabOrder = 1
    object bbt_print1: TBitBtn
      Left = 10
      Top = 6
      Width = 90
      Height = 25
      Hint = #54788#51116#51312#54924#46108' '#51068#51088#47484' '#52636#47141#54633#45768#45796'.'
      Caption = #52636#47141
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      Glyph.Data = {
        36030000424D3603000000000000360000002800000010000000100000000100
        18000000000000030000120B0000120B00000000000000000000FFFFFFFFFFFF
        FFFFFFC89662CA9865CA9765CA9765CA9765CA9764C99764C99764CA9865C895
        62FFFFFFFFFFFFFFFFFFA1A1A17A7A7A585858C79561F9F7F6F9F1ECF9F1EBF8
        F0E9F7EDE6F4EAE1F2E8DEFAF8F6C794612424244B4B4B9696966B6B6BA7A7A7
        B5B5B5818181AFACAAC5C0BDC5C0BDC5C0BDC5C0BDC5C0BDC5C0BDADAAA82C2C
        2CB5B5B59B9B9B232323707070B5B5B5B5B5B59595958181818181817979796E
        6E6E6161615252524343434242426E6E6EB5B5B5B5B5B5252525757575BBBBBB
        BBBBBB8D8D8DD4D4D4B9B9B9B9B9B9B9B9B9B9B9B9B9B9B9B9B9B9D3D3D38383
        83BBBBBBBBBBBB2A2A2A7A7A7AD7D7D7D7D7D7979797D8D8D8BFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFD7D7D78E8E8ED7D7D7D7D7D73F3F3F7E7E7EF9F9F9
        F9F9F9ABABABDFDFDFCBCBCBCBCBCBCBCBCBCBCBCBCBCBCBCBCBCBDFDFDFA3A3
        A3F9F9F9F9F9F9616161848484FCFCFCFCFCFCCBCBCBF2F2F2F2F2F2F2F2F2F2
        F2F2F2F2F2F2F2F2F2F2F2F2F2F2C6C6C6FCFCFCFCFCFC717171979797D2D2D2
        E8E8E87D7D7D7D7D7D7D7D7D7D7D7D7D7D7D7D7D7D7D7D7D7D7D7D7D7D7D7D7D
        7DE8E8E8C4C4C46D6D6DDDDDDD9A9A9ACCCCCCC78B4EF9F4EDFEE8D8FEE8D7FD
        E5D3FCE4D1FAE0C7F9DDC3FAF4EDC7854AC3C3C3747474CDCDCDFFFFFFCECECE
        878787C5894CF9F4EFFEE7D7FDE7D5FCE6D2FBE1CCF8DCC2F6DABDFAF4EFC483
        48616161BCBCBCFFFFFFFFFFFFFFFFFFFBFBFBC68C4FF9F4F0FCE6D3FDE7D3FB
        E3CDFAE0C8F5D6BBF3D4B5F8F4F0C4854AF9F9F9FFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFC88D51F9F5F1FCE3CFFCE4CFFAE1CAF9DDC4F4E9DFF7F2ECF5EFE9C380
        48FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFC88D52F9F5F1FCE3CDFBE3CDF9
        E0C8F8DCC2FDFBF8FCE6CDE2B684D5A884FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFC5884DF7F2ECF8F4EEF8F3EDF8F3EDF8F2ECF2E6D7E2B27DDB9569FDFB
        FAFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFE8CEB9D7AA7CC88C50C88C4FCA
        9155CB9055C5894DDDAF8DFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF}
    end
    object bbt_print2: TBitBtn
      Tag = 1
      Left = 101
      Top = 6
      Width = 90
      Height = 25
      Hint = #51665#44228#44552#50529#51004#47196' '#54364#44592#46104#50612' '#49548#54637#47785#51008' '#51064#49604#46104#51648' '#50506#49845#45768#45796
      Caption = #50836#50557#52636#47141
      ParentShowHint = False
      ShowHint = True
      TabOrder = 1
      Visible = False
      Glyph.Data = {
        36030000424D3603000000000000360000002800000010000000100000000100
        18000000000000030000120B0000120B00000000000000000000FFFFFFFFFFFF
        FFFFFFC89662CA9865CA9765CA9765CA9765CA9764C99764C99764CA9865C895
        62FFFFFFFFFFFFFFFFFFA1A1A17A7A7A585858C79561F9F7F6F9F1ECF9F1EBF8
        F0E9F7EDE6F4EAE1F2E8DEFAF8F6C794612424244B4B4B9696966B6B6BA7A7A7
        B5B5B5818181AFACAAC5C0BDC5C0BDC5C0BDC5C0BDC5C0BDC5C0BDADAAA82C2C
        2CB5B5B59B9B9B232323707070B5B5B5B5B5B59595958181818181817979796E
        6E6E6161615252524343434242426E6E6EB5B5B5B5B5B5252525757575BBBBBB
        BBBBBB8D8D8DD4D4D4B9B9B9B9B9B9B9B9B9B9B9B9B9B9B9B9B9B9D3D3D38383
        83BBBBBBBBBBBB2A2A2A7A7A7AD7D7D7D7D7D7979797D8D8D8BFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFD7D7D78E8E8ED7D7D7D7D7D73F3F3F7E7E7EF9F9F9
        F9F9F9ABABABDFDFDFCBCBCBCBCBCBCBCBCBCBCBCBCBCBCBCBCBCBDFDFDFA3A3
        A3F9F9F9F9F9F9616161848484FCFCFCFCFCFCCBCBCBF2F2F2F2F2F2F2F2F2F2
        F2F2F2F2F2F2F2F2F2F2F2F2F2F2C6C6C6FCFCFCFCFCFC717171979797D2D2D2
        E8E8E87D7D7D7D7D7D7D7D7D7D7D7D7D7D7D7D7D7D7D7D7D7D7D7D7D7D7D7D7D
        7DE8E8E8C4C4C46D6D6DDDDDDD9A9A9ACCCCCCC78B4EF9F4EDFEE8D8FEE8D7FD
        E5D3FCE4D1FAE0C7F9DDC3FAF4EDC7854AC3C3C3747474CDCDCDFFFFFFCECECE
        878787C5894CF9F4EFFEE7D7FDE7D5FCE6D2FBE1CCF8DCC2F6DABDFAF4EFC483
        48616161BCBCBCFFFFFFFFFFFFFFFFFFFBFBFBC68C4FF9F4F0FCE6D3FDE7D3FB
        E3CDFAE0C8F5D6BBF3D4B5F8F4F0C4854AF9F9F9FFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFC88D51F9F5F1FCE3CFFCE4CFFAE1CAF9DDC4F4E9DFF7F2ECF5EFE9C380
        48FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFC88D52F9F5F1FCE3CDFBE3CDF9
        E0C8F8DCC2FDFBF8FCE6CDE2B684D5A884FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFC5884DF7F2ECF8F4EEF8F3EDF8F3EDF8F2ECF2E6D7E2B27DDB9569FDFB
        FAFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFE8CEB9D7AA7CC88C50C88C4FCA
        9155CB9055C5894DDDAF8DFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF}
    end
    object bbt_Excel: TBitBtn
      Tag = 2
      Left = 101
      Top = 6
      Width = 90
      Height = 25
      Hint = 'EXCEL'#47196' '#51200#51109#54633#45768#45796'.'
      Caption = #50641#49472#51200#51109'(&E)'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 2
      OnClick = bbt_ExcelClick
      Glyph.Data = {
        36030000424D3603000000000000360000002800000010000000100000000100
        18000000000000030000120B0000120B00000000000000000000FFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFF5786585786585786585786585786585786585786
        58578658578658578658FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF578658EC
        F4EDEBF3ECE9F2E8E7F0E6E0ECE0D9E8DADAE9DBD8E7D9578658FFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFF578658E1FEE4E3FAE4E2F8E5E0F6E378B27B1E59
        27304E35D0EED5578658FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF578658E4
        FFE7768D77354B38354B38326C3556915F3B5940D0EED5578658FFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFF578658F3F9F4F1F7F26296676AB16F75C4812764
        328BAA8DD3F2D5578658FFFFFF52483E52483E52483E52483E52483E578658F8
        FBF9F7FAF8DBFFDC44834B569D5EBDFFBEE3EEE4E0EBE1578658FFFFFF52483E
        D1B8A8D1B8A8D1B8A8D1B8A8578658FAFDFBF9FCFA57865895D49C3C83440E5C
        0FE5F0E6E3EEE4578658FFFFFF52483EFFEBDBFFFAE9A38873FFEBDB578658E7
        FFE97DA37F6BA87066A36BDBFFE0478A4C578257D5FED8578658FFFFFF52483E
        FDEDE0FFFAE9A38873FDEDE0578658FFFEFFFDFCFEFEFEFEFCFCFCF6F9F77646
        2EEEF5EEECF3EC578658FFFFFF52483EFFF2E5C4AB9B98877AFFF2E557865857
        865857865857865857865876462E76462E76462E578658578658FFFFFF52483E
        FFFFF7FFFEFEFFFEFDFFFDFDFFFEFEFFF6E252483EFFFFFF76462EFBAE87FBAE
        87FBAE8776462EFFFFFFFFFFFF52483EFFFFF7FFFEFDFFFCF952483E52483E52
        483E52483E76462E76462E76462EFBAE8776462E76462E76462EFFFFFF52483E
        FFFFF8DDCFC3FFFDF652483EF3DECFE7D5C452483EFFFFFFFFFFFFFBAE87FBAE
        8776462EFFFFFFFFFFFFFFFFFF52483EFFFFF9FFFFF4FFFDF652483EF3DECF52
        483EFFFFFFFFFFFFFFFFFFFBAE87FBAE8776462EFFFFFFFFFFFFFFFFFF52483E
        FFFFF7FFFFF7FFFEF252483E52483EFFFFFFFFFFFFFFFFFFFFFFFFFBAE87FBAE
        8776462EFFFFFFFFFFFFFFFFFF52483E52483E52483E52483E52483EFFFFFFFF
        FFFF76462E76462E76462E76462E76462EFFFFFFFFFFFFFFFFFF}
    end
  end
  object CDSet1: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    Parameters = <>
    SQL.Strings = (
      'exec GET_JOURNAL_PROC '#39'20040503'#39', '#39'20040503'#39','#39#39)
    Left = 804
    Top = 67
  end
  object CDCursor_ACCTCD_1: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    LockType = ltBatchOptimistic
    AfterScroll = CDCursor_ACCTCD_1AfterScroll
    Parameters = <>
    SQL.Strings = (
      'SELECT a.ACCT_CD, '
      '       a.ACCT_NM, '
      '       b.ACCT_CD SUP_ACCT_CD, '
      '       b.ACCT_NM SUP_ACCT_NM '
      ' FROM GCCACCTT a, GCCACCTT b'
      'WHERE ISNULL(RTRIM(a.VALID), '#39'Y'#39') <> '#39'N'#39
      '  AND ISNULL(RTRIM(b.VALID), '#39'Y'#39') <> '#39'N'#39' '
      '  AND a.IN_ACCT_YN =  '#39'Y'#39
      '  AND b.ACCT_CD = a.SUP_ACCT_CD'
      'ORDER BY a.ACCT_CD')
    Left = 836
    Top = 68
  end
  object CDCursor_VENDORCD: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    LockType = ltBatchOptimistic
    AfterScroll = CDCursor_VENDORCDAfterScroll
    Parameters = <>
    SQL.Strings = (
      'select * from GEVNDIFTP')
    Left = 866
    Top = 68
  end
  object CDCursor_ACCTCD_2: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    LockType = ltBatchOptimistic
    AfterScroll = CDCursor_ACCTCD_2AfterScroll
    Parameters = <>
    SQL.Strings = (
      'SELECT a.ACCT_CD, '
      '       a.ACCT_NM, '
      '       b.ACCT_CD SUP_ACCT_CD, '
      '       b.ACCT_NM SUP_ACCT_NM '
      ' FROM GCCACCTT a, GCCACCTT b'
      'WHERE ISNULL(RTRIM(a.VALID), '#39'Y'#39') <> '#39'N'#39
      '  AND ISNULL(RTRIM(b.VALID), '#39'Y'#39') <> '#39'N'#39' '
      '  AND a.IN_ACCT_YN =  '#39'Y'#39
      '  AND b.ACCT_CD = a.SUP_ACCT_CD'
      'ORDER BY a.ACCT_CD')
    Left = 836
    Top = 100
  end
end
