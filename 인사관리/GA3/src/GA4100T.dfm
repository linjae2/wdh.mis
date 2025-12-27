object GA4100S: TGA4100S
  Left = 239
  Top = 217
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsSingle
  Caption = 'GA4100S '#44368#50977#44284#51221#46321#47197
  ClientHeight = 553
  ClientWidth = 926
  Color = clBtnFace
  Font.Charset = HANGEUL_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = #44404#47548#52404
  Font.Style = []
  FormStyle = fsMDIChild
  OldCreateOrder = True
  Position = poScreenCenter
  Visible = True
  OnClose = FormClose
  OnCloseQuery = FormCloseQuery
  OnKeyPress = FormKeyPress
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object GBx1: TGroupBox
    Left = 0
    Top = 0
    Width = 926
    Height = 51
    Align = alTop
    Caption = '['#51312#54924#51312#44148']'
    TabOrder = 0
    object Label1: TLabel
      Left = 44
      Top = 23
      Width = 60
      Height = 13
      Caption = #44368#50977#44396#48516
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object DBLCBox037: TDBLookupComboBox
      Left = 107
      Top = 20
      Width = 250
      Height = 21
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'CCD'
      ListField = 'CODNAME'
      ListSource = DS037
      TabOrder = 0
      OnClick = bbt_findClick
      OnEnter = DBLCBox037Enter
    end
    object bbt_find: TBitBtn
      Left = 362
      Top = 16
      Width = 80
      Height = 25
      Caption = #51312#54924'(&F)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 1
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
    object bbt_close: TBitBtn
      Left = 542
      Top = 16
      Width = 80
      Height = 25
      Caption = #51333#47308'(&X)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 3
      OnClick = bbt_closeClick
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
    object Panel5: TPanel
      Left = 0
      Top = 0
      Width = 77
      Height = 19
      AutoSize = True
      BevelOuter = bvNone
      Caption = #51312#54924#51312#44148
      Color = clNavy
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 4
    end
    object btn_EXCEL: TBitBtn
      Left = 442
      Top = 16
      Width = 100
      Height = 25
      Caption = '&EXCEL'#48320#54872
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 2
      OnClick = btn_EXCELClick
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000130B0000130B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333303
        333333333333337FF3333333333333903333333333333377FF33333333333399
        03333FFFFFFFFF777FF3000000999999903377777777777777FF0FFFF0999999
        99037F3337777777777F0FFFF099999999907F3FF777777777770F00F0999999
        99037F773777777777730FFFF099999990337F3FF777777777330F00FFFFF099
        03337F773333377773330FFFFFFFF09033337F3FF3FFF77733330F00F0000003
        33337F773777777333330FFFF0FF033333337F3FF7F3733333330F08F0F03333
        33337F7737F7333333330FFFF003333333337FFFF77333333333000000333333
        3333777777333333333333333333333333333333333333333333}
      NumGlyphs = 2
    end
  end
  object DBGridEH1: TDBGridEH
    Left = 0
    Top = 204
    Width = 926
    Height = 349
    TabStop = False
    Align = alClient
    DataSource = DS_GAEDCURT
    ImeName = #54620#44397#50612'('#54620#44544')'
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
    ReadOnly = True
    TabOrder = 2
    TitleFont.Charset = HANGEUL_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -13
    TitleFont.Name = #44404#47548#52404
    TitleFont.Style = []
    OnCellClick = DBGridEH1CellClick
    OnKeyPress = DBGridEH1KeyPress
    FooterRowCount = 0
    FrozenCols = 0
    TitleHeight = 0
    TitleLines = 0
    RowsHeight = 0
    RowLines = 0
    DrawMemoText = True
    Columns = <
      item
        FieldName = 'Lu_EDU_CLS_CD'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Title.TitleButton = False
        Title.SortMarker = smNoneEh
        Title.EndEllipsis = False
        Width = 86
        AlwaysShowEditButton = False
        EndEllipsis = True
        DropDownWidth = 0
        AutoDropDown = False
      end
      item
        FieldName = 'EDU_CRSE_CD'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Title.TitleButton = False
        Title.SortMarker = smNoneEh
        Title.EndEllipsis = False
        Width = 90
        AlwaysShowEditButton = False
        EndEllipsis = False
        DropDownWidth = 0
        AutoDropDown = False
      end
      item
        FieldName = 'EDU_CRSE_NM'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Title.TitleButton = False
        Title.SortMarker = smNoneEh
        Title.EndEllipsis = False
        Width = 102
        AlwaysShowEditButton = False
        EndEllipsis = True
        DropDownWidth = 0
        AutoDropDown = False
      end
      item
        FieldName = 'EDU_CTNT'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Title.TitleButton = False
        Title.SortMarker = smNoneEh
        Title.EndEllipsis = False
        Width = 97
        AlwaysShowEditButton = False
        EndEllipsis = True
        DropDownWidth = 0
        AutoDropDown = False
      end
      item
        FieldName = 'EDU_PTS'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Title.TitleButton = False
        Title.SortMarker = smNoneEh
        Title.EndEllipsis = False
        Width = 61
        AlwaysShowEditButton = True
        EndEllipsis = False
        DropDownWidth = 0
        AutoDropDown = False
      end
      item
        FieldName = 'PERSN_CON'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Title.TitleButton = False
        Title.SortMarker = smNoneEh
        Title.EndEllipsis = False
        Width = 65
        AlwaysShowEditButton = False
        EndEllipsis = True
        DropDownWidth = 0
        AutoDropDown = False
      end
      item
        FieldName = 'REGDTE'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Title.TitleButton = False
        Title.SortMarker = smNoneEh
        Title.EndEllipsis = False
        Width = 72
        AlwaysShowEditButton = False
        EndEllipsis = False
        DropDownWidth = 0
        AutoDropDown = False
      end
      item
        FieldName = 'CHA_DTE'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Title.TitleButton = False
        Title.SortMarker = smNoneEh
        Title.EndEllipsis = False
        Width = 71
        AlwaysShowEditButton = False
        EndEllipsis = False
        DropDownWidth = 0
        AutoDropDown = False
      end
      item
        FieldName = 'NEC_CLS'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Title.TitleButton = False
        Title.SortMarker = smNoneEh
        Title.EndEllipsis = False
        Width = 59
        AlwaysShowEditButton = False
        EndEllipsis = False
        DropDownWidth = 0
        AutoDropDown = False
      end
      item
        FieldName = 'YN_YN'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Title.TitleButton = False
        Title.SortMarker = smNoneEh
        Title.EndEllipsis = False
        Width = 72
        AlwaysShowEditButton = False
        EndEllipsis = False
        DropDownWidth = 0
        AutoDropDown = False
      end
      item
        FieldName = 'RE_YN'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Title.TitleButton = False
        Title.SortMarker = smNoneEh
        Title.EndEllipsis = False
        Width = 101
        AlwaysShowEditButton = False
        EndEllipsis = False
        DropDownWidth = 0
        AutoDropDown = False
      end>
  end
  object dbed_REGDTE: TDBEdit
    Left = 637
    Top = 114
    Width = 112
    Height = 21
    TabStop = False
    DataField = 'REGDTE'
    DataSource = DS_GAEDCURT
    ImeName = #54620#44397#50612'('#54620#44544')'
    TabOrder = 3
    Visible = False
    OnChange = dbed_REGDTEChange
  end
  object dbed_CHA_DTE: TDBEdit
    Left = 711
    Top = 18
    Width = 112
    Height = 21
    TabStop = False
    DataField = 'CHA_DTE'
    DataSource = DS_GAEDCURT
    ImeName = #54620#44397#50612'('#54620#44544')'
    TabOrder = 4
    Visible = False
  end
  object GBx2: TGroupBox
    Left = 0
    Top = 51
    Width = 926
    Height = 153
    Align = alTop
    Caption = '['#45236#50857']'
    TabOrder = 1
    object Label2: TLabel
      Left = 15
      Top = 25
      Width = 75
      Height = 13
      Caption = #44368#50977#44284#51221#47749
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label5: TLabel
      Left = 29
      Top = 51
      Width = 60
      Height = 13
      Caption = #44368#50977#54217#51216
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label7: TLabel
      Left = 501
      Top = 22
      Width = 60
      Height = 13
      Caption = #44368#50977#45236#50857
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label8: TLabel
      Left = 208
      Top = 51
      Width = 60
      Height = 13
      Caption = #44368#50977#45824#49345
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label3: TLabel
      Left = 29
      Top = 77
      Width = 60
      Height = 13
      Caption = #46321#47197#51068#51088
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label4: TLabel
      Left = 207
      Top = 77
      Width = 60
      Height = 13
      Caption = #48320#44221#51068#51088
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object dbmo_EDU_CTNT: TDBMemo
      Left = 564
      Top = 22
      Width = 352
      Height = 87
      DataField = 'EDU_CTNT'
      DataSource = DS_GAEDCURT
      ImeMode = imSHanguel
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 500
      TabOrder = 9
    end
    object DateTimePicker1: TDateTimePicker
      Left = 90
      Top = 74
      Width = 97
      Height = 21
      Date = 38139.603492476850000000
      Time = 38139.603492476850000000
      Color = clWhite
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParseInput = True
      TabOrder = 4
      OnChange = DateTimePicker1Change
    end
    object DateTimePicker2: TDateTimePicker
      Left = 268
      Top = 74
      Width = 97
      Height = 21
      Date = 38139.603671759260000000
      Time = 38139.603671759260000000
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParseInput = True
      TabOrder = 5
      OnChange = DateTimePicker2Change
    end
    object dbed_EDU_CRSE_CD: TDBEdit
      Left = 90
      Top = 22
      Width = 67
      Height = 21
      CharCase = ecUpperCase
      Color = clWhite
      DataField = 'EDU_CRSE_CD'
      DataSource = DS_GAEDCURT
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeMode = imSAlpha
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 8
      ParentFont = False
      TabOrder = 0
      OnExit = dbed_EDU_CRSE_CDExit
    end
    object dbed_EDU_CRSE_NM: TDBEdit
      Left = 157
      Top = 22
      Width = 324
      Height = 21
      Color = clWhite
      DataField = 'EDU_CRSE_NM'
      DataSource = DS_GAEDCURT
      ImeMode = imSHanguel
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 1
      OnExit = dbed_EDU_CRSE_NMExit
    end
    object dbed_EDU_PTS: TDBEdit
      Left = 90
      Top = 48
      Width = 66
      Height = 21
      AutoSelect = False
      AutoSize = False
      DataField = 'EDU_PTS'
      DataSource = DS_GAEDCURT
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 2
      OnExit = dbed_EDU_PTSExit
    end
    object dbed_PERSN_CON: TDBEdit
      Left = 268
      Top = 48
      Width = 212
      Height = 21
      DataField = 'PERSN_CON'
      DataSource = DS_GAEDCURT
      ImeMode = imSHanguel
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 3
      OnExit = dbed_PERSN_CONExit
    end
    object DBCBx_NEC_CLS: TDBCheckBox
      Left = 90
      Top = 102
      Width = 84
      Height = 17
      Caption = #54596#49688#50668#48512
      Color = clBtnFace
      DataField = 'NEC_CLS'
      DataSource = DS_GAEDCURT
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      TabOrder = 6
      ValueChecked = 'Y'
      ValueUnchecked = 'N'
      OnClick = DBCBx_NEC_CLSClick
    end
    object DBCBx_YN_YN: TDBCheckBox
      Left = 200
      Top = 102
      Width = 152
      Height = 17
      Caption = #48512#49436#51109#49849#51064#54596#50836#50668#48512
      DataField = 'YN_YN'
      DataSource = DS_GAEDCURT
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 7
      ValueChecked = 'Y'
      ValueUnchecked = 'N'
      OnClick = DBCBx_YN_YNClick
    end
    object DBCBx_RE_YN: TDBCheckBox
      Left = 383
      Top = 102
      Width = 122
      Height = 17
      Caption = #51116#44368#50977#44032#45733#50668#48512
      DataField = 'RE_YN'
      DataSource = DS_GAEDCURT
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 8
      ValueChecked = 'Y'
      ValueUnchecked = 'N'
      OnClick = DBCBx_RE_YNClick
    end
    object Panel1: TPanel
      Left = 0
      Top = 0
      Width = 77
      Height = 19
      AutoSize = True
      BevelOuter = bvNone
      Caption = #45236#50857
      Color = clNavy
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 10
    end
    object bbt_input: TBitBtn
      Left = 29
      Top = 122
      Width = 80
      Height = 25
      Caption = #52628#44032'(&N)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 11
      OnClick = bbt_inputClick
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
    end
    object bbt_delete: TBitBtn
      Left = 109
      Top = 122
      Width = 80
      Height = 25
      Caption = #49325#51228'(&D)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clRed
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 12
      OnClick = bbt_deleteClick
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
    object bbt_save: TBitBtn
      Left = 189
      Top = 122
      Width = 80
      Height = 25
      Caption = #51200#51109'(&S)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 13
      OnClick = bbt_saveClick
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
  end
  object pl_Wait2: TPanel
    Left = 314
    Top = 217
    Width = 253
    Height = 56
    BevelInner = bvLowered
    BevelWidth = 2
    Color = 8421631
    TabOrder = 5
    Visible = False
    object Label17: TLabel
      Left = 77
      Top = 23
      Width = 160
      Height = 13
      Caption = #51088#47308#51312#54924' '#51473' '#51077#45768#45796'...'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Animate1: TAnimate
      Left = 17
      Top = 5
      Width = 16
      Height = 16
      Active = True
      CommonAVI = aviFindComputer
      StopFrame = 8
    end
  end
  object DS_GAEDCURT: TDataSource
    DataSet = CDSet_GAEDCURT
    Left = 431
    Top = 328
  end
  object DS037: TDataSource
    DataSet = CDSet037
    Left = 300
    Top = 5
  end
  object CDSet037: TADOQuery
    Connection = GADMCOS.ADOConn
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT '
      '    CCD,'#9
      '    CODEGUBN,'
      '    CODNAME,'#9
      '    ETC,'
      '    ISNULL(SORT,0) SORT,'
      '    YN'
      'FROM CCCODEST'
      'WHERE CODEGUBN = '#39'037'#39
      'AND YN IN ('#39'Y'#39', '#39'y'#39')'
      'ORDER BY SORT, CCD')
    Left = 254
    Top = 5
    object CDSet037CCD: TStringField
      DisplayWidth = 10
      FieldName = 'CCD'
      Size = 10
    end
    object CDSet037CODEGUBN: TStringField
      DisplayWidth = 3
      FieldName = 'CODEGUBN'
      Size = 3
    end
    object CDSet037CODNAME: TStringField
      DisplayWidth = 50
      FieldName = 'CODNAME'
      Size = 50
    end
    object CDSet037ETC: TStringField
      FieldName = 'ETC'
      Size = 100
    end
    object CDSet037SORT: TBCDField
      FieldName = 'SORT'
      Precision = 18
      Size = 0
    end
    object CDSet037YN: TStringField
      DisplayWidth = 1
      FieldName = 'YN'
      Size = 1
    end
  end
  object CDSet_GAEDCHAT: TADOQuery
    Connection = GADMCOS.ADOConn
    CursorType = ctStatic
    Parameters = <
      item
        Name = 'IN_EDU_CRSE_CD'
        Size = -1
        Value = Null
      end>
    SQL.Strings = (
      'SELECT'
      '    A.EDU_CRSE_CD EDU_CRSE_CD,'#9'/*'#44368#50977#44284#51221#53076#46300'*//*Y*/'#9'/*'#44368#50977#45380#46020'*/'
      '    A.EDU_YR EDU_YR,'#9
      '    A.EDU_ORD_NUM EDU_ORD_NUM,'#9
      '    A.T_EDU_CAPA T_EDU_CAPA,'#9#9
      '    A.T_ATT_NUM T_ATT_NUM,'#9#9'/*'#52509#52280#49437#51064#50896'*/'
      '    A.EDU_PLACE EDU_PLACE,'#9#9'/*'#44368#50977#51109#49548'*/'
      '    A.EDU_SDTE EDU_SDTE,'#9#9'/*'#44368#50977#49884#51089#51068#51088'*/'
      '    A.EDU_EDTE EDU_EDTE,'#9#9'/*'#44368#50977#51333#47308#51068#51088'*/'
      '    A.LECT_NM LECT_NM,'#9#9'    /*'#44053#49324#47749#51201#50836'*//*'#44368#50977#45812#45817#51088'*//*'#50696#49328'*/'
      '    A.EDU_DID EDU_DID,'#9#9
      '    A.BUD BUD,'#9#9
      '    A.MONY_REAL MONY_REAL,'#9#9
      '    A.EMP_INS_AMT EMP_INS_AMT,'#9#9
      '    A.EDU_TIM EDU_TIM'#9#9#9#9
      'FROM GAEDCHAT A'
      'WHERE A.EDU_CRSE_CD = :IN_EDU_CRSE_CD')
    Left = 595
    Top = 146
    object CDSet_GAEDCHATEDU_CRSE_CD: TStringField
      FieldName = 'EDU_CRSE_CD'
    end
    object CDSet_GAEDCHATEDU_YR: TStringField
      FieldName = 'EDU_YR'
    end
    object CDSet_GAEDCHATEDU_ORD_NUM: TIntegerField
      FieldName = 'EDU_ORD_NUM'
    end
    object CDSet_GAEDCHATT_EDU_CAPA: TIntegerField
      FieldName = 'T_EDU_CAPA'
    end
    object CDSet_GAEDCHATT_ATT_NUM: TIntegerField
      FieldName = 'T_ATT_NUM'
    end
    object CDSet_GAEDCHATEDU_PLACE: TStringField
      FieldName = 'EDU_PLACE'
    end
    object CDSet_GAEDCHATEDU_SDTE: TStringField
      FieldName = 'EDU_SDTE'
    end
    object CDSet_GAEDCHATEDU_EDTE: TStringField
      FieldName = 'EDU_EDTE'
    end
    object CDSet_GAEDCHATLECT_NM: TStringField
      FieldName = 'LECT_NM'
    end
    object CDSet_GAEDCHATEDU_DID: TStringField
      FieldName = 'EDU_DID'
    end
    object CDSet_GAEDCHATBUD: TFloatField
      FieldName = 'BUD'
    end
    object CDSet_GAEDCHATMONY_REAL: TFloatField
      FieldName = 'MONY_REAL'
    end
    object CDSet_GAEDCHATEMP_INS_AMT: TFloatField
      FieldName = 'EMP_INS_AMT'
    end
    object CDSet_GAEDCHATEDU_TIM: TBCDField
      FieldName = 'EDU_TIM'
      Precision = 12
      Size = 0
    end
  end
  object CDSet_GAEDCURT: TADOQuery
    Connection = GADMCOS.ADOConn
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    AfterOpen = CDSet_GAEDCURTAfterOpen
    AfterInsert = CDSet_GAEDCURTAfterInsert
    AfterEdit = CDSet_GAEDCURTAfterEdit
    BeforePost = CDSet_GAEDCURTBeforePost
    AfterPost = CDSet_GAEDCURTAfterPost
    BeforeDelete = CDSet_GAEDCURTBeforeDelete
    AfterScroll = CDSet_GAEDCURTAfterScroll
    Parameters = <>
    SQL.Strings = (
      'SELECT * FROM GAEDCURT')
    Left = 328
    Top = 328
    object CDSet_GAEDCURTYR: TStringField
      Tag = 1
      DisplayLabel = #45380#46020
      FieldName = 'YR'
      Size = 4
    end
    object CDSet_GAEDCURTLu_EDU_CLS_CD: TStringField
      Tag = 1
      DisplayLabel = #44368#50977#44396#48516
      DisplayWidth = 50
      FieldKind = fkLookup
      FieldName = 'Lu_EDU_CLS_CD'
      LookupDataSet = CDSet037
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'EDU_CLS_CD'
      Size = 50
      Lookup = True
    end
    object CDSet_GAEDCURTEDU_CRSE_CD: TStringField
      Tag = 1
      DisplayLabel = #44368#50977#44284#51221#53076#46300
      FieldName = 'EDU_CRSE_CD'
      Size = 10
    end
    object CDSet_GAEDCURTEDU_CRSE_NM: TStringField
      Tag = 1
      DisplayLabel = #44368#50977#44284#51221#47749
      FieldName = 'EDU_CRSE_NM'
      Size = 100
    end
    object CDSet_GAEDCURTEDU_CLS_CD: TStringField
      Tag = 1
      FieldName = 'EDU_CLS_CD'
      Size = 2
    end
    object CDSet_GAEDCURTEDU_CTNT: TStringField
      Tag = 1
      DisplayLabel = #44368#50977#45236#50857
      FieldName = 'EDU_CTNT'
      Size = 200
    end
    object CDSet_GAEDCURTEDU_PTS: TBCDField
      Tag = 1
      DisplayLabel = #44368#50977#54217#51216
      FieldName = 'EDU_PTS'
      Precision = 5
      Size = 1
    end
    object CDSet_GAEDCURTPERSN_CON: TStringField
      Tag = 1
      DisplayLabel = #44368#50977#45824#49345
      FieldName = 'PERSN_CON'
    end
    object CDSet_GAEDCURTREGDTE: TStringField
      Tag = 1
      DisplayLabel = #46321#47197#51068#51088
      FieldName = 'REGDTE'
      EditMask = '0000-00-00;0;_'
      Size = 10
    end
    object CDSet_GAEDCURTCHA_DTE: TStringField
      Tag = 1
      DisplayLabel = #48320#44221#51068#51088
      FieldName = 'CHA_DTE'
      EditMask = '0000-00-00;0;_'
      Size = 10
    end
    object CDSet_GAEDCURTNEC_CLS: TStringField
      Tag = 1
      DisplayLabel = #54596#49688#50668#48512
      FieldName = 'NEC_CLS'
      Size = 1
    end
    object CDSet_GAEDCURTYN_YN: TStringField
      Tag = 1
      DisplayLabel = #49849#51064#54596#50668#48512
      FieldName = 'YN_YN'
      Size = 1
    end
    object CDSet_GAEDCURTRE_YN: TStringField
      Tag = 1
      DisplayLabel = #51116#44368#50977#44032#45733#50668#48512
      FieldName = 'RE_YN'
      Size = 1
    end
    object CDSet_GAEDCURTEDIT_DTE: TStringField
      FieldName = 'EDIT_DTE'
      Size = 10
    end
    object CDSet_GAEDCURTEDIT_ID: TStringField
      FieldName = 'EDIT_ID'
      Size = 5
    end
    object CDSet_GAEDCURTCLS_CD: TStringField
      FieldName = 'CLS_CD'
      Size = 5
    end
    object CDSet_GAEDCURTGAR_DTE: TStringField
      FieldName = 'GAR_DTE'
      Size = 10
    end
  end
  object CDSetChk: TADOQuery
    Connection = GADMCOS.ADOConn
    Parameters = <>
    Left = 328
    Top = 392
    object CDSetChkEDU_CRSE_CD: TStringField
      FieldName = 'EDU_CRSE_CD'
    end
  end
  object AdvExcel1: TAdvExcel
    ExeName = 'Excel'
    FilterReturnedData = False
    StripCRLF = False
    Left = 663
    Top = 10
  end
end
