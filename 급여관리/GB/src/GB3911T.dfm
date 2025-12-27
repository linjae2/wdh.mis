object GB3911S: TGB3911S
  Left = 350
  Top = 107
  BorderIcons = [biSystemMenu]
  BorderStyle = bsSingle
  Caption = 'GB3911S - '#47560#51012#44552#44256' '#51088#47308' '#49325#51228
  ClientHeight = 481
  ClientWidth = 756
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnClose = FormClose
  OnCloseQuery = FormCloseQuery
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object GroupBox1: TGroupBox
    Left = 0
    Top = 0
    Width = 756
    Height = 50
    Align = alTop
    TabOrder = 0
    object Label2: TLabel
      Left = 18
      Top = 22
      Width = 56
      Height = 13
      Caption = #44060#51064#48264#54840
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object bbt_Id_Insert: TBitBtn
      Left = 180
      Top = 13
      Width = 88
      Height = 30
      Hint = #44060#51064#48324' '#52376#47532#50640' '#44060#51064#51012' '#52628#44032#54633#45768#45796'.'
      Caption = #44060#51064#52628#44032
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 1
      OnClick = bbt_Id_InsertClick
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000120B0000120B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333033333
        33333333373F33333333333330B03333333333337F7F33333333333330F03333
        333333337F7FF3333333333330B00333333333337F773FF33333333330F0F003
        333333337F7F773F3333333330B0B0B0333333337F7F7F7F3333333300F0F0F0
        333333377F73737F33333330B0BFBFB03333337F7F33337F33333330F0FBFBF0
        3333337F7333337F33333330BFBFBFB033333373F3333373333333330BFBFB03
        33333337FFFFF7FF3333333300000000333333377777777F333333330EEEEEE0
        33333337FFFFFF7FF3333333000000000333333777777777F33333330000000B
        03333337777777F7F33333330000000003333337777777773333}
      NumGlyphs = 2
    end
    object ed_ID: TEdit
      Left = 78
      Top = 18
      Width = 49
      Height = 21
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 5
      ParentFont = False
      TabOrder = 0
      OnKeyDown = ed_IDKeyDown
    end
    object bbt_Id_Delete: TBitBtn
      Left = 276
      Top = 13
      Width = 88
      Height = 30
      Hint = #44060#51064#48324' '#52376#47532#50640#49436' '#44060#51064#51012' '#49325#51228#54633#45768#45796'.'
      Caption = #44060#51064#49325#51228
      Enabled = False
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 2
      OnClick = bbt_Id_DeleteClick
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000120B0000120B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333000000000
        333333777777777F33333330B00000003333337F7777777F3333333000000000
        333333777777777F333333330EEEEEE033333337FFFFFF7F3333333300000000
        333333377777777F3333333330BFBFB03333333373333373F33333330BFBFBFB
        03333337F33333F7F33333330FBFBF0F03333337F33337F7F33333330BFBFB0B
        03333337F3F3F7F7333333330F0F0F0033333337F7F7F773333333330B0B0B03
        3333333737F7F7F333333333300F0F03333333337737F7F33333333333300B03
        333333333377F7F33333333333330F03333333333337F7F33333333333330B03
        3333333333373733333333333333303333333333333373333333}
      NumGlyphs = 2
    end
    object bbt_AllDel: TBitBtn
      Left = 372
      Top = 13
      Width = 93
      Height = 30
      Hint = #44060#51064#48324' '#44228#49328' '#52376#47532#50640#49436' '#51204#52404' '#49325#51228#54633#45768#45796'.'
      Cancel = True
      Caption = #47784#46160#49325#51228
      Enabled = False
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 3
      OnClick = bbt_AllDelClick
      Glyph.Data = {
        DE010000424DDE01000000000000760000002800000024000000120000000100
        0400000000006801000000000000000000001000000000000000000000000000
        80000080000000808000800000008000800080800000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
        333333333333333333333333000033338833333333333333333F333333333333
        0000333911833333983333333388F333333F3333000033391118333911833333
        38F38F333F88F33300003339111183911118333338F338F3F8338F3300003333
        911118111118333338F3338F833338F3000033333911111111833333338F3338
        3333F8330000333333911111183333333338F333333F83330000333333311111
        8333333333338F3333383333000033333339111183333333333338F333833333
        00003333339111118333333333333833338F3333000033333911181118333333
        33338333338F333300003333911183911183333333383338F338F33300003333
        9118333911183333338F33838F338F33000033333913333391113333338FF833
        38F338F300003333333333333919333333388333338FFF830000333333333333
        3333333333333333333888330000333333333333333333333333333333333333
        0000}
      NumGlyphs = 2
    end
  end
  object DBGridEH1: TDBGridEH
    Left = 0
    Top = 50
    Width = 756
    Height = 362
    Align = alClient
    DataSource = DS_ID
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = #44404#47548#52404
    Font.Style = []
    ImeName = #54620#44397#50612'('#54620#44544')'
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgRowSelect]
    ParentFont = False
    TabOrder = 1
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -13
    TitleFont.Name = #44404#47548#52404
    TitleFont.Style = []
    FooterRowCount = 0
    FrozenCols = 0
    TitleHeight = 0
    TitleLines = 0
    RowsHeight = 0
    RowLines = 0
    DrawMemoText = False
    Columns = <
      item
        FieldName = 'ID'
        Title.Alignment = taCenter
        Title.TitleButton = False
        Title.SortMarker = smNoneEh
        Title.EndEllipsis = False
        AlwaysShowEditButton = False
        EndEllipsis = False
        DropDownWidth = 0
        AutoDropDown = False
      end
      item
        FieldName = 'NM'
        ReadOnly = True
        Title.Alignment = taCenter
        Title.TitleButton = False
        Title.SortMarker = smNoneEh
        Title.EndEllipsis = False
        AlwaysShowEditButton = False
        EndEllipsis = False
        DropDownWidth = 0
        AutoDropDown = False
      end
      item
        FieldName = 'Lu_Salbct_Jt'
        ReadOnly = True
        Title.Alignment = taCenter
        Title.TitleButton = False
        Title.SortMarker = smNoneEh
        Title.EndEllipsis = False
        Width = 70
        AlwaysShowEditButton = False
        EndEllipsis = False
        DropDownWidth = 0
        AutoDropDown = False
      end
      item
        FieldName = 'Lu_Mawult_Jt'
        Title.Alignment = taCenter
        Title.TitleButton = False
        Title.SortMarker = smNoneEh
        Title.EndEllipsis = False
        Width = 70
        AlwaysShowEditButton = False
        EndEllipsis = False
        DropDownWidth = 0
        AutoDropDown = False
      end
      item
        FieldName = 'LND_DT'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        Title.Alignment = taCenter
        Title.TitleButton = False
        Title.SortMarker = smNoneEh
        Title.EndEllipsis = False
        Width = 80
        AlwaysShowEditButton = False
        EndEllipsis = False
        DropDownWidth = 0
        AutoDropDown = False
      end
      item
        FieldName = 'LND_TERM'
        Title.Alignment = taCenter
        Title.TitleButton = False
        Title.SortMarker = smNoneEh
        Title.EndEllipsis = False
        AlwaysShowEditButton = False
        EndEllipsis = False
        DropDownWidth = 0
        AutoDropDown = False
      end
      item
        FieldName = 'LND_EDT'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clRed
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ReadOnly = True
        Title.Alignment = taCenter
        Title.TitleButton = False
        Title.SortMarker = smNoneEh
        Title.EndEllipsis = False
        Width = 80
        AlwaysShowEditButton = False
        EndEllipsis = False
        DropDownWidth = 0
        AutoDropDown = False
      end
      item
        FieldName = 'LND_MONY'
        Title.Alignment = taCenter
        Title.TitleButton = False
        Title.SortMarker = smNoneEh
        Title.EndEllipsis = False
        Width = 100
        AlwaysShowEditButton = False
        EndEllipsis = False
        DropDownWidth = 0
        AutoDropDown = False
      end
      item
        FieldName = 'RMAINDR'
        Title.Alignment = taCenter
        Title.TitleButton = False
        Title.SortMarker = smNoneEh
        Title.EndEllipsis = False
        Width = 100
        AlwaysShowEditButton = False
        EndEllipsis = False
        DropDownWidth = 0
        AutoDropDown = False
      end>
  end
  object Panel1: TPanel
    Left = 0
    Top = 412
    Width = 756
    Height = 50
    Align = alBottom
    BevelInner = bvLowered
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = #44404#47548#52404
    Font.Style = []
    ParentFont = False
    TabOrder = 2
    object bbt_Delete: TBitBtn
      Left = 537
      Top = 8
      Width = 92
      Height = 34
      Caption = #49325#51228'(&D)'
      Enabled = False
      TabOrder = 0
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
    object bbt_Exit: TBitBtn
      Left = 645
      Top = 8
      Width = 92
      Height = 34
      Caption = #51333#47308'(&X)'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 1
      OnClick = bbt_ExitClick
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
  object pn_Delete: TPanel
    Left = 262
    Top = 190
    Width = 191
    Height = 57
    BevelInner = bvLowered
    Caption = #49325#51228' '#54616#50688#49845#45768#45796
    Color = clTeal
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clWhite
    Font.Height = -15
    Font.Name = #44404#47548#52404
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 3
    Visible = False
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 462
    Width = 756
    Height = 19
    Panels = <>
  end
  object DS1: TDataSource
    DataSet = CDSet1
    Left = 152
    Top = 80
  end
  object DS_ID: TDataSource
    DataSet = CDSet_ID
    Left = 160
    Top = 198
  end
  object Timer1: TTimer
    Enabled = False
    Interval = 1
    OnTimer = Timer1Timer
    Left = 690
    Top = 12
  end
  object CDSet1: TADOQuery
    Connection = GBDMS.ADOConnection1
    LockType = ltBatchOptimistic
    Parameters = <>
    Left = 112
    Top = 80
    object CDSet1ID: TStringField
      Alignment = taCenter
      DisplayLabel = #44060#51064#48264#54840
      DisplayWidth = 8
      FieldName = 'ID'
    end
    object CDSet1NM: TStringField
      DisplayLabel = #49457#47749
      DisplayWidth = 10
      FieldName = 'NM'
    end
    object CDSet1Lu_Mawult_Jt: TStringField
      DisplayLabel = #45824#52636' '#51649#51333
      DisplayWidth = 10
      FieldKind = fkLookup
      FieldName = 'Lu_Mawult_Jt'
      LookupDataSet = GBDMS.CDSet_Lg_Job
      LookupKeyFields = 'SMAGRP_CD'
      LookupResultField = 'KOR_NM'
      KeyFields = 'JOBTYPE1_CD'
      Lookup = True
    end
    object CDSet1Lu_Salbct_Jt: TStringField
      DisplayLabel = #54788#51116' '#51649#51333
      DisplayWidth = 10
      FieldKind = fkLookup
      FieldName = 'Lu_Salbct_Jt'
      LookupDataSet = GBDMS.CDSet_Lg_Job
      LookupKeyFields = 'SMAGRP_CD'
      LookupResultField = 'KOR_NM'
      KeyFields = 'SALBCT_JT1_CD'
      Lookup = True
    end
    object CDSet1LND_DT: TStringField
      DisplayLabel = #45824#52636#51068#51088
      DisplayWidth = 10
      FieldName = 'LND_DT'
      EditMask = '!0000-!90-90;0;_'
    end
    object CDSet1LND_TERM: TIntegerField
      DisplayLabel = #45824#52636#44592#54620
      DisplayWidth = 8
      FieldName = 'LND_TERM'
    end
    object CDSet1LND_EDT: TStringField
      DisplayLabel = #45824#52636#47564#44592#51068
      DisplayWidth = 10
      FieldName = 'LND_EDT'
      EditMask = '!0000-!90-90;0;_'
    end
    object CDSet1LND_MONY: TFloatField
      DisplayLabel = #45824#52636#50896#44552
      DisplayWidth = 14
      FieldName = 'LND_MONY'
      DisplayFormat = '#,###'
      MaxValue = 99999999999.000000000000000000
    end
    object CDSet1RMAINDR: TFloatField
      DisplayLabel = #51092#50529
      FieldName = 'RMAINDR'
      DisplayFormat = '#,###'
    end
    object CDSet1JOBTYPE1_CD: TStringField
      FieldName = 'JOBTYPE1_CD'
    end
    object CDSet1SALBCT_JT1_CD: TStringField
      DisplayLabel = #44592#48376#51221#48372#51649#51333
      FieldName = 'SALBCT_JT1_CD'
      Visible = False
    end
  end
  object CDSet_ID: TADOQuery
    Connection = GBDMS.ADOConnection1
    LockType = ltBatchOptimistic
    Parameters = <>
    Left = 112
    Top = 192
    object CDSet_IDID: TStringField
      Alignment = taCenter
      DisplayLabel = #44060#51064#48264#54840
      DisplayWidth = 8
      FieldName = 'ID'
    end
    object CDSet_IDNM: TStringField
      DisplayLabel = #49457#47749
      DisplayWidth = 10
      FieldName = 'NM'
    end
    object CDSet_IDLu_Mawult_Jt: TStringField
      DisplayLabel = #45824#52636' '#51649#51333
      DisplayWidth = 10
      FieldKind = fkLookup
      FieldName = 'Lu_Mawult_Jt'
      LookupDataSet = GBDMS.CDSet_Lg_Job
      LookupKeyFields = 'SMAGRP_CD'
      LookupResultField = 'KOR_NM'
      KeyFields = 'JOBTYPE1_CD'
      Lookup = True
    end
    object CDSet_IDLu_Salbct_Jt: TStringField
      DisplayLabel = #54788#51116' '#51649#51333
      DisplayWidth = 10
      FieldKind = fkLookup
      FieldName = 'Lu_Salbct_Jt'
      LookupDataSet = GBDMS.CDSet_Lg_Job
      LookupKeyFields = 'SMAGRP_CD'
      LookupResultField = 'KOR_NM'
      KeyFields = 'SALBCT_JT1_CD'
      Lookup = True
    end
    object CDSet_IDLND_DT: TStringField
      DisplayLabel = #45824#52636#51068#51088
      DisplayWidth = 10
      FieldName = 'LND_DT'
      EditMask = '!0000-!90-90;0;_'
    end
    object CDSet_IDLND_TERM: TIntegerField
      DisplayLabel = #45824#52636#44592#54620
      DisplayWidth = 8
      FieldName = 'LND_TERM'
    end
    object CDSet_IDLND_EDT: TStringField
      DisplayLabel = #45824#52636#47564#44592#51068
      DisplayWidth = 10
      FieldName = 'LND_EDT'
      EditMask = '!0000-!90-90;0;_'
    end
    object CDSet_IDLND_MONY: TFloatField
      DisplayLabel = #45824#52636#50896#44552
      DisplayWidth = 14
      FieldName = 'LND_MONY'
      DisplayFormat = '#,###'
      MaxValue = 99999999999.000000000000000000
    end
    object CDSet_IDRMAINDR: TFloatField
      DisplayLabel = #51092#50529
      FieldName = 'RMAINDR'
      DisplayFormat = '#,###'
    end
    object CDSet_IDJOBTYPE1_CD: TStringField
      FieldName = 'JOBTYPE1_CD'
    end
    object CDSet_IDSALBCT_JT1_CD: TStringField
      DisplayLabel = #44592#48376#51221#48372#51649#51333
      FieldName = 'SALBCT_JT1_CD'
      Visible = False
    end
  end
  object SearchQuery: TADOQuery
    Connection = GBDMS.ADOConnection1
    Parameters = <>
    Left = 248
    Top = 88
  end
end
