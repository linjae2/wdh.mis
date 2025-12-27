object CodeExplorer: TCodeExplorer
  Left = 197
  Top = 122
  Width = 731
  Height = 538
  ActiveControl = Editor
  Caption = 'Code Explorer'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  Menu = MainMenu
  OldCreateOrder = False
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object Splitter1: TSplitter
    Left = 161
    Top = 28
    Width = 5
    Height = 445
    Cursor = crHSplit
  end
  object StatusBar: TStatusBar
    Left = 0
    Top = 473
    Width = 723
    Height = 19
    Panels = <
      item
        Alignment = taCenter
        Text = '0 - 0'
        Width = 70
      end
      item
        Width = 50
      end>
    SimplePanel = False
  end
  object ToolBar1: TToolBar
    Left = 0
    Top = 0
    Width = 723
    Height = 28
    AutoSize = True
    BorderWidth = 1
    Caption = 'ToolBar1'
    Flat = True
    Images = ToolImages
    Indent = 3
    TabOrder = 1
    object ToolButton1: TToolButton
      Left = 3
      Top = 0
      Action = Open
    end
    object ToolButton4: TToolButton
      Left = 26
      Top = 0
      Width = 8
      Caption = 'ToolButton4'
      ImageIndex = 3
      Style = tbsSeparator
    end
    object ToolButton2: TToolButton
      Left = 34
      Top = 0
      Action = SortAlpha
    end
    object ToolButton3: TToolButton
      Left = 57
      Top = 0
      Action = RefreshTokens
    end
  end
  object TreeView: TTreeView
    Left = 0
    Top = 28
    Width = 161
    Height = 445
    Align = alLeft
    HideSelection = False
    Images = TreeImages
    Indent = 19
    TabOrder = 2
    OnMouseDown = TreeViewMouseDown
  end
  object Editor: TmwCustomEdit
    Left = 166
    Top = 28
    Width = 557
    Height = 445
    Cursor = crIBeam
    Align = alClient
    ParentColor = False
    ParentFont = False
    TabOrder = 3
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Courier New'
    Font.Style = []
    HighLighter = PascalHighLighter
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
      end>
    Lines.Strings = (
      
        '{***************************************************************' +
        '***************'
      ''
      
        ' This demonstration and the appropriate code to support it in mw' +
        'Editor were'
      
        ' written by Andy Jeffries of Kwik-Rite Development (www.kwikrite' +
        '.clara.net)'
      ''
      
        ' This really is a work in progress, but it could be very useful ' +
        'in implementing'
      ' your own full Code Explorer.'
      ''
      ' Last update: 1999-05-07'
      ' Version: 0.11 (for version history see version.rtf)'
      ''
      ' Additional changes implented by Jacobs Jan on 05/11/1999'
      ' jacobs.jan@planetinternet.be:'
      ''
      
        '  - Changed Listbox to Treeview to accomodate future options -> ' +
        'need lots of work'
      '  - Added possibility to alphasort the treeview'
      ''
      ' For changes in code, see code commented with   "// *** JAN"'
      ''
      ' Needed :'
      ''
      
        '  Logic behind the tokens, need more information about them (how' +
        ' does the'
      
        '  ontoken event works, when is it triggered, what states and com' +
        'bination of'
      '  states mean what, etc ...)'
      
        '  How can I check if a procedure is still in the code.  Need thi' +
        's to update my'
      '  tree and remove deleted procedures'
      
        '  Need more logic !!!  There are much more better ways to solve ' +
        'my problems than'
      '  the solutions I came up with'
      ''
      
        ' ***************************************************************' +
        '***************}'
      ' ')
    MaxUndo = 10
    ReadOnly = True
    WantTabs = False
    OnSelectionChange = EditorSelectionChange
  end
  object PascalHighLighter: TmwPasSyn
    DefaultFilter = 'Pascal files (*.pas,*.inc)|*.PAS;*.INC'
    OnToken = PascalHighLighterToken
    CommentAttri.Foreground = clActiveCaption
    CommentAttri.Style = [fsItalic]
    KeyAttri.Style = [fsBold]
    Left = 40
    Top = 328
  end
  object OpenDialog: TOpenDialog
    DefaultExt = 'pas'
    Filter = 'Pascal Files (*.pas)|*.pas'
    Left = 40
    Top = 376
  end
  object ActionList: TActionList
    Images = ToolImages
    Left = 40
    Top = 272
    object Open: TAction
      Caption = 'Open file'
      ImageIndex = 0
      ShortCut = 16463
      OnExecute = OpenExecute
    end
    object SortAlpha: TAction
      Caption = 'Alphasort'
      ImageIndex = 1
      OnExecute = SortAlphaExecute
    end
    object RefreshTokens: TAction
      Caption = 'Refresh Explorer'
      ImageIndex = 2
      OnExecute = RefreshTokensExecute
    end
    object Exit: TAction
      Caption = 'Exit'
      OnExecute = ExitExecute
    end
  end
  object MainMenu: TMainMenu
    Images = ToolImages
    Left = 42
    Top = 220
    object File1: TMenuItem
      Caption = 'File'
      object Openfile1: TMenuItem
        Action = Open
      end
      object N1: TMenuItem
        Caption = '-'
      end
      object Exit1: TMenuItem
        Action = Exit
      end
    end
    object Options1: TMenuItem
      Caption = 'Options'
      object Alphasort1: TMenuItem
        Action = SortAlpha
      end
      object RefreshExplorer1: TMenuItem
        Action = RefreshTokens
      end
    end
  end
  object ToolImages: TImageList
    Left = 24
    Top = 40
    Bitmap = {
      3606000003000000424D36060000000000003600000028000000300000001000
      0000010010000000000000060000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000FF7FFF7F000000000000007C003C007C000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      EF3D000000000000FF7FFF7F0000000000000000007C003C007C0000E03D0000
      0000E07FF75EE07FF75EE07FF75EE07FF75EE07F000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000EF3D
      0000FF7FFF7FFF7FFF7F00000000000000000000007C003C007CE03DE03D0000
      E07F0000E07FF75EE07FF75EE07FF75EE07FF75EE07F0000FF7FFF7F00000000
      0000000000000000000000000000000000000000000000000000000000000000
      FF7F00000000FF7FFF7F00000000000000000000007C003C007CE03DE03D0000
      FF7FE07F0000E07FF75EE07FF75EE07FF75EE07FF75EE07F0000FF7F00000000
      00000000000000000000EF3D0000000000000000000000000000000000000000
      0000000000000000FF7F00000000000000000000007C003C007CE03D00000000
      E07FFF7FE07F0000000000000000000000000000000000000000FF7F00000000
      0000000000000000EF3D000000000000000000000000EF3D0000000000000000
      EF3D000000000000FF7F0000000000000000007C007C007C007C007C00000000
      FF7FE07FFF7FE07FFF7F0000FF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7F00000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000EF3D0000FF7F0000EF3D000000000000003C003C003C003C003C00000000
      E07FFF7FE07FFF7FE07F0000FF7F000000000000000000000000FF7F00000000
      000000000000000000000000EF3D000000000000000000000000000000000000
      0000000000000000EF3D000000000000E03DE03DE03D00000000000000000000
      FF7FE07FFF7FE07FFF7F0000FF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7F00000000
      00000000000000000000EF3D0000000000000000EF3D00000000000000000000
      0000000000000000000000000000E03DE03DE03D000000000000000000000000
      0000FF7FE07FFF7FE07F0000FF7F000000000000000000000000FF7F00000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000E03DE03DE03D0000000000000000000000000000
      EF3D00000000000000000000FF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7F00000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000E03DE03DE03D00000000000000000000000000000000
      000000000000000000000000FF7F00000000FF7FFF7F00000000000000000000
      000000000000000000000000EF3D00000000EF3D000000000000000000000000
      0000000000000000E03DE03DE03D000000000000000000000000000000000000
      000000000000000000000000FF7FFF7FFF7FFF7FFF7F0000FF7F000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000E03D0000000000000000EF3D0000EF3D000000000000
      000000000000000000000000FF7FFF7FFF7FFF7FFF7F00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000EF3D0000EF3D000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000E03D0000000000000000EF3D000000000000EF3D0000EF3D000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000E03DE03D000000000000000000000000000000000000000000000000424D
      BE000000000000003E0000002800000030000000100000000100010000000000
      800000000000000000000000020000000000000000000000FFFFFF00FFFFFFFF
      F862BE81801FFFFF80E032020000F18301E09D020000FBC701E004000000F9C7
      31E195010000F80731C102000000FD8FC181EF020000FC8FC30700A00000FC8F
      FE17BF818000FE1FCC37EF028000FE1FA8773102FC00FE1F40F79D02FC01FF3F
      01E30400FC03FF7FC1E39D02FC07FFFFC0E30200FFFFFFFFC83FEF02}
  end
  object TreeImages: TImageList
    Left = 24
    Top = 88
    Bitmap = {
      3604000002000000424D36040000000000003600000028000000200000001000
      0000010010000000000000040000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000FF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7F00000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000FF7F000000000000FF7F0000FF7F00000000FF7F00000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000FF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7F00000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000FF7F00000000FF7F00000000FF7F00000000FF7F00000000
      00000000E07FF75EE07FF75EE07FF75EE07FF75EE07F00000000000000000000
      0000000000000000FF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7F00000000
      0000FF7F0000E07FF75EE07FF75EE07FF75EE07FF75EE07F0000000000000000
      00000000000000000000FF7FFF7FFF7FFF7F00000000FF7F0000FF7F00000000
      0000E07FFF7F0000E07FF75EE07FF75EE07FF75EE07FF75EE07F000000000000
      000000000000FF7FE07F00000000FF7F0000FF7F0000FF7FFF7FFF7F00000000
      0000FF7FE07FFF7F000000000000000000000000000000000000000000000000
      00000000FF7FE07F0000E07FFF7F0000FF7FE07F0000FF7F0000FF7F00000000
      0000E07FFF7FE07FFF7FE07FFF7FE07FFF7FE07F000000000000000000000000
      0000FF7FE07FFF7FE07FFF7F0000FF7FE07F0000FF7FFF7FFF7FFF7F00000000
      0000FF7FE07FFF7FE07FFF7FE07FFF7FE07FFF7F000000000000000000000000
      0000E07FFF7FE07FFF7F0000FF7FE07F0000FF7FFF7FFF7FFF7FFF7F00000000
      0000E07FFF7FE07FFF7FE07FFF7F000000000000000000000000000000000000
      0000FF7FE07FFF7FE07FFF7FE07F0000FF7FFF7FFF7F00000000000000000000
      00000000E07FFF7FE07FFF7F000000000000000000000000000000000000FF03
      0000E07FFF7FE07FFF7FE07F000000000000FF7FFF7F0000FF7FFF7F00000000
      0000EF3D0000000000000000EF3D00000000000000000000000000000000FF03
      FF030000E07FFF7FE07F0000E07FFF7FE07F0000FF7F0000FF7F000000000000
      000000000000000000000000000000000000000000000000000000000000FF03
      FF03FF030000E07FFF7FE07FFF7F00000000FF7FFF7F00000000000000000000
      000000000000000000000000000000000000000000000000000000000000FF03
      FF03FF03FF03000000000000000000000000000000000000000000000000424D
      7E000000000000003E0000002800000020000000100000000100010000000000
      400000000000000000000000020000000000000000000000FFFFFF00FFFFF000
      FFFFF000FFFFF000FFFFF000C00FF0008007F0008003F0008001E0008001C000
      800F8000800F8000801F0000C0FF0000C0FF0001FFFF0003FFFF0007}
  end
end
