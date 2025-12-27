object GC3150S: TGC3150S
  Left = 309
  Top = 242
  BorderIcons = [biSystemMenu, biMaximize]
  BorderStyle = bsNone
  Caption = 'GC3150S '#50696#44552#48324' '#44144#47000#45236#50669' '#51312#54924
  ClientHeight = 598
  ClientWidth = 1042
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = #44404#47548#52404
  Font.Style = []
  FormStyle = fsMDIChild
  KeyPreview = True
  OldCreateOrder = True
  Position = poScreenCenter
  Visible = True
  OnClose = FormClose
  OnCreate = FormCreate
  OnKeyDown = FormKeyDown
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 12
  object Label3: TLabel
    Left = 265
    Top = 57
    Width = 48
    Height = 12
    Caption = #50696#44552#51333#47785
  end
  object Splitter1: TSplitter
    Left = 0
    Top = 366
    Width = 1042
    Height = 6
    Cursor = crVSplit
    Align = alBottom
    Beveled = True
  end
  object pn_input: TPanel
    Left = 0
    Top = 0
    Width = 1042
    Height = 88
    Align = alTop
    TabOrder = 0
    object Label1: TLabel
      Left = 265
      Top = 16
      Width = 48
      Height = 12
      Caption = #51312#54924#44592#44036
    end
    object Label9: TLabel
      Left = 422
      Top = 16
      Width = 6
      Height = 12
      Caption = '~'
    end
    object TLabel
      Left = 19
      Top = 16
      Width = 52
      Height = 12
      Caption = #44228#51340#48264#54840
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label17: TLabel
      Left = 19
      Top = 62
      Width = 48
      Height = 12
      Caption = #51088#44552#51333#47448
    end
    object Label2: TLabel
      Left = 265
      Top = 62
      Width = 48
      Height = 12
      Caption = #50696#44552#51333#47785
    end
    object Label4: TLabel
      Left = 528
      Top = 62
      Width = 48
      Height = 12
      Caption = #50696#52824#44592#44288
    end
    object Label6: TLabel
      Left = 784
      Top = 62
      Width = 48
      Height = 12
      Caption = #51068#47144#48264#54840
    end
    object Bevel1: TBevel
      Left = 11
      Top = 42
      Width = 1012
      Height = 9
      Shape = bsBottomLine
    end
    object combx_accno: TComboBox
      Left = 82
      Top = 12
      Width = 160
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      ItemHeight = 12
      Sorted = True
      TabOrder = 0
      OnChange = combx_accnoChange
      OnDropDown = combx_accnoDropDown
      OnKeyDown = combx_accnoKeyDown
    end
    object dtp_from: TDateTimePicker
      Left = 325
      Top = 12
      Width = 97
      Height = 20
      Date = 36228.602468981480000000
      Time = 36228.602468981480000000
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 1
      OnChange = dtp_fromChange
    end
    object dtp_to: TDateTimePicker
      Left = 432
      Top = 12
      Width = 97
      Height = 20
      Date = 36228.602468981480000000
      Time = 36228.602468981480000000
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 2
      OnChange = dtp_fromChange
    end
    object ed_Kind: TEdit
      Left = 82
      Top = 58
      Width = 25
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 2
      TabOrder = 3
      OnChange = ed_kindChange
    end
    object dblcombx_funds_knd: TDBLookupComboBox
      Left = 107
      Top = 58
      Width = 134
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'CCD'
      ListField = 'CODNAME'
      ListSource = GCCmnDMS.DS01
      TabOrder = 4
      OnClick = dblcombx_funds_kndClick
    end
    object ed_Save: TEdit
      Left = 325
      Top = 58
      Width = 23
      Height = 20
      CharCase = ecUpperCase
      ImeMode = imSAlpha
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 2
      TabOrder = 5
      OnChange = ed_SaveChange
    end
    object dblcombx_save: TDBLookupComboBox
      Left = 348
      Top = 58
      Width = 154
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'CCD'
      ListField = 'CODNAME'
      ListSource = GCCmnDMS.DS09
      TabOrder = 6
      OnClick = dblcombx_saveClick
    end
    object ed_Bank: TEdit
      Left = 587
      Top = 58
      Width = 23
      Height = 20
      CharCase = ecUpperCase
      ImeMode = imSAlpha
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 2
      TabOrder = 7
      OnChange = ed_BankChange
    end
    object dblcombx_Bank: TDBLookupComboBox
      Left = 610
      Top = 58
      Width = 144
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'CCD'
      ListField = 'CODNAME'
      ListSource = GCCmnDMS.DS08
      TabOrder = 8
      OnClick = dblcombx_BankClick
    end
    object ed_Seqno: TEdit
      Left = 843
      Top = 58
      Width = 41
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 5
      TabOrder = 9
    end
    object bbt_select: TBitBtn
      Left = 923
      Top = 7
      Width = 100
      Height = 35
      Caption = #51312#54924'(&F)'
      TabOrder = 10
      OnClick = bbt_selectClick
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
    object bbtnDateSelector: TBitBtn
      Left = 532
      Top = 12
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
      TabOrder = 11
      OnClick = bbtnDateSelectorClick
    end
    object RzBitBtn1: TRzBitBtn
      Left = 821
      Top = 7
      Width = 100
      Height = 35
      Caption = 'EXCEL'
      TabOrder = 12
      OnClick = RzBitBtn1Click
      Glyph.Data = {
        4E010000424D4E01000000000000760000002800000012000000120000000100
        040000000000D800000000000000000000001000000000000000000000000000
        BF0000BF000000BFBF00BF000000BF00BF00BFBF0000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00777777777777
        7777770000007777777777777777770000007777777777770007770000007444
        4400000006007700000074FFFF08880600080700000074F008000060EE070700
        000074FFFFF8060EE0047700000074F0088060EE00F47700000074FFFF060EE0
        00747700000074F00800EE0EE0047700000074FFFF0EE0F0EE047700000074F0
        080000F000047700000074FFFFFFFFFFFFF47700000074444444444444447700
        000074F444F444F444F477000000744444444444444477000000777777777777
        777777000000777777777777777777000000}
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 548
    Width = 1042
    Height = 50
    Align = alBottom
    TabOrder = 1
    object BitBtn1: TBitBtn
      Left = 927
      Top = 8
      Width = 100
      Height = 35
      Caption = #51333#47308'(&X)'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 0
      OnClick = BitBtn1Click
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
  end
  object Panel3: TPanel
    Left = 0
    Top = 372
    Width = 1042
    Height = 176
    Align = alBottom
    BevelInner = bvLowered
    BorderWidth = 4
    TabOrder = 2
    object DBGrid1: TDBGrid
      Left = 6
      Top = 39
      Width = 1030
      Height = 131
      Align = alClient
      BorderStyle = bsNone
      DataSource = DS2
      ImeName = #54620#44397#50612'('#54620#44544')'
      Options = [dgTitles, dgIndicator, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection]
      TabOrder = 0
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -12
      TitleFont.Name = #44404#47548#52404
      TitleFont.Style = []
      OnTitleClick = DBGrid1TitleClick
      Columns = <
        item
          Color = 14737632
          Expanded = False
          FieldName = 'ROWNO'
          ReadOnly = True
          Title.Alignment = taCenter
          Title.Caption = #54665
          Width = 31
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'hospi_nm_lk'
          Title.Alignment = taCenter
          Title.Caption = #49324#50629#51109
          Width = 69
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'ACCNO'
          Title.Alignment = taCenter
          Title.Caption = #44228#51340#48264#54840
          Width = 154
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'ACCT_CD'
          Title.Alignment = taCenter
          Title.Caption = #44228#51221
          Width = 47
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'acct_cdnm_lk'
          Title.Alignment = taCenter
          Title.Caption = #44228#51221#44284#47785#47749
          Width = 114
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'svg_trs_cdnm_lk'
          Title.Alignment = taCenter
          Title.Caption = #50696#44552#52376#47532#44396#48516
          Width = 102
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'D_MONY'
          Title.Alignment = taCenter
          Title.Caption = #52264#48320#44552#50529
          Width = 159
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'C_MONY'
          Title.Alignment = taCenter
          Title.Caption = #45824#48320#44552#50529
          Width = 158
          Visible = True
        end>
    end
    object Panel4: TPanel
      Left = 6
      Top = 6
      Width = 1030
      Height = 33
      Align = alTop
      Alignment = taLeftJustify
      BorderWidth = 8
      Caption = #44208#51032#49345#49464#45236#50669
      TabOrder = 1
    end
  end
  object Panel5: TPanel
    Left = 0
    Top = 88
    Width = 1042
    Height = 278
    Align = alClient
    BevelInner = bvLowered
    BorderWidth = 4
    TabOrder = 3
    object Panel1: TPanel
      Left = 6
      Top = 248
      Width = 1030
      Height = 24
      Align = alBottom
      TabOrder = 0
      object TLabel
        Left = 472
        Top = 6
        Width = 52
        Height = 12
        Caption = #44552#50529#54633#44228
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Static1: TStaticText
        Left = 535
        Top = 3
        Width = 168
        Height = 19
        Alignment = taRightJustify
        AutoSize = False
        BorderStyle = sbsSunken
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 0
      end
      object Static2: TStaticText
        Left = 704
        Top = 3
        Width = 168
        Height = 19
        Alignment = taRightJustify
        AutoSize = False
        BorderStyle = sbsSunken
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 1
      end
    end
    object DBGrid2: TDBGrid
      Left = 6
      Top = 6
      Width = 1030
      Height = 242
      Align = alClient
      BorderStyle = bsNone
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      Options = [dgTitles, dgIndicator, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit, dgMultiSelect]
      ReadOnly = True
      TabOrder = 1
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -12
      TitleFont.Name = #44404#47548#52404
      TitleFont.Style = []
      OnDblClick = DBGrid2DblClick
      OnTitleClick = DBGrid2TitleClick
      Columns = <
        item
          Alignment = taCenter
          Expanded = False
          FieldName = 'ACCNO'
          Title.Alignment = taCenter
          Title.Caption = #44228#51340#48264#54840
          Width = 129
          Visible = True
        end
        item
          Alignment = taCenter
          Expanded = False
          FieldName = 'FIS_DTE'
          Title.Alignment = taCenter
          Title.Caption = #44208#51032#51068#51088
          Width = 85
          Visible = True
        end
        item
          Alignment = taCenter
          Expanded = False
          FieldName = 'SLPNO'
          Title.Alignment = taCenter
          Width = 113
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'D_MONY'
          Title.Alignment = taCenter
          Title.Caption = #52264#48320#44552#50529
          Width = 118
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'C_MONY'
          Title.Alignment = taCenter
          Title.Caption = #45824#48320#44552#50529
          Width = 108
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'SVG_TRSNM'
          Title.Alignment = taCenter
          Title.Caption = #50696#44552#52376#47532#44396#48516
          Width = 102
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'COMMENTS'
          Title.Alignment = taCenter
          Title.Caption = #54408#47749
          Width = 353
          Visible = True
        end>
    end
    object sgd_accnolist: TStringGrid
      Left = 191
      Top = 103
      Width = 513
      Height = 145
      TabStop = False
      Color = 16772846
      ColCount = 6
      DefaultColWidth = 60
      DefaultRowHeight = 18
      RowCount = 6
      Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRowSelect]
      TabOrder = 2
      Visible = False
      OnDblClick = sgd_accnolistDblClick
      OnExit = sgd_accnolistExit
      OnKeyDown = sgd_accnolistKeyDown
      ColWidths = (
        8
        76
        134
        120
        87
        57)
    end
    object AdvColumnGrid1: TAdvColumnGrid
      Left = 8
      Top = 160
      Width = 1009
      Height = 90
      Cursor = crDefault
      ColCount = 7
      DefaultRowHeight = 21
      FixedCols = 0
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Tahoma'
      Font.Style = []
      Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRangeSelect, goDrawFocusSelected]
      ParentFont = False
      ScrollBars = ssBoth
      TabOrder = 3
      Visible = False
      ActiveCellFont.Charset = DEFAULT_CHARSET
      ActiveCellFont.Color = clWindowText
      ActiveCellFont.Height = -11
      ActiveCellFont.Name = 'Tahoma'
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
      FilterDropDown.Height = 200
      FilterDropDown.Width = 200
      FilterDropDownClear = '(All)'
      FixedColWidth = 194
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
      Version = '3.1.2.2'
      Columns = <
        item
          AutoMinSize = 0
          AutoMaxSize = 0
          Alignment = taLeftJustify
          Borders = []
          BorderPen.Color = clSilver
          CheckFalse = 'N'
          CheckTrue = 'Y'
          Color = clWindow
          ColumnPopupType = cpFixedCellsRClick
          DropDownCount = 8
          EditLength = 0
          Editor = edNormal
          FilterCaseSensitive = False
          Fixed = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          HeaderAlignment = taLeftJustify
          HeaderFont.Charset = DEFAULT_CHARSET
          HeaderFont.Color = clWindowText
          HeaderFont.Height = -11
          HeaderFont.Name = 'MS Sans Serif'
          HeaderFont.Style = []
          MinSize = 0
          MaxSize = 0
          Password = False
          PrintBorders = [cbTop, cbLeft, cbRight, cbBottom]
          PrintColor = clWhite
          PrintFont.Charset = DEFAULT_CHARSET
          PrintFont.Color = clWindowText
          PrintFont.Height = -11
          PrintFont.Name = 'MS Sans Serif'
          PrintFont.Style = []
          ReadOnly = False
          ShowBands = False
          SortStyle = ssAutomatic
          SpinMax = 0
          SpinMin = 0
          SpinStep = 1
          Tag = 0
          Width = 194
        end
        item
          AutoMinSize = 0
          AutoMaxSize = 0
          Alignment = taLeftJustify
          Borders = []
          BorderPen.Color = clSilver
          CheckFalse = 'N'
          CheckTrue = 'Y'
          Color = clWindow
          ColumnPopupType = cpFixedCellsRClick
          DropDownCount = 8
          EditLength = 0
          Editor = edNormal
          FilterCaseSensitive = False
          Fixed = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          HeaderAlignment = taLeftJustify
          HeaderFont.Charset = DEFAULT_CHARSET
          HeaderFont.Color = clWindowText
          HeaderFont.Height = -11
          HeaderFont.Name = 'MS Sans Serif'
          HeaderFont.Style = []
          MinSize = 0
          MaxSize = 0
          Password = False
          PrintBorders = [cbTop, cbLeft, cbRight, cbBottom]
          PrintColor = clWhite
          PrintFont.Charset = DEFAULT_CHARSET
          PrintFont.Color = clWindowText
          PrintFont.Height = -11
          PrintFont.Name = 'MS Sans Serif'
          PrintFont.Style = []
          ReadOnly = False
          ShowBands = False
          SortStyle = ssAutomatic
          SpinMax = 0
          SpinMin = 0
          SpinStep = 1
          Tag = 0
          Width = 101
        end
        item
          AutoMinSize = 0
          AutoMaxSize = 0
          Alignment = taLeftJustify
          Borders = []
          BorderPen.Color = clSilver
          CheckFalse = 'N'
          CheckTrue = 'Y'
          Color = clWindow
          ColumnPopupType = cpFixedCellsRClick
          DropDownCount = 8
          EditLength = 0
          Editor = edNormal
          FilterCaseSensitive = False
          Fixed = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          HeaderAlignment = taLeftJustify
          HeaderFont.Charset = DEFAULT_CHARSET
          HeaderFont.Color = clWindowText
          HeaderFont.Height = -11
          HeaderFont.Name = 'MS Sans Serif'
          HeaderFont.Style = []
          MinSize = 0
          MaxSize = 0
          Password = False
          PrintBorders = [cbTop, cbLeft, cbRight, cbBottom]
          PrintColor = clWhite
          PrintFont.Charset = DEFAULT_CHARSET
          PrintFont.Color = clWindowText
          PrintFont.Height = -11
          PrintFont.Name = 'MS Sans Serif'
          PrintFont.Style = []
          ReadOnly = False
          ShowBands = False
          SortStyle = ssAutomatic
          SpinMax = 0
          SpinMin = 0
          SpinStep = 1
          Tag = 0
          Width = 126
        end
        item
          AutoMinSize = 0
          AutoMaxSize = 0
          Alignment = taLeftJustify
          Borders = []
          BorderPen.Color = clSilver
          CheckFalse = 'N'
          CheckTrue = 'Y'
          Color = clWindow
          ColumnPopupType = cpFixedCellsRClick
          DropDownCount = 8
          EditLength = 0
          Editor = edNormal
          FilterCaseSensitive = False
          Fixed = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          HeaderAlignment = taLeftJustify
          HeaderFont.Charset = DEFAULT_CHARSET
          HeaderFont.Color = clWindowText
          HeaderFont.Height = -11
          HeaderFont.Name = 'MS Sans Serif'
          HeaderFont.Style = []
          MinSize = 0
          MaxSize = 0
          Password = False
          PrintBorders = [cbTop, cbLeft, cbRight, cbBottom]
          PrintColor = clWhite
          PrintFont.Charset = DEFAULT_CHARSET
          PrintFont.Color = clWindowText
          PrintFont.Height = -11
          PrintFont.Name = 'MS Sans Serif'
          PrintFont.Style = []
          ReadOnly = False
          ShowBands = False
          SortStyle = ssAutomatic
          SpinMax = 0
          SpinMin = 0
          SpinStep = 1
          Tag = 0
          Width = 158
        end
        item
          AutoMinSize = 0
          AutoMaxSize = 0
          Alignment = taLeftJustify
          Borders = []
          BorderPen.Color = clSilver
          CheckFalse = 'N'
          CheckTrue = 'Y'
          Color = clWindow
          ColumnPopupType = cpFixedCellsRClick
          DropDownCount = 8
          EditLength = 0
          Editor = edNormal
          FilterCaseSensitive = False
          Fixed = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          HeaderAlignment = taLeftJustify
          HeaderFont.Charset = DEFAULT_CHARSET
          HeaderFont.Color = clWindowText
          HeaderFont.Height = -11
          HeaderFont.Name = 'MS Sans Serif'
          HeaderFont.Style = []
          MinSize = 0
          MaxSize = 0
          Password = False
          PrintBorders = [cbTop, cbLeft, cbRight, cbBottom]
          PrintColor = clWhite
          PrintFont.Charset = DEFAULT_CHARSET
          PrintFont.Color = clWindowText
          PrintFont.Height = -11
          PrintFont.Name = 'MS Sans Serif'
          PrintFont.Style = []
          ReadOnly = False
          ShowBands = False
          SortStyle = ssAutomatic
          SpinMax = 0
          SpinMin = 0
          SpinStep = 1
          Tag = 0
          Width = 129
        end
        item
          AutoMinSize = 0
          AutoMaxSize = 0
          Alignment = taLeftJustify
          Borders = []
          BorderPen.Color = clSilver
          CheckFalse = 'N'
          CheckTrue = 'Y'
          Color = clWindow
          ColumnPopupType = cpFixedCellsRClick
          DropDownCount = 8
          EditLength = 0
          Editor = edNormal
          FilterCaseSensitive = False
          Fixed = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Tahoma'
          Font.Style = []
          HeaderAlignment = taLeftJustify
          HeaderFont.Charset = DEFAULT_CHARSET
          HeaderFont.Color = clWindowText
          HeaderFont.Height = -12
          HeaderFont.Name = 'Tahoma'
          HeaderFont.Style = []
          MinSize = 0
          MaxSize = 0
          Password = False
          PrintBorders = [cbTop, cbLeft, cbRight, cbBottom]
          PrintColor = clWhite
          PrintFont.Charset = DEFAULT_CHARSET
          PrintFont.Color = clWindowText
          PrintFont.Height = -11
          PrintFont.Name = 'MS Sans Serif'
          PrintFont.Style = []
          ReadOnly = False
          ShowBands = False
          SortStyle = ssAutomatic
          SpinMax = 0
          SpinMin = 0
          SpinStep = 1
          Tag = 0
          Width = 140
        end
        item
          AutoMinSize = 0
          AutoMaxSize = 0
          Alignment = taLeftJustify
          Borders = []
          BorderPen.Color = clSilver
          CheckFalse = 'N'
          CheckTrue = 'Y'
          Color = clWindow
          ColumnPopupType = cpFixedCellsRClick
          DropDownCount = 8
          EditLength = 0
          Editor = edNormal
          FilterCaseSensitive = False
          Fixed = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Tahoma'
          Font.Style = []
          HeaderAlignment = taLeftJustify
          HeaderFont.Charset = DEFAULT_CHARSET
          HeaderFont.Color = clWindowText
          HeaderFont.Height = -12
          HeaderFont.Name = 'Tahoma'
          HeaderFont.Style = []
          MinSize = 0
          MaxSize = 0
          Password = False
          PrintBorders = [cbTop, cbLeft, cbRight, cbBottom]
          PrintColor = clWhite
          PrintFont.Charset = DEFAULT_CHARSET
          PrintFont.Color = clWindowText
          PrintFont.Height = -11
          PrintFont.Name = 'MS Sans Serif'
          PrintFont.Style = []
          ReadOnly = False
          ShowBands = False
          SortStyle = ssAutomatic
          SpinMax = 0
          SpinMin = 0
          SpinStep = 1
          Tag = 0
          Width = 132
        end>
      ColWidths = (
        194
        101
        126
        158
        129
        140
        132)
    end
  end
  object DS2: TDataSource
    DataSet = CDSet2
    Left = 62
    Top = 291
  end
  object DS1: TDataSource
    DataSet = CDSet1
    OnDataChange = DS1DataChange
    Left = 42
    Top = 192
  end
  object CDSet1: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    CursorType = ctStatic
    AfterOpen = CDSet1AfterOpen
    AfterClose = CDSet1AfterClose
    Parameters = <>
    SQL.Strings = (
      'SELECT    A.FUNDS_KND_CD           FUNDS_KND_CD,'
      '          A.SVG_CD                 SVG_CD      ,'
      '          A.BNK_CD                 BNK_CD      ,'
      '          A.SEQNO                  SEQNO    ,'
      '          C.ACCNO                  ACCNO    ,'
      '          A.FIS_DTE                FIS_DTE  ,'
      '          A.SLPNO                  SLPNO    ,'
      '          B.CODNAME                SVG_TRSNM,'
      '          SUM(ISNULL(A.D_MONY,0))  D_MONY,'
      '          SUM(ISNULL(A.C_MONY,0))  C_MONY,'
      '          A.COMMENTS'
      '     FROM GCMSVTMT A, CCCODEST B, GCMSVMBT C'
      '    WHERE A.FUNDS_KND_CD LIKE rtrim('#39#39') + '#39'%'#39
      '      AND A.SVG_CD       LIKE rtrim('#39#39') + '#39'%'#39
      '      AND A.BNK_CD       LIKE rtrim('#39#39') + '#39'%'#39
      '      AND A.SEQNO        LIKE rtrim('#39#39') + '#39'%'#39
      
        '      AND ( (CONVERT(NUMERIC, A.SVG_TRS_CD) <= 4) OR (CONVERT(NU' +
        'MERIC, A.SVG_TRS_CD) IN (8, 11) ) )'
      '      AND A.FIS_DTE BETWEEN '#39'0'#39' AND '#39'9'#39
      '      AND A.SLPNO  > '#39'0'#39
      '      AND B.CCD = A.SVG_TRS_CD'
      '      AND B.CODEGUBN    = '#39'109'#39
      '      AND C.FUNDS_KND_CD = A.FUNDS_KND_CD'
      '      AND C.SVG_CD       = A.SVG_CD'
      '      AND C.BNK_CD       = A.BNK_CD'
      '      AND C.SEQNO        = A.SEQNO'
      '    GROUP BY A.FUNDS_KND_CD, A.SVG_CD, A.BNK_CD, A.SEQNO,'
      '             C.ACCNO, A.FIS_DTE , A.SLPNO, B.CODNAME, A.COMMENTS')
    Left = 16
    Top = 192
    object CDSet1FUNDS_KND_CD: TStringField
      FieldName = 'FUNDS_KND_CD'
      Size = 2
    end
    object CDSet1SVG_CD: TStringField
      FieldName = 'SVG_CD'
      Size = 2
    end
    object CDSet1BNK_CD: TStringField
      FieldName = 'BNK_CD'
      Size = 2
    end
    object CDSet1SEQNO: TStringField
      FieldName = 'SEQNO'
      Size = 5
    end
    object CDSet1ACCNO: TStringField
      FieldName = 'ACCNO'
      Size = 22
    end
    object CDSet1FIS_DTE: TStringField
      FieldName = 'FIS_DTE'
      EditMask = '9999-99-99;0;_'
      Size = 8
    end
    object CDSet1SLPNO: TStringField
      DisplayLabel = #51204#54364#48264#54840
      FieldName = 'SLPNO'
      EditMask = '########-#-###;0;'
      Size = 13
    end
    object CDSet1SVG_TRSNM: TStringField
      FieldName = 'SVG_TRSNM'
      Size = 100
    end
    object CDSet1D_MONY: TBCDField
      FieldName = 'D_MONY'
      DisplayFormat = '\##,##0'
      EditFormat = '0'
      Precision = 32
      Size = 2
    end
    object CDSet1C_MONY: TBCDField
      FieldName = 'C_MONY'
      DisplayFormat = '\##,##0'
      EditFormat = '0'
      Precision = 32
      Size = 2
    end
    object CDSet1COMMENTS: TStringField
      DisplayWidth = 20
      FieldName = 'COMMENTS'
      Size = 100
    end
  end
  object CDSet2: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      ' SELECT A.FIS_DTE          FIS_DTE ,'
      ' '#9#9'A.SLP_CD           SLP_CD  ,'
      ' '#9#9'A.BIL_NO           SEQNO   ,'
      ' '#9#9'A.ROWNO            ROWNO   ,'
      ' '#9#9'A.ACCT_CD          ACCT_CD,'
      #9#9'ISNULL(A.D_MONY, 0)   D_MONY  ,'
      ' '#9#9'ISNULL(A.C_MONY, 0)   C_MONY  ,'
      ' '#9#9'A.FUNDS_CD         FUNDS_CD,'
      ' '#9#9'A.ACCNO            ACCNO   ,'
      ' '#9#9'A.SLP_ACT_CD       SLP_ACT_CD,'
      ' '#9#9'A.SDTE             SDTE    ,'
      ' '#9#9'A.EDTE             EDTE    ,'
      ' '#9#9'A.COMMENTS         COMMENTS ,'
      ' '#9#9'A.SVG_TRS_CD       SVG_TRS_CD,'
      ' '#9#9'A.MGTITEM1         MGTITEM1  ,'
      ' '#9#9'B.FUNDS_KND_CD     ACC_FUNDS_KND_CD,'
      ' '#9#9'B.ACCT_CD          ACC_ACCT_CD,'
      ' '#9#9'B.SVG_CD           ACC_SVG_CD  ,'
      ' '#9#9'B.BNK_CD           ACC_BANK_CD ,'
      ' '#9#9'B.SEQNO            ACC_SEQNO   ,'
      ' '#9#9'A.HOSPI            HOSPI       ,'
      ' '#9#9'A.DEPT_CD          DEPT_CD'
      '   FROM GCSLIPFT A, GCMSVMBT B'
      '  WHERE B.FUNDS_KND_CD =* A.FUNDS_KND_CD'
      '    AND B.ACCNO        =* A.ACCNO'
      '    AND B.BNK_CD       =* A.BNK_CD'
      '    AND B.SEQNO        =* A.MGTNO'
      '    AND A.FIS_DTE      LIKE '#39'%'#39
      '    AND A.SLP_CD       LIKE '#39'%'#39
      '    AND A.BIL_NO    BETWEEN '#39'0'#39'  AND '#39'9'#39
      '  ORDER BY FIS_DTE, SLP_CD, SEQNO, ROWNO')
    Left = 26
    Top = 291
    object CDSet2FIS_DTE: TStringField
      FieldName = 'FIS_DTE'
      Size = 8
    end
    object CDSet2SLP_CD: TStringField
      FieldName = 'SLP_CD'
      Size = 2
    end
    object CDSet2SEQNO: TStringField
      FieldName = 'SEQNO'
    end
    object CDSet2ROWNO: TIntegerField
      FieldName = 'ROWNO'
    end
    object CDSet2ACCT_CD: TStringField
      DisplayWidth = 9
      FieldName = 'ACCT_CD'
      Size = 9
    end
    object CDSet2D_MONY: TBCDField
      FieldName = 'D_MONY'
      DisplayFormat = '\##,##0'
      EditFormat = '0'
      Precision = 16
      Size = 2
    end
    object CDSet2C_MONY: TBCDField
      FieldName = 'C_MONY'
      DisplayFormat = '\##,##0'
      EditFormat = '0'
      Precision = 16
      Size = 2
    end
    object CDSet2FUNDS_CD: TStringField
      DisplayWidth = 9
      FieldName = 'FUNDS_CD'
      Size = 9
    end
    object CDSet2ACCNO: TStringField
      FieldName = 'ACCNO'
      Size = 22
    end
    object CDSet2SLP_ACT_CD: TStringField
      DisplayWidth = 9
      FieldName = 'SLP_ACT_CD'
      Size = 9
    end
    object CDSet2SDTE: TStringField
      FieldName = 'SDTE'
      Size = 10
    end
    object CDSet2EDTE: TStringField
      FieldName = 'EDTE'
      Size = 10
    end
    object CDSet2COMMENTS: TStringField
      FieldName = 'COMMENTS'
      Size = 200
    end
    object CDSet2SVG_TRS_CD: TStringField
      FieldName = 'SVG_TRS_CD'
      Size = 2
    end
    object CDSet2MGTITEM1: TStringField
      FieldName = 'MGTITEM1'
      Size = 22
    end
    object CDSet2ACC_FUNDS_KND_CD: TStringField
      FieldName = 'ACC_FUNDS_KND_CD'
      Size = 2
    end
    object CDSet2ACC_ACCT_CD: TStringField
      DisplayWidth = 9
      FieldName = 'ACC_ACCT_CD'
      Size = 9
    end
    object CDSet2ACC_SVG_CD: TStringField
      FieldName = 'ACC_SVG_CD'
      Size = 2
    end
    object CDSet2ACC_BANK_CD: TStringField
      FieldName = 'ACC_BANK_CD'
      Size = 2
    end
    object CDSet2ACC_SEQNO: TStringField
      FieldName = 'ACC_SEQNO'
      Size = 5
    end
    object CDSet2HOSPI: TStringField
      FieldName = 'HOSPI'
      Size = 1
    end
    object CDSet2DEPT_CD: TStringField
      FieldName = 'DEPT_CD'
      Size = 5
    end
    object CDSet2acct_cdnm_lk: TStringField
      FieldKind = fkLookup
      FieldName = 'acct_cdnm_lk'
      LookupDataSet = GCCmnDMS.CDSetAC
      LookupKeyFields = 'ACCT_CD'
      LookupResultField = 'ACCT_NM'
      KeyFields = 'acct_cd'
      LookupCache = True
      Size = 30
      Lookup = True
    end
    object CDSet2svg_trs_cdnm_lk: TStringField
      FieldKind = fkLookup
      FieldName = 'svg_trs_cdnm_lk'
      LookupDataSet = GCCmnDMS.CDSet10
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'svg_trs_cd'
      LookupCache = True
      Size = 30
      Lookup = True
    end
    object CDSet2hospi_nm_lk: TStringField
      FieldKind = fkLookup
      FieldName = 'hospi_nm_lk'
      LookupDataSet = GCCmnDMS.CDSet18
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'hospi'
      LookupCache = True
      Size = 30
      Lookup = True
    end
    object CDSet2acc_funds_kndnm_lk: TStringField
      FieldKind = fkLookup
      FieldName = 'acc_funds_kndnm_lk'
      LookupDataSet = GCCmnDMS.CDSet01
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'acc_funds_knd_cd'
      LookupCache = True
      Size = 30
      Lookup = True
    end
    object CDSet2acc_svg_nm_lk: TStringField
      FieldKind = fkLookup
      FieldName = 'acc_svg_nm_lk'
      LookupDataSet = GCCmnDMS.CDSet09
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'acc_svg_cd'
      LookupCache = True
      Size = 30
      Lookup = True
    end
    object CDSet2acc_banknm_lk: TStringField
      FieldKind = fkLookup
      FieldName = 'acc_banknm_lk'
      LookupDataSet = GCCmnDMS.CDSet08
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'acc_bank_cd'
      LookupCache = True
      Size = 30
      Lookup = True
    end
  end
  object SaveDialog1: TSaveDialog
    Filter = 'Excel Files|*.xls'
    Left = 616
    Top = 8
  end
end
