object GC5010S: TGC5010S
  Left = 217
  Top = 119
  BorderStyle = bsSingle
  Caption = 'GC5010S '#50696#49328#53685#51228#53076#46300' '#46321#47197
  ClientHeight = 425
  ClientWidth = 713
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = #44404#47548#52404
  Font.Style = []
  FormStyle = fsMDIChild
  OldCreateOrder = False
  Position = poDesktopCenter
  Visible = True
  OnClose = FormClose
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 12
  object DBGrid1: TDBGrid
    Left = -2
    Top = 0
    Width = 714
    Height = 269
    DataSource = DS
    ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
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
        Expanded = False
        FieldName = 'luACCT_NM'
        Title.Alignment = taCenter
        Title.Caption = #44228#51221#44284#47785
        Title.Font.Charset = DEFAULT_CHARSET
        Title.Font.Color = clWindowText
        Title.Font.Height = -13
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = []
        Width = 154
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'BUG_ACCT'
        Title.Alignment = taCenter
        Title.Caption = #50696#49328#44228#51221#44284#47785'(code)'
        Title.Font.Charset = DEFAULT_CHARSET
        Title.Font.Color = clWindowText
        Title.Font.Height = -13
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = []
        Width = 140
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'MIN_MONY'
        Title.Alignment = taCenter
        Title.Caption = #52572#49548#44552#50529
        Title.Font.Charset = DEFAULT_CHARSET
        Title.Font.Color = clWindowText
        Title.Font.Height = -13
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = []
        Width = 163
        Visible = True
      end
      item
        Alignment = taCenter
        Expanded = False
        FieldName = 'EMPKNM'
        Title.Alignment = taCenter
        Title.Caption = #51204#44208#44428#51088
        Title.Font.Charset = DEFAULT_CHARSET
        Title.Font.Color = clWindowText
        Title.Font.Height = -13
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = []
        Width = 137
        Visible = True
      end
      item
        Alignment = taCenter
        Expanded = False
        FieldName = 'RPRT_STEP'
        Title.Alignment = taCenter
        Title.Caption = #48372#44256#45800#44228
        Title.Font.Charset = DEFAULT_CHARSET
        Title.Font.Color = clWindowText
        Title.Font.Height = -13
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = []
        Width = 68
        Visible = True
      end>
  end
  object bbt_exit: TBitBtn
    Left = 586
    Top = 390
    Width = 115
    Height = 30
    Cursor = crHandPoint
    Caption = #51333#47308'(&X)'
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = #44404#47548#52404
    Font.Style = []
    ParentFont = False
    TabOrder = 1
    OnClick = bbt_exitClick
    Glyph.Data = {
      6E040000424D6E04000000000000360000002800000013000000120000000100
      1800000000003804000000000000000000000000000000000000BFBFBFBFBFBF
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
  object bbt_save: TBitBtn
    Left = 324
    Top = 391
    Width = 83
    Height = 30
    Cursor = crHandPoint
    Hint = #49888#44508'/'#49688#51221#54620' '#45236#50857#51012' '#51200#51109#54633#45768#45796'.'
    Caption = #51200#51109'(&S)'
    ParentShowHint = False
    ShowHint = True
    TabOrder = 2
    OnClick = bbt_saveClick
    Glyph.Data = {
      76010000424D7601000000000000760000002800000020000000100000000100
      0400000000000001000000000000000000001000000010000000000000000000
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
  object BitBtnNew: TBitBtn
    Left = 237
    Top = 391
    Width = 83
    Height = 30
    Hint = #49688#51221#54620' '#45236#50857#51012' '#51200#51109#54633#45768#45796'.'
    Caption = #52628#44032'(&I)'
    ParentShowHint = False
    ShowHint = True
    TabOrder = 3
    OnClick = BitBtnNewClick
    Glyph.Data = {
      76010000424D7601000000000000760000002800000020000000100000000100
      0400000000000001000000000000000000001000000010000000000000000000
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
  object GroupBox2: TGroupBox
    Left = 0
    Top = 273
    Width = 714
    Height = 113
    TabOrder = 4
    object Label1: TLabel
      Left = 32
      Top = 24
      Width = 66
      Height = 15
      AutoSize = False
      Caption = #44228#51221#44284#47785
    end
    object Label2: TLabel
      Left = 327
      Top = 22
      Width = 94
      Height = 15
      AutoSize = False
      Caption = #50696#49328#44228#51221#44284#47785
    end
    object Label9: TLabel
      Left = 32
      Top = 60
      Width = 66
      Height = 13
      AutoSize = False
      Caption = #51204#44208#44428#51088
    end
    object Label11: TLabel
      Left = 337
      Top = 61
      Width = 70
      Height = 15
      Alignment = taCenter
      AutoSize = False
      Caption = #52572#49548#44552#50529
    end
    object Label3: TLabel
      Left = 344
      Top = 83
      Width = 56
      Height = 13
      AutoSize = False
      Caption = #48372#44256#45800#44228
    end
    object sp_search: TSpeedButton
      Left = 174
      Top = 56
      Width = 24
      Height = 22
      Flat = True
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000130B0000130B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
        33033333333333333F7F3333333333333000333333333333F777333333333333
        000333333333333F777333333333333000333333333333F77733333333333300
        033333333FFF3F777333333700073B703333333F7773F77733333307777700B3
        33333377333777733333307F8F8F7033333337F333F337F3333377F8F9F8F773
        3333373337F3373F3333078F898F870333337F33F7FFF37F333307F99999F703
        33337F377777337F3333078F898F8703333373F337F33373333377F8F9F8F773
        333337F3373337F33333307F8F8F70333333373FF333F7333333330777770333
        333333773FF77333333333370007333333333333777333333333}
      NumGlyphs = 2
      OnClick = sp_searchClick
    end
    object DBEdit4: TDBEdit
      Left = 500
      Top = 19
      Width = 158
      Height = 20
      Color = 14149610
      ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
      TabOrder = 2
    end
    object DBEdit1: TDBEdit
      Tag = 1
      Left = 103
      Top = 19
      Width = 70
      Height = 20
      DataField = 'ACCT'
      ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
      TabOrder = 0
      OnKeyPress = DBEdit1KeyPress
    end
    object CheckBox2: TCheckBox
      Left = 205
      Top = 81
      Width = 108
      Height = 17
      Caption = #51665#54665#53685#51228#50668#48512
      TabOrder = 6
      OnClick = CheckBox2Click
      OnKeyPress = DBEdit1KeyPress
    end
    object DBEdit3: TDBEdit
      Tag = 1
      Left = 421
      Top = 19
      Width = 80
      Height = 20
      DataField = 'BUG_ACCT'
      ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
      TabOrder = 1
      OnKeyPress = DBEdit1KeyPress
    end
    object DBEdit7: TDBEdit
      Left = 421
      Top = 56
      Width = 173
      Height = 20
      DataField = 'MIN_MONY'
      ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
      MaxLength = 16
      TabOrder = 4
      OnKeyPress = DBEdit1KeyPress
    end
    object DBEdit8: TDBEdit
      Tag = 8
      Left = 103
      Top = 56
      Width = 70
      Height = 20
      DataField = 'APPR_USR'
      ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
      TabOrder = 3
      OnDblClick = DBEdit8DblClick
      OnEnter = DBEdit8Enter
      OnKeyPress = DBEdit8KeyPress
    end
    object DBEdit9: TDBEdit
      Tag = 2
      Left = 421
      Top = 77
      Width = 68
      Height = 20
      DataField = 'RPRT_STEP'
      ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
      TabOrder = 7
      OnKeyPress = DBEdit1KeyPress
    end
    object CheckBox1: TCheckBox
      Left = 54
      Top = 82
      Width = 108
      Height = 17
      Caption = #51204#50857#53685#51228#50668#48512
      TabOrder = 5
      OnClick = CheckBox1Click
      OnKeyPress = DBEdit1KeyPress
    end
    object DBEdit5: TDBEdit
      Tag = 5
      Left = 199
      Top = 57
      Width = 138
      Height = 20
      DataField = 'EMPKNM'
      Enabled = False
      ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
      MaxLength = 16
      TabOrder = 8
      OnEnter = DBEdit5Enter
      OnKeyPress = DBEdit8KeyPress
    end
    object DBLookupComboBox1: TDBLookupComboBox
      Left = 174
      Top = 19
      Width = 149
      Height = 20
      DataField = 'luACCT_NM'
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 9
    end
  end
  object bbt_RowDel: TBitBtn
    Left = 410
    Top = 391
    Width = 83
    Height = 30
    Hint = #49440#53469#54620' '#54665#51012' '#49325#51228#54633#45768#45796'.'
    Caption = #49325#51228'(&D)'
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clWindowText
    Font.Height = -12
    Font.Name = #44404#47548#52404
    Font.Style = []
    ParentFont = False
    ParentShowHint = False
    ShowHint = True
    TabOrder = 5
    OnClick = bbt_RowDelClick
    Glyph.Data = {
      76010000424D7601000000000000760000002800000020000000100000000100
      0400000000000001000000000000000000001000000010000000000000000000
      800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
      FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
      333333333333333333FF33333333333330003333333333333777333333333333
      300033FFFFFF3333377739999993333333333777777F3333333F399999933333
      3300377777733333337733333333333333003333333333333377333333333333
      3333333333333333333F333333333333330033333F33333333773333C3333333
      330033337F3333333377333CC3333333333333F77FFFFFFF3FF33CCCCCCCCCC3
      993337777777777F77F33CCCCCCCCCC399333777777777737733333CC3333333
      333333377F33333333FF3333C333333330003333733333333777333333333333
      3000333333333333377733333333333333333333333333333333}
    NumGlyphs = 2
  end
  object DS: TDataSource
    DataSet = CDSet
    OnDataChange = DSDataChange
    Left = 561
    Top = 67
  end
  object CDSet: TADOQuery
    Connection = GC7DMS.ADOConnection1
    Parameters = <>
    Left = 520
    Top = 72
    object CDSetluACCT_NM: TStringField
      FieldKind = fkLookup
      FieldName = 'luACCT_NM'
      LookupKeyFields = 'ACCT_CD'
      LookupResultField = 'ACCT_NM'
      KeyFields = 'ACCT'
      Lookup = True
    end
    object CDSetACCT: TStringField
      DisplayWidth = 9
      FieldName = 'ACCT'
      Size = 9
    end
    object CDSetBUG_ACCT: TStringField
      FieldName = 'BUG_ACCT'
      Size = 9
    end
    object CDSetREG_USR: TStringField
      FieldName = 'REG_USR'
      Size = 5
    end
    object CDSetREGDTE: TStringField
      FieldName = 'REGDTE'
      EditMask = '9999'#45380'99'#50900'99'#51068';0;_'
      Size = 10
    end
    object CDSetTRANS_CTRL_YN: TStringField
      FieldName = 'TRANS_CTRL_YN'
      Size = 1
    end
    object CDSetLIMIT_YN: TStringField
      FieldName = 'LIMIT_YN'
      Size = 1
    end
    object CDSetMIN_MONY: TFloatField
      FieldName = 'MIN_MONY'
      DisplayFormat = '#,##0'
      EditFormat = '0'
    end
    object CDSetAPPR_USR: TStringField
      FieldName = 'APPR_USR'
      Size = 5
    end
    object CDSetRPRT_STEP: TStringField
      FieldName = 'RPRT_STEP'
      Size = 1
    end
    object CDSetRECORD_TYPE: TStringField
      FieldName = 'RECORD_TYPE'
      Size = 1
    end
    object CDSetEMPKNM: TStringField
      FieldName = 'EMPKNM'
    end
  end
end
