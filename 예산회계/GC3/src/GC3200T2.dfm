object GC3200S2: TGC3200S2
  Left = 45
  Top = 76
  BorderIcons = [biSystemMenu, biMaximize]
  BorderStyle = bsNone
  Caption = 'GC3200S2 '#51088#44552#49688#51648#51068#48372' '#46321#47197' '#44288#47532
  ClientHeight = 596
  ClientWidth = 969
  Color = clBtnFace
  Font.Charset = HANGEUL_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = #44404#47548#52404
  Font.Style = []
  FormStyle = fsMDIChild
  OldCreateOrder = True
  Position = poScreenCenter
  Visible = True
  OnClose = FormClose
  OnCreate = FormCreate
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 12
  object Panel3: TPanel
    Left = 0
    Top = 549
    Width = 969
    Height = 47
    Align = alBottom
    BevelOuter = bvNone
    TabOrder = 0
    object BitBtnReg: TBitBtn
      Left = 454
      Top = 6
      Width = 114
      Height = 35
      Hint = #49688#51221#54620' '#45236#50857#51012' '#51200#51109#54633#45768#45796'.'
      Caption = #49888#44508#46321#47197'(&I)'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 1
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
    object BitBtnNew: TBitBtn
      Left = 567
      Top = 6
      Width = 100
      Height = 35
      Hint = #49888#44508#47196' '#51088#47308#47484' '#51077#47141#54633#45768#45796'.'
      Caption = #52628#44032'(&A)'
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
      Left = 666
      Top = 6
      Width = 100
      Height = 35
      Hint = #49440#53469#46108' '#51088#47308#47484' '#49325#51228#54633#45768#45796'.'
      Caption = #49325#51228'(&C)'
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
    object BitBtnSav: TBitBtn
      Left = 765
      Top = 6
      Width = 100
      Height = 35
      Hint = #51077#47141','#49688#51221#54620' '#45236#50857#51012' '#51200#51109#54633#45768#45796'.'
      Caption = #51200#51109'(&S)'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 4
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
    object bbt_exit: TBitBtn
      Left = 864
      Top = 6
      Width = 100
      Height = 35
      Cursor = crHandPoint
      Caption = #51333#47308'(&X)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 0
      OnClick = bbt_exitClick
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
  object TPanel
    Left = 0
    Top = 0
    Width = 969
    Height = 45
    Align = alTop
    BevelOuter = bvNone
    TabOrder = 1
    object Label1: TLabel
      Left = 22
      Top = 13
      Width = 48
      Height = 12
      Caption = #51312#54924#51068#51088
    end
    object dtp_from_dte: TDateTimePicker
      Left = 82
      Top = 10
      Width = 102
      Height = 20
      Date = 36130.448076273150000000
      Time = 36130.448076273150000000
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 0
      OnChange = dtp_from_dteChange
    end
    object bbt_select: TBitBtn
      Left = 863
      Top = 6
      Width = 100
      Height = 35
      Caption = #51312#54924'(&F)'
      TabOrder = 1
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
  end
  object DBGrid1: TDBGrid
    Left = 0
    Top = 45
    Width = 969
    Height = 185
    Align = alTop
    Color = 15198183
    DataSource = DS1
    ImeName = #54620#44397#50612'('#54620#44544')'
    Options = [dgTitles, dgIndicator, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection]
    TabOrder = 2
    TitleFont.Charset = HANGEUL_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -12
    TitleFont.Name = #44404#47548#52404
    TitleFont.Style = []
    Columns = <
      item
        Expanded = False
        FieldName = 'CCD'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -15
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ReadOnly = True
        Title.Alignment = taCenter
        Title.Caption = #51088#44552#53076#46300
        Width = 68
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'FUNDS_KND_NM'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -15
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ReadOnly = True
        Title.Alignment = taCenter
        Title.Caption = #51088#44552#47749
        Width = 163
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'PRE_TOTSUM'
        ReadOnly = True
        Title.Alignment = taCenter
        Title.Caption = #51204#51068#51092#44256
        Width = 175
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'CASH_DSUM'
        ReadOnly = True
        Title.Alignment = taCenter
        Title.Caption = #44552#51068#49688#51077
        Width = 175
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'CASH_CSUM'
        ReadOnly = True
        Title.Alignment = taCenter
        Title.Caption = #44552#51068#51648#52636
        Width = 175
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'CURR_TOTSUM'
        ReadOnly = True
        Title.Alignment = taCenter
        Title.Caption = #44552#51068#51092#44256
        Width = 175
        Visible = True
      end>
  end
  object DBGrid2: TDBGrid
    Left = 0
    Top = 294
    Width = 969
    Height = 227
    Align = alClient
    DataSource = DS2
    ImeName = #54620#44397#50612'('#54620#44544')'
    Options = [dgEditing, dgAlwaysShowEditor, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
    TabOrder = 3
    TitleFont.Charset = HANGEUL_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -12
    TitleFont.Name = #44404#47548#52404
    TitleFont.Style = []
    OnKeyPress = DBGrid2KeyPress
    Columns = <
      item
        Expanded = False
        FieldName = 'FUNDS_CD'
        Title.Alignment = taCenter
        Title.Caption = #51088#44552#53076#46300
        Width = 72
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'FUNDS_NM'
        Title.Alignment = taCenter
        Title.Caption = #51088#44552#47749
        Width = 159
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'IMPORT_AMT'
        Title.Alignment = taCenter
        Title.Caption = #44552#51068#49688#51077
        Width = 175
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'EXPEND_AMT'
        Title.Alignment = taCenter
        Title.Caption = #44552#51068#51648#52636
        Width = 175
        Visible = True
      end
      item
        Color = 14342874
        Expanded = False
        FieldName = 'IM_TOT_AMT'
        ReadOnly = True
        Title.Alignment = taCenter
        Title.Caption = #49688#51077#52509#44228
        Width = 175
        Visible = True
      end
      item
        Color = 14342874
        Expanded = False
        FieldName = 'EX_TOT_AMT'
        ReadOnly = True
        Title.Alignment = taCenter
        Title.Caption = #51648#52636#52509#44228
        Width = 175
        Visible = True
      end>
  end
  object Panel1: TPanel
    Left = 0
    Top = 258
    Width = 969
    Height = 36
    Align = alTop
    BevelOuter = bvNone
    TabOrder = 4
    object Label3: TLabel
      Left = 24
      Top = 11
      Width = 48
      Height = 12
      Caption = #51077#47141#51068#51088
    end
    object dtp_from_dte1: TDateTimePicker
      Left = 85
      Top = 8
      Width = 102
      Height = 20
      Date = 36130.448076273150000000
      Time = 36130.448076273150000000
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 0
      OnChange = dtp_from_dteChange
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 230
    Width = 969
    Height = 28
    Align = alTop
    TabOrder = 5
    object Panel4: TPanel
      Left = 247
      Top = 1
      Width = 175
      Height = 26
      Align = alLeft
      Alignment = taRightJustify
      BevelOuter = bvLowered
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
    end
    object Panel5: TPanel
      Left = 422
      Top = 1
      Width = 175
      Height = 26
      Align = alLeft
      Alignment = taRightJustify
      BevelOuter = bvLowered
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 1
    end
    object Panel6: TPanel
      Left = 597
      Top = 1
      Width = 175
      Height = 26
      Align = alLeft
      Alignment = taRightJustify
      BevelOuter = bvLowered
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 2
    end
    object Panel7: TPanel
      Left = 772
      Top = 1
      Width = 175
      Height = 26
      Align = alLeft
      Alignment = taRightJustify
      BevelOuter = bvLowered
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 3
    end
    object Panel8: TPanel
      Left = 1
      Top = 1
      Width = 246
      Height = 26
      Align = alLeft
      BevelOuter = bvLowered
      Caption = #51088#44552#49688#51648#52509#44228
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 4
    end
  end
  object Panel9: TPanel
    Left = 0
    Top = 521
    Width = 969
    Height = 28
    Align = alBottom
    TabOrder = 6
    object Panel10: TPanel
      Left = 1
      Top = 1
      Width = 246
      Height = 26
      Align = alLeft
      BevelOuter = bvLowered
      Caption = #54633'      '#44228
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
    end
    object Panel11: TPanel
      Left = 247
      Top = 1
      Width = 175
      Height = 26
      Align = alLeft
      Alignment = taRightJustify
      BevelOuter = bvLowered
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 1
    end
    object Panel12: TPanel
      Left = 422
      Top = 1
      Width = 175
      Height = 26
      Align = alLeft
      Alignment = taRightJustify
      BevelOuter = bvLowered
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 2
    end
    object Panel13: TPanel
      Left = 597
      Top = 1
      Width = 175
      Height = 26
      Align = alLeft
      Alignment = taRightJustify
      BevelOuter = bvLowered
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 3
    end
    object Panel14: TPanel
      Left = 772
      Top = 1
      Width = 175
      Height = 26
      Align = alLeft
      Alignment = taRightJustify
      BevelOuter = bvLowered
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 4
    end
  end
  object DS1: TDataSource
    DataSet = CDSet1
    OnDataChange = DS1DataChange
    Left = 152
    Top = 103
  end
  object DS2: TDataSource
    DataSet = CDSet2
    Left = 76
    Top = 345
  end
  object CDSet1: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      '   SELECT A.FUNDS_CD                       CCD,'
      '          B.CODNAME                        FUNDS_KND_NM,'
      '          MAX(ISNULL(D.PRE_TOT_SUM ,0))    PRE_TOTSUM,'
      '          MAX(ISNULL(E.IMPORT_AMT  ,0))    CASH_DSUM,'
      '          MAX(ISNULL(E.EXPEND_AMT  ,0))    CASH_CSUM,'
      '          MAX(ISNULL(E.IM_TOT_AMT  ,0))    TRANS_DSUM,'
      '          MAX(ISNULL(E.EX_TOT_AMT  ,0))    TRANS_CSUM,'
      
        '          MAX((ISNULL(D.PRE_TOT_SUM,0)) + (ISNULL(E.IMPORT_AMT,0' +
        ')) - (ISNULL(E.EXPEND_AMT,0))) CURR_TOTSUM,'
      '          '#39#39'                               FLAG'
      '     FROM GCMNDAYS  A , CCCODEST B,'
      '          ('
      '             SELECT FUNDS_CD,'
      
        '                    ISNULL(IM_TOT_AMT,0) - ISNULL(EX_TOT_AMT,0) ' +
        'PRE_TOT_SUM'
      '               FROM GCMNDAYS'
      '              WHERE (FUNDS_CD + FIS_DTE)'
      '                 IN (SELECT FUNDS_CD + MAX(FIS_DTE)'
      '                       FROM GCMNDAYS'
      '                      WHERE FIS_DTE < '#39'9'#39
      '                      GROUP BY FUNDS_CD'
      '                    )'
      '          ) D,'
      '          ('
      '             SELECT FUNDS_CD,'
      '                   IMPORT_AMT,'
      '                   EXPEND_AMT,'
      '                   IM_TOT_AMT,'
      '                   EX_TOT_AMT,'
      
        '                   ISNULL(IM_TOT_AMT,0) - ISNULL(EX_TOT_AMT,0) T' +
        'OT_SUM'
      '              FROM GCMNDAYS'
      '             WHERE FIS_DTE = '#39'9'#39
      '          )  E'
      '    WHERE B.CCD      = A.FUNDS_CD'
      '      AND B.CODEGUBN = '#39'106'#39
      '      AND E.FUNDS_CD =* A.FUNDS_CD'
      '      AND D.FUNDS_CD =* A.FUNDS_CD'
      '    GROUP BY A.FUNDS_CD, B.CODNAME'
      ''
      ''
      '')
    Left = 104
    Top = 104
    object CDSet1CCD: TStringField
      FieldName = 'CCD'
      Size = 9
    end
    object CDSet1FUNDS_KND_NM: TStringField
      FieldName = 'FUNDS_KND_NM'
      Size = 100
    end
    object CDSet1PRE_TOTSUM: TBCDField
      FieldName = 'PRE_TOTSUM'
      DisplayFormat = '#,##0'
      Precision = 17
      Size = 2
    end
    object CDSet1CASH_DSUM: TBCDField
      FieldName = 'CASH_DSUM'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1CASH_CSUM: TBCDField
      FieldName = 'CASH_CSUM'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1TRANS_DSUM: TBCDField
      FieldName = 'TRANS_DSUM'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1TRANS_CSUM: TBCDField
      FieldName = 'TRANS_CSUM'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1CURR_TOTSUM: TBCDField
      FieldName = 'CURR_TOTSUM'
      DisplayFormat = '#,##0'
      Precision = 18
      Size = 2
    end
    object CDSet1FLAG: TStringField
      FieldName = 'FLAG'
      Size = 1
    end
  end
  object CDSet3: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    Parameters = <>
    SQL.Strings = (
      
        '  SELECT SUM(ISNULL(A.IM_TOT_AMT,0) - ISNULL(A.EX_TOT_AMT,0))   ' +
        'PRE_TOT_SUM'
      '    FROM GCMNDAYS A, CCCODEST B'
      '   WHERE (A.FUNDS_CD + A.FIS_DTE)'
      '      IN (SELECT FUNDS_CD + MAX(FIS_DTE)'
      '            FROM GCMNDAYS'
      '           WHERE FIS_DTE < '#39'9'#39
      '            GROUP BY FUNDS_CD'
      '         )'
      '     AND B.CCD      = A.FUNDS_CD'
      '     AND B.CODEGUBN = '#39'106'#39)
    Left = 24
    Top = 400
    object CDSet3PRE_TOT_SUM: TBCDField
      FieldName = 'PRE_TOT_SUM'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 2
    end
  end
  object CDSet5: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    Parameters = <>
    SQL.Strings = (
      'SELECT ISNULL(SUM(IMPORT_AMT),0) IMPORT_AMT,'
      '       ISNULL(SUM(EXPEND_AMT),0) EXPEND_AMT,'
      '       ISNULL(SUM(IM_TOT_AMT),0) IM_TOT_AMT,'
      '       ISNULL(SUM(EX_TOT_AMT),0) EX_TOT_AMT'
      '  FROM GCMNDAYS'
      ' WHERE FIS_DTE = '#39'20041010'#39
      ' GROUP BY FIS_DTE')
    Left = 68
    Top = 400
    object CDSet5IMPORT_AMT: TBCDField
      FieldName = 'IMPORT_AMT'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 2
    end
    object CDSet5EXPEND_AMT: TBCDField
      FieldName = 'EXPEND_AMT'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 2
    end
    object CDSet5IM_TOT_AMT: TBCDField
      FieldName = 'IM_TOT_AMT'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 2
    end
    object CDSet5EX_TOT_AMT: TBCDField
      FieldName = 'EX_TOT_AMT'
      DisplayFormat = '#,##0'
      Precision = 32
      Size = 2
    end
  end
  object CDSet4: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    Parameters = <>
    SQL.Strings = (
      '    SELECT FUNDS_CD               FUNDS_CD,'
      '           ISNULL(IM_TOT_AMT,0)   IM_TOT_AMT,'
      '           ISNULL(EX_TOT_AMT,0)   EX_TOT_AMT'
      '      FROM GCMNDAYS'
      '     WHERE (FUNDS_CD + FIS_DTE)'
      '        IN (SELECT FUNDS_CD + MAX(FIS_DTE)'
      '              FROM GCMNDAYS'
      '             WHERE FIS_DTE < '#39'9'#39
      '             GROUP BY FUNDS_CD '
      '           )'
      '       AND FUNDS_CD  = '#39'1'#39)
    Left = 116
    Top = 400
    object CDSet4FUNDS_CD: TStringField
      FieldName = 'FUNDS_CD'
      Size = 9
    end
    object CDSet4IM_TOT_AMT: TBCDField
      FieldName = 'IM_TOT_AMT'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet4EX_TOT_AMT: TBCDField
      FieldName = 'EX_TOT_AMT'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
  end
  object CDSet2: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    AfterEdit = CDSet2AfterEdit
    BeforePost = CDSet2BeforePost
    OnNewRecord = CDSet2NewRecord
    Parameters = <>
    SQL.Strings = (
      '   SELECT A.FUNDS_CD                    FUNDS_CD,'
      '          A.FIS_DTE                     FIS_DTE,'
      '          B.CODNAME                     FUNDS_KND_NM,'
      '          ISNULL(A.IMPORT_AMT ,0)       IMPORT_AMT,'
      '          ISNULL(A.EXPEND_AMT ,0)       EXPEND_AMT,'
      '          ISNULL(A.IM_TOT_AMT ,0)       IM_TOT_AMT,'
      '          ISNULL(A.EX_TOT_AMT ,0)       EX_TOT_AMT,'
      '          '#39#39'                            FLAG'
      '     FROM GCMNDAYS A, CCCODEST B'
      '    WHERE B.CCD      = A.FUNDS_CD'
      '      AND B.CODEGUBN = '#39'106'#39
      '      AND A.FIS_DTE  = '#39'9'#39
      '    ORDER BY A.FUNDS_CD')
    Left = 24
    Top = 344
    object CDSet2FUNDS_CD: TStringField
      FieldName = 'FUNDS_CD'
      Size = 9
    end
    object CDSet2FIS_DTE: TStringField
      FieldName = 'FIS_DTE'
      Size = 8
    end
    object CDSet2FUNDS_KND_NM: TStringField
      FieldName = 'FUNDS_KND_NM'
      Size = 100
    end
    object CDSet2FUNDS_NM: TStringField
      FieldKind = fkLookup
      FieldName = 'FUNDS_NM'
      LookupDataSet = GCCmnDMS.CDSet01
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'FUNDS_CD'
      LookupCache = True
      Lookup = True
    end
    object CDSet2IMPORT_AMT: TBCDField
      FieldName = 'IMPORT_AMT'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet2EXPEND_AMT: TBCDField
      FieldName = 'EXPEND_AMT'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet2IM_TOT_AMT: TBCDField
      FieldName = 'IM_TOT_AMT'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet2EX_TOT_AMT: TBCDField
      FieldName = 'EX_TOT_AMT'
      DisplayFormat = '#,##0'
      Precision = 16
      Size = 2
    end
    object CDSet2FLAG: TStringField
      FieldName = 'FLAG'
      Size = 1
    end
  end
end
