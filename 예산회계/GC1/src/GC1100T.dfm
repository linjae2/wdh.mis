object GC1100S: TGC1100S
  Left = 377
  Top = 239
  BorderStyle = bsSingle
  Caption = 'GC1100S  '#44208#49328#51204#54364#51312#54924
  ClientHeight = 632
  ClientWidth = 996
  Color = clBtnFace
  Font.Charset = HANGEUL_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = #44404#47548#52404
  Font.Style = []
  FormStyle = fsMDIChild
  OldCreateOrder = True
  Position = poScreenCenter
  Scaled = False
  Visible = True
  OnClose = FormClose
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 12
  object Splitter1: TSplitter
    Left = 0
    Top = 270
    Width = 996
    Height = 4
    Cursor = crVSplit
    Align = alTop
    Beveled = True
  end
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 996
    Height = 56
    Align = alTop
    TabOrder = 0
    object Label2: TLabel
      Left = 616
      Top = 10
      Width = 48
      Height = 12
      Caption = #44208#51032#44396#48516
    end
    object Label3: TLabel
      Left = 30
      Top = 33
      Width = 48
      Height = 12
      Caption = #51089#49457#48512#49436
    end
    object Label10: TLabel
      Left = 616
      Top = 33
      Width = 48
      Height = 12
      Caption = #51068#47144#48264#54840
    end
    object Label8: TLabel
      Left = 30
      Top = 10
      Width = 48
      Height = 12
      Caption = #49324' '#50629' '#51109
    end
    object Label21: TLabel
      Left = 464
      Top = 8
      Width = 18
      Height = 12
      Caption = ' - '
    end
    object Label24: TLabel
      Left = 715
      Top = 34
      Width = 18
      Height = 12
      Caption = ' - '
    end
    object Label30: TLabel
      Left = 287
      Top = 10
      Width = 72
      Height = 12
      Caption = #51648#52636#50696#51221#51068#51088
    end
    object Label1: TLabel
      Left = 287
      Top = 33
      Width = 72
      Height = 12
      Caption = #49888' '#52397'  '#48512' '#49436
    end
    object DBLCBox07: TDBLookupComboBox
      Left = 89
      Top = 6
      Width = 170
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'CCD'
      ListField = 'CODNAME'
      ListSource = GCCmnDMS.DS07
      TabOrder = 0
      OnKeyDown = BackKeyDown
      OnKeyPress = EnterKeyPress
    end
    object DTP1: TDateTimePicker
      Left = 374
      Top = 6
      Width = 97
      Height = 20
      Date = 36080.696226967600000000
      Time = 36080.696226967600000000
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 1
      OnKeyPress = EnterKeyPress
    end
    object DTP5: TDateTimePicker
      Left = 480
      Top = 6
      Width = 97
      Height = 20
      Date = 36304.346682754600000000
      Time = 36304.346682754600000000
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 2
      OnKeyPress = EnterKeyPress
    end
    object DBLCBox06: TDBLookupComboBox
      Left = 676
      Top = 6
      Width = 102
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'CCD'
      ListField = 'CODNAME'
      ListSource = DSSLP_CD
      TabOrder = 3
      OnClick = DBLCBox06Click
      OnKeyDown = BackKeyDown
      OnKeyPress = EnterKeyPress
    end
    object Edit1: TEdit
      Left = 89
      Top = 30
      Width = 48
      Height = 20
      CharCase = ecUpperCase
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 5
      TabOrder = 4
      OnChange = Edit1Change
      OnKeyPress = EnterKeyPress
    end
    object DBLCBoxCU: TDBLookupComboBox
      Left = 137
      Top = 30
      Width = 122
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'DEPT_CD'
      ListField = 'DEPT_NM'
      ListSource = GCCmnDMS.DSCU
      TabOrder = 5
      OnClick = DBLCBoxCUClick
      OnKeyDown = BackKeyDown
      OnKeyPress = EnterKeyPress
    end
    object Edit3: TEdit
      Left = 374
      Top = 30
      Width = 50
      Height = 20
      CharCase = ecUpperCase
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 5
      TabOrder = 6
      OnChange = Edit3Change
      OnKeyPress = EnterKeyPress
    end
    object DBLookupComboBox1: TDBLookupComboBox
      Left = 424
      Top = 30
      Width = 154
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'DEPT_CD'
      ListField = 'DEPT_NM'
      ListSource = GCCmnDMS.DSCU
      TabOrder = 7
      OnClick = DBLookupComboBox1Click
      OnKeyDown = BackKeyDown
      OnKeyPress = EnterKeyPress
    end
    object MEdit1: TMaskEdit
      Left = 675
      Top = 30
      Width = 46
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 3
      TabOrder = 8
      OnKeyPress = EnterKeyPress
    end
    object MEdit2: TMaskEdit
      Left = 732
      Top = 30
      Width = 46
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 3
      TabOrder = 9
      OnKeyPress = EnterKeyPress
    end
    object chkSum: TCheckBox
      Left = 818
      Top = 35
      Width = 133
      Height = 17
      Caption = 'Summary '#51312#54924
      Font.Charset = HANGEUL_CHARSET
      Font.Color = 29411
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 10
    end
    object BitBtnSel: TBitBtn
      Left = 818
      Top = 6
      Width = 85
      Height = 26
      Hint = #51312#44148#50640' '#47582#45716' '#51088#47308#47484' '#51312#54924#54616#44256' '#50630#51004#47732' '#49888#44508#46321#47197#54624#49688' '#51080#49845#45768#45796'.'
      Caption = #51312#54924'(&F)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlue
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 11
      OnClick = BitBtnSelClick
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
    object BBt_AllDelete: TBitBtn
      Left = 904
      Top = 6
      Width = 85
      Height = 26
      Hint = #49440#53469#54620' '#51088#47308#47484' '#49325#51228#54633#45768#45796'.'
      Caption = #49325#51228'(&D)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlue
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 12
      OnClick = BBt_AllDeleteClick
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
    object bbtnDateSelector: TBitBtn
      Left = 579
      Top = 6
      Width = 20
      Height = 20
      Hint = 'getSearchDateRange(DTPR1, DTPR2);'
      Caption = #9679#9679#9679
      Font.Charset = HANGEUL_CHARSET
      Font.Color = 4227327
      Font.Height = -4
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 13
      OnClick = bbtnDateSelectorClick
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 274
    Width = 996
    Height = 317
    Align = alClient
    BevelInner = bvLowered
    BevelOuter = bvNone
    BorderWidth = 4
    TabOrder = 1
    object Panel6: TPanel
      Left = 5
      Top = 5
      Width = 737
      Height = 307
      Align = alClient
      BevelInner = bvLowered
      BorderWidth = 4
      TabOrder = 1
      object DBGrid1: TDBGrid
        Left = 6
        Top = 35
        Width = 725
        Height = 191
        Align = alClient
        BorderStyle = bsNone
        DataSource = DS1
        ImeName = #54620#44397#50612'('#54620#44544')'
        Options = [dgTitles, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit]
        ReadOnly = True
        TabOrder = 0
        TitleFont.Charset = HANGEUL_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -12
        TitleFont.Name = #44404#47548#52404
        TitleFont.Style = []
        OnEnter = DBGrid1Enter
        OnKeyPress = DBGrid1KeyPress
        Columns = <
          item
            Expanded = False
            FieldName = 'CaRowNo'
            Title.Alignment = taCenter
            Width = 26
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'LuHOSPI'
            Title.Alignment = taCenter
            Title.Caption = #49324#50629#51109
            Width = 43
            Visible = True
          end
          item
            Alignment = taCenter
            Expanded = False
            FieldName = 'ACCT_CD'
            Title.Alignment = taCenter
            Title.Caption = #44228#51221
            Width = 44
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'LuACCT_CD'
            Title.Alignment = taCenter
            Width = 126
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'TITLE'
            Title.Alignment = taCenter
            Title.Caption = #54408' '#47749
            Width = 227
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'D_MONY'
            Title.Alignment = taCenter
            Title.Caption = #52264#48320#44552#50529
            Width = 115
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'C_MONY'
            Title.Alignment = taCenter
            Title.Caption = #45824#48320#44552#50529
            Width = 114
            Visible = True
          end>
      end
      object DBMemo1: TDBMemo
        Left = 6
        Top = 250
        Width = 725
        Height = 51
        Align = alBottom
        BorderStyle = bsNone
        DataField = 'COMMENTS'
        DataSource = DS1
        ImeName = #54620#44397#50612'('#54620#44544')'
        ReadOnly = True
        ScrollBars = ssVertical
        TabOrder = 1
      end
      object Panel8: TPanel
        Left = 6
        Top = 226
        Width = 725
        Height = 24
        Align = alBottom
        Alignment = taLeftJustify
        BorderWidth = 8
        Caption = #51201'  '#50836
        TabOrder = 2
      end
      object Panel4: TPanel
        Left = 6
        Top = 6
        Width = 725
        Height = 29
        Align = alTop
        Enabled = False
        TabOrder = 3
        object Label5: TLabel
          Left = 413
          Top = 8
          Width = 52
          Height = 12
          Caption = #54633#44228#44552#50529
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clPurple
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label31: TLabel
          Left = 177
          Top = 8
          Width = 52
          Height = 12
          Caption = #51204#54364#48264#54840
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clPurple
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
        end
        object Label29: TLabel
          Left = 7
          Top = 8
          Width = 52
          Height = 12
          Caption = #46321#47197#51068#51088
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clPurple
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
        end
        object PnlD_MONY: TPanel
          Left = 469
          Top = 5
          Width = 116
          Height = 18
          Alignment = taRightJustify
          BevelOuter = bvLowered
          BorderWidth = 4
          Color = 14342874
          TabOrder = 0
        end
        object PnlC_MONY: TPanel
          Left = 587
          Top = 5
          Width = 114
          Height = 18
          Alignment = taRightJustify
          BevelOuter = bvLowered
          BorderWidth = 4
          Color = 14342874
          TabOrder = 1
        end
        object PnlSEQNO: TPanel
          Left = 233
          Top = 5
          Width = 48
          Height = 18
          BevelOuter = bvLowered
          BorderWidth = 4
          Color = 14342874
          TabOrder = 2
        end
        object StaticText1: TPanel
          Left = 63
          Top = 5
          Width = 100
          Height = 18
          BevelOuter = bvLowered
          BorderWidth = 4
          Color = 14342874
          TabOrder = 3
        end
        object DBLCBoxSLP_CD: TDBLookupComboBox
          Left = 887
          Top = 4
          Width = 65
          Height = 20
          ImeName = #54620#44397#50612'('#54620#44544')'
          KeyField = 'CCD'
          ListField = 'CODNAME'
          ListSource = GCCmnDMS.DS06
          TabOrder = 4
          Visible = False
          OnKeyPress = EnterKeyPress
        end
      end
      object stgd_Data: TAdvStringGrid
        Left = 304
        Top = 123
        Width = 425
        Height = 94
        Cursor = crDefault
        ColCount = 10
        DefaultRowHeight = 21
        RowCount = 5
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Tahoma'
        Font.Style = []
        Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRangeSelect, goDrawFocusSelected]
        ParentFont = False
        ScrollBars = ssBoth
        TabOrder = 4
        Visible = False
        ActiveCellFont.Charset = DEFAULT_CHARSET
        ActiveCellFont.Color = clWindowText
        ActiveCellFont.Height = -11
        ActiveCellFont.Name = 'MS Sans Serif'
        ActiveCellFont.Style = [fsBold]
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
        FixedColWidth = 15
        FixedFont.Charset = DEFAULT_CHARSET
        FixedFont.Color = clWindowText
        FixedFont.Height = -11
        FixedFont.Name = 'Tahoma'
        FixedFont.Style = [fsBold]
        FloatFormat = '%.2f'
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
        Version = '5.8.7.0'
        ColWidths = (
          15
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
    end
    object Panel5: TPanel
      Left = 742
      Top = 5
      Width = 249
      Height = 307
      Align = alRight
      Enabled = False
      TabOrder = 0
      object Label11: TLabel
        Left = 6
        Top = 146
        Width = 60
        Height = 12
        Caption = #49345'  '#45824'  '#52376
      end
      object Label12: TLabel
        Left = 6
        Top = 190
        Width = 60
        Height = 12
        AutoSize = False
        Caption = #51008'      '#54665
      end
      object Label13: TLabel
        Left = 6
        Top = 211
        Width = 60
        Height = 12
        AutoSize = False
        Caption = #44228'      '#51340
      end
      object Label14: TLabel
        Left = 6
        Top = 233
        Width = 60
        Height = 12
        AutoSize = False
        Caption = #44288#47532'  '#48264#54840
      end
      object lbl_Contactno: TLabel
        Left = 6
        Top = 256
        Width = 60
        Height = 12
        AutoSize = False
        Caption = #44228#50557'  '#48264#54840
        Visible = False
      end
      object lbl_FundsCd: TLabel
        Left = 6
        Top = 256
        Width = 60
        Height = 12
        AutoSize = False
        Caption = #45824#49345'  '#44228#51221
        Visible = False
      end
      object lbl_SubmDte: TLabel
        Left = 6
        Top = 279
        Width = 60
        Height = 12
        Alignment = taRightJustify
        AutoSize = False
        Caption = #45225#51077'  '#44592#44036
        Visible = False
      end
      object Label9: TLabel
        Left = 6
        Top = 98
        Width = 60
        Height = 12
        AutoSize = False
        Caption = #49888#52397'  '#48512#49436
      end
      object Label23: TLabel
        Left = 6
        Top = 54
        Width = 60
        Height = 12
        AutoSize = False
        Caption = #49324#50629#51109#44396#48516
      end
      object Label25: TLabel
        Left = 6
        Top = 76
        Width = 60
        Height = 12
        AutoSize = False
        Caption = #51089#49457'  '#48512#49436
      end
      object Label22: TLabel
        Left = 6
        Top = 10
        Width = 60
        Height = 12
        Alignment = taRightJustify
        AutoSize = False
        Caption = #51648#52636#50696#51221#51068
      end
      object Label7: TLabel
        Left = 6
        Top = 32
        Width = 60
        Height = 12
        AutoSize = False
        Caption = #51088#44552'  '#51333#47448
      end
      object Bevel1: TBevel
        Left = -7
        Top = 118
        Width = 256
        Height = 9
        Shape = bsTopLine
      end
      object DBEdit1: TDBEdit
        Left = 72
        Top = 143
        Width = 172
        Height = 20
        CharCase = ecUpperCase
        Color = 14342874
        DataField = 'VENDOR'
        DataSource = DS1
        ImeName = #54620#44397#50612'('#54620#44544')'
        ReadOnly = True
        TabOrder = 0
        OnKeyPress = EnterKeyPress
      end
      object DBLCBox08: TDBLookupComboBox
        Left = 72
        Top = 187
        Width = 172
        Height = 20
        Color = 14342874
        DataField = 'BNK_CD'
        DataSource = DS1
        ImeName = #54620#44397#50612'('#54620#44544')'
        KeyField = 'CCD'
        ListField = 'CODNAME'
        ListSource = GCCmnDMS.DS08
        ReadOnly = True
        TabOrder = 1
        OnKeyPress = EnterKeyPress
      end
      object DBEdit4: TDBEdit
        Left = 72
        Top = 230
        Width = 172
        Height = 20
        Color = 14342874
        DataField = 'MGTNO'
        DataSource = DS1
        ImeName = #54620#44397#50612'('#54620#44544')'
        ReadOnly = True
        TabOrder = 2
        OnKeyPress = EnterKeyPress
      end
      object DBE_ContactNo: TDBEdit
        Left = 73
        Top = 252
        Width = 172
        Height = 20
        CharCase = ecUpperCase
        Color = 14342874
        DataField = 'CONTACT_NO'
        DataSource = DSRplcot
        ImeName = #54620#44397#50612'('#54620#44544')'
        TabOrder = 3
        Visible = False
        OnKeyPress = EnterKeyPress
      end
      object DBE_FundsCd: TDBEdit
        Left = 72
        Top = 252
        Width = 172
        Height = 20
        CharCase = ecUpperCase
        Color = 14342874
        DataField = 'FUNDS_CD'
        DataSource = DS1
        ImeName = #54620#44397#50612'('#54620#44544')'
        TabOrder = 4
        Visible = False
        OnKeyPress = EnterKeyPress
      end
      object DBE_SubmDte: TDBEdit
        Left = 73
        Top = 274
        Width = 172
        Height = 20
        CharCase = ecUpperCase
        Color = 14342874
        DataField = 'SUBM_DTE'
        DataSource = DSRplcot
        ImeName = #54620#44397#50612'('#54620#44544')'
        TabOrder = 5
        Visible = False
        OnKeyPress = EnterKeyPress
      end
      object DBEdit5: TDBEdit
        Left = 72
        Top = 208
        Width = 172
        Height = 20
        CharCase = ecUpperCase
        Color = 14342874
        DataField = 'ACCNO'
        DataSource = DS1
        ImeName = #54620#44397#50612'('#54620#44544')'
        ReadOnly = True
        TabOrder = 6
        OnKeyPress = EnterKeyPress
      end
      object DBLC_FundsCd: TDBEdit
        Left = 72
        Top = 274
        Width = 172
        Height = 20
        CharCase = ecUpperCase
        Color = 14342874
        DataField = 'LuFUNDS_CD'
        DataSource = DS1
        ImeName = #54620#44397#50612'('#54620#44544')'
        TabOrder = 7
        Visible = False
        OnKeyPress = EnterKeyPress
      end
      object DBLCBoxVC: TDBLookupComboBox
        Left = 72
        Top = 165
        Width = 172
        Height = 20
        Color = 14342874
        DataField = 'VENDOR'
        DataSource = DS1
        ImeName = #54620#44397#50612'('#54620#44544')'
        KeyField = 'DEPT_CD'
        ListField = 'DEPT_NM'
        ListSource = GCCmnDMS.DSCU
        TabOrder = 8
        OnKeyPress = EnterKeyPress
      end
      object DBEdit2: TDBEdit
        Left = 72
        Top = 94
        Width = 43
        Height = 20
        CharCase = ecUpperCase
        Color = 14342874
        DataField = 'COST_UNT'
        DataSource = DS1
        ImeMode = imSAlpha
        ImeName = #54620#44397#50612'('#54620#44544')'
        TabOrder = 9
        OnChange = DBEdit2Change
        OnKeyPress = EnterKeyPress
      end
      object DBLCBoxHOSPI: TDBLookupComboBox
        Left = 72
        Top = 50
        Width = 172
        Height = 20
        Color = 14342874
        DataField = 'HOSPI'
        DataSource = DS1
        ImeName = #54620#44397#50612'('#54620#44544')'
        KeyField = 'CCD'
        ListField = 'CODNAME'
        ListSource = GCCmnDMS.DS07
        ReadOnly = True
        TabOrder = 10
        OnKeyPress = EnterKeyPress
      end
      object Edit2: TDBEdit
        Left = 72
        Top = 72
        Width = 43
        Height = 20
        CharCase = ecUpperCase
        Color = 14342874
        DataField = 'DEPT_CD'
        DataSource = DS1
        ImeMode = imSAlpha
        ImeName = #54620#44397#50612'('#54620#44544')'
        TabOrder = 11
        OnChange = Edit2Change
        OnKeyPress = EnterKeyPress
      end
      object DBLCBoxCU0: TDBLookupComboBox
        Left = 114
        Top = 72
        Width = 131
        Height = 20
        Color = 14342874
        DataField = 'DEPT_CD'
        DataSource = DS1
        ImeName = #54620#44397#50612'('#54620#44544')'
        KeyField = 'DEPT_CD'
        ListField = 'DEPT_NM'
        ListSource = GCCmnDMS.DSCU
        ReadOnly = True
        TabOrder = 12
        OnKeyPress = EnterKeyPress
      end
      object DTP6: TDateTimePicker
        Left = 72
        Top = 6
        Width = 172
        Height = 20
        Date = 36304.452002430600000000
        Time = 36304.452002430600000000
        Color = 14342874
        ImeName = #54620#44397#50612'('#54620#44544')'
        TabOrder = 13
        TabStop = False
        OnKeyPress = EnterKeyPress
      end
      object DBLCBox01: TDBLookupComboBox
        Left = 72
        Top = 28
        Width = 172
        Height = 20
        Color = 14342874
        DataField = 'FUNDS_KND_CD'
        DataSource = DS1
        ImeName = #54620#44397#50612'('#54620#44544')'
        KeyField = 'CCD'
        ListField = 'CODNAME'
        ListSource = GCCmnDMS.DS01
        ReadOnly = True
        TabOrder = 14
        OnKeyPress = EnterKeyPress
      end
      object DBLCBoxCU1: TDBLookupComboBox
        Left = 114
        Top = 94
        Width = 131
        Height = 20
        Color = 14342874
        DataField = 'COST_UNT'
        DataSource = DS1
        ImeName = #54620#44397#50612'('#54620#44544')'
        KeyField = 'DEPT_CD'
        ListField = 'DEPT_NM'
        ListSource = GCCmnDMS.DSCU
        ReadOnly = True
        TabOrder = 15
        OnKeyPress = EnterKeyPress
      end
      object RBtn1: TRadioButton
        Left = 11
        Top = 124
        Width = 63
        Height = 15
        Caption = #44144#47000#52376
        TabOrder = 16
        OnClick = RBtn1Click
        OnKeyPress = EnterKeyPress
      end
      object RBtn2: TRadioButton
        Left = 74
        Top = 124
        Width = 63
        Height = 13
        Caption = #48512' '#49436
        TabOrder = 17
        OnClick = RBtn1Click
        OnKeyPress = EnterKeyPress
      end
      object rbtn4: TRadioButton
        Left = 134
        Top = 124
        Width = 63
        Height = 13
        Caption = #44060' '#51064
        TabOrder = 18
        OnClick = RBtn1Click
        OnKeyPress = EnterKeyPress
      end
      object RBtn3: TRadioButton
        Left = 189
        Top = 124
        Width = 54
        Height = 15
        Caption = #44592' '#53440
        TabOrder = 19
        OnClick = RBtn1Click
        OnKeyPress = EnterKeyPress
      end
    end
  end
  object Panel3: TPanel
    Left = 0
    Top = 591
    Width = 996
    Height = 41
    Align = alBottom
    TabOrder = 2
    object BTn_PrintAll: TBitBtn
      Left = 94
      Top = 5
      Width = 116
      Height = 30
      Hint = #44144#47000#52376#51221#48372#47484' '#52636#47141#54633#45768#45796'.'
      Caption = #51204#52404#52636#47141'(&A)'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      OnClick = BTn_PrintAllClick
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
    end
    object btn_Close: TBitBtn
      Left = 904
      Top = 5
      Width = 85
      Height = 30
      Hint = #51089#50629#51012' '#51333#47308#54633#45768#45796'.'
      Caption = #51333#47308'(&X)'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 1
      OnClick = btn_CloseClick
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
    object bbt_Print: TBitBtn
      Left = 8
      Top = 5
      Width = 85
      Height = 30
      Hint = #44144#47000#52376#51221#48372#47484' '#52636#47141#54633#45768#45796'.'
      Caption = #52636#47141'(&P)'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 2
      OnClick = bbt_PrintClick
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
    end
    object chk_Bujang: TCheckBox
      Left = 401
      Top = 14
      Width = 117
      Height = 17
      Caption = #44288#47532#48512#51109' '#44208#51116
      TabOrder = 3
      Visible = False
    end
    object bbt_Excel: TBitBtn
      Left = 211
      Top = 5
      Width = 112
      Height = 30
      Hint = 'EXCEL'#47196' '#51200#51109#54633#45768#45796'.'
      Caption = #50641#49472#51200#51109
      ParentShowHint = False
      ShowHint = True
      TabOrder = 4
      OnClick = bbt_ExcelClick
      Glyph.Data = {
        B6050000424DB605000000000000360000002800000015000000160000000100
        18000000000080050000CE0E0000D80E00000000000000000000BFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF00BFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF00BFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BF0000FF0000FF7F7F007F7F007F7F007F7F007F7F007F7F00007F7F7F7F7F7F
        7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7FBFBF
        BF0000FF0000FFFFFF00FFFF00FFFF00FFFF00FFFFFFBFBFBF00FFFF007F7F00
        7F7F007F7F007F7F007F7F007F7F007F7F007F7F007F7F007F7F000000FF0000
        FF0000FF0000FF0000FF0000FFFFFF00FFFFFFBFBFBFBFBFBF00BFBFBFFFFF00
        7F7F007F7F007F7F007F7F007F7F007F7F007F7F007F7F00BFBFBF0000FF0000
        FF0000FF0000FF0000FF0000FFFFFFFFBFBFBFBFBFBFBFBFBF00BFBFBFBFBFBF
        FFFF007F7F007F7F007F7F007F7F007F7F007F7F00BFBFBF7F7F00FFFF00FFFF
        000000FF0000FFFFFF00FFFFFFBFBFBF7F7F00BFBFBFBFBFBF00BFBFBFBFBFBF
        BFBFBFFFFF007F7F007F7F007F7F007F7F00BFBFBF7F7F00FFFF00FFFF00FFFF
        000000FF0000FFFFFFFFBFBFBF7F7F007F7F007F7F00BFBFBF00BFBFBFBFBFBF
        BFBFBFBFBFBFFFFF007F7F007F7F00BFBFBF7F7F00FFFF00FFFF00FFFF00FFFF
        00FFFF00FFFFFFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF00BFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFFFFF00BFBFBF7F7F00FFFF00FFFF00FFFF00FFFF00FFFF
        00FFFFFFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF00BFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBF7F7F00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
        FFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF00BFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBF7F7F00FFFF00FFFF00FFFF00FFFF00FFFF00FFFFFFBFBF
        BF7F7F7FBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF00BFBFBFBFBFBF
        BFBFBFBFBFBF7F7F00FFFF00FFFF00FFFF00FFFF00FFFF00FFFFFFBFBFBF7F7F
        007F7F007F7F7FBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF00BFBFBFBFBFBF
        BFBFBF7F7F00FFFF00FFFF00FFFF00FFFF00FFFF00FFFFFFBFBFBF7F7F007F7F
        007F7F007F7F007F7F7FBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF00BFBFBFBFBFBF
        7F7F00FFFF00FFFF00FFFF00FFFF00FFFF00FFFFFFBFBFBFFFFF007F7F007F7F
        007F7F007F7F007F7F007F7F7FBFBFBFBFBFBFBFBFBFBFBFBF00BFBFBF7F7F00
        FFFF00FFFF00FFFF00FFFF00FFFF00FFFFFFBFBFBFBFBFBFBFBFBFFFFF007F7F
        007F7F007F7F007F7F007F7F007F7F7FBFBFBFBFBFBFBFBFBF007F7F00FFFF00
        FFFF00FFFF00FFFF00FFFF00FFFFFFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFFFFF
        007F7F007F7F007F7F007F7F007F7F007F7F7FBFBFBFBFBFBF00BFBFBFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFFFFF00FFFF00FFFF00FFFF00FFFF00FFFF007F7F7FBFBFBF00BFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF00BFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF00BFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF00BFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF00}
    end
  end
  object Panel7: TPanel
    Left = 0
    Top = 56
    Width = 996
    Height = 214
    Align = alTop
    BevelInner = bvLowered
    BevelOuter = bvNone
    BorderWidth = 4
    TabOrder = 3
    object DBGrid3: TDBGrid
      Left = 5
      Top = 5
      Width = 986
      Height = 204
      Align = alClient
      BorderStyle = bsNone
      DataSource = DS3
      ImeName = #54620#44397#50612'('#54620#44544')'
      Options = [dgTitles, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit]
      ReadOnly = True
      TabOrder = 0
      TitleFont.Charset = HANGEUL_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -12
      TitleFont.Name = #44404#47548#52404
      TitleFont.Style = []
      OnTitleClick = DBGrid3TitleClick
      Columns = <
        item
          Alignment = taCenter
          Expanded = False
          FieldName = 'FIS_DTE'
          Title.Alignment = taCenter
          Title.Caption = #54924#44228#51068#51088
          Width = 86
          Visible = True
        end
        item
          Alignment = taCenter
          Expanded = False
          FieldName = 'LuSLP_CD'
          Title.Alignment = taCenter
          Title.Caption = #44208#51032#44396#48516
          Visible = True
        end
        item
          Alignment = taCenter
          Expanded = False
          FieldName = 'SEQNO'
          Title.Alignment = taCenter
          Title.Caption = #48264#54840
          Width = 34
          Visible = True
        end
        item
          Alignment = taCenter
          Expanded = False
          FieldName = 'LuFKC'
          Title.Alignment = taCenter
          Width = 65
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'VENDOR'
          Title.Alignment = taCenter
          Title.Caption = #44144#47000#52376
          Width = 84
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'CaVENDOR_NM'
          Title.Alignment = taCenter
          Title.Caption = #44144#47000#52376#47749
          Width = 123
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'LuDEPT_CD'
          Title.Alignment = taCenter
          Title.Caption = #51089#49457#48512#49436
          Width = 65
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'TITLE'
          Title.Alignment = taCenter
          Title.Caption = #54408#47749
          Width = 315
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'D_SUM'
          Title.Alignment = taCenter
          Title.Caption = #44552#50529
          Width = 131
          Visible = True
        end>
    end
  end
  object DS1: TDataSource
    AutoEdit = False
    DataSet = CDSet1
    OnDataChange = DS1DataChange
    Left = 53
    Top = 321
  end
  object DS3: TDataSource
    DataSet = CDSet3
    OnDataChange = DS3DataChange
    Left = 53
    Top = 104
  end
  object CDSet3: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    CursorType = ctStatic
    AfterClose = CDSet3AfterClose
    OnCalcFields = CDSet3CalcFields
    Parameters = <>
    SQL.Strings = (
      'SELECT A.DEPT_CD          DEPT_CD,'
      '       A.REGDTE           REGDTE,'
      '       A.FIS_DTE          FIS_DTE,'
      '       A.SLP_CD           SLP_CD,'
      '       A.BIL_NO           SEQNO,'
      '       A.FUNDS_KND_CD     FUNDS_KND_CD,'
      '       (CASE WHEN A.COUNTS <= 1 THEN A.TITLE'
      
        '             ELSE A.TITLE+'#39' '#50808' '#39'+CONVERT(VARCHAR(5), A.COUNTS - 1' +
        ')+'#39' '#44148#39' END) TITLE,'
      '       A.D_SUM            D_SUM,'
      '       A.C_SUM            C_SUM,'
      '       A.VENDOR           VENDOR,'
      '       A.CHECK_NO         CHECK_NO,'
      '       A.BIL_CD           BIL_CD'
      '  FROM ( SELECT REGDTE,'
      '                FIS_DTE,'
      '                SLP_CD,'
      '                BIL_NO,'
      '                MAX(ISNULL(DEPT_CD,'#39' '#39'))           DEPT_CD,'
      '                MAX(ISNULL(FUNDS_KND_CD,'#39' '#39'))      FUNDS_KND_CD,'
      '                MAX(ISNULL(VENDOR, '#39' '#39'))           VENDOR,'
      '                MAX(ISNULL(TITLE,COMMENTS))        TITLE,'
      '                COUNT(TITLE)                       COUNTS,'
      '                SUM(ISNULL(D_MONY,0))              D_SUM,'
      '                SUM(ISNULL(C_MONY,0))              C_SUM,'
      '                MAX(ISNULL(CHECK_NO,'#39' '#39'))          CHECK_NO,'
      '                MAX(ISNULL(BIL_CD,'#39' '#39'))            BIL_CD'
      '           FROM GCSLIPFT'
      '          WHERE 1=0'
      '          GROUP BY REGDTE, FIS_DTE, SLP_CD, BIL_NO ) A'
      ' WHERE 1=0'
      ' ORDER BY A.FIS_DTE,A.SLP_CD,A.BIL_NO')
    Left = 12
    Top = 104
    object CDSet3c_MONEY: TStringField
      DisplayWidth = 60
      FieldKind = fkCalculated
      FieldName = 'c_MONEY'
      Size = 80
      Calculated = True
    end
    object CDSet3c_TITLE: TStringField
      FieldKind = fkCalculated
      FieldName = 'c_TITLE'
      Size = 50
      Calculated = True
    end
    object CDSet3c_DEPT: TStringField
      FieldKind = fkCalculated
      FieldName = 'c_DEPT'
      Size = 30
      Calculated = True
    end
    object CDSet3c_SheetNo: TStringField
      FieldKind = fkCalculated
      FieldName = 'c_SheetNo'
      Calculated = True
    end
    object CDSet3LuDEPT_CD: TStringField
      FieldKind = fkLookup
      FieldName = 'LuDEPT_CD'
      LookupDataSet = GCCmnDMS.CDSetCU
      LookupKeyFields = 'DEPT_CD'
      LookupResultField = 'DEPT_NM'
      KeyFields = 'DEPT_CD'
      LookupCache = True
      Lookup = True
    end
    object CDSet3LuFKC: TStringField
      DisplayLabel = #51088#44552#51333#47448
      DisplayWidth = 8
      FieldKind = fkLookup
      FieldName = 'LuFKC'
      LookupDataSet = GCCmnDMS.CDSet01
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'FUNDS_KND_CD'
      LookupCache = True
      ReadOnly = True
      Lookup = True
    end
    object CDSet3LuSLP_CD: TStringField
      DisplayLabel = #44396#48516
      DisplayWidth = 4
      FieldKind = fkLookup
      FieldName = 'LuSLP_CD'
      LookupDataSet = CDSetSLP_CD
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'SLP_CD'
      LookupCache = True
      ReadOnly = True
      Lookup = True
    end
    object CDSet3PRESI: TStringField
      FieldKind = fkLookup
      FieldName = 'PRESI'
      LookupDataSet = GCCmnDMS.CDSetVC
      LookupKeyFields = 'BIZSNO'
      LookupResultField = 'PRESI'
      KeyFields = 'VENDOR'
      LookupCache = True
      Lookup = True
    end
    object CDSet3DEPT_CD: TStringField
      FieldName = 'DEPT_CD'
      Size = 5
    end
    object CDSet3REGDTE: TStringField
      FieldName = 'REGDTE'
      Size = 10
    end
    object CDSet3FIS_DTE: TStringField
      FieldName = 'FIS_DTE'
      EditMask = '9999-99-99;0;_'
      Size = 8
    end
    object CDSet3SLP_CD: TStringField
      FieldName = 'SLP_CD'
      Size = 2
    end
    object CDSet3SEQNO: TStringField
      FieldName = 'SEQNO'
    end
    object CDSet3FUNDS_KND_CD: TStringField
      FieldName = 'FUNDS_KND_CD'
      Size = 2
    end
    object CDSet3TITLE: TStringField
      FieldName = 'TITLE'
      Size = 200
    end
    object CDSet3D_SUM: TBCDField
      FieldName = 'D_SUM'
      DisplayFormat = '\###,##0'
      Precision = 32
      Size = 2
    end
    object CDSet3C_SUM: TBCDField
      FieldName = 'C_SUM'
      DisplayFormat = '\###,##0'
      Precision = 32
      Size = 2
    end
    object CDSet3VENDOR: TStringField
      FieldName = 'VENDOR'
    end
    object CDSet3CHECK_NO: TStringField
      FieldName = 'CHECK_NO'
      Size = 8
    end
    object CDSet3LuDEPT_NM: TStringField
      FieldKind = fkLookup
      FieldName = 'LuDEPT_NM'
      LookupDataSet = GCCmnDMS.CDSetCU
      LookupKeyFields = 'DEPT_CD'
      LookupResultField = 'DEPT_NM'
      KeyFields = 'VENDOR'
      LookupCache = True
      Size = 50
      Lookup = True
    end
    object CDSet3LuVENDOR_NM: TStringField
      FieldKind = fkLookup
      FieldName = 'LuVENDOR_NM'
      LookupDataSet = GCCmnDMS.CDSetVC
      LookupKeyFields = 'BIZSNO'
      LookupResultField = 'VENDOR_NM'
      KeyFields = 'VENDOR'
      LookupCache = True
      Size = 50
      Lookup = True
    end
    object CDSet3CaVENDOR_NM: TStringField
      FieldKind = fkCalculated
      FieldName = 'CaVENDOR_NM'
      Size = 50
      Calculated = True
    end
    object CDSet3BIL_CD: TStringField
      FieldName = 'BIL_CD'
      Size = 1
    end
  end
  object CDSet1: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    CursorType = ctStatic
    AfterScroll = CDSet1AfterScroll
    OnCalcFields = CDSet1CalcFields
    Parameters = <>
    SQL.Strings = (
      ''
      '          select '#9'FIS_DTE'
      ' '#9#9'     ,   SLP_CD'
      ' '#9#9'     ,   BIL_NO'#9'SEQNO'
      ' '#9#9'     ,   ROWNO'
      ' '#9#9'     ,   HOSPI'
      ' '#9#9'     ,   VALID'
      ' '#9#9'     ,   DET_REQ_NO'
      ' '#9#9'     ,   BUD_AGRE_NO'
      ' '#9#9'     ,   ACCT_CD'
      #9#9'     ,   DEPT_CD'
      ' '#9#9'     ,   COST_UNT'
      ' '#9#9'     ,   OCC_DTE'
      ' '#9#9'     ,   REGDTE'
      ' '#9#9'     ,   REG_USR'
      ' '#9#9'     ,   UPDT_DTE'
      ' '#9#9'     ,   UPDTPS'
      ' '#9#9'     ,   FUNDS_KND_CD'
      ' '#9#9'     ,   D_MONY'
      ' '#9#9'     ,   C_MONY'
      ' '#9#9'     ,   FUNDS_CD'
      ' '#9#9'     ,   RPLC_SLPNO'
      ' '#9#9'     ,   SLP_ACT_CD'
      ' '#9#9'     ,   TITLE'
      ' '#9#9'     ,   VENDOR'
      ' '#9#9'     ,   BNK_CD'
      ' '#9#9'     ,   ACCNO'
      ' '#9#9'     ,   MGTNO'
      ' '#9#9'     ,   BIL_CD'
      ' '#9#9'     ,   BIL_NO'
      ' '#9#9'     ,   CUR_CD'
      ' '#9#9'     ,   ISNULL(EXC_RAT,0)'#9'EXC_RAT'
      ' '#9#9'     ,   SDTE'
      ' '#9#9'     ,   EDTE'
      ' '#9#9'     ,   COMMENTS'
      ' '#9#9'     ,   SVG_TRS_CD'
      ' '#9#9'     ,   MGTITEM1'
      ' '#9#9'     ,   MGTITEM2'
      ' '#9#9'     ,   MGTITEM3'
      '             , CHECK_NO'
      #9'     from GCSLIPFT'
      'WHERE FIS_DTE LIKE '#39'2004%'#39
      'AND SLP_CD = '#39'5'#39
      #9'    order by FIS_DTE,SLP_CD,BIL_NO,ROWNO')
    Left = 12
    Top = 321
    object CDSet1FIS_DTE: TStringField
      FieldName = 'FIS_DTE'
      Size = 8
    end
    object CDSet1SLP_CD: TStringField
      FieldName = 'SLP_CD'
      Size = 2
    end
    object CDSet1SEQNO: TStringField
      FieldName = 'SEQNO'
    end
    object CDSet1ROWNO: TIntegerField
      FieldName = 'ROWNO'
    end
    object CDSet1HOSPI: TStringField
      FieldName = 'HOSPI'
      Size = 1
    end
    object CDSet1VALID: TStringField
      FieldName = 'VALID'
      Size = 1
    end
    object CDSet1DET_REQ_NO: TStringField
      FieldName = 'DET_REQ_NO'
      Size = 25
    end
    object CDSet1BUD_AGRE_NO: TStringField
      FieldName = 'BUD_AGRE_NO'
      Size = 12
    end
    object CDSet1ACCT_CD: TStringField
      DisplayWidth = 9
      FieldName = 'ACCT_CD'
      Size = 9
    end
    object CDSet1DEPT_CD: TStringField
      FieldName = 'DEPT_CD'
      Size = 5
    end
    object CDSet1COST_UNT: TStringField
      FieldName = 'COST_UNT'
      Size = 5
    end
    object CDSet1OCC_DTE: TStringField
      FieldName = 'OCC_DTE'
      Size = 10
    end
    object CDSet1REGDTE: TStringField
      FieldName = 'REGDTE'
      Size = 10
    end
    object CDSet1REG_USR: TStringField
      FieldName = 'REG_USR'
      Size = 5
    end
    object CDSet1UPDT_DTE: TStringField
      FieldName = 'UPDT_DTE'
      Size = 10
    end
    object CDSet1UPDTPS: TStringField
      FieldName = 'UPDTPS'
      Size = 5
    end
    object CDSet1FUNDS_KND_CD: TStringField
      FieldName = 'FUNDS_KND_CD'
      Size = 2
    end
    object CDSet1D_MONY: TBCDField
      FieldName = 'D_MONY'
      DisplayFormat = '\###,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1C_MONY: TBCDField
      FieldName = 'C_MONY'
      DisplayFormat = '\###,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1FUNDS_CD: TStringField
      DisplayWidth = 9
      FieldName = 'FUNDS_CD'
      Size = 9
    end
    object CDSet1RPLC_SLPNO: TStringField
      FieldName = 'RPLC_SLPNO'
      Size = 13
    end
    object CDSet1SLP_ACT_CD: TStringField
      FieldName = 'SLP_ACT_CD'
      Size = 2
    end
    object CDSet1TITLE: TStringField
      FieldName = 'TITLE'
      Size = 100
    end
    object CDSet1VENDOR: TStringField
      FieldName = 'VENDOR'
    end
    object CDSet1BNK_CD: TStringField
      FieldName = 'BNK_CD'
      Size = 2
    end
    object CDSet1ACCNO: TStringField
      FieldName = 'ACCNO'
      Size = 22
    end
    object CDSet1MGTNO: TStringField
      FieldName = 'MGTNO'
      Size = 9
    end
    object CDSet1BIL_CD: TStringField
      FieldName = 'BIL_CD'
      Size = 1
    end
    object CDSet1BIL_NO: TStringField
      FieldName = 'BIL_NO'
    end
    object CDSet1CUR_CD: TStringField
      FieldName = 'CUR_CD'
      Size = 2
    end
    object CDSet1EXC_RAT: TBCDField
      FieldName = 'EXC_RAT'
      Precision = 9
    end
    object CDSet1SDTE: TStringField
      FieldName = 'SDTE'
      Size = 10
    end
    object CDSet1EDTE: TStringField
      FieldName = 'EDTE'
      Size = 10
    end
    object CDSet1COMMENTS: TStringField
      FieldName = 'COMMENTS'
      Size = 200
    end
    object CDSet1SVG_TRS_CD: TStringField
      FieldName = 'SVG_TRS_CD'
      Size = 2
    end
    object CDSet1MGTITEM1: TStringField
      FieldName = 'MGTITEM1'
      Size = 22
    end
    object CDSet1MGTITEM2: TStringField
      FieldName = 'MGTITEM2'
      Size = 22
    end
    object CDSet1CHECK_NO: TStringField
      FieldName = 'CHECK_NO'
      Size = 8
    end
    object CDSet1MGTITEM3: TStringField
      FieldName = 'MGTITEM3'
      Size = 22
    end
    object CDSet1LuFUNDS_CD: TStringField
      FieldKind = fkLookup
      FieldName = 'LuFUNDS_CD'
      LookupDataSet = CDSetAC
      LookupKeyFields = 'ACCT_CD'
      LookupResultField = 'ACCT_NM'
      KeyFields = 'FUNDS_CD'
      LookupCache = True
      Size = 30
      Lookup = True
    end
    object CDSet1LuACCT_CD: TStringField
      DisplayLabel = #44228#51221#47749
      DisplayWidth = 18
      FieldKind = fkLookup
      FieldName = 'LuACCT_CD'
      LookupDataSet = CDSetAC
      LookupKeyFields = 'ACCT_CD'
      LookupResultField = 'ACCT_NM'
      KeyFields = 'ACCT_CD'
      LookupCache = True
      Visible = False
      Size = 30
      Lookup = True
    end
    object CDSet1LuVENDOR: TStringField
      FieldKind = fkLookup
      FieldName = 'LuVENDOR'
      LookupDataSet = CDSetVC
      LookupKeyFields = 'BIZSNO'
      LookupResultField = 'VENDOR_NM'
      KeyFields = 'VENDOR'
      LookupCache = True
      Size = 30
      Lookup = True
    end
    object CDSet1LuHOSPI: TStringField
      DisplayLabel = #49324#50629#51109#44396#48516
      DisplayWidth = 10
      FieldKind = fkLookup
      FieldName = 'LuHOSPI'
      LookupDataSet = GCCmnDMS.CDSet07
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'HOSPI'
      LookupCache = True
      ReadOnly = True
      Lookup = True
    end
    object CDSet1CaRowNo: TIntegerField
      DisplayLabel = #54665
      DisplayWidth = 3
      FieldKind = fkCalculated
      FieldName = 'CaRowNo'
      ReadOnly = True
      Calculated = True
    end
  end
  object CDSetCU: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    Parameters = <>
    SQL.Strings = (
      'SELECT DISTINCT b.DEPT_CD DEPT_CD,'
      '            a.ACCT_CD,'
      ' '#9'b.DEPT_NM'
      '  FROM GCFXMGDT a, CCDEPART b '
      'WHERE  ( VALID is null ) '
      '    AND  ( a.COST_UNT = b.DEPT_CD )')
    Left = 12
    Top = 365
  end
  object CDSetVC: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT VENDOR_CD, VENDOR_NM, BIZSNO,'
      ' '#9'ACCNO, BNK_CD, PRESI'#9
      '   FROM GEVNDIFT'
      'WHERE ISNULL(VALID, '#39'Y'#39') <> '#39'N'#39' ')
    Left = 12
    Top = 417
  end
  object CDSetAC: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT * '
      '  FROM GCCACCTT'
      'WHERE IN_ACCT_YN = '#39'Y'#39
      'ORDER BY ACCT_BLN, ACCT_CD, LEVL, IN_ACCT_YN')
    Left = 12
    Top = 481
  end
  object CDSetACCNO: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    Parameters = <
      item
        Name = 'iBNK_CD'
        Size = -1
        Value = Null
      end
      item
        Name = 'iFUNDS_KND_CD'
        Size = -1
        Value = Null
      end
      item
        Name = 'iACCT_CD'
        Size = -1
        Value = Null
      end
      item
        Name = 'iACCNO'
        Size = -1
        Value = Null
      end>
    SQL.Strings = (
      ' select DISTINCT ACCNO,'
      ' '#9'    BNK_CD,'
      ' '#9'    SEQNO'#9
      '   from GCMSVMBT'
      '  where BNK_CD LIKE :iBNK_CD + '#39'%'#39
      #9'and FUNDS_KND_CD LIKE :iFUNDS_KND_CD + '#39'%'#39
      #9'and ACCT_CD LIKE :iACCT_CD + '#39'%'#39
      #9'and ACCNO LIKE :iACCNO + '#39'%'#39)
    Left = 53
    Top = 481
  end
  object DSCU: TDataSource
    DataSet = CDSetCU
    Left = 53
    Top = 365
  end
  object DSVC: TDataSource
    DataSet = CDSetVC
    Left = 53
    Top = 417
  end
  object CDSet_Rplcot: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    Parameters = <
      item
        Name = 'iDET_REQ_NO'
        Size = -1
        Value = Null
      end>
    SQL.Strings = (
      '    select CONTACT_NO, '
      
        '           Str_replace(CONVERT(VARCHAR(10), CONVERT(DATE, SUBM_S' +
        'DTE), 102), '#39'.'#39', '#39'-'#39')+'#39'~'#39'+'
      
        '           Str_replace(CONVERT(VARCHAR(10), CONVERT(DATE, SUBM_E' +
        'DTE), 102), '#39'.'#39', '#39'-'#39') SUBM_DTE'
      '      from GCRPLCOT'
      #9' where DET_REQ_NO = :iDET_REQ_NO'
      #9' ')
    Left = 12
    Top = 451
  end
  object DSRplcot: TDataSource
    DataSet = CDSet_Rplcot
    Left = 53
    Top = 451
  end
  object CDSetSLP_CD: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'select  CODEGUBN,'
      '          CCD,'
      '         CODNAME'#9','
      '          ETC'
      'from CCCODEST'
      'where CODEGUBN = '#39'102'#39
      '  order by CODEGUBN, CCD')
    Left = 12
    Top = 141
  end
  object DSSLP_CD: TDataSource
    DataSet = CDSetSLP_CD
    Left = 53
    Top = 141
  end
end
