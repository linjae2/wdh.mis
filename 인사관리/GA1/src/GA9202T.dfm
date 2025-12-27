object GA9202S: TGA9202S
  Left = 50
  Top = 255
  BorderIcons = [biSystemMenu, biMinimize, biMaximize, biHelp]
  BorderStyle = bsSingle
  Caption = 'GA9202S - '#45817#51649#44288#47532
  ClientHeight = 700
  ClientWidth = 1230
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clBlack
  Font.Height = -13
  Font.Name = #44404#47548#52404
  Font.Style = []
  FormStyle = fsMDIChild
  OldCreateOrder = True
  Position = poScreenCenter
  PrintScale = poNone
  Visible = True
  OnClose = FormClose
  OnCloseQuery = FormCloseQuery
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 1230
    Height = 65
    Align = alTop
    BevelInner = bvRaised
    BevelOuter = bvLowered
    Color = 14607076
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clBlack
    Font.Height = -13
    Font.Name = #44404#47548#52404
    Font.Style = []
    ParentFont = False
    TabOrder = 0
    object Label20: TLabel
      Left = 751
      Top = 12
      Width = 53
      Height = 12
      Caption = #51089#49457#51088' :'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Edit1: TEdit
      Left = 547
      Top = 8
      Width = 94
      Height = 21
      CharCase = ecUpperCase
      Color = clBtnFace
      Enabled = False
      ImeMode = imSHanguel
      ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
      TabOrder = 9
      OnKeyPress = Edit1KeyPress
    end
    object ColumnComboBox1: TColumnComboBox
      Left = 547
      Top = 34
      Width = 108
      Height = 22
      Color = clWindow
      Version = '1.3.1.1'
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
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      GridLines = True
      ItemIndex = -1
      LookupColumn = 0
      ParentCtl3D = False
      ParentFont = False
      SortColumn = 0
      TabOrder = 10
      OnChange = ColumnComboBox1Change
      OnKeyDown = cb_deptcdKeyDown
    end
    object Button3: TBitBtn
      Left = 845
      Top = 6
      Width = 133
      Height = 27
      Caption = #50641#49472#50640#49436' '#48520#47084#50724#44592
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 3
      Visible = False
      Glyph.Data = {
        36030000424D3603000000000000360000002800000010000000100000000100
        1800000000000003000000000000000000000000000000000000008000808080
        0080008080800080008080800080008080800080008080800080008080800080
        0080808000800080808080808000800080808000800080808000800080808000
        8000808080008000808080008000808080008000808080008000008000808080
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFF008000808080808080008000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFF808080008000808080008000808080808080008000008000808080
        FFFFFF008000808080008000808080008000808080008000FFFFFF0080008080
        80008000008000808080808080008000FFFFFF80808000800080808000800080
        8080008000FFFFFF008000808080008000FFFFFF808080008000008000808080
        FFFFFF008000808080008000808080008000FFFFFF0080008080800080008080
        80FFFFFF008000808080808080008000FFFFFFFFFFFF008000808080008000FF
        FFFF008000808080008000808080008000FFFFFF808080008000008000808080
        FFFFFFFFFFFFFFFFFF008000FFFFFF008000808080008000808080FFFFFFFFFF
        FFFFFFFF008000808080808080008000FFFFFFFFFFFF008000FFFFFF00800080
        8080008000808080008000808080FFFFFFFFFFFF808080008000008000808080
        FFFFFF008000FFFFFF0080008080800080008080800080008080800080008080
        80FFFFFF008000808080808080008000FFFFFF80808000800080808000800080
        8080FFFFFF808080008000808080008000FFFFFF808080008000008000808080
        FFFFFF008000808080008000808080FFFFFFFFFFFFFFFFFF8080800080008080
        80FFFFFF008000808080808080008000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF808080008000008000808080
        0080008080800080008080800080008080800080008080800080008080800080
        0080808000800080808080808000800080808000800080808000800080808000
        8000808080008000808080008000808080008000808080008000}
    end
    object Panel4: TPanel
      Left = 281
      Top = 7
      Width = 140
      Height = 25
      BevelInner = bvRaised
      BevelOuter = bvLowered
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 0
      object Label3: TLabel
        Left = 63
        Top = 6
        Width = 15
        Height = 13
        Caption = #45380
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label12: TLabel
        Left = 122
        Top = 6
        Width = 15
        Height = 13
        Caption = #50900
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
      end
      object se_Year: TSpinEdit
        Left = 5
        Top = 2
        Width = 56
        Height = 22
        Color = clNavy
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clYellow
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        MaxValue = 2099
        MinValue = 1990
        ParentFont = False
        TabOrder = 0
        Value = 2004
      end
      object se_Month: TSpinEdit
        Left = 79
        Top = 2
        Width = 40
        Height = 22
        Color = clNavy
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clYellow
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        MaxLength = 2
        MaxValue = 12
        MinValue = 1
        ParentFont = False
        TabOrder = 1
        Value = 6
        OnChange = se_MonthChange
      end
    end
    object EditUser: TEdit
      Left = 779
      Top = 34
      Width = 104
      Height = 20
      CharCase = ecUpperCase
      Color = clBtnFace
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      ReadOnly = True
      TabOrder = 1
      Text = '02370 '#51221#52285#50864
    end
    object BitBtn1: TBitBtn
      Left = 909
      Top = 6
      Width = 128
      Height = 27
      Caption = #50641#49472#47196' '#51088#47308#48155#44592
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 2
      OnClick = BitBtn1Click
      Glyph.Data = {
        36030000424D3603000000000000360000002800000010000000100000000100
        1800000000000003000000000000000000000000000000000000008000808080
        0080008080800080008080800080008080800080008080800080008080800080
        0080808000800080808080808000800080808000800080808000800080808000
        8000808080008000808080008000808080008000808080008000008000808080
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFF008000808080808080008000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFF808080008000808080008000808080808080008000008000808080
        FFFFFF008000808080008000808080008000808080008000FFFFFF0080008080
        80008000008000808080808080008000FFFFFF80808000800080808000800080
        8080008000FFFFFF008000808080008000FFFFFF808080008000008000808080
        FFFFFF008000808080008000808080008000FFFFFF0080008080800080008080
        80FFFFFF008000808080808080008000FFFFFFFFFFFF008000808080008000FF
        FFFF008000808080008000808080008000FFFFFF808080008000008000808080
        FFFFFFFFFFFFFFFFFF008000FFFFFF008000808080008000808080FFFFFFFFFF
        FFFFFFFF008000808080808080008000FFFFFFFFFFFF008000FFFFFF00800080
        8080008000808080008000808080FFFFFFFFFFFF808080008000008000808080
        FFFFFF008000FFFFFF0080008080800080008080800080008080800080008080
        80FFFFFF008000808080808080008000FFFFFF80808000800080808000800080
        8080FFFFFF808080008000808080008000FFFFFF808080008000008000808080
        FFFFFF008000808080008000808080FFFFFFFFFFFFFFFFFF8080800080008080
        80FFFFFF008000808080808080008000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF808080008000008000808080
        0080008080800080008080800080008080800080008080800080008080800080
        0080808000800080808080808000800080808000800080808000800080808000
        8000808080008000808080008000808080008000808080008000}
    end
    object Panel14: TPanel
      Left = 212
      Top = 7
      Width = 66
      Height = 25
      BevelInner = bvRaised
      BevelOuter = bvLowered
      Caption = #44540#47924#45380#50900
      Color = 15852772
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 4
    end
    object Panel18: TPanel
      Left = 711
      Top = 7
      Width = 66
      Height = 23
      BevelInner = bvRaised
      BevelOuter = bvLowered
      Caption = #51089#49457#48512#49436
      Color = 15852772
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 5
    end
    object Panel19: TPanel
      Left = 711
      Top = 33
      Width = 66
      Height = 23
      BevelInner = bvRaised
      BevelOuter = bvLowered
      Caption = #51089' '#49457' '#51088
      Color = 15852772
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 6
    end
    object cb_deptcd: TColumnComboBox
      Left = 777
      Top = 8
      Width = 108
      Height = 22
      Color = clWindow
      Version = '1.3.1.1'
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
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      GridLines = True
      ItemIndex = -1
      LookupColumn = 0
      ParentCtl3D = False
      ParentFont = False
      SortColumn = 0
      TabOrder = 7
      OnKeyDown = cb_deptcdKeyDown
    end
    object Panel8: TPanel
      Left = 489
      Top = 8
      Width = 57
      Height = 22
      BevelInner = bvRaised
      BevelOuter = bvLowered
      Caption = #44060#51064#48264#54840
      Color = 15852772
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 8
    end
    object rg_jobtype: TRadioGroup
      Left = 6
      Top = 31
      Width = 416
      Height = 31
      Columns = 6
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ItemIndex = 0
      Items.Strings = (
        #51204#52404
        #51068#48152#51649
        #51204#44277#51032' '
        #44368#49688
        #45800#49884#44036'I'
        #45800#49884#44036'II')
      ParentFont = False
      TabOrder = 11
      OnClick = rg_jobtypeClick
    end
    object Panel9: TPanel
      Left = 489
      Top = 34
      Width = 57
      Height = 22
      BevelInner = bvRaised
      BevelOuter = bvLowered
      Caption = #48512'   '#49436
      Color = 15852772
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 12
    end
    object RadioGroup2: TRadioGroup
      Left = 424
      Top = 1
      Width = 65
      Height = 60
      ItemIndex = 1
      Items.Strings = (
        #44060' '#51064
        #48512' '#49436)
      TabOrder = 13
      OnClick = RadioGroup2Click
    end
  end
  object Panel7: TPanel
    Left = 0
    Top = 65
    Width = 1230
    Height = 635
    Align = alClient
    BevelInner = bvRaised
    BevelOuter = bvLowered
    Color = 14475748
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clBlack
    Font.Height = -13
    Font.Name = #44404#47548#52404
    Font.Style = []
    ParentFont = False
    TabOrder = 1
    object Label5: TLabel
      Left = 920
      Top = 64
      Width = 24
      Height = 13
      Caption = 'Off'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label18: TLabel
      Left = 7
      Top = 18
      Width = 8
      Height = 13
      Alignment = taCenter
      Caption = 'D'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clYellow
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label19: TLabel
      Left = 15
      Top = 26
      Width = 8
      Height = 13
      Alignment = taCenter
      Caption = 'D'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clYellow
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label6: TLabel
      Left = 2
      Top = 5
      Width = 13
      Height = 12
      Alignment = taCenter
      Caption = #51204
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label7: TLabel
      Left = 2
      Top = 34
      Width = 13
      Height = 12
      Alignment = taCenter
      Caption = #50900
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label27: TLabel
      Left = 18
      Top = 5
      Width = 13
      Height = 12
      Alignment = taCenter
      Caption = #55092
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label28: TLabel
      Left = 18
      Top = 20
      Width = 13
      Height = 12
      Alignment = taCenter
      Caption = #51068
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label29: TLabel
      Left = 18
      Top = 34
      Width = 13
      Height = 12
      Alignment = taCenter
      Caption = #49688
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object LabelMSG: TLabel
      Left = 76
      Top = 604
      Width = 80
      Height = 13
      Caption = '          '
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label17: TLabel
      Left = 26
      Top = 604
      Width = 184
      Height = 13
      Caption = 'D:'#51068#51649',N:'#49689#51649',S:'#53664#50836#44540#47924
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlue
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Gauge1: TGauge
      Left = 472
      Top = 602
      Width = 704
      Height = 21
      ForeColor = clBlue
      Progress = 10
      Visible = False
    end
    object Label15: TLabel
      Left = 227
      Top = 604
      Width = 84
      Height = 13
      Caption = 'A:'#51068#51649'+'#49689#51649
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clGreen
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label16: TLabel
      Left = 328
      Top = 604
      Width = 114
      Height = 13
      Caption = 'B:'#49689#51649'+'#53664#50836#44540#47924
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clMaroon
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object StringGrid1: TStringGrid
      Left = 1
      Top = 2
      Width = 1199
      Height = 54
      ColCount = 38
      Ctl3D = True
      DefaultColWidth = 21
      FixedColor = 15004142
      FixedCols = 0
      RowCount = 3
      FixedRows = 2
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRangeSelect, goDrawFocusSelected]
      ParentCtl3D = False
      ParentFont = False
      ScrollBars = ssNone
      TabOrder = 12
      OnDrawCell = StringGrid1DrawCell
      ColWidths = (
        237
        61
        21
        21
        21
        21
        21
        21
        21
        21
        21
        21
        21
        21
        21
        21
        21
        21
        21
        21
        21
        21
        21
        21
        21
        21
        21
        21
        21
        21
        21
        21
        21
        21
        21
        21
        19
        161)
    end
    object StringGrid2: TStringGrid
      Left = 0
      Top = 53
      Width = 1202
      Height = 404
      Color = 16449277
      ColCount = 38
      Ctl3D = True
      DefaultColWidth = 21
      FixedColor = 15788513
      FixedCols = 2
      RowCount = 16
      FixedRows = 0
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = []
      Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goDrawFocusSelected]
      ParentCtl3D = False
      ParentFont = False
      ScrollBars = ssVertical
      TabOrder = 11
      OnClick = StringGrid2Click
      OnDrawCell = StringGrid2DrawCell
      OnSelectCell = StringGrid2SelectCell
      ColWidths = (
        238
        61
        21
        21
        21
        21
        21
        21
        21
        21
        21
        21
        21
        21
        21
        21
        21
        21
        21
        21
        21
        21
        21
        21
        21
        21
        21
        21
        21
        21
        21
        21
        21
        21
        21
        21
        19
        112)
      RowHeights = (
        24
        24
        24
        24
        24
        24
        24
        24
        24
        24
        24
        24
        24
        24
        24
        24)
    end
    object Panel20: TPanel
      Left = 1029
      Top = 4
      Width = 21
      Height = 49
      Color = 15004142
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 1
      object LabelNIGT: TLabel
        Left = 6
        Top = 19
        Width = 9
        Height = 13
        Caption = 'S'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548
        Font.Style = []
        ParentFont = False
      end
    end
    object PanelEVEN: TPanel
      Left = 1007
      Top = 4
      Width = 21
      Height = 49
      Color = 15004142
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 2
      object LabelEVEN: TLabel
        Left = 6
        Top = 19
        Width = 9
        Height = 13
        Caption = 'N'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548
        Font.Style = []
        ParentFont = False
      end
    end
    object PanelDAY: TPanel
      Left = 985
      Top = 4
      Width = 21
      Height = 49
      Color = 15004142
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 3
      object LabelDAY: TLabel
        Left = 7
        Top = 19
        Width = 9
        Height = 13
        Alignment = taCenter
        Caption = 'D'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548
        Font.Style = []
        ParentFont = False
      end
    end
    object Panel11: TPanel
      Left = 3
      Top = 4
      Width = 237
      Height = 49
      Color = 15004142
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 0
      object Label2: TLabel
        Left = 88
        Top = 19
        Width = 92
        Height = 12
        Caption = #51649#51333'/'#51649#44553'/'#49457#47749
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label21: TLabel
        Left = 15
        Top = 19
        Width = 18
        Height = 12
        Alignment = taCenter
        Caption = 'No.'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clMaroon
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object Label22: TLabel
        Left = 33
        Top = 19
        Width = 6
        Height = 12
        Alignment = taCenter
        Caption = '/'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clMaroon
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
    end
    object StringGrid3: TStringGrid
      Left = 1
      Top = 461
      Width = 1184
      Height = 105
      Color = 15528675
      ColCount = 41
      Ctl3D = True
      DefaultColWidth = 21
      Enabled = False
      FixedColor = 14475748
      RowCount = 4
      FixedRows = 0
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goDrawFocusSelected]
      ParentCtl3D = False
      ParentFont = False
      ScrollBars = ssNone
      TabOrder = 4
      OnDrawCell = StringGrid3DrawCell
      ColWidths = (
        298
        21
        21
        21
        21
        21
        21
        21
        21
        21
        21
        21
        21
        21
        21
        21
        21
        21
        21
        21
        21
        21
        21
        21
        21
        21
        21
        21
        21
        21
        21
        21
        21
        21
        21
        16
        21
        18
        21
        31
        43)
      RowHeights = (
        24
        24
        24
        24)
    end
    object Panel10: TPanel
      Left = 827
      Top = 566
      Width = 351
      Height = 35
      BevelInner = bvRaised
      BevelOuter = bvLowered
      Ctl3D = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentCtl3D = False
      ParentFont = False
      TabOrder = 6
      object BitBtnsave: TBitBtn
        Left = 134
        Top = 3
        Width = 66
        Height = 29
        Caption = #51200#51109
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        TabOrder = 0
        OnClick = BitBtnsaveClick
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
        Spacing = 6
      end
      object BitBtnexit: TBitBtn
        Left = 278
        Top = 3
        Width = 69
        Height = 29
        Cursor = 150
        Caption = #51333#47308
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        TabOrder = 1
        OnClick = BitBtnexitClick
        Kind = bkClose
        Spacing = 6
      end
      object bbt_find: TBitBtn
        Left = 69
        Top = 3
        Width = 66
        Height = 29
        Caption = #51312#54924
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 2
        OnClick = bbt_findClick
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
      object bbt_Delete: TBitBtn
        Left = 3
        Top = 3
        Width = 66
        Height = 29
        Caption = #49325#51228
        TabOrder = 3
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
      object bbt_Preview: TBitBtn
        Tag = 1
        Left = 201
        Top = 4
        Width = 76
        Height = 28
        Caption = #48120#47532#48372#44592
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 4
        OnClick = bbt_PreviewClick
        Glyph.Data = {
          6E040000424D6E04000000000000360000002800000013000000120000000100
          18000000000038040000CE0E0000C40E00000000000000000000BFBFBFBFBFBF
          BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
          BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFBF
          BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
          BFBFBF000000BFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFBFBFBFBFBF
          BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF00000000
          7F7F000000BFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
          BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000007F7F7F7F00BFBF
          BFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
          BFBFBFBFBFBFBFBFBFBFBFBFBFBF000000007F7F7F7F00BFBFBFBFBFBFBFBFBF
          BFBFBF000000BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
          BFBFBFBFBFBFBF000000007F7F7F7F00BFBFBFBFBFBFBFBFBFBFBFBFBFBFBF00
          0000BFBFBFBFBFBFBFBFBFBFBFBF0000000000000000000000007F7F7FBFBFBF
          000000FFFFFF7F7F00BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000BFBF
          BFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBF0000000000007F7F0000
          0000BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBF
          000000BFBFBFFFFF00FFFFFFFFFFFFFFFFFFFFFF00000000000000BFBFBFBFBF
          BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBF000000BFBFBFFF
          FF00FFFF00BFBFBF7F7F007F7F00FFFFFFFFFF000000007F7F7FBFBFBFBFBFBF
          BFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBF000000FFFF00FFFF00FFFF
          00FFFF00FFFF00BFBFBF7F7F00FFFFFFBFBFBF000000BFBFBFBFBFBFBFBFBFBF
          BFBFBFBFBFBFBFBFBFBFBF000000BFBFBF000000FFFF00FFFFFFFFFF00FFFF00
          FFFF00FFFF007F7F00FFFFFFBFBFBF000000BFBFBFBFBFBFBFBFBFBFBFBFBFBF
          BFBFBFBFBFBFBF000000BFBFBF000000FFFF00FFFFFFFFFF00FFFF00FFFFFFFF
          FF00BFBFBFFFFFFFBFBFBF000000BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
          BFBFBF000000BFBFBFBFBFBFBFBFBFFFFF00FFFFFFFFFF00FFFF00FFFF00FFFF
          00FFFF00000000000000BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF00
          0000BFBFBF000000000000BFBFBFFFFF00FFFFFFFFFFFFFFFFFFFFFF00BFBFBF
          BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000BFBF
          BFBFBFBF000000000000BFBFBFFFFF00FFFF00BFBFBFBFBFBF000000BFBFBFBF
          BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBF
          BFBFBF000000BFBFBF000000000000000000000000BFBFBFBFBFBFBFBFBFBFBF
          BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFBF
          BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
          BFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000}
        NumGlyphs = 2
      end
    end
    object Panel6: TPanel
      Left = 1
      Top = 566
      Width = 362
      Height = 35
      BevelOuter = bvLowered
      Ctl3D = True
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentCtl3D = False
      ParentFont = False
      TabOrder = 7
      object Clearbtn: TSpeedButton
        Tag = 1
        Left = 3
        Top = 3
        Width = 50
        Height = 30
        Hint = #51648#50864#44592' '#47784#46300
        GroupIndex = 1
        Caption = 'Clear'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlue
        Font.Height = -12
        Font.Name = #44404#47548
        Font.Style = []
        ParentFont = False
        ParentShowHint = False
        ShowHint = False
        OnClick = ClearbtnClick
      end
      object SButtonIMODE: TSpeedButton
        Tag = 1
        Left = 52
        Top = 3
        Width = 56
        Height = 30
        Hint = #51649#51217' '#51077#47141#47784#46300
        GroupIndex = 1
        Caption = 'I-Mode'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlue
        Font.Height = -12
        Font.Name = #44404#47548
        Font.Style = []
        ParentFont = False
        ParentShowHint = False
        ShowHint = False
        OnClick = SButtonIMODEClick
      end
      object Speed1: TSpeedButton
        Tag = 1
        Left = 107
        Top = 3
        Width = 50
        Height = 30
        Hint = #51068#51649
        GroupIndex = 2
        Down = True
        Caption = 'D'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548
        Font.Style = []
        ParentFont = False
        ParentShowHint = False
        ShowHint = True
        OnClick = SpeedBtnClick
      end
      object Speed2: TSpeedButton
        Tag = 2
        Left = 158
        Top = 3
        Width = 50
        Height = 30
        Hint = #49689#51649
        GroupIndex = 2
        Caption = 'N'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clRed
        Font.Height = -13
        Font.Name = #44404#47548
        Font.Style = []
        ParentFont = False
        ParentShowHint = False
        ShowHint = True
        OnClick = SpeedBtnClick
      end
      object Speed3: TSpeedButton
        Tag = 3
        Left = 208
        Top = 3
        Width = 50
        Height = 30
        Hint = #53664#50836#44540#47924
        GroupIndex = 2
        Caption = 'S'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlue
        Font.Height = -13
        Font.Name = #44404#47548
        Font.Style = []
        ParentFont = False
        ParentShowHint = False
        ShowHint = True
        OnClick = SpeedBtnClick
      end
      object Speed4: TSpeedButton
        Tag = 2
        Left = 258
        Top = 3
        Width = 51
        Height = 30
        Hint = #51068#51649'+'#49689#51649'(1'#47749#51060' '#44277#55092#51068' '#49689#51649#44284' '#45817#51649' '#47784#46160' '#54644#45817#46112' '#44221#50864' '#49440#53469')'
        GroupIndex = 2
        Caption = 'A'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clFuchsia
        Font.Height = -13
        Font.Name = #44404#47548
        Font.Style = [fsBold]
        ParentFont = False
        ParentShowHint = False
        ShowHint = True
        OnClick = SpeedBtnClick
      end
      object Speed5: TSpeedButton
        Tag = 2
        Left = 309
        Top = 3
        Width = 51
        Height = 30
        Hint = #49689#51649'+'#53664#50836#44540#47924'(1'#47749#51060' '#53664#50836#51068' '#49689#51649#44284' '#53664#50836#44540#47924' '#47784#46160' '#54644#45817#46112' '#44221#50864' '#49440#53469')'
        GroupIndex = 2
        Caption = 'B'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clMaroon
        Font.Height = -13
        Font.Name = #44404#47548
        Font.Style = [fsBold]
        ParentFont = False
        ParentShowHint = False
        ShowHint = True
        OnClick = SpeedBtnClick
      end
      object Speed6: TSpeedButton
        Tag = 2
        Left = 373
        Top = 3
        Width = 51
        Height = 30
        GroupIndex = 2
        Caption = 'C'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clMaroon
        Font.Height = -13
        Font.Name = #44404#47548
        Font.Style = [fsBold]
        ParentFont = False
        ParentShowHint = False
        ShowHint = True
        Visible = False
        OnClick = SpeedBtnClick
      end
      object Speed7: TSpeedButton
        Tag = 2
        Left = 411
        Top = 3
        Width = 56
        Height = 30
        GroupIndex = 2
        Caption = 'Z'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548
        Font.Style = []
        ParentFont = False
        ParentShowHint = False
        ShowHint = True
        Visible = False
        OnClick = SpeedBtnClick
      end
    end
    object EditCOM: TEdit
      Left = 358
      Top = 116
      Width = 41
      Height = 21
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 1
      ParentFont = False
      TabOrder = 8
      Visible = False
      OnEnter = EditCOMEnter
      OnExit = EditCOMExit
      OnKeyDown = EditCOMKeyDown
    end
    object EditOFFS: TEdit
      Left = 953
      Top = 114
      Width = 41
      Height = 21
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 6
      ParentFont = False
      TabOrder = 9
      Visible = False
      OnEnter = EditOFFSEnter
      OnExit = EditOFFSExit
      OnKeyDown = EditOFFSKeyDown
    end
    object EditPOFFS: TEdit
      Left = 142
      Top = 92
      Width = 41
      Height = 21
      Ctl3D = True
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentCtl3D = False
      ParentFont = False
      TabOrder = 10
      Visible = False
      OnEnter = EditPOFFSEnter
      OnExit = EditPOFFSExit
      OnKeyDown = EditPOFFSKeyDown
    end
    object Panel5: TPanel
      Left = 1070
      Top = 4
      Width = 132
      Height = 50
      Color = 15004142
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 5
      object Label10: TLabel
        Left = -10
        Top = -4
        Width = 12
        Height = 12
        Alignment = taCenter
        Caption = #48708
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clMaroon
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object Label11: TLabel
        Left = 79
        Top = 21
        Width = 12
        Height = 12
        Alignment = taCenter
        Caption = #44256
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clMaroon
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object Label13: TLabel
        Left = 23
        Top = 21
        Width = 12
        Height = 12
        Alignment = taCenter
        Caption = #48708
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clMaroon
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
    end
    object Panel3: TPanel
      Left = 241
      Top = 4
      Width = 61
      Height = 49
      Color = 15004142
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 13
      object Label1: TLabel
        Left = 16
        Top = 12
        Width = 12
        Height = 12
        Alignment = taCenter
        Caption = #44060
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clMaroon
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object Label4: TLabel
        Left = 32
        Top = 12
        Width = 12
        Height = 12
        Alignment = taCenter
        Caption = #51064
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clMaroon
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object Label8: TLabel
        Left = 32
        Top = 26
        Width = 12
        Height = 12
        Alignment = taCenter
        Caption = #54840
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clMaroon
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object Label9: TLabel
        Left = 16
        Top = 26
        Width = 12
        Height = 12
        Alignment = taCenter
        Caption = #48264
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clMaroon
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
    end
    object Panel2: TPanel
      Left = 1050
      Top = 4
      Width = 21
      Height = 49
      Color = 15004142
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 14
      object Label14: TLabel
        Left = 6
        Top = 19
        Width = 8
        Height = 13
        Caption = 'T'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = #44404#47548
        Font.Style = []
        ParentFont = False
      end
    end
    object Memo1: TMemo
      Left = 344
      Top = 312
      Width = 481
      Height = 137
      ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
      Lines.Strings = (
        'Memo1')
      TabOrder = 15
      Visible = False
    end
    object BitBtnprint: TBitBtn
      Left = 562
      Top = 569
      Width = 66
      Height = 29
      Caption = #52636#47141
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 16
      Visible = False
      OnClick = BitBtnprintClick
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000130B0000130B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00300000000000
        00033FFFFFFFFFFFFFFF0888888888888880777777777777777F088888888888
        8880777777777777777F0000000000000000FFFFFFFFFFFFFFFF0F8F8F8F8F8F
        8F80777777777777777F08F8F8F8F8F8F9F0777777777777777F0F8F8F8F8F8F
        8F807777777777777F7F0000000000000000777777777777777F3330FFFFFFFF
        03333337F3FFFF3F7F333330F0000F0F03333337F77773737F333330FFFFFFFF
        03333337F3FF3FFF7F333330F00F000003333337F773777773333330FFFF0FF0
        33333337F3FF7F3733333330F08F0F0333333337F7737F7333333330FFFF0033
        33333337FFFF7733333333300000033333333337777773333333}
      NumGlyphs = 2
      Spacing = 6
    end
  end
  object PrintDialog1: TPrintDialog
    Left = 702
    Top = 142
  end
  object PrinterSetupDialog1: TPrinterSetupDialog
    Left = 730
    Top = 134
  end
  object CDSet1: TADOQuery
    Connection = GADMCOS.ADOConn
    LockType = ltBatchOptimistic
    Parameters = <>
    SQL.Strings = (
      ' SELECT A.ID,A.NM,CODNAME, CODNAME1 FROM GAINSAMT A,GBSALBCT B,'
      '(SELECT CCD,CODNAME FROM CCCODEST'
      ' WHERE CODEGUBN = '#39'005'#39') C,'
      ' (SELECT CCD,CODNAME CODNAME1 FROM CCCODEST'
      ' WHERE CODEGUBN = '#39'007'#39') D'
      ' WHERE RTRIM(LTRIM(A.RET_DTE)) IS NULL'
      '   AND A.JOBTYPE_CD = C.CCD'
      '   AND A.POSRK_CD = D.CCD'
      '   AND A.ID = B.ID'
      '   AND A.DEPT_CD <> '#39'23AO'#39
      '   AND A.COST_UNT_CD LIKE '#39'11EA%'#39
      '   AND B.JOBTYPE1_CD = '#39'2'#39
      '   AND B.ID LIKE '#39'R%'#39
      ' UNION'
      ' SELECT BB.ID, BB.NM, CC.CODNAME, DD.CODNAME1 FROM GAINSAMT BB,'
      
        ' (SELECT A.ID, A.DTE, A.WKAT_CD, B.JOBTYPE1_CD FROM GAAPOINT A, ' +
        'GBSALBCT B'
      ' WHERE 1=1'
      ' AND A.ID = B.ID'
      ' AND A.DTE LIKE '#39'200803%'#39
      ' AND A.CLS_CD = '#39'51'#39
      ' AND B.JOBTYPE1_CD = '#39'2'#39
      ' AND A.BLN_CD = '#39'23AO'#39') AA,'
      ' (SELECT CCD,CODNAME FROM CCCODEST'
      '  WHERE CODEGUBN = '#39'005'#39') CC,'
      ' (SELECT CCD,CODNAME CODNAME1 FROM CCCODEST'
      '  WHERE CODEGUBN = '#39'007'#39') DD'
      ' WHERE BB.ID = AA.ID'
      ' AND BB.JOBTYPE_CD = CC.CCD'
      ' AND BB.POSRK_CD = DD.CCD'
      ' AND AA.WKAT_CD LIKE '#39'11EA%'#39
      '   AND AA.JOBTYPE1_CD = '#39'2'#39
      '   AND AA.ID LIKE '#39'R%'#39)
    Left = 288
    Top = 232
    object CDSet1ID: TStringField
      FieldName = 'ID'
      Size = 5
    end
    object CDSet1NM: TStringField
      FieldName = 'NM'
      Size = 10
    end
    object CDSet1CODNAME: TStringField
      FieldName = 'CODNAME'
      Size = 100
    end
    object CDSet1CODNAME1: TStringField
      FieldName = 'CODNAME1'
      Size = 100
    end
  end
  object DS1: TDataSource
    DataSet = CDSet1
    Left = 325
    Top = 236
  end
  object DS2: TDataSource
    DataSet = CDSet2
    Left = 326
    Top = 317
  end
  object CDSet2: TADOQuery
    Connection = GADMCOS.ADOConn
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      ' SELECT ID,SUBSTRING(ONWTCH_DTE,7,2)    DAY,'
      
        '         CASE WHEN SUM(CONVERT(INTEGER,ONWTCH_CD)) = 1 AND SUM(C' +
        'ONVERT(INTEGER,HOLI_YN)) IS NULL AND SUM(CONVERT(INTEGER,SAT_CD)' +
        ') IS NULL THEN '#39'D'#39' ELSE '#39#39' END D_WORK,'
      
        '         CASE WHEN SUM(CONVERT(INTEGER,ONWTCH_CD)) IS NULL  AND ' +
        'SUM(CONVERT(INTEGER,HOLI_YN)) = 1 AND SUM(CONVERT(INTEGER,SAT_CD' +
        ')) IS NULL THEN '#39'N'#39' ELSE '#39#39' END N_WORK,'
      
        '         CASE WHEN SUM(CONVERT(INTEGER,ONWTCH_CD)) IS NULL  AND ' +
        'SUM(CONVERT(INTEGER,HOLI_YN)) IS NULL AND SUM(CONVERT(INTEGER,SA' +
        'T_CD)) = 1 THEN '#39'S'#39' ELSE '#39#39' END  S_WORK,'
      
        '         CASE WHEN SUM(CONVERT(INTEGER,ONWTCH_CD)) = 1  AND SUM(' +
        'CONVERT(INTEGER,HOLI_YN)) = 1 AND SUM(CONVERT(INTEGER,SAT_CD)) I' +
        'S NULL THEN '#39'A'#39' ELSE '#39#39' END  A_WORK,'
      
        '         CASE WHEN SUM(CONVERT(INTEGER,ONWTCH_CD)) IS NULL  AND ' +
        'SUM(CONVERT(INTEGER,HOLI_YN)) = 1 AND SUM(CONVERT(INTEGER,SAT_CD' +
        ')) = 1 THEN '#39'B'#39' ELSE '#39#39' END  B_WORK         '
      ' FROM GADANGPT'
      ' WHERE ONWTCH_DTE LIKE '#39'200804%'#39
      ' GROUP BY ID,SUBSTRING(ONWTCH_DTE,7,2)'
      ' ORDER BY ID,SUBSTRING(ONWTCH_DTE,7,2)'
      '')
    Left = 288
    Top = 296
    object CDSet2ID: TStringField
      FieldName = 'ID'
      Size = 5
    end
    object CDSet2DAY: TStringField
      FieldName = 'DAY'
      Size = 2
    end
    object CDSet2D_WORK: TStringField
      FieldName = 'D_WORK'
      Size = 1
    end
    object CDSet2N_WORK: TStringField
      FieldName = 'N_WORK'
      Size = 1
    end
    object CDSet2S_WORK: TStringField
      FieldName = 'S_WORK'
      Size = 1
    end
    object CDSet2A_WORK: TStringField
      FieldName = 'A_WORK'
      Size = 1
    end
    object CDSet2B_WORK: TStringField
      FieldName = 'B_WORK'
      Size = 1
    end
  end
end
