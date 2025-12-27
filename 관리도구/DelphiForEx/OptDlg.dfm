object OptionsDlg: TOptionsDlg
  Left = 256
  Top = 124
  Width = 654
  Height = 516
  HelpContext = 100
  Caption = 'Options'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = #44404#47548#52404
  Font.Style = []
  OldCreateOrder = True
  Position = poScreenCenter
  OnClose = FormClose
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 12
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 646
    Height = 489
    Align = alClient
    BorderWidth = 8
    TabOrder = 0
    object Panel2: TPanel
      Left = 9
      Top = 433
      Width = 628
      Height = 47
      Align = alBottom
      BevelOuter = bvNone
      TabOrder = 0
      object OKBtn: TButton
        Left = 0
        Top = 10
        Width = 100
        Height = 35
        Caption = 'OK'
        Default = True
        ModalResult = 1
        TabOrder = 0
      end
      object CancelBtn: TButton
        Left = 102
        Top = 10
        Width = 100
        Height = 35
        Cancel = True
        Caption = 'Cancel'
        ModalResult = 2
        TabOrder = 1
      end
      object DefaultBtn: TButton
        Left = 203
        Top = 10
        Width = 100
        Height = 35
        Hint = 'Reset all options to DelFor'#39's default values'
        Caption = 'Default'
        ParentShowHint = False
        ShowHint = True
        TabOrder = 2
        OnClick = DefaultBtnClick
      end
      object HelpButton: TButton
        Left = 405
        Top = 10
        Width = 100
        Height = 35
        Hint = 'Show online help'
        Caption = 'Help'
        ParentShowHint = False
        ShowHint = True
        TabOrder = 3
        OnClick = HelpButtonClick
      end
      object BorlandButton: TButton
        Left = 304
        Top = 10
        Width = 100
        Height = 35
        Hint = 'Follow the Borland style as close as possible'
        Caption = 'Borland style'
        ParentShowHint = False
        ShowHint = True
        TabOrder = 4
        OnClick = BorlandButtonClick
      end
      object SaveCfgBtn: TButton
        Left = 506
        Top = 10
        Width = 100
        Height = 35
        Hint = 'Save Config file'
        Caption = 'Save Config'
        ParentShowHint = False
        ShowHint = True
        TabOrder = 5
        OnClick = SaveCfgBtnClick
      end
    end
    object PageControl1: TPageControl
      Left = 9
      Top = 9
      Width = 628
      Height = 424
      ActivePage = TabSheet3
      Align = alClient
      TabOrder = 1
      object Indent: TTabSheet
        Caption = 'Indent'
        object Label1: TLabel
          Left = 21
          Top = 24
          Width = 168
          Height = 12
          Caption = 'Number of spaces per indent:'
        end
        object TLabel
          Left = 25
          Top = 96
          Width = 6
          Height = 12
        end
        object Label6: TLabel
          Left = 24
          Top = 100
          Width = 120
          Height = 12
          Caption = 'Extra indent before:'
        end
        object SpacePerIndentEdit: TEdit
          Left = 41
          Top = 44
          Width = 59
          Height = 20
          ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
          TabOrder = 0
          Text = '0'
        end
        object SpacePerIndentUpDown: TUpDown
          Left = 100
          Top = 44
          Width = 15
          Height = 20
          Associate = SpacePerIndentEdit
          Max = 10
          TabOrder = 1
        end
        object IndentBeginCheck: TCheckBox
          Left = 41
          Top = 119
          Width = 177
          Height = 20
          Caption = 'begin'
          TabOrder = 2
        end
        object IndentTryCheck: TCheckBox
          Left = 41
          Top = 141
          Width = 142
          Height = 20
          Caption = 'try'
          TabOrder = 3
        end
        object IndentTryElseCheck: TCheckBox
          Left = 41
          Top = 162
          Width = 176
          Height = 21
          Caption = '"else"  in "try" block'
          TabOrder = 4
        end
        object IndentCommentsCheck: TCheckBox
          Left = 245
          Top = 65
          Width = 228
          Height = 19
          Caption = 'Indent comments'
          TabOrder = 5
        end
        object IndentCompDirectivesCheck: TCheckBox
          Left = 245
          Top = 99
          Width = 229
          Height = 20
          Caption = 'Indent compiler directives'
          TabOrder = 6
        end
        object NoIndentElseIfCheck: TCheckBox
          Left = 245
          Top = 30
          Width = 189
          Height = 27
          Caption = 'Never indent else if'
          TabOrder = 7
        end
        object IndentCaseElseCheck: TCheckBox
          Left = 41
          Top = 184
          Width = 176
          Height = 20
          Caption = '"else"  in "case" block'
          TabOrder = 8
        end
      end
      object Spaces: TTabSheet
        Caption = 'Spacing'
        object Panel5: TPanel
          Left = 0
          Top = 0
          Width = 620
          Height = 397
          Align = alClient
          BevelInner = bvLowered
          BevelOuter = bvNone
          BorderWidth = 8
          TabOrder = 0
          object SpaceGrid: TStringGrid
            Left = 9
            Top = 9
            Width = 602
            Height = 379
            Align = alClient
            BorderStyle = bsNone
            ColCount = 3
            DefaultColWidth = 100
            FixedCols = 0
            RowCount = 15
            Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRangeSelect, goRowSizing, goColSizing]
            TabOrder = 0
            OnClick = SpaceGridClick
            OnTopLeftChanged = SpaceGridTopLeftChanged
            ColWidths = (
              243
              141
              108)
          end
          object SpacingCombo: TComboBox
            Left = 318
            Top = 93
            Width = 87
            Height = 20
            ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
            ItemHeight = 0
            TabOrder = 1
            Visible = False
            OnExit = SpacingComboExit
          end
        end
      end
      object Blanklines: TTabSheet
        Caption = 'Line breaks'
        object Label2: TLabel
          Left = 278
          Top = 29
          Width = 192
          Height = 12
          Caption = 'At least one blank line between:'
        end
        object Label3: TLabel
          Left = 17
          Top = 27
          Width = 108
          Height = 12
          Caption = 'Always break line:'
        end
        object Label4: TLabel
          Left = 278
          Top = 209
          Width = 84
          Height = 12
          Caption = '"Begin" style:'
        end
        object Label13: TLabel
          Left = 278
          Top = 155
          Width = 72
          Height = 12
          Caption = 'At position:'
        end
        object BlankProcCheck: TCheckBox
          Left = 278
          Top = 51
          Width = 197
          Height = 23
          Caption = 'Main procedures/functions'
          TabOrder = 0
        end
        object BlankSubProcCheck: TCheckBox
          Left = 278
          Top = 75
          Width = 197
          Height = 24
          Caption = 'Local procedures/functions'
          TabOrder = 1
        end
        object FeedAfterSemiColonCheck: TCheckBox
          Left = 18
          Top = 96
          Width = 278
          Height = 32
          Caption = 'After semicolon (;)    (except directives)'
          TabOrder = 2
        end
        object FeedAfterThenCheck: TCheckBox
          Left = 18
          Top = 152
          Width = 252
          Height = 24
          Caption = 'After "then","else","do",":"'
          TabOrder = 4
          OnClick = FeedAfterThenCheckClick
        end
        object FeedRoundBeginCombo: TComboBox
          Left = 278
          Top = 227
          Width = 280
          Height = 20
          ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
          ItemHeight = 12
          TabOrder = 5
          Items.Strings = (
            'Unchanged'
            'Hanging begin'
            'Break before and after "begin"')
        end
        object FeedBeforeEndCheck: TCheckBox
          Left = 18
          Top = 72
          Width = 252
          Height = 23
          Caption = 'Before "end"'
          TabOrder = 3
        end
        object WrapLinesCheck: TCheckBox
          Left = 278
          Top = 131
          Width = 143
          Height = 23
          Caption = 'Wrap long lines'
          TabOrder = 6
        end
        object WrapPositionEdit: TEdit
          Left = 357
          Top = 153
          Width = 41
          Height = 20
          ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
          TabOrder = 7
          Text = '0'
        end
        object WrapPositionUpDown: TUpDown
          Left = 398
          Top = 153
          Width = 12
          Height = 20
          Associate = WrapPositionEdit
          Max = 254
          TabOrder = 8
        end
        object FeedAfterVarCheck: TCheckBox
          Left = 18
          Top = 46
          Width = 252
          Height = 24
          Caption = 'After "var", "type" etc.'
          TabOrder = 9
        end
        object FeedElseIfCheck: TCheckBox
          Left = 18
          Top = 128
          Width = 252
          Height = 23
          Caption = 'Between else and if'
          TabOrder = 10
        end
        object NoFeedBeforeThenCheck: TCheckBox
          Left = 18
          Top = 202
          Width = 252
          Height = 24
          Caption = 'Never before "then", "do"'
          TabOrder = 11
        end
        object RemoveDoubleBlankCheck: TCheckBox
          Left = 19
          Top = 260
          Width = 203
          Height = 23
          Caption = 'Remove double blank lines'
          TabOrder = 12
        end
        object FeedEachUnitCheck: TCheckBox
          Left = 18
          Top = 228
          Width = 252
          Height = 25
          Caption = 'Between every unit in "uses"'
          TabOrder = 13
        end
        object ExceptSingleCheck: TCheckBox
          Left = 42
          Top = 177
          Width = 157
          Height = 20
          Caption = 'Except single lines'
          TabOrder = 14
        end
      end
      object Capitals: TTabSheet
        Caption = 'Capitalization'
        object Label7: TLabel
          Left = 16
          Top = 76
          Width = 66
          Height = 12
          Caption = 'Capitalize:'
        end
        object Label11: TLabel
          Left = 19
          Top = 140
          Width = 228
          Height = 12
          Caption = 'File with user defined capatilization:'
        end
        object Label14: TLabel
          Left = 16
          Top = 19
          Width = 90
          Height = 12
          Caption = 'Reserved words:'
        end
        object Label15: TLabel
          Left = 16
          Top = 46
          Width = 120
          Height = 12
          Caption = 'Standard directives:'
        end
        object UpperCompDirectivesCheck: TCheckBox
          Left = 197
          Top = 77
          Width = 277
          Height = 25
          Caption = 'Compiler directives'
          TabOrder = 0
        end
        object UpperNumbersCheck: TCheckBox
          Left = 197
          Top = 102
          Width = 319
          Height = 25
          Caption = '(Hex.) numbers (e.g. $FF, 1E10)'
          TabOrder = 1
        end
        object CapFileNameButton: TButton
          Left = 452
          Top = 162
          Width = 20
          Height = 21
          Caption = '...'
          TabOrder = 2
          OnClick = CapFileNameButtonClick
        end
        object CapFileNameEdit: TEdit
          Left = 29
          Top = 161
          Width = 421
          Height = 20
          ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
          TabOrder = 3
          OnChange = CapFileNameEditChange
        end
        object ReservedCaseCombo: TComboBox
          Left = 197
          Top = 15
          Width = 225
          Height = 20
          ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
          ItemHeight = 12
          TabOrder = 4
          Items.Strings = (
            'Lower case'
            'Upper case'
            'Only first up'
            'Unchanged')
        end
        object StandDirectivesCombo: TComboBox
          Left = 197
          Top = 45
          Width = 225
          Height = 20
          ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
          ItemHeight = 12
          TabOrder = 5
          Items.Strings = (
            'Lower case'
            'Upper case'
            'Only first up'
            'Unchanged')
        end
        object FillNewWordsCombo: TComboBox
          Left = 30
          Top = 192
          Width = 503
          Height = 20
          ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
          ItemHeight = 12
          TabOrder = 6
          Items.Strings = (
            'Do not use file'
            'Add new words only'
            'Use file'
            'Use file (except standard directives)'
            'Add and use'
            'Add and use (except standard directives)')
        end
        object EditButton: TButton
          Left = 478
          Top = 162
          Width = 53
          Height = 21
          Caption = 'Edit'
          TabOrder = 7
          OnClick = EditButtonClick
        end
      end
      object TabSheet1: TTabSheet
        Caption = 'Align'
        object Label16: TLabel
          Left = 33
          Top = 45
          Width = 72
          Height = 12
          Caption = 'At position:'
        end
        object Label17: TLabel
          Left = 33
          Top = 125
          Width = 72
          Height = 12
          Caption = 'At position:'
        end
        object AlignCommentsCheck: TCheckBox
          Left = 33
          Top = 21
          Width = 339
          Height = 20
          Caption = 'Align simple comments after code'
          TabOrder = 0
        end
        object AlignCommentPosEdit: TEdit
          Left = 158
          Top = 45
          Width = 63
          Height = 20
          ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
          TabOrder = 1
          Text = '0'
        end
        object AlignCommentPosUpDown: TUpDown
          Left = 221
          Top = 45
          Width = 10
          Height = 20
          Associate = AlignCommentPosEdit
          TabOrder = 2
        end
        object AlignVarCheck: TCheckBox
          Left = 33
          Top = 101
          Width = 339
          Height = 20
          Caption = 'Align var/const statements'
          TabOrder = 3
        end
        object AlignVarPosEdit: TEdit
          Left = 157
          Top = 121
          Width = 63
          Height = 20
          ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
          TabOrder = 4
          Text = '0'
        end
        object AlignVarPosUpDown: TUpDown
          Left = 220
          Top = 121
          Width = 10
          Height = 20
          Associate = AlignVarPosEdit
          TabOrder = 5
        end
      end
      object TabSheet2: TTabSheet
        Caption = 'Misc.'
        object TLabel
          Left = 45
          Top = 50
          Width = 6
          Height = 12
        end
        object Label8: TLabel
          Left = 33
          Top = 43
          Width = 258
          Height = 12
          Caption = 'Directives in source to prevent formatting:'
        end
        object Label9: TLabel
          Left = 35
          Top = 73
          Width = 36
          Height = 12
          Caption = 'start:'
        end
        object Label10: TLabel
          Left = 35
          Top = 100
          Width = 24
          Height = 12
          Caption = 'end:'
        end
        object Label12: TLabel
          Left = 34
          Top = 134
          Width = 354
          Height = 12
          Caption = 'Menu shortcut, to change, press the desired key combination'
        end
        object StartCommentOutEdit: TEdit
          Left = 89
          Top = 70
          Width = 123
          Height = 20
          ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
          MaxLength = 20
          TabOrder = 0
        end
        object EndCommentOutEdit: TEdit
          Left = 89
          Top = 97
          Width = 123
          Height = 20
          ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
          MaxLength = 20
          TabOrder = 1
        end
        object ShortCutEdit: TEdit
          Left = 87
          Top = 156
          Width = 123
          Height = 20
          ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
          TabOrder = 2
          OnKeyDown = ShortCutEditKeyDown
        end
      end
      object TabSheet3: TTabSheet
        Caption = 'Preview'
        ImageIndex = 6
        OnShow = TabSheet3Show
        object Splitter1: TSplitter
          Left = 285
          Top = 30
          Width = 6
          Height = 367
          Beveled = True
        end
        object Panel3: TPanel
          Left = 0
          Top = 30
          Width = 285
          Height = 367
          Align = alLeft
          BevelOuter = bvNone
          BorderWidth = 4
          TabOrder = 0
          object Label18: TLabel
            Left = 4
            Top = 4
            Width = 277
            Height = 12
            Align = alTop
            Caption = 'BEFORE:'
          end
          object BeforeMemo: TMemo
            Left = 4
            Top = 16
            Width = 277
            Height = 347
            Align = alClient
            Font.Charset = ANSI_CHARSET
            Font.Color = clWindowText
            Font.Height = -12
            Font.Name = 'Courier New'
            Font.Style = []
            ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
            ParentFont = False
            ScrollBars = ssBoth
            TabOrder = 0
            OnChange = TabSheet3Show
            OnClick = BeforeMemoClick
            OnEnter = BeforeMemoClick
            OnKeyDown = BeforeMemoKeyDown
            OnKeyPress = BeforeMemoKeyPress
            OnKeyUp = BeforeMemoKeyDown
            OnMouseDown = BeforeMemoMouseDown
          end
        end
        object Panel4: TPanel
          Left = 291
          Top = 30
          Width = 329
          Height = 367
          Align = alClient
          BevelOuter = bvNone
          TabOrder = 1
          object Label19: TLabel
            Left = 0
            Top = 0
            Width = 329
            Height = 13
            Align = alTop
            Caption = 'AFTER:'
            Color = clBtnFace
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clBlue
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentColor = False
            ParentFont = False
          end
          object AfterMemo: TMemo
            Left = 0
            Top = 13
            Width = 329
            Height = 354
            Align = alClient
            Color = clAqua
            Font.Charset = ANSI_CHARSET
            Font.Color = clWindowText
            Font.Height = -12
            Font.Name = 'Courier New'
            Font.Style = []
            ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
            ParentFont = False
            ScrollBars = ssBoth
            TabOrder = 0
          end
        end
        object Panel6: TPanel
          Left = 0
          Top = 0
          Width = 620
          Height = 30
          Align = alTop
          BevelInner = bvLowered
          BevelOuter = bvNone
          BorderWidth = 8
          TabOrder = 2
          DesignSize = (
            620
            30)
          object lblPath: TLabel
            Left = 9
            Top = 9
            Width = 18
            Height = 12
            Align = alLeft
            Caption = 'c:\'
          end
          object LoadSampleBtn: TButton
            Left = 588
            Top = 3
            Width = 25
            Height = 23
            Anchors = [akTop, akRight]
            Caption = '...'
            TabOrder = 0
            OnClick = LoadSampleBtnClick
          end
        end
      end
    end
  end
  object OpenDialog: TOpenDialog
    Filter = 'Any file(*.*)|*.*|Text file (*.txt)|*.txt'
    Left = 421
    Top = 71
  end
  object OpenSample: TOpenDialog
    DefaultExt = '*.pas'
    Filter = 'Pascal Unit File|*.pas'
    Title = 'Open Preview Sample'
    Left = 460
    Top = 114
  end
  object SaveDialog1: TSaveDialog
    DefaultExt = '*.cfg'
    Filter = 'Config File|*.cfg'
    Title = 'Save Config'
    Left = 495
    Top = 115
  end
end
