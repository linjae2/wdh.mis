object GA5901S: TGA5901S
  Left = 363
  Top = 292
  BorderIcons = []
  BorderStyle = bsSingle
  Caption = 'GA5901S '#45380#50900#52264#51089#50629
  ClientHeight = 611
  ClientWidth = 789
  Color = clBtnFace
  Font.Charset = HANGEUL_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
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
  TextHeight = 13
  object PageControl1: TPageControl
    Left = 0
    Top = 0
    Width = 789
    Height = 592
    ActivePage = TabSheet1
    Align = alClient
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -12
    Font.Name = 'Arial'
    Font.Style = []
    Images = ImageList1
    ParentFont = False
    TabOrder = 0
    object TabSheet1: TTabSheet
      Caption = #50672#52264#48372#51204#51068#49688' '#49328#51221#44592#51456
      ImageIndex = 1
      object Panel5: TPanel
        Left = 0
        Top = 0
        Width = 781
        Height = 81
        Align = alTop
        BevelInner = bvLowered
        TabOrder = 0
        object Label3: TLabel
          Left = 8
          Top = 25
          Width = 48
          Height = 15
          Caption = #44592#51456#50672#46020
        end
        object Label4: TLabel
          Left = 121
          Top = 25
          Width = 12
          Height = 15
          Caption = #45380
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          ParentFont = False
        end
        object btnsearch1: TGradRoundBtn
          left = 153
          top = 8
          width = 100
          height = 29
          BeginColor = clWhite
          Caption = #51312#54924
          HighLightLineColor = clWhite
          ShadowLineColor = clBlack
          EndColor = 12961221
          GradType = gtVert
          ImageIndex = 0
          ImageList = ImageList1
          RoundDegree = 3
          TextOffSetX = 0
          MouseInBeginColor = clWhite
          MouseInEndColor = 9803157
          OnClick = btnsearch1Click
        end
        object btnInsert1: TGradRoundBtn
          left = 252
          top = 8
          width = 100
          height = 29
          BeginColor = clWhite
          Caption = #52628#44032
          HighLightLineColor = clWhite
          ShadowLineColor = clBlack
          EndColor = 12961221
          GradType = gtVert
          ImageIndex = 0
          RoundDegree = 3
          TextOffSetX = 0
          MouseInBeginColor = clWhite
          MouseInEndColor = 9803157
          OnClick = btnInsert1Click
        end
        object btnDelete1: TGradRoundBtn
          left = 351
          top = 8
          width = 100
          height = 29
          BeginColor = clWhite
          Caption = #49325#51228
          HighLightLineColor = clWhite
          ShadowLineColor = clBlack
          EndColor = 12961221
          GradType = gtVert
          ImageIndex = 0
          RoundDegree = 3
          TextOffSetX = 0
          MouseInBeginColor = clWhite
          MouseInEndColor = 9803157
          OnClick = btnDelete2Click
        end
        object GradRoundBtn3: TGradRoundBtn
          left = 153
          top = 36
          width = 100
          height = 29
          BeginColor = clWhite
          Caption = #51200#51109
          HighLightLineColor = clWhite
          ShadowLineColor = clBlack
          EndColor = 12961221
          GradType = gtVert
          ImageIndex = 0
          RoundDegree = 3
          TextOffSetX = 0
          MouseInBeginColor = clWhite
          MouseInEndColor = 9803157
          OnClick = GradRoundBtn3Click
        end
        object GradRoundBtn5: TGradRoundBtn
          left = 351
          top = 36
          width = 100
          height = 29
          BeginColor = clWhite
          Caption = #45803#44592
          HighLightLineColor = clWhite
          ShadowLineColor = clBlack
          EndColor = 12961221
          GradType = gtVert
          ImageIndex = 0
          RoundDegree = 3
          TextOffSetX = 0
          MouseInBeginColor = clWhite
          MouseInEndColor = 9803157
          OnClick = GradRoundBtn5Click
        end
        object GradRoundBtn16: TGradRoundBtn
          left = 252
          top = 36
          width = 100
          height = 29
          BeginColor = clWhite
          Caption = #51088#46041#49373#49457
          HighLightLineColor = clWhite
          ShadowLineColor = clBlack
          EndColor = 12961221
          Font.Charset = ANSI_CHARSET
          Font.Color = clFuchsia
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          GradType = gtVert
          ImageIndex = 0
          RoundDegree = 3
          TextOffSetX = 0
          MouseInBeginColor = clWhite
          MouseInEndColor = 9803157
          OnClick = GradRoundBtn16Click
        end
        object Year1: TSpinEdit
          Left = 63
          Top = 21
          Width = 54
          Height = 24
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          MaxValue = 2090
          MinValue = 1990
          ParentFont = False
          TabOrder = 0
          Value = 2004
        end
      end
      object sg_Grid1: TAdvStringGrid
        Left = 0
        Top = 81
        Width = 781
        Height = 481
        Cursor = crDefault
        Align = alClient
        ColCount = 9
        DefaultRowHeight = 18
        FixedColor = 15461355
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Arial'
        Font.Style = []
        Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRangeSelect, goDrawFocusSelected, goEditing, goTabs]
        ParentFont = False
        ScrollBars = ssBoth
        TabOrder = 1
        OnGetEditMask = sg_Grid1GetEditMask
        OnKeyPress = sg_Grid1KeyPress
        OnGetAlignment = sg_Grid1GetAlignment
        OnCanEditCell = sg_Grid1CanEditCell
        OnCellValidate = sg_Grid1CellValidate
        ActiveCellShow = True
        ActiveCellFont.Charset = DEFAULT_CHARSET
        ActiveCellFont.Color = clWindowText
        ActiveCellFont.Height = -11
        ActiveCellFont.Name = 'MS Sans Serif'
        ActiveCellFont.Style = [fsBold]
        ColumnHeaders.Strings = (
          #49692#48264
          #51077#49324#50672#49688
          #51077#49324#51068#51088'(F)'
          #51068#49324#51068#51088'(E)'
          #51077#49324#51068
          #44540#47924#48512#49436
          #48372#51316#51068#49688
          #45572#51652#51068#49688
          #50672#52264#51068#49688
          #50672#52264#54633#44228
          #49324#50857#51068#49688
          #51648#44553#51068#49688)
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
        EnhRowColMove = False
        Filter = <>
        FilterActive = True
        FilterDropDown.Font.Charset = DEFAULT_CHARSET
        FilterDropDown.Font.Color = clWindowText
        FilterDropDown.Font.Height = -11
        FilterDropDown.Font.Name = 'MS Sans Serif'
        FilterDropDown.Font.Style = []
        FilterDropDownClear = '(All)'
        FixedColWidth = 35
        FixedRowHeight = 18
        FixedRowAlways = True
        FixedColAlways = True
        FixedFont.Charset = ANSI_CHARSET
        FixedFont.Color = clWindowText
        FixedFont.Height = -12
        FixedFont.Name = 'Arial'
        FixedFont.Style = [fsBold]
        FloatFormat = '%.2f'
        Look = glClassic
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
        SortSettings.Column = 3
        SortSettings.AutoFormat = False
        SortSettings.UpGlyph.Data = {
          72020000424D720200000000000036000000280000000E0000000D0000000100
          1800000000003C02000000000000000000000000000000000000C6C6C6C6C6C6
          C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6FF6363FF6363FF6363FF6363FF3131C6C6
          C6C6C6C60000C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6FF9C00FF9C00FFFF
          FFFFFFFFFF6363FF6363FF3131C6C6C60000C6C6C6C6C6C6C6C6C6C6C6C6C6C6
          C6FF9C00FFCE63FFFFFFFF6300FF3131FF3131FF3131FF3131FF31310000C6C6
          C6C6C6C6C6C6C6C6C6C6FF9C00FFCE00FFCE00FF9C00FF6300C6C6C6C6C6C6C6
          C6C6630000FF63000000C6C6C6C6C6C6C6C6C6C6C6C6FF9C00FFCE00FF9C00FF
          9C00FF6300C6C6C6C6C6C6C6C6C6C6C6C66300000000C6C6C6C6C6C6C6C6C6FF
          9C00FFFF00FFCE00FF9C00FF6300C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6
          0000C6C6C6C6C6C6C6C6C6FF9C00FFFF00FFFF00FFCE00FF6300C6C6C6C6C6C6
          C6C6C6C6C6C6C6C6C6C6C6C60000000000949494949494949494FFFF00FFFF00
          FFFF00949494949494949494000000C6C6C6C6C6C6C6C6C60000C6C6C6000000
          FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00000000C6C6C6C6C6C6C6C6
          C6C6C6C60000C6C6C6C6C6C6000000FFFF00FFFF00FFFF00FFFF00FFFF000000
          00C6C6C6C6C6C6C6C6C6C6C6C6C6C6C60000C6C6C6C6C6C6C6C6C6000000FFFF
          00FFFF00FFFF00000000C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C60000C6C6
          C6C6C6C6C6C6C6C6C6C6000000FFFF00000000C6C6C6C6C6C6C6C6C6C6C6C6C6
          C6C6C6C6C6C6C6C60000C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6000000C6C6C6C6
          C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C60000}
        SortSettings.DownGlyph.Data = {
          72020000424D720200000000000036000000280000000E0000000D0000000100
          1800000000003C02000000000000000000000000000000000000C6C6C6C6C6C6
          C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6000000C6C6C6C6C6C6C6C6C6C6C6
          C6C6C6C60000C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6000000FFFF
          00000000C6C6C6C6C6C6C6C6C6C6C6C60000C6C6C6C6C6C6C6C6C6C6C6C6C6C6
          C6C6C6C6000000FFFF00FFFF00FFFF00000000C6C6C6C6C6C6C6C6C60000C6C6
          C6C6C6C6C6C6C6C6C6C6C6C6C6000000FFFF00FFFF00FFFF00FFFF00FFFF0000
          0000C6C6C6C6C6C60000C6C6C6C6C6C6C6C6C6C6C6C6000000FFFF00FFFF00FF
          FF00FFFF00FFFF00FFFF00FFFF00000000C6C6C60000C6C6C6C6C6C6C6C6C600
          0000848484848484848484FFFF00FFFF00FFFF00FFFF00848484848484000000
          0000C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6FF6300FFCE00FFFF00FFFF00
          FF9C00C6C6C6C6C6C6C6C6C60000C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6
          FF6300FFCE00FF9C00FFCE00FF9C00C6C6C6C6C6C6C6C6C60000C6C6C6C6C6C6
          C6C6C6C6C6C6C6C6C6FF6300FF9C00FF9C00FF9C00FF6363FF9C00C6C6C6C6C6
          C6C6C6C60000C6C6C6C6C6C6C6C6C6C6C6C6FF3131CE6300FF6300FF9C00FFCE
          00FF6363FF9C00C6C6C6C6C6C6C6C6C60000FF3131FF3131FF3131FF3131FF31
          31FF3131FF6300FFFFFFFF6363FF6363C6C6C6C6C6C6C6C6C6C6C6C60000C6C6
          C6FF3131FF6363FF6363FF6363FFFFFFFFFFFFFF6363FF6363C6C6C6C6C6C6C6
          C6C6C6C6C6C6C6C60000C6C6C6C6C6C6FF3131FF6363FF6363FF6363FF6363C6
          C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C60000}
        Version = '5.8.7.0'
        ColWidths = (
          35
          60
          80
          80
          55
          55
          55
          120
          120)
        RowHeights = (
          18
          18
          18
          18
          18
          18
          18
          18
          18
          18)
        object Memo2: TMemo
          Left = 616
          Top = 376
          Width = 185
          Height = 113
          ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
          Lines.Strings = (
            'Memo1')
          TabOrder = 2
          Visible = False
        end
        object ListBox1: TListBox
          Left = 776
          Top = 8
          Width = 97
          Height = 369
          ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
          ItemHeight = 15
          TabOrder = 3
          Visible = False
        end
        object Panel11: TPanel
          Left = 0
          Top = 0
          Width = 34
          Height = 34
          TabOrder = 4
        end
        object Panel12: TPanel
          Left = 35
          Top = 0
          Width = 59
          Height = 35
          Caption = #51077#49324' '#50672#49688
          TabOrder = 5
        end
        object Panel13: TPanel
          Left = 94
          Top = 0
          Width = 161
          Height = 35
          Caption = #51077' '#49324' '#51068' '#51088
          TabOrder = 6
        end
        object Panel14: TPanel
          Left = 255
          Top = 0
          Width = 164
          Height = 18
          Caption = #44396#48277' '#44228#49328' '#51068#49688
          TabOrder = 7
        end
        object Panel15: TPanel
          Left = 419
          Top = 0
          Width = 120
          Height = 35
          TabOrder = 8
          object Label14: TLabel
            Left = 3
            Top = 3
            Width = 115
            Height = 13
            Alignment = taCenter
            AutoSize = False
            Caption = #49888#48277#44228#49328#51068#49688'(B)'
          end
          object Label15: TLabel
            Left = 3
            Top = 19
            Width = 115
            Height = 13
            Alignment = taCenter
            AutoSize = False
            Caption = '('#50672#52264#51068#49688')'
          end
        end
        object Panel16: TPanel
          Left = 539
          Top = 0
          Width = 121
          Height = 35
          TabOrder = 9
          object Label16: TLabel
            Left = 3
            Top = 3
            Width = 115
            Height = 13
            Alignment = taCenter
            AutoSize = False
            Caption = #52264#51060'('#48372#51204#49688#45817')'
          end
          object Label17: TLabel
            Left = 3
            Top = 19
            Width = 115
            Height = 13
            Alignment = taCenter
            AutoSize = False
            Caption = '(A - B)'
          end
        end
        object Panel17: TPanel
          Left = 255
          Top = 18
          Width = 54
          Height = 17
          Caption = #50900#52264
          TabOrder = 10
        end
        object Panel18: TPanel
          Left = 310
          Top = 18
          Width = 54
          Height = 17
          Caption = #50672#52264
          TabOrder = 11
        end
        object Panel19: TPanel
          Left = 365
          Top = 18
          Width = 54
          Height = 17
          Caption = #44228'(A)'
          TabOrder = 12
        end
      end
    end
    object TabSheet2: TTabSheet
      Caption = #50672#52264#51068#49688' '#49328#51221#44592#51456
      ImageIndex = 2
      object Panel6: TPanel
        Left = 0
        Top = 0
        Width = 781
        Height = 73
        Align = alTop
        BevelInner = bvLowered
        TabOrder = 0
        object Label5: TLabel
          Left = 8
          Top = 27
          Width = 48
          Height = 15
          Caption = #44592#51456#50672#46020
        end
        object Label6: TLabel
          Left = 120
          Top = 27
          Width = 12
          Height = 15
          Caption = #45380
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          ParentFont = False
        end
        object GradRoundBtn1: TGradRoundBtn
          left = 160
          top = 8
          width = 100
          height = 29
          BeginColor = clWhite
          Caption = #51312#54924
          HighLightLineColor = clWhite
          ShadowLineColor = clBlack
          EndColor = 12961221
          GradType = gtVert
          ImageIndex = 0
          ImageList = ImageList1
          RoundDegree = 3
          TextOffSetX = 0
          MouseInBeginColor = clWhite
          MouseInEndColor = 9803157
          OnClick = btnsearch1Click
        end
        object GradRoundBtn2: TGradRoundBtn
          left = 259
          top = 8
          width = 100
          height = 29
          BeginColor = clWhite
          Caption = #52628#44032
          HighLightLineColor = clWhite
          ShadowLineColor = clBlack
          EndColor = 12961221
          GradType = gtVert
          ImageIndex = 0
          RoundDegree = 3
          TextOffSetX = 0
          MouseInBeginColor = clWhite
          MouseInEndColor = 9803157
          OnClick = btnInsert1Click
        end
        object btnDelete2: TGradRoundBtn
          left = 358
          top = 8
          width = 100
          height = 29
          BeginColor = clWhite
          Caption = #49325#51228
          HighLightLineColor = clWhite
          ShadowLineColor = clBlack
          EndColor = 12961221
          GradType = gtVert
          ImageIndex = 0
          RoundDegree = 3
          TextOffSetX = 0
          MouseInBeginColor = clWhite
          MouseInEndColor = 9803157
          OnClick = btnDelete2Click
        end
        object GradRoundBtn4: TGradRoundBtn
          left = 160
          top = 36
          width = 100
          height = 29
          BeginColor = clWhite
          Caption = #51200#51109
          HighLightLineColor = clWhite
          ShadowLineColor = clBlack
          EndColor = 12961221
          GradType = gtVert
          ImageIndex = 0
          RoundDegree = 3
          TextOffSetX = 0
          MouseInBeginColor = clWhite
          MouseInEndColor = 9803157
          OnClick = GradRoundBtn3Click
        end
        object GradRoundBtn6: TGradRoundBtn
          left = 358
          top = 36
          width = 100
          height = 29
          BeginColor = clWhite
          Caption = #45803#44592
          HighLightLineColor = clWhite
          ShadowLineColor = clBlack
          EndColor = 12961221
          GradType = gtVert
          ImageIndex = 0
          RoundDegree = 3
          TextOffSetX = 0
          MouseInBeginColor = clWhite
          MouseInEndColor = 9803157
          OnClick = GradRoundBtn5Click
        end
        object GradRoundBtn15: TGradRoundBtn
          left = 259
          top = 36
          width = 100
          height = 29
          BeginColor = clWhite
          Caption = #51088#46041#49373#49457
          HighLightLineColor = clWhite
          ShadowLineColor = clBlack
          EndColor = 12961221
          GradType = gtVert
          ImageIndex = 0
          RoundDegree = 3
          TextOffSetX = 0
          MouseInBeginColor = clWhite
          MouseInEndColor = 9803157
          OnClick = GradRoundBtn15Click
        end
        object Year2: TSpinEdit
          Left = 63
          Top = 24
          Width = 54
          Height = 24
          Font.Charset = ANSI_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          MaxValue = 2090
          MinValue = 1990
          ParentFont = False
          TabOrder = 0
          Value = 2004
        end
      end
      object sg_Grid2: TAdvStringGrid
        Left = 0
        Top = 73
        Width = 781
        Height = 489
        Cursor = crDefault
        Align = alClient
        ColCount = 6
        DefaultRowHeight = 18
        FixedColor = 15461355
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Arial'
        Font.Style = []
        Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRangeSelect, goDrawFocusSelected, goEditing]
        ParentFont = False
        ScrollBars = ssBoth
        TabOrder = 1
        OnGetEditMask = sg_Grid2GetEditMask
        OnKeyPress = sg_Grid1KeyPress
        OnGetAlignment = sg_Grid2GetAlignment
        OnCanEditCell = sg_Grid1CanEditCell
        ActiveCellShow = True
        ActiveCellFont.Charset = DEFAULT_CHARSET
        ActiveCellFont.Color = clWindowText
        ActiveCellFont.Height = -11
        ActiveCellFont.Name = 'MS Sans Serif'
        ActiveCellFont.Style = [fsBold]
        ColumnHeaders.Strings = (
          ''
          #51077#49324#50672#49688
          #51077#49324#51068#51088
          #51077#49324#51068#51088
          #50672#52264#51068#49688
          #48708'    '#44256)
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
        FixedColWidth = 20
        FixedRowHeight = 18
        FixedRowAlways = True
        FixedColAlways = True
        FixedFont.Charset = ANSI_CHARSET
        FixedFont.Color = clWindowText
        FixedFont.Height = -12
        FixedFont.Name = 'Arial'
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
        SortSettings.Column = 3
        SortSettings.Full = False
        SortSettings.UpGlyph.Data = {
          72020000424D720200000000000036000000280000000E0000000D0000000100
          1800000000003C02000000000000000000000000000000000000C6C6C6C6C6C6
          C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6FF6363FF6363FF6363FF6363FF3131C6C6
          C6C6C6C60000C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6FF9C00FF9C00FFFF
          FFFFFFFFFF6363FF6363FF3131C6C6C60000C6C6C6C6C6C6C6C6C6C6C6C6C6C6
          C6FF9C00FFCE63FFFFFFFF6300FF3131FF3131FF3131FF3131FF31310000C6C6
          C6C6C6C6C6C6C6C6C6C6FF9C00FFCE00FFCE00FF9C00FF6300C6C6C6C6C6C6C6
          C6C6630000FF63000000C6C6C6C6C6C6C6C6C6C6C6C6FF9C00FFCE00FF9C00FF
          9C00FF6300C6C6C6C6C6C6C6C6C6C6C6C66300000000C6C6C6C6C6C6C6C6C6FF
          9C00FFFF00FFCE00FF9C00FF6300C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6
          0000C6C6C6C6C6C6C6C6C6FF9C00FFFF00FFFF00FFCE00FF6300C6C6C6C6C6C6
          C6C6C6C6C6C6C6C6C6C6C6C60000000000949494949494949494FFFF00FFFF00
          FFFF00949494949494949494000000C6C6C6C6C6C6C6C6C60000C6C6C6000000
          FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00000000C6C6C6C6C6C6C6C6
          C6C6C6C60000C6C6C6C6C6C6000000FFFF00FFFF00FFFF00FFFF00FFFF000000
          00C6C6C6C6C6C6C6C6C6C6C6C6C6C6C60000C6C6C6C6C6C6C6C6C6000000FFFF
          00FFFF00FFFF00000000C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C60000C6C6
          C6C6C6C6C6C6C6C6C6C6000000FFFF00000000C6C6C6C6C6C6C6C6C6C6C6C6C6
          C6C6C6C6C6C6C6C60000C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6000000C6C6C6C6
          C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C60000}
        SortSettings.DownGlyph.Data = {
          72020000424D720200000000000036000000280000000E0000000D0000000100
          1800000000003C02000000000000000000000000000000000000C6C6C6C6C6C6
          C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6000000C6C6C6C6C6C6C6C6C6C6C6
          C6C6C6C60000C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6000000FFFF
          00000000C6C6C6C6C6C6C6C6C6C6C6C60000C6C6C6C6C6C6C6C6C6C6C6C6C6C6
          C6C6C6C6000000FFFF00FFFF00FFFF00000000C6C6C6C6C6C6C6C6C60000C6C6
          C6C6C6C6C6C6C6C6C6C6C6C6C6000000FFFF00FFFF00FFFF00FFFF00FFFF0000
          0000C6C6C6C6C6C60000C6C6C6C6C6C6C6C6C6C6C6C6000000FFFF00FFFF00FF
          FF00FFFF00FFFF00FFFF00FFFF00000000C6C6C60000C6C6C6C6C6C6C6C6C600
          0000848484848484848484FFFF00FFFF00FFFF00FFFF00848484848484000000
          0000C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6FF6300FFCE00FFFF00FFFF00
          FF9C00C6C6C6C6C6C6C6C6C60000C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6
          FF6300FFCE00FF9C00FFCE00FF9C00C6C6C6C6C6C6C6C6C60000C6C6C6C6C6C6
          C6C6C6C6C6C6C6C6C6FF6300FF9C00FF9C00FF9C00FF6363FF9C00C6C6C6C6C6
          C6C6C6C60000C6C6C6C6C6C6C6C6C6C6C6C6FF3131CE6300FF6300FF9C00FFCE
          00FF6363FF9C00C6C6C6C6C6C6C6C6C60000FF3131FF3131FF3131FF3131FF31
          31FF3131FF6300FFFFFFFF6363FF6363C6C6C6C6C6C6C6C6C6C6C6C60000C6C6
          C6FF3131FF6363FF6363FF6363FFFFFFFFFFFFFF6363FF6363C6C6C6C6C6C6C6
          C6C6C6C6C6C6C6C60000C6C6C6C6C6C6FF3131FF6363FF6363FF6363FF6363C6
          C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C60000}
        Version = '5.8.7.0'
        ColWidths = (
          20
          78
          98
          90
          78
          238)
        RowHeights = (
          18
          18
          18
          18
          18
          18
          18
          18
          18
          18)
        object Memo3: TMemo
          Left = 576
          Top = 256
          Width = 273
          Height = 113
          ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
          Lines.Strings = (
            'Memo1')
          TabOrder = 2
          Visible = False
        end
        object ListBox2: TListBox
          Left = 776
          Top = 8
          Width = 97
          Height = 369
          ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
          ItemHeight = 15
          TabOrder = 3
          Visible = False
        end
      end
    end
    object TabSheet3: TTabSheet
      Caption = #51221#49328' '#51089#50629' '#48143' '#51312#54924'/'#52636#47141
      ImageIndex = 2
      object stgrid1: TAdvStringGrid
        Left = 0
        Top = 132
        Width = 781
        Height = 430
        Cursor = crDefault
        Align = alClient
        ColCount = 12
        DefaultRowHeight = 18
        FixedColor = 15461355
        FixedCols = 6
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Arial'
        Font.Style = []
        Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRangeSelect, goDrawFocusSelected, goEditing]
        ParentFont = False
        ScrollBars = ssBoth
        TabOrder = 1
        OnDrawCell = stgrid1DrawCell
        OnKeyPress = sg_Grid1KeyPress
        OnGetAlignment = stgrid1GetAlignment
        OnClickSort = stgrid1ClickSort
        OnCanEditCell = stgrid1CanEditCell
        OnCellValidate = stgrid1CellValidate
        ActiveCellShow = True
        ActiveCellFont.Charset = DEFAULT_CHARSET
        ActiveCellFont.Color = clWindowText
        ActiveCellFont.Height = -11
        ActiveCellFont.Name = 'MS Sans Serif'
        ActiveCellFont.Style = [fsBold]
        ColumnHeaders.Strings = (
          #49692#48264
          ''
          #44060#51064#48264#54840
          #49457#47749
          #51077#49324#51068
          #44540#47924#48512#49436
          #48372#51316#51068#49688
          #45572#51652#51068#49688
          #50672#52264#51068#49688
          #50672#52264#54633#44228
          #49324#50857#51068#49688
          #51648#44553#51068#49688)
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
        FixedColWidth = 35
        FixedRowHeight = 18
        FixedRowAlways = True
        FixedColAlways = True
        FixedFont.Charset = ANSI_CHARSET
        FixedFont.Color = clWindowText
        FixedFont.Height = -12
        FixedFont.Name = 'Arial'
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
        SortSettings.AutoColumnMerge = True
        SortSettings.Column = 3
        SortSettings.UpGlyph.Data = {
          72020000424D720200000000000036000000280000000E0000000D0000000100
          1800000000003C02000000000000000000000000000000000000C6C6C6C6C6C6
          C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6FF6363FF6363FF6363FF6363FF3131C6C6
          C6C6C6C60000C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6FF9C00FF9C00FFFF
          FFFFFFFFFF6363FF6363FF3131C6C6C60000C6C6C6C6C6C6C6C6C6C6C6C6C6C6
          C6FF9C00FFCE63FFFFFFFF6300FF3131FF3131FF3131FF3131FF31310000C6C6
          C6C6C6C6C6C6C6C6C6C6FF9C00FFCE00FFCE00FF9C00FF6300C6C6C6C6C6C6C6
          C6C6630000FF63000000C6C6C6C6C6C6C6C6C6C6C6C6FF9C00FFCE00FF9C00FF
          9C00FF6300C6C6C6C6C6C6C6C6C6C6C6C66300000000C6C6C6C6C6C6C6C6C6FF
          9C00FFFF00FFCE00FF9C00FF6300C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6
          0000C6C6C6C6C6C6C6C6C6FF9C00FFFF00FFFF00FFCE00FF6300C6C6C6C6C6C6
          C6C6C6C6C6C6C6C6C6C6C6C60000000000949494949494949494FFFF00FFFF00
          FFFF00949494949494949494000000C6C6C6C6C6C6C6C6C60000C6C6C6000000
          FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF00000000C6C6C6C6C6C6C6C6
          C6C6C6C60000C6C6C6C6C6C6000000FFFF00FFFF00FFFF00FFFF00FFFF000000
          00C6C6C6C6C6C6C6C6C6C6C6C6C6C6C60000C6C6C6C6C6C6C6C6C6000000FFFF
          00FFFF00FFFF00000000C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C60000C6C6
          C6C6C6C6C6C6C6C6C6C6000000FFFF00000000C6C6C6C6C6C6C6C6C6C6C6C6C6
          C6C6C6C6C6C6C6C60000C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6000000C6C6C6C6
          C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C60000}
        SortSettings.DownGlyph.Data = {
          72020000424D720200000000000036000000280000000E0000000D0000000100
          1800000000003C02000000000000000000000000000000000000C6C6C6C6C6C6
          C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6000000C6C6C6C6C6C6C6C6C6C6C6
          C6C6C6C60000C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6000000FFFF
          00000000C6C6C6C6C6C6C6C6C6C6C6C60000C6C6C6C6C6C6C6C6C6C6C6C6C6C6
          C6C6C6C6000000FFFF00FFFF00FFFF00000000C6C6C6C6C6C6C6C6C60000C6C6
          C6C6C6C6C6C6C6C6C6C6C6C6C6000000FFFF00FFFF00FFFF00FFFF00FFFF0000
          0000C6C6C6C6C6C60000C6C6C6C6C6C6C6C6C6C6C6C6000000FFFF00FFFF00FF
          FF00FFFF00FFFF00FFFF00FFFF00000000C6C6C60000C6C6C6C6C6C6C6C6C600
          0000848484848484848484FFFF00FFFF00FFFF00FFFF00848484848484000000
          0000C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6FF6300FFCE00FFFF00FFFF00
          FF9C00C6C6C6C6C6C6C6C6C60000C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6
          FF6300FFCE00FF9C00FFCE00FF9C00C6C6C6C6C6C6C6C6C60000C6C6C6C6C6C6
          C6C6C6C6C6C6C6C6C6FF6300FF9C00FF9C00FF9C00FF6363FF9C00C6C6C6C6C6
          C6C6C6C60000C6C6C6C6C6C6C6C6C6C6C6C6FF3131CE6300FF6300FF9C00FFCE
          00FF6363FF9C00C6C6C6C6C6C6C6C6C60000FF3131FF3131FF3131FF3131FF31
          31FF3131FF6300FFFFFFFF6363FF6363C6C6C6C6C6C6C6C6C6C6C6C60000C6C6
          C6FF3131FF6363FF6363FF6363FFFFFFFFFFFFFF6363FF6363C6C6C6C6C6C6C6
          C6C6C6C6C6C6C6C60000C6C6C6C6C6C6FF3131FF6363FF6363FF6363FF6363C6
          C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C6C60000}
        SortSettings.FixedCols = True
        Version = '5.8.7.0'
        ColWidths = (
          35
          0
          60
          90
          85
          130
          60
          67
          63
          60
          61
          62)
        RowHeights = (
          18
          18
          18
          18
          18
          18
          18
          18
          18
          18)
        object Memo1: TMemo
          Left = 552
          Top = 256
          Width = 185
          Height = 113
          ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
          Lines.Strings = (
            'Memo1')
          TabOrder = 2
          Visible = False
        end
        object Work_Year: TListBox
          Left = 776
          Top = 184
          Width = 97
          Height = 249
          ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
          ItemHeight = 15
          TabOrder = 3
          Visible = False
        end
      end
      object Panel1: TPanel
        Left = 0
        Top = 0
        Width = 781
        Height = 132
        Align = alTop
        TabOrder = 0
        object GradRoundBtn7: TGradRoundBtn
          left = 457
          top = 9
          width = 110
          height = 29
          BeginColor = clWhite
          Caption = #45824#49345#51088#49440#51221
          HighLightLineColor = clWhite
          ShadowLineColor = clBlack
          EndColor = 12961221
          GradType = gtVert
          ImageIndex = 0
          RoundDegree = 3
          TextOffSetX = 0
          MouseInBeginColor = clWhite
          MouseInEndColor = 9803157
          OnClick = GradRoundBtn7Click
        end
        object GradRoundBtn8: TGradRoundBtn
          left = 567
          top = 9
          width = 110
          height = 29
          BeginColor = clWhite
          Caption = #51221#49328
          HighLightLineColor = clWhite
          ShadowLineColor = clBlack
          EndColor = 12961221
          GradType = gtVert
          ImageIndex = 0
          RoundDegree = 3
          TextOffSetX = 0
          MouseInBeginColor = clWhite
          MouseInEndColor = 9803157
          OnClick = GradRoundBtn8Click
        end
        object GradRoundBtn9: TGradRoundBtn
          left = 567
          top = 65
          width = 110
          height = 29
          BeginColor = clWhite
          Caption = #49325#51228
          HighLightLineColor = clWhite
          ShadowLineColor = clBlack
          EndColor = 12961221
          GradType = gtVert
          ImageIndex = 0
          RoundDegree = 3
          TextOffSetX = 0
          MouseInBeginColor = clWhite
          MouseInEndColor = 9803157
          OnClick = GradRoundBtn9Click
        end
        object GradRoundBtn10: TGradRoundBtn
          left = 567
          top = 93
          width = 110
          height = 29
          BeginColor = clWhite
          Caption = #45803#44592
          HighLightLineColor = clWhite
          ShadowLineColor = clBlack
          EndColor = 12961221
          GradType = gtVert
          ImageIndex = 0
          RoundDegree = 3
          TextOffSetX = 0
          MouseInBeginColor = clWhite
          MouseInEndColor = 9803157
          OnClick = GradRoundBtn5Click
        end
        object GradRoundBtn11: TGradRoundBtn
          left = 457
          top = 93
          width = 110
          height = 29
          BeginColor = clWhite
          Caption = 'EXCEL'
          HighLightLineColor = clWhite
          ShadowLineColor = clBlack
          EndColor = 12961221
          GradType = gtVert
          ImageIndex = 0
          RoundDegree = 3
          TextOffSetX = 0
          MouseInBeginColor = clWhite
          MouseInEndColor = 9803157
          OnClick = GradRoundBtn11Click
        end
        object GradRoundBtn12: TGradRoundBtn
          left = 567
          top = 37
          width = 110
          height = 29
          BeginColor = clWhite
          Caption = #52636#47141
          HighLightLineColor = clWhite
          ShadowLineColor = clBlack
          EndColor = 12961221
          GradType = gtVert
          ImageIndex = 0
          RoundDegree = 3
          TextOffSetX = 0
          MouseInBeginColor = clWhite
          MouseInEndColor = 9803157
          OnClick = GradRoundBtn12Click
        end
        object GradRoundBtn13: TGradRoundBtn
          left = 457
          top = 65
          width = 110
          height = 29
          BeginColor = clWhite
          Caption = #51200#51109
          HighLightLineColor = clWhite
          ShadowLineColor = clBlack
          EndColor = 12961221
          GradType = gtVert
          ImageIndex = 0
          RoundDegree = 3
          TextOffSetX = 0
          MouseInBeginColor = clWhite
          MouseInEndColor = 9803157
          OnClick = GradRoundBtn13Click
        end
        object GradRoundBtn14: TGradRoundBtn
          left = 457
          top = 37
          width = 110
          height = 29
          BeginColor = clWhite
          Caption = #44208#44284#51312#54924
          HighLightLineColor = clWhite
          ShadowLineColor = clBlack
          EndColor = 12961221
          GradType = gtVert
          ImageIndex = 0
          RoundDegree = 3
          TextOffSetX = 0
          MouseInBeginColor = clWhite
          MouseInEndColor = 9803157
          OnClick = GradRoundBtn14Click
        end
        object GroupBox1: TGroupBox
          Left = 1
          Top = 5
          Width = 453
          Height = 90
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clNavy
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 0
          object Label13: TLabel
            Left = 153
            Top = 67
            Width = 48
            Height = 15
            Caption = #49548#49549#48512#49436
            Font.Charset = ANSI_CHARSET
            Font.Color = clNavy
            Font.Height = -12
            Font.Name = 'Arial'
            Font.Style = []
            ParentFont = False
          end
          object Label2: TLabel
            Left = 12
            Top = 68
            Width = 48
            Height = 15
            Caption = #51089#50629#45380#46020
            Font.Charset = ANSI_CHARSET
            Font.Color = clNavy
            Font.Height = -12
            Font.Name = 'Arial'
            Font.Style = []
            ParentFont = False
          end
          object Label1: TLabel
            Left = 122
            Top = 68
            Width = 12
            Height = 15
            Caption = #45380
            Font.Charset = ANSI_CHARSET
            Font.Color = clNavy
            Font.Height = -12
            Font.Name = 'Arial'
            Font.Style = []
            ParentFont = False
          end
          object rg_1: TRadioGroup
            Left = 8
            Top = 16
            Width = 127
            Height = 36
            Columns = 2
            Font.Charset = ANSI_CHARSET
            Font.Color = clNavy
            Font.Height = -12
            Font.Name = 'Arial'
            Font.Style = []
            ItemIndex = 0
            Items.Strings = (
              #51204#52404
              #48512#49436)
            ParentFont = False
            TabOrder = 0
          end
          object se_Year: TSpinEdit
            Left = 66
            Top = 64
            Width = 54
            Height = 24
            Font.Charset = ANSI_CHARSET
            Font.Color = clBlack
            Font.Height = -12
            Font.Name = 'Arial'
            Font.Style = []
            MaxValue = 2090
            MinValue = 1990
            ParentFont = False
            TabOrder = 1
            Value = 2004
          end
          object rg_2: TRadioGroup
            Left = 136
            Top = 16
            Width = 297
            Height = 36
            Columns = 4
            Font.Charset = ANSI_CHARSET
            Font.Color = clNavy
            Font.Height = -12
            Font.Name = 'Arial'
            Font.Style = []
            ItemIndex = 0
            Items.Strings = (
              #51204'  '#52404
              #51068#48152#51649
              #51204#51076#51032
              #45800#49884#44036)
            ParentFont = False
            TabOrder = 2
          end
          object cb_deptcd: TColumnComboBox
            Left = 208
            Top = 64
            Width = 151
            Height = 22
            Color = clWindow
            Version = '1.4.0.2'
            Visible = True
            Ctl3D = True
            Columns = <
              item
                Color = clWindow
                ColumnType = ctText
                Width = 125
                Alignment = taLeftJustify
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -12
                Font.Name = #44404#47548#52404
                Font.Style = []
              end
              item
                Color = clWindow
                ColumnType = ctText
                Width = 30
                Alignment = taLeftJustify
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -12
                Font.Name = #44404#47548#52404
                Font.Style = []
              end>
            ComboItems = <>
            EditColumn = -1
            EditHeight = 16
            DropWidth = 184
            DropHeight = 200
            Enabled = True
            Font.Charset = ANSI_CHARSET
            Font.Color = clWindowText
            Font.Height = -12
            Font.Name = 'Arial'
            Font.Style = []
            GridLines = True
            ItemIndex = -1
            LookupColumn = 0
            LabelFont.Charset = DEFAULT_CHARSET
            LabelFont.Color = clWindowText
            LabelFont.Height = -11
            LabelFont.Name = 'MS Sans Serif'
            LabelFont.Style = []
            ParentCtl3D = False
            ParentFont = False
            SortColumn = 0
            TabOrder = 3
          end
        end
        object Panel4: TPanel
          Left = 1
          Top = 1
          Width = 100
          Height = 19
          BevelOuter = bvNone
          Caption = #51312#54924#51312#44148
          Color = clNavy
          Font.Charset = ANSI_CHARSET
          Font.Color = clWhite
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 1
        end
        object AllDelete: TCheckBox
          Left = 292
          Top = 102
          Width = 149
          Height = 17
          Caption = #51204#52404#51088#47308#49325#51228#54980' '#51116#49373#49457
          Font.Charset = ANSI_CHARSET
          Font.Color = clRed
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          ParentFont = False
          TabOrder = 2
        end
      end
    end
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 592
    Width = 789
    Height = 19
    Panels = <>
  end
  object Panel2: TPanel
    Left = 168
    Top = 200
    Width = 553
    Height = 146
    Color = 15724527
    TabOrder = 2
    Visible = False
    object Gauge1: TGauge
      Left = 1
      Top = 125
      Width = 551
      Height = 20
      Align = alBottom
      ForeColor = clLime
      Progress = 0
    end
    object Panel3: TPanel
      Left = 5
      Top = 5
      Width = 544
      Height = 120
      BevelInner = bvLowered
      BorderStyle = bsSingle
      Color = clSilver
      TabOrder = 0
      object Label10: TLabel
        Left = 2
        Top = 2
        Width = 536
        Height = 22
        Align = alTop
        Alignment = taCenter
        Caption = #51104#49884#47564' '#44592#45796#47140' '#51452#49901#49884#50836
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlue
        Font.Height = -19
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
        ParentShowHint = False
        ShowHint = False
        Layout = tlCenter
      end
      object Label12: TLabel
        Left = 2
        Top = 92
        Width = 536
        Height = 22
        Align = alBottom
        Alignment = taCenter
        Caption = #50672#50900#52264' '#44228#49328' '#51473#51077#45768#45796'.!!!'
        Font.Charset = ANSI_CHARSET
        Font.Color = clRed
        Font.Height = -19
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
        ParentShowHint = False
        ShowHint = False
        Layout = tlCenter
      end
      object Animate1: TAnimate
        Left = 2
        Top = 24
        Width = 536
        Height = 50
        Align = alTop
        AutoSize = False
        CommonAVI = aviCopyFiles
        ParentShowHint = False
        ShowHint = False
        StopFrame = 31
      end
    end
  end
  object DS2: TDataSource
    DataSet = CDSet2
    Left = 221
    Top = 533
  end
  object CDSet2: TADOQuery
    Connection = GADMCOS.ADOConn
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    Parameters = <>
    SQL.Strings = (
      'SELECT A.ID ID, A.NM NM, A.IN_DTE IN_DTE,'
      '       B.JOBTYPE_CD JOBTYPE_CD, B.POSRK_CD POSRK_CD,'
      '       B.DEPT_CD DEPT_CD, B.COST_UNT_CD COST_UNT_CD,'
      '       C.DTE DTE, C.CLS_CD CLS_CD, C.SDTE APPDTE,'
      '       C.EDTE APPEDTE, C.CLS_CD APPCLS_CD,'
      '       E.SERIALNO  SERIALNO,'
      '       ISNULL(B.YMVAC_OCCR,0) YMVAC_OCCR,'
      '       ISNULL(B.YRVAC_OCCR,0) YRVAC_OCCR,'
      '       ISNULL(B.A_YRV_OCCR,0) A_YRV_OCCR,'
      
        '       ISNULL(B.YMVAC_OCCR+B.YRVAC_OCCR+B.A_YRV_OCCR,0) TOTAL_CN' +
        'T1,'
      '       ISNULL(B.CMVAC_OCCR,0) CMVAC_OCCR,'
      '       ISNULL(B.CRVAC_OCCR,0) CRVAC_OCCR,'
      '       ISNULL(B.C_YRV_OCCR,0) C_YRV_OCCR,'
      
        '       ISNULL(B.CMVAC_OCCR+B.CRVAC_OCCR+B.C_YRV_OCCR,0) CTOTAL_C' +
        'NT,'
      '       ISNULL(B.PRVAC_OCCR,0) PRVAC_OCCR,'
      '       ISNULL(B.YMVAC_USE,0)  YMVAC_USE,'
      '       ISNULL(B.YRVAC_USE,0)  YRVAC_USE,'
      '       ISNULL(B.A_YRV_USE,0)  A_YRV_USE,'
      '       ISNULL(B.YMVAC_USE+B.YRVAC_USE+B.A_YRV_USE,0) TOTAL_CNT2,'
      '       ISNULL(B.YMVAC_PYDY,0) YMVAC_PYDY,'
      '       ISNULL(B.YRVAC_PYDY,0) YRVAC_PYDY,'
      '       ISNULL(B.A_YRV_PYDY,0) A_YRV_PYDY,'
      
        '       ISNULL(B.YMVAC_PYDY+B.YRVAC_PYDY+B.A_YRV_PYDY,0) TOTAL_CN' +
        'T3,'
      '       0 TOTAL_CNT5,'
      
        '       ISNULL(B.YMVAC_OCCR+B.YRVAC_OCCR+B.A_YRV_OCCR+B.YMVAC_USE' +
        '+B.YRVAC_USE+B.A_YRV_USE+B.YMVAC_PYDY+B.YRVAC_PYDY+B.A_YRV_PYDY,' +
        '0) TOTAL_CNT4,'
      '       ISNULL(B.TIME,0) TIME'
      'FROM  GAINSAMT A,'
      '( SELECT B.YR, B.ID, B.JOBTYPE_CD JOBTYPE_CD,'
      '         B.POSRK_CD POSRK_CD, B.DEPT_CD DEPT_CD,'
      '         B.COST_UNT_CD   COST_UNT_CD,'
      '         ISNULL(B.YMVAC_OCCR,0)  YMVAC_OCCR,'
      '         ISNULL(B.YRVAC_OCCR,0)  YRVAC_OCCR,'
      '         ISNULL(B.A_YRV_OCCR,0)  A_YRV_OCCR,'
      '         ISNULL(B.CMVAC_OCCR,0) CMVAC_OCCR,'
      '         ISNULL(B.CRVAC_OCCR,0) CRVAC_OCCR,'
      '         ISNULL(B.C_YRV_OCCR,0) C_YRV_OCCR,'
      '         ISNULL(B.PRVAC_OCCR,0)  PRVAC_OCCR,'
      '         ISNULL(B.YMVAC_USE,0)   YMVAC_USE,'
      '         ISNULL(B.YRVAC_USE,0)   YRVAC_USE,'
      '         ISNULL(B.A_YRV_USE,0)   A_YRV_USE,'
      '         ISNULL(B.YMVAC_PYDY,0)  YMVAC_PYDY,'
      '         ISNULL(B.YRVAC_PYDY,0)  YRVAC_PYDY,'
      '         ISNULL(B.A_YRV_PYDY,0)  A_YRV_PYDY,'
      '         ISNULL(B.TIME,0)        TIME'
      '   FROM GAPWKSTT B'
      '   WHERE B.YR =   '#39'2004'#39
      '   AND   B.ID = '#39'02370'#39
      ') B,'
      '( SELECT  C.ID,'
      '          SUBSTRING(C.DTE,5,2)||'#39'/'#39'||SUBSTRING(C.DTE,7,2) DTE,'
      '          C.CLS_CD, A.EDTE,  C.SDTE'
      '   FROM GAWRKSDT C , GAWRKSAT A'
      '   WHERE C.CLS_CD IN ('#39'01'#39','#39'03'#39','#39'04'#39','#39'05'#39','#39'13'#39','#39'14'#39','#39'15'#39')'
      '   AND C.DTE LIKE '#39'2004%'#39
      '   AND C.ID = A.ID'
      '   AND C.CLS_CD = A.CLS_CD'
      '   AND C.SDTE = A.SDTE'
      '   AND A.YN = '#39'Y'#39
      ' ) C, CCDEPART E'
      'WHERE B.ID *= A.ID'
      'AND B.ID   *= C.ID'
      'AND B.DEPT_CD = E.DEPT_CD'
      'AND B.JOBTYPE_CD <> '#39'61'#39
      'ORDER BY A.ID , C.CLS_CD, C.DTE')
    Left = 183
    Top = 533
  end
  object tmp_ALL: TADOQuery
    Connection = GADMCOS.ADOConn
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    Parameters = <>
    SQL.Strings = (
      'SELECT'
      '   A.ID,'
      '   A.IN_DTE,'
      '   A.RET_DTE,'
      '   A.JOBTYPE_CD,'
      '   A.POSRK_CD,'
      '   A.DEPT_CD,'
      '   A.COST_UNT_CD,'
      '   ISNULL(A.PTM_WKTM,0) PTM_WKTM,'
      '   CASE DTE01 WHEN NULL THEN 0 ELSE 1 END DTE01 ,'
      '   CASE DTE02 WHEN NULL THEN 0 ELSE 1 END DTE02 ,'
      '   CASE DTE03 WHEN NULL THEN 0 ELSE 1 END DTE03 ,'
      '   CASE DTE04 WHEN NULL THEN 0 ELSE 1 END DTE04 ,'
      '   CASE DTE05 WHEN NULL THEN 0 ELSE 1 END DTE05 ,'
      '   CASE DTE06 WHEN NULL THEN 0 ELSE 1 END DTE06 ,'
      '   CASE DTE07 WHEN NULL THEN 0 ELSE 1 END DTE07 ,'
      '   CASE DTE08 WHEN NULL THEN 0 ELSE 1 END DTE08 ,'
      '   CASE DTE09 WHEN NULL THEN 0 ELSE 1 END DTE09 ,'
      '   CASE DTE10 WHEN NULL THEN 0 ELSE 1 END DTE10 ,'
      '   CASE DTE11 WHEN NULL THEN 0 ELSE 1 END DTE11 ,'
      '   CASE DTE12 WHEN NULL THEN 0 ELSE 1 END DTE12 ,'
      '   C.CNT YMVAC_USE,'#9#9'/*'#49324#50857#50900#52264'*/'
      '   E.CNT YRVAC_USE,'#9#9'/*'#49324#50857#45380#52264'*/'
      
        '   CONVERT(INTEGER, DATEDIFF(YY, CONVERT(DATETIME,   '#39'2004'#39' , 10' +
        '2), CONVERT(DATETIME,   '#39'2004'#39' ))) WORK_TERM,'
      '   CONVERT(VARCHAR(4), GETDATE(), 102) YYYY'
      'FROM'
      '('
      '    SELECT'
      
        '        ID,IN_DTE,RET_DTE,JOBTYPE_CD,POSRK_CD,DEPT_CD,COST_UNT_C' +
        'D,PTM_WKTM'
      '    FROM GAINSAMT'
      '    WHERE ID IN'
      '    ('
      '            SELECT ID'
      '          '#9#9'FROM  GAINSAMT'
      
        '    '#9#9'      WHERE'#9'((DEPT_CD <> '#39'BOH'#39') OR ( DEPT_CD = '#39'BOH'#39' AND B' +
        'LN_DTE > '#39'20040101'#39' ))'
      
        '    '#9#9'      AND  JOBTYPE_CD IN ('#39'02'#39','#39'04'#39','#39'14'#39','#39'31'#39','#39'32'#39','#39'33'#39','#39'3' +
        '4'#39','#39'35'#39','#39'36'#39','#39'37'#39','
      
        '                '#39'38'#39','#39'40'#39','#39'43'#39','#39'61'#39','#39'71'#39','#39'72'#39','#39'73'#39','#39'74'#39','#39'75'#39','#39'76' +
        #39','#39'77'#39','
      '                '#39'81'#39','#39'48'#39','#39'46'#39','#39'47'#39','#39'97'#39')'
      '            AND (RET_DTE IS NULL OR RET_DTE >= '#39'20040101'#39')'
      '            AND IN_DTE <= '#39'20040101'#39
      '            AND ID NOT IN'
      '            ('
      '                SELECT B.ID'
      '               '#9'FROM GAAPOINT A,'
      
        '                     (SELECT ID, MAX(DTE) DTE FROM GAAPOINT WHER' +
        'E DTE <= '#39'20040101'#39
      
        '                      AND ID IN ( SELECT ID FROM GAINSAMT WHERE ' +
        'BLN_DTE >= '#39'20040101'#39' AND RET_DTE IS NULL)'
      '                      GROUP BY ID'
      #9#9#9#9'                  ) B'
      '                WHERE A.BLN_CD = '#39'BOH'#39
      '                AND A.ID  = B.ID'
      '                AND A.DTE = B.DTE'
      '             )'
      '     )'
      ') A, /* '#51064#49324#44592#48376#51221#48372#51032' '#49324#48264' */'
      '('
      '    SELECT'
      '        GAWRKSDT.ID,'
      
        '        SUM(CASE SUBSTRING(GAWRKSDT.DTE,5,2) WHEN '#39'01'#39' THEN 1 EN' +
        'D) DTE01,'
      
        '        SUM(CASE SUBSTRING(GAWRKSDT.DTE,5,2) WHEN '#39'02'#39' THEN 1 EN' +
        'D) DTE02,'
      
        '        SUM(CASE SUBSTRING(GAWRKSDT.DTE,5,2) WHEN '#39'03'#39' THEN 1 EN' +
        'D) DTE03,'
      
        '        SUM(CASE SUBSTRING(GAWRKSDT.DTE,5,2) WHEN '#39'04'#39' THEN 1 EN' +
        'D) DTE04,'
      
        '        SUM(CASE SUBSTRING(GAWRKSDT.DTE,5,2) WHEN '#39'05'#39' THEN 1 EN' +
        'D) DTE05,'
      
        '        SUM(CASE SUBSTRING(GAWRKSDT.DTE,5,2) WHEN '#39'06'#39' THEN 1 EN' +
        'D) DTE06,'
      
        '        SUM(CASE SUBSTRING(GAWRKSDT.DTE,5,2) WHEN '#39'07'#39' THEN 1 EN' +
        'D) DTE07,'
      
        '        SUM(CASE SUBSTRING(GAWRKSDT.DTE,5,2) WHEN '#39'08'#39' THEN 1 EN' +
        'D) DTE08,'
      
        '        SUM(CASE SUBSTRING(GAWRKSDT.DTE,5,2) WHEN '#39'09'#39' THEN 1 EN' +
        'D) DTE09,'
      
        '        SUM(CASE SUBSTRING(GAWRKSDT.DTE,5,2) WHEN '#39'10'#39' THEN 1 EN' +
        'D) DTE10,'
      
        '        SUM(CASE SUBSTRING(GAWRKSDT.DTE,5,2) WHEN '#39'11'#39' THEN 1 EN' +
        'D) DTE11,'
      
        '        SUM(CASE SUBSTRING(GAWRKSDT.DTE,5,2) WHEN '#39'12'#39' THEN 1 EN' +
        'D) DTE12'
      '    FROM GAWRKSDT,GAWRKSAT'
      '    WHERE GAWRKSDT.DTE LIKE '#39'2004%'#39
      
        '    AND (GAWRKSDT.CLS_CD IN ('#39'01'#39','#39'05'#39','#39'13'#39','#39'14'#39','#39'15'#39') )  '#9'/*'#48337#44032' ' +
        ' '#44208#44540' '#55092#51649' '#51221#51649' '#45824#44592' */'
      '    AND GAWRKSDT.ID = GAWRKSAT.ID'
      '    AND GAWRKSDT.CLS_CD = GAWRKSAT.CLS_CD'
      '    AND GAWRKSDT.SDTE = GAWRKSAT.SDTE'
      '    AND GAWRKSAT.YN = '#39'Y'#39
      #9'GROUP BY GAWRKSDT.ID'
      ') B, /* '#44540#53468#51068#49688' '#53580#51060#48660#51032' '#48337#44032','#44208#44540#50640' '#45824#54620' '#50900#52264#48156#49373' '#50668#48512' */'
      '('
      '    SELECT'
      '        GAWRKSDT.ID, COUNT(GAWRKSDT.ID) CNT'
      '    FROM GAWRKSDT,GAWRKSAT'
      '    WHERE GAWRKSDT.CLS_CD = '#39'03'#39
      '    AND GAWRKSDT.DTE LIKE '#39'2004%'#39
      '    AND GAWRKSDT.ID = GAWRKSAT.ID'
      '    AND GAWRKSDT.CLS_CD = GAWRKSAT.CLS_CD'
      '    AND GAWRKSDT.SDTE = GAWRKSAT.SDTE'
      '    AND GAWRKSAT.YN = '#39'Y'#39
      '    GROUP BY GAWRKSDT.ID'
      ') C, /* '#44540#53468#51068#49688' '#53580#51060#48660#51032' '#49324#50857#50900#52264' '#54943#49688' */'
      '('
      '    SELECT'
      
        #9#9'      GAWRKSDT.ID, COUNT(GAWRKSDT.ID) CNT FROM GAWRKSDT,GAWRKS' +
        'AT'
      '    WHERE GAWRKSDT.CLS_CD = '#39'04'#39
      '    AND GAWRKSDT.DTE LIKE '#39'2004%'#39
      '    AND GAWRKSDT.ID = GAWRKSAT.ID'
      '    AND GAWRKSDT.CLS_CD = GAWRKSAT.CLS_CD'
      '    AND GAWRKSDT.SDTE = GAWRKSAT.SDTE'
      '    AND GAWRKSAT.YN = '#39'Y'#39
      '    GROUP BY GAWRKSDT.ID'
      ') E /* '#44540#53468#51068#49688' '#53580#51060#48660#51032' '#49324#50857#45380#52264' '#54943#49688'*/'
      'WHERE A.ID *= B.ID'
      'AND'#9'  A.ID *= C.ID'
      'AND'#9'  A.ID *= E.ID')
    Left = 106
    Top = 533
    object tmp_ALLID: TStringField
      FieldName = 'ID'
      Size = 5
    end
    object tmp_ALLIN_DTE: TStringField
      FieldName = 'IN_DTE'
    end
    object tmp_ALLRET_DTE: TStringField
      FieldName = 'RET_DTE'
      Size = 10
    end
    object tmp_ALLJOBTYPE_CD: TStringField
      FieldName = 'JOBTYPE_CD'
      Size = 4
    end
    object tmp_ALLPOSRK_CD: TStringField
      FieldName = 'POSRK_CD'
      Size = 4
    end
    object tmp_ALLDEPT_CD: TStringField
      FieldName = 'DEPT_CD'
      Size = 10
    end
    object tmp_ALLCOST_UNT_CD: TStringField
      FieldName = 'COST_UNT_CD'
      Size = 5
    end
    object tmp_ALLPTM_WKTM: TBCDField
      FieldName = 'PTM_WKTM'
      Precision = 12
      Size = 0
    end
    object tmp_ALLDTE01: TIntegerField
      FieldName = 'DTE01'
    end
    object tmp_ALLDTE02: TIntegerField
      FieldName = 'DTE02'
    end
    object tmp_ALLDTE03: TIntegerField
      FieldName = 'DTE03'
    end
    object tmp_ALLDTE04: TIntegerField
      FieldName = 'DTE04'
    end
    object tmp_ALLDTE05: TIntegerField
      FieldName = 'DTE05'
    end
    object tmp_ALLDTE06: TIntegerField
      FieldName = 'DTE06'
    end
    object tmp_ALLDTE07: TIntegerField
      FieldName = 'DTE07'
    end
    object tmp_ALLDTE08: TIntegerField
      FieldName = 'DTE08'
    end
    object tmp_ALLDTE09: TIntegerField
      FieldName = 'DTE09'
    end
    object tmp_ALLDTE10: TIntegerField
      FieldName = 'DTE10'
    end
    object tmp_ALLDTE11: TIntegerField
      FieldName = 'DTE11'
    end
    object tmp_ALLDTE12: TIntegerField
      FieldName = 'DTE12'
    end
    object tmp_ALLYMVAC_USE: TIntegerField
      FieldName = 'YMVAC_USE'
    end
    object tmp_ALLYRVAC_USE: TIntegerField
      FieldName = 'YRVAC_USE'
    end
    object tmp_ALLWORK_TERM: TIntegerField
      FieldName = 'WORK_TERM'
    end
    object tmp_ALLYYYY: TStringField
      FieldName = 'YYYY'
      Size = 4
    end
  end
  object tmp_UPDATE: TADOQuery
    Connection = GADMCOS.ADOConn
    LockType = ltBatchOptimistic
    Parameters = <>
    Left = 260
    Top = 533
  end
  object Search_Query: TADOQuery
    Connection = GADMCOS.ADOConn
    LockType = ltBatchOptimistic
    Parameters = <>
    Left = 68
    Top = 533
  end
  object Temp_Query: TADOQuery
    Connection = GADMCOS.ADOConn
    LockType = ltBatchOptimistic
    Parameters = <>
    Left = 28
    Top = 533
  end
  object DataSource1: TDataSource
    DataSet = Temp_Query
    Left = 141
    Top = 533
  end
  object SaveDialog1: TSaveDialog
    Filter = 'Excel File(*.xls)|*.xls'
    Left = 337
    Top = 533
  end
  object ImageList1: TImageList
    Left = 300
    Top = 533
    Bitmap = {
      494C010101000400040010001000FFFFFFFFFF10FFFFFFFFFFFFFFFF424D3600
      0000000000003600000028000000400000001000000001002000000000000010
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000007B7B000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000007B7B007B7B
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000007B7B7B0000000000FFFFFF007B7B00000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000007B7B000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000FFFF
      0000FFFFFF00FFFFFF00FFFFFF00FFFF00000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000FFFF
      0000000000007B7B00007B7B0000FFFFFF00000000007B7B7B00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000FFFF0000FFFF
      0000FFFF0000FFFF0000000000007B7B00000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000FFFF0000FFFF
      0000FFFF0000FFFF0000FFFF00007B7B00000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000FFFF0000FFFF
      0000FFFF0000FFFFFF00FFFF0000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000FFFF
      0000FFFFFF00FFFFFF00FFFFFF00FFFF00000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000FFFF0000FFFF000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000424D3E000000000000003E000000
      2800000040000000100000000100010000000000800000000000000000000000
      000000000000000000000000FFFFFF00FFFF000000000000FFFF000000000000
      FFF3000000000000FFE7000000000000FF8F000000000000E01F000000000000
      EE3F000000000000C07F000000000000A83F00000000000082BF000000000000
      80BF00000000000081BF00000000000080FF000000000000D3FF000000000000
      F0FF000000000000FFFF00000000000000000000000000000000000000000000
      000000000000}
  end
end
