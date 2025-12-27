object GC9010S: TGC9010S
  Left = 251
  Top = 130
  Width = 899
  Height = 557
  BorderIcons = [biSystemMenu, biMinimize]
  Caption = 'GC9010S  '#44144#47000#52376#44288#47532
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
  PrintScale = poPrintToFit
  Visible = True
  OnActivate = FormActivate
  OnClose = FormClose
  OnCloseQuery = FormCloseQuery
  OnCreate = FormCreate
  OnKeyDown = FormKeyDown
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Label5: TLabel
    Left = 258
    Top = 130
    Width = 77
    Height = 13
    Caption = #50976' '#54952' '#50668' '#48512
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clNavy
    Font.Height = -13
    Font.Name = #44404#47548#52404
    Font.Style = []
    ParentFont = False
  end
  object Panel1: TPanel
    Left = 0
    Top = 489
    Width = 891
    Height = 41
    Align = alBottom
    Caption = ' '
    TabOrder = 2
    object BitBtnSav: TBitBtn
      Left = 711
      Top = 5
      Width = 85
      Height = 30
      Hint = #49688#51221#54620' '#45236#50857#51012' '#51200#51109#54633#45768#45796'.'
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
    object Bbt_Close: TBitBtn
      Left = 797
      Top = 5
      Width = 85
      Height = 30
      Hint = #51089#50629#51012' '#51333#47308#54633#45768#45796'.'
      Caption = #51333#47308'(&X)'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 1
      OnClick = Bbt_CloseClick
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
    object Bbt_Print: TBitBtn
      Left = 8
      Top = 5
      Width = 85
      Height = 30
      Hint = #44144#47000#52376#51221#48372#47484' '#52636#47141#54633#45768#45796'.'
      Caption = #52636#47141'(&P)'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 2
      OnClick = Bbt_PrintClick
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
  end
  object Panel2: TPanel
    Left = 0
    Top = 41
    Width = 891
    Height = 448
    Align = alClient
    ParentShowHint = False
    ShowHint = False
    TabOrder = 1
    object Label14: TLabel
      Left = 399
      Top = 16
      Width = 98
      Height = 13
      Caption = #44144'    '#47000'    '#52376
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label15: TLabel
      Left = 399
      Top = 42
      Width = 98
      Height = 13
      Caption = #49324#50629#51088#46321#47197#48264#54840
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label17: TLabel
      Left = 399
      Top = 68
      Width = 98
      Height = 13
      Caption = #45824'    '#54364'    '#51088
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label18: TLabel
      Left = 399
      Top = 173
      Width = 98
      Height = 13
      Caption = #51452'          '#49548
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label19: TLabel
      Left = 399
      Top = 95
      Width = 98
      Height = 13
      Caption = #50629'          '#51333
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label20: TLabel
      Left = 399
      Top = 121
      Width = 98
      Height = 13
      Caption = #50629'          '#53468
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label22: TLabel
      Left = 399
      Top = 201
      Width = 98
      Height = 13
      Caption = 'F  A  X  '#48264' '#54840
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label1: TLabel
      Left = 399
      Top = 226
      Width = 98
      Height = 13
      Caption = 'E-Mail   '#51452' '#49548
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label3: TLabel
      Left = 399
      Top = 148
      Width = 98
      Height = 13
      Caption = #50864'  '#54200'  '#48264'  '#54840
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label4: TLabel
      Left = 399
      Top = 253
      Width = 98
      Height = 13
      Caption = #50976'  '#54952'  '#50668'  '#48512
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label6: TLabel
      Left = 655
      Top = 253
      Width = 98
      Height = 13
      Caption = #51025'  '#52272'  '#50668'  '#48512
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Bevel1: TBevel
      Left = 381
      Top = 289
      Width = 499
      Height = 152
    end
    object Label10: TLabel
      Left = 399
      Top = 403
      Width = 98
      Height = 13
      Caption = #44228'  '#51340'  '#48264'  '#54840
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label11: TLabel
      Left = 399
      Top = 341
      Width = 98
      Height = 13
      Caption = #44552'  '#50997'  '#44592'  '#44288
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label12: TLabel
      Left = 399
      Top = 372
      Width = 98
      Height = 13
      Caption = #50696'    '#44552'    '#51452
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label21: TLabel
      Left = 399
      Top = 312
      Width = 98
      Height = 13
      Caption = #51204'  '#54868'  '#48264'  '#54840
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object dbed_Vendor: TDBEdit
      Left = 499
      Top = 13
      Width = 43
      Height = 21
      TabStop = False
      DataField = 'VENDOR_CD'
      DataSource = DS_Vendor
      ImeName = #54620#44397#50612'('#54620#44544')'
      ReadOnly = True
      TabOrder = 6
    end
    object dbed_VendorNm: TDBEdit
      Left = 542
      Top = 13
      Width = 280
      Height = 21
      TabStop = False
      DataField = 'VENDOR_NM'
      DataSource = DS_Vendor
      ImeName = #54620#44397#50612'('#54620#44544')'
      ReadOnly = True
      TabOrder = 7
    end
    object dbed_Presi: TDBEdit
      Left = 499
      Top = 65
      Width = 181
      Height = 21
      TabStop = False
      DataField = 'PRESI'
      DataSource = DS_Vendor
      ImeName = #54620#44397#50612'('#54620#44544')'
      ReadOnly = True
      TabOrder = 8
    end
    object dbed_BizNo: TDBEdit
      Left = 499
      Top = 39
      Width = 181
      Height = 21
      TabStop = False
      DataField = 'BIZSNO'
      DataSource = DS_Vendor
      ImeName = #54620#44397#50612'('#54620#44544')'
      ReadOnly = True
      TabOrder = 10
    end
    object dbed_Addr: TDBEdit
      Left = 499
      Top = 170
      Width = 361
      Height = 21
      TabStop = False
      DataField = 'ADDR'
      DataSource = DS_Vendor
      ImeName = #54620#44397#50612'('#54620#44544')'
      ReadOnly = True
      TabOrder = 12
    end
    object dbed_BizCls: TDBEdit
      Left = 499
      Top = 92
      Width = 260
      Height = 21
      TabStop = False
      DataField = 'BIZ_CLS'
      DataSource = DS_Vendor
      ImeName = #54620#44397#50612'('#54620#44544')'
      ReadOnly = True
      TabOrder = 13
    end
    object dbed_BizType: TDBEdit
      Left = 499
      Top = 118
      Width = 260
      Height = 21
      TabStop = False
      DataField = 'BIZ_TYPE'
      DataSource = DS_Vendor
      ImeName = #54620#44397#50612'('#54620#44544')'
      ReadOnly = True
      TabOrder = 14
    end
    object dbed_Email: TDBEdit
      Left = 499
      Top = 223
      Width = 309
      Height = 21
      TabStop = False
      DataField = 'EMAIL'
      DataSource = DS_Vendor
      ImeName = #54620#44397#50612'('#54620#44544')'
      ReadOnly = True
      TabOrder = 15
    end
    object dbed_Fax1: TDBEdit
      Left = 499
      Top = 197
      Width = 181
      Height = 21
      TabStop = False
      DataField = 'FAX1'
      DataSource = DS_Vendor
      ImeName = #54620#44397#50612'('#54620#44544')'
      ReadOnly = True
      TabOrder = 16
    end
    object dbed_Fax2: TDBEdit
      Left = 680
      Top = 197
      Width = 181
      Height = 21
      TabStop = False
      DataField = 'FAX2'
      DataSource = DS_Vendor
      ImeName = #54620#44397#50612'('#54620#44544')'
      ReadOnly = True
      TabOrder = 17
    end
    object dbed_ZipCode: TDBEdit
      Left = 499
      Top = 144
      Width = 69
      Height = 21
      TabStop = False
      DataField = 'ZIPCODE'
      DataSource = DS_Vendor
      ImeName = #54620#44397#50612'('#54620#44544')'
      ReadOnly = True
      TabOrder = 11
    end
    object dbgd_Vendor: TDBGrid
      Left = 8
      Top = 8
      Width = 371
      Height = 433
      Hint = #53076#46300' '#46608#45716' '#51228#51312#54924#49324#47484' '#49440#53469#54980' '#51089#50629' '#54616#49464#50836'!'
      TabStop = False
      DataSource = DS_Vendor
      ImeName = #54620#44397#50612'('#54620#44544')'
      Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit]
      ReadOnly = True
      TabOrder = 18
      TitleFont.Charset = HANGEUL_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -13
      TitleFont.Name = #44404#47548#52404
      TitleFont.Style = []
      OnTitleClick = dbgd_VendorTitleClick
      Columns = <
        item
          Alignment = taCenter
          Expanded = False
          FieldName = 'BIZSNO'
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clNavy
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          Title.Alignment = taCenter
          Title.Caption = #49324#50629#51088#46321#47197#48264#54840
          Width = 113
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'VENDOR_NM'
          Title.Alignment = taCenter
          Title.Caption = #44144' '#47000' '#52376' '#47749
          Width = 225
          Visible = True
        end>
    end
    object dbchbx_Valid: TDBCheckBox
      Left = 500
      Top = 251
      Width = 65
      Height = 17
      TabStop = False
      Caption = 'Yes'
      Color = clInfoBk
      DataField = 'VALID'
      DataSource = DS_Vendor
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentColor = False
      ParentFont = False
      ReadOnly = True
      TabOrder = 9
      ValueChecked = 'Y'
      ValueUnchecked = 'N'
    end
    object DBEdit3: TDBEdit
      Left = 499
      Top = 400
      Width = 181
      Height = 21
      Color = clInfoBk
      DataField = 'ACCNO'
      DataSource = DS_Vendor
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlue
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 17
      ParentFont = False
      TabOrder = 5
    end
    object DBEdit4: TDBEdit
      Left = 499
      Top = 338
      Width = 35
      Height = 21
      CharCase = ecUpperCase
      Color = clInfoBk
      DataField = 'BNK_CD'
      DataSource = DS_Vendor
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlue
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 4
      ParentFont = False
      TabOrder = 2
    end
    object DBLookupComboBox1: TDBLookupComboBox
      Left = 534
      Top = 338
      Width = 147
      Height = 21
      Color = clInfoBk
      DataField = 'BNK_NAME'
      DataSource = DS_Vendor
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlue
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      TabOrder = 3
    end
    object dbed_Phone1: TDBEdit
      Left = 499
      Top = 308
      Width = 181
      Height = 21
      TabStop = False
      Color = clInfoBk
      DataField = 'PHONE1'
      DataSource = DS_Vendor
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlue
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      TabOrder = 0
    end
    object dbed_Phone2: TDBEdit
      Left = 680
      Top = 308
      Width = 181
      Height = 21
      TabStop = False
      Color = clInfoBk
      DataField = 'PHONE2'
      DataSource = DS_Vendor
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlue
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      TabOrder = 1
    end
    object DBC_Ownr: TDBComboBox
      Left = 499
      Top = 368
      Width = 181
      Height = 21
      Color = clInfoBk
      DataField = 'SVG_OWNR'
      DataSource = DS_Vendor
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlue
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ItemHeight = 13
      ParentFont = False
      Sorted = True
      TabOrder = 4
    end
  end
  object dbcbx_VendorClsCd: TDBCheckBox
    Left = 763
    Top = 291
    Width = 43
    Height = 17
    TabStop = False
    Caption = 'Yes'
    Color = clInfoBk
    DataField = 'VENDOR_CLS_CD'
    DataSource = DS_Vendor
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clBlack
    Font.Height = -13
    Font.Name = #44404#47548#52404
    Font.Style = []
    ParentColor = False
    ParentFont = False
    ReadOnly = True
    TabOrder = 3
    ValueChecked = 'Y'
    ValueUnchecked = ' '
  end
  object Panel3: TPanel
    Left = 0
    Top = 0
    Width = 891
    Height = 41
    Align = alTop
    TabOrder = 0
    object Label2: TLabel
      Left = 29
      Top = 13
      Width = 98
      Height = 13
      Caption = #49324#50629#51088#46321#47197#48264#54840
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object bbt_Sel: TBitBtn
      Left = 797
      Top = 6
      Width = 85
      Height = 30
      Hint = #51312#44148#50640' '#47582#45716' '#51088#47308#47484' '#51312#54924#54616#44256' '#50630#51004#47732' '#49888#44508#46321#47197#54624#49688' '#51080#49845#45768#45796'.'
      Caption = #51312#54924'(&F)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlue
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      OnClick = bbt_SelClick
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
    object EDKey: TEdit
      Left = 135
      Top = 11
      Width = 227
      Height = 21
      ImeMode = imSHanguel
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 1
      OnKeyPress = EDkeyKeyPress
    end
  end
  object DS_Vendor: TDataSource
    DataSet = CDSet_Vendor
    Left = 240
    Top = 136
  end
  object CDSet_Vendor: TADOQuery
    Connection = GC7DMS.ADOConnection1
    LockType = ltBatchOptimistic
    Parameters = <>
    SQL.Strings = (
      ' SELECT VENDOR_CD,    '#9'VENDOR_NM,  '#9'REG_DEPT_CD,   '#9'REG_USR,'
      #9'REGDTE REGDTE,'#9'VALID,     '#9'BIZSNO,  '#9'PRESI,'
      #9'ADDR,   '#9'ZIPCODE,'#9'PHONE1,   '#9'PHONE2,'
      #9'FAX1,  '#9'        FAX2,   '#9'BIZ_CLS,'#9'BIZ_TYPE,'
      #9'EMAIL,  '#9'VENDOR_CLS_CD,'#9'ACCNO,  '#9'BNK_CD,  '#9
      #9'CHK2_YN,'#9'SVG_OWNR'#9
      '   FROM'#9'GEVNDIFT'
      '  WHERE ( VALID = '#39'Y'#39' OR VALID IS NULL )')
    Left = 200
    Top = 137
    object CDSet_VendorVENDOR_CD: TStringField
      FieldName = 'VENDOR_CD'
    end
    object CDSet_VendorVENDOR_NM: TStringField
      FieldName = 'VENDOR_NM'
      Size = 60
    end
    object CDSet_VendorREG_DEPT_CD: TStringField
      FieldName = 'REG_DEPT_CD'
    end
    object CDSet_VendorREG_USR: TStringField
      FieldName = 'REG_USR'
    end
    object CDSet_VendorREGDTE: TStringField
      FieldName = 'REGDTE'
    end
    object CDSet_VendorVALID: TStringField
      FieldName = 'VALID'
    end
    object CDSet_VendorBIZSNO: TStringField
      FieldName = 'BIZSNO'
      EditMask = '999-99-99999;0;_'
    end
    object CDSet_VendorPRESI: TStringField
      FieldName = 'PRESI'
    end
    object CDSet_VendorADDR: TStringField
      FieldName = 'ADDR'
    end
    object CDSet_VendorZIPCODE: TStringField
      FieldName = 'ZIPCODE'
    end
    object CDSet_VendorPHONE1: TStringField
      FieldName = 'PHONE1'
    end
    object CDSet_VendorPHONE2: TStringField
      FieldName = 'PHONE2'
    end
    object CDSet_VendorFAX1: TStringField
      FieldName = 'FAX1'
    end
    object CDSet_VendorFAX2: TStringField
      FieldName = 'FAX2'
    end
    object CDSet_VendorBIZ_CLS: TStringField
      FieldName = 'BIZ_CLS'
    end
    object CDSet_VendorBIZ_TYPE: TStringField
      FieldName = 'BIZ_TYPE'
    end
    object CDSet_VendorEMAIL: TStringField
      FieldName = 'EMAIL'
    end
    object CDSet_VendorVENDOR_CLS_CD: TStringField
      FieldName = 'VENDOR_CLS_CD'
    end
    object CDSet_VendorACCNO: TStringField
      FieldName = 'ACCNO'
    end
    object CDSet_VendorBNK_CD: TStringField
      FieldName = 'BNK_CD'
    end
    object CDSet_VendorCHK2_YN: TStringField
      FieldName = 'CHK2_YN'
    end
    object CDSet_VendorSVG_OWNR: TStringField
      FieldName = 'SVG_OWNR'
    end
    object CDSet_VendorBNK_NAME: TStringField
      FieldKind = fkLookup
      FieldName = 'BNK_NAME'
      LookupDataSet = GC7DMS.CDSet08
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'BNK_CD'
      Size = 30
      Lookup = True
    end
  end
end
