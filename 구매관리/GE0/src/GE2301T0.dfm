object GE2301S0: TGE2301S0
  Left = 106
  Top = 103
  Width = 889
  Height = 555
  Caption = 'GE2301S0-'#44396#47588#50836#44396' '#48264#54840' '#48324' '#51652#54665#54788#54889' '#51312#54924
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
  OnActivate = FormActivate
  OnClose = FormClose
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object dbgd_A: TDBGrid
    Left = 0
    Top = 189
    Width = 881
    Height = 332
    Align = alClient
    DataSource = DS_A
    ImeName = #54620#44397#50612'('#54620#44544')'
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
    TabOrder = 2
    TitleFont.Charset = HANGEUL_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -13
    TitleFont.Name = #44404#47548#52404
    TitleFont.Style = []
    Visible = False
    Columns = <
      item
        Alignment = taCenter
        Color = clInfoBk
        Expanded = False
        FieldName = 'MTR_NO'
        Title.Alignment = taCenter
        Title.Caption = #47932#54408#53076#46300
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clMaroon
        Title.Font.Height = -13
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = []
        Width = 94
        Visible = True
      end
      item
        Alignment = taCenter
        Color = clInfoBk
        Expanded = False
        FieldName = 'MTR_NM'
        Title.Alignment = taCenter
        Title.Caption = #47932#54408#47749
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clMaroon
        Title.Font.Height = -13
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = []
        Width = 331
        Visible = True
      end
      item
        Alignment = taCenter
        Color = clInfoBk
        Expanded = False
        FieldName = 'SZ'
        Title.Alignment = taCenter
        Title.Caption = #44508#44201
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clMaroon
        Title.Font.Height = -13
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = []
        Width = 156
        Visible = True
      end
      item
        Alignment = taCenter
        Color = clInfoBk
        Expanded = False
        FieldName = 'UNT'
        Title.Alignment = taCenter
        Title.Caption = #45800#50948
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clMaroon
        Title.Font.Height = -13
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = []
        Width = 50
        Visible = True
      end
      item
        Alignment = taCenter
        Color = clInfoBk
        Expanded = False
        FieldName = 'QTY'
        Title.Alignment = taCenter
        Title.Caption = #49688' '#47049
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clMaroon
        Title.Font.Height = -13
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = []
        Width = 121
        Visible = True
      end>
  end
  object dbgd_ND: TDBGrid
    Left = 0
    Top = 189
    Width = 881
    Height = 332
    Align = alClient
    DataSource = DS_ND
    ImeName = #54620#44397#50612'('#54620#44544')'
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
    TabOrder = 3
    TitleFont.Charset = HANGEUL_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -13
    TitleFont.Name = #44404#47548#52404
    TitleFont.Style = []
    Visible = False
    Columns = <
      item
        Alignment = taCenter
        Color = clInfoBk
        Expanded = False
        FieldName = 'MTR_NO'
        Title.Alignment = taCenter
        Title.Caption = #47932#54408#53076#46300
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -13
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = []
        Width = 94
        Visible = True
      end
      item
        Alignment = taCenter
        Color = clInfoBk
        Expanded = False
        FieldName = 'MTR_NM'
        Title.Alignment = taCenter
        Title.Caption = #47932#54408#47749
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -13
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = []
        Width = 331
        Visible = True
      end
      item
        Alignment = taCenter
        Color = clInfoBk
        Expanded = False
        FieldName = 'SZ'
        Title.Alignment = taCenter
        Title.Caption = #44508#44201
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -13
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = []
        Width = 156
        Visible = True
      end
      item
        Alignment = taCenter
        Color = clInfoBk
        Expanded = False
        FieldName = 'UNT'
        Title.Alignment = taCenter
        Title.Caption = #45800#50948
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -13
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = []
        Width = 50
        Visible = True
      end
      item
        Alignment = taCenter
        Color = clInfoBk
        Expanded = False
        FieldName = 'QTY'
        Title.Alignment = taCenter
        Title.Caption = #49688' '#47049
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -13
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = []
        Width = 121
        Visible = True
      end>
  end
  object dbgd_NC: TDBGrid
    Left = 0
    Top = 189
    Width = 881
    Height = 332
    Align = alClient
    DataSource = DS_NC
    ImeName = #54620#44397#50612'('#54620#44544')'
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
    TabOrder = 4
    TitleFont.Charset = HANGEUL_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -13
    TitleFont.Name = #44404#47548#52404
    TitleFont.Style = []
    Visible = False
    Columns = <
      item
        Alignment = taCenter
        Color = clInfoBk
        Expanded = False
        FieldName = 'MTR_NO'
        Title.Alignment = taCenter
        Title.Caption = #47932#54408#53076#46300
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -13
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = []
        Width = 94
        Visible = True
      end
      item
        Alignment = taCenter
        Color = clInfoBk
        Expanded = False
        FieldName = 'MTR_NM'
        Title.Alignment = taCenter
        Title.Caption = #47932#54408#47749
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -13
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = []
        Width = 331
        Visible = True
      end
      item
        Alignment = taCenter
        Color = clInfoBk
        Expanded = False
        FieldName = 'SZ'
        Title.Alignment = taCenter
        Title.Caption = #44508#44201
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -13
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = []
        Width = 156
        Visible = True
      end
      item
        Alignment = taCenter
        Color = clInfoBk
        Expanded = False
        FieldName = 'UNT'
        Title.Alignment = taCenter
        Title.Caption = #45800#50948
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -13
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = []
        Width = 50
        Visible = True
      end
      item
        Alignment = taCenter
        Color = clInfoBk
        Expanded = False
        FieldName = 'QTY'
        Title.Alignment = taCenter
        Title.Caption = #49688' '#47049
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -13
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = []
        Width = 121
        Visible = True
      end>
  end
  object dbgd_M: TDBGrid
    Left = 0
    Top = 189
    Width = 881
    Height = 332
    Align = alClient
    DataSource = DS_M
    ImeName = #54620#44397#50612'('#54620#44544')'
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
    TabOrder = 5
    TitleFont.Charset = HANGEUL_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -13
    TitleFont.Name = #44404#47548#52404
    TitleFont.Style = []
    Visible = False
    Columns = <
      item
        Alignment = taCenter
        Color = clInfoBk
        Expanded = False
        FieldName = 'MTR_NO'
        Title.Alignment = taCenter
        Title.Caption = #47932#54408#53076#46300
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clTeal
        Title.Font.Height = -13
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = []
        Width = 94
        Visible = True
      end
      item
        Alignment = taCenter
        Color = clInfoBk
        Expanded = False
        FieldName = 'MTR_NM'
        Title.Alignment = taCenter
        Title.Caption = #47932#54408#47749
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clTeal
        Title.Font.Height = -13
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = []
        Width = 331
        Visible = True
      end
      item
        Alignment = taCenter
        Color = clInfoBk
        Expanded = False
        FieldName = 'SZ'
        Title.Alignment = taCenter
        Title.Caption = #44508#44201
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clTeal
        Title.Font.Height = -13
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = []
        Width = 156
        Visible = True
      end
      item
        Alignment = taCenter
        Color = clInfoBk
        Expanded = False
        FieldName = 'UNT'
        Title.Alignment = taCenter
        Title.Caption = #45800#50948
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clTeal
        Title.Font.Height = -13
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = []
        Width = 50
        Visible = True
      end
      item
        Alignment = taCenter
        Color = clInfoBk
        Expanded = False
        FieldName = 'QTY'
        Title.Alignment = taCenter
        Title.Caption = #49688' '#47049
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clTeal
        Title.Font.Height = -13
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = []
        Width = 121
        Visible = True
      end>
  end
  object dbgd_L: TDBGrid
    Left = 0
    Top = 189
    Width = 881
    Height = 332
    Align = alClient
    DataSource = DS_L
    ImeName = #54620#44397#50612'('#54620#44544')'
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
    TabOrder = 6
    TitleFont.Charset = HANGEUL_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -13
    TitleFont.Name = #44404#47548#52404
    TitleFont.Style = []
    Visible = False
    Columns = <
      item
        Alignment = taCenter
        Color = clInfoBk
        Expanded = False
        FieldName = 'MTR_NO'
        Title.Alignment = taCenter
        Title.Caption = #47932#54408#53076#46300
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clGreen
        Title.Font.Height = -13
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = []
        Width = 94
        Visible = True
      end
      item
        Alignment = taCenter
        Color = clInfoBk
        Expanded = False
        FieldName = 'MTR_NM'
        Title.Alignment = taCenter
        Title.Caption = #47932#54408#47749
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clGreen
        Title.Font.Height = -13
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = []
        Width = 331
        Visible = True
      end
      item
        Alignment = taCenter
        Color = clInfoBk
        Expanded = False
        FieldName = 'SZ'
        Title.Alignment = taCenter
        Title.Caption = #44508#44201
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clGreen
        Title.Font.Height = -13
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = []
        Width = 156
        Visible = True
      end
      item
        Alignment = taCenter
        Color = clInfoBk
        Expanded = False
        FieldName = 'UNT'
        Title.Alignment = taCenter
        Title.Caption = #45800#50948
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clGreen
        Title.Font.Height = -13
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = []
        Width = 50
        Visible = True
      end
      item
        Alignment = taCenter
        Color = clInfoBk
        Expanded = False
        FieldName = 'QTY'
        Title.Alignment = taCenter
        Title.Caption = #49688' '#47049
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clGreen
        Title.Font.Height = -13
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = []
        Width = 121
        Visible = True
      end>
  end
  object dbgd_K: TDBGrid
    Left = 0
    Top = 189
    Width = 881
    Height = 332
    Align = alClient
    DataSource = DS_K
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
        Alignment = taCenter
        Color = clInfoBk
        Expanded = False
        FieldName = 'MTR_NO'
        Title.Alignment = taCenter
        Title.Caption = #47932#54408#53076#46300
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clPurple
        Title.Font.Height = -13
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = []
        Width = 94
        Visible = True
      end
      item
        Alignment = taCenter
        Color = clInfoBk
        Expanded = False
        FieldName = 'MTR_NM'
        Title.Alignment = taCenter
        Title.Caption = #47932#54408#47749
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clPurple
        Title.Font.Height = -13
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = []
        Width = 331
        Visible = True
      end
      item
        Alignment = taCenter
        Color = clInfoBk
        Expanded = False
        FieldName = 'SZ'
        Title.Alignment = taCenter
        Title.Caption = #44508#44201
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clPurple
        Title.Font.Height = -13
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = []
        Width = 156
        Visible = True
      end
      item
        Alignment = taCenter
        Color = clInfoBk
        Expanded = False
        FieldName = 'UNT'
        Title.Alignment = taCenter
        Title.Caption = #45800#50948
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clPurple
        Title.Font.Height = -13
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = []
        Width = 50
        Visible = True
      end
      item
        Alignment = taCenter
        Color = clInfoBk
        Expanded = False
        FieldName = 'QTY'
        Title.Alignment = taCenter
        Title.Caption = #49688' '#47049
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clPurple
        Title.Font.Height = -13
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = []
        Width = 121
        Visible = True
      end>
  end
  object Panel2: TPanel
    Left = 0
    Top = 0
    Width = 881
    Height = 189
    Align = alTop
    BevelInner = bvLowered
    TabOrder = 0
    object Label23: TLabel
      Left = 47
      Top = 127
      Width = 90
      Height = 13
      Alignment = taRightJustify
      AutoSize = False
      Caption = #44396#47588#50836#44396#48264#54840
      Color = clBtnFace
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clPurple
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentColor = False
      ParentFont = False
    end
    object Label24: TLabel
      Left = 610
      Top = 159
      Width = 90
      Height = 13
      Alignment = taRightJustify
      AutoSize = False
      Caption = #51077' '#44256' '#48264' '#54840
      Color = clBtnFace
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clMaroon
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentColor = False
      ParentFont = False
    end
    object Label25: TLabel
      Left = 336
      Top = 159
      Width = 90
      Height = 13
      Alignment = taRightJustify
      AutoSize = False
      Caption = #44228' '#50557' '#48264' '#54840
      Color = clBtnFace
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentColor = False
      ParentFont = False
    end
    object Label26: TLabel
      Left = 610
      Top = 127
      Width = 90
      Height = 13
      Alignment = taRightJustify
      AutoSize = False
      Caption = #54408' '#51032' '#48264' '#54840
      Color = clBtnFace
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clTeal
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentColor = False
      ParentFont = False
    end
    object Label27: TLabel
      Left = 336
      Top = 127
      Width = 90
      Height = 13
      Alignment = taRightJustify
      AutoSize = False
      Caption = #51217' '#49688' '#48264' '#54840
      Color = clBtnFace
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clGreen
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentColor = False
      ParentFont = False
    end
    object Label28: TLabel
      Left = 303
      Top = 127
      Width = 28
      Height = 13
      Caption = '--->'
    end
    object Label29: TLabel
      Left = 583
      Top = 127
      Width = 28
      Height = 13
      Caption = '--->'
    end
    object Label30: TLabel
      Left = 304
      Top = 159
      Width = 28
      Height = 13
      Caption = '--->'
    end
    object Label31: TLabel
      Left = 583
      Top = 159
      Width = 28
      Height = 13
      Caption = '--->'
    end
    object Label3: TLabel
      Left = 46
      Top = 159
      Width = 90
      Height = 13
      Alignment = taRightJustify
      AutoSize = False
      Caption = #51077' '#52272' '#48264' '#54840
      Color = clBtnFace
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clFuchsia
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentColor = False
      ParentFont = False
    end
    object Panel1: TPanel
      Left = 4
      Top = 2
      Width = 867
      Height = 111
      BorderStyle = bsSingle
      TabOrder = 0
      object bbt_Exit: TBitBtn
        Left = 762
        Top = 53
        Width = 96
        Height = 46
        Caption = #51333#47308'(&X)'
        TabOrder = 0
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
      object bbt_Query: TBitBtn
        Left = 762
        Top = 7
        Width = 96
        Height = 46
        Caption = #51312#54924'(&F)'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clRed
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        TabOrder = 1
        OnClick = bbt_QueryClick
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
      object gbx_QueryCondition: TGroupBox
        Left = 3
        Top = 3
        Width = 752
        Height = 94
        Color = clBtnFace
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clRed
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentColor = False
        ParentFont = False
        TabOrder = 2
        object Label2: TLabel
          Left = 412
          Top = 68
          Width = 84
          Height = 13
          Caption = #44396#47588#50836#44396#48512#49436
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlue
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          ParentFont = False
        end
        object spb1: TSpeedButton
          Left = 572
          Top = 66
          Width = 21
          Height = 20
          Hint = #48512#49436#51312#54924
          Flat = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlue
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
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
          ParentFont = False
          ParentShowHint = False
          ShowHint = True
          OnClick = spb1Click
        end
        object spbDept1: TSpeedButton
          Left = 520
          Top = 66
          Width = 23
          Height = 21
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
          Visible = False
          OnClick = spbDept1Click
        end
        object gbx_L: TGroupBox
          Left = 304
          Top = 8
          Width = 441
          Height = 52
          TabOrder = 5
          Visible = False
          object Label19: TLabel
            Left = 15
            Top = 22
            Width = 90
            Height = 13
            Alignment = taRightJustify
            AutoSize = False
            Caption = #51217' '#49688' '#48264' '#54840
            Color = clBtnFace
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clGreen
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = []
            ParentColor = False
            ParentFont = False
          end
          object Label20: TLabel
            Left = 129
            Top = 22
            Width = 7
            Height = 13
            Alignment = taRightJustify
            Caption = '-'
            Color = clBtnFace
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clGreen
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = []
            ParentColor = False
            ParentFont = False
          end
          object Label21: TLabel
            Left = 193
            Top = 23
            Width = 7
            Height = 13
            Alignment = taRightJustify
            Caption = '-'
            Color = clBtnFace
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clGreen
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = []
            ParentColor = False
            ParentFont = False
          end
          object Label22: TLabel
            Left = 263
            Top = 23
            Width = 7
            Height = 13
            Alignment = taRightJustify
            Caption = '-'
            Color = clBtnFace
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clGreen
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = []
            ParentColor = False
            ParentFont = False
          end
          object sedYear2: TSpinEdit
            Left = 205
            Top = 18
            Width = 55
            Height = 22
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clGreen
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = []
            MaxValue = 1
            MinValue = 1
            ParentFont = False
            TabOrder = 0
            Value = 1999
          end
          object stxType2: TStaticText
            Left = 112
            Top = 20
            Width = 11
            Height = 16
            AutoSize = False
            BorderStyle = sbsSunken
            Caption = 'L'
            Color = clInfoBk
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clGreen
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = []
            ParentColor = False
            ParentFont = False
            TabOrder = 1
          end
          object stxDept2: TStaticText
            Left = 145
            Top = 18
            Width = 43
            Height = 21
            AutoSize = False
            BorderStyle = sbsSunken
            Color = clInfoBk
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clGreen
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = []
            ParentColor = False
            ParentFont = False
            TabOrder = 2
          end
          object edtNum2: TNumEdit
            Left = 277
            Top = 19
            Width = 42
            Height = 21
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clGreen
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = []
            ImeName = #54620#44397#50612'('#54620#44544')'
            MaxLength = 5
            ParentFont = False
            TabOrder = 3
            Text = '    0'
            ErrorMessage = '[No Text]'
          end
        end
        object gbx_M: TGroupBox
          Left = 304
          Top = 8
          Width = 441
          Height = 52
          TabOrder = 6
          Visible = False
          object Label13: TLabel
            Left = 15
            Top = 22
            Width = 90
            Height = 13
            Alignment = taRightJustify
            AutoSize = False
            Caption = #54408' '#51032' '#48264' '#54840
            Color = clBtnFace
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clTeal
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = []
            ParentColor = False
            ParentFont = False
          end
          object Label14: TLabel
            Left = 129
            Top = 22
            Width = 7
            Height = 13
            Alignment = taRightJustify
            Caption = '-'
            Color = clBtnFace
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clTeal
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = []
            ParentColor = False
            ParentFont = False
          end
          object Label15: TLabel
            Left = 193
            Top = 23
            Width = 7
            Height = 13
            Alignment = taRightJustify
            Caption = '-'
            Color = clBtnFace
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clTeal
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = []
            ParentColor = False
            ParentFont = False
          end
          object Label17: TLabel
            Left = 263
            Top = 23
            Width = 7
            Height = 13
            Alignment = taRightJustify
            Caption = '-'
            Color = clBtnFace
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clTeal
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = []
            ParentColor = False
            ParentFont = False
          end
          object sedYear3: TSpinEdit
            Left = 205
            Top = 18
            Width = 55
            Height = 22
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clTeal
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = []
            MaxValue = 1
            MinValue = 1
            ParentFont = False
            TabOrder = 0
            Value = 1999
          end
          object stxType3: TStaticText
            Left = 112
            Top = 20
            Width = 11
            Height = 16
            AutoSize = False
            BorderStyle = sbsSunken
            Caption = 'M'
            Color = clInfoBk
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clTeal
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = []
            ParentColor = False
            ParentFont = False
            TabOrder = 1
          end
          object stxDept3: TStaticText
            Left = 145
            Top = 18
            Width = 43
            Height = 21
            AutoSize = False
            BorderStyle = sbsSunken
            Color = clInfoBk
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clTeal
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = []
            ParentColor = False
            ParentFont = False
            TabOrder = 2
          end
          object edtNum3: TNumEdit
            Left = 277
            Top = 19
            Width = 42
            Height = 21
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clTeal
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = []
            ImeName = #54620#44397#50612'('#54620#44544')'
            MaxLength = 5
            ParentFont = False
            TabOrder = 3
            Text = '    0'
            ErrorMessage = '[No Text]'
          end
        end
        object gbx_N: TGroupBox
          Left = 304
          Top = 8
          Width = 441
          Height = 52
          TabOrder = 7
          Visible = False
          object Label9: TLabel
            Left = 15
            Top = 22
            Width = 90
            Height = 13
            Alignment = taRightJustify
            AutoSize = False
            Caption = #44228' '#50557' '#48264' '#54840
            Color = clBtnFace
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clNavy
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = []
            ParentColor = False
            ParentFont = False
          end
          object Label10: TLabel
            Left = 129
            Top = 22
            Width = 7
            Height = 13
            Alignment = taRightJustify
            Caption = '-'
            Color = clBtnFace
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clNavy
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = []
            ParentColor = False
            ParentFont = False
          end
          object Label11: TLabel
            Left = 193
            Top = 23
            Width = 7
            Height = 13
            Alignment = taRightJustify
            Caption = '-'
            Color = clBtnFace
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clNavy
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = []
            ParentColor = False
            ParentFont = False
          end
          object Label12: TLabel
            Left = 263
            Top = 23
            Width = 7
            Height = 13
            Alignment = taRightJustify
            Caption = '-'
            Color = clBtnFace
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clNavy
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = []
            ParentColor = False
            ParentFont = False
          end
          object rg2: TRadioGroup
            Left = 325
            Top = 11
            Width = 109
            Height = 31
            Columns = 2
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clFuchsia
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = []
            ItemIndex = 0
            Items.Strings = (
              #51068#48152
              #45800#44032)
            ParentFont = False
            TabOrder = 4
            OnClick = rg2Click
          end
          object sedYear4: TSpinEdit
            Left = 205
            Top = 18
            Width = 55
            Height = 22
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clNavy
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = []
            MaxValue = 1
            MinValue = 1
            ParentFont = False
            TabOrder = 0
            Value = 1999
          end
          object stxType4: TStaticText
            Left = 112
            Top = 20
            Width = 11
            Height = 16
            AutoSize = False
            BorderStyle = sbsSunken
            Caption = 'N'
            Color = clInfoBk
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clNavy
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = []
            ParentColor = False
            ParentFont = False
            TabOrder = 1
          end
          object stxDept4: TStaticText
            Left = 145
            Top = 18
            Width = 43
            Height = 21
            AutoSize = False
            BorderStyle = sbsSunken
            Caption = ' '
            Color = clInfoBk
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clNavy
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = []
            ParentColor = False
            ParentFont = False
            TabOrder = 2
          end
          object edtNum4: TNumEdit
            Left = 277
            Top = 19
            Width = 42
            Height = 21
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clNavy
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = []
            ImeName = #54620#44397#50612'('#54620#44544')'
            MaxLength = 5
            ParentFont = False
            TabOrder = 3
            Text = '    0'
            ErrorMessage = '[No Text]'
          end
        end
        object gbx_A: TGroupBox
          Left = 304
          Top = 8
          Width = 441
          Height = 52
          TabOrder = 8
          Visible = False
          object Label5: TLabel
            Left = 15
            Top = 22
            Width = 90
            Height = 13
            Alignment = taRightJustify
            AutoSize = False
            Caption = #51077' '#44256' '#48264' '#54840
            Color = clBtnFace
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clMaroon
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = []
            ParentColor = False
            ParentFont = False
          end
          object Label6: TLabel
            Left = 129
            Top = 22
            Width = 7
            Height = 13
            Alignment = taRightJustify
            Caption = '-'
            Color = clBtnFace
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clMaroon
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = []
            ParentColor = False
            ParentFont = False
          end
          object Label7: TLabel
            Left = 193
            Top = 23
            Width = 7
            Height = 13
            Alignment = taRightJustify
            Caption = '-'
            Color = clBtnFace
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clMaroon
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = []
            ParentColor = False
            ParentFont = False
          end
          object Label8: TLabel
            Left = 263
            Top = 23
            Width = 7
            Height = 13
            Alignment = taRightJustify
            Caption = '-'
            Color = clBtnFace
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clMaroon
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = []
            ParentColor = False
            ParentFont = False
          end
          object sedYear5: TSpinEdit
            Left = 205
            Top = 18
            Width = 55
            Height = 22
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clMaroon
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = []
            MaxValue = 1
            MinValue = 1
            ParentFont = False
            TabOrder = 0
            Value = 1999
          end
          object stxType5: TStaticText
            Left = 112
            Top = 20
            Width = 11
            Height = 16
            AutoSize = False
            BorderStyle = sbsSunken
            Caption = 'A'
            Color = clInfoBk
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clMaroon
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = []
            ParentColor = False
            ParentFont = False
            TabOrder = 1
          end
          object stxDept5: TStaticText
            Left = 145
            Top = 18
            Width = 43
            Height = 21
            AutoSize = False
            BorderStyle = sbsSunken
            Color = clInfoBk
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clMaroon
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = []
            ParentColor = False
            ParentFont = False
            TabOrder = 2
          end
          object edtNum5: TNumEdit
            Left = 277
            Top = 19
            Width = 42
            Height = 21
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clMaroon
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = []
            ImeName = #54620#44397#50612'('#54620#44544')'
            MaxLength = 5
            ParentFont = False
            TabOrder = 3
            Text = '    0'
            ErrorMessage = '[No Text]'
          end
        end
        object gbx_K: TGroupBox
          Left = 304
          Top = 9
          Width = 441
          Height = 52
          TabOrder = 4
          object Label16: TLabel
            Left = 15
            Top = 22
            Width = 90
            Height = 13
            Alignment = taRightJustify
            AutoSize = False
            Caption = #44396#47588#50836#44396#48264#54840
            Color = clBtnFace
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clPurple
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = []
            ParentColor = False
            ParentFont = False
          end
          object Label18: TLabel
            Left = 129
            Top = 22
            Width = 7
            Height = 13
            Alignment = taRightJustify
            Caption = '-'
            Color = clBtnFace
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clPurple
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = []
            ParentColor = False
            ParentFont = False
          end
          object Label1: TLabel
            Left = 193
            Top = 23
            Width = 7
            Height = 13
            Alignment = taRightJustify
            Caption = '-'
            Color = clBtnFace
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clPurple
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = []
            ParentColor = False
            ParentFont = False
          end
          object Label4: TLabel
            Left = 263
            Top = 23
            Width = 7
            Height = 13
            Alignment = taRightJustify
            Caption = '-'
            Color = clBtnFace
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clPurple
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = []
            ParentColor = False
            ParentFont = False
          end
          object sedYear1: TSpinEdit
            Left = 205
            Top = 18
            Width = 55
            Height = 22
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clPurple
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = []
            MaxValue = 1
            MinValue = 1
            ParentFont = False
            TabOrder = 0
            Value = 1999
          end
          object stxType1: TStaticText
            Left = 112
            Top = 20
            Width = 11
            Height = 16
            AutoSize = False
            BorderStyle = sbsSunken
            Caption = 'K'
            Color = clInfoBk
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clPurple
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = []
            ParentColor = False
            ParentFont = False
            TabOrder = 1
          end
          object edtNum1: TNumEdit
            Left = 277
            Top = 19
            Width = 42
            Height = 21
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clPurple
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = []
            ImeName = #54620#44397#50612'('#54620#44544')'
            MaxLength = 5
            ParentFont = False
            TabOrder = 2
            Text = '    0'
            ErrorMessage = '[No Text]'
          end
          object stxDept1: TEdit
            Left = 137
            Top = 17
            Width = 54
            Height = 21
            CharCase = ecUpperCase
            ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
            TabOrder = 3
            OnChange = stxDept1Change
          end
        end
        object StaticText8: TStaticText
          Left = 346
          Top = 18
          Width = 0
          Height = 15
          AutoSize = False
          Caption = 'StaticText8'
          Color = clInfoBk
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clTeal
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentColor = False
          ParentFont = False
          TabOrder = 0
        end
        object StaticText1: TStaticText
          Left = 346
          Top = 71
          Width = 0
          Height = 15
          AutoSize = False
          Caption = 'StaticText1'
          Color = clInfoBk
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clTeal
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentColor = False
          ParentFont = False
          TabOrder = 1
        end
        object StaticText2: TStaticText
          Left = 346
          Top = 45
          Width = 0
          Height = 15
          AutoSize = False
          Caption = 'StaticText2'
          Color = clInfoBk
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clTeal
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentColor = False
          ParentFont = False
          TabOrder = 2
        end
        object rg1: TRadioGroup
          Left = 8
          Top = 9
          Width = 290
          Height = 76
          Columns = 3
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clBlue
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          ItemIndex = 0
          Items.Strings = (
            #44396#47588#48264#54840
            #51217#49688#48264#54840
            #54408#51032#48264#54840
            #44228#50557#48264#54840
            #51077#44256#48264#54840)
          ParentFont = False
          TabOrder = 3
          OnClick = rg1Click
        end
        object combx_Dept: TComboBox
          Left = 500
          Top = 66
          Width = 69
          Height = 21
          CharCase = ecUpperCase
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlue
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          ImeName = #54620#44397#50612'('#54620#44544')'
          ItemHeight = 13
          MaxLength = 5
          ParentFont = False
          TabOrder = 9
          OnChange = combx_DeptChange
          OnExit = combx_DeptExit
          OnKeyDown = combx_DeptKeyDown
        end
        object stx_DeptNm: TStaticText
          Left = 596
          Top = 65
          Width = 144
          Height = 21
          AutoSize = False
          BorderStyle = sbsSingle
          Color = 13041663
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlue
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          ParentColor = False
          ParentFont = False
          TabOrder = 10
        end
      end
    end
    object ed_K: TEdit
      Left = 142
      Top = 123
      Width = 143
      Height = 21
      Color = clInfoBk
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clPurple
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      TabOrder = 1
    end
    object ed_A: TEdit
      Left = 704
      Top = 155
      Width = 143
      Height = 21
      Color = clInfoBk
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clMaroon
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      TabOrder = 2
    end
    object ed_M: TEdit
      Left = 704
      Top = 123
      Width = 143
      Height = 21
      Color = clInfoBk
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clTeal
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      TabOrder = 3
    end
    object ed_L: TEdit
      Left = 431
      Top = 123
      Width = 143
      Height = 21
      Color = clInfoBk
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clGreen
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      TabOrder = 4
    end
    object ed_N: TEdit
      Left = 431
      Top = 155
      Width = 143
      Height = 21
      Color = clInfoBk
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      TabOrder = 5
    end
    object ed_O: TEdit
      Left = 142
      Top = 155
      Width = 143
      Height = 21
      Color = clInfoBk
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clFuchsia
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      TabOrder = 6
    end
  end
  object DS_K: TDataSource
    DataSet = CDS_K
    Left = 109
    Top = 210
  end
  object DS_L: TDataSource
    DataSet = CDS_L
    Left = 109
    Top = 252
  end
  object DS_M: TDataSource
    DataSet = CDS_M
    Left = 109
    Top = 296
  end
  object DS_NC: TDataSource
    DataSet = CDS_NC
    Left = 109
    Top = 339
  end
  object DS_A: TDataSource
    DataSet = CDS_A
    Left = 107
    Top = 434
  end
  object DS_ND: TDataSource
    DataSet = CDS_ND
    Left = 109
    Top = 387
  end
  object DS_Dept: TDataSource
    DataSet = CDS_Dept
    Left = 356
    Top = 248
  end
  object CDS_K: TADOQuery
    Connection = DM0.ADOConnection1
    LockType = ltReadOnly
    AfterScroll = CDS_KAfterScroll
    Parameters = <>
    Left = 160
    Top = 208
  end
  object CDS_L: TADOQuery
    Connection = DM0.ADOConnection1
    LockType = ltReadOnly
    AfterScroll = CDS_LAfterScroll
    Parameters = <>
    Left = 160
    Top = 256
  end
  object CDS_M: TADOQuery
    Connection = DM0.ADOConnection1
    LockType = ltReadOnly
    AfterScroll = CDS_MAfterScroll
    Parameters = <>
    Left = 160
    Top = 304
  end
  object CDS_NC: TADOQuery
    Connection = DM0.ADOConnection1
    LockType = ltReadOnly
    AfterScroll = CDS_NCAfterScroll
    Parameters = <>
    Left = 160
    Top = 344
  end
  object CDS_ND: TADOQuery
    Connection = DM0.ADOConnection1
    LockType = ltReadOnly
    AfterScroll = CDS_NDAfterScroll
    Parameters = <>
    Left = 160
    Top = 392
  end
  object CDS_A: TADOQuery
    Connection = DM0.ADOConnection1
    LockType = ltReadOnly
    AfterScroll = CDS_AAfterScroll
    Parameters = <>
    Left = 160
    Top = 440
  end
  object CDS_Dept: TADOQuery
    Connection = DM0.ADOConnection1
    Parameters = <>
    Left = 408
    Top = 256
  end
end
