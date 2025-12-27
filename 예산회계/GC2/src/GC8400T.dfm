object GC8400S: TGC8400S
  Left = 96
  Top = 72
  BorderStyle = bsSingle
  Caption = 'GC8400S  '#44221#44284#48708#50857#44228#51221#46321#47197
  ClientHeight = 653
  ClientWidth = 992
  Color = clBtnFace
  DefaultMonitor = dmDesktop
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = #44404#47548#52404
  Font.Style = []
  FormStyle = fsMDIChild
  OldCreateOrder = False
  Position = poScreenCenter
  Visible = True
  OnClose = FormClose
  OnCloseQuery = FormCloseQuery
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 12
  object p1: TPanel
    Left = 0
    Top = 235
    Width = 992
    Height = 375
    Align = alClient
    TabOrder = 0
    TabStop = True
    object DBGrid1: TDBGrid
      Left = 1
      Top = 1
      Width = 705
      Height = 373
      Align = alLeft
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      Options = [dgEditing, dgAlwaysShowEditor, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit]
      TabOrder = 2
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -12
      TitleFont.Name = #44404#47548#52404
      TitleFont.Style = []
      OnCellClick = DBGrid1CellClick
      OnColExit = DBGrid1ColExit
      OnKeyPress = DBGrid1KeyPress
      Columns = <
        item
          Color = 14342874
          Expanded = False
          FieldName = 'CaRowNo'
          Title.Alignment = taCenter
          Visible = True
        end
        item
          Color = 14342874
          Expanded = False
          FieldName = 'LuHOSPI'
          ReadOnly = True
          Title.Alignment = taCenter
          Title.Caption = #49324#50629#51109
          Width = 48
          Visible = True
        end
        item
          Color = clWhite
          Expanded = False
          FieldName = 'ACCT_CD'
          Title.Alignment = taCenter
          Title.Caption = #44228#51221
          Width = 48
          Visible = True
        end
        item
          Color = clWhite
          Expanded = False
          FieldName = 'LuACCT_CD'
          Title.Alignment = taCenter
          Width = 109
          Visible = True
        end
        item
          Color = clWhite
          Expanded = False
          FieldName = 'TEXT'
          Title.Alignment = taCenter
          Title.Caption = #54408'   '#47749
          Width = 189
          Visible = True
        end
        item
          Color = clWhite
          Expanded = False
          FieldName = 'D_MONY'
          Title.Alignment = taCenter
          Title.Caption = #52264#48320#44552#50529
          Width = 122
          Visible = True
        end
        item
          Color = clWhite
          Expanded = False
          FieldName = 'C_MONY'
          Title.Alignment = taCenter
          Title.Caption = #45824#48320#44552#50529
          Width = 122
          Visible = True
        end>
    end
    object Pnl_DataArea: TPanel
      Left = 705
      Top = 116
      Width = 299
      Height = 261
      TabOrder = 0
      object Label9: TLabel
        Left = 11
        Top = 217
        Width = 72
        Height = 12
        Caption = #45225' '#51077'  '#44592' '#44036
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clNavy
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object Label11: TLabel
        Left = 11
        Top = 239
        Width = 72
        Height = 12
        Caption = #45225' '#51077'  '#44552' '#50529
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clNavy
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object Label12: TLabel
        Left = 180
        Top = 212
        Width = 13
        Height = 24
        Caption = '~'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -24
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label8: TLabel
        Left = 11
        Top = 189
        Width = 72
        Height = 12
        Caption = #45225' '#51077'  '#48169' '#48277
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clNavy
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object Label7: TLabel
        Left = 11
        Top = 162
        Width = 72
        Height = 12
        Caption = #44228' '#50557'  '#44552' '#50529
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clNavy
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object Label6: TLabel
        Left = 11
        Top = 96
        Width = 72
        Height = 12
        Caption = #44228' '#50557'  '#44592' '#44036
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clNavy
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object Label10: TLabel
        Left = 180
        Top = 92
        Width = 13
        Height = 24
        Caption = '~'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -24
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
      end
      object lbl_ContactNo: TLabel
        Left = 11
        Top = 74
        Width = 72
        Height = 12
        Caption = #44228' '#50557'  '#48264' '#54840
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clNavy
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object Label18: TLabel
        Left = 11
        Top = 118
        Width = 72
        Height = 12
        Caption = #44228' '#50557'  '#54924' '#49324
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clNavy
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object Label22: TLabel
        Left = 11
        Top = 8
        Width = 72
        Height = 12
        Caption = #51648#52636#50696#51221#51068#51088
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clNavy
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object Label25: TLabel
        Left = 11
        Top = 29
        Width = 72
        Height = 12
        Caption = #49888' '#52397'  '#48512' '#49436
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clNavy
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object Dbe_ContactNo: TDBEdit
        Left = 89
        Top = 70
        Width = 197
        Height = 20
        Color = clWhite
        DataField = 'CONTACT_NO'
        DataSource = DS1
        ImeName = #54620#44397#50612'('#54620#44544')'
        TabOrder = 3
        OnKeyPress = EnterKeyPress
      end
      object DBE_ContSDte: TDBEdit
        Left = 89
        Top = 92
        Width = 91
        Height = 20
        Hint = #45225#51077#49884#51089#51068#51088
        Color = clWhite
        DataField = 'CONT_SDTE'
        DataSource = DS1
        ImeName = #54620#44397#50612'('#54620#44544')'
        TabOrder = 4
        OnKeyPress = DateKeyPress
      end
      object DBE_ContEDte: TDBEdit
        Left = 194
        Top = 92
        Width = 91
        Height = 20
        Hint = #45225#51077#47564#47308#51068#51088
        Color = clWhite
        DataField = 'CONT_EDTE'
        DataSource = DS1
        ImeName = #54620#44397#50612'('#54620#44544')'
        TabOrder = 5
        OnKeyPress = DateKeyPress
      end
      object DBE_Vendor: TDBEdit
        Left = 89
        Top = 114
        Width = 197
        Height = 20
        CharCase = ecUpperCase
        Color = clWhite
        DataField = 'VENDOR_CD'
        DataSource = DS1
        ImeName = #54620#44397#50612'('#54620#44544')'
        TabOrder = 6
        OnChange = DBE_VendorChange
        OnKeyPress = EnterKeyPress
      end
      object DBLC_Vendor: TDBLookupComboBox
        Left = 89
        Top = 136
        Width = 197
        Height = 20
        Color = clWhite
        DataField = 'VENDOR_CD'
        DataSource = DS1
        ImeName = #54620#44397#50612'('#54620#44544')'
        KeyField = 'VENDOR_CD'
        ListField = 'VENDOR_NM'
        ListSource = GCCmnDMS.DSVC
        TabOrder = 7
        OnClick = DBLC_VendorClick
        OnKeyPress = EnterKeyPress
      end
      object DBE_ContMony: TDBEdit
        Left = 89
        Top = 158
        Width = 197
        Height = 20
        Color = clWhite
        DataField = 'CONT_MONY'
        DataSource = DS1
        ImeName = #54620#44397#50612'('#54620#44544')'
        TabOrder = 8
        OnKeyPress = DateKeyPress
      end
      object Rg_SumCd: TRadioGroup
        Left = 89
        Top = 179
        Width = 197
        Height = 30
        Color = clBtnFace
        Columns = 4
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clNavy
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ItemIndex = 0
        Items.Strings = (
          #45380' '
          #48152#44592
          #48516#44592
          #50900' ')
        ParentColor = False
        ParentFont = False
        TabOrder = 9
        OnClick = Rg_SumCdClick
      end
      object Dbe_SubmSDte: TDBEdit
        Left = 89
        Top = 213
        Width = 91
        Height = 20
        Hint = #45225#51077#49884#51089#51068#51088
        Color = clWhite
        DataField = 'SUBM_SDTE'
        DataSource = DS1
        ImeName = #54620#44397#50612'('#54620#44544')'
        TabOrder = 10
        OnKeyPress = DateKeyPress
      end
      object Dbe_SubmEDte: TDBEdit
        Left = 194
        Top = 213
        Width = 91
        Height = 20
        Hint = #45225#51077#47564#47308#51068#51088
        Color = clWhite
        DataField = 'SUBM_EDTE'
        DataSource = DS1
        ImeName = #54620#44397#50612'('#54620#44544')'
        TabOrder = 11
        OnKeyPress = DateKeyPress
      end
      object Dbe_SubmMony: TDBEdit
        Left = 89
        Top = 235
        Width = 197
        Height = 20
        Color = clWhite
        DataField = 'SUBM_MONY'
        DataSource = DS1
        ImeName = #54620#44397#50612'('#54620#44544')'
        TabOrder = 12
        OnKeyPress = EnterKeyPress
      end
      object DTP_FisDte: TDateTimePicker
        Left = 89
        Top = 4
        Width = 197
        Height = 20
        Date = 36304.452002430550000000
        Time = 36304.452002430550000000
        Color = clWhite
        ImeName = #54620#44397#50612'('#54620#44544')'
        TabOrder = 0
        OnClick = DTP_FisDteChange
        OnChange = DTP_FisDteChange
        OnKeyPress = EnterKeyPress
      end
      object DBE_CostUnt: TDBEdit
        Left = 89
        Top = 26
        Width = 197
        Height = 20
        CharCase = ecUpperCase
        Color = clWhite
        DataField = 'COST_UNT'
        DataSource = DS1
        ImeMode = imSAlpha
        ImeName = #54620#44397#50612'('#54620#44544')'
        TabOrder = 1
        OnChange = DBE_CostUntChange
        OnKeyPress = EnterKeyPress
      end
      object DBLCCostUnt: TDBLookupComboBox
        Left = 89
        Top = 48
        Width = 197
        Height = 20
        Color = clWhite
        DataField = 'COST_UNT'
        DataSource = DS1
        ImeName = #54620#44397#50612'('#54620#44544')'
        KeyField = 'DEPT_CD'
        ListField = 'DEPT_NM'
        ListSource = DSCU
        TabOrder = 2
        OnClick = DBLCCostUntClick
        OnKeyPress = EnterKeyPress
      end
    end
    object Panel4: TPanel
      Left = 705
      Top = 0
      Width = 299
      Height = 116
      Enabled = False
      TabOrder = 1
      object Label3: TLabel
        Left = 11
        Top = 29
        Width = 72
        Height = 12
        Caption = #51068' '#47144'  '#48264' '#54840
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clNavy
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object Label29: TLabel
        Left = 11
        Top = 6
        Width = 72
        Height = 12
        Caption = #46321' '#47197'  '#51068' '#51088
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clNavy
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object Label19: TLabel
        Left = 11
        Top = 73
        Width = 72
        Height = 12
        Caption = #51089' '#49457'  '#48512' '#49436
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clNavy
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object Label23: TLabel
        Left = 11
        Top = 51
        Width = 72
        Height = 12
        Caption = #49324'   '#50629'   '#51109
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clNavy
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object pnl_RegDte: TPanel
        Left = 89
        Top = 3
        Width = 197
        Height = 21
        BevelInner = bvLowered
        BevelOuter = bvLowered
        Color = 14342874
        TabOrder = 0
      end
      object pnlSEQNO: TPanel
        Left = 89
        Top = 25
        Width = 197
        Height = 21
        BevelInner = bvLowered
        BevelOuter = bvLowered
        Color = 14342874
        TabOrder = 1
      end
      object DBE_DeptCd: TDBEdit
        Left = 89
        Top = 69
        Width = 197
        Height = 20
        CharCase = ecUpperCase
        Color = 14342874
        DataField = 'DEPT_CD'
        DataSource = DS1
        ImeMode = imSAlpha
        ImeName = #54620#44397#50612'('#54620#44544')'
        TabOrder = 2
        OnKeyPress = EnterKeyPress
      end
      object DBLCDeptCd: TDBLookupComboBox
        Left = 89
        Top = 91
        Width = 197
        Height = 20
        Color = 14342874
        DataField = 'DEPT_CD'
        DataSource = DS1
        ImeName = #54620#44397#50612'('#54620#44544')'
        KeyField = 'DEPT_CD'
        ListField = 'DEPT_NM'
        ListSource = GCCmnDMS.DSCU
        TabOrder = 3
        OnKeyPress = EnterKeyPress
      end
      object DBLC_Hospi: TDBLookupComboBox
        Left = 89
        Top = 47
        Width = 197
        Height = 20
        Color = 14342874
        DataField = 'HOSPI'
        DataSource = DS1
        ImeName = #54620#44397#50612'('#54620#44544')'
        KeyField = 'CCD'
        ListField = 'CODNAME'
        ListSource = GCCmnDMS.DS07
        TabOrder = 4
        OnKeyPress = EnterKeyPress
      end
    end
  end
  object Panel3: TPanel
    Left = 0
    Top = 610
    Width = 992
    Height = 43
    Align = alBottom
    TabOrder = 1
    TabStop = True
    object BitBtnSav: TBitBtn
      Left = 794
      Top = 4
      Width = 95
      Height = 35
      Hint = #51077#47141','#49688#51221#54620' '#45236#50857#51012' '#51200#51109#54633#45768#45796'.'
      Caption = #51200#51109'(&S)'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      OnClick = BitBtnSavClick
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000120B0000120B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
        333333FFFFFFFFFFFFF33000077777770033377777777777773F000007888888
        00037F3337F3FF37F37F00000780088800037F3337F77F37F37F000007800888
        00037F3337F77FF7F37F00000788888800037F3337777777337F000000000000
        00037F3FFFFFFFFFFF7F00000000000000037F77777777777F7F000FFFFFFFFF
        00037F7F333333337F7F000FFFFFFFFF00037F7F333333337F7F000FFFFFFFFF
        00037F7F333333337F7F000FFFFFFFFF00037F7F333333337F7F000FFFFFFFFF
        00037F7F333333337F7F000FFFFFFFFF07037F7F33333333777F000FFFFFFFFF
        0003737FFFFFFFFF7F7330099999999900333777777777777733}
      NumGlyphs = 2
    end
    object BitBtnEnd: TBitBtn
      Left = 890
      Top = 4
      Width = 95
      Height = 35
      Hint = #54868#47732#51012' '#51333#47308#54633#45768#45796'.'
      Caption = #51333#47308'(&X)'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 1
      OnClick = BitBtnEndClick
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
    object BitBtnNew: TBitBtn
      Left = 622
      Top = 4
      Width = 85
      Height = 35
      Hint = #51088#47308#47484' '#52628#44032' '#51077#47141#54633#45768#45796'.'
      Caption = #52628#44032'(&I)'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 2
      OnClick = BitBtnNewClick
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000130B0000130B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
        33333333FF33333333FF333993333333300033377F3333333777333993333333
        300033F77FFF3333377739999993333333333777777F3333333F399999933333
        33003777777333333377333993333333330033377F3333333377333993333333
        3333333773333333333F333333333333330033333333F33333773333333C3333
        330033333337FF3333773333333CC333333333FFFFF77FFF3FF33CCCCCCCCCC3
        993337777777777F77F33CCCCCCCCCC3993337777777777377333333333CC333
        333333333337733333FF3333333C333330003333333733333777333333333333
        3000333333333333377733333333333333333333333333333333}
      NumGlyphs = 2
    end
    object BitBtnDel: TBitBtn
      Left = 708
      Top = 4
      Width = 85
      Height = 35
      Hint = #49440#53469#46108' '#51088#47308#47484' '#49325#51228#54633#45768#45796'.'
      Caption = #49325#51228'(&D)'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 3
      OnClick = BitBtnDelClick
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
    object BitBtnPri: TBitBtn
      Left = 7
      Top = 4
      Width = 85
      Height = 35
      Hint = #44208#51032#49436#47484' '#45233#51109#51004#47196' '#52636#47141#54633#45768#45796'.'
      Caption = #52636#47141'(&P)'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 4
      OnClick = BitBtnPriClick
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
    object BitBtnReg: TBitBtn
      Left = 504
      Top = 4
      Width = 117
      Height = 35
      Hint = #49888#44508#47196' '#51204#54364#47484' '#46321#47197#54633#45768#45796'.'
      Caption = #49888#44508#46321#47197
      ParentShowHint = False
      ShowHint = True
      TabOrder = 5
      OnClick = BitBtnRegClick
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000130B0000130B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF0033333333B333
        333B33FF33337F3333F73BB3777BB7777BB3377FFFF77FFFF77333B000000000
        0B3333777777777777333330FFFFFFFF07333337F33333337F333330FFFFFFFF
        07333337F33333337F333330FFFFFFFF07333337F33333337F333330FFFFFFFF
        07333FF7F33333337FFFBBB0FFFFFFFF0BB37777F3333333777F3BB0FFFFFFFF
        0BBB3777F3333FFF77773330FFFF000003333337F333777773333330FFFF0FF0
        33333337F3337F37F3333330FFFF0F0B33333337F3337F77FF333330FFFF003B
        B3333337FFFF77377FF333B000000333BB33337777777F3377FF3BB3333BB333
        3BB33773333773333773B333333B3333333B7333333733333337}
      NumGlyphs = 2
    end
  end
  object Pnl_KeyArea: TPanel
    Left = 0
    Top = 0
    Width = 992
    Height = 209
    Align = alTop
    ParentShowHint = False
    ShowHint = True
    TabOrder = 2
    object Label2: TLabel
      Left = 44
      Top = 37
      Width = 48
      Height = 12
      Caption = #49888#52397#48512#49436
    end
    object Label4: TLabel
      Left = 426
      Top = 12
      Width = 48
      Height = 12
      Caption = #51068#47144#48264#54840
    end
    object Label24: TLabel
      Left = 513
      Top = 13
      Width = 18
      Height = 12
      Caption = ' - '
    end
    object Label30: TLabel
      Left = 686
      Top = 36
      Width = 18
      Height = 12
      Caption = ' - '
    end
    object Label5: TLabel
      Left = 614
      Top = 12
      Width = 72
      Height = 12
      Caption = #54924#44228#52376#47532#45800#44228
    end
    object Label1: TLabel
      Left = 44
      Top = 12
      Width = 48
      Height = 12
      Caption = #51089#49457#48512#49436
    end
    object DBGrid2: TDBGrid
      Left = 1
      Top = 61
      Width = 990
      Height = 147
      TabStop = False
      Align = alBottom
      DataSource = DS3
      ImeName = #54620#44397#50612'('#54620#44544')'
      Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
      ReadOnly = True
      TabOrder = 0
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -12
      TitleFont.Name = #44404#47548#52404
      TitleFont.Style = []
      Columns = <
        item
          Alignment = taCenter
          Color = 14342874
          Expanded = False
          FieldName = 'FIS_DTE'
          Title.Alignment = taCenter
          Title.Caption = #51648#52636#50696#51221#51068#51088
          Visible = True
        end
        item
          Alignment = taCenter
          Color = 14342874
          Expanded = False
          FieldName = 'SEQNO'
          Title.Alignment = taCenter
          Title.Caption = #51068#47144#48264#54840
          Width = 62
          Visible = True
        end
        item
          Color = 14342874
          Expanded = False
          FieldName = 'CaSAC'
          Title.Caption = #54924#44228#52376#47532#45800#44228
          Visible = True
        end
        item
          Color = 14342874
          Expanded = False
          FieldName = 'TITLE'
          Title.Alignment = taCenter
          Title.Caption = #54408'    '#47749
          Width = 544
          Visible = True
        end
        item
          Color = 14342874
          Expanded = False
          FieldName = 'D_SUM'
          Title.Alignment = taCenter
          Title.Caption = #44552#50529#54633#44228
          Width = 175
          Visible = True
        end>
    end
    object pnl_Hospi: TPanel
      Left = 103
      Top = 9
      Width = 78
      Height = 21
      BevelInner = bvLowered
      BevelOuter = bvLowered
      Color = 14342874
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 1
    end
    object pnl_Dept: TPanel
      Left = 181
      Top = 9
      Width = 185
      Height = 21
      BevelInner = bvLowered
      BevelOuter = bvLowered
      Color = 14342874
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 2
    end
    object BitBtnAllDel: TBitBtn
      Left = 890
      Top = 31
      Width = 95
      Height = 27
      Hint = #49440#53469#46108' '#51648#52636#51204#54364#47484' '#49325#51228#54633#45768#45796'.'
      Caption = #49325#51228'(&A)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlue
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 3
      OnClick = BitBtnAllDelClick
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
    object Med_StNo: TMaskEdit
      Left = 485
      Top = 9
      Width = 34
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 3
      TabOrder = 4
      OnKeyPress = EnterKeyPress
    end
    object Med_EdNo: TMaskEdit
      Left = 530
      Top = 9
      Width = 34
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 3
      TabOrder = 5
      OnKeyPress = EnterKeyPress
    end
    object cbo_SlpActCd: TComboBox
      Left = 702
      Top = 9
      Width = 97
      Height = 20
      Style = csDropDownList
      ImeName = #54620#44397#50612'('#54620#44544')'
      ItemHeight = 12
      TabOrder = 6
      OnKeyDown = BackKeyDown
      OnKeyPress = EnterKeyPress
      Items.Strings = (
        #48512#49436#44208#51116
        #50696#49328#48152#47140
        #54924#44228#48152#47140
        #54924#44228#52376#47532
        #51204'    '#52404)
    end
    object Edt_COSTUNT: TEdit
      Left = 103
      Top = 34
      Width = 78
      Height = 20
      CharCase = ecUpperCase
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 5
      TabOrder = 7
      OnChange = Edt_COSTUNTChange
      OnKeyPress = EnterKeyPress
    end
    object DBLCCU: TDBLookupComboBox
      Left = 181
      Top = 34
      Width = 185
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'DEPT_CD'
      ListField = 'DEPT_NM'
      ListSource = DSCU
      TabOrder = 8
      OnClick = DBLCCUClick
      OnKeyDown = BackKeyDown
      OnKeyPress = EnterKeyPress
    end
    object RBtnReg: TRadioButton
      Left = 412
      Top = 37
      Width = 81
      Height = 17
      Caption = #46321#47197#51068#51088
      Checked = True
      TabOrder = 9
      TabStop = True
      OnKeyPress = EnterKeyPress
    end
    object RBtnFis: TRadioButton
      Left = 491
      Top = 37
      Width = 104
      Height = 17
      Caption = #51648#52636#50696#51221#51068#51088
      TabOrder = 10
      OnKeyPress = EnterKeyPress
    end
    object Dtp_Start: TDateTimePicker
      Left = 598
      Top = 34
      Width = 94
      Height = 20
      Date = 36311.398309606480000000
      Time = 36311.398309606480000000
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 11
      OnKeyPress = EnterKeyPress
    end
    object Dtp_End: TDateTimePicker
      Left = 703
      Top = 34
      Width = 97
      Height = 20
      Date = 36311.400886805550000000
      Time = 36311.400886805550000000
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 12
      OnKeyPress = EnterKeyPress
    end
    object BitBtnSel: TBitBtn
      Left = 890
      Top = 4
      Width = 95
      Height = 27
      Hint = #51312#44148#50640' '#47582#45716' '#51088#47308#47484' '#51312#54924#54633#45768#45796'.'
      Caption = #51312#54924'(&F)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlue
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 13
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
  end
  object Panel5: TPanel
    Left = 0
    Top = 209
    Width = 992
    Height = 26
    Align = alTop
    Caption = 'Panel5'
    TabOrder = 3
    object Label13: TLabel
      Left = 336
      Top = 6
      Width = 72
      Height = 12
      Caption = #54633' '#44228'  '#44552' '#50529
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clPurple
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object pnl_DSum: TPanel
      Left = 437
      Top = 3
      Width = 124
      Height = 21
      Alignment = taRightJustify
      BevelOuter = bvLowered
      Color = 14342874
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 0
    end
    object Pnl_CSum: TPanel
      Left = 561
      Top = 3
      Width = 124
      Height = 21
      Alignment = taRightJustify
      BevelOuter = bvLowered
      Color = 14342874
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 1
    end
  end
  object DS1: TDataSource
    DataSet = CDSet1
    OnDataChange = DS1DataChange
    Left = 48
    Top = 296
  end
  object Timer1: TTimer
    Enabled = False
    OnTimer = Timer1Timer
    Left = 16
    Top = 410
  end
  object dsAC: TDataSource
    DataSet = CDSetAC
    Left = 40
    Top = 456
  end
  object DS3: TDataSource
    DataSet = CDSet3
    OnDataChange = DS3DataChange
    Left = 80
    Top = 96
  end
  object DSCU: TDataSource
    DataSet = CDSetCU
    Left = 40
    Top = 488
  end
  object CDSet3: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    OnCalcFields = CDSet3CalcFields
    Parameters = <>
    SQL.Strings = (
      ' select /*+ index_asc(b PK_GCPSLPFT) */'
      '        a.DEPT_CD       DEPT_CD,'
      '        b.FIS_DTE       FIS_DTE,'
      '        a.REGDTE        REGDTE,'
      '        a.SLP_CD        SLP_CD,'
      '        a.SLP_ACT_CD    SLP_ACT_CD,'
      '        a.SEQNO         SEQNO,'
      '        b.FUNDS_KND_CD  FUNDS_KND_CD,'
      
        '        (CASE a.COUNTS WHEN 0 THEN b.TITLE WHEN 1 THEN b.TITLE E' +
        'LSE b.TITLE+'#39' '#50808' '#39'+CONVERT(VARCHAR, a.COUNTS-1)+'#39' '#44148#39' END) TITLE,'
      '        a.D_SUM    D_SUM,'
      '        a.C_SUM    C_SUM,'
      '        b.VENDOR    VENDOR'
      '   from ('
      '          select DEPT_CD,'
      '                 max(SLP_ACT_CD) SLP_ACT_CD,'
      '                 REGDTE  ,'
      '                 SLP_CD  ,'
      '                 SEQNO   ,'
      '                 max(ACCT_CD)    ACCT_CD,'
      '                 min(FIS_DTE)    FIS_DTE,'
      '                 count(distinct TITLE)  COUNTS,'
      '                 sum(D_MONY) D_SUM,'
      '                 sum(C_MONY) C_SUM'
      '            from GCPSLPFT'
      '            where FIS_DTE between '#39'0'#39' and '#39'9'#39
      '              and SLP_CD = '#39'2'#39
      '              and SLP_ACT_CD between  '#39'0'#39' and '#39'9'#39
      '              and SEQNO between  '#39'0'#39' and '#39'9'#39
      '              and SLP_ACT_CD = '#39'1'#39
      '              and REGDTE between  '#39'0'#39' and '#39'9'#39
      
        '              and ( (COST_UNT IS NULL) OR (COST_UNT like '#39'%'#39' + r' +
        'trim('#39#39')) )'
      
        '              and ( (DEPT_CD IS NULL)  OR (DEPT_CD  like '#39'%'#39' + r' +
        'trim('#39#39'))  )'
      '              and HOSPI like rtrim('#39#39') + '#39'%'#39
      '            group by DEPT_CD, REGDTE, SLP_CD, SEQNO'
      '        ) a, GCPSLPFT b'
      ' where a.FIS_DTE = b.FIS_DTE'
      '   and a.SLP_CD  = b.SLP_CD'
      '   and a.SEQNO   = b.SEQNO'
      '   and a.REGDTE  = b.REGDTE'
      '   and b.ROWNO   = (select MIN(ROWNO)'
      '                      from GCPSLPFT'
      '                     where FIS_DTE  = b.FIS_DTE'
      '                       and SLP_CD   = b.SLP_CD'
      '                       and SEQNO    = b.SEQNO'
      '                       and REGDTE   = b.REGDTE)'
      '   and ( a.FIS_DTE + a.SLP_CD + a.SEQNO + a.REGDTE) in'
      '       (select aa.FIS_DTE + aa.SLP_CD + aa.SEQNO + aa.REGDTE'
      '          from GCPSLPFT aa, GCCACCTT bb'
      '         where aa.FIS_DTE     = b.FIS_DTE'
      '           and aa.SLP_CD      = '#39'2'#39
      '           and aa.SEQNO       = b.SEQNO'
      '           and aa.REGDTE      = b.REGDTE'
      '           and aa.ACCT_CD     = bb.ACCT_CD'
      '           and bb.PASS_YN   = '#39'Y'#39' )'
      ' order by b.REGDTE, b.FIS_DTE, a.SLP_CD, a.SEQNO')
    Left = 56
    Top = 96
    object CDSet3c_DEPT: TStringField
      FieldKind = fkCalculated
      FieldName = 'c_DEPT'
      Calculated = True
    end
    object CDSet3c_MONEY: TStringField
      FieldKind = fkCalculated
      FieldName = 'c_MONEY'
      Size = 60
      Calculated = True
    end
    object CDSet3c_SheetNo: TStringField
      FieldKind = fkCalculated
      FieldName = 'c_SheetNo'
      Calculated = True
    end
    object CDSet3c_TITLE: TStringField
      FieldKind = fkCalculated
      FieldName = 'c_TITLE'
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
      LookupDataSet = GCCmnDMS.CDSet06
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'SLP_CD'
      LookupCache = True
      ReadOnly = True
      Lookup = True
    end
    object CDSet3CaSAC: TStringField
      DisplayLabel = #52376#47532#45800#44228
      DisplayWidth = 8
      FieldKind = fkCalculated
      FieldName = 'CaSAC'
      Calculated = True
    end
    object CDSet3LuSAC: TStringField
      DisplayLabel = #52376#47532#45800#44228
      DisplayWidth = 8
      FieldKind = fkLookup
      FieldName = 'LuSAC'
      LookupDataSet = GCCmnDMS.CDSet04
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'SLP_ACT_CD'
      LookupCache = True
      Lookup = True
    end
    object CDSet3DEPT_CD: TStringField
      FieldName = 'DEPT_CD'
      Size = 5
    end
    object CDSet3FIS_DTE: TStringField
      FieldName = 'FIS_DTE'
      EditMask = '9999-99-99;0;_'
      Size = 8
    end
    object CDSet3REGDTE: TStringField
      FieldName = 'REGDTE'
      Size = 10
    end
    object CDSet3SLP_CD: TStringField
      FieldName = 'SLP_CD'
      Size = 2
    end
    object CDSet3SLP_ACT_CD: TStringField
      FieldName = 'SLP_ACT_CD'
      Size = 2
    end
    object CDSet3SEQNO: TStringField
      FieldName = 'SEQNO'
      Size = 3
    end
    object CDSet3FUNDS_KND_CD: TStringField
      FieldName = 'FUNDS_KND_CD'
      Size = 2
    end
    object CDSet3TITLE: TStringField
      FieldName = 'TITLE'
      Size = 137
    end
    object CDSet3D_SUM: TBCDField
      FieldName = 'D_SUM'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 2
    end
    object CDSet3C_SUM: TBCDField
      FieldName = 'C_SUM'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 2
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
    object CDSet3VENDOR: TStringField
      FieldName = 'VENDOR'
    end
  end
  object CDSetAC: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT *'
      '  FROM GCCACCTT'
      'WHERE PASS_YN = '#39'Y'#39
      '   OR ACCT_CD = '#39'11113'#39
      'ORDER BY ACCT_BLN, ACCT_CD, LEVL, IN_ACCT_YN')
    Left = 16
    Top = 459
  end
  object CDSetCU: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    Parameters = <>
    Left = 16
    Top = 489
  end
  object CDSetDelta: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    Parameters = <>
    Left = 40
    Top = 409
  end
  object CDSet1: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    LockType = ltBatchOptimistic
    BeforePost = CDSet1BeforePost
    AfterScroll = CDSet1AfterScroll
    OnCalcFields = CDSet1CalcFields
    OnNewRecord = CDSet1NewRecord
    Parameters = <>
    SQL.Strings = (
      'select '#39#39'                       FLAG,'
      '       a.HOSPI                  OLD_HOSPI,'
      '       a.ACCT_CD                OLD_ACCT_CD,'
      '       b.VENDOR_CD              OLD_VENDOR_CD,'
      '       a.SEQNO                  OLD_SEQNO,'
      '       b.CONT_SDTE              OLD_CONT_SDTE,'
      '       b.CONT_EDTE              OLD_CONT_EDTE,'
      '       a.DEPT_CD                OLD_DEPT_CD,'
      
        '(CASE b.SUBMIT_CD WHEN '#39'1'#39' THEN '#39#45380#39' WHEN '#39'2'#39' THEN '#39#48152#44592#39' WHEN '#39'3'#39' ' +
        'THEN '#39#48516#44592#39' WHEN '#39'4'#39' THEN '#39#50900#39' ELSE '#39#39' END)   CaSUBMIT_CD,'
      '       a.REGDTE                 REGDTE,'
      '       a.FIS_DTE                FIS_DTE,'
      '       a.SLP_ACT_CD             SLP_ACT_CD,'
      '       a.SEQNO                  S_SEQNO,'
      '       a.BNK_CD                 BNK_CD,'
      '       a.ACCNO                  ACCNO,'
      '       a.MGTNO                  MGTNO,'
      '       a.ROWNO                  ROWNO,'
      '       a.C_MONY                 C_MONY,'
      '       a.D_MONY                 D_MONY,'
      '       a.COST_UNT               COST_UNT,'
      '       a.DET_REQ_NO             DET_REQ_NO,'
      '       a.COMMENTS               COMMENTS,'
      '       b.HOSPI                  HOSPI,'
      '       b.SEQNO                  R_SEQNO,'
      '       a.ACCT_CD                ACCT_CD,'
      
        '       (CASE b.CONTACT_NO WHEN '#39'*'#39' THEN '#39#39' ELSE b.CONTACT_NO END' +
        ') CONTACT_NO,'
      '       b.VENDOR_CD              VENDOR_CD,'
      '       b.TEXT                   TEXT,'
      '       b.CONT_SDTE              CONT_SDTE,'
      '     b.CONT_EDTE              CONT_EDTE,'
      '       b.SUBMIT_CD              SUBMIT_CD,'
      '       b.SUBM_SDTE              SUBM_SDTE,'
      '      b.SUBM_EDTE              SUBM_EDTE,'
      '       a.DEPT_CD                DEPT_CD,'
      '       ISNULL(b.SUBM_MONY,0)    SUBM_MONY,'
      '       ISNULL(b.CONT_MONY,0)    CONT_MONY,'
      '       ISNULL(b.BASE_MONY,0)    BASE_MONY,'
      '       ISNULL(b.LST_MONY, 0)    LST_MONY,'
      '       ISNULL(b.JAN_MONY, 0)    JAN_MONY,'
      '       ISNULL(b.FEB_MONY, 0)    FEB_MONY,'
      '       ISNULL(b.MAR_MONY, 0)    MAR_MONY,'
      '       ISNULL(b.APR_MONY, 0)    APR_MONY,'
      '       ISNULL(b.MAY_MONY, 0)    MAY_MONY,'
      '       ISNULL(b.JUN_MONY, 0)    JUN_MONY,'
      '       ISNULL(b.JUL_MONY, 0)    JUL_MONY,'
      '       ISNULL(b.AUG_MONY, 0)    AUG_MONY,'
      '       ISNULL(b.SEP_MONY, 0)    SEP_MONY,'
      '       ISNULL(b.OCT_MONY, 0)    OCT_MONY,'
      '       ISNULL(b.NOV_MONY, 0)    NOV_MONY,'
      '       ISNULL(b.DEC_MONY, 0)    DEC_MONY,'
      '       b.REGUSR                 REGUSR'
      '  from'
      '      ('
      '        select /*+ rule */'
      '               REGDTE,'
      '               SLP_ACT_CD,'
      '               FIS_DTE,'
      '               SEQNO,'
      '               ROWNO,'
      '               C_MONY,'
      '               D_MONY,'
      '               COST_UNT,'
      '               ACCT_CD,'
      '               DET_REQ_NO,'
      '               VENDOR,'
      '               HOSPI,'
      '               DEPT_CD,'
      '               COMMENTS,'
      '               BNK_CD,'
      '               ACCNO,'
      '               MGTNO'
      '          from GCPSLPFT'
      '         where FIS_DTE = '#39'1'#39
      '           and REGDTE  = '#39'1'#39
      '           and SLP_CD  = '#39'2'#39
      '           and SLP_ACT_CD = '#39'1'#39
      '           and SEQNO   = '#39'1'#39
      '           and DEPT_CD = '#39'1'#39
      '           and DET_REQ_NO IS NOT NULL'
      '       ) a,'
      '         GCRPLCOT b'
      ' where a.HOSPI      = b.HOSPI'
      '   and a.VENDOR     = b.VENDOR_CD'
      '   and a.DET_REQ_NO = b.DET_REQ_NO'
      '   and a.DEPT_CD    = b.DEPT_CD'
      '   and a.ACCT_CD    = b.ACCT_CD'
      '   and a.COST_UNT   = b.COST_UNT'
      '   and (CASE SUBSTRING(b.SUBM_EDTE,5,2) WHEN '#39'01'#39' THEN JAN_MARK'
      '                                        WHEN '#39'02'#39' THEN FEB_MARK'
      '                                        WHEN '#39'03'#39' THEN MAR_MARK'
      '                                        WHEN '#39'04'#39' THEN APR_MARK'
      '                                        WHEN '#39'05'#39' THEN MAY_MARK'
      '                                        WHEN '#39'06'#39' THEN JUN_MARK'
      '                                        WHEN '#39'07'#39' THEN JUL_MARK'
      '                                        WHEN '#39'08'#39' THEN AUG_MARK'
      '                                        WHEN '#39'09'#39' THEN SEP_MARK'
      '                                        WHEN '#39'10'#39' THEN OCT_MARK'
      '                                        WHEN '#39'11'#39' THEN NOV_MARK'
      
        '                                        WHEN '#39'12'#39' THEN DEC_MARK ' +
        'END) IS NULL'
      
        ' order by a.HOSPI, a.SLP_ACT_CD, a.REGDTE, a.SEQNO, a.ROWNO, b.A' +
        'CCT_CD, b.CONT_SDTE, b.CONT_EDTE, b.SUBM_SDTE, b.SUBM_EDTE, b.SE' +
        'QNO')
    Left = 24
    Top = 291
    object CDSet1LuHOSPI1: TStringField
      FieldKind = fkLookup
      FieldName = 'LuHOSPI1'
      LookupDataSet = GCCmnDMS.CDSetCU
      LookupKeyFields = 'DEPT_CD'
      LookupResultField = 'HSP_CLS'
      KeyFields = 'COST_UNT'
      LookupCache = True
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
    object CDSet1CaSUBMIT_CD: TStringField
      FieldName = 'CaSUBMIT_CD'
      Size = 4
    end
    object CDSet1FLAG: TStringField
      FieldName = 'FLAG'
      Size = 1
    end
    object CDSet1OLD_HOSPI: TStringField
      FieldName = 'OLD_HOSPI'
      Size = 1
    end
    object CDSet1OLD_ACCT_CD: TStringField
      FieldName = 'OLD_ACCT_CD'
      Size = 9
    end
    object CDSet1OLD_VENDOR_CD: TStringField
      FieldName = 'OLD_VENDOR_CD'
      Size = 5
    end
    object CDSet1OLD_SEQNO: TStringField
      FieldName = 'OLD_SEQNO'
      Size = 3
    end
    object CDSet1OLD_CONT_SDTE: TStringField
      FieldName = 'OLD_CONT_SDTE'
      Size = 10
    end
    object CDSet1OLD_CONT_EDTE: TStringField
      FieldName = 'OLD_CONT_EDTE'
      Size = 10
    end
    object CDSet1OLD_DEPT_CD: TStringField
      FieldName = 'OLD_DEPT_CD'
      Size = 5
    end
    object CDSet1REGDTE: TStringField
      FieldName = 'REGDTE'
      Size = 10
    end
    object CDSet1FIS_DTE: TStringField
      FieldName = 'FIS_DTE'
      Size = 8
    end
    object CDSet1SLP_ACT_CD: TStringField
      FieldName = 'SLP_ACT_CD'
      Size = 2
    end
    object CDSet1S_SEQNO: TStringField
      FieldName = 'S_SEQNO'
      Size = 3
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
    object CDSet1ROWNO: TIntegerField
      FieldName = 'ROWNO'
    end
    object CDSet1C_MONY: TBCDField
      FieldName = 'C_MONY'
      DisplayFormat = '#,##0'
      EditFormat = '0'
      Precision = 16
      Size = 2
    end
    object CDSet1D_MONY: TBCDField
      FieldName = 'D_MONY'
      DisplayFormat = '#,##0'
      EditFormat = '0'
      Precision = 16
      Size = 2
    end
    object CDSet1COST_UNT: TStringField
      FieldName = 'COST_UNT'
      Size = 5
    end
    object CDSet1DET_REQ_NO: TStringField
      FieldName = 'DET_REQ_NO'
      Size = 25
    end
    object CDSet1COMMENTS: TStringField
      FieldName = 'COMMENTS'
      Size = 200
    end
    object CDSet1HOSPI: TStringField
      FieldName = 'HOSPI'
      Size = 1
    end
    object CDSet1ACCT_CD: TStringField
      FieldName = 'ACCT_CD'
      Size = 9
    end
    object CDSet1CONTACT_NO: TStringField
      FieldName = 'CONTACT_NO'
      Size = 10
    end
    object CDSet1VENDOR_CD: TStringField
      FieldName = 'VENDOR_CD'
      Size = 5
    end
    object CDSet1TEXT: TStringField
      FieldName = 'TEXT'
      Size = 70
    end
    object CDSet1CONT_SDTE: TStringField
      FieldName = 'CONT_SDTE'
      Size = 10
    end
    object CDSet1CONT_EDTE: TStringField
      FieldName = 'CONT_EDTE'
      Size = 10
    end
    object CDSet1SUBMIT_CD: TStringField
      FieldName = 'SUBMIT_CD'
      Size = 1
    end
    object CDSet1SUBM_SDTE: TStringField
      FieldName = 'SUBM_SDTE'
      Size = 10
    end
    object CDSet1SUBM_EDTE: TStringField
      FieldName = 'SUBM_EDTE'
      Size = 10
    end
    object CDSet1DEPT_CD: TStringField
      FieldName = 'DEPT_CD'
      Size = 5
    end
    object CDSet1SUBM_MONY: TBCDField
      FieldName = 'SUBM_MONY'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1CONT_MONY: TBCDField
      FieldName = 'CONT_MONY'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1BASE_MONY: TBCDField
      FieldName = 'BASE_MONY'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1LST_MONY: TBCDField
      FieldName = 'LST_MONY'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1JAN_MONY: TBCDField
      FieldName = 'JAN_MONY'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1FEB_MONY: TBCDField
      FieldName = 'FEB_MONY'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1MAR_MONY: TBCDField
      FieldName = 'MAR_MONY'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1APR_MONY: TBCDField
      FieldName = 'APR_MONY'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1MAY_MONY: TBCDField
      FieldName = 'MAY_MONY'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1JUN_MONY: TBCDField
      FieldName = 'JUN_MONY'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1JUL_MONY: TBCDField
      FieldName = 'JUL_MONY'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1AUG_MONY: TBCDField
      FieldName = 'AUG_MONY'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1SEP_MONY: TBCDField
      FieldName = 'SEP_MONY'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1OCT_MONY: TBCDField
      FieldName = 'OCT_MONY'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1NOV_MONY: TBCDField
      FieldName = 'NOV_MONY'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1DEC_MONY: TBCDField
      FieldName = 'DEC_MONY'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1REGUSR: TStringField
      FieldName = 'REGUSR'
      Size = 10
    end
    object CDSet1R_SEQNO: TIntegerField
      FieldName = 'R_SEQNO'
    end
  end
end
