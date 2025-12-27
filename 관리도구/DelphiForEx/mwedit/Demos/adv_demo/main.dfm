object MainForm: TMainForm
  Left = 206
  Top = 108
  Width = 696
  Height = 480
  Caption = 'adv_demo'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poDefault
  OnCloseQuery = FormCloseQuery
  OnCreate = FormCreate
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object ControlBar1: TControlBar
    Left = 0
    Top = 0
    Width = 688
    Height = 52
    Align = alTop
    AutoSize = True
    BevelEdges = []
    TabOrder = 0
    object tbMenu: TToolBar
      Left = 11
      Top = 2
      Width = 166
      Height = 21
      AutoSize = True
      ButtonHeight = 21
      ButtonWidth = 36
      Caption = 'Menu'
      EdgeBorders = []
      Flat = True
      ShowCaptions = True
      TabOrder = 0
      object ToolButton1: TToolButton
        Left = 0
        Top = 0
        Caption = '&File'
        MenuItem = File1
      end
      object ToolButton2: TToolButton
        Left = 36
        Top = 0
        Caption = '&Edit'
        MenuItem = Edit1
      end
      object ToolButton11: TToolButton
        Left = 72
        Top = 0
        Caption = '&View'
        MenuItem = View1
      end
    end
    object tbMain: TToolBar
      Left = 11
      Top = 28
      Width = 238
      Height = 22
      AutoSize = True
      Caption = 'Main Toolbar'
      EdgeBorders = []
      Flat = True
      Images = ImageList
      ParentShowHint = False
      ShowHint = True
      TabOrder = 1
      object ToolButton10: TToolButton
        Left = 0
        Top = 0
        Action = FileNew
      end
      object ToolButton9: TToolButton
        Left = 23
        Top = 0
        Action = FileOpen
      end
      object ToolButton8: TToolButton
        Left = 46
        Top = 0
        Action = FileSave
      end
      object ToolButton7: TToolButton
        Left = 69
        Top = 0
        Width = 8
        Caption = 'ToolButton7'
        ImageIndex = 7
        Style = tbsSeparator
      end
      object ToolButton12: TToolButton
        Left = 77
        Top = 0
        Action = EditUndo
      end
      object ToolButton13: TToolButton
        Left = 100
        Top = 0
        Action = EditRedo
      end
      object ToolButton6: TToolButton
        Left = 123
        Top = 0
        Width = 8
        Caption = 'ToolButton6'
        ImageIndex = 6
        Style = tbsSeparator
      end
      object ToolButton3: TToolButton
        Left = 131
        Top = 0
        Action = EditCut1
      end
      object ToolButton4: TToolButton
        Left = 154
        Top = 0
        Action = EditCopy1
      end
      object ToolButton5: TToolButton
        Left = 177
        Top = 0
        Action = EditPaste1
      end
      object ToolButton15: TToolButton
        Left = 200
        Top = 0
        Width = 8
        Caption = 'ToolButton15'
        ImageIndex = 9
        Style = tbsSeparator
      end
      object ToolButton14: TToolButton
        Left = 208
        Top = 0
        Action = EditFind
      end
    end
    object tbHighlighter: TToolBar
      Left = 262
      Top = 28
      Width = 195
      Height = 21
      AutoSize = True
      ButtonHeight = 21
      Caption = 'Highlighter'
      EdgeBorders = []
      Flat = True
      TabOrder = 2
      object cbxHighlighter: TComboBox
        Left = 0
        Top = 0
        Width = 191
        Height = 21
        Style = csDropDownList
        ItemHeight = 13
        TabOrder = 0
        OnChange = cbxHighlighterChange
      end
    end
  end
  object PageControl: TPageControl
    Left = 0
    Top = 52
    Width = 688
    Height = 382
    Align = alClient
    HotTrack = True
    PopupMenu = EditorPopup
    TabOrder = 1
    OnChange = PageControlChange
  end
  object StatusBar: TStatusBar
    Left = 0
    Top = 434
    Width = 688
    Height = 19
    Panels = <
      item
        Width = 65
      end
      item
        Width = 75
      end
      item
        Width = 50
      end>
    SimplePanel = False
  end
  object MainMenu: TMainMenu
    Images = ImageList
    Left = 120
    Top = 88
    object File1: TMenuItem
      Caption = '&File'
      object New1: TMenuItem
        Action = FileNew
      end
      object Open1: TMenuItem
        Action = FileOpen
      end
      object Close1: TMenuItem
        Action = FileClose
      end
      object N3: TMenuItem
        Caption = '-'
      end
      object Save1: TMenuItem
        Action = FileSave
      end
      object SaveAs1: TMenuItem
        Action = FileSaveAs
      end
      object N2: TMenuItem
        Caption = '-'
      end
      object Print1: TMenuItem
        Caption = '&Print'
        ShortCut = 16464
      end
      object PrintSetup1: TMenuItem
        Caption = 'Prin&t Setup...'
        OnClick = PrintSetup1Click
      end
      object N1: TMenuItem
        Caption = '-'
      end
      object Exit1: TMenuItem
        Caption = 'E&xit'
        OnClick = Exit1Click
      end
    end
    object Edit1: TMenuItem
      Caption = '&Edit'
      object Undo1: TMenuItem
        Action = EditUndo
      end
      object Repeatcommand1: TMenuItem
        Action = EditRedo
      end
      object N6: TMenuItem
        Caption = '-'
      end
      object Cut1: TMenuItem
        Action = EditCut1
      end
      object Copy1: TMenuItem
        Action = EditCopy1
      end
      object Paste1: TMenuItem
        Action = EditPaste1
      end
      object SelectAll1: TMenuItem
        Action = EditSelectAll
      end
      object N8: TMenuItem
        Caption = '-'
      end
      object Find1: TMenuItem
        Action = EditFind
      end
      object SearchAgain1: TMenuItem
        Action = EditSearchAgain
      end
      object Replace1: TMenuItem
        Caption = 'R&eplace...'
      end
      object GoTo1: TMenuItem
        Caption = '&Go To...'
      end
    end
    object View1: TMenuItem
      Caption = '&View'
      object Toolbars1: TMenuItem
        Caption = '&Toolbars'
        object Toolbar1: TMenuItem
          Caption = '&Toolbar'
          Checked = True
        end
        object Statusbar2: TMenuItem
          Caption = '&Statusbar'
          Checked = True
        end
      end
      object EnvironmentOptions1: TMenuItem
        Caption = '&Environment Options...'
        OnClick = EnvironmentOptions1Click
      end
    end
  end
  object ActionList: TActionList
    Images = ImageList
    Left = 64
    Top = 88
    object EditCopy1: TEditCopy
      Category = 'Edit'
      Caption = '&Copy'
      Hint = 'Copy'
      ImageIndex = 4
      ShortCut = 16451
      OnExecute = EditCopy1Execute
      OnUpdate = EditCopy1Update
    end
    object EditCut1: TEditCut
      Category = 'Edit'
      Caption = 'Cu&t'
      Hint = 'Cut'
      ImageIndex = 3
      ShortCut = 16472
      OnExecute = EditCut1Execute
      OnUpdate = EditCut1Update
    end
    object EditPaste1: TEditPaste
      Category = 'Edit'
      Caption = '&Paste'
      Hint = 'Paste'
      ImageIndex = 5
      ShortCut = 16470
      OnExecute = EditPaste1Execute
      OnUpdate = EditPaste1Update
    end
    object FileNew: TAction
      Category = 'File'
      Caption = '&New'
      Hint = 'New|'
      ImageIndex = 0
      ShortCut = 16462
      OnExecute = FileNewExecute
    end
    object FileOpen: TAction
      Category = 'File'
      Caption = '&Open'
      Hint = 'Open'
      ImageIndex = 1
      ShortCut = 16463
      OnExecute = FileOpenExecute
    end
    object FileSave: TAction
      Category = 'File'
      Caption = '&Save'
      Hint = 'Save'
      ImageIndex = 2
      ShortCut = 16467
      OnExecute = FileSaveExecute
    end
    object FileSaveAs: TAction
      Category = 'File'
      Caption = 'Save &As...'
      OnExecute = FileSaveAsExecute
    end
    object FileClose: TAction
      Category = 'File'
      Caption = '&Close'
      Hint = 'Close|'
      ImageIndex = 9
      ShortCut = 16499
      OnExecute = FileCloseExecute
    end
    object EditSelectAll: TAction
      Category = 'Edit'
      Caption = 'Select &All'
      Hint = 'Select All|'
      ShortCut = 16449
      OnExecute = EditSelectAllExecute
    end
    object EditUndo: TAction
      Category = 'Edit'
      Caption = '&Undo'
      Hint = 'Undo'
      ImageIndex = 6
      ShortCut = 16474
      OnExecute = EditUndoExecute
      OnUpdate = EditUndoUpdate
    end
    object EditRedo: TAction
      Category = 'Edit'
      Caption = '&Redo'
      Hint = 'Redo'
      ImageIndex = 7
      ShortCut = 24666
      OnExecute = EditRedoExecute
      OnUpdate = EditRedoUpdate
    end
    object EditFind: TAction
      Category = 'Edit'
      Caption = '&Find...'
      Hint = 'Find'
      ImageIndex = 8
      ShortCut = 16454
      OnExecute = EditFindExecute
      OnUpdate = EditFindUpdate
    end
    object EditSearchAgain: TAction
      Category = 'Edit'
      Caption = '&Search Again'
      ShortCut = 114
      OnExecute = EditSearchAgainExecute
      OnUpdate = EditSearchAgainUpdate
    end
  end
  object ImageList: TImageList
    Left = 176
    Top = 88
    Bitmap = {
      361800000A000000424D36180000000000003600000028000000400000003000
      0000010010000000000000180000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000F75E
      F75EF75EF75EF75EF75EF75EF75EF75EF75EF75EF75EF75EF75EF75EF75EF75E
      F75EF75EF75EF75EF75EF75EF75EF75EF75EF75EF75EF75EF75EF75EF75E0000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000F75E
      F75EF75EF75EF75EF75EF75EF75EF75EF75EF75EF75EF75EF75EF75EF75EF75E
      F75EF75EF75EF75EF75EF75EF75EF75EF75EF75EF75EF75EF75EF75EF75E0000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000F75E
      F75EF75EF75EF75EF75EF75EF75EF75EF75EF75EF75EF75EF75EF75EF75EF75E
      F75EF75EF75EF75EF75EF75EF75EF75EF75EF75EF75EF75EF75EF75EF75E0000
      FF7F000000000000000000000000000000000000FF7F00000000000000000000
      000000000000000000000000000000000000000000000000000000000000F75E
      F75EF75EF75EF75EF75EF75EF75EF75EF75EF75EF75EF75EF75EF75EF75EF75E
      F75EF75EF75EF75EF75EF75EF75EF75EF75EF75EF75EF75EF75EF75EF75E0000
      FF7F000000000000000000000000000000000000FF7F00000000000000000000
      000000000000000000000000000000000000000000000000000000000000F75E
      F75EF75EF75EF75EF75EF75EF75EF75EF75EF75EF75EF75EF75EF75EF75EF75E
      F75EF75EF75EF75EF75EF75EF75EF75EF75EF75EF75EF75EF75EF75EF75E0000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000F75E
      F75EF75EF75EF75EF75EF75EF75EF75EF75EF75EF75EF75EF75EF75EF75EF75E
      F75EF75EF75EF75EF75EF75EF75EF75EF75EF75EF75EF75EF75EF75EF75E0000
      0000FF7F000000000000000000000000FF7F0000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000F75E
      F75EF75EF75EF75EF75EF75EF75EF75EF75EF75EF75EF75EF75EF75EF75EF75E
      F75EF75EF75EF75EF75EF75EF75EF75EF75EF75EF75EF75EF75EF75EF75E0000
      0000FF7F000000000000000000000000FF7F0000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000F75E
      F75EF75EF75EF75EF75EF75EF75EF75EF75EF75EF75EF75EF75EF75EF75EF75E
      F75EF75EF75EF75EF75EF75EF75EF75EF75EF75EF75EF75EF75EF75EF75E0000
      0000FF7F000000000000000000000000FF7F0000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000FF7F
      FF7FFF7FFF7FFF7FFF7FFF7FFF7F100000000000000000000000000000000000
      0000000000000000000000000000F75EF75EF75EF75EF75EF75EF75EF75E0000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000001000
      1000100010001000100010001000100000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000FF7F00000000000000000000FF7F0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0000
      000000000000FF7F00000000000000000000FF7F000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000010001000100010001000100010001000100010000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000010001000100010001000100010001000100000000000
      000000000000000000001000FF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7F10000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000001000FF7FFF7FFF7FFF7FFF7FFF7FFF7F100000000000
      104200421042004210421000FF7F100010001000100010001000FF7F10000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000001000FF7F00000000000000000000FF7F100000000000
      004210420042104200421000FF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7F10000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000001000FF7FFF7FFF7FFF7FFF7FFF7FFF7F100000000000
      104200421042004210421000FF7F100010001000FF7F10001000100010000000
      0000000000000000000000000000000000000000104210000000000000000000
      0000000010001042000000000000000000000000000000000000000000000000
      FF7FFF7FFF7FFF7FFF7F1000FF7F00000000000000000000FF7F100000000000
      004210420042104200421000FF7FFF7FFF7FFF7FFF7F1000FF7F100000000000
      0000100010001000100010000000000000000000000010001042000000000000
      0000104210000000000000000000000010001000100010001000000000000000
      FF7F00000000000000001000FF7FFF7FFF7FFF7FFF7FFF7FFF7F100000000000
      104200421042004210421000FF7FFF7FFF7FFF7FFF7F10001000000000000000
      0000100010001000100000000000000000000000000000001000000000000000
      0000100000000000000000000000000000001000100010001000000000000000
      FF7FFF7FFF7FFF7FFF7F1000FF7F00000000FF7F100010001000100000000000
      0042104200421042004210001000100010001000100010000000000000000000
      0000100010001000000000000000000000000000000000001000000000000000
      0000100000000000000000000000000000000000100010001000000000000000
      FF7F00000000000000001000FF7FFF7FFF7FFF7F1000FF7F1000000000000000
      1042004210420042104200421042004210420042104200420000000000000000
      0000100010000000100000000000000000000000000000001000000000000000
      0000100000000000000000000000000000001000000010001000000000000000
      FF7FFF7FFF7FFF7FFF7F1000FF7FFF7FFF7FFF7F100010000000000000000000
      0042104200000000000000000000000000000000104210420000000000000000
      0000100000000000000010001042000000000000000010001042000000000000
      0000104210000000000000000000104210000000000000001000000000000000
      FF7F00000000FF7F000010001000100010001000100000000000000000000000
      1042104200001863186318631863186318630000104200420000000000000000
      0000000000000000000000001042100010001000100010420000000000000000
      0000000010421000100010001000104200000000000000000000000000000000
      FF7FFF7FFF7FFF7F0000FF7F0000000000000000000000000000000000000000
      0042104200420000E07F00000000E07F00001042004210420000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      FF7FFF7FFF7FFF7F000000000000000000000000000000000000000000000000
      00000000000000000000E07FE07F000000000000000000000000000000000000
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
      0000000000001000100000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000004200420000000000000000000000001863186300000042000000000000
      0000000010000000000010000000000010001000000000000000000000000000
      00000000FF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7F00000000000000000000
      0000004200420042004200420042004200420042000000000000000000000000
      0000004200420000000000000000000000001863186300000042000000000000
      0000000010000000000010000000100000000000100000000000000000000000
      00000000FF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7F00000000000000000000
      E07F000000420042004200420042004200420042004200000000000000000000
      0000004200420000000000000000000000001863186300000042000000000000
      0000000010000000000010000000100000000000100000000000000000000000
      00000000FF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7F00000000000000000000
      FF7FE07F00000042004200420042004200420042004200420000000000000000
      0000004200420000000000000000000000000000000000000042000000000000
      0000000000001000100010000000100000000000100000000000000000000000
      00000000FF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7F00000000000000000000
      E07FFF7FE07F0000004200420042004200420042004200420042000000000000
      0000004200420042004200420042004200420042004200420042000000000000
      0000000000000000000010000000100010001000000000000000000000000000
      00000000FF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7F00000000000000000000
      FF7FE07FFF7FE07F000000000000000000000000000000000000000000000000
      0000004200420000000000000000000000000000000000420042000000000000
      0000000000000000000010000000100000000000000000000000000000000000
      00000000FF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7F00000000000000000000
      E07FFF7FE07FFF7FE07FFF7FE07FFF7FE07F0000000000000000000000000000
      0000004200001863186318631863186318631863186300000042000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000FF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7F00000000000000000000
      FF7FE07FFF7FE07FFF7FE07FFF7FE07FFF7F0000000000000000000000000000
      0000004200001863186318631863186318631863186300000042000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000FF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7FFF7F00000000000000000000
      E07FFF7FE07F0000000000000000000000000000000000000000000000000000
      0000004200001863186318631863186318631863186300000042000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000FF7FFF7FFF7FFF7FFF7FFF7F00000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000004200001863186318631863186318631863186300000042000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000FF7FFF7FFF7FFF7FFF7FFF7F0000FF7F000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000004200001863186318631863186318631863186300000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000FF7FFF7FFF7FFF7FFF7FFF7F00000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000004200001863186318631863186318631863186300001863000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000424D
      BE010000000000003E0000002800000040000000300000000100010000000000
      800100000000000000000000020000000000000000000000FFFFFF00FFFFFFFF
      FFFFFF00FFFFFFFF0000000007C1FFFF0000000007C1FFFF8001000007C1FFFF
      010001000101F3CF400000000001F99F3E0000000201FC3FBE0100000201FE7F
      000000008003FC3F00000000C107F99F00000000C107F3CF00000000E38FFFFF
      00000000E38FFFFF00000000E38FFFFF00000000FFFFFFFF00000000FFFFFFFF
      FFFFFFFFFFFFFC00FFFFFFFFFC018000FFFFFFFFFC010000FFFFFFFFFC010000
      FFFFFFFF00010000FFE7E7FF00010001C1F3CF8300010003C3FBDFC300010003
      C7FBDFE300030003CBFBDFD300070003DCF3CF3B000F0003FE07E07F00FF0003
      FFFFFFFF01FF8007FFFFFFFF03FFF87FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFC001F3FFC007001F8001ED9FC007000F8001ED6FC0070007
      8001ED6FC00700038001F16FC00700018001FD1FC00700008001FC7FC007001F
      8001FEFFC007001F8001FC7FC007001F8001FD7FC0078FF18001F93FC00FFFF9
      8001FBBFC01FFF758001FBBFC03FFF8F8001FBBFFFFFFFFFFFFFFFFF}
  end
  object mwPasSyn1: TmwPasSyn
    DefaultFilter = 'Pascal files (*.pas,*.dpr,*.dpk,*.inc)|*.pas;*.dpr;*.dpk;*.inc'
    CommentAttri.Foreground = clGray
    CommentAttri.Style = [fsItalic]
    KeyAttri.Style = [fsBold]
    Left = 64
    Top = 136
  end
  object DcjCppSyn1: TDcjCppSyn
    DefaultFilter = 'C++ files (*.cpp,*.h,*.hpp)|*.cpp;*.h;*.hpp'
    CommentAttri.Foreground = clGray
    CommentAttri.Style = [fsItalic]
    KeyAttri.Style = [fsBold]
    SpaceAttri.Foreground = clWindow
    Left = 120
    Top = 136
  end
  object DcjPerlSyn1: TDcjPerlSyn
    DefaultFilter = 'Perl files (*.pl,*.pm,*.cgi)|*.pl;*.pm;*.cgi'
    CommentAttri.Foreground = clGray
    CommentAttri.Style = [fsItalic]
    KeyAttri.Style = [fsBold]
    PragmaAttri.Style = [fsBold]
    SpaceAttri.Foreground = clWindow
    VariableAttri.Style = [fsBold]
    Left = 176
    Top = 136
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
    Left = 232
    Top = 136
  end
  object cbHPSyn1: TcbHPSyn
    DefaultFilter = 'HP48 files (*.s,*.sou,*.a,*.hp)|*.S;*.SOU;*.A;*.HP'
    AsmKey.Style = [fsBold]
    AsmComment.Foreground = clGray
    sAsmKey.Style = [fsBold]
    sAsmComment.Foreground = clGray
    RplKey.Style = [fsBold]
    RplComment.Foreground = clGray
    BaseRange = rsRpl
    Left = 64
    Top = 184
  end
  object DcjJavaSyn1: TDcjJavaSyn
    DefaultFilter = 'Java files (*.java)|*.java'
    CommentAttri.Foreground = clGray
    CommentAttri.Style = [fsItalic]
    DocumentAttri.Style = [fsItalic]
    KeyAttri.Style = [fsBold]
    SpaceAttri.Foreground = clWindow
    Left = 120
    Top = 184
  end
  object cwCACSyn1: TcwCACSyn
    DefaultFilter = 'CA-Clipper files (*.prg, *.ch, *.inc)|*.prg;*.ch;*.inc'
    CommentAttri.Foreground = clGray
    CommentAttri.Style = [fsItalic]
    KeyAttri.Style = [fsBold]
    Left = 176
    Top = 184
  end
  object wmSQLSyn1: TwmSQLSyn
    DefaultFilter = 'SQL files (*.sql)|*.sql'
    CommentAttri.Foreground = clGray
    CommentAttri.Style = [fsItalic]
    KeyAttri.Style = [fsBold]
    Left = 232
    Top = 184
  end
  object siTCLTKSyn1: TsiTCLTKSyn
    DefaultFilter = 'Tcl/Tk files (*.tcl)|*.tcl'
    CommentAttri.Foreground = clGray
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
    Left = 64
    Top = 232
  end
  object hkHTMLSyn1: ThkHTMLSyn
    DefaultFilter = 'HTML Document (*.htm,*.html)|*.htm;*.html'
    AndAttri.Foreground = clLime
    AndAttri.Style = [fsBold]
    ASPAttri.Background = clYellow
    ASPAttri.Foreground = clBlack
    CommentAttri.Foreground = clGray
    IdentifierAttri.Style = [fsBold]
    KeyAttri.Foreground = 16711808
    KeyAttri.Style = [fsBold]
    SymbolAttri.Style = [fsBold]
    UndefKeyAttri.Foreground = clRed
    UndefKeyAttri.Style = [fsBold]
    ValueAttri.Foreground = 16744448
    Left = 120
    Top = 232
  end
  object hkAWKSyn1: ThkAWKSyn
    DefaultFilter = 'AWK Script (*.awk)|*.awk'
    CommentAttri.Foreground = clGray
    InterFuncAttri.Foreground = 4227200
    InterFuncAttri.Style = [fsBold]
    KeyAttri.Foreground = 16711808
    KeyAttri.Style = [fsBold]
    SymbolAttri.Style = [fsBold]
    SysVarAttri.Foreground = 33023
    SysVarAttri.Style = [fsBold]
    StringAttri.Foreground = clTeal
    Left = 176
    Top = 232
  end
  object lbVbsSyn1: TlbVbsSyn
    DefaultFilter = 'VBScript files (*.vbs)|*.vbs'
    CommentAttri.Foreground = clGray
    CommentAttri.Style = [fsItalic]
    KeyAttri.Style = [fsBold]
    Left = 232
    Top = 232
  end
  object odPySyn1: TodPySyn
    DefaultFilter = 'Python files (*.py)|*.py'
    CommentAttri.Foreground = clGray
    CommentAttri.Style = [fsItalic]
    KeyAttri.Style = [fsBold]
    NumberAttri.Foreground = clBlue
    StringAttri.Foreground = clBlue
    Left = 64
    Top = 280
  end
  object odPythonBehaviour1: TodPythonBehaviour
    Left = 376
    Top = 192
  end
  object mkGalaxySyn1: TmkGalaxySyn
    DefaultFilter = 'Galaxy files (*.gtv,*.galrep,*.txt)|*.gtv;*.galrep;*.txt'
    CommentAttri.Foreground = clGray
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
    Left = 120
    Top = 280
  end
  object mwRtfExport1: TmwRtfExport
    Title = '(Untitled)'
    UseBackGround = False
    Left = 376
    Top = 136
  end
  object mwHtmlExport1: TmwHtmlExport
    Title = '(Untitled)'
    Left = 448
    Top = 136
  end
  object dmDfmSyn1: TdmDfmSyn
    DefaultFilter = 'Delphi/C++ Builder Form Files (*.dfm)|*.dfm'
    CommentAttri.Foreground = clGray
    CommentAttri.Style = [fsItalic]
    KeyAttri.Style = [fsBold]
    Left = 176
    Top = 280
  end
  object dmBatSyn1: TdmBatSyn
    DefaultFilter = 'MS-DOS Batch Files (*.bat)|*.bat'
    CommentAttri.Foreground = clGray
    CommentAttri.Style = [fsItalic]
    KeyAttri.Style = [fsBold]
    Left = 232
    Top = 280
  end
  object nhAsmSyn1: TnhAsmSyn
    DefaultFilter = 'x86 Assembly Files (*.asm)|*.ASM'
    CommentAttri.Foreground = clGray
    CommentAttri.Style = [fsItalic]
    KeyAttri.Style = [fsBold]
    Left = 64
    Top = 328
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
    CommentAttri.Foreground = clGray
    CommentAttri.Style = [fsBold]
    FunctionAttri.Foreground = clBlack
    FunctionAttri.Style = [fsItalic]
    VariableAttri.Foreground = clBlack
    VariableAttri.Style = [fsBold, fsItalic]
    SpecialAttri.Foreground = clBlack
    SpecialAttri.Style = [fsItalic]
    Left = 120
    Top = 328
  end
  object wmPHPSyn1: TwmPHPSyn
    DefaultFilter = 
      'PHP files (*.php,*.php3,*.phtml,*.inc)|*.php;*.php3;*.phtml;*.in' +
      'c'
    CommentAttri.Foreground = clGray
    CommentAttri.Style = [fsItalic]
    KeyAttri.Style = [fsBold]
    Left = 176
    Top = 328
  end
  object OpenDialog: TOpenDialog
    Options = [ofHideReadOnly, ofAllowMultiSelect, ofEnableSizing]
    Left = 376
    Top = 80
  end
  object SaveDialog: TSaveDialog
    Left = 440
    Top = 80
  end
  object EditorPopup: TPopupMenu
    Images = ImageList
    Left = 232
    Top = 88
    object Close2: TMenuItem
      Action = FileClose
    end
    object N7: TMenuItem
      Caption = '-'
    end
    object Cut2: TMenuItem
      Action = EditCut1
    end
    object Copy2: TMenuItem
      Action = EditCopy1
    end
    object Paste2: TMenuItem
      Action = EditPaste1
    end
    object SelectAll2: TMenuItem
      Action = EditSelectAll
    end
  end
  object PrinterSetupDialog: TPrinterSetupDialog
    Left = 528
    Top = 80
  end
  object wmMultiSyn1: TwmMultiSyn
    Schemes = <>
    Left = 232
    Top = 328
  end
end
