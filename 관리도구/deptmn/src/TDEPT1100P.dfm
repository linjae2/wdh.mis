object TDEPT1100S: TTDEPT1100S
  Left = 195
  Top = 154
  BorderStyle = bsSingle
  Caption = '[TDEPT1100S] - '#48512#49436#44288#47532
  ClientHeight = 535
  ClientWidth = 1026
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
  WindowState = wsMaximized
  OnClose = FormClose
  PixelsPerInch = 96
  TextHeight = 13
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 1026
    Height = 46
    Align = alTop
    BevelInner = bvLowered
    BevelOuter = bvNone
    Color = clSilver
    TabOrder = 0
    object GradRoundBtn1: TGradRoundBtn
      left = 371
      top = 9
      width = 120
      height = 33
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
      OnClick = GradRoundBtn1Click
    end
    object Gauge1: TGauge
      Left = 616
      Top = 1
      Width = 158
      Height = 45
      ForeColor = clBlue
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clRed
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Pitch = fpFixed
      Font.Style = [fsBold]
      Kind = gkPie
      ParentFont = False
      Progress = 0
    end
    object Panel2: TPanel
      Left = 886
      Top = 1
      Width = 139
      Height = 44
      Align = alRight
      BevelOuter = bvNone
      Color = clSilver
      TabOrder = 0
      object sBitBtn1: TsBitBtn
        Left = 4
        Top = 5
        Width = 121
        Height = 33
        sStyle.GroupIndex = 0
        sStyle.SkinSection = 'TsBitBtn'
        sStyle.Painting.Color = clSilver
        sStyle.Background.Gradient.Data = '8421504;16777215;99;0;0;16777215;16777215;0;0;0'
        sStyle.HotStyle.HotBackground.Gradient.Data = 
          '8421504;8421504;10;0;0;8421504;16777215;43;0;0;16777215;10658466' +
          ';28;0;0;10658466;13816530;18;0;0;13816530;13816530;0;0;0'
        sStyle.HotStyle.HotPainting.Transparency = 0
        Caption = 'Close'
        OnClick = sBitBtn1Click
        TabOrder = 0
        Layout = blGlyphLeft
        Spacing = 3
      end
    end
    object sBitBtn2: TsBitBtn
      Left = 32
      Top = 8
      Width = 105
      Height = 33
      sStyle.GroupIndex = 0
      sStyle.SkinSection = 'TsBitBtn'
      sStyle.Painting.Color = clSilver
      sStyle.Background.Gradient.Data = '8421504;16777215;99;0;0;16777215;16777215;0;0;0'
      sStyle.HotStyle.HotBackground.Gradient.Data = 
        '8421504;8421504;10;0;0;8421504;16777215;43;0;0;16777215;10658466' +
        ';28;0;0;10658466;13816530;18;0;0;13816530;13816530;0;0;0'
      sStyle.HotStyle.HotPainting.Transparency = 0
      Caption = #51312#54924
      OnClick = sBitBtn2Click
      TabOrder = 1
      Layout = blGlyphLeft
      Spacing = 3
    end
    object rg1: TRadioGroup
      Left = 152
      Top = 5
      Width = 217
      Height = 36
      Caption = #44396#48516
      Columns = 2
      ItemIndex = 0
      Items.Strings = (
        #51312#54924#47784#46300
        #51077#47141#47784#46300)
      TabOrder = 2
      OnClick = rg1Click
    end
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 516
    Width = 1026
    Height = 19
    Panels = <>
  end
  object sg_Grid1: TAdvStringGrid
    Left = 0
    Top = 46
    Width = 1026
    Height = 470
    Cursor = crDefault
    Align = alClient
    ColCount = 40
    DefaultColWidth = 150
    DefaultRowHeight = 18
    DefaultDrawing = False
    FixedCols = 1
    RowCount = 25
    FixedRows = 1
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = []
    GridLineWidth = 1
    Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRangeSelect, goDrawFocusSelected, goRowMoving, goEditing, goRowSelect]
    ParentFont = False
    PopupMenu = PopupMenu1
    TabOrder = 2
    OnDrawCell = sg_Grid1DrawCell
    OnKeyPress = sg_Grid1KeyPress
    OnRowMoved = sg_Grid1RowMoved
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
    AutoNumAlign = False
    AutoSize = False
    VAlignment = vtaTop
    EnhTextSize = False
    EnhRowColMove = False
    SizeWithForm = False
    Multilinecells = False
    OnCanEditCell = sg_Grid1CanEditCell
    OnCellValidate = sg_Grid1CellValidate
    DragDropSettings.OleAcceptFiles = True
    DragDropSettings.OleAcceptText = True
    DragDropSettings.OleDropSource = True
    DragDropSettings.OleEntireRows = True
    DragDropSettings.OleInsertRows = True
    DragDropSettings.OleRemoveRows = True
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
    ControlLook.ControlStyle = csClassic
    ControlLook.DropDownAlwaysVisible = False
    ControlLook.FlatButton = False
    ControlLook.ProgressMarginX = 2
    ControlLook.ProgressMarginY = 2
    ControlLook.ProgressXP = False
    EnableBlink = False
    EnableHTML = True
    EnableWheel = True
    Flat = False
    Look = glClassic
    HintColor = clYellow
    SelectionColor = clHighlight
    SelectionTextColor = clHighlightText
    SelectionRectangle = False
    SelectionResizer = False
    SelectionRTFKeep = False
    HintShowCells = False
    HintShowLargeText = False
    HintShowSizing = False
    OnRowMove = sg_Grid1RowMove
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
    PrintSettings.Borders = pbNoborder
    PrintSettings.BorderStyle = psSolid
    PrintSettings.Centered = False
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
    Navigation.AllowClipboardAlways = True
    Navigation.InsertPosition = pInsertBefore
    Navigation.HomeEndKey = heFirstLastColumn
    Navigation.TabToNextAtEnd = False
    Navigation.TabAdvanceDirection = adLeftRight
    ColumnSize.Location = clRegistry
    CellNode.Color = clSilver
    CellNode.ExpandOne = False
    CellNode.NodeColor = clBlack
    CellNode.NodeIndent = 12
    CellNode.ShowTree = False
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
    FixedColWidth = 50
    FixedRowHeight = 18
    FixedFont.Charset = DEFAULT_CHARSET
    FixedFont.Color = clWindowText
    FixedFont.Height = -11
    FixedFont.Name = 'MS Sans Serif'
    FixedFont.Style = []
    FixedAsButtons = False
    FloatFormat = '%.2f'
    IntegralHeight = False
    WordWrap = False
    ColumnHeaders.Strings = (
      'SEQ'
      #47112#48296'0'
      #47112#48296'1'
      #47112#48296'2'
      #48512#49436#53076#46300
      #48512#49436' '#50689#47928#47749
      #48337#50896#44396#48516
      #48512#49436#49692#50948
      #48512#49436#50948#52824
      #49345#50948#48512#49436#53076#46300
      #48512#49436#47112#48296
      #52572#54616#50948#47112#48296#44396#48516
      #51652#47308#48512' '#50668#48512
      #51652#47308#48512' '#51652#47308#44284#53076#46300
      #51652#47308#48512' '#45824#54364#44284#53076#46300
      #51204#45804#52404#44228#54596#50836#50668#48512
      #50672#54633#54924#51652#47308#44284#53076#46300
      #50672#54633#54924#51652#47308#44284#49692#48264
      #50672#54633#54924#48516#47448#44396#48516
      #50896#47924#52636#47141#49692#49436
      #51204#54868#48264#54840
      #48320#44221#51204#48512#49436#53076#46300
      #48320#44221#51068#51088
      'FACOM'#53076#46300
      #51064#49324#49324#50857#50668#48512
      #51116#47924#49324#50857#50668#48512
      #44396#47588#49324#50857#50668#48512
      #50896#44032#45800#50948
      #50808#47000#45800#50948
      #48337#46041#45800#50948
      #51652#47308#44284
      #53440#44284#51032#47280
      #50724#45908#48156#54665
      #50724#45908#49688#54665
      #44160#49324#50696#50557
      #47932#54408#52397#44396
      #49688#51221#51068
      #51077#47141'/'#49688#51221#51088
      #44288#47144#49548#49549#44284
      #54224#44592#51068#51088)
    Lookup = False
    LookupCaseSensitive = False
    LookupHistory = False
    RowIndicator.Data = {
      36050000424D3605000000000000360400002800000010000000100000000100
      08000000000000010000232E0000232E00000001000000010000000000003300
      00006600000099000000CC000000FF0000000000330033003300660033009900
      3300CC003300FF00330000006600330066006600660099006600CC006600FF00
      660000009900330099006600990099009900CC009900FF0099000000CC003300
      CC006600CC009900CC00CC00CC00FF00CC000000FF003300FF006600FF009900
      FF00CC00FF00FF00FF0000330000333300006633000099330000CC330000FF33
      000000333300333333006633330099333300CC333300FF333300003366003333
      66006633660099336600CC336600FF3366000033990033339900663399009933
      9900CC339900FF3399000033CC003333CC006633CC009933CC00CC33CC00FF33
      CC000033FF003333FF006633FF009933FF00CC33FF00FF33FF00006600003366
      00006666000099660000CC660000FF6600000066330033663300666633009966
      3300CC663300FF66330000666600336666006666660099666600CC666600FF66
      660000669900336699006666990099669900CC669900FF6699000066CC003366
      CC006666CC009966CC00CC66CC00FF66CC000066FF003366FF006666FF009966
      FF00CC66FF00FF66FF0000990000339900006699000099990000CC990000FF99
      000000993300339933006699330099993300CC993300FF993300009966003399
      66006699660099996600CC996600FF9966000099990033999900669999009999
      9900CC999900FF9999000099CC003399CC006699CC009999CC00CC99CC00FF99
      CC000099FF003399FF006699FF009999FF00CC99FF00FF99FF0000CC000033CC
      000066CC000099CC0000CCCC0000FFCC000000CC330033CC330066CC330099CC
      3300CCCC3300FFCC330000CC660033CC660066CC660099CC6600CCCC6600FFCC
      660000CC990033CC990066CC990099CC9900CCCC9900FFCC990000CCCC0033CC
      CC0066CCCC0099CCCC00CCCCCC00FFCCCC0000CCFF0033CCFF0066CCFF0099CC
      FF00CCCCFF00FFCCFF0000FF000033FF000066FF000099FF0000CCFF0000FFFF
      000000FF330033FF330066FF330099FF3300CCFF3300FFFF330000FF660033FF
      660066FF660099FF6600CCFF6600FFFF660000FF990033FF990066FF990099FF
      9900CCFF9900FFFF990000FFCC0033FFCC0066FFCC0099FFCC00CCFFCC00FFFF
      CC0000FFFF0033FFFF0066FFFF0099FFFF00CCFFFF00FFFFFF00000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000ACACACACACAC
      ACACACACACACACACACACACACACACACACACACACACACACACACACACACACACACACAC
      ACACACACACACACACACACACACAC2BACACACACACACACACACACACACACACAC2B2BAC
      ACACACACACACACACACACACACAC2B2B2BACACACACACACACACACACACACAC2B2B2B
      2BACACACACACACACACACACACAC2B2B2B2B2BACACACACACACACACACACAC2B2B2B
      2B2B2BACACACACACACACACACAC2B2B2B2B2BACACACACACACACACACACAC2B2B2B
      2BACACACACACACACACACACACAC2B2B2BACACACACACACACACACACACACAC2B2BAC
      ACACACACACACACACACACACACAC2BACACACACACACACACACACACACACACACACACAC
      ACACACACACACACACACACACACACACACACACACACACACACACACACAC}
    BackGround.Top = 0
    BackGround.Left = 0
    BackGround.Display = bdTile
    BackGround.Cells = bcNormal
    Filter = <>
    ColWidths = (
      50
      74
      94
      118
      57
      107
      113
      52
      55
      54
      76
      54
      72
      106
      105
      104
      100
      104
      89
      77
      59
      93
      55
      66
      80
      82
      80
      150
      150
      150
      150
      150
      150
      150
      150
      150
      150
      150
      150
      150)
    RowHeights = (
      18
      18
      18
      18
      18
      19
      18
      18
      18
      18
      18
      18
      18
      18
      18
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
    object sg_FieldGrid: TAdvStringGrid
      Left = 600
      Top = 384
      Width = 409
      Height = 57
      Cursor = crDefault
      ColCount = 50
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
      TabOrder = 2
      Visible = False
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
      AutoNumAlign = False
      AutoSize = False
      VAlignment = vtaTop
      EnhTextSize = False
      EnhRowColMove = True
      SizeWithForm = False
      Multilinecells = False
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
      ScrollWidth = 17
      ScrollSynch = False
      ScrollProportional = False
      ScrollHints = shNone
      OemConvert = False
      FixedFooters = 0
      FixedRightCols = 0
      FixedColWidth = 64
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
      ColumnHeaders.Strings = (
        'S_DEPT_ENGNM'
        'S_HSP_CLS'
        'N_DEPT_RNK'
        'S_DEPT_PLACE'
        'S_SUP_DEPT_CD'
        'N_DEPT_LEVEL'
        'S_ACT_UNT_YN'
        'S_DP_YN'
        'S_DPCD'
        'S_PRSGWCD'
        'S_TRND_YN'
        'S_AS_DPCD'
        'N_AS_DP_SEQ'
        'S_AS_FC_CL'
        'N_PRTH_SEQ'
        'S_PHONE'
        'S_CHA_DEPT_CD'
        'S_CHA_DTE'
        'S_FACOM_CD'
        'S_GA_YN'
        'S_GC_YN'
        'S_GE_YN'
        'S_COST_YN'
        'S_OUT_YN'
        'S_WARD_YN'
        'S_CONS_YN'
        'S_REQ_YN'
        'S_ORDIS_YN'
        'S_ORDPRF_YN'
        'S_INSPECT_YN'
        'S_ARTICLE_YN'
        'S_REGDTE'
        'S_REG_USR'
        'S_GAR_DTE                  1')
      Lookup = False
      LookupCaseSensitive = False
      LookupHistory = False
      BackGround.Top = 0
      BackGround.Left = 0
      BackGround.Display = bdTile
      BackGround.Cells = bcNormal
      Filter = <>
      ColWidths = (
        64
        51
        64
        64
        64
        64
        64
        64
        64
        64
        64
        64
        64
        64
        64
        64
        64
        64
        64
        64
        64
        64
        64
        64
        64
        64
        64
        64
        64
        64
        64
        64
        64
        64
        64
        64
        64
        64
        64
        64
        64
        64
        64
        64
        64
        64
        64
        64
        64
        64)
    end
    object Memo1: TMemo
      Left = 296
      Top = 192
      Width = 393
      Height = 113
      ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
      Lines.Strings = (
        'Memo1')
      TabOrder = 3
      Visible = False
    end
  end
  object PopupMenu1: TPopupMenu
    Left = 208
    Top = 158
    object N1: TMenuItem
      Caption = #48512#49436#52628#44032
      OnClick = N1Click
    end
    object N2: TMenuItem
      Caption = #48512#49436#49325#51228
      OnClick = N2Click
    end
  end
  object ADOQuery1: TADOQuery
    Connection = GBDMS.ADOConnection1
    Parameters = <>
    Left = 168
    Top = 102
  end
end
