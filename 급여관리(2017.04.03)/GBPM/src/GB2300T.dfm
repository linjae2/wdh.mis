object GB2300S: TGB2300S
  Left = 408
  Top = 159
  BorderStyle = bsSingle
  Caption = 'GB2300S-'#44553#50668'DATA '#44060#51064#48324' '#44552#50529' '#48320#44221
  ClientHeight = 517
  ClientWidth = 575
  Color = clBtnFace
  Font.Charset = HANGEUL_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = #44404#47548#52404
  Font.Style = []
  FormStyle = fsMDIChild
  KeyPreview = True
  OldCreateOrder = True
  Position = poScreenCenter
  Visible = True
  OnClose = FormClose
  OnCloseQuery = FormCloseQuery
  OnCreate = FormCreate
  OnKeyDown = FormKeyDown
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object stgd_Data: TAdvStringGrid
    Left = 0
    Top = 185
    Width = 575
    Height = 271
    Cursor = crDefault
    Align = alClient
    ColCount = 10
    DefaultRowHeight = 21
    DefaultDrawing = False
    FixedCols = 1
    RowCount = 5
    FixedRows = 1
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = []
    GridLineWidth = 1
    Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRangeSelect, goDrawFocusSelected]
    ParentFont = False
    TabOrder = 5
    OnDrawCell = stgd_DataDrawCell
    GridLineColor = clSilver
    ActiveCellShow = False
    ActiveCellFont.Charset = DEFAULT_CHARSET
    ActiveCellFont.Color = clWindowText
    ActiveCellFont.Height = -11
    ActiveCellFont.Name = 'MS Sans Serif'
    ActiveCellFont.Style = [fsBold]
    ActiveCellColor = clGray
    Bands.PrimaryColor = clInfoBk
    Bands.PrimaryLength = 1
    Bands.SecondaryColor = clWindow
    Bands.SecondaryLength = 1
    Bands.Print = False
    AutoNumAlign = True
    AutoSize = True
    VAlignment = vtaTop
    EnhTextSize = False
    EnhRowColMove = True
    SizeWithForm = False
    Multilinecells = False
    OnGetAlignment = stgd_DataGetAlignment
    OnCanEditCell = stgd_DataCanEditCell
    OnCellValidate = stgd_DataCellValidate
    OnCheckBoxClick = stgd_DataCheckBoxClick
    DragDropSettings.OleAcceptFiles = True
    DragDropSettings.OleAcceptText = True
    SortSettings.AutoColumnMerge = False
    SortSettings.Column = 0
    SortSettings.Show = False
    SortSettings.IndexShow = False
    SortSettings.IndexColor = clYellow
    SortSettings.Full = True
    SortSettings.SingleColumn = False
    SortSettings.IgnoreBlanks = False
    SortSettings.BlankPos = blFirst
    SortSettings.AutoFormat = True
    SortSettings.Direction = sdAscending
    SortSettings.InitSortDirection = sdAscending
    SortSettings.FixedCols = False
    SortSettings.NormalCellsOnly = False
    SortSettings.Row = 0
    SortSettings.UndoSort = False
    FloatingFooter.Color = clBtnFace
    FloatingFooter.Column = 0
    FloatingFooter.FooterStyle = fsFixedLastRow
    FloatingFooter.Visible = False
    ControlLook.Color = clBlack
    ControlLook.CheckSize = 15
    ControlLook.RadioSize = 10
    ControlLook.ControlStyle = csWinXP
    ControlLook.DropDownAlwaysVisible = False
    ControlLook.FlatButton = False
    ControlLook.ProgressMarginX = 2
    ControlLook.ProgressMarginY = 2
    ControlLook.ProgressXP = False
    EnableBlink = False
    EnableHTML = True
    EnableWheel = True
    Flat = False
    Look = glXP
    HintColor = clInfoBk
    SelectionColor = 15387318
    SelectionTextColor = clBlack
    SelectionRectangle = False
    SelectionResizer = False
    SelectionRTFKeep = False
    HintShowCells = False
    HintShowLargeText = False
    HintShowSizing = False
    PrintSettings.FooterSize = 0
    PrintSettings.HeaderSize = 0
    PrintSettings.Time = ppNone
    PrintSettings.Date = ppNone
    PrintSettings.DateFormat = 'dd/mm/yyyy'
    PrintSettings.PageNr = ppNone
    PrintSettings.Title = ppNone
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
    PrintSettings.Borders = pbSingle
    PrintSettings.BorderStyle = psSolid
    PrintSettings.Centered = True
    PrintSettings.RepeatFixedRows = False
    PrintSettings.RepeatFixedCols = False
    PrintSettings.LeftSize = 0
    PrintSettings.RightSize = 0
    PrintSettings.ColumnSpacing = 0
    PrintSettings.RowSpacing = 0
    PrintSettings.TitleSpacing = 0
    PrintSettings.Orientation = poPortrait
    PrintSettings.PageNumberOffset = 0
    PrintSettings.MaxPagesOffset = 0
    PrintSettings.FixedWidth = 0
    PrintSettings.FixedHeight = 0
    PrintSettings.UseFixedHeight = False
    PrintSettings.UseFixedWidth = False
    PrintSettings.FitToPage = fpNever
    PrintSettings.PageNumSep = '/'
    PrintSettings.NoAutoSize = False
    PrintSettings.NoAutoSizeRow = False
    PrintSettings.PrintGraphics = False
    PrintSettings.UseDisplayFont = True
    HTMLSettings.Width = 100
    HTMLSettings.XHTML = False
    Navigation.AdvanceDirection = adLeftRight
    Navigation.InsertPosition = pInsertBefore
    Navigation.HomeEndKey = heFirstLastColumn
    Navigation.TabToNextAtEnd = False
    Navigation.TabAdvanceDirection = adLeftRight
    ColumnSize.Location = clRegistry
    CellNode.Color = clSilver
    CellNode.ExpandOne = False
    CellNode.NodeColor = clBlack
    CellNode.NodeIndent = 12
    CellNode.ShowTree = True
    MaxEditLength = 0
    Grouping.HeaderColor = clNone
    Grouping.HeaderColorTo = clNone
    Grouping.HeaderTextColor = clNone
    Grouping.MergeHeader = False
    Grouping.MergeSummary = False
    Grouping.Summary = False
    Grouping.SummaryColor = clNone
    Grouping.SummaryColorTo = clNone
    Grouping.SummaryTextColor = clNone
    IntelliPan = ipVertical
    URLColor = clBlue
    URLShow = False
    URLFull = False
    URLEdit = False
    ScrollType = ssNormal
    ScrollColor = clNone
    ScrollWidth = 16
    ScrollSynch = False
    ScrollProportional = False
    ScrollHints = shNone
    OemConvert = False
    FixedFooters = 0
    FixedRightCols = 0
    FixedColWidth = 25
    FixedRowHeight = 21
    FixedFont.Charset = DEFAULT_CHARSET
    FixedFont.Color = clWindowText
    FixedFont.Height = -11
    FixedFont.Name = 'Tahoma'
    FixedFont.Style = [fsBold]
    FixedAsButtons = False
    FloatFormat = '%.2f'
    IntegralHeight = False
    WordWrap = True
    Lookup = False
    LookupCaseSensitive = False
    LookupHistory = False
    BackGround.Top = 0
    BackGround.Left = 0
    BackGround.Display = bdTile
    BackGround.Cells = bcNormal
    Filter = <>
    ColWidths = (
      25
      20
      20
      20
      20
      20
      20
      20
      64
      64)
  end
  object Panel1: TPanel
    Left = 0
    Top = 456
    Width = 575
    Height = 42
    Align = alBottom
    BevelInner = bvLowered
    TabOrder = 1
    object bbt_Exit: TBitBtn
      Left = 456
      Top = 7
      Width = 100
      Height = 30
      Caption = #51333#47308'(&X)'
      TabOrder = 0
      OnClick = bbt_ExitClick
      Glyph.Data = {
        6E040000424D6E04000000000000360000002800000013000000120000000100
        18000000000038040000CE0E0000D80E00000000000000000000BFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFBF
        BFBFFFFFFFBFBFBFFFFFFFFFFFFFBFBFBFFFFFFF000000000000FFFFFFBFBFBF
        FFFFFFBFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBFFFFFFFBFBFBFFFFFFFFFFF
        FFBFBFBFFFFFFFBFBFBFFFFFFFFFFFFF000000FFFF00000000FFFFFFFFFFFFBF
        BFBFBFBFBFBFBFBFBFBFBF000000BFBFBFFFFFFFBFBFBFFFFFFFBFBFBFFFFFFF
        FFFFFFBFBFBFFFFFFFBFBFBF000000FFFF007F7F00000000BFBFBFFFFFFFFFFF
        FFBFBFBFBFBFBF000000BFBFBF000000000000000000000000000000000000FF
        FFFFFFFFFFBFBFBF000000FFFF007F7F007F7F00000000000000000000BFBFBF
        BFBFBF000000BFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFBF
        BFFFFFFF000000FFFF007F7F007F7F00000000BFBFBFFFFFFFBFBFBFBFBFBF00
        0000BFBFBFFFFFFFFFFFFFFFFFFFFFFFFF000000BFBFBF7F7F7F7F7F7F7F7F7F
        000000FFFF007F7F007F7F00000000BFBFBFFFFFFFBFBFBFBFBFBF000000BFBF
        BFFFFFFFFFFFFFFFFFFFFFFFFF0000000000007F7F7F7F7F7F7F7F7F000000FF
        FF007F7F007F7F00000000BFBFBFFFFFFFBFBFBFBFBFBF000000BFBFBFFFFFFF
        FFFFFFBFBFBFBFBFBF0000007F7F000000007F7F7F7F7F7F000000FFFF007F7F
        7F7F7F00000000BFBFBFFFFFFFBFBFBFBFBFBF000000BFBFBFFFFFFF00000000
        0000000000000000FFFF007F7F000000007F7F7F000000FFFF000000007F7F00
        000000BFBFBFFFFFFFBFBFBFBFBFBF000000BFBFBF000000FFFF00FFFF00FFFF
        00FFFF00FFFF00FFFF007F7F00000000000000FFFF007F7F007F7F00000000BF
        BFBFFFFFFFBFBFBFBFBFBF000000BFBFBF000000FFFF00FFFF00FFFF00FFFF00
        FFFF00FFFF007F7F007F7F7F000000FFFF007F7F007F7F00000000BFBFBFFFFF
        FFBFBFBFBFBFBF000000BFBFBFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFF007F
        7F007F7F7F7F7F7F000000FFFF007F7F007F7F00000000BFBFBFFFFFFFBFBFBF
        BFBFBF000000BFBFBFFFFFFFFFFFFFFFFFFFFFFFFF0000007F7F007F7F7F7F7F
        7F7F7F7F000000FFFF007F7F007F7F00000000BFBFBFFFFFFFBFBFBFBFBFBF00
        0000BFBFBFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFFFF7F7F7F7F7F7F7F7F7F
        7F7F7F000000FFFF007F7F00000000BFBFBFFFFFFFBFBFBFBFBFBF000000BFBF
        BFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF7F7F7F7F7F7F7F7F7F7F7F7F7F
        7F7F000000FFFF00000000BFBFBFFFFFFFBFBFBFBFBFBF000000BFBFBFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0000000000000000000000000000000000
        00000000000000FFFFFFFFFFFFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000}
    end
    object bbt_Cancel: TBitBtn
      Left = 252
      Top = 7
      Width = 95
      Height = 30
      Caption = #52712#49548'(&R)'
      TabOrder = 1
      OnClick = bbt_CancelClick
      Kind = bkRetry
    end
    object bbt_Save: TBitBtn
      Left = 348
      Top = 7
      Width = 95
      Height = 30
      Caption = #51200#51109'(&S)'
      TabOrder = 2
      OnClick = bbt_SaveClick
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000130B0000130B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333330070
        7700333333337777777733333333008088003333333377F73377333333330088
        88003333333377FFFF7733333333000000003FFFFFFF77777777000000000000
        000077777777777777770FFFFFFF0FFFFFF07F3333337F3333370FFFFFFF0FFF
        FFF07F3FF3FF7FFFFFF70F00F0080CCC9CC07F773773777777770FFFFFFFF039
        99337F3FFFF3F7F777F30F0000F0F09999937F7777373777777F0FFFFFFFF999
        99997F3FF3FFF77777770F00F000003999337F773777773777F30FFFF0FF0339
        99337F3FF7F3733777F30F08F0F0337999337F7737F73F7777330FFFF0039999
        93337FFFF7737777733300000033333333337777773333333333}
      NumGlyphs = 2
    end
    object bbt_Insert: TBitBtn
      Left = 7
      Top = 7
      Width = 124
      Height = 30
      Caption = #50900#48324#44553#50668#51077#47141'(&I)'
      Enabled = False
      ModalResult = 4
      TabOrder = 3
      OnClick = bbt_InsertClick
      Glyph.Data = {
        6E040000424D6E04000000000000360000002800000013000000120000000100
        18000000000038040000CE0E0000C40E00000000000000000000BFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBF7F
        7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F
        7F7F7FBFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000BF
        BFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000BFBFBFBFBF
        BFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000BFBFBFBFBFBFBFBFBF
        BFBFBF000000BFBFBFBFBFBFBFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000BFBFBFBFBFBFBFBFBFBFBFBF00
        0000BFBFBFBFBFBFBFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFF000000BFBFBFBFBFBFBFBFBFBFBFBF000000BFBF
        BFBFBFBFBFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFF000000BFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBF
        BFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFF000000BFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        000000BFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000BF
        BFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000BFBFBFBFBF
        BFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000BFBFBFBFBFBFBFBFBF
        BFBFBF000000BFBFBFBFBFBFBFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000BFBFBFBFBFBFBFBFBFBFBFBF00
        0000BFBFBFBFBFBFBFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFF000000FFFFFF7F7F7FBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000BFBF
        BFBFBFBFBFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF00
        00007F7F7FBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBF
        BFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000BFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000}
      NumGlyphs = 2
    end
    object bbt_Delete: TBitBtn
      Left = 139
      Top = 7
      Width = 95
      Height = 30
      Caption = #49325#51228'(&D)'
      ModalResult = 4
      TabOrder = 4
      OnClick = bbt_DeleteClick
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000130B0000130B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
        3333333333333333FF3333333333333003333333333333377F33333333333307
        733333FFF333337773333C003333307733333777FF333777FFFFC0CC03330770
        000077777FF377777777C033C03077FFFFF077FF77F777FFFFF7CC00000F7777
        777077777777777777773CCCCC00000000003777777777777777333330030FFF
        FFF03333F77F7F3FF3F7333C0C030F00F0F03337777F7F77373733C03C030FFF
        FFF03377F77F7F3F333733C03C030F0FFFF03377F7737F733FF733C000330FFF
        0000337777F37F3F7777333CCC330F0F0FF0333777337F737F37333333330FFF
        0F03333333337FFF7F7333333333000000333333333377777733}
      NumGlyphs = 2
    end
  end
  object Pnl_Progress: TPanel
    Left = 157
    Top = 261
    Width = 291
    Height = 61
    BevelInner = bvLowered
    BevelWidth = 2
    TabOrder = 2
    Visible = False
    object Label9: TLabel
      Left = 14
      Top = 12
      Width = 114
      Height = 13
      Caption = #52376#47532#51473#51077#45768#45796'...'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlue
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object PgBar: TProgressBar
      Left = 13
      Top = 32
      Width = 265
      Height = 16
      TabOrder = 0
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 0
    Width = 575
    Height = 185
    Align = alTop
    BevelInner = bvLowered
    BevelOuter = bvNone
    TabOrder = 0
    object Label10: TLabel
      Left = 6
      Top = 59
      Width = 70
      Height = 20
      Alignment = taCenter
      AutoSize = False
      Caption = #44553#50668#51068#51088
      Color = clNavy
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clAqua
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Layout = tlCenter
    end
    object Label1: TLabel
      Left = 7
      Top = 85
      Width = 70
      Height = 20
      Alignment = taCenter
      AutoSize = False
      Caption = #44060#51064#48264#54840
      Color = clNavy
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clAqua
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Layout = tlCenter
    end
    object Label2: TLabel
      Left = 231
      Top = 59
      Width = 70
      Height = 20
      Alignment = taCenter
      AutoSize = False
      Caption = #51648#44553#53076#46300
      Color = clNavy
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clAqua
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Layout = tlCenter
    end
    object Label6: TLabel
      Left = 230
      Top = 85
      Width = 70
      Height = 20
      Alignment = taCenter
      AutoSize = False
      Caption = #51648#44553#48337#50896
      Color = clNavy
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clAqua
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Layout = tlCenter
    end
    object bbt_Query: TBitBtn
      Left = 463
      Top = 67
      Width = 82
      Height = 34
      Caption = #51312#54924'(&F)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 4
      OnClick = bbt_QueryClick
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000120B0000120B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333300000000
        0000333377777777777733330FFFFFFFFFF033337F3FFF3F3FF733330F000F0F
        00F033337F777373773733330FFFFFFFFFF033337F3FF3FF3FF733330F00F00F
        00F033337F773773773733330FFFFFFFFFF033337FF3333FF3F7333300FFFF00
        F0F03333773FF377F7373330FB00F0F0FFF0333733773737F3F7330FB0BF0FB0
        F0F0337337337337373730FBFBF0FB0FFFF037F333373373333730BFBF0FB0FF
        FFF037F3337337333FF700FBFBFB0FFF000077F333337FF37777E0BFBFB000FF
        0FF077FF3337773F7F37EE0BFB0BFB0F0F03777FF3733F737F73EEE0BFBF00FF
        00337777FFFF77FF7733EEEE0000000003337777777777777333}
      NumGlyphs = 2
    end
    object ed_Id: TEdit
      Left = 75
      Top = 85
      Width = 49
      Height = 21
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 5
      ParentFont = False
      TabOrder = 0
      OnChange = ed_IdChange
      OnExit = ed_IdExit
      OnKeyDown = ed_IdKeyDown
    end
    object dtp_Pydt: TDateTimePicker
      Left = 74
      Top = 59
      Width = 143
      Height = 21
      Date = 36284.494093518520000000
      Time = 36284.494093518520000000
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      TabOrder = 1
    end
    object ed_Name: TEdit
      Left = 130
      Top = 85
      Width = 86
      Height = 21
      TabStop = False
      Color = clBtnFace
      ImeName = #54620#44397#50612'('#54620#44544')'
      ReadOnly = True
      TabOrder = 5
    end
    object dblcbx_Pycd: TDBLookupComboBox
      Left = 298
      Top = 59
      Width = 141
      Height = 21
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'SMAGRP_CD'
      ListField = 'KOR_NM'
      ListSource = GBDMS.DS_Py_Kind
      ParentFont = False
      TabOrder = 2
    end
    object dblcbx_Hospi_Cls: TDBLookupComboBox
      Left = 298
      Top = 85
      Width = 141
      Height = 21
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'CCD'
      ListField = 'CODNAME'
      ListSource = GBDMS.DataSource101
      ParentFont = False
      TabOrder = 3
    end
    object rg_JobType: TRadioGroup
      Left = 240
      Top = 8
      Width = 323
      Height = 43
      Caption = '< '#51649#51333#44396#48516' >'
      Columns = 4
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ItemIndex = 0
      Items.Strings = (
        #51068#48152#51649
        #51204#44277#51032
        #44368#49688#51649
        #45800#49884#44036)
      ParentFont = False
      TabOrder = 6
    end
    object rg_File: TRadioGroup
      Left = 8
      Top = 8
      Width = 217
      Height = 43
      Caption = '< '#44552#50529#48320#44221' FILE '#44396#48516' >'
      Columns = 2
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ItemIndex = 0
      Items.Strings = (
        #50900#48324'DATA'
        #45572#51201'DATA')
      ParentFont = False
      TabOrder = 7
      OnClick = rg_FileClick
    end
    object gbx_Py_T_Sum: TGroupBox
      Left = 6
      Top = 113
      Width = 170
      Height = 64
      Caption = #44553#50668#52509#50529
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clRed
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 8
      object Label3: TLabel
        Left = 9
        Top = 17
        Width = 48
        Height = 20
        Alignment = taCenter
        AutoSize = False
        Caption = #48320#44221#51204
        Color = clNavy
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clYellow
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentColor = False
        ParentFont = False
        Layout = tlCenter
      end
      object Label4: TLabel
        Left = 9
        Top = 39
        Width = 48
        Height = 20
        Alignment = taCenter
        AutoSize = False
        Caption = #48320#44221#54980
        Color = clNavy
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clYellow
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentColor = False
        ParentFont = False
        Layout = tlCenter
      end
      object lb_py_bef: TLabel
        Left = 62
        Top = 16
        Width = 100
        Height = 20
        Alignment = taRightJustify
        AutoSize = False
        Color = clYellow
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentColor = False
        ParentFont = False
        Layout = tlCenter
      end
      object lb_py_aft: TLabel
        Left = 62
        Top = 39
        Width = 100
        Height = 20
        Alignment = taRightJustify
        AutoSize = False
        Color = clYellow
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentColor = False
        ParentFont = False
        Layout = tlCenter
      end
    end
    object gbx_D_Mony_Sum: TGroupBox
      Left = 200
      Top = 113
      Width = 170
      Height = 64
      Caption = #44277#51228#52509#50529
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clRed
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 9
      object Label5: TLabel
        Left = 9
        Top = 17
        Width = 48
        Height = 20
        Alignment = taCenter
        AutoSize = False
        Caption = #48320#44221#51204
        Color = clNavy
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clYellow
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentColor = False
        ParentFont = False
        Layout = tlCenter
      end
      object Label7: TLabel
        Left = 9
        Top = 39
        Width = 48
        Height = 20
        Alignment = taCenter
        AutoSize = False
        Caption = #48320#44221#54980
        Color = clNavy
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clYellow
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentColor = False
        ParentFont = False
        Layout = tlCenter
      end
      object lb_d_bef: TLabel
        Left = 61
        Top = 16
        Width = 100
        Height = 20
        Alignment = taRightJustify
        AutoSize = False
        Color = clYellow
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentColor = False
        ParentFont = False
        Layout = tlCenter
      end
      object lb_d_aft: TLabel
        Left = 61
        Top = 39
        Width = 100
        Height = 20
        Alignment = taRightJustify
        AutoSize = False
        Color = clYellow
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentColor = False
        ParentFont = False
        Layout = tlCenter
      end
    end
    object gbx_Netincom: TGroupBox
      Left = 392
      Top = 113
      Width = 170
      Height = 64
      Caption = #49892#49688#47161#50529
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clRed
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 10
      object Label8: TLabel
        Left = 9
        Top = 17
        Width = 48
        Height = 20
        Alignment = taCenter
        AutoSize = False
        Caption = #48320#44221#51204
        Color = clNavy
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clYellow
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentColor = False
        ParentFont = False
        Layout = tlCenter
      end
      object Label11: TLabel
        Left = 9
        Top = 39
        Width = 48
        Height = 20
        Alignment = taCenter
        AutoSize = False
        Caption = #48320#44221#54980
        Color = clNavy
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clYellow
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentColor = False
        ParentFont = False
        Layout = tlCenter
      end
      object lb_net_bef: TLabel
        Left = 62
        Top = 16
        Width = 100
        Height = 20
        Alignment = taRightJustify
        AutoSize = False
        Color = clYellow
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentColor = False
        ParentFont = False
        Layout = tlCenter
      end
      object lb_net_aft: TLabel
        Left = 62
        Top = 39
        Width = 100
        Height = 20
        Alignment = taRightJustify
        AutoSize = False
        Color = clYellow
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentColor = False
        ParentFont = False
        Layout = tlCenter
      end
    end
  end
  object Memo1: TMemo
    Left = 136
    Top = 320
    Width = 321
    Height = 89
    ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
    Lines.Strings = (
      'Memo1')
    TabOrder = 3
    Visible = False
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 498
    Width = 575
    Height = 19
    Panels = <>
  end
  object DS1: TDataSource
    DataSet = CDSet1
    Left = 71
    Top = 206
  end
  object CDSet1: TADOQuery
    Connection = GBDMS.ADOConnection1
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      
        '  SELECT PY_DT,PY_CD,HOSPI_CLS,ID,END_CLS,JOBTYPE_CD,NM,SSN,JOBT' +
        'YPE1_CD   , '
      '             /*'#48376#48393'100%*/              PYMT_HUND,   '
      '             /*'#48376#48393'*/                  PYMT_BON,    '
      '             /*'#51649#52293#49688#45817'*/              DUTY_ALW,    '
      '             /*'#51649#47924#49688#45817'*/              JOB_ALW,     '
      '             /*'#51652#47308#49688#45817'*/              TRT_ALW,     '
      '             /*'#51648#51221#51652#47308#49688#45817'*/          PRTRT_ALW,   '
      '             /*'#44592#49696#49688#45817'*/              TECH_ALW,    '
      '             /*'#52636#45225#49688#45817'*/              MNTR_ALW,    '
      '             /*'#48324#51221#49688#45817'*/              SPEC_ALW,    '
      '             /*'#44048#49324#49688#45817'*/              AUDT_ALW,    '
      '             /*'#48708#49436#49688#45817'*/              SEC_ALW,     '
      '             /*'#48152#51109#49688#45817'*/              LDR_ALW,     '
      '             /*'#51221#50529#49688#45817'*/              FXMN_ALW,    '
      '             /*'#51109#44592#44540#49549#49688#45817'*/          LTERM_ALW,   '
      '             /*'#44032#44228#48372#51312#49688#45817'*/          LVSPRT_ALW,  '
      '             /*'#44553#49885#48372#51312#48708'*/            MEAL_SPRT_M, '
      '             /*'#44368#53685#48372#51312#48708'*/            TRAF_SPRT_M, '
      '             /*'#44032#51313#49688#45817'*/              FAMLY_ALW,   '
      '             /*'#50948#54744#49688#45817'*/              DNGR_ALW,    '
      '             /*'#45824#50864#49688#45817'*/              DWOO_ALW,    '
      '             /*'#44592#53440#49688#45817'1*/             OTH1_ALW,    '
      '             /*'#44592#53440#49688#45817'2*/             OTH2_ALW,    '
      '             /*'#44592#53440#49688#45817'3*/             OTH3_ALW,    '
      '             /*'#44592#53440#51648#44553'1*/             OTHER_PY1,   '
      '             /*'#44592#53440#51648#44553'2*/             OTHER_PY2,   '
      '             /*'#51473#44256#54617#51088#44552'*/            TEEN_FEE,    '
      '             /*'#45824#54617#54617#48708#48372#51312'*/          UNIV_SPRT,   '
      '             /*'#50629#47924#48372#51312#48708'*/            PRMT_ALW,    '
      '             /*'#55092#51068#44540#47924#49688#45817'*/          HOLI_ALW,    '
      '             /*'#49884#44036#50808#49688#45817'*/            OT_ALW,      '
      '             /*'#50556#44036#44540#47924#49688#45817'*/          NGT_ALW,     '
      '             /*'#53685#49345#50556#44540#49688#45817'*/          NNGT_ALW,    '
      '             /*'#49884#44036#51228#49884#44036#44553'*/          PTM_PTMPY,   '
      '             /*'#49884#44036#51228#65327#65332#49688#45817'*/        PTM_OTPY,    '
      '             /*'#49345#50668#44552'*/                BNS,         '
      '             /*'#53945#48324#49345#50668#44552'*/            SPC_BNS,     '
      '             /*'#44032#44228#51648#50896#48708'*/            PTRAIN_MN,   '
      '             /*'#51221#44540#49688#45817'*/              ATT_ALW,     '
      '             /*'#49457#44284#44553'*/                INCNTIV,     '
      '             /*'#50672#50900#52264#49688#45817'*/            NOREST_ALW,  '
      '             /*'#44553#50668#44049#44540#49464'*/            PY_GATAX,    '
      '             /*'#44553#50668#49464#50529#44277#51228'*/          PY_TAX_D,    '
      '             /*'#44553#50668#44592#44552#52636#50672#44552'*/        PY_FUND_MN,  '
      '             /*'#44049#44540#49464#51669#49688#50529'*/          PY_GATAX_C,  '
      '             /*'#44553#50668#51452#48124#49464'*/            PY_RES_TAX,  '
      '             /*'#49345#50668#44049#44540#49464'*/            BNS_GATAX,   '
      '             /*'#49345#50668#49464#50529#44277#51228'*/          BNS_TAX_D,   '
      '             /*'#49345#50668#44592#44552#52636#50672'*/          BNS_FUND_MN, '
      '             /*'#49345#50668#44049#44540#49464#51669#49688'*/        BNS_GATAX_C, '
      '             /*'#49345#50668#51452#48124#49464'*/            BNS_RES_TAX, '
      '             /*'#51116#54805#51200#52629'*/              JAEH_SVG,    '
      '             /*'#44540#47196#51088#51109#44592#51200#52629'*/        WKER_SVG,    '
      '             /*'#45453#50612#52492#53945#48324#49464'*/          RURAL_TAX,   '
      '             /*'#48708#44284#49464'*/                EXEMPT,      '
      '             /*'#44368#50896#44277#51228#44552'*/            TEACH_MN,    '
      '             /*'#44368#50896#44277#51228#45824#52636'*/          TEACH_LND,   '
      '             /*'#44397#48124#50672#44552'*/              NPEN_MONY,   '
      '             /*'#51032#47308#48372#54744#47308'*/            CAREINS_MN,  '
      '             /*'#47560#51012#44552#44256#49345#54872'*/          VILBNK_RPY,  '
      '             /*'#45432#51312#54924#48708'*/              UNFEE_DED,   '
      '             /*'#44592#49689#49324#48708'*/              DON_DED,     '
      '             /*'#51109#44592#48156#51204#44592#44552'*/          LFUND_DED,   '
      '             /*'#44036#54840#54801#54924#48708'*/            ASCN_DED,    '
      '             /*'#54632#49688#54924#48708'*/              HAMSU_DED,   '
      '             /*'#51452#52264#50836#44552'*/              PARKI_DED,   '
      '             /*'#51008#54665#45824#52636#49345#54872'*/          BNKLN_DED,   '
      '             /*'#44592#48512#44552'*/                DONAT_MONY,  '
      '             /*'#44592#53440#53580#45768#49828'*/            OTH_TENNIS,  '
      '             /*'#44592#53440#51032#44397'*/              OTH_DR,      '
      '             /*'#44592#53440#45236#44284#51076#49345'*/          OTH_INLAB,   '
      '             /*'#44592#53440#44277#51228#44552#50529'1*/         OTH_D_MN1,   '
      '             /*'#44592#53440#44277#51228#44552#50529'2*/         OTH_D_MN2,   '
      '             /*'#51221#49328#50696#52824#44552'*/            DEPOSIT,     '
      '             /*'#46020#49436#51105#51648#45824'*/            BOOK_MAGA,   '
      '             /*'#44256#50857#48372#54744'*/              EMP_INS,     '
      '             /*'#49328#51116#48372#54744'*/              INDI_INS,    '
      '             /*'#44277#51228#50529#44228'*/              D_MONY_SUM,  '
      '             /*'#44553#50668#52509#50529'*/              PY_T_SUM,    '
      '             /*'#49892#49688#47161#50529'*/              NETINCOM,    '
      '             /*'#52292#44428#44032#50517#47448'*/            CREDIT_FS,   '
      '             /*'#45817#51649#48708'*/                ONWTCH_MN,   '
      '             /*'#47749#51208#55092#44032#48708'*/            TVAC_BON,    '
      '             /*'#50672#44396#48372#51312#48708'*/            RSRCH_ALW,   '
      '             /*'#44397#44256#44368#50896#48372#51312'*/          NT_TEACH_S,  '
      '             /*'#51221#50529#44368#50977#51648#50896#48708'*/        FX_EDU_S,    '
      '             /*'#44368#51116#50672#44396#48708'*/            TEXT_RSRCH,  '
      '             /*'#44368#49688#51649#50672#44396#48708'*/          PROF_RSRCH,  '
      '             /*'#44368#49688#51649#52824#44284#49457#44284#44553'*/      PROF_DENBN,  '
      '             /*'#47749#51208#44540#47924#49688#45817'*/          TVAC_WKALW,  '
      '             /*'#48324#51221#51649#52293#49688#45817'*/          SP_C_ALW,    '
      '             /*'#48324#51221#50629#47924#48372#51312#49688#45817'*/      SP_P_ALW,'
      '                                       OTH_TENNIS,'
      '             /*'#48324#51221#51204#47928#51649#49688#45817'*/        SP_E_ALW,    '
      '             /*'#53685#49345#51076#44552'*/              NORMAL_SAL,  '
      
        '             /*'#47749#51208#44540#47924#49688#45817'*/          ISNULL(COO_TRT_ALW,0) COO_TRT_A' +
        'LW,  '
      '             EDIT_ID     FROM GBMOSALT              '
      '   WHERE PY_DT = '#39'20041017'#39'             '
      '     AND PY_CD = '#39'1'#39'  '
      '     AND HOSPI_CLS = '#39'1'#39'   '
      '     AND JOBTYPE1_CD = '#39'1'#39'   '
      '     AND ID = ISNULL('#39'02370'#39' , ID) ')
    Left = 32
    Top = 200
  end
  object UpdateQuery: TADOQuery
    Connection = GBDMS.ADOConnection1
    Parameters = <>
    Left = 280
    Top = 152
  end
end
