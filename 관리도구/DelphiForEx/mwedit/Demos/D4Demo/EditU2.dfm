object Form1: TForm1
  Left = 354
  Top = 223
  Width = 640
  Height = 440
  Caption = 'mwCustomEdit Demo'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = True
  Position = poScreenCenter
  Visible = True
  OnCreate = FormCreate
  OnResize = FormResize
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object PageControl1: TPageControl
    Left = 0
    Top = 0
    Width = 632
    Height = 113
    ActivePage = tabFile
    Align = alTop
    TabOrder = 0
    object tabFile: TTabSheet
      Caption = 'File'
      object outFilename: TLabel
        Left = 88
        Top = 12
        Width = 42
        Height = 13
        Caption = 'Filename'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        Visible = False
      end
      object btnLoad: TButton
        Left = 8
        Top = 6
        Width = 75
        Height = 25
        Caption = '&Load'
        TabOrder = 0
        OnClick = btnLoadClick
      end
      object cbReadonly: TCheckBox
        Left = 8
        Top = 35
        Width = 73
        Height = 17
        Caption = '&ReadOnly'
        TabOrder = 1
        OnClick = cbReadonlyClick
      end
      object btnPrint: TButton
        Left = 8
        Top = 55
        Width = 75
        Height = 25
        Caption = '&Print'
        Enabled = False
        TabOrder = 2
        OnClick = btnPrintClick
      end
    end
    object tabDisplay: TTabSheet
      Caption = 'Display'
      object Label12: TLabel
        Left = 107
        Top = 36
        Width = 56
        Height = 13
        Caption = '&Right Edge:'
        FocusControl = inpRightEdge
      end
      object Label13: TLabel
        Left = 325
        Top = 42
        Width = 53
        Height = 13
        Caption = 'Scroll B&ars:'
        FocusControl = cbxScrollBars
      end
      object Label14: TLabel
        Left = 409
        Top = 12
        Width = 27
        Height = 13
        Caption = '&Color:'
        FocusControl = cbxColor
      end
      object Label15: TLabel
        Left = 409
        Top = 36
        Width = 78
        Height = 13
        Caption = 'Sel. &Foreground:'
        FocusControl = cbxForeground
      end
      object Label16: TLabel
        Left = 409
        Top = 60
        Width = 82
        Height = 13
        Caption = 'Sel. &Background:'
        FocusControl = cbxBackground
      end
      object Label26: TLabel
        Left = 107
        Top = 12
        Width = 86
        Height = 13
        Caption = 'E&xtra line spacing:'
      end
      object Label28: TLabel
        Left = 107
        Top = 60
        Width = 83
        Height = 13
        Caption = 'Right Edge Color:'
        FocusControl = cbxREColor
      end
      object cbHideSelection: TCheckBox
        Left = 8
        Top = 11
        Width = 97
        Height = 17
        Caption = 'Hide &Selection'
        TabOrder = 0
        OnClick = cbHideSelectionClick
      end
      object inpRightEdge: TSpinEdit
        Left = 195
        Top = 33
        Width = 49
        Height = 22
        MaxLength = 3
        MaxValue = 999
        MinValue = 0
        TabOrder = 1
        Value = 80
        OnChange = inpRightEdgeChange
      end
      object cbScrollPastEOL: TCheckBox
        Left = 8
        Top = 35
        Width = 97
        Height = 17
        Caption = 'Scroll Past &EOL'
        TabOrder = 2
        OnClick = cbScrollPastEOLClick
      end
      object cbxScrollBars: TComboBox
        Left = 325
        Top = 57
        Width = 81
        Height = 21
        Style = csDropDownList
        ItemHeight = 13
        TabOrder = 3
        OnChange = cbxScrollBarsChange
        Items.Strings = (
          'None'
          'Horizontal'
          'Vertical'
          'Both')
      end
      object cbxColor: TComboBox
        Left = 494
        Top = 9
        Width = 128
        Height = 21
        Style = csDropDownList
        ItemHeight = 13
        TabOrder = 4
        OnChange = cbxColorChange
        Items.Strings = (
          'clBlack'
          'clMaroon'
          'clGreen'
          'clOlive'
          'clNavy'
          'clPurple'
          'clTeal'
          'clDkGray'
          'clLtGray'
          'clRed'
          'clLime'
          'clYellow'
          'clBlue'
          'clFuchsia'
          'clAqua'
          'clWhite'
          'clScrollBar'
          'clBackground'
          'clActiveCaption'
          'clInactiveCaption'
          'clMenu'
          'clWindow'
          'clWindowFrame'
          'clMenuText'
          'clWindowText'
          'clCaptionText'
          'clActiveBorder'
          'clInactiveBorder'
          'clAppWorkSpace'
          'clHighlight'
          'clHighlightText'
          'clBtnFace'
          'clBtnShadow'
          'clGrayText'
          'clBtnText'
          'clInactiveCaptionText'
          'clBtnHighlight'
          'cl3DDkShadow'
          'cl3DLight'
          'clInfoText'
          'clInfoBk'
          'clNone')
      end
      object cbxForeground: TComboBox
        Left = 494
        Top = 33
        Width = 128
        Height = 21
        Style = csDropDownList
        ItemHeight = 13
        TabOrder = 5
        OnChange = cbxForegroundChange
        Items.Strings = (
          'clBlack'
          'clMaroon'
          'clGreen'
          'clOlive'
          'clNavy'
          'clPurple'
          'clTeal'
          'clDkGray'
          'clLtGray'
          'clRed'
          'clLime'
          'clYellow'
          'clBlue'
          'clFuchsia'
          'clAqua'
          'clWhite'
          'clScrollBar'
          'clBackground'
          'clActiveCaption'
          'clInactiveCaption'
          'clMenu'
          'clWindow'
          'clWindowFrame'
          'clMenuText'
          'clWindowText'
          'clCaptionText'
          'clActiveBorder'
          'clInactiveBorder'
          'clAppWorkSpace'
          'clHighlight'
          'clHighlightText'
          'clBtnFace'
          'clBtnShadow'
          'clGrayText'
          'clBtnText'
          'clInactiveCaptionText'
          'clBtnHighlight'
          'cl3DDkShadow'
          'cl3DLight'
          'clInfoText'
          'clInfoBk'
          'clNone')
      end
      object cbxBackground: TComboBox
        Left = 494
        Top = 57
        Width = 128
        Height = 21
        Style = csDropDownList
        ItemHeight = 13
        TabOrder = 6
        OnChange = cbxBackgroundChange
        Items.Strings = (
          'clBlack'
          'clMaroon'
          'clGreen'
          'clOlive'
          'clNavy'
          'clPurple'
          'clTeal'
          'clDkGray'
          'clLtGray'
          'clRed'
          'clLime'
          'clYellow'
          'clBlue'
          'clFuchsia'
          'clAqua'
          'clWhite'
          'clScrollBar'
          'clBackground'
          'clActiveCaption'
          'clInactiveCaption'
          'clMenu'
          'clWindow'
          'clWindowFrame'
          'clMenuText'
          'clWindowText'
          'clCaptionText'
          'clActiveBorder'
          'clInactiveBorder'
          'clAppWorkSpace'
          'clHighlight'
          'clHighlightText'
          'clBtnFace'
          'clBtnShadow'
          'clGrayText'
          'clBtnText'
          'clInactiveCaptionText'
          'clBtnHighlight'
          'cl3DDkShadow'
          'cl3DLight'
          'clInfoText'
          'clInfoBk'
          'clNone')
      end
      object btnFont: TButton
        Left = 263
        Top = 9
        Width = 121
        Height = 25
        Caption = 'F&ont'
        TabOrder = 7
        OnClick = btnFontClick
      end
      object inpExtraLineSpacing: TSpinEdit
        Left = 195
        Top = 9
        Width = 49
        Height = 22
        MaxLength = 3
        MaxValue = 99
        MinValue = -99
        TabOrder = 8
        Value = 0
        OnChange = inpExtraLineSpacingChange
      end
      object cbxREColor: TComboBox
        Left = 195
        Top = 57
        Width = 128
        Height = 21
        Style = csDropDownList
        ItemHeight = 13
        TabOrder = 9
        OnChange = cbxREColorChange
        Items.Strings = (
          'clBlack'
          'clMaroon'
          'clGreen'
          'clOlive'
          'clNavy'
          'clPurple'
          'clTeal'
          'clDkGray'
          'clLtGray'
          'clRed'
          'clLime'
          'clYellow'
          'clBlue'
          'clFuchsia'
          'clAqua'
          'clWhite'
          'clScrollBar'
          'clBackground'
          'clActiveCaption'
          'clInactiveCaption'
          'clMenu'
          'clWindow'
          'clWindowFrame'
          'clMenuText'
          'clWindowText'
          'clCaptionText'
          'clActiveBorder'
          'clInactiveBorder'
          'clAppWorkSpace'
          'clHighlight'
          'clHighlightText'
          'clBtnFace'
          'clBtnShadow'
          'clGrayText'
          'clBtnText'
          'clInactiveCaptionText'
          'clBtnHighlight'
          'cl3DDkShadow'
          'cl3DLight'
          'clInfoText'
          'clInfoBk'
          'clNone')
      end
      object cbHalfPageScroll: TCheckBox
        Left = 8
        Top = 59
        Width = 97
        Height = 17
        Caption = '&HalfPage Scroll'
        TabOrder = 10
        OnClick = cbHalfPageScrollClick
      end
    end
    object tabEdit: TTabSheet
      Caption = 'Edit'
      ImageIndex = 12
      object Label29: TLabel
        Left = 8
        Top = 61
        Width = 53
        Height = 13
        Caption = '&Tab Width:'
        FocusControl = inpTabWidth
      end
      object cbAutoIndent: TCheckBox
        Left = 8
        Top = 11
        Width = 97
        Height = 17
        Caption = '&AutoIndent'
        TabOrder = 0
        OnClick = cbAutoIndentClick
      end
      object cbWantTabs: TCheckBox
        Left = 8
        Top = 35
        Width = 97
        Height = 17
        Caption = '&Want Tabs'
        TabOrder = 1
        OnClick = cbWantTabsClick
      end
      object inpTabWidth: TSpinEdit
        Left = 72
        Top = 57
        Width = 57
        Height = 22
        MaxValue = 16
        MinValue = 1
        TabOrder = 2
        Value = 2
        OnChange = inpTabWidthChange
      end
      object cbDragDropEdit: TCheckBox
        Left = 148
        Top = 11
        Width = 129
        Height = 17
        Caption = 'Drag and drop editing'
        TabOrder = 3
        OnClick = cbDragDropEditClick
      end
    end
    object tabSearch: TTabSheet
      Caption = 'Search'
      ImageIndex = 13
      object lblSearchResult: TLabel
        Left = 268
        Top = 12
        Width = 481
        Height = 13
        AutoSize = False
        Caption = 'lblSearchResult'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clRed
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        Visible = False
      end
      object btnSearch: TButton
        Left = 8
        Top = 6
        Width = 75
        Height = 25
        Caption = '&Search...'
        TabOrder = 0
        OnClick = btnSearchClick
      end
      object btnSearchNext: TButton
        Left = 92
        Top = 6
        Width = 75
        Height = 25
        Caption = '&Next'
        Enabled = False
        TabOrder = 1
        OnClick = btnSearchNextClick
      end
      object btnSearchPrev: TButton
        Left = 176
        Top = 6
        Width = 75
        Height = 25
        Caption = '&Previous'
        Enabled = False
        TabOrder = 2
        OnClick = btnSearchNextClick
      end
      object btnReplace: TButton
        Left = 8
        Top = 42
        Width = 75
        Height = 25
        Caption = '&Replace...'
        TabOrder = 3
        OnClick = btnReplaceClick
      end
    end
    object tabCaret: TTabSheet
      Caption = 'Caret'
      object Label7: TLabel
        Left = 8
        Top = 12
        Width = 57
        Height = 13
        Caption = '&Insert Caret:'
        FocusControl = cbxInsertCaret
      end
      object Label8: TLabel
        Left = 8
        Top = 36
        Width = 76
        Height = 13
        Caption = '&Overwrite Caret:'
        FocusControl = cbxOverwriteCaret
      end
      object cbxInsertCaret: TComboBox
        Left = 88
        Top = 9
        Width = 97
        Height = 21
        Style = csDropDownList
        ItemHeight = 13
        TabOrder = 0
        OnChange = cbxInsertCaretChange
        Items.Strings = (
          'Vertical Line'
          'Horizontal Line'
          'Half Block'
          'Block')
      end
      object cbxOverwriteCaret: TComboBox
        Left = 88
        Top = 33
        Width = 97
        Height = 21
        Style = csDropDownList
        ItemHeight = 13
        TabOrder = 1
        OnChange = cbxOverwriteCaretChange
        Items.Strings = (
          'Vertical Line'
          'Horizontal Line'
          'Half Block'
          'Block')
      end
      object cbInsertMode: TCheckBox
        Left = 8
        Top = 59
        Width = 80
        Height = 17
        Caption = 'Insert &Mode'
        TabOrder = 2
        OnClick = cbInsertModeClick
      end
      object cbHighlightedCaretLine: TCheckBox
        Left = 208
        Top = 11
        Width = 157
        Height = 17
        Caption = 'Highlight line with caret in'
        TabOrder = 3
        OnClick = cbHighlightedCaretLineClick
      end
    end
    object tabGutter: TTabSheet
      Caption = 'Gutter'
      object Label5: TLabel
        Left = 8
        Top = 12
        Width = 59
        Height = 13
        Caption = 'Gutter &Color:'
        FocusControl = cbxGutterColor
      end
      object Label6: TLabel
        Left = 8
        Top = 36
        Width = 63
        Height = 13
        Caption = 'Gutter &Width:'
        FocusControl = inpGutterWidth
      end
      object Label30: TLabel
        Left = 8
        Top = 60
        Width = 55
        Height = 13
        Caption = '&Digit Count:'
        FocusControl = inpDigitCount
      end
      object Label31: TLabel
        Left = 240
        Top = 12
        Width = 52
        Height = 13
        Caption = 'L&eft Offset:'
        FocusControl = inpLeftOffset
      end
      object Label32: TLabel
        Left = 240
        Top = 36
        Width = 59
        Height = 13
        Caption = '&Right Offset:'
        FocusControl = inpRightOffset
      end
      object cbxGutterColor: TComboBox
        Left = 80
        Top = 9
        Width = 137
        Height = 21
        Style = csDropDownList
        ItemHeight = 13
        TabOrder = 0
        OnChange = cbxGutterColorChange
        Items.Strings = (
          'clBlack'
          'clMaroon'
          'clGreen'
          'clOlive'
          'clNavy'
          'clPurple'
          'clTeal'
          'clDkGray'
          'clLtGray'
          'clRed'
          'clLime'
          'clYellow'
          'clBlue'
          'clFuchsia'
          'clAqua'
          'clWhite'
          'clScrollBar'
          'clBackground'
          'clActiveCaption'
          'clInactiveCaption'
          'clMenu'
          'clWindow'
          'clWindowFrame'
          'clMenuText'
          'clWindowText'
          'clCaptionText'
          'clActiveBorder'
          'clInactiveBorder'
          'clAppWorkSpace'
          'clHighlight'
          'clHighlightText'
          'clBtnFace'
          'clBtnShadow'
          'clGrayText'
          'clBtnText'
          'clInactiveCaptionText'
          'clBtnHighlight'
          'cl3DDkShadow'
          'cl3DLight'
          'clInfoText'
          'clInfoBk'
          'clNone')
      end
      object cbLineNumbers: TCheckBox
        Left = 392
        Top = 11
        Width = 97
        Height = 17
        Caption = 'Line &Numbers'
        TabOrder = 3
        OnClick = cbLineNumbersClick
      end
      object cbLeadingZeros: TCheckBox
        Left = 392
        Top = 35
        Width = 97
        Height = 17
        Caption = '&Leading Zeros'
        TabOrder = 4
        OnClick = cbLeadingZerosClick
      end
      object cbZeroStart: TCheckBox
        Left = 392
        Top = 59
        Width = 97
        Height = 17
        Caption = '&Zero Start'
        TabOrder = 5
        OnClick = cbZeroStartClick
      end
      object inpGutterWidth: TSpinEdit
        Left = 80
        Top = 33
        Width = 57
        Height = 22
        MaxValue = 100
        MinValue = 0
        TabOrder = 1
        Value = 2
        OnChange = inpGutterWidthChange
      end
      object inpDigitCount: TSpinEdit
        Left = 80
        Top = 57
        Width = 57
        Height = 22
        MaxLength = 2
        MaxValue = 99
        MinValue = 1
        TabOrder = 2
        Value = 4
        OnChange = inpDigitCountChange
      end
      object inpLeftOffset: TSpinEdit
        Left = 312
        Top = 9
        Width = 57
        Height = 22
        MaxValue = 100
        MinValue = 0
        TabOrder = 6
        Value = 16
        OnChange = inpLeftOffsetChange
      end
      object inpRightOffset: TSpinEdit
        Left = 312
        Top = 31
        Width = 57
        Height = 22
        MaxLength = 2
        MaxValue = 99
        MinValue = 1
        TabOrder = 7
        Value = 2
        OnChange = inpRightOffsetChange
      end
      object cbAutoSize: TCheckBox
        Left = 504
        Top = 11
        Width = 97
        Height = 17
        Caption = 'Auto &Size'
        TabOrder = 8
        OnClick = cbAutoSizeClick
      end
      object cbGutterVisible: TCheckBox
        Left = 504
        Top = 35
        Width = 97
        Height = 17
        Caption = '&Visible'
        TabOrder = 9
        OnClick = cbGutterVisibleClick
      end
      object cbUseFontStyle: TCheckBox
        Left = 504
        Top = 59
        Width = 97
        Height = 17
        Caption = '&Use font style'
        TabOrder = 10
        OnClick = cbUseFontStyleClick
      end
    end
    object tabBookmarks: TTabSheet
      Caption = 'Marks'
      object Label4: TLabel
        Left = 144
        Top = 12
        Width = 56
        Height = 13
        Caption = '&Left Margin:'
      end
      object SpeedButton1: TSpeedButton
        Tag = 10
        Left = 312
        Top = 56
        Width = 23
        Height = 22
        AllowAllUp = True
        GroupIndex = 1
        Glyph.Data = {
          F6000000424DF600000000000000760000002800000010000000100000000100
          0400000000008000000000000000000000001000000010000000000000000000
          8000008000000080800080000000800080008080000080808000C0C0C0000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00DDDDDDDDDDDD
          DDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDD
          DDDDDDDD999DDDDDDDDDDD9999999DDDDDDDD999999999DDDDDDD999999999DD
          DDDD99000000099DDDDD99000000099DDDDD99000000099DDDDDD999999999DD
          DDDDD999999999DDDDDDDD9999999DDDDDDDDDDD999DDDDDDDDD}
        OnClick = SpeedButton1Click
      end
      object SpeedButton2: TSpeedButton
        Tag = 11
        Left = 336
        Top = 56
        Width = 23
        Height = 22
        AllowAllUp = True
        GroupIndex = 1
        Glyph.Data = {
          F6000000424DF600000000000000760000002800000010000000100000000100
          0400000000008000000000000000000000001000000010000000000000000000
          8000008000000080800080000000800080008080000080808000C0C0C0000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00DDDDDDDDDDDD
          DDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDD20DD200DDD
          02DDDDD2022220D02DDDDDDD00A22200DDDDDDDDD2A6220DDDDDDD22D2AA220D
          22DDDDD002AA22000DDDDDDDD2AA22DDDDDDDDDD002AA000DDDDDDD028220082
          0DDDDDD2D912019D2DDDDDDDDD1A21DDDDDDDDDDD0D22D0DDDDD}
        OnClick = SpeedButton1Click
      end
      object SpeedButton3: TSpeedButton
        Tag = 12
        Left = 360
        Top = 56
        Width = 23
        Height = 22
        AllowAllUp = True
        GroupIndex = 1
        Glyph.Data = {
          F6000000424DF600000000000000760000002800000010000000100000000100
          0400000000008000000000000000000000001000000010000000000000000000
          8000008000000080800080000000800080008080000080808000C0C0C0000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00DDDDDDDDDDDD
          DDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDD3333333333DDDDD38BBBBBBBB
          83DDDD3BBBB00BBBB3DDDD3BBBBBBBBBB3DDDD38BBB00BBB83DDDDD3BBB00BBB
          3DDDDDD78BB00BB87DDDDDDD3BB00BB3DDDDDDDD78B00B87DDDDDDDDD3BBBB3D
          DDDDDDDDD37BB73DDDDDDDDDDD3333DDDDDDDDDDDDDDDDDDDDDD}
        OnClick = SpeedButton1Click
      end
      object SpeedButton4: TSpeedButton
        Tag = 13
        Left = 384
        Top = 56
        Width = 23
        Height = 22
        AllowAllUp = True
        GroupIndex = 1
        Glyph.Data = {
          F6000000424DF600000000000000760000002800000010000000100000000100
          0400000000008000000000000000000000001000000010000000000000000000
          8000008000000080800080000000800080008080000080808000C0C0C0000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00DDDDDDDDDDDD
          DDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDD44DDD
          DDDDDDDDDDEC4DDDDDDDDDDDDDDDDDDDDDDDDDDDDDEC4DDDDDDDDDDDDDEC4DDD
          DDDDDDDDDDEC4DDDDDDDDDDDDDDEC4DDDDDDDDDDD44DEC4DDDDDDDDDEC4DEC4D
          DDDDDDDDEC44CC4DDDDDDDDDDECCC4DDDDDDDDDDDDEEEDDDDDDD}
        OnClick = SpeedButton1Click
      end
      object SpeedButton5: TSpeedButton
        Tag = 14
        Left = 408
        Top = 56
        Width = 23
        Height = 22
        AllowAllUp = True
        GroupIndex = 1
        Glyph.Data = {
          F6000000424DF600000000000000760000002800000010000000100000000100
          0400000000008000000000000000000000001000000010000000000000000000
          8000008000000080800080000000800080008080000080808000C0C0C0000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00DDDDDDDDDDDD
          DDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDD
          DDDDDDDDDDDDDCCEDDDDDDCDDDDDDDCCEDDDDDDCDDDDDDCCCEDDDDDDCCCCCCCC
          CCEDDDDCDDDDDDCCCEDDDDCDDDDDDDCCEDDDDDDDDDDDDCCEDDDDDDDDDDDDDDDD
          DDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDD}
        OnClick = SpeedButton1Click
      end
      object Label25: TLabel
        Left = 144
        Top = 36
        Width = 41
        Height = 13
        Caption = '&X Offset:'
      end
      object cbEnableKeys: TCheckBox
        Left = 8
        Top = 11
        Width = 97
        Height = 17
        Caption = 'Enable &Keys'
        TabOrder = 0
        OnClick = cbEnableKeysClick
      end
      object cbGlyphsVisible: TCheckBox
        Left = 8
        Top = 35
        Width = 97
        Height = 17
        Caption = '&Glyphs Visible'
        TabOrder = 1
        OnClick = cbGlyphsVisibleClick
      end
      object inpLeftMargin: TSpinEdit
        Left = 208
        Top = 9
        Width = 57
        Height = 22
        MaxValue = 100
        MinValue = 0
        TabOrder = 3
        Value = 2
        OnChange = inpLeftMarginChange
      end
      object cbInternalImages: TCheckBox
        Left = 8
        Top = 59
        Width = 97
        Height = 17
        Caption = '&Internal Images'
        TabOrder = 2
        OnClick = cbInternalImagesClick
      end
      object inpXOffset: TSpinEdit
        Left = 208
        Top = 33
        Width = 57
        Height = 22
        MaxValue = 100
        MinValue = 0
        TabOrder = 4
        Value = 12
        OnChange = inpXOffsetChange
      end
      object Label2: TMemo
        Left = 312
        Top = 8
        Width = 225
        Height = 45
        TabStop = False
        BorderStyle = bsNone
        Lines.Strings = (
          'Ctrl+Shift+<number> sets/moves/clears, '
          'Ctrl+<number> jumps.'
          'Click into gutter to set/clear gutter marks.')
        ParentColor = True
        ReadOnly = True
        TabOrder = 5
      end
    end
    object tabUndo: TTabSheet
      Caption = 'Undo'
      object Label11: TLabel
        Left = 8
        Top = 40
        Width = 52
        Height = 13
        Caption = 'Ma&x Undo:'
        FocusControl = inpMaxUndo
      end
      object Label19: TLabel
        Left = 144
        Top = 12
        Width = 374
        Height = 13
        Caption = 
          'Shortcut for Undo is Alt+Backspace. Shortcut for Redo is Alt+Shi' +
          'ft+Backspace.'
        WordWrap = True
      end
      object btnUndo: TButton
        Left = 8
        Top = 6
        Width = 57
        Height = 25
        Caption = '&Undo'
        Enabled = False
        TabOrder = 0
        OnClick = btnUndoClick
      end
      object inpMaxUndo: TSpinEdit
        Left = 72
        Top = 37
        Width = 57
        Height = 22
        MaxValue = 9999
        MinValue = 0
        TabOrder = 1
        Value = 10
        OnChange = inpMaxUndoChange
      end
      object btnRedo: TButton
        Left = 72
        Top = 6
        Width = 57
        Height = 25
        Caption = '&Redo'
        Enabled = False
        TabOrder = 2
        OnClick = btnRedoClick
      end
    end
    object tabHighlighter: TTabSheet
      Caption = 'Highlighter'
      object Label1: TLabel
        Left = 8
        Top = 38
        Width = 63
        Height = 13
        Caption = '&Use Settings:'
        FocusControl = cbxSettingsSelect
      end
      object Label3: TLabel
        Left = 8
        Top = 1
        Width = 53
        Height = 13
        Caption = '&Highlighter:'
        FocusControl = cbxHighlighterSelect
      end
      object Label23: TLabel
        Left = 328
        Top = 1
        Width = 84
        Height = 13
        Caption = '&Foreground Color:'
        FocusControl = cbxAttrForeground
      end
      object Label24: TLabel
        Left = 328
        Top = 38
        Width = 88
        Height = 13
        Caption = 'Bac&kground Color:'
        FocusControl = cbxAttrBackground
      end
      object Label22: TLabel
        Left = 224
        Top = 1
        Width = 42
        Height = 13
        Caption = 'A&ttribute:'
        FocusControl = cbxAttrSelect
      end
      object cbxHighlighterSelect: TComboBox
        Left = 8
        Top = 15
        Width = 105
        Height = 21
        Style = csDropDownList
        ItemHeight = 13
        TabOrder = 0
        OnChange = cbxHighlighterSelectChange
      end
      object cbxSettingsSelect: TComboBox
        Left = 8
        Top = 52
        Width = 105
        Height = 21
        Style = csDropDownList
        ItemHeight = 13
        TabOrder = 1
        OnChange = cbxSettingsSelectChange
      end
      object cbxAttrSelect: TComboBox
        Left = 224
        Top = 15
        Width = 97
        Height = 21
        Style = csDropDownList
        ItemHeight = 13
        TabOrder = 5
        OnChange = cbxAttrSelectChange
        Items.Strings = (
          'Assembler'
          'Comment'
          'Identifier'
          'Number'
          'Operator'
          'Pragma'
          'Preprocessor'
          'Reserved word'
          'Symbol'
          'Space'
          'String'
          'Variable')
      end
      object cbxAttrBackground: TComboBox
        Left = 328
        Top = 52
        Width = 121
        Height = 21
        Style = csDropDownList
        ItemHeight = 13
        TabOrder = 6
        OnChange = cbxAttrBackgroundChange
      end
      object cbxAttrForeground: TComboBox
        Left = 328
        Top = 15
        Width = 121
        Height = 21
        Style = csDropDownList
        ItemHeight = 13
        TabOrder = 7
        OnChange = cbxAttrBackgroundChange
      end
      object btnKeywords: TButton
        Left = 120
        Top = 54
        Width = 89
        Height = 19
        Caption = '&Reserved Words'
        TabOrder = 4
        OnClick = btnKeywordsClick
      end
      object grbAttrComments: TGroupBox
        Left = 457
        Top = 32
        Width = 161
        Height = 49
        Caption = ' Comments'
        TabOrder = 9
        object cbCommentsBas: TCheckBox
          Left = 104
          Top = 13
          Width = 41
          Height = 17
          Caption = 'B&as'
          TabOrder = 4
          OnClick = cbCommentsCClick
        end
        object cbCommentsAsm: TCheckBox
          Left = 56
          Top = 27
          Width = 41
          Height = 17
          Caption = 'As&m'
          TabOrder = 3
          OnClick = cbCommentsCClick
        end
        object cbCommentsPas: TCheckBox
          Left = 8
          Top = 27
          Width = 41
          Height = 17
          Caption = '&Pas'
          TabOrder = 1
          OnClick = cbCommentsCClick
        end
        object cbCommentsAnsi: TCheckBox
          Left = 8
          Top = 13
          Width = 41
          Height = 17
          Caption = 'A&nsi'
          TabOrder = 0
          OnClick = cbCommentsCClick
        end
        object cbCommentsC: TCheckBox
          Left = 56
          Top = 13
          Width = 41
          Height = 17
          Caption = '&C'
          TabOrder = 2
          OnClick = cbCommentsCClick
        end
      end
      object grbAttrStyle: TGroupBox
        Left = 457
        Top = 0
        Width = 161
        Height = 33
        Caption = ' Style '
        TabOrder = 8
        object cbStyleBold: TCheckBox
          Left = 8
          Top = 13
          Width = 33
          Height = 17
          Caption = '&B'
          TabOrder = 0
          OnClick = cbxAttrBackgroundChange
        end
        object cbStyleStrikeOut: TCheckBox
          Left = 110
          Top = 13
          Width = 33
          Height = 17
          Caption = '&S'
          TabOrder = 3
          OnClick = cbxAttrBackgroundChange
        end
        object cbStyleUnderline: TCheckBox
          Left = 76
          Top = 13
          Width = 31
          Height = 17
          Caption = '&U'
          TabOrder = 2
          OnClick = cbxAttrBackgroundChange
        end
        object cbStyleItalic: TCheckBox
          Left = 42
          Top = 13
          Width = 28
          Height = 17
          Caption = '&I'
          TabOrder = 1
          OnClick = cbxAttrBackgroundChange
        end
      end
      object btnSaveToReg: TButton
        Left = 120
        Top = 16
        Width = 89
        Height = 19
        Caption = 'Sa&ve to Reg'
        TabOrder = 2
        OnClick = btnSaveToRegClick
      end
      object btnLoadFromReg: TButton
        Left = 120
        Top = 35
        Width = 89
        Height = 19
        Caption = '&Load from Reg'
        TabOrder = 3
        OnClick = btnLoadFromRegClick
      end
    end
    object tabExporter: TTabSheet
      Caption = 'Export'
      ImageIndex = 11
      object Label27: TLabel
        Left = 8
        Top = 31
        Width = 42
        Height = 13
        Caption = '&Exporter:'
        FocusControl = cbxExporterSelect
      end
      object cbxExporterSelect: TComboBox
        Left = 8
        Top = 50
        Width = 136
        Height = 21
        Style = csDropDownList
        ItemHeight = 13
        TabOrder = 1
        OnChange = cbxExporterSelectChange
      end
      object cbExportSelected: TCheckBox
        Left = 8
        Top = 11
        Width = 121
        Height = 17
        Caption = 'E&xport selected only'
        TabOrder = 0
      end
      object btnExportToFile: TButton
        Left = 160
        Top = 14
        Width = 110
        Height = 24
        Caption = 'Export to &file...'
        TabOrder = 2
        OnClick = btnExportToFileClick
      end
      object btnExportToClipboard: TButton
        Left = 160
        Top = 48
        Width = 110
        Height = 24
        Caption = 'Export to clipboard'
        TabOrder = 3
        OnClick = btnExportClpClick
      end
    end
    object tabInfo: TTabSheet
      Caption = 'Info'
      object Label9: TLabel
        Left = 8
        Top = 12
        Width = 46
        Height = 13
        Caption = 'Left &Char:'
        FocusControl = inpLeftChar
      end
      object Label10: TLabel
        Left = 8
        Top = 60
        Width = 47
        Height = 13
        Caption = 'Line &Text:'
        FocusControl = inpLineText
      end
      object Label17: TLabel
        Left = 192
        Top = 12
        Width = 38
        Height = 13
        Caption = 'Caret &X:'
        FocusControl = inpCaretX
      end
      object Label18: TLabel
        Left = 192
        Top = 36
        Width = 38
        Height = 13
        Caption = 'Caret &Y:'
        FocusControl = inpCaretY
      end
      object Label20: TLabel
        Left = 8
        Top = 36
        Width = 45
        Height = 13
        Caption = 'Top &Line:'
        FocusControl = inpTopLine
      end
      object Label21: TLabel
        Left = 376
        Top = 12
        Width = 54
        Height = 13
        Caption = 'Line Count:'
      end
      object inpLineText: TEdit
        Left = 56
        Top = 57
        Width = 457
        Height = 21
        TabOrder = 2
        OnKeyPress = inpLineTextKeyPress
      end
      object outLineCount: TEdit
        Left = 440
        Top = 9
        Width = 73
        Height = 21
        ParentColor = True
        ReadOnly = True
        TabOrder = 5
      end
      object inpLeftChar: TSpinEdit
        Left = 56
        Top = 9
        Width = 65
        Height = 22
        MaxValue = 1024
        MinValue = 0
        TabOrder = 0
        Value = 0
        OnChange = inpLeftCharChange
      end
      object inpTopLine: TSpinEdit
        Left = 56
        Top = 33
        Width = 65
        Height = 22
        MaxValue = 0
        MinValue = 0
        TabOrder = 1
        Value = 0
        OnChange = inpTopLineChange
      end
      object inpCaretX: TSpinEdit
        Left = 232
        Top = 9
        Width = 65
        Height = 22
        MaxValue = 0
        MinValue = 0
        TabOrder = 3
        Value = 0
        OnChange = inpCaretXChange
      end
      object inpCaretY: TSpinEdit
        Left = 232
        Top = 33
        Width = 65
        Height = 22
        MaxValue = 0
        MinValue = 0
        TabOrder = 4
        Value = 0
        OnChange = inpCaretYChange
      end
    end
    object TabSheet1: TTabSheet
      Caption = 'Keybd.'
      ImageIndex = 10
      object KeyCmdList: TListView
        Left = 8
        Top = 2
        Width = 254
        Height = 80
        Columns = <
          item
            Caption = 'Command'
            Width = 100
          end
          item
            Caption = 'Keystroke'
            Width = 134
          end>
        ColumnClick = False
        HideSelection = False
        ReadOnly = True
        RowSelect = True
        TabOrder = 0
        ViewStyle = vsReport
      end
      object btnEdit: TButton
        Left = 268
        Top = 6
        Width = 75
        Height = 25
        Caption = '&Edit'
        TabOrder = 1
        OnClick = btnEditClick
      end
      object Memo2: TMemo
        Left = 352
        Top = 4
        Width = 269
        Height = 77
        BorderStyle = bsNone
        Lines.Strings = (
          'Press Ctrl+Space for Completion Proposal demo.'
          ''
          'Type "bg" (without quotes) and press Shift+Space for '
          'Auto Complete demo.'
          'Type "findfirst" (without quotes) and press Shift+Space '
          'for another Auto Complete demo.')
        ParentColor = True
        TabOrder = 2
      end
    end
    object tabEvents: TTabSheet
      Caption = 'Events'
      object cbEnableEventLog: TCheckBox
        Left = 8
        Top = 11
        Width = 128
        Height = 17
        Caption = 'Enable &Event Logging'
        TabOrder = 0
        OnClick = cbEnableEventLogClick
      end
      object lbEventLog: TListBox
        Left = 144
        Top = 8
        Width = 225
        Height = 72
        ItemHeight = 13
        TabOrder = 2
      end
      object cbMouse: TCheckBox
        Left = 392
        Top = 8
        Width = 97
        Height = 17
        Caption = '&Mouse events'
        TabOrder = 3
      end
      object cbDrag: TCheckBox
        Left = 392
        Top = 40
        Width = 145
        Height = 17
        Caption = '&Drag and drop events'
        Checked = True
        State = cbChecked
        TabOrder = 5
      end
      object cbKeyboard: TCheckBox
        Left = 392
        Top = 24
        Width = 193
        Height = 17
        Caption = '&Keyboard and Command events'
        Checked = True
        State = cbChecked
        TabOrder = 4
      end
      object cbOther: TCheckBox
        Left = 392
        Top = 56
        Width = 97
        Height = 17
        Caption = '&Other events'
        Checked = True
        State = cbChecked
        TabOrder = 6
      end
      object btnClear: TButton
        Left = 8
        Top = 55
        Width = 75
        Height = 25
        Caption = '&Clear'
        TabOrder = 1
        OnClick = btnClearClick
      end
    end
    object tabAbout: TTabSheet
      Caption = 'About'
      object Label33: TLabel
        Left = 8
        Top = 7
        Width = 200
        Height = 24
        Caption = 'mwCustomEdit Demo'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clMaroon
        Font.Height = -19
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Memo1: TMemo
        Left = 8
        Top = 44
        Width = 593
        Height = 29
        BorderStyle = bsNone
        Lines.Strings = (
          'Written by Primoz Gabrijelcic, primoz.gabrijelcic@altavista.net.'
          
            'Contributors: Carlos Wijders, Brad Stowers, Heedong Lim, Michael' +
            ' Hieke.')
        ParentColor = True
        TabOrder = 0
      end
    end
  end
  object StatusBar: TStatusBar
    Left = 0
    Top = 394
    Width = 632
    Height = 19
    Panels = <
      item
        Width = 64
      end
      item
        Alignment = taCenter
        Width = 60
      end
      item
        Alignment = taCenter
        Width = 64
      end
      item
        Bevel = pbNone
        Width = 50
      end>
    SimplePanel = False
  end
  object mwEdit: TmwCustomEdit
    Left = 0
    Top = 113
    Width = 632
    Height = 281
    Cursor = crIBeam
    Align = alClient
    ParentColor = False
    ParentFont = False
    TabOrder = 2
    BookMarkOptions.BookmarkImages = ImageList1
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Courier New'
    Font.Style = []
    Keystrokes = <
      item
        ShortCut = 38
        ShortCut2 = 0
        Command = ecUp
      end
      item
        ShortCut = 8230
        ShortCut2 = 0
        Command = ecSelUp
      end
      item
        ShortCut = 16422
        ShortCut2 = 0
        Command = ecScrollUp
      end
      item
        ShortCut = 40
        ShortCut2 = 0
        Command = ecDown
      end
      item
        ShortCut = 8232
        ShortCut2 = 0
        Command = ecSelDown
      end
      item
        ShortCut = 16424
        ShortCut2 = 0
        Command = ecScrollDown
      end
      item
        ShortCut = 37
        ShortCut2 = 0
        Command = ecLeft
      end
      item
        ShortCut = 8229
        ShortCut2 = 0
        Command = ecSelLeft
      end
      item
        ShortCut = 16421
        ShortCut2 = 0
        Command = ecWordLeft
      end
      item
        ShortCut = 24613
        ShortCut2 = 0
        Command = ecSelWordLeft
      end
      item
        ShortCut = 39
        ShortCut2 = 0
        Command = ecRight
      end
      item
        ShortCut = 8231
        ShortCut2 = 0
        Command = ecSelRight
      end
      item
        ShortCut = 16423
        ShortCut2 = 0
        Command = ecWordRight
      end
      item
        ShortCut = 24615
        ShortCut2 = 0
        Command = ecSelWordRight
      end
      item
        ShortCut = 34
        ShortCut2 = 0
        Command = ecPageDown
      end
      item
        ShortCut = 8226
        ShortCut2 = 0
        Command = ecSelPageDown
      end
      item
        ShortCut = 16418
        ShortCut2 = 0
        Command = ecPageBottom
      end
      item
        ShortCut = 24610
        ShortCut2 = 0
        Command = ecSelPageBottom
      end
      item
        ShortCut = 33
        ShortCut2 = 0
        Command = ecPageUp
      end
      item
        ShortCut = 8225
        ShortCut2 = 0
        Command = ecSelPageUp
      end
      item
        ShortCut = 16417
        ShortCut2 = 0
        Command = ecPageTop
      end
      item
        ShortCut = 24609
        ShortCut2 = 0
        Command = ecSelPageTop
      end
      item
        ShortCut = 36
        ShortCut2 = 0
        Command = ecLineStart
      end
      item
        ShortCut = 8228
        ShortCut2 = 0
        Command = ecSelLineStart
      end
      item
        ShortCut = 16420
        ShortCut2 = 0
        Command = ecEditorTop
      end
      item
        ShortCut = 24612
        ShortCut2 = 0
        Command = ecSelEditorTop
      end
      item
        ShortCut = 35
        ShortCut2 = 0
        Command = ecLineEnd
      end
      item
        ShortCut = 8227
        ShortCut2 = 0
        Command = ecSelLineEnd
      end
      item
        ShortCut = 16419
        ShortCut2 = 0
        Command = ecEditorBottom
      end
      item
        ShortCut = 24611
        ShortCut2 = 0
        Command = ecSelEditorBottom
      end
      item
        ShortCut = 45
        ShortCut2 = 0
        Command = ecToggleMode
      end
      item
        ShortCut = 16429
        ShortCut2 = 0
        Command = ecCopy
      end
      item
        ShortCut = 8237
        ShortCut2 = 0
        Command = ecPaste
      end
      item
        ShortCut = 46
        ShortCut2 = 0
        Command = ecDeleteChar
      end
      item
        ShortCut = 8238
        ShortCut2 = 0
        Command = ecCut
      end
      item
        ShortCut = 8
        ShortCut2 = 0
        Command = ecDeleteLastChar
      end
      item
        ShortCut = 16392
        ShortCut2 = 0
        Command = ecDeleteLastWord
      end
      item
        ShortCut = 32776
        ShortCut2 = 0
        Command = ecUndo
      end
      item
        ShortCut = 40968
        ShortCut2 = 0
        Command = ecRedo
      end
      item
        ShortCut = 13
        ShortCut2 = 0
        Command = ecLineBreak
      end
      item
        ShortCut = 16449
        ShortCut2 = 0
        Command = ecSelectAll
      end
      item
        ShortCut = 16451
        ShortCut2 = 0
        Command = ecCopy
      end
      item
        ShortCut = 24649
        ShortCut2 = 0
        Command = ecBlockIndent
      end
      item
        ShortCut = 16461
        ShortCut2 = 0
        Command = ecLineBreak
      end
      item
        ShortCut = 16462
        ShortCut2 = 0
        Command = ecInsertLine
      end
      item
        ShortCut = 16468
        ShortCut2 = 0
        Command = ecDeleteWord
      end
      item
        ShortCut = 24661
        ShortCut2 = 0
        Command = ecBlockUnindent
      end
      item
        ShortCut = 16470
        ShortCut2 = 0
        Command = ecPaste
      end
      item
        ShortCut = 16472
        ShortCut2 = 0
        Command = ecCut
      end
      item
        ShortCut = 16473
        ShortCut2 = 0
        Command = ecDeleteLine
      end
      item
        ShortCut = 24665
        ShortCut2 = 0
        Command = ecDeleteEOL
      end
      item
        ShortCut = 16474
        ShortCut2 = 0
        Command = ecUndo
      end
      item
        ShortCut = 24666
        ShortCut2 = 0
        Command = ecRedo
      end
      item
        ShortCut = 16432
        ShortCut2 = 0
        Command = ecGotoMarker0
      end
      item
        ShortCut = 16433
        ShortCut2 = 0
        Command = ecGotoMarker1
      end
      item
        ShortCut = 16434
        ShortCut2 = 0
        Command = ecGotoMarker2
      end
      item
        ShortCut = 16435
        ShortCut2 = 0
        Command = ecGotoMarker3
      end
      item
        ShortCut = 16436
        ShortCut2 = 0
        Command = ecGotoMarker4
      end
      item
        ShortCut = 16437
        ShortCut2 = 0
        Command = ecGotoMarker5
      end
      item
        ShortCut = 16438
        ShortCut2 = 0
        Command = ecGotoMarker6
      end
      item
        ShortCut = 16439
        ShortCut2 = 0
        Command = ecGotoMarker7
      end
      item
        ShortCut = 16440
        ShortCut2 = 0
        Command = ecGotoMarker8
      end
      item
        ShortCut = 16441
        ShortCut2 = 0
        Command = ecGotoMarker9
      end
      item
        ShortCut = 24624
        ShortCut2 = 0
        Command = ecSetMarker0
      end
      item
        ShortCut = 24625
        ShortCut2 = 0
        Command = ecSetMarker1
      end
      item
        ShortCut = 24626
        ShortCut2 = 0
        Command = ecSetMarker2
      end
      item
        ShortCut = 24627
        ShortCut2 = 0
        Command = ecSetMarker3
      end
      item
        ShortCut = 24628
        ShortCut2 = 0
        Command = ecSetMarker4
      end
      item
        ShortCut = 24629
        ShortCut2 = 0
        Command = ecSetMarker5
      end
      item
        ShortCut = 24630
        ShortCut2 = 0
        Command = ecSetMarker6
      end
      item
        ShortCut = 24631
        ShortCut2 = 0
        Command = ecSetMarker7
      end
      item
        ShortCut = 24632
        ShortCut2 = 0
        Command = ecSetMarker8
      end
      item
        ShortCut = 24633
        ShortCut2 = 0
        Command = ecSetMarker9
      end
      item
        ShortCut = 24654
        ShortCut2 = 0
        Command = ecNormalSelect
      end
      item
        ShortCut = 24643
        ShortCut2 = 0
        Command = ecColumnSelect
      end
      item
        ShortCut = 24652
        ShortCut2 = 0
        Command = ecLineSelect
      end
      item
        ShortCut = 9
        ShortCut2 = 0
        Command = ecTab
      end
      item
        ShortCut = 8201
        ShortCut2 = 0
        Command = ecShiftTab
      end
      item
        ShortCut = 24642
        ShortCut2 = 0
        Command = ecMatchBracket
      end
      item
        ShortCut = 8200
        ShortCut2 = 0
        Command = ecDeleteLastChar
      end>
    Lines.Strings = (
      '')
    MaxUndo = 10
    Options = [mweoAutoIndent, mweoDragDropEditing, mweoDropFiles, mweoScrollPastEol, mweoShowScrollHint, mweoTabsToSpaces, mweoSmartTabs]
    ReadOnly = False
    RightEdgeColor = clOlive
    WantTabs = False
    OnClick = mwEditClick
    OnDblClick = mwEditDblClick
    OnDragDrop = mwEditDragDrop
    OnDragOver = mwEditDragOver
    OnEndDrag = mwEditEndDrag
    OnEnter = mwEditEnter
    OnExit = mwEditExit
    OnKeyUp = mwEditKeyUp
    OnMouseDown = mwEditMouseDown
    OnMouseMove = mwEditMouseMove
    OnMouseUp = mwEditMouseUp
    OnStartDrag = mwEditStartDrag
    OnChange = mwEditChange
    OnCommandDone = mwEditCommandDone
    OnDropFiles = mwEditDropFiles
    OnGutterClick = mwEditGutterClick
    OnPaint = mwEditPaint
    OnPlaceBookmark = mwEditPlaceMark
    OnPrintStatus = mwEditPrintStatus
    OnProcessCommand = mwEditProcessCommand
    OnProcessUserCommand = mwEditProcessUserCommand
    OnSelectionChange = mwEditSelectionChange
    OnSpecialLineColors = mwEditSpecialLineColors
    OnStatusChange = mwEditStatusChange
  end
  object OpenDialog1: TOpenDialog
    Left = 40
    Top = 132
  end
  object FontDialog1: TFontDialog
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    MinFontSize = 0
    MaxFontSize = 0
    Options = [fdEffects, fdFixedPitchOnly]
    Left = 72
    Top = 132
  end
  object mwPasSyn1: TmwPasSyn
    DefaultFilter = 'Pascal files (*.pas,*.dpr,*.inc)|*.PAS;*.DPR;*.INC'
    CommentAttri.Style = [fsItalic]
    KeyAttri.Style = [fsBold]
    Left = 40
    Top = 180
  end
  object DcjCppSyn1: TDcjCppSyn
    DefaultFilter = 'C++ files (*.cpp,*.h,*.hpp)|*.CPP;*.H;*.HPP'
    CommentAttri.Style = [fsItalic]
    KeyAttri.Style = [fsBold]
    SpaceAttri.Foreground = clWindow
    Left = 72
    Top = 180
  end
  object DcjPerlSyn1: TDcjPerlSyn
    DefaultFilter = 'Perl files (*.pl,*.pm,*.cgi)|*.PL;*.PM;*.CGI'
    CommentAttri.Style = [fsItalic]
    KeyAttri.Style = [fsBold]
    PragmaAttri.Style = [fsBold]
    SpaceAttri.Foreground = clWindow
    VariableAttri.Style = [fsBold]
    Left = 104
    Top = 180
  end
  object mwGeneralSyn1: TmwGeneralSyn
    Comments = []
    CommentAttri.Style = [fsItalic]
    IdentifierChars = 
      '!"#$%&'#39'()*+,-./0123456789:;<=>?@ABCDEFGHIJKLMNOPQRSTUVWXYZ[\]^_`' +
      'abcdefghijklmnopqrstuvwxyz{|}~ÄÅÇÉÑÖÜáàâäãåçéèêëíìîïñóòôöõúùûü†' +
      '°¢£§•¶ß®©™´¨≠ÆØ∞±≤≥¥µ∂∑∏π∫ªºΩæø¿¡¬√ƒ≈∆«»… ÀÃÕŒœ–—“”‘’÷◊ÿŸ⁄€‹›ﬁﬂ‡' +
      '·‚„‰ÂÊÁËÈÍÎÏÌÓÔÒÚÛÙıˆ˜¯˘˙˚¸˝˛ˇ'
    KeyAttri.Style = [fsBold]
    Left = 136
    Top = 180
  end
  object cbHPSyn1: TcbHPSyn
    DefaultFilter = 'HP48 files (*.s,*.sou,*.a,*.hp)|*.S;*.SOU;*.A;*.HP'
    BaseRange = rsRpl
    Left = 168
    Top = 180
  end
  object ImageList1: TImageList
    Left = 104
    Top = 132
    Bitmap = {
      494C01010F001400040010001000FFFFFFFFFF10FFFFFFFFFFFFFFFF424D3600
      0000000000003600000028000000400000005000000001001000000000000028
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
      0000000000000000000000000000000000000000000000000042004200420042
      0042004200420042004200420000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000421863E07FE07FE07F
      E07FE07FE07FE07FE07F18630042000000000000000000000000000000000000
      1000100000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000042E07FE07FE07FE07F
      00000000E07FE07FE07FE07F004200000000000000000000000000000000FF03
      1F00100000000000000000000000000000000000000000000000000000000000
      000000001F001F00FF0300000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000042E07FE07FE07FE07F
      E07FE07FE07FE07FE07FE07F0042000000000000000000000000000000000000
      000000000000000000000000000000000000000000001F000000000000000000
      0000000000001F001F00FF030000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000421863E07FE07FE07F
      00000000E07FE07FE07F1863004200000000000000000000000000000000FF03
      1F00100000000000000000000000000000000000000000001F00000000000000
      0000000000001F001F001F00FF03000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000042E07FE07FE07F
      00000000E07FE07FE07F0042000000000000000000000000000000000000FF03
      1F001000000000000000000000000000000000000000000000001F001F001F00
      1F001F001F001F001F001F001F00FF0300000000000000000000000000000000
      00000000000000000000000000000000000000000000000010421863E07FE07F
      00000000E07FE07F18631042000000000000000000000000000000000000FF03
      1F00100000000000000000000000000000000000000000001F00000000000000
      0000000000001F001F001F00FF03000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000000042E07FE07F
      00000000E07FE07F004200000000000000000000000000000000000000000000
      FF031F001000000000000000000000000000000000001F000000000000000000
      0000000000001F001F00FF030000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000010421863E07F
      00000000E07F1863104200000000000000000000000000000000000010001000
      1863FF031F001000000000000000000000000000000000000000000000000000
      000000001F001F00FF0300000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000042E07F
      E07FE07FE07F0042000000000000000000000000000000000000FF031F001000
      1863FF031F001000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000421042
      E07FE07F10420042000000000000000000000000000000000000FF031F001000
      10001F001F001000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000042
      00420042004200000000000000000000000000000000000000000000FF031F00
      1F001F0010000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000FF03
      FF03FF0300000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000001F001F001F001F001F001F00
      1F001F001F001F000000000000000000000000001F001F001F001F001F001F00
      1F001F001F001F00000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000001F0018631002000210020002
      1002000210021F001F00000000000000000000001F0018631002000210020002
      1002000210021F001F0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000001F00186300021002E07FE07F
      E07F100200021F0010421F0000000000000000001F0018630002100200021002
      0002E07F00021F0010421F000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000001F0018631002E07F10020002
      1002E07F10021F0010421F0000000000000000001F0018631002000210020002
      1002E07F10021F0010421F000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000020000000000000002
      00000000000000000000000000020000000000001F0018630002E07F00021002
      0002E07F00021F0010421F0000000000000000001F0018630002100200021002
      0002E07F00021F0010421F000000000000000000000000000000007C007C007C
      0000000000000000000000000000000000000000000000000002000000020002
      00020002000000000000000200000000000000001F0018631002E07F10020002
      1002E07F10021F0010421F0000000000000000001F00186310020002E07FE07F
      1002E07F10021F0010421F0000000000000000000000007C007C007C007C007C
      007C007C0000000000000000000000000000000000000000000000000000E003
      00020002000200000000000000000000000000001F00186310021002E07FE07F
      E07F100200021F0010421F0000000000000000001F0018630002E07F00021002
      E07FE07F00021F0010421F000000000000000000007C007C007C007C007C007C
      007C007C007C000000000000000000000000000000000000000000000002E003
      10020002000200000000000000000000000000001F0018631002E07F10020002
      1002E07F10021F0010421F0000000000000000001F0018631002E07F10020002
      1002E07F10021F0010421F000000000000000000007C007C007C007C007C007C
      007C007C007C000000000000000000000000000000000002000200000002E003
      E0030002000200000000000200020000000000001F0018630002E07F00021002
      0002E07F00021F0010421F0000000000000000001F0018630002E07F00021002
      0002E07F00021F0010421F00000000000000007C007C00000000000000000000
      00000000007C007C00000000000000000000000000000000000000000002E003
      E0030002000200000000000000000000000000001F00186310020002E07FE07F
      E07F000210021F0010421F0000000000000000001F00186310020002E07FE07F
      E07F000210021F0010421F00000000000000007C007C00000000000000000000
      00000000007C007C00000000000000000000000000000000000000000002E003
      E0030002000200000000000000000000000000001F0018630002100200021002
      0002100200021F0010421F0000000000000000001F0018630002100200021002
      0002100200021F0010421F00000000000000007C007C00000000000000000000
      00000000007C007C000000000000000000000000000000000000000000000002
      E003E003000000000000000000000000000000001F001F001F001F001F001F00
      1F001F001F001F0010421F0000000000000000001F001F001F001F001F001F00
      1F001F001F001F0010421F000000000000000000007C007C007C007C007C007C
      007C007C007C0000000000000000000000000000000000000000000218630002
      000200000000186300020000000000000000000000001F001863186318631863
      186318631863186310421F00000000000000000000001F001863186318631863
      186318631863186310421F000000000000000000007C007C007C007C007C007C
      007C007C007C00000000000000000000000000000000000000020000007C0040
      000200000040007C000000020000000000000000000000001F001F001F001F00
      1F001F001F001F001F0000000000000000000000000000001F001F001F001F00
      1F001F001F001F001F00000000000000000000000000007C007C007C007C007C
      007C007C00000000000000000000000000000000000000000000000000000040
      E003000200400000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000007C007C007C
      0000000000000000000000000000000000000000000000000000000000000000
      0002000200000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000001F001F001F001F001F001F00
      1F001F001F001F000000000000000000000000001F001F001F001F001F001F00
      1F001F001F001F000000000000000000000000001F001F001F001F001F001F00
      1F001F001F001F000000000000000000000000001F001F001F001F001F001F00
      1F001F001F001F000000000000000000000000001F0018631002000210020002
      1002000210021F001F00000000000000000000001F0018631002000210020002
      1002000210021F001F00000000000000000000001F0018631002000210020002
      1002000210021F001F00000000000000000000001F0018631002000210020002
      1002000210021F001F00000000000000000000001F0018630002100200021002
      E07F100200021F0010421F0000000000000000001F00186300021002E07FE07F
      E07F100200021F0010421F0000000000000000001F00186300021002E07FE07F
      E07F100200021F0010421F0000000000000000001F001863000210020002E07F
      0002100200021F0010421F0000000000000000001F0018631002000210020002
      E07F000210021F0010421F0000000000000000001F0018631002E07F10020002
      1002E07F10021F0010421F0000000000000000001F0018631002E07F10020002
      1002E07F10021F0010421F0000000000000000001F001863100200021002E07F
      1002000210021F0010421F0000000000000000001F0018630002100200021002
      E07F100200021F0010421F0000000000000000001F0018630002100200021002
      0002E07F00021F0010421F0000000000000000001F0018630002E07F00021002
      0002E07F00021F0010421F0000000000000000001F001863000210020002E07F
      0002100200021F0010421F0000000000000000001F0018631002E07FE07FE07F
      E07FE07F10021F0010421F0000000000000000001F0018631002000210020002
      1002E07F10021F0010421F0000000000000000001F0018631002E07F10020002
      1002E07F10021F0010421F0000000000000000001F0018631002000210020002
      E07F000210021F0010421F0000000000000000001F0018630002E07F00021002
      E07F100200021F0010421F0000000000000000001F0018630002E07FE07FE07F
      E07F100200021F0010421F0000000000000000001F0018630002E07FE07FE07F
      E07F100200021F0010421F0000000000000000001F0018630002100200021002
      E07F100200021F0010421F0000000000000000001F0018631002E07F10020002
      E07F000210021F0010421F0000000000000000001F0018631002E07F10020002
      1002000210021F0010421F0000000000000000001F0018631002E07F10020002
      1002000210021F0010421F0000000000000000001F0018631002000210020002
      1002E07F10021F0010421F0000000000000000001F0018630002E07F00021002
      E07F100200021F0010421F0000000000000000001F0018630002E07F00021002
      0002100200021F0010421F0000000000000000001F0018630002E07F00021002
      0002E07F00021F0010421F0000000000000000001F0018630002E07F00021002
      0002E07F00021F0010421F0000000000000000001F0018631002E07F10020002
      E07F000210021F0010421F0000000000000000001F0018631002E07FE07FE07F
      E07FE07F10021F0010421F0000000000000000001F00186310020002E07FE07F
      E07F000210021F0010421F0000000000000000001F0018631002E07FE07FE07F
      E07FE07F10021F0010421F0000000000000000001F0018630002100200021002
      0002100200021F0010421F0000000000000000001F0018630002100200021002
      0002100200021F0010421F0000000000000000001F0018630002100200021002
      0002100200021F0010421F0000000000000000001F0018630002100200021002
      0002100200021F0010421F0000000000000000001F001F001F001F001F001F00
      1F001F001F001F0010421F0000000000000000001F001F001F001F001F001F00
      1F001F001F001F0010421F0000000000000000001F001F001F001F001F001F00
      1F001F001F001F0010421F0000000000000000001F001F001F001F001F001F00
      1F001F001F001F0010421F00000000000000000000001F001863186318631863
      186318631863186310421F00000000000000000000001F001863186318631863
      186318631863186310421F00000000000000000000001F001863186318631863
      186318631863186310421F00000000000000000000001F001863186318631863
      186318631863186310421F000000000000000000000000001F001F001F001F00
      1F001F001F001F001F0000000000000000000000000000001F001F001F001F00
      1F001F001F001F001F0000000000000000000000000000001F001F001F001F00
      1F001F001F001F001F0000000000000000000000000000001F001F001F001F00
      1F001F001F001F001F0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000001F001F001F001F001F001F00
      1F001F001F001F000000000000000000000000001F001F001F001F001F001F00
      1F001F001F001F000000000000000000000000001F001F001F001F001F001F00
      1F001F001F001F000000000000000000000000001F001F001F001F001F001F00
      1F001F001F001F000000000000000000000000001F0018631002000210020002
      1002000210021F001F00000000000000000000001F0018631002000210020002
      1002000210021F001F00000000000000000000001F0018631002000210020002
      1002000210021F001F00000000000000000000001F0018631002000210020002
      1002000210021F001F00000000000000000000001F00186300021002E07FE07F
      E07F100200021F0010421F0000000000000000001F0018630002E07FE07FE07F
      E07FE07F00021F0010421F0000000000000000001F0018630002E07FE07FE07F
      E07FE07F00021F0010421F0000000000000000001F00186300021002E07FE07F
      E07F100200021F0010421F0000000000000000001F0018631002E07F10020002
      1002E07F10021F0010421F0000000000000000001F001863100200021002E07F
      1002000210021F0010421F0000000000000000001F0018631002E07F10020002
      1002000210021F0010421F0000000000000000001F0018631002E07F10020002
      1002E07F10021F0010421F0000000000000000001F0018630002E07F00021002
      0002E07F00021F0010421F0000000000000000001F001863000210020002E07F
      0002100200021F0010421F0000000000000000001F00186300021002E07F1002
      0002100200021F0010421F0000000000000000001F0018630002100200021002
      0002E07F00021F0010421F0000000000000000001F0018631002E07F10020002
      1002E07F10021F0010421F0000000000000000001F001863100200021002E07F
      1002000210021F0010421F0000000000000000001F001863100200021002E07F
      1002000210021F0010421F0000000000000000001F0018631002000210020002
      1002E07F10021F0010421F0000000000000000001F0018630002E07F00021002
      0002E07F00021F0010421F0000000000000000001F001863000210020002E07F
      0002100200021F0010421F0000000000000000001F0018630002100200021002
      E07F100200021F0010421F0000000000000000001F001863000210020002E07F
      E07F100200021F0010421F0000000000000000001F0018631002E07F10020002
      1002E07F10021F0010421F0000000000000000001F0018631002E07F1002E07F
      1002000210021F0010421F0000000000000000001F0018631002000210020002
      1002E07F10021F0010421F0000000000000000001F0018631002000210020002
      1002E07F10021F0010421F0000000000000000001F0018630002E07F00021002
      0002E07F00021F0010421F0000000000000000001F00186300021002E07FE07F
      0002100200021F0010421F0000000000000000001F0018630002E07F00021002
      0002E07F00021F0010421F0000000000000000001F0018630002E07F00021002
      0002E07F00021F0010421F0000000000000000001F00186310020002E07FE07F
      E07F000210021F0010421F0000000000000000001F001863100200021002E07F
      1002000210021F0010421F0000000000000000001F00186310020002E07FE07F
      E07F000210021F0010421F0000000000000000001F00186310020002E07FE07F
      E07F000210021F0010421F0000000000000000001F0018630002100200021002
      0002100200021F0010421F0000000000000000001F0018630002100200021002
      0002100200021F0010421F0000000000000000001F0018630002100200021002
      0002100200021F0010421F0000000000000000001F0018630002100200021002
      0002100200021F0010421F0000000000000000001F001F001F001F001F001F00
      1F001F001F001F0010421F0000000000000000001F001F001F001F001F001F00
      1F001F001F001F0010421F0000000000000000001F001F001F001F001F001F00
      1F001F001F001F0010421F0000000000000000001F001F001F001F001F001F00
      1F001F001F001F0010421F00000000000000000000001F001863186318631863
      186318631863186310421F00000000000000000000001F001863186318631863
      186318631863186310421F00000000000000000000001F001863186318631863
      186318631863186310421F00000000000000000000001F001863186318631863
      186318631863186310421F000000000000000000000000001F001F001F001F00
      1F001F001F001F001F0000000000000000000000000000001F001F001F001F00
      1F001F001F001F001F0000000000000000000000000000001F001F001F001F00
      1F001F001F001F001F0000000000000000000000000000001F001F001F001F00
      1F001F001F001F001F0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000424D3E000000000000003E000000
      2800000040000000500000000100010000000000800200000000000000000000
      000000000000000000000000FFFFFF0000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000FFFFFFFFFFFF0000FFFFFFFFFFFF0000
      FFFFFFFFFFFF0000E007FFFFFFFF0000C003FE7FFFFF0000C003FC7FFF8F0000
      C003FFFFDFC70000C003FC7FEFC30000E007FC7FF0010000E007FC7FEFC30000
      F00FFE3FDFC70000F00FF81FFF8F0000F81FF01FFFFF0000F81FF01FFFFF0000
      FC3FF83FFFFF0000FFFFFC7FFFFF0000FFFFFFFFFFFFFFFF801F801FFFFFFFFF
      800F800FFFFFFFFF80078007FFFFFFFF80078007FFFFCC7380078007F1FFE027
      80078007C07FF00F80078007803FF81F80078007803FC81380078007001FE007
      80078007001FF83F80078007001FF00F80078007803FE007C007C007803FE817
      E00FE00FC07FFC3FFFFFFFFFF1FFFA5FFFFFFFFFFFFFFFFF801F801F801F801F
      800F800F800F800F800780078007800780078007800780078007800780078007
      8007800780078007800780078007800780078007800780078007800780078007
      800780078007800780078007800780078007800780078007C007C007C007C007
      E00FE00FE00FE00FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF801F801F801F801F
      800F800F800F800F800780078007800780078007800780078007800780078007
      8007800780078007800780078007800780078007800780078007800780078007
      800780078007800780078007800780078007800780078007C007C007C007C007
      E00FE00FE00FE00FFFFFFFFFFFFFFFFF00000000000000000000000000000000
      000000000000}
  end
  object DcjJavaSyn1: TDcjJavaSyn
    DefaultFilter = 'Java files (*.java)|*.JAVA'
    CommentAttri.Style = [fsItalic]
    DocumentAttri.Style = [fsItalic]
    KeyAttri.Style = [fsBold]
    SpaceAttri.Foreground = clWindow
    Left = 200
    Top = 180
  end
  object cwCACSyn1: TcwCACSyn
    DefaultFilter = 'CA-Clipper files (*.prg, *.ch, *.inc)|*.PRG;*.CH;*.INC'
    CommentAttri.Style = [fsItalic]
    KeyAttri.Style = [fsBold]
    Left = 232
    Top = 180
  end
  object wmSQLSyn1: TwmSQLSyn
    DefaultFilter = 'SQL files (*.sql)|*.SQL'
    CommentAttri.Style = [fsItalic]
    KeyAttri.Style = [fsBold]
    Left = 264
    Top = 180
  end
  object siTCLTKSyn1: TsiTCLTKSyn
    DefaultFilter = 'Tcl/Tk files (*.tcl)|*.TCL'
    CommentAttri.Style = [fsItalic]
    KeyAttri.Style = [fsBold]
    KeyWords.Strings = (
      'AFTER'
      'APPEND'
      'ARRAY'
      'BELL'
      'BGERROR'
      'BINARY'
      'BIND'
      'BINDIDPROC'
      'BINDPROC'
      'BINDTAGS'
      'BITMAP'
      'BREAK'
      'BUTTON'
      'CANVAS'
      'CATCH'
      'CD'
      'CHECKBUTTON'
      'CLIPBOARD'
      'CLOCK'
      'CLOSE'
      'CONCAT'
      'CONTINUE'
      'DESTROY'
      'ELSE'
      'ENTRY'
      'EOF'
      'ERROR'
      'EVAL'
      'EVENT'
      'EXEC'
      'EXIT'
      'EXPR'
      'FBLOCKED'
      'FCONFIGURE'
      'FCOPY'
      'FILE'
      'FILEEVENT'
      'FILENAME'
      'FLUSH'
      'FOCUS'
      'FONT'
      'FOR'
      'FOREACH'
      'FORMAT'
      'FRAME'
      'GETS'
      'GLOB'
      'GLOBAL'
      'GRAB'
      'GRID'
      'HISTORY'
      'HTTP'
      'IF'
      'IMAGE'
      'INCR'
      'INFO'
      'INTERP'
      'JOIN'
      'LABEL'
      'LAPPEND'
      'LIBRARY'
      'LINDEX'
      'LINSERT'
      'LIST'
      'LISTBOX'
      'LLENGTH'
      'LOAD'
      'LOADTK'
      'LOWER'
      'LRANGE'
      'LREPLACE'
      'LSEARCH'
      'LSORT'
      'MENU'
      'MESSAGE'
      'NAMESPACE'
      'NAMESPUPD'
      'OPEN'
      'OPTION'
      'OPTIONS'
      'PACK'
      'PACKAGE'
      'PHOTO'
      'PID'
      'PKG_MKINDEX'
      'PLACE'
      'PROC'
      'PUTS'
      'PWD'
      'RADIOBUTTON'
      'RAISE'
      'READ'
      'REGEXP'
      'REGISTRY'
      'REGSUB'
      'RENAME'
      'RESOURCE'
      'RETURN'
      'RGB'
      'SAFEBASE'
      'SCALE'
      'SCAN'
      'SEEK'
      'SELECTION'
      'SEND'
      'SENDOUT'
      'SET'
      'SOCKET'
      'SOURCE'
      'SPLIT'
      'STRING'
      'SUBST'
      'SWITCH'
      'TCL'
      'TCLVARS'
      'TELL'
      'TEXT'
      'THEN'
      'TIME'
      'TK'
      'TK_BISQUE'
      'TK_CHOOSECOLOR'
      'TK_DIALOG'
      'TK_FOCUSFOLLOWSMOUSE'
      'TK_FOCUSNEXT'
      'TK_FOCUSPREV'
      'TK_GETOPENFILE'
      'TK_GETSAVEFILE'
      'TK_MESSAGEBOX'
      'TK_OPTIONMENU'
      'TK_POPUP'
      'TK_SETPALETTE'
      'TKERROR'
      'TKVARS'
      'TKWAIT'
      'TOPLEVEL'
      'TRACE'
      'UNKNOWN'
      'UNSET'
      'UPDATE'
      'UPLEVEL'
      'UPVAR'
      'VARIABLE'
      'VWAIT'
      'WHILE'
      'WINFO'
      'WM')
    SecondKeyAttri.Style = [fsBold]
    Left = 296
    Top = 180
  end
  object hkAWKSyn1: ThkAWKSyn
    DefaultFilter = 'AWK Script (*.awk)|*.AWK'
    CommentAttri.Foreground = clBlue
    InterFuncAttri.Foreground = 4227200
    InterFuncAttri.Style = [fsBold]
    KeyAttri.Foreground = 16711808
    KeyAttri.Style = [fsBold]
    SymbolAttri.Style = [fsBold]
    SysVarAttri.Foreground = 33023
    SysVarAttri.Style = [fsBold]
    StringAttri.Foreground = clTeal
    Left = 360
    Top = 180
  end
  object odPySyn1: TodPySyn
    DefaultFilter = 'Python files (*.py)|*.py'
    CommentAttri.Foreground = clTeal
    CommentAttri.Style = [fsItalic]
    KeyAttri.Style = [fsBold]
    NumberAttri.Foreground = clBlue
    StringAttri.Foreground = clBlue
    Left = 424
    Top = 180
  end
  object hkHTMLSyn1: ThkHTMLSyn
    DefaultFilter = 'HTML Document (*.htm,*.html)|*.HTM;*.HTML'
    AndAttri.Foreground = clLime
    AndAttri.Style = [fsBold]
    ASPAttri.Background = clYellow
    ASPAttri.Foreground = clBlack
    IdentifierAttri.Style = [fsBold]
    KeyAttri.Foreground = 16711808
    KeyAttri.Style = [fsBold]
    SymbolAttri.Style = [fsBold]
    UndefKeyAttri.Foreground = clRed
    UndefKeyAttri.Style = [fsBold]
    ValueAttri.Foreground = 16744448
    Left = 328
    Top = 180
  end
  object odPythonBehaviour1: TodPythonBehaviour
    Left = 424
    Top = 148
  end
  object lbVbsSyn1: TlbVbsSyn
    DefaultFilter = 'VBScript files (*.vbs)|*.VBS'
    CommentAttri.Style = [fsItalic]
    KeyAttri.Style = [fsBold]
    Left = 392
    Top = 180
  end
  object mkGalaxySyn1: TmkGalaxySyn
    DefaultFilter = 'Galaxy files (*.gtv,*.galrep,*.txt)|*.gtv;*.galrep;*.txt'
    CommentAttri.Style = [fsItalic]
    KeyAttri.Style = [fsBold]
    KeyWords.Strings = (
      '#END'
      '#GALAXY'
      'A'
      'ANONYMOUS'
      'AUTOUNLOAD'
      'B'
      'BATTLEPROTOCOL'
      'C'
      'CAP'
      'CARGO'
      'COL'
      'COMPRESS'
      'D'
      'DRIVE'
      'E'
      'EMP'
      'F'
      'FLEET'
      'FLEETTABLES'
      'G'
      'GALAXYTV'
      'GPLUS'
      'GROUPFORECAST'
      'H'
      'I'
      'J'
      'L'
      'M'
      'MACHINEREPORT'
      'MAT'
      'N'
      'NAMECASE'
      'NO'
      'O'
      'OPTIONS'
      'P'
      'PLANETFORECAST'
      'PRODTABLE'
      'PRODUCE'
      'Q'
      'R'
      'ROUTESFORECAST'
      'S'
      'SEND'
      'SHIELDS'
      'SHIPTYPEFORECAST'
      'SORTGROUPS'
      'T'
      'TWOCOL'
      'U'
      'UNDERSCORES'
      'V'
      'W'
      'WAR'
      'WEAPONS'
      'X'
      'Y'
      'Z')
    Left = 456
    Top = 180
  end
  object mwHtmlExport1: TmwHtmlExport
    Title = '(Untitled)'
    UseBackground = False
    Left = 40
    Top = 264
  end
  object mwRtfExport1: TmwRtfExport
    Title = '(Untitled)'
    UseBackGround = False
    Left = 72
    Top = 264
  end
  object FindDialog1: TFindDialog
    OnFind = DoFindText
    Left = 136
    Top = 132
  end
  object ReplaceDialog1: TReplaceDialog
    OnFind = DoFindText
    OnReplace = DoReplaceText
    Left = 168
    Top = 132
  end
  object dmBatSyn1: TdmBatSyn
    DefaultFilter = 'MS-DOS Batch Files (*.bat)|*.bat'
    CommentAttri.Style = [fsItalic]
    Left = 488
    Top = 180
  end
  object dmDfmSyn1: TdmDfmSyn
    DefaultFilter = 'Delphi/C++ Builder Form Files (*.dfm)|*.dfm'
    CommentAttri.Style = [fsItalic]
    Left = 520
    Top = 180
  end
  object nhAsmSyn1: TnhAsmSyn
    DefaultFilter = 'x86 Assembly Files (*.asm)|*.ASM'
    CommentAttri.Style = [fsItalic]
    KeyAttri.Style = [fsBold]
    Left = 552
    Top = 180
  end
  object mwDmlSyn1: TmwDmlSyn
    DefaultFilter = 'GEMBASE files (*.dml,*.gem)|*.DML;*.GEM'
    FormAttri.Foreground = clBlue
    FormAttri.Style = [fsBold]
    BlockAttri.Foreground = clGreen
    BlockAttri.Style = [fsBold]
    KeyAttri.Style = [fsBold]
    QualiAttri.Foreground = clGreen
    QualiAttri.Style = [fsItalic]
    CommentAttri.Foreground = clRed
    CommentAttri.Style = [fsBold]
    FunctionAttri.Foreground = clBlack
    FunctionAttri.Style = [fsItalic]
    VariableAttri.Foreground = clBlack
    VariableAttri.Style = [fsBold, fsItalic]
    SpecialAttri.Foreground = clBlack
    SpecialAttri.Style = [fsItalic]
    Left = 40
    Top = 212
  end
  object izIniSyn1: TizIniSyn
    DefaultFilter = 'INI Files (*.ini)|*.ini'
    CommentAttri.Foreground = clGreen
    CommentAttri.Style = [fsItalic]
    SectionAttri.Style = [fsBold]
    Left = 72
    Top = 212
  end
  object dmMLSyn1: TdmMLSyn
    DefaultFilter = 'Standard ML Files (*.sml)|*.sml'
    CharacterAttri.Foreground = clBlue
    CommentAttri.Foreground = clNavy
    CommentAttri.Style = [fsItalic]
    KeyAttri.Foreground = clGreen
    KeyAttri.Style = [fsBold]
    NumberAttri.Foreground = clRed
    OperatorAttri.Foreground = clMaroon
    StringAttri.Foreground = clBlue
    SyntaxErrorAttri.Foreground = clRed
    SyntaxErrorAttri.Style = [fsBold]
    Left = 104
    Top = 212
  end
  object MwCompletionProposal1: TMwCompletionProposal
    ItemList.Strings = (
      'mwCustomEdit'
      'mwCompletionProposal demo'
      ''
      'Select line, then press Enter.'
      'Line will be copied to the editor.')
    Position = 0
    NbLinesInWindow = 6
    ClSelect = clAqua
    AnsiStrings = False
    ShortCut = 16416
    EndOfTokenChr = '()[].'
    Left = 136
    Top = 264
  end
  object mwAutoComplete1: TmwAutoComplete
    AutoCompleteList.Strings = (
      'bg'
      '=begin'
      '=  |'
      '=end;'
      'findfirst'
      '=err := FindFirst('#39'*.*'#39',0,S);'
      '=if err = 0 then begin'
      '=  repeat'
      '=    |'
      '=    err := FindNext(S);'
      '=  until err <> 0;'
      '=  FindClose(S);'
      '=end;')
    EndOfTokenChr = '()[].'
    ShortCut = 8224
    Left = 168
    Top = 264
  end
  object psVisualBasicSyn1: TpsVisualBasicSyn
    DefaultFilter = 'Visual Basic files (*.bas)|*.bas'
    CommentAttri.Style = [fsItalic]
    KeyAttri.Style = [fsBold]
    Left = 136
    Top = 212
  end
  object wbADSP21xxSyn1: TwbADSP21xxSyn
    DefaultFilter = 'DSP files (*.dsp,*.inc)|*.DSP;*.INC'
    CommentAttri.Foreground = clTeal
    CommentAttri.Style = [fsItalic]
    ConditionAttri.Foreground = clFuchsia
    KeyAttri.Style = [fsBold]
    NumberAttri.Foreground = clOlive
    RegisterAttri.Foreground = clBlue
    Left = 168
    Top = 212
  end
  object wmPHPSyn1: TwmPHPSyn
    DefaultFilter = 
      'PHP files (*.php,*.php3,*.phtml,*.inc)|*.php;*.php3;*.phtml;*.in' +
      'c'
    CommentAttri.Style = [fsItalic]
    KeyAttri.Style = [fsBold]
    Left = 200
    Top = 212
  end
  object wmSybSQLSyn1: TwmSybSQLSyn
    DefaultFilter = 'SQL files (*.sql)|*.sql'
    CommentAttri.Style = [fsItalic]
    KeyAttri.Style = [fsBold]
    Left = 232
    Top = 212
  end
  object wmMultiSyn1: TwmMultiSyn
    Schemes = <>
    Left = 264
    Top = 212
  end
  object mwCacheSyn1: TmwCacheSyn
    DefaultFilter = 'Cache files (*.mac,*.inc,*.int)|*.mac;*.inc;*.int'
    CommentAttri.Style = [fsItalic]
    KeyAttri.Style = [fsBold]
    Left = 296
    Top = 212
  end
  object mwCSSSyn1: TmwCSSSyn
    DefaultFilter = 'Cascading Stylesheets (*.css)|*.css'
    CommentAttri.Style = [fsItalic]
    KeyAttri.Style = [fsBold]
    Left = 328
    Top = 212
  end
  object mwJScriptSyn1: TmwJScriptSyn
    DefaultFilter = 'Javascript files (*.js)|*.js'
    CommentAttri.Style = [fsItalic]
    KeyAttri.Style = [fsBold]
    Left = 360
    Top = 212
  end
  object jsKixSyn1: TjsKixSyn
    DefaultFilter = 'Kix Scripts (*.kix)'
    CommentAttri.Style = [fsItalic]
    KeyAttri.Style = [fsBold]
    Left = 392
    Top = 212
  end
  object mwBaanSyn1: TmwBaanSyn
    DefaultFilter = 'Baan 4GL files (*.cln)|*.cln'
    CommentAttri.Style = [fsItalic]
    KeyAttri.Style = [fsBold]
    Left = 424
    Top = 212
  end
  object mwFortranSyn1: TmwFortranSyn
    DefaultFilter = 'Fortran Files (*.for)|*.for'
    CommentAttri.Style = [fsItalic]
    KeyAttri.Style = [fsBold]
    Left = 456
    Top = 212
  end
  object mwFoxproSyn1: TmwFoxproSyn
    DefaultFilter = 'Foxpro Files (*.prg)|*.prg'
    Left = 488
    Top = 212
  end
  object SaveDialog1: TSaveDialog
    Left = 200
    Top = 132
  end
  object CIHC11Syn1: TCIHC11Syn
    DefaultFilter = '68HC11 Assembler files (*.hc11,*.asm,*.asc)|*.HC11;*.ASM;*.ASC'
    CommentAttri.Style = [fsItalic]
    KeyAttri.Style = [fsBold]
    Left = 520
    Top = 212
  end
end
