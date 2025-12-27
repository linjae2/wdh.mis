object ViewForm: TViewForm
  Left = 286
  Top = 156
  Width = 696
  Height = 479
  Caption = 'ViewForm'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -10
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  FormStyle = fsMDIChild
  Icon.Data = {
    0000010001002020100000000000E80200001600000028000000200000004000
    0000010004000000000080020000000000000000000000000000000000000000
    0000000080000080000000808000800000008000800080800000C0C0C0008080
    80000000FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF000000
    0000000000000000000000000000000000000000000000000000000000000888
    8888888888888888888888888888000000000000000000000000000000080F88
    88888888888888888888888888080F7F7F7F7F7F7F7F7F7F7F7F7F7F78080FF7
    F7F788888888888888F7F7F7F8080F7F7F70000000000000087F7F7F78080FF7
    F7F0FFFFFFFFFFFF08F7F7F7F8080F7F7F70FFFFFFFFFFFF087F7F7F78080FF7
    F000FFFFFFFFFFFF08F7F7F7F8080F7F70F0FFFFFFFFFFFF087F7F7F78080FF7
    F0F0FFFFFFFFFFFF08F7F7F7F8080F7000F0CCCCCC070707087F7F7F78080FF0
    F0F000000000000007F7F7F7F8080F70F0FFFFFFFFFFFF087F7F7F7F78080FF0
    F0CCCCCC07070708F7F7F7F7F8080F70F00000000000000F7F7F7F7F78080FF0
    FFFFFFFFFFFF08F7F7F7F7F7F8080F70CCCCCC070707087F7F7F7F7F78080FF0
    00000000000007F7F7F7F7F7F8080FFFFFFFFFFFFFFFFFFFFFFFFFFFFF080000
    00000000000000000000000000080F7F7F7F7F7F7F7F7F7F7F7F7F7F7F080F00
    07F000F70007F7F7F7F7F7F7F7080FFFFFFFFFFFFFFFFFFFFFFFFFFFFF080000
    00000000000000000000000000080CCCCCCCCCCCCCCCCCCCCCCC070707080000
    0000000000000000000000000000000000000000000000000000000000000000
    000000000000000000000000000000000000000000000000000000000000FFFF
    FFFFFFFFFFFF8000000000000000000000000000000000000000000000000000
    0000000000000000000000000000000000000000000000000000000000000000
    0000000000000000000000000000000000000000000000000000000000000000
    000000000000000000000000000000000001FFFFFFFFFFFFFFFFFFFFFFFF}
  OldCreateOrder = True
  Position = poDefault
  Visible = True
  WindowState = wsMaximized
  OnActivate = FormActivate
  OnClose = FormClose
  OnDestroy = FormDestroy
  OnDeactivate = FormDeactivate
  PixelsPerInch = 96
  TextHeight = 13
  object StatusBar1: TStatusBar
    Left = 0
    Top = 437
    Width = 688
    Height = 15
    Panels = <
      item
        Width = 80
      end
      item
        Width = 80
      end
      item
        Width = 50
      end>
  end
  object PageControl1: TPageControl
    Left = 0
    Top = 0
    Width = 688
    Height = 437
    ActivePage = TabSheet1
    Align = alClient
    TabOrder = 1
    OnChange = PageControl1Change
    object TabSheet1: TTabSheet
      Caption = '[None]'
      OnShow = TabSheet1Show
      object Memo1: TmwCustomEdit
        Left = 0
        Top = 0
        Width = 680
        Height = 409
        Cursor = crIBeam
        Align = alClient
        ParentColor = False
        ParentFont = False
        PopupMenu = PopupMenu1
        TabOrder = 0
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -15
        Font.Name = 'Courier New'
        Font.Style = []
        HighLighter = mwPasSyn1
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
          end>
        Lines.Strings = (
          '')
        MaxUndo = 10
        ReadOnly = False
        WantTabs = True
        OnClick = Memo1Click
        OnKeyUp = Memo1KeyUp
        OnChange = Memo1Change
      end
    end
  end
  object FindDialog1: TFindDialog
    Left = 427
    Top = 207
  end
  object PopupMenu1: TPopupMenu
    Images = MainForm.ImageList1
    Left = 181
    Top = 94
    object ClosepageItem: TMenuItem
      Caption = 'Close page'
      OnClick = ClosepageItemClick
    end
    object Openneweditwindow1: TMenuItem
      Caption = 'New edit window'
      OnClick = Openneweditwindow1Click
    end
    object N1: TMenuItem
      Caption = '-'
    end
    object Formatpage1: TMenuItem
      Caption = 'Format page'
      OnClick = Formatpage1Click
    end
  end
  object mwPasSyn1: TmwPasSyn
    DefaultFilter = 'Pascal files (*.pas,*.inc)|*.PAS;*.INC'
    AsmAttri.Background = clWindow
    AsmAttri.Foreground = clOlive
    AsmAttri.Style = [fsBold]
    CommentAttri.Background = clWindow
    CommentAttri.Foreground = clGreen
    CommentAttri.Style = [fsItalic]
    IdentifierAttri.Background = clWindow
    IdentifierAttri.Foreground = clWindowText
    KeyAttri.Background = clWindow
    KeyAttri.Foreground = clWindowText
    KeyAttri.Style = [fsBold]
    NumberAttri.Background = clWindow
    NumberAttri.Foreground = clRed
    SpaceAttri.Background = clWindow
    SpaceAttri.Foreground = clWindowText
    StringAttri.Background = clWindow
    StringAttri.Foreground = clPurple
    SymbolAttri.Background = clWindow
    SymbolAttri.Foreground = clWindowText
    Left = 117
    Top = 108
  end
end
