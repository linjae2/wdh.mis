object GE8220S0: TGE8220S0
  Left = 268
  Top = 234
  BorderStyle = bsSingle
  Caption = 'GE8220S0- '#47932#54408#47112#53076#46300' '#48320#44221#51060#47141#51312#54924
  ClientHeight = 569
  ClientWidth = 892
  Color = clBtnFace
  Font.Charset = HANGEUL_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = #44404#47548#52404
  Font.Style = []
  FormStyle = fsMDIChild
  OldCreateOrder = False
  Position = poDefault
  Visible = True
  OnClose = FormClose
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 892
    Height = 37
    Align = alTop
    TabOrder = 0
    object Label28: TLabel
      Left = 10
      Top = 13
      Width = 63
      Height = 13
      Caption = #44288#47532' '#48512#49436
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label41: TLabel
      Left = 243
      Top = 13
      Width = 63
      Height = 13
      Caption = #44228#51221' '#44284#47785
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object ed_Dept: TEdit
      Left = 76
      Top = 8
      Width = 47
      Height = 21
      CharCase = ecUpperCase
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 5
      ParentFont = False
      TabOrder = 0
      OnExit = ed_DeptExit
      OnKeyDown = ed_DeptKeyDown
    end
    object stx_DeptNm: TStaticText
      Left = 124
      Top = 9
      Width = 110
      Height = 21
      AutoSize = False
      BorderStyle = sbsSingle
      Color = 15663103
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentColor = False
      ParentFont = False
      TabOrder = 1
    end
    object combx_AcctCd: TComboBox
      Left = 309
      Top = 8
      Width = 60
      Height = 21
      ImeName = #54620#44397#50612'('#54620#44544')'
      ItemHeight = 13
      MaxLength = 5
      TabOrder = 2
      OnChange = combx_AcctCdChange
    end
    object bbt_MtrQry: TBitBtn
      Left = 375
      Top = 5
      Width = 95
      Height = 27
      Caption = #51312#54924
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 3
      OnClick = bbt_MtrQryClick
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
    object BitBtn9: TBitBtn
      Left = 726
      Top = 4
      Width = 89
      Height = 30
      Hint = #51333#47308
      Caption = #51333#47308'(&X)'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 4
      OnClick = BitBtn9Click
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
  object DBGrid1: TDBGrid
    Left = 0
    Top = 37
    Width = 153
    Height = 511
    Align = alLeft
    DataSource = DS_MtrQry
    ImeName = #54620#44397#50612'('#54620#44544')'
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
    TabOrder = 1
    TitleFont.Charset = HANGEUL_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -13
    TitleFont.Name = #44404#47548#52404
    TitleFont.Style = []
    Columns = <
      item
        Color = 14286847
        Expanded = False
        FieldName = 'MTR_CD'
        Title.Alignment = taCenter
        Title.Caption = #47932#54408#53076#46300
        Width = 71
        Visible = True
      end
      item
        Color = 14286847
        Expanded = False
        FieldName = 'ACCT_CD'
        Title.Caption = #44228#51221#44284#47785
        Width = 58
        Visible = True
      end>
  end
  object DBGrid2: TDBGrid
    Left = 153
    Top = 37
    Width = 176
    Height = 511
    Align = alLeft
    DataSource = DS_MtrDetail
    ImeName = #54620#44397#50612'('#54620#44544')'
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
    TabOrder = 2
    TitleFont.Charset = HANGEUL_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -13
    TitleFont.Name = #44404#47548#52404
    TitleFont.Style = []
    Columns = <
      item
        Color = 16765650
        Expanded = False
        FieldName = 'CHA_DTETM'
        Title.Alignment = taCenter
        Title.Caption = #48320#44221#51068#51088
        Width = 159
        Visible = True
      end>
  end
  object Panel2: TPanel
    Left = 329
    Top = 37
    Width = 563
    Height = 511
    Align = alClient
    TabOrder = 3
    object Label2: TLabel
      Left = 41
      Top = 354
      Width = 84
      Height = 13
      Caption = #54872'   '#49328'   '#47049
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label3: TLabel
      Left = 41
      Top = 407
      Width = 84
      Height = 13
      Caption = #47932' '#54408'  '#48516' '#47448
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label23: TLabel
      Left = 41
      Top = 433
      Width = 84
      Height = 13
      Caption = #45800#44032#44228#50557#50668#48512
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label22: TLabel
      Left = 321
      Top = 274
      Width = 84
      Height = 13
      Caption = #48372' '#54744'  '#50668' '#48512
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object TLabel
      Left = 321
      Top = 301
      Width = 84
      Height = 13
      Caption = #49688' '#44032'  '#53076' '#46300
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label21: TLabel
      Left = 321
      Top = 327
      Width = 84
      Height = 13
      Caption = #49688'   '#51077'   '#54408
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label18: TLabel
      Left = 321
      Top = 485
      Width = 84
      Height = 13
      Caption = #49888'   '#52397'   '#51088
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label1: TLabel
      Left = 41
      Top = 36
      Width = 84
      Height = 13
      Caption = #47932' '#54408'  '#53076' '#46300
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label7: TLabel
      Left = 41
      Top = 89
      Width = 84
      Height = 13
      Caption = #47932#54408#47749'('#54620#44544')'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label8: TLabel
      Left = 41
      Top = 115
      Width = 84
      Height = 13
      Caption = #47932#54408#47749'('#50689#47928')'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label10: TLabel
      Left = 41
      Top = 168
      Width = 84
      Height = 13
      Caption = #44508'        '#44201
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label25: TLabel
      Left = 41
      Top = 142
      Width = 84
      Height = 13
      Caption = #47932#54408#47749'('#49345#54408')'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label31: TLabel
      Left = 321
      Top = 380
      Width = 84
      Height = 13
      Caption = #50557' '#54408'  '#44396' '#48516
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label37: TLabel
      Left = 321
      Top = 406
      Width = 84
      Height = 13
      Caption = #51228' '#54805'  '#53076' '#46300
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label38: TLabel
      Left = 321
      Top = 432
      Width = 84
      Height = 13
      Caption = #48372#49324#48512'  '#54952#45733
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label39: TLabel
      Left = 321
      Top = 459
      Width = 84
      Height = 13
      Caption = 'S N U H '#54952#45733
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label9: TLabel
      Left = 321
      Top = 353
      Width = 84
      Height = 13
      Caption = #50557#54408#44288#47532#44396#48516
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object sbt_Go: TSpeedButton
      Left = 14
      Top = 32
      Width = 23
      Height = 22
      Hint = 'Go'
      Flat = True
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000120B0000120B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
        33333333333333333333333333333333333333333333333333FF333333333333
        3000333333FFFFF3F77733333000003000B033333777773777F733330BFBFB00
        E00033337FFF3377F7773333000FBFB0E000333377733337F7773330FBFBFBF0
        E00033F7FFFF3337F7773000000FBFB0E000377777733337F7770BFBFBFBFBF0
        E00073FFFFFFFF37F777300000000FB0E000377777777337F7773333330BFB00
        000033333373FF77777733333330003333333333333777333333333333333333
        3333333333333333333333333333333333333333333333333333333333333333
        3333333333333333333333333333333333333333333333333333}
      NumGlyphs = 2
      ParentShowHint = False
      ShowHint = True
      OnClick = sbt_GoClick
    end
    object Label11: TLabel
      Left = 41
      Top = 9
      Width = 84
      Height = 13
      Caption = #51088' '#49328'  '#44396' '#48516
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label40: TLabel
      Left = 232
      Top = 39
      Width = 21
      Height = 13
      Caption = 'SUB'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label14: TLabel
      Left = 41
      Top = 62
      Width = 84
      Height = 13
      Caption = #44228' '#51221'  '#44284' '#47785
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label12: TLabel
      Left = 41
      Top = 274
      Width = 84
      Height = 13
      Caption = #44277#44553#52376'  '#53076#46300
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label13: TLabel
      Left = 41
      Top = 195
      Width = 84
      Height = 13
      Caption = #52572#51333#44396#51077#45800#44032
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label15: TLabel
      Left = 41
      Top = 221
      Width = 84
      Height = 13
      Caption = #52572#51333#44228#50557#51068#51088
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label16: TLabel
      Left = 41
      Top = 327
      Width = 84
      Height = 13
      Caption = #45800'        '#50948
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label17: TLabel
      Left = 41
      Top = 301
      Width = 84
      Height = 13
      Caption = #44228#50557#51228#51312#54924#49324
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label24: TLabel
      Left = 41
      Top = 248
      Width = 112
      Height = 13
      Caption = #52572#51333#44228#50557#47564#47308#51068#51088
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label26: TLabel
      Left = 41
      Top = 380
      Width = 84
      Height = 13
      Caption = #54252' '#51109'  '#45800' '#50948
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object label_BuyReqYN: TLabel
      Left = 41
      Top = 460
      Width = 84
      Height = 13
      Caption = #44396#47588#50836#44396#50668#48512
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object TLabel
      Left = 320
      Top = 39
      Width = 84
      Height = 13
      Caption = 'E D I  '#53076' '#46300
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label5: TLabel
      Left = 320
      Top = 64
      Width = 84
      Height = 13
      Caption = #49688#44032#51201#50857#51068#51088
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label19: TLabel
      Left = 321
      Top = 222
      Width = 84
      Height = 13
      Caption = #51201' '#51116'  '#50948' '#52824
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label20: TLabel
      Left = 321
      Top = 248
      Width = 84
      Height = 13
      Caption = #49324#50857#48512#49436#51116#44256
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label27: TLabel
      Left = 321
      Top = 116
      Width = 84
      Height = 13
      Caption = #54224'   '#44592'   '#50984
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label30: TLabel
      Left = 321
      Top = 90
      Width = 84
      Height = 13
      Caption = #44288'   '#47532'   '#44400
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label33: TLabel
      Left = 321
      Top = 143
      Width = 84
      Height = 13
      Caption = #54408' '#47448'  '#44396' '#48516
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label29: TLabel
      Left = 321
      Top = 169
      Width = 84
      Height = 13
      Caption = #51200' '#51109'  '#44396' '#48516
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label32: TLabel
      Left = 321
      Top = 195
      Width = 84
      Height = 13
      Caption = #49548#49688#51216'  '#52376#47532
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label34: TLabel
      Left = 41
      Top = 486
      Width = 84
      Height = 13
      Caption = #50896#45236#51228#51228#50668#48512
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object DBEdit1: TDBEdit
      Left = 162
      Top = 7
      Width = 121
      Height = 21
      DataField = 'ASSET_CLS'
      DataSource = DS_MtrDetail
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 0
    end
    object DBEdit2: TDBEdit
      Left = 162
      Top = 33
      Width = 65
      Height = 21
      DataField = 'MTR_CD'
      DataSource = DS_MtrDetail
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 1
    end
    object DBEdit3: TDBEdit
      Left = 162
      Top = 59
      Width = 121
      Height = 21
      DataField = 'ACCT_CD'
      DataSource = DS_MtrDetail
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 2
    end
    object DBEdit4: TDBEdit
      Left = 162
      Top = 86
      Width = 121
      Height = 21
      DataField = 'MTR_NM_KOR'
      DataSource = DS_MtrDetail
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 3
    end
    object DBEdit5: TDBEdit
      Left = 162
      Top = 112
      Width = 121
      Height = 21
      DataField = 'MTR_NM_ENG2'
      DataSource = DS_MtrDetail
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 4
    end
    object DBEdit6: TDBEdit
      Left = 162
      Top = 138
      Width = 121
      Height = 21
      DataField = 'MTR_NM_ENG1'
      DataSource = DS_MtrDetail
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 5
    end
    object DBEdit7: TDBEdit
      Left = 162
      Top = 164
      Width = 121
      Height = 21
      DataField = 'SZ'
      DataSource = DS_MtrDetail
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 6
    end
    object DBEdit8: TDBEdit
      Left = 162
      Top = 190
      Width = 121
      Height = 21
      DataField = 'LST_PRC'
      DataSource = DS_MtrDetail
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 7
    end
    object DBEdit9: TDBEdit
      Left = 162
      Top = 216
      Width = 121
      Height = 21
      DataField = 'LST_CONT_DTE'
      DataSource = DS_MtrDetail
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 8
    end
    object DBEdit10: TDBEdit
      Left = 162
      Top = 243
      Width = 121
      Height = 21
      DataField = 'LAST_CONT_EDTE'
      DataSource = DS_MtrDetail
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 9
    end
    object DBEdit11: TDBEdit
      Left = 162
      Top = 269
      Width = 121
      Height = 21
      DataField = 'VENDOR_CD'
      DataSource = DS_MtrDetail
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 10
    end
    object DBEdit12: TDBEdit
      Left = 162
      Top = 295
      Width = 121
      Height = 21
      DataField = 'MAKER_CD'
      DataSource = DS_MtrDetail
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 11
    end
    object DBEdit13: TDBEdit
      Left = 162
      Top = 321
      Width = 121
      Height = 21
      DataField = 'UNT'
      DataSource = DS_MtrDetail
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 12
    end
    object DBEdit14: TDBEdit
      Left = 162
      Top = 347
      Width = 121
      Height = 21
      DataField = 'CONV_QTY'
      DataSource = DS_MtrDetail
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 13
    end
    object DBEdit15: TDBEdit
      Left = 162
      Top = 373
      Width = 121
      Height = 21
      DataField = 'CASE_UNT'
      DataSource = DS_MtrDetail
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 14
    end
    object DBEdit16: TDBEdit
      Left = 162
      Top = 400
      Width = 121
      Height = 21
      DataField = 'MTR_FRCT_CLS'
      DataSource = DS_MtrDetail
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 15
    end
    object DBEdit19: TDBEdit
      Left = 415
      Top = 33
      Width = 121
      Height = 21
      DataField = 'EDI_NO'
      DataSource = DS_MtrDetail
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 16
    end
    object DBEdit20: TDBEdit
      Left = 415
      Top = 59
      Width = 121
      Height = 21
      DataField = 'SUGA_DTE'
      DataSource = DS_MtrDetail
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 17
    end
    object DBEdit21: TDBEdit
      Left = 415
      Top = 86
      Width = 121
      Height = 21
      DataField = 'MGT_CLS'
      DataSource = DS_MtrDetail
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 18
    end
    object DBEdit22: TDBEdit
      Left = 415
      Top = 112
      Width = 121
      Height = 21
      DataField = 'GAR_RAT'
      DataSource = DS_MtrDetail
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 19
    end
    object DBEdit23: TDBEdit
      Left = 415
      Top = 139
      Width = 121
      Height = 21
      DataField = 'KIND'
      DataSource = DS_MtrDetail
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 20
    end
    object DBEdit24: TDBEdit
      Left = 415
      Top = 165
      Width = 121
      Height = 21
      DataField = 'SAVE_CLS'
      DataSource = DS_MtrDetail
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 21
    end
    object DBEdit25: TDBEdit
      Left = 415
      Top = 218
      Width = 121
      Height = 21
      DataField = 'POSI_CD'
      DataSource = DS_MtrDetail
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 22
    end
    object DBEdit26: TDBEdit
      Left = 415
      Top = 245
      Width = 121
      Height = 21
      DataField = 'USE_DEPT_STCK_FLG'
      DataSource = DS_MtrDetail
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 23
    end
    object DBEdit27: TDBEdit
      Left = 415
      Top = 298
      Width = 121
      Height = 21
      DataField = 'FEECD'
      DataSource = DS_MtrDetail
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 24
    end
    object DBEdit28: TDBEdit
      Left = 415
      Top = 351
      Width = 121
      Height = 21
      DataField = 'DRUG_MGT_CLS'
      DataSource = DS_MtrDetail
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 25
    end
    object DBEdit29: TDBEdit
      Left = 415
      Top = 377
      Width = 121
      Height = 21
      DataField = 'DRUG_CLS'
      DataSource = DS_MtrDetail
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 26
    end
    object DBEdit30: TDBEdit
      Left = 415
      Top = 404
      Width = 121
      Height = 21
      DataField = 'FRM_CLS'
      DataSource = DS_MtrDetail
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 27
    end
    object DBEdit31: TDBEdit
      Left = 415
      Top = 430
      Width = 121
      Height = 21
      DataField = 'PUBL_EFT'
      DataSource = DS_MtrDetail
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 28
    end
    object DBEdit32: TDBEdit
      Left = 415
      Top = 457
      Width = 121
      Height = 21
      DataField = 'SNUH_EFT'
      DataSource = DS_MtrDetail
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 29
    end
    object DBEdit33: TDBEdit
      Left = 415
      Top = 483
      Width = 121
      Height = 21
      DataField = 'REQ_PERS_NO'
      DataSource = DS_MtrDetail
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 30
    end
    object DBEdit34: TDBEdit
      Left = 257
      Top = 34
      Width = 25
      Height = 21
      DataField = 'MTR_SUBCD'
      DataSource = DS_MtrDetail
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 31
    end
    object DBEdit17: TDBEdit
      Left = 162
      Top = 426
      Width = 121
      Height = 21
      DataField = 'PRC_CONT_YN'
      DataSource = DS_MtrDetail
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 32
    end
    object DBEdit18: TDBEdit
      Left = 162
      Top = 452
      Width = 121
      Height = 21
      DataField = 'BUY_REQ_YN'
      DataSource = DS_MtrDetail
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 33
    end
    object DBEdit35: TDBEdit
      Left = 162
      Top = 477
      Width = 121
      Height = 21
      DataField = 'SELF_PROD_CD'
      DataSource = DS_MtrDetail
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 34
    end
    object DBEdit36: TDBEdit
      Left = 415
      Top = 192
      Width = 121
      Height = 21
      DataField = 'DCMAL_YN'
      DataSource = DS_MtrDetail
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 35
    end
    object DBEdit37: TDBEdit
      Left = 415
      Top = 271
      Width = 121
      Height = 21
      DataField = 'INS_CLS'
      DataSource = DS_MtrDetail
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 36
    end
    object DBEdit38: TDBEdit
      Left = 415
      Top = 324
      Width = 121
      Height = 21
      DataField = 'INP_LIST_CD'
      DataSource = DS_MtrDetail
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 37
    end
  end
  object Panel3: TPanel
    Left = 0
    Top = 548
    Width = 892
    Height = 21
    Align = alBottom
    TabOrder = 4
  end
  object DS_MtrQry: TDataSource
    DataSet = CDSet_MtrQry
    OnDataChange = DS_MtrQryDataChange
    Left = 168
    Top = 112
  end
  object DS_MtrDetail: TDataSource
    DataSet = CDSet_MtrDetail
    Left = 176
    Top = 184
  end
  object CDSet_MtrQry: TADOQuery
    Connection = DM0.ADOConnection1
    Parameters = <
      item
        Name = 'I_MGT_DEPT'
        Size = -1
        Value = Null
      end>
    SQL.Strings = (
      'select distinct '#9'ASSET_CLS,     '#9'/* Y */'
      #9#9'MTR_CD,         /* Y */'
      #9#9'MTR_SUBCD,      /* Y */'
      #9#9'ACCT_CD'
      '   from'
      '  '#9'GEMTRCLT'
      '  Where MGT_DEPT = :I_MGT_DEPT')
    Left = 272
    Top = 112
  end
  object CDSet_MtrDetail: TADOQuery
    Connection = DM0.ADOConnection1
    Parameters = <
      item
        Name = 'I_ASSET_CLS'
        Size = -1
        Value = Null
      end
      item
        Name = 'I_MTR_CD'
        Size = -1
        Value = Null
      end
      item
        Name = 'I_MTR_SUBCD'
        Size = -1
        Value = Null
      end>
    SQL.Strings = (
      ' select '#9'ASSET_CLS, '#9'/* Y */'
      #9#9'MTR_CD,         /* Y */'
      #9#9'MTR_SUBCD,      /* Y */'
      
        'convert(char(10), CHA_DTETM, 102) || '#39' ('#39' || convert(char(8), CH' +
        'A_DTETM, 108) || '#39')'#39' CHA_DTETM,      /* Y */'
      #9#9'ACCT_CD,'
      #9#9'MTR_FRCT_CLS,'
      #9#9'DRUG_MGT_CLS,'
      #9#9'EDI_NO,'
      #9#9'INS_CLS,'
      #9#9'FEECD,'
      #9#9'SUGA_DTE,'
      #9#9'FRM_CLS,'
      #9#9'DRUG_CLS,'
      #9#9'VENDOR_CD,'
      #9#9'MAKER_CD,'
      #9#9'MTR_NM_KOR,'
      #9#9'MTR_NM_ENG2,'
      #9#9'MTR_NM_ENG1,'
      #9#9'SZ,'
      #9#9'UNT,'
      #9#9'CASE_UNT,'
      #9#9'CONV_QTY,'
      #9#9'DCMAL_YN,'
      #9#9'LST_PRC,'
      #9#9'LST_CONT_DTE,'
      #9#9'LAST_CONT_EDTE,'
      #9#9'PRC_CONT_YN,'
      #9#9'BUY_REQ_YN,'
      #9#9'INP_LIST_CD,'
      #9#9'SELF_PROD_CD,'
      #9#9'PUBL_EFT,'
      #9#9'SNUH_EFT,'
      #9#9'USE_DEPT_STCK_FLG,'
      #9#9'EQUIP_MGTNO,'
      #9#9'POSI_CD,'
      #9#9'CHK_YN,'
      #9#9'SUGA_CONF_FLAG,'
      #9#9'MGT_CLS,'
      #9#9'KIND,'
      #9#9'SAVE_CLS,'
      #9'  isnull(GAR_RAT,0) GAR_RAT,'
      #9#9'REQ_PERS_NO'
      '   from'
      #9'GEMTRCLT'
      '  where    ASSET_CLS = :I_ASSET_CLS'
      '    and MTR_CD       = :I_MTR_CD'
      '    and MTR_SUBCD    = :I_MTR_SUBCD')
    Left = 280
    Top = 184
  end
end
