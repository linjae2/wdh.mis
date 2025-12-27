object GC1111S: TGC1111S
  Left = 60
  Top = 82
  BorderStyle = bsSingle
  Caption = 'GC1111S  '#49688#51077#44552' '#48120#54869#51064' '#45236#50669
  ClientHeight = 600
  ClientWidth = 980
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
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object DBGrid: TDBGrid
    Left = 0
    Top = 41
    Width = 980
    Height = 477
    Align = alClient
    DataSource = DS1
    ImeName = #54620#44397#50612'('#54620#44544')'
    Options = [dgEditing, dgAlwaysShowEditor, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit]
    TabOrder = 0
    TitleFont.Charset = HANGEUL_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -13
    TitleFont.Name = #44404#47548#52404
    TitleFont.Style = []
    OnColEnter = DBGridColEnter
    OnColExit = DBGridColExit
    OnDrawColumnCell = DBGridDrawColumnCell
    OnDblClick = DBGridDblClick
    OnKeyPress = DBGridKeyPress
    Columns = <
      item
        Color = 14342874
        Expanded = False
        FieldName = 'CaSeqNo'
        ReadOnly = True
        Title.Alignment = taCenter
        Width = 36
        Visible = True
      end
      item
        Alignment = taCenter
        Color = clWhite
        Expanded = False
        FieldName = 'IDTE'
        Title.Alignment = taCenter
        Title.Caption = #51077#44552#51068#51088
        Width = 107
        Visible = True
      end
      item
        Color = clWhite
        Expanded = False
        FieldName = 'INNAME'
        Title.Alignment = taCenter
        Title.Caption = #51077#44552#52376
        Width = 158
        Visible = True
      end
      item
        Color = clWhite
        Expanded = False
        FieldName = 'MONY'
        Title.Alignment = taCenter
        Title.Caption = #44552#50529
        Width = 130
        Visible = True
      end
      item
        Color = clWhite
        Expanded = False
        FieldName = 'LuBNK_CD'
        Title.Alignment = taCenter
        Width = 149
        Visible = True
      end
      item
        Color = clWhite
        Expanded = False
        FieldName = 'ACCNO'
        Title.Alignment = taCenter
        Title.Caption = #44228#51340#48264#54840
        Width = 160
        Visible = True
      end
      item
        Alignment = taCenter
        Color = clWhite
        Expanded = False
        FieldName = 'CONF_DTE'
        Title.Alignment = taCenter
        Title.Caption = #54869#51064#51068#51088
        Width = 78
        Visible = True
      end
      item
        Color = clWhite
        Expanded = False
        FieldName = 'Lu_DEPT'
        Title.Alignment = taCenter
        Title.Caption = #54869#51064#48512#49436
        Width = 121
        Visible = True
      end>
  end
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 980
    Height = 41
    Align = alTop
    TabOrder = 1
    object Label1: TLabel
      Left = 440
      Top = 12
      Width = 56
      Height = 13
      Caption = #51077#44552#51068#51088
    end
    object Label2: TLabel
      Left = 592
      Top = 13
      Width = 21
      Height = 13
      Caption = ' - '
    end
    object DTP1: TDateTimePicker
      Left = 501
      Top = 9
      Width = 98
      Height = 21
      Date = 36173.569006481480000000
      Time = 36173.569006481480000000
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 0
    end
    object DTP2: TDateTimePicker
      Left = 609
      Top = 9
      Width = 98
      Height = 21
      Date = 36173.569006481480000000
      Time = 36173.569006481480000000
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 1
    end
    object BitBtnSel: TBitBtn
      Left = 887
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
      TabOrder = 2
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
    object rg_ConfYn: TRadioGroup
      Left = 51
      Top = 2
      Width = 269
      Height = 31
      Columns = 2
      ItemIndex = 0
      Items.Strings = (
        #44032#49688#44552#45236#50669
        #51068#48152#48120#54869#51064#45236#50669)
      TabOrder = 3
      OnClick = BitBtnSelClick
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 559
    Width = 980
    Height = 41
    Align = alBottom
    TabOrder = 2
    object BitBtn1: TBitBtn
      Left = 801
      Top = 6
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
    object BitBtnEnd: TBitBtn
      Left = 887
      Top = 6
      Width = 85
      Height = 30
      Hint = #51089#50629#51012' '#51333#47308#54633#45768#45796'.'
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
    object BitBtnDel: TBitBtn
      Left = 715
      Top = 6
      Width = 85
      Height = 30
      Hint = #49688#51221#54620' '#45236#50857#51012' '#51200#51109#54633#45768#45796'.'
      Caption = #49325#51228'(&D)'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 2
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
    object BitBtnNew: TBitBtn
      Left = 629
      Top = 6
      Width = 85
      Height = 30
      Hint = #49688#51221#54620' '#45236#50857#51012' '#51200#51109#54633#45768#45796'.'
      Caption = #52628#44032'(&I)'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 3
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
  end
  object Panel3: TPanel
    Left = 0
    Top = 518
    Width = 980
    Height = 41
    Align = alBottom
    TabOrder = 3
    object Label3: TLabel
      Left = 336
      Top = 13
      Width = 56
      Height = 13
      Caption = #44032#49688#44552#50529
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label4: TLabel
      Left = 548
      Top = 13
      Width = 84
      Height = 13
      Caption = #51068#48152#48120#54869#51064#50529
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label6: TLabel
      Left = 784
      Top = 13
      Width = 56
      Height = 13
      Caption = #54633'    '#44228
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label5: TLabel
      Left = 13
      Top = 13
      Width = 56
      Height = 13
      Caption = #51077#44552#51068#51088
    end
    object pnl_GaMony: TPanel
      Left = 395
      Top = 9
      Width = 130
      Height = 21
      Alignment = taRightJustify
      BevelOuter = bvLowered
      Color = 14342874
      TabOrder = 0
    end
    object pnl_PerMony: TPanel
      Left = 636
      Top = 9
      Width = 130
      Height = 21
      Alignment = taRightJustify
      BevelOuter = bvLowered
      Color = 14342874
      TabOrder = 1
    end
    object pnl_NotMony: TPanel
      Left = 843
      Top = 9
      Width = 130
      Height = 21
      Alignment = taRightJustify
      BevelOuter = bvLowered
      Color = 14342874
      TabOrder = 2
    end
    object dtpDate: TDateTimePicker
      Left = 74
      Top = 10
      Width = 105
      Height = 21
      Date = 36173.569006481480000000
      Time = 36173.569006481480000000
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 3
    end
  end
  object cboACCNO: TComboBox
    Left = 597
    Top = 59
    Width = 165
    Height = 21
    Color = clWhite
    DropDownCount = 12
    ImeName = #54620#44397#50612'('#54620#44544')'
    ItemHeight = 13
    Sorted = True
    TabOrder = 4
    Visible = False
    OnChange = cboACCNOClick
    OnClick = cboACCNOClick
    OnKeyPress = cboACCNOKeyPress
  end
  object DS1: TDataSource
    DataSet = CDSet1
    OnDataChange = DS1DataChange
    Left = 48
    Top = 120
  end
  object CDSet1: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    AfterEdit = CDSet1AfterEdit
    BeforePost = CDSet1BeforePost
    AfterPost = CDSet1AfterPost
    OnCalcFields = CDSet1CalcFields
    OnNewRecord = CDSet1NewRecord
    Parameters = <>
    SQL.Strings = (
      'select '#9'IDTE'#9','
      #9#9'SEQNO'#9','
      ' '#9#9'ACCNO'#9','
      ' '#9#9'MONY'#9','
      ' '#9#9'INNAME'#9','
      ' '#9#9'IN_BNK'#9','
      ' '#9#9'FIS_DTE'#9','
      ' '#9#9'CONF_DTE,'
      ' '#9#9'CONF_YN,'
      ' '#9#9'CONF_DEPT,'
      '                        SLP_NO,'
      #9#9'REG_USR, '
      '                        '#39' '#39' FLAG'
      '   from GCSLNFIT'
      '  where IDTE between '#39'0'#39' and '#39'9'#39
      '    and CONF_YN like  '#39'%'#39
      '    and SEQNO > 0')
    Left = 16
    Top = 120
    object CDSet1Lu_DEPT: TStringField
      FieldKind = fkLookup
      FieldName = 'Lu_DEPT'
      LookupDataSet = GCCmnDMS.CDSetCU
      LookupKeyFields = 'DEPT_CD'
      LookupResultField = 'DEPT_NM'
      KeyFields = 'CONF_DEPT'
      LookupCache = True
      Size = 50
      Lookup = True
    end
    object CDSet1LuBNK_CD: TStringField
      DisplayLabel = #51077#44552#51008#54665
      FieldKind = fkLookup
      FieldName = 'LuBNK_CD'
      LookupDataSet = GCCmnDMS.CDSet08
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'IN_BNK'
      LookupCache = True
      Lookup = True
    end
    object CDSet1CaSeqNo: TIntegerField
      DisplayLabel = #48264#54840
      FieldKind = fkCalculated
      FieldName = 'CaSeqNo'
      Calculated = True
    end
    object CDSet1IDTE: TStringField
      FieldName = 'IDTE'
      EditMask = '9999-99-99;0;'
      Size = 10
    end
    object CDSet1SEQNO: TIntegerField
      FieldName = 'SEQNO'
    end
    object CDSet1ACCNO: TStringField
      FieldName = 'ACCNO'
      Size = 22
    end
    object CDSet1MONY: TBCDField
      FieldName = 'MONY'
      DisplayFormat = '###,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1INNAME: TStringField
      FieldName = 'INNAME'
    end
    object CDSet1IN_BNK: TStringField
      FieldName = 'IN_BNK'
      Size = 2
    end
    object CDSet1FIS_DTE: TStringField
      FieldName = 'FIS_DTE'
      Size = 8
    end
    object CDSet1CONF_DTE: TStringField
      FieldName = 'CONF_DTE'
      EditMask = '9999-99-99;0;'
      Size = 10
    end
    object CDSet1CONF_YN: TStringField
      FieldName = 'CONF_YN'
      Size = 1
    end
    object CDSet1CONF_DEPT: TStringField
      FieldName = 'CONF_DEPT'
      Size = 5
    end
    object CDSet1REG_USR: TStringField
      FieldName = 'REG_USR'
      Size = 5
    end
    object CDSet1FLAG: TStringField
      FieldName = 'FLAG'
      Size = 1
    end
    object CDSet1SLP_NO: TStringField
      FieldName = 'SLP_NO'
      Size = 13
    end
  end
  object CDSet_Sum: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    Parameters = <
      item
        Name = 'iIDTE1'
        Size = -1
        Value = Null
      end
      item
        Name = 'iIDTE2'
        Size = -1
        Value = Null
      end>
    SQL.Strings = (
      'select  SUM(CASE CONF_YN WHEN 0 THEN MONY ELSE 0 END) GA_MONY,'
      '      '#9' SUM(CASE CONF_YN WHEN 1 THEN MONY ELSE 0 END) PER_MONY,'
      '      '#9' SUM(MONY) NOT_MONY'
      '   from GCSLNFIT'
      '  where IDTE BETWEEN :iIDTE1 and :iIDTE2'
      '    and CONF_DTE IS NULL')
    Left = 16
    Top = 152
  end
  object CDSetACCNO: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    CursorType = ctStatic
    Parameters = <
      item
        Name = 'iBNK_CD'
        Size = -1
        Value = Null
      end>
    SQL.Strings = (
      'select  distinct ACCNO,  BNK_CD'
      '   from GCMSVMBT'
      ' where BNK_CD like :iBNK_CD +  '#39'%'#39)
    Left = 16
    Top = 184
  end
end
