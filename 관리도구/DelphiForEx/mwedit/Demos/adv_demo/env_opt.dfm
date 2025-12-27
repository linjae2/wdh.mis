object frmEnvOpts: TfrmEnvOpts
  Left = 357
  Top = 125
  BorderStyle = bsDialog
  Caption = 'Environment Options'
  ClientHeight = 311
  ClientWidth = 441
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object PageControl1: TPageControl
    Left = 8
    Top = 8
    Width = 425
    Height = 265
    ActivePage = TabSheet1
    TabOrder = 2
    object tsEditor: TTabSheet
      Caption = 'Editor'
      object GroupBox2: TGroupBox
        Left = 8
        Top = 8
        Width = 401
        Height = 89
        Caption = ' Editor Options: '
        TabOrder = 0
        object cbAutoIndent: TCheckBox
          Left = 8
          Top = 16
          Width = 129
          Height = 17
          Caption = 'Auto Indent'
          TabOrder = 0
        end
        object cbDragDropEditing: TCheckBox
          Left = 8
          Top = 32
          Width = 129
          Height = 17
          Caption = 'Drag && Drop Editing'
          TabOrder = 1
        end
        object cbDropFiles: TCheckBox
          Left = 8
          Top = 48
          Width = 129
          Height = 17
          Caption = 'Allow Drop Files'
          TabOrder = 2
        end
        object cbHalfPageScroll: TCheckBox
          Left = 8
          Top = 64
          Width = 129
          Height = 17
          Caption = 'Half Page Scroll'
          TabOrder = 3
        end
        object cbScrollPastEol: TCheckBox
          Left = 216
          Top = 16
          Width = 137
          Height = 17
          Caption = 'Scroll Past End Of Line'
          TabOrder = 4
        end
        object cbTabsToSpaces: TCheckBox
          Left = 216
          Top = 32
          Width = 137
          Height = 17
          Caption = 'Convert Tabs to Spaces'
          TabOrder = 5
        end
        object cbSmartTabs: TCheckBox
          Left = 216
          Top = 48
          Width = 137
          Height = 17
          Caption = 'Smart Tabs'
          TabOrder = 6
        end
      end
      object GroupBox3: TGroupBox
        Left = 8
        Top = 104
        Width = 401
        Height = 57
        Caption = ' Gutter Options: '
        TabOrder = 1
        object Label3: TLabel
          Left = 257
          Top = 20
          Width = 63
          Height = 13
          Alignment = taRightJustify
          Caption = 'Gutter Width:'
          FocusControl = cbxGutterSize
        end
        object cbGutterVisible: TCheckBox
          Left = 8
          Top = 16
          Width = 121
          Height = 17
          Caption = 'Gutter Visible'
          TabOrder = 0
        end
        object cbxGutterSize: TComboBox
          Left = 328
          Top = 16
          Width = 65
          Height = 21
          ItemHeight = 13
          Items.Strings = (
            '30')
          TabOrder = 1
          Text = '30'
        end
        object cbShowLineNumbers: TCheckBox
          Left = 8
          Top = 32
          Width = 121
          Height = 17
          Caption = 'Show Line Numbers'
          TabOrder = 2
        end
      end
    end
    object TabSheet1: TTabSheet
      Caption = 'Colour'
      ImageIndex = 1
      object Label1: TLabel
        Left = 8
        Top = 8
        Width = 51
        Height = 13
        Caption = '&Language:'
        FocusControl = lbLanguage
      end
      object Label2: TLabel
        Left = 184
        Top = 8
        Width = 41
        Height = 13
        Caption = '&Element:'
        FocusControl = lbElement
      end
      object lbLanguage: TListBox
        Left = 8
        Top = 24
        Width = 169
        Height = 201
        ItemHeight = 13
        TabOrder = 0
        OnClick = lbLanguageClick
      end
      object GroupBox1: TGroupBox
        Left = 184
        Top = 104
        Width = 225
        Height = 121
        Caption = ' Settings: '
        TabOrder = 1
        object ColorGrid: TColorGrid
          Left = 8
          Top = 16
          Width = 100
          Height = 100
          TabOrder = 0
          OnChange = ElementChange
        end
        object cbBold: TCheckBox
          Left = 120
          Top = 16
          Width = 97
          Height = 17
          Caption = '&Bold'
          TabOrder = 1
          OnClick = ElementChange
        end
        object cbItalic: TCheckBox
          Left = 120
          Top = 32
          Width = 97
          Height = 17
          Caption = '&Italic'
          TabOrder = 2
          OnClick = ElementChange
        end
        object cbUnderline: TCheckBox
          Left = 120
          Top = 48
          Width = 97
          Height = 17
          Caption = '&Underline'
          TabOrder = 3
          OnClick = ElementChange
        end
        object cbStrikeOut: TCheckBox
          Left = 120
          Top = 64
          Width = 97
          Height = 17
          Caption = '&Strike Out'
          TabOrder = 4
          OnClick = ElementChange
        end
      end
      object lbElement: TListBox
        Left = 184
        Top = 24
        Width = 225
        Height = 73
        ItemHeight = 13
        TabOrder = 2
        OnClick = lbElementClick
      end
    end
  end
  object btnOk: TButton
    Left = 275
    Top = 280
    Width = 75
    Height = 25
    Caption = 'OK'
    Default = True
    ModalResult = 1
    TabOrder = 0
    OnClick = btnOkClick
  end
  object btnCancel: TButton
    Left = 358
    Top = 280
    Width = 75
    Height = 25
    Cancel = True
    Caption = 'Cancel'
    ModalResult = 2
    TabOrder = 1
  end
  object mwPasSyn1: TmwPasSyn
    DefaultFilter = 'Pascal files (*.pas,*.dpr,*.dpk,*.inc)|*.pas;*.dpr;*.dpk;*.inc'
    CommentAttri.Foreground = clGray
    CommentAttri.Style = [fsItalic]
    KeyAttri.Style = [fsBold]
    Left = 472
    Top = 8
  end
  object DcjCppSyn1: TDcjCppSyn
    DefaultFilter = 'C++ files (*.cpp,*.h,*.hpp)|*.cpp;*.h;*.hpp'
    CommentAttri.Foreground = clGray
    CommentAttri.Style = [fsItalic]
    KeyAttri.Style = [fsBold]
    SpaceAttri.Foreground = clWindow
    Left = 528
    Top = 8
  end
  object DcjPerlSyn1: TDcjPerlSyn
    DefaultFilter = 'Perl files (*.pl,*.pm,*.cgi)|*.pl;*.pm;*.cgi'
    CommentAttri.Foreground = clGray
    CommentAttri.Style = [fsItalic]
    KeyAttri.Style = [fsBold]
    PragmaAttri.Style = [fsBold]
    SpaceAttri.Foreground = clWindow
    VariableAttri.Style = [fsBold]
    Left = 584
    Top = 8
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
    Left = 640
    Top = 8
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
    Left = 472
    Top = 56
  end
  object DcjJavaSyn1: TDcjJavaSyn
    DefaultFilter = 'Java files (*.java)|*.java'
    CommentAttri.Foreground = clGray
    CommentAttri.Style = [fsItalic]
    DocumentAttri.Style = [fsItalic]
    KeyAttri.Style = [fsBold]
    SpaceAttri.Foreground = clWindow
    Left = 528
    Top = 56
  end
  object cwCACSyn1: TcwCACSyn
    DefaultFilter = 'CA-Clipper files (*.prg, *.ch, *.inc)|*.prg;*.ch;*.inc'
    CommentAttri.Foreground = clGray
    CommentAttri.Style = [fsItalic]
    KeyAttri.Style = [fsBold]
    Left = 584
    Top = 56
  end
  object wmSQLSyn1: TwmSQLSyn
    DefaultFilter = 'SQL files (*.sql)|*.sql'
    CommentAttri.Foreground = clGray
    CommentAttri.Style = [fsItalic]
    KeyAttri.Style = [fsBold]
    Left = 640
    Top = 56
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
    Left = 472
    Top = 104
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
    Left = 528
    Top = 104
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
    Left = 584
    Top = 104
  end
  object lbVbsSyn1: TlbVbsSyn
    DefaultFilter = 'VBScript files (*.vbs)|*.vbs'
    CommentAttri.Foreground = clGray
    CommentAttri.Style = [fsItalic]
    KeyAttri.Style = [fsBold]
    Left = 640
    Top = 104
  end
  object odPySyn1: TodPySyn
    DefaultFilter = 'Python files (*.py)|*.py'
    CommentAttri.Foreground = clGray
    CommentAttri.Style = [fsItalic]
    KeyAttri.Style = [fsBold]
    NumberAttri.Foreground = clBlue
    StringAttri.Foreground = clBlue
    Left = 472
    Top = 152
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
    Left = 528
    Top = 152
  end
  object dmDfmSyn1: TdmDfmSyn
    DefaultFilter = 'Delphi/C++ Builder Form Files (*.dfm)|*.dfm'
    CommentAttri.Foreground = clGray
    CommentAttri.Style = [fsItalic]
    KeyAttri.Style = [fsBold]
    Left = 584
    Top = 152
  end
  object dmBatSyn1: TdmBatSyn
    DefaultFilter = 'MS-DOS Batch Files (*.bat)|*.bat'
    CommentAttri.Foreground = clGray
    CommentAttri.Style = [fsItalic]
    KeyAttri.Style = [fsBold]
    Left = 640
    Top = 152
  end
  object nhAsmSyn1: TnhAsmSyn
    DefaultFilter = 'x86 Assembly Files (*.asm)|*.ASM'
    CommentAttri.Foreground = clGray
    CommentAttri.Style = [fsItalic]
    KeyAttri.Style = [fsBold]
    Left = 472
    Top = 200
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
    Left = 528
    Top = 200
  end
  object wmPHPSyn1: TwmPHPSyn
    DefaultFilter = 
      'PHP files (*.php,*.php3,*.phtml,*.inc)|*.php;*.php3;*.phtml;*.in' +
      'c'
    CommentAttri.Foreground = clGray
    CommentAttri.Style = [fsItalic]
    KeyAttri.Style = [fsBold]
    Left = 584
    Top = 200
  end
  object wmMultiSyn1: TwmMultiSyn
    Schemes = <>
    Left = 640
    Top = 196
  end
end
