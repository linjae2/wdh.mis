object GE5205S0: TGE5205S0
  Left = 178
  Top = 170
  BorderStyle = bsSingle
  Caption = 'GE5205S0  '#44592#53440#48520#52636' '#44288#47532
  ClientHeight = 585
  ClientWidth = 924
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = #44404#47548#52404
  Font.Style = []
  FormStyle = fsMDIChild
  KeyPreview = True
  OldCreateOrder = True
  Position = poScreenCenter
  Visible = True
  OnActivate = FormActivate
  OnClose = FormClose
  OnCreate = FormCreate
  OnKeyDown = FormKeyDown
  PixelsPerInch = 96
  TextHeight = 13
  object dbgd_EtcOut: TDBGrid
    Left = 0
    Top = 121
    Width = 924
    Height = 404
    Align = alClient
    DataSource = DS_Out
    ImeName = #54620#44397#50612'('#54620#44544')'
    Options = [dgEditing, dgAlwaysShowEditor, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
    TabOrder = 1
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -13
    TitleFont.Name = #44404#47548#52404
    TitleFont.Style = []
    OnColExit = dbgd_EtcOutColExit
    OnEnter = dbgd_EtcOutEnter
    OnKeyDown = dbgd_EtcOutKeyDown
    Columns = <
      item
        Expanded = False
        FieldName = 'A_MTR_CD'
        Title.Alignment = taCenter
        Title.Caption = #47932#54408#53076#46300
        Title.Font.Charset = DEFAULT_CHARSET
        Title.Font.Color = clBlue
        Title.Font.Height = -13
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = []
        Width = 62
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'A_MTR_SUBCD'
        Title.Caption = 'SUB'
        Title.Font.Charset = DEFAULT_CHARSET
        Title.Font.Color = clBlue
        Title.Font.Height = -13
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = []
        Width = 17
        Visible = True
      end
      item
        Color = clInfoBk
        Expanded = False
        FieldName = 'D_MTR_NM_KOR'
        ReadOnly = True
        Title.Alignment = taCenter
        Title.Caption = #47932#54408#47749
        Width = 384
        Visible = True
      end
      item
        Color = clInfoBk
        Expanded = False
        FieldName = 'D_SZ'
        ReadOnly = True
        Title.Alignment = taCenter
        Title.Caption = #44508' '#44201
        Width = 155
        Visible = True
      end
      item
        Color = clInfoBk
        Expanded = False
        FieldName = 'F_UNT'
        ReadOnly = True
        Title.Alignment = taCenter
        Title.Caption = #45800#50948
        Width = 36
        Visible = True
      end
      item
        Color = clInfoBk
        Expanded = False
        FieldName = 'C_B_M_STCK_QTY'
        ReadOnly = True
        Title.Alignment = taCenter
        Title.Caption = #54788' '#51116#44256#47049
        Width = 106
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'A_QTY'
        Title.Alignment = taCenter
        Title.Caption = #48520#52636#49688#47049
        Title.Font.Charset = DEFAULT_CHARSET
        Title.Font.Color = clBlue
        Title.Font.Height = -13
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = []
        Visible = True
      end
      item
        Color = clInfoBk
        Expanded = False
        FieldName = 'StateFlg'
        ReadOnly = True
        Title.Alignment = taCenter
        Title.Caption = #49345#53468
        Width = 34
        Visible = True
      end>
  end
  object Panel1: TPanel
    Left = 0
    Top = 525
    Width = 924
    Height = 60
    Align = alBottom
    TabOrder = 4
    object btnPreview: TBitBtn
      Left = 163
      Top = 10
      Width = 90
      Height = 41
      Caption = #48520#52636#51613
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clPurple
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 5
      Visible = False
      OnClick = btnPreviewClick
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
    object btnPreview1: TBitBtn
      Left = 161
      Top = 10
      Width = 114
      Height = 41
      Caption = #48520#52636#51613'('#44592#53440')'
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clPurple
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 6
      OnClick = btnPreview1Click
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
    object btnClose: TBitBtn
      Left = 801
      Top = 10
      Width = 96
      Height = 41
      Hint = #51333#47308
      Caption = #51333#47308'(&X)'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 3
      OnClick = btnCloseClick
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
    object bbt_Save: TBitBtn
      Left = 608
      Top = 10
      Width = 96
      Height = 41
      Caption = #51200#51109'(&S)'
      Enabled = False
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
    object bbt_Delete: TBitBtn
      Left = 511
      Top = 10
      Width = 96
      Height = 41
      Caption = #49325#51228'(&D)'
      Enabled = False
      TabOrder = 1
      OnClick = bbt_SaveClick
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
    object btn8204: TBitBtn
      Left = 24
      Top = 10
      Width = 129
      Height = 41
      Caption = #47932#54408#53076#46300' '#51312#54924
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clRed
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 0
      OnClick = btn8204Click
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
    end
    object btnInsert: TBitBtn
      Tag = 1
      Left = 412
      Top = 10
      Width = 96
      Height = 40
      Caption = #52628#44032'(&A)'
      ParentShowHint = False
      ShowHint = False
      TabOrder = 4
      OnClick = btnInsertClick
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
  object Panel3: TPanel
    Left = 0
    Top = 0
    Width = 924
    Height = 101
    Align = alTop
    BevelInner = bvLowered
    TabOrder = 0
    object Label1: TLabel
      Left = 454
      Top = 73
      Width = 60
      Height = 13
      Caption = #47932#54408#44148#49688
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label7: TLabel
      Left = 51
      Top = 73
      Width = 60
      Height = 13
      Caption = #49688#49888#48512#49436
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label8: TLabel
      Left = 51
      Top = 46
      Width = 60
      Height = 13
      Caption = #48520#52636#51068#51088
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label5: TLabel
      Left = 454
      Top = 18
      Width = 60
      Height = 13
      Caption = #48520#52636#48512#49436
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label2: TLabel
      Left = 454
      Top = 46
      Width = 60
      Height = 13
      Caption = #48520#52636#44396#48516
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Panel2: TPanel
      Left = 39
      Top = 8
      Width = 402
      Height = 33
      BevelInner = bvLowered
      TabOrder = 0
      object Label6: TLabel
        Left = 218
        Top = 8
        Width = 9
        Height = 16
        Caption = '-'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label10: TLabel
        Left = 100
        Top = 8
        Width = 9
        Height = 16
        Caption = '-'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label23: TLabel
        Left = 165
        Top = 8
        Width = 9
        Height = 16
        Caption = '-'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label13: TLabel
        Left = 16
        Top = 10
        Width = 60
        Height = 13
        Caption = #48520#52636#48264#54840
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clRed
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
      end
      object stx_OutCls: TStaticText
        Left = 85
        Top = 6
        Width = 14
        Height = 20
        AutoSize = False
        BorderStyle = sbsSingle
        Caption = 'B'
        Color = clInfoBk
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentColor = False
        ParentFont = False
        TabOrder = 0
      end
      object ed_Seq: TEdit
        Left = 229
        Top = 5
        Width = 49
        Height = 23
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -15
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        MaxLength = 5
        ParentFont = False
        TabOrder = 2
        Text = '0'
        OnExit = ed_SeqExit
      end
      object edtDept: TEdit
        Left = 111
        Top = 5
        Width = 53
        Height = 21
        Color = clInfoBk
        Ctl3D = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -15
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ImeName = #54620#44397#50612'('#54620#44544')'
        MaxLength = 5
        ParentCtl3D = False
        ParentFont = False
        TabOrder = 1
        OnExit = edtDeptExit
      end
      object edYear: TEdit
        Left = 175
        Top = 5
        Width = 42
        Height = 21
        Color = clInfoBk
        Ctl3D = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -15
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ImeName = #54620#44397#50612'('#54620#44544')'
        MaxLength = 4
        ParentCtl3D = False
        ParentFont = False
        TabOrder = 3
        Text = '1999'
        OnExit = edtDeptExit
      end
    end
    object dtp_Dte: TDateTimePicker
      Left = 123
      Top = 42
      Width = 95
      Height = 21
      Date = 36373.425363541670000000
      Time = 36373.425363541670000000
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxDate = 219512.000000000000000000
      MinDate = -36522.000000000000000000
      TabOrder = 1
      OnChange = dtp_DteChange
    end
    object stx_MtrCnt: TStaticText
      Left = 525
      Top = 69
      Width = 84
      Height = 21
      AutoSize = False
      BorderStyle = sbsSingle
      Caption = '0'
      Color = clInfoBk
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -15
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      TabOrder = 7
    end
    object stx_DeptNm: TStaticText
      Left = 525
      Top = 14
      Width = 262
      Height = 21
      AutoSize = False
      BorderStyle = sbsSingle
      Color = clInfoBk
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      TabOrder = 4
    end
    object bbt_Search: TBitBtn
      Left = 816
      Top = 25
      Width = 87
      Height = 50
      Caption = #51312#54924'(&F)'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clRed
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 8
      OnClick = bbt_SearchClick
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
    object lupOut: TDBLookupComboBox
      Left = 525
      Top = 42
      Width = 136
      Height = 21
      DropDownRows = 9
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'CCD'
      ListField = 'CODNAME'
      ListSource = DM0.DS176
      TabOrder = 5
      OnClick = lupOutClick
    end
    object edtMgtDept: TEdit
      Left = 632
      Top = 68
      Width = 121
      Height = 21
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 6
      Visible = False
    end
    object edtRece: TEdit
      Left = 123
      Top = 69
      Width = 53
      Height = 21
      Ctl3D = True
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 5
      ParentCtl3D = False
      ParentFont = False
      TabOrder = 2
      OnExit = edtReceExit
    end
    object combx_ReceDeptnm: TComboBox
      Left = 179
      Top = 70
      Width = 200
      Height = 21
      Color = clInfoBk
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ItemHeight = 13
      ParentFont = False
      TabOrder = 9
      OnClick = combx_ReceDeptnmClick
    end
    object combx_ReceDept: TComboBox
      Left = 221
      Top = 46
      Width = 68
      Height = 21
      Style = csSimple
      ImeMode = imSAlpha
      ImeName = #54620#44397#50612'('#54620#44544')'
      ItemHeight = 13
      TabOrder = 10
      Visible = False
      OnChange = combx_ReceDeptChange
      OnClick = combx_ReceDeptClick
      OnExit = combx_ReceDeptExit
      OnKeyPress = combx_ReceDeptKeyPress
    end
    object stx_ReceDeptNm: TStaticText
      Left = 179
      Top = 69
      Width = 181
      Height = 22
      AutoSize = False
      BorderStyle = sbsSingle
      Color = clInfoBk
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      TabOrder = 3
    end
  end
  object DBNavigator1: TDBNavigator
    Left = 0
    Top = 101
    Width = 924
    Height = 20
    DataSource = DS_Out
    VisibleButtons = [nbFirst, nbPrior, nbNext, nbLast, nbDelete, nbPost, nbCancel, nbRefresh]
    Align = alTop
    Flat = True
    Hints.Strings = (
      #47592#50526
      #50526#51004#47196
      #46244#47196
      #47592#46244
      #52628#44032
      #49325#51228
      #49688#51221
      #51200#51109
      #52712#49548
      #49325#51228#52712#49548)
    TabOrder = 2
    BeforeAction = DBNavigator1BeforeAction
  end
  object lstQty: TListBox
    Left = 704
    Top = 332
    Width = 137
    Height = 137
    ImeName = #54620#44397#50612'('#54620#44544')'
    ItemHeight = 13
    TabOrder = 3
    Visible = False
  end
  object DS_Out: TDataSource
    DataSet = CDSet_Out
    OnStateChange = DS_OutStateChange
    OnDataChange = DS_OutDataChange
    Left = 532
    Top = 212
  end
  object CDSet_Out: TADOQuery
    Connection = DM0.ADOConnection1
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    AfterOpen = CDSet_OutAfterOpen
    BeforeClose = CDSet_OutBeforeClose
    BeforeInsert = CDSet_OutBeforeInsert
    AfterEdit = CDSet_OutAfterEdit
    BeforePost = CDSet_OutBeforePost
    AfterPost = CDSet_OutAfterPost
    OnNewRecord = CDSet_OutNewRecord
    Parameters = <>
    SQL.Strings = (
      'select'
      '        A.LINE_NO          A_LINE_NO      ,'
      '        A.ASSET_CLS        A_ASSET_CLS    ,'
      '        A.MTR_CD           A_MTR_CD       ,'
      '        A.MTR_SUBCD        A_MTR_SUBCD    ,'
      '        A.QTY              A_QTY          ,'
      '        B.RECE_DEPT_CD     B_RECE_DEPT_CD ,'
      '        B.TOUT_DTE         B_TOUT_DTE     ,'
      '        B.MTR_CNT          B_MTR_CNT      ,'
      '        B.TOUT_CLS_CD      B_TOUT_CLS_CD  ,'
      '        C.B_M_STCK_QTY     C_B_M_STCK_QTY ,'
      '        D.MTR_NM_KOR       D_MTR_NM_KOR   ,'
      '        D.SZ               D_SZ           ,'
      '        D.MGT_DEPT         D_MGT_DEPT     ,'
      '        F.UNT              F_UNT          ,'
      '        convert(varchar,'#39' '#39')                StateFlg'
      ' from  GEUSDODT A,  GEUSDOCT B, GEUSDLDT C,'
      '       GEMTCDIT D, GEUSDSTT F'
      'where  B.TOUT_CLS      = A.TOUT_CLS'
      '  and   B.DEPT_CD      = A.DEPT_CD'
      '  and   B.YR           = A.YR'
      '  and   B.SEQ          = A.SEQ'
      '  and   F.USE_DEPT_CD  = A.DEPT_CD'
      '  and   F.MANA_DEPT_CD = D.MGT_DEPT'
      '  and   F.ASSET_CLS    = A.ASSET_CLS'
      '  and   F.MTR_CD       = A.MTR_CD'
      '  and   F.MTR_SUBCD    = A.MTR_SUBCD'
      '  and   C.ASSET_CLS    = A.ASSET_CLS'
      '  and   C.MTR_CD       = A.MTR_CD'
      '  and   C.MTR_SUBCD    = A.MTR_SUBCD'
      '  and   C.USE_DEPT_CD  = A.DEPT_CD'
      '  and   C.MANA_DEPT_CD = D.MGT_DEPT'
      '  and   C.DTE          ='
      '                 (select  max(E.DTE)'
      '                    from  GEUSDLDT E'
      '                   where  E.USE_DEPT_CD  = A.DEPT_CD'
      '                     and  E.MANA_DEPT_CD = D.MGT_DEPT'
      '                     and  E.ASSET_CLS    = A.ASSET_CLS'
      '                     and  E.MTR_CD       = A.MTR_CD'
      '                     and  E.MTR_SUBCD    = A.MTR_SUBCD'
      '                     and  E.DTE          <= B.TOUT_DTE'
      '                 )'
      '  and   D.ASSET_CLS    = A.ASSET_CLS'
      '  and   D.MTR_CD       = A.MTR_CD'
      '  and   D.MTR_SUBCD    = A.MTR_SUBCD'
      '  and   A.TOUT_CLS     = '#39'B'#39
      '  and   A.DEPT_CD      = '#39'HIT'#39
      '  and   A.YR           = '#39'2004'#39
      '  and   A.SEQ          = 2')
    Left = 472
    Top = 216
    object CDSet_OutA_LINE_NO: TIntegerField
      FieldName = 'A_LINE_NO'
    end
    object CDSet_OutA_ASSET_CLS: TStringField
      FieldName = 'A_ASSET_CLS'
      Size = 1
    end
    object CDSet_OutA_MTR_CD: TStringField
      FieldName = 'A_MTR_CD'
      Size = 7
    end
    object CDSet_OutA_MTR_SUBCD: TStringField
      FieldName = 'A_MTR_SUBCD'
      Size = 2
    end
    object CDSet_OutA_QTY: TBCDField
      FieldName = 'A_QTY'
      DisplayFormat = '#,##0'
      Precision = 12
      Size = 2
    end
    object CDSet_OutB_RECE_DEPT_CD: TStringField
      FieldName = 'B_RECE_DEPT_CD'
      Size = 5
    end
    object CDSet_OutB_TOUT_DTE: TStringField
      FieldName = 'B_TOUT_DTE'
      Size = 10
    end
    object CDSet_OutB_MTR_CNT: TIntegerField
      FieldName = 'B_MTR_CNT'
    end
    object CDSet_OutB_TOUT_CLS_CD: TStringField
      FieldName = 'B_TOUT_CLS_CD'
      Size = 1
    end
    object CDSet_OutC_B_M_STCK_QTY: TBCDField
      FieldName = 'C_B_M_STCK_QTY'
      DisplayFormat = '#,##0'
      Precision = 12
      Size = 2
    end
    object CDSet_OutD_MTR_NM_KOR: TStringField
      FieldName = 'D_MTR_NM_KOR'
      Size = 50
    end
    object CDSet_OutD_SZ: TStringField
      FieldName = 'D_SZ'
      Size = 40
    end
    object CDSet_OutD_MGT_DEPT: TStringField
      FieldName = 'D_MGT_DEPT'
      Size = 5
    end
    object CDSet_OutF_UNT: TStringField
      FieldName = 'F_UNT'
      Size = 4
    end
    object CDSet_OutStateFlg: TStringField
      FieldName = 'StateFlg'
      Size = 30
    end
  end
  object CDSet_Qry: TADOQuery
    Connection = DM0.ADOConnection1
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    Parameters = <>
    SQL.Strings = (
      'select'
      '    A.MANA_DEPT_CD    A_MANA_DEPT_CD ,'
      '    A.UNT             A_UNT          ,'
      '    B.MTR_NM_KOR      B_MTR_NM_KOR   ,'
      '    B.SZ              B_SZ           ,'
      '    C.B_M_STCK_QTY    C_B_M_STCK_QTY'
      'from    GEUSDSTT A, GEMTCDIT B, GEUSDLDT C'
      'Where   A.ASSET_CLS    = B.ASSET_CLS'
      'and     A.MTR_CD       = B.MTR_CD'
      'and     A.MTR_SUBCD    = B.MTR_SUBCD'
      'and     B.BUY_REQ_YN   = '#39'Y'#39
      'and     C.USE_DEPT_CD  = A.USE_DEPT_CD'
      'and     C.MANA_DEPT_CD = B.MGT_DEPT'
      'and     C.ASSET_CLS    = A.ASSET_CLS'
      'and     C.MTR_CD       = A.MTR_CD'
      'and     C.MTR_SUBCD    = A.MTR_SUBCD'
      'and     C.DTE          =(select max(E.DTE)'
      '                           from GEUSDLDT E'
      '                          where E.USE_DEPT_CD   = A.USE_DEPT_CD'
      '                            and E.MANA_DEPT_CD  = B.MGT_DEPT'
      '                            and E.ASSET_CLS     = A.ASSET_CLS'
      '                            and E.MTR_CD        = A.MTR_CD'
      '                            and E.MTR_SUBCD     = A.MTR_SUBCD'
      '                            and E.DTE          <= '#39'2004-04-23'#39' )'
      'and     A.MANA_DEPT_CD = B.MGT_DEPT'
      'and     A.USE_DEPT_CD  = '#39'HIT'#39
      'and     A.ASSET_CLS    = '#39'1'#39
      'and     A.MTR_CD       = '#39'AA'#39
      'and     A.MTR_SUBCD    = '#39'01'#39)
    Left = 488
    Top = 296
  end
  object CDSet_Cloned: TADOQuery
    Connection = DM0.ADOConnection1
    LockType = ltBatchOptimistic
    Parameters = <>
    Left = 592
    Top = 216
  end
end
