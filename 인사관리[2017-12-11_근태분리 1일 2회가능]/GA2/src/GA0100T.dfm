object GA0100S: TGA0100S
  Left = 114
  Top = 60
  BorderStyle = bsSingle
  Caption = 'GA0100S '#51649#51333#51649#44553#53076#46300#44288#47532
  ClientHeight = 506
  ClientWidth = 855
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
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object GroupBox1: TGroupBox
    Left = -1
    Top = -5
    Width = 290
    Height = 513
    Caption = #51649#51333#44396#48516
    Color = clSilver
    ParentColor = False
    TabOrder = 0
    object DBGridEH1: TDBGridEH
      Left = 2
      Top = 24
      Width = 283
      Height = 488
      DataSource = DS1
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
      ParentFont = False
      ReadOnly = True
      TabOrder = 0
      TitleFont.Charset = HANGEUL_CHARSET
      TitleFont.Color = clNavy
      TitleFont.Height = -13
      TitleFont.Name = #44404#47548#52404
      TitleFont.Style = [fsBold]
      FooterRowCount = 0
      FrozenCols = 0
      TitleHeight = 0
      TitleLines = 0
      RowsHeight = 0
      RowLines = 0
      DrawMemoText = False
      Columns = <
        item
          FieldName = 'CCD'
          Title.Alignment = taCenter
          Title.Caption = #51649#51333#53076#46300
          Title.TitleButton = True
          Title.SortMarker = smNoneEh
          Title.EndEllipsis = False
          Width = 61
          AlwaysShowEditButton = False
          EndEllipsis = False
          DropDownWidth = 0
          AutoDropDown = False
        end
        item
          FieldName = 'CODNAME'
          Title.Alignment = taCenter
          Title.Caption = #51649#51333#47749
          Title.TitleButton = True
          Title.SortMarker = smNoneEh
          Title.EndEllipsis = False
          Width = 182
          AlwaysShowEditButton = False
          EndEllipsis = False
          DropDownWidth = 0
          AutoDropDown = False
        end>
    end
  end
  object GroupBox2: TGroupBox
    Left = 289
    Top = -6
    Width = 565
    Height = 512
    Caption = #51649#44553#44396#48516
    TabOrder = 1
    object Label1: TLabel
      Left = 316
      Top = 11
      Width = 126
      Height = 19
      Caption = #51204#52404#51649#44553#53076#46300
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -19
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label2: TLabel
      Left = 318
      Top = 31
      Width = 245
      Height = 13
      Caption = #45908#48660#53364#47533#54616#47732' '#54644#45817' '#51649#44553#50640' '#52628#44032#46121#45768#45796
      Font.Charset = HANGEUL_CHARSET
      Font.Color = 8388672
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object DBGridEH2: TDBGridEH
      Left = 3
      Top = 50
      Width = 316
      Height = 421
      DataSource = DS2
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
      ParentFont = False
      TabOrder = 0
      TitleFont.Charset = HANGEUL_CHARSET
      TitleFont.Color = clNavy
      TitleFont.Height = -13
      TitleFont.Name = #44404#47548#52404
      TitleFont.Style = [fsBold]
      FooterRowCount = 0
      FrozenCols = 0
      TitleHeight = 0
      TitleLines = 0
      RowsHeight = 0
      RowLines = 0
      DrawMemoText = False
      Columns = <
        item
          FieldName = 'POSRK_CD'
          Title.Alignment = taCenter
          Title.Caption = #51649#44553#53076#46300
          Title.TitleButton = False
          Title.SortMarker = smNoneEh
          Title.EndEllipsis = False
          Width = 62
          AlwaysShowEditButton = False
          EndEllipsis = False
          DropDownWidth = 0
          AutoDropDown = False
        end
        item
          FieldName = 'NM'
          Title.Alignment = taCenter
          Title.Caption = #51649#44553#47749
          Title.TitleButton = False
          Title.SortMarker = smNoneEh
          Title.EndEllipsis = False
          Width = 218
          AlwaysShowEditButton = False
          EndEllipsis = False
          DropDownWidth = 0
          AutoDropDown = False
        end>
    end
    object bbt_delete: TBitBtn
      Left = 163
      Top = 475
      Width = 75
      Height = 25
      Caption = #49325#51228'(&D)'
      TabOrder = 1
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
    object DBGrid1: TDBGrid
      Left = 320
      Top = 46
      Width = 241
      Height = 462
      DataSource = GADMCOS.DS007
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
      ParentFont = False
      ReadOnly = True
      TabOrder = 2
      TitleFont.Charset = HANGEUL_CHARSET
      TitleFont.Color = clNavy
      TitleFont.Height = -13
      TitleFont.Name = #44404#47548#52404
      TitleFont.Style = [fsBold]
      OnDblClick = DBGrid1DblClick
      Columns = <
        item
          Expanded = False
          FieldName = 'CCD'
          Title.Alignment = taCenter
          Title.Caption = #51649#44553#53076#46300
          Width = 71
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'CODNAME'
          Title.Alignment = taCenter
          Title.Caption = #51649#44553#47749
          Width = 134
          Visible = True
        end>
    end
    object DBEditCCD: TDBEdit
      Left = 3
      Top = 25
      Width = 49
      Height = 24
      Color = clSilver
      DataField = 'CCD'
      DataSource = DS1
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      ReadOnly = True
      TabOrder = 3
    end
    object DBEditCODNAME: TDBEdit
      Left = 53
      Top = 25
      Width = 217
      Height = 24
      Color = clSilver
      DataField = 'CODNAME'
      DataSource = DS1
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      ReadOnly = True
      TabOrder = 4
    end
    object bbt_close: TBitBtn
      Left = 241
      Top = 475
      Width = 75
      Height = 25
      Caption = #51333#47308'(&X)'
      TabOrder = 5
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
  end
  object DBLCBox005: TDBLookupComboBox
    Left = 40
    Top = 483
    Width = 233
    Height = 21
    ImeName = #54620#44397#50612'('#54620#44544')'
    KeyField = 'CCD'
    ListField = 'CODNAME'
    ListSource = GADMCOS.DS005
    TabOrder = 2
    OnClick = DBLCBox005Click
    OnExit = DBLCBox005Click
  end
  object DBLCBox0507: TDBLookupComboBox
    Left = 286
    Top = 483
    Width = 345
    Height = 21
    ImeName = #54620#44397#50612'('#54620#44544')'
    KeyField = 'POSRK_CD'
    ListField = 'NM'
    ListSource = GADMCOS.DS0507
    TabOrder = 3
  end
  object Panel5: TPanel
    Left = 0
    Top = 0
    Width = 83
    Height = 19
    BevelOuter = bvNone
    Caption = #51649#51333' '#44396#48516
    Color = clNavy
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clWhite
    Font.Height = -13
    Font.Name = #44404#47548#52404
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 4
  end
  object Panel1: TPanel
    Left = 290
    Top = -1
    Width = 83
    Height = 19
    BevelOuter = bvNone
    Caption = #51649#44553' '#44396#48516
    Color = clNavy
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clWhite
    Font.Height = -13
    Font.Name = #44404#47548#52404
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 5
  end
  object DS1: TDataSource
    AutoEdit = False
    DataSet = CDSet1
    OnDataChange = DS1DataChange
    Left = 121
    Top = 210
  end
  object DS2: TDataSource
    DataSet = CDSet2
    Left = 366
    Top = 208
  end
  object CDSet1: TADOQuery
    Connection = GADMCOS.ADOConn
    Parameters = <>
    SQL.Strings = (
      'SELECT '
      '    CCD, '
      '    CODEGUBN, '
      '    CODNAME, '
      '    ETC'
      'FROM CCCODEST'
      'WHERE CODEGUBN = '#39'005'#39
      'AND SUBSTRING(CCD,1,1) <> '#39'Z'#39
      'ORDER BY SORT, CCD')
    Left = 121
    Top = 176
    object CDSet1CCD: TStringField
      FieldName = 'CCD'
    end
    object CDSet1CODEGUBN: TStringField
      FieldName = 'CODEGUBN'
    end
    object CDSet1CODNAME: TStringField
      FieldName = 'CODNAME'
    end
    object CDSet1ETC: TStringField
      FieldName = 'ETC'
    end
  end
  object CDSet2: TADOQuery
    Connection = GADMCOS.ADOConn
    Parameters = <>
    Left = 366
    Top = 176
    object CDSet2JOBTYPE_CD: TStringField
      FieldName = 'JOBTYPE_CD'
      KeyFields = 'JOBTYPE_CD'
    end
    object CDSet2POSRK_CD: TStringField
      FieldName = 'POSRK_CD'
      KeyFields = 'POSRK_CD'
    end
    object CDSet2NM: TStringField
      FieldName = 'NM'
    end
  end
end
