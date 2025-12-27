object GA0600S: TGA0600S
  Left = 259
  Top = 155
  BorderStyle = bsSingle
  Caption = 'GA0600S '#49436#50872#45824#54617#44368' '#52824#44284#48337#50896' '#49324#50896#51613' '#48156#44553
  ClientHeight = 588
  ClientWidth = 804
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
  object DBGrid1: TDBGrid
    Left = 0
    Top = 260
    Width = 804
    Height = 309
    Align = alClient
    DataSource = DS2
    ImeName = #54620#44397#50612'('#54620#44544')'
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit]
    TabOrder = 1
    TitleFont.Charset = HANGEUL_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -13
    TitleFont.Name = #44404#47548#52404
    TitleFont.Style = []
    OnDrawDataCell = DBGrid1DrawDataCell
    OnDblClick = DBGrid1DblClick
    Columns = <
      item
        Expanded = False
        FieldName = 'NM'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Width = 78
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'ENG_NM'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Width = 91
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'SSN'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Width = 105
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Lu_DEPT_CD'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Width = 131
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Lu_DUTY_CD1'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Width = 120
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Lu_CODNM2'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Width = 103
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'DEPT_TEMP'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Lu_JOBTYPE_CD'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Lu_POSRK_CD'
        Visible = True
      end>
  end
  object DBGrid2: TDBGrid
    Left = 0
    Top = 416
    Width = 804
    Height = 153
    Align = alCustom
    DataSource = DS1
    ImeName = #54620#44397#50612'('#54620#44544')'
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit]
    TabOrder = 6
    TitleFont.Charset = HANGEUL_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -13
    TitleFont.Name = #44404#47548#52404
    TitleFont.Style = []
    Visible = False
    OnDrawDataCell = DBGrid1DrawDataCell
    OnDblClick = DBGrid1DblClick
    Columns = <
      item
        Expanded = False
        FieldName = 'NM'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Width = 78
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'ENG_NM'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Width = 91
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'SSN'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Width = 105
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Lu_DEPT_CD'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Width = 131
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'COMP_NM'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Lu_JOBTYPE_CD'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clWindowText
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Visible = True
      end>
  end
  object GB_1: TGroupBox
    Left = 0
    Top = 124
    Width = 804
    Height = 136
    Align = alTop
    Caption = '[ '#51649#50896' '#44060#51064#51077#47141' ]'
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clNavy
    Font.Height = -13
    Font.Name = #44404#47548#52404
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 0
    object Label1: TLabel
      Left = 12
      Top = 28
      Width = 60
      Height = 13
      Caption = #44060#51064#48264#54840
    end
    object Label5: TLabel
      Left = 224
      Top = 28
      Width = 46
      Height = 13
      Caption = #49457'  '#47749
    end
    object Label7: TLabel
      Left = 12
      Top = 69
      Width = 90
      Height = 13
      Caption = #51452#48124#46321#47197#48264#54840
    end
    object Label10: TLabel
      Left = 12
      Top = 102
      Width = 86
      Height = 13
      Caption = #51649'       '#51333
    end
    object Label11: TLabel
      Left = 264
      Top = 102
      Width = 62
      Height = 13
      Caption = #51649'    '#44553
    end
    object Label19: TLabel
      Left = 264
      Top = 69
      Width = 60
      Height = 13
      Caption = #51077#49324#51068#51088
    end
    object Label14: TLabel
      Left = 488
      Top = 102
      Width = 62
      Height = 13
      Caption = #51649'    '#52293
    end
    object Label6: TLabel
      Left = 488
      Top = 69
      Width = 62
      Height = 13
      Caption = #48512'    '#49436
    end
    object Bevel1: TBevel
      Left = 6
      Top = 53
      Width = 209
      Height = 2
    end
    object Label2: TLabel
      Left = 488
      Top = 30
      Width = 60
      Height = 13
      Caption = #48156#54665#51068#51088
    end
    object Image2: TImage
      Left = 588
      Top = 39
      Width = 105
      Height = 105
      Visible = False
    end
    object Image1: TImage
      Left = 585
      Top = 71
      Width = 105
      Height = 105
      AutoSize = True
      Center = True
      Stretch = True
      Visible = False
    end
    object dbed_ID: TDBEdit
      Left = 74
      Top = 24
      Width = 46
      Height = 21
      CharCase = ecUpperCase
      DataField = 'ID'
      DataSource = DSnm
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 5
      ParentFont = False
      TabOrder = 12
      OnKeyPress = ed_IDKeyPress
    end
    object ed_ID: TEdit
      Left = 74
      Top = 25
      Width = 45
      Height = 21
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
      MaxLength = 10
      ParentFont = False
      TabOrder = 0
      OnKeyPress = ed_IDKeyPress
    end
    object dbed_Lu_COMP_NM: TDBEdit
      Left = 334
      Top = 97
      Width = 140
      Height = 21
      TabStop = False
      Color = clSilver
      DataField = 'COMP_NM'
      DataSource = DSbt
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      ReadOnly = True
      TabOrder = 11
    end
    object dbed_NM: TDBEdit
      Left = 278
      Top = 24
      Width = 121
      Height = 21
      TabStop = False
      Color = clSilver
      DataField = 'NM'
      DataSource = DSnm
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      ReadOnly = True
      TabOrder = 1
    end
    object dbed_SSN: TDBEdit
      Left = 111
      Top = 65
      Width = 140
      Height = 21
      TabStop = False
      Color = clSilver
      DataField = 'SSN'
      DataSource = DSnm
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      ReadOnly = True
      TabOrder = 2
    end
    object dbed_Lu_JOBTYPE_CD: TDBEdit
      Left = 111
      Top = 98
      Width = 140
      Height = 21
      TabStop = False
      Color = clSilver
      DataField = 'Lu_JOBTYPE_CD'
      DataSource = DSnm
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      ReadOnly = True
      TabOrder = 3
    end
    object dbed_Lu_POSRK_CD: TDBEdit
      Left = 334
      Top = 98
      Width = 140
      Height = 21
      TabStop = False
      Color = clSilver
      DataField = 'Lu_POSRK_CD'
      DataSource = DSnm
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      ReadOnly = True
      TabOrder = 4
    end
    object dbed_Lu_JOB_CD: TDBEdit
      Left = 558
      Top = 98
      Width = 120
      Height = 21
      TabStop = False
      Color = clSilver
      DataField = 'Lu_DUTY_CD1'
      DataSource = DSnm
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      ReadOnly = True
      TabOrder = 5
    end
    object dbed_IN_DTE: TDBEdit
      Left = 334
      Top = 65
      Width = 140
      Height = 21
      TabStop = False
      Color = clSilver
      DataField = 'IN_DTE'
      DataSource = DSnm
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      ReadOnly = True
      TabOrder = 6
    end
    object dbed_Lu_DEPT_CD: TDBEdit
      Left = 558
      Top = 65
      Width = 120
      Height = 21
      TabStop = False
      Color = clSilver
      DataField = 'Lu_DEPT_CD'
      DataSource = DSnm
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      ReadOnly = True
      TabOrder = 7
    end
    object Panel2: TPanel
      Left = 680
      Top = 9
      Width = 119
      Height = 124
      BevelInner = bvLowered
      BorderWidth = 1
      Caption = 'Panel2'
      TabOrder = 8
      object PHOTO: TDBImage
        Left = 3
        Top = 3
        Width = 113
        Height = 118
        Align = alClient
        Color = 16777196
        DataField = 'PHOTO'
        DataSource = DSphoto
        Stretch = True
        TabOrder = 0
        TabStop = False
      end
    end
    object bbt_input: TBitBtn
      Left = 128
      Top = 21
      Width = 82
      Height = 25
      Caption = #52628#44032'(&N)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 9
      OnClick = bbt_inputClick
      Glyph.Data = {
        6E040000424D6E04000000000000360000002800000013000000120000000100
        18000000000038040000CE0E0000C40E00000000000000000000BFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBF7F
        7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F
        7F7F7FBFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000BF
        BFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000BFBFBFBFBF
        BFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000BFBFBFBFBFBFBFBFBF
        BFBFBF000000BFBFBFBFBFBFBFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000BFBFBFBFBFBFBFBFBFBFBFBF00
        0000BFBFBFBFBFBFBFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFF000000BFBFBFBFBFBFBFBFBFBFBFBF000000BFBF
        BFBFBFBFBFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFF000000BFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBF
        BFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFF000000BFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        000000BFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000BF
        BFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000BFBFBFBFBF
        BFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000BFBFBFBFBFBFBFBFBF
        BFBFBF000000BFBFBFBFBFBFBFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000BFBFBFBFBFBFBFBFBFBFBFBF00
        0000BFBFBFBFBFBFBFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFF000000FFFFFF7F7F7FBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000BFBF
        BFBFBFBFBFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF00
        00007F7F7FBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBF
        BFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000BFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000}
    end
    object DTP1: TDateTimePicker
      Left = 558
      Top = 26
      Width = 120
      Height = 21
      Date = 36439.000000000000000000
      Time = 36439.000000000000000000
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      TabOrder = 10
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 804
    Height = 49
    Align = alTop
    TabOrder = 2
    object bbt_close: TBitBtn
      Left = 379
      Top = 11
      Width = 85
      Height = 25
      Caption = #51333#47308'(&X)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 4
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
    object bbt_print: TBitBtn
      Tag = 2
      Left = 292
      Top = 11
      Width = 85
      Height = 25
      Caption = #51064#49604'(&P)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 3
      OnClick = bbt_printClick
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
    object bbt_delete: TBitBtn
      Left = 86
      Top = 11
      Width = 85
      Height = 25
      Caption = #49325#51228'(&D)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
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
    object BitBtn1: TBitBtn
      Left = 11
      Top = 11
      Width = 75
      Height = 25
      Caption = 'Clear'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      OnClick = BitBtn1Click
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000120B0000120B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00555555555555
        55555FFFFFFF5F55FFF5777777757559995777777775755777F7555555555550
        305555555555FF57F7F555555550055BB0555555555775F777F55555550FB000
        005555555575577777F5555550FB0BF0F05555555755755757F555550FBFBF0F
        B05555557F55557557F555550BFBF0FB005555557F55575577F555500FBFBFB0
        B05555577F555557F7F5550E0BFBFB00B055557575F55577F7F550EEE0BFB0B0
        B05557FF575F5757F7F5000EEE0BFBF0B055777FF575FFF7F7F50000EEE00000
        B0557777FF577777F7F500000E055550805577777F7555575755500000555555
        05555777775555557F5555000555555505555577755555557555}
      NumGlyphs = 2
    end
    object BitBtn3: TBitBtn
      Left = 172
      Top = 11
      Width = 119
      Height = 25
      Caption = #54532#47536#53552#51648#51221
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 2
      OnClick = BitBtn3Click
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000120B0000120B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
        3333333333FFFFF3333333333000003333333333F777773FF333333008877700
        33333337733FFF773F33330887000777033333733F777FFF73F330880FAFAF07
        703337F37733377FF7F33080F00000F07033373733777337F73F087F00A2200F
        77037F3737333737FF7F080A0A2A220A07037F737F3333737F7F0F0F0AAAA20F
        07037F737F3333737F7F0F0A0FAA2A0A08037F737FF33373737F0F7F00FFA00F
        780373F737FFF737F3733080F00000F0803337F73377733737F330F80FAFAF08
        8033373F773337733733330F8700078803333373FF77733F733333300FFF8800
        3333333773FFFF77333333333000003333333333377777333333}
      NumGlyphs = 2
    end
    object CheckBox1: TCheckBox
      Left = 392
      Top = 32
      Width = 65
      Height = 17
      Caption = 'DLL'
      Checked = True
      State = cbChecked
      TabOrder = 5
      Visible = False
    end
    object CheckBox2: TCheckBox
      Left = 472
      Top = 7
      Width = 97
      Height = 17
      Caption = #51649#51333' '#52636#47141
      Checked = True
      State = cbChecked
      TabOrder = 6
      OnClick = CheckBox2Click
    end
    object CheckBox3: TCheckBox
      Left = 472
      Top = 28
      Width = 121
      Height = 17
      Caption = #53581#49828#53944' '#52636#47141
      Checked = True
      State = cbChecked
      TabOrder = 7
      OnClick = CheckBox3Click
    end
    object StaticText2: TStaticText
      Left = 567
      Top = 8
      Width = 232
      Height = 16
      Caption = #54532#47536#53552' '#47532#48376'('#49444#51221')'#51012' '#51096' '#54869#51064#54616#49901#49884#50836'...'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clRed
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 8
    end
    object DTP3: TDateTimePicker
      Left = 707
      Top = 27
      Width = 97
      Height = 21
      Date = 38139.555882754600000000
      Time = 38139.555882754600000000
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      TabOrder = 9
      Visible = False
    end
  end
  object GroupBox2: TGroupBox
    Left = 0
    Top = 49
    Width = 804
    Height = 75
    Align = alTop
    Caption = '[ '#51068#44292#51077#47141' ]'
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clNavy
    Font.Height = -13
    Font.Name = #44404#47548#52404
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 3
    object Label3: TLabel
      Left = 175
      Top = 28
      Width = 46
      Height = 13
      Caption = #48512'  '#49436
    end
    object Label4: TLabel
      Left = 466
      Top = 51
      Width = 45
      Height = 13
      Caption = #54924#49324#47749
      Visible = False
    end
    object Label9: TLabel
      Left = 174
      Top = 53
      Width = 46
      Height = 13
      Caption = #51649'  '#51333
    end
    object Edit1: TEdit
      Left = 229
      Top = 24
      Width = 170
      Height = 21
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 2
      Visible = False
    end
    object DBLCBox005Z: TDBLookupComboBox
      Left = 229
      Top = 49
      Width = 170
      Height = 21
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'CCD'
      ListField = 'CODNAME'
      ListSource = GADMCOS.DS005Z
      TabOrder = 8
    end
    object cbb_Dept: TComboBox
      Left = 229
      Top = 24
      Width = 170
      Height = 21
      Color = 14548991
      DropDownCount = 30
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeMode = imSHanguel
      ImeName = #54620#44397#50612'('#54620#44544')'
      ItemHeight = 13
      ParentFont = False
      TabOrder = 3
      TabStop = False
      OnClick = cbb_DeptClick
      OnExit = cbb_DeptExit
      OnKeyPress = cbb_DeptKeyPress
    end
    object dblkcb_COST: TDBLookupComboBox
      Left = 517
      Top = 48
      Width = 174
      Height = 21
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'CCD'
      ListField = 'CODNAME'
      ListSource = GADMCOS.DS099
      TabOrder = 4
      Visible = False
      OnEnter = dblkcb_COSTEnter
    end
    object DTP2: TDateTimePicker
      Left = 482
      Top = 24
      Width = 99
      Height = 21
      Date = 38200.000000000000000000
      Time = 38200.000000000000000000
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      TabOrder = 0
    end
    object RG_1: TRadioGroup
      Left = 5
      Top = 18
      Width = 163
      Height = 42
      Columns = 2
      ItemIndex = 0
      Items.Strings = (
        #51649#50896
        #48708#51649#50896)
      TabOrder = 1
      OnClick = RG_1Click
    end
    object BitBtn2: TBitBtn
      Left = 686
      Top = 21
      Width = 90
      Height = 25
      Caption = #51068#44292#51077#47141
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 5
      OnClick = BitBtn2Click
      Glyph.Data = {
        6E040000424D6E04000000000000360000002800000013000000120000000100
        18000000000038040000CE0E0000C40E00000000000000000000BFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBF7F
        7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F
        7F7F7FBFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000BF
        BFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000BFBFBFBFBF
        BFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000BFBFBFBFBFBFBFBFBF
        BFBFBF000000BFBFBFBFBFBFBFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000BFBFBFBFBFBFBFBFBFBFBFBF00
        0000BFBFBFBFBFBFBFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFF000000BFBFBFBFBFBFBFBFBFBFBFBF000000BFBF
        BFBFBFBFBFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFF000000BFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBF
        BFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFF000000BFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        000000BFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000BF
        BFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000BFBFBFBFBF
        BFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000BFBFBFBFBFBFBFBFBF
        BFBFBF000000BFBFBFBFBFBFBFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000BFBFBFBFBFBFBFBFBFBFBFBF00
        0000BFBFBFBFBFBFBFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFF000000FFFFFF7F7F7FBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000BFBF
        BFBFBFBFBFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF00
        00007F7F7FBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBF
        BFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000BFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000}
    end
    object bbt_find: TBitBtn
      Left = 595
      Top = 21
      Width = 90
      Height = 25
      Caption = #51312#54924'(&F)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 6
      OnClick = bbt_findClick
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
    object DBLCBox005: TDBLookupComboBox
      Left = 229
      Top = 49
      Width = 170
      Height = 21
      DropDownRows = 14
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'CCD'
      ListField = 'CODNAME'
      ListSource = GADMCOS.DS005
      TabOrder = 7
    end
    object CHK2: TCheckBox
      Left = 411
      Top = 26
      Width = 67
      Height = 17
      Caption = #51077#49324#51068
      TabOrder = 9
    end
  end
  object Pnl_Progress: TPanel
    Left = 285
    Top = 322
    Width = 223
    Height = 55
    BevelInner = bvLowered
    BorderWidth = 3
    TabOrder = 4
    Visible = False
    object PBar1: TProgressBar
      Left = 6
      Top = 28
      Width = 210
      Height = 18
      TabOrder = 0
    end
    object StaticText1: TStaticText
      Left = 5
      Top = 5
      Width = 213
      Height = 19
      Align = alTop
      Alignment = taCenter
      BorderStyle = sbsSingle
      Caption = #52376#47532' '#51473' '#51077#45768#45796'...'
      Color = 8421631
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -15
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      TabOrder = 1
    end
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 569
    Width = 804
    Height = 19
    Panels = <>
  end
  object DS2: TDataSource
    DataSet = CDSetReport
    Left = 126
    Top = 318
  end
  object DSnm: TDataSource
    DataSet = CDSetnm
    Left = 276
    Top = 317
  end
  object DSphoto: TDataSource
    DataSet = CDSetphoto2
    Left = 474
    Top = 45
  end
  object DSphoto1: TDataSource
    DataSet = CDSetphoto2
    Left = 616
    Top = 101
  end
  object DS008: TDataSource
    DataSet = CDSet008
    Left = 554
    Top = 300
  end
  object DSbt: TDataSource
    DataSet = CDSetbt
    Left = 280
    Top = 389
  end
  object DS1: TDataSource
    DataSet = CDSetreport2
    Left = 129
    Top = 382
  end
  object PrinterSetupDialog1: TPrinterSetupDialog
    Left = 148
    Top = 10
  end
  object CDSetphoto: TADOTable
    Connection = GADMCOS.ADOConn
    Filter = 'ID'
    Filtered = True
    LockType = ltBatchOptimistic
    TableName = 'GAPHOTOT'
    Left = 119
    Top = 37
    object CDSetphotoID: TStringField
      FieldName = 'ID'
    end
    object CDSetphotoPHOTO: TBlobField
      FieldName = 'PHOTO'
    end
    object CDSetphotoEDIT_DTE: TStringField
      FieldName = 'EDIT_DTE'
      Size = 10
    end
    object CDSetphotoEDIT_ID: TStringField
      FieldName = 'EDIT_ID'
    end
  end
  object CDSetnm: TADOQuery
    Connection = GADMCOS.ADOConn
    LockType = ltBatchOptimistic
    Parameters = <>
    Left = 232
    Top = 317
    object CDSetnmLu_DEPT_CD: TStringField
      DisplayLabel = #49548#49549#48512#49436#47749
      FieldKind = fkLookup
      FieldName = 'Lu_DEPT_CD'
      LookupDataSet = GADMCOS.Lockup_Query
      LookupKeyFields = 'DEPT_CD'
      LookupResultField = 'DEPT_NAME'
      KeyFields = 'DEPT_CD'
      LookupCache = True
      Lookup = True
    end
    object CDSetnmLu_JOBTYPE_CD: TStringField
      DisplayLabel = #51649#51333
      FieldKind = fkLookup
      FieldName = 'Lu_JOBTYPE_CD'
      LookupDataSet = GADMCOS.Lockup_Query
      LookupKeyFields = 'ID'
      LookupResultField = 'JOBTYPE_NAME'
      KeyFields = 'ID'
      LookupCache = True
      Lookup = True
    end
    object CDSetnmLu_POSRK_CD: TStringField
      DisplayLabel = #51649#44553
      FieldKind = fkLookup
      FieldName = 'Lu_POSRK_CD'
      LookupDataSet = GADMCOS.Lockup_Query
      LookupKeyFields = 'ID'
      LookupResultField = 'POSRK_NAME'
      KeyFields = 'ID'
      LookupCache = True
      Lookup = True
    end
    object CDSetnmLu_JOB_CD: TStringField
      DisplayLabel = #51649#47924
      FieldKind = fkLookup
      FieldName = 'Lu_JOB_CD'
      LookupDataSet = GADMCOS.CDSet009
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'JOB_CD'
      LookupCache = True
      Lookup = True
    end
    object CDSetnmLu_DUTY_CD1: TStringField
      DisplayLabel = #51649#52293
      FieldKind = fkLookup
      FieldName = 'Lu_DUTY_CD1'
      LookupDataSet = GADMCOS.CDSet008
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'DUTY_CD1'
      LookupCache = True
      Lookup = True
    end
    object CDSetnmID: TStringField
      DisplayLabel = #44060#51064#48264#54840
      FieldName = 'ID'
    end
    object CDSetnmNM: TStringField
      DisplayLabel = #49457#47749
      FieldName = 'NM'
    end
    object CDSetnmENG_NM: TStringField
      DisplayLabel = #50689#47928#47749
      FieldName = 'ENG_NM'
    end
    object CDSetnmHANMUN_NM: TStringField
      FieldName = 'HANMUN_NM'
    end
    object CDSetnmSSN: TStringField
      DisplayLabel = #51452#48124#46321#47197#48264#54840
      FieldName = 'SSN'
    end
    object CDSetnmJOBTYPE_CD: TStringField
      FieldName = 'JOBTYPE_CD'
    end
    object CDSetnmPOSRK_CD: TStringField
      FieldName = 'POSRK_CD'
    end
    object CDSetnmDUTY_CD1: TStringField
      FieldName = 'DUTY_CD1'
    end
    object CDSetnmJOB_CD: TStringField
      FieldName = 'JOB_CD'
    end
    object CDSetnmDEPT_CD: TStringField
      FieldName = 'DEPT_CD'
    end
    object CDSetnmIN_DTE: TStringField
      DisplayLabel = #51077#49324#51068
      FieldName = 'IN_DTE'
    end
    object CDSetnmLu_ETC: TStringField
      DisplayLabel = #51649#52293'1'
      FieldKind = fkLookup
      FieldName = 'Lu_ETC'
      LookupDataSet = GADMCOS.CDSet008
      LookupKeyFields = 'CCD'
      LookupResultField = 'ETC'
      KeyFields = 'DUTY_CD1'
      LookupCache = True
      Size = 50
      Lookup = True
    end
    object CDSetnmLu_CODNM2: TStringField
      DisplayLabel = #51649#52293'2'
      FieldKind = fkLookup
      FieldName = 'Lu_CODNM2'
      LookupDataSet = GADMCOS.CDSet008
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNM2'
      KeyFields = 'DUTY_CD1'
      LookupCache = True
      Size = 50
      Lookup = True
    end
    object CDSetnmJOBTYPE_ENM: TStringField
      FieldName = 'JOBTYPE_ENM'
    end
    object CDSetnmDEPT_TEMP: TStringField
      DisplayLabel = #51076#49884#48512#49436
      FieldName = 'DEPT_TEMP'
    end
  end
  object CDSetbt: TADOQuery
    Connection = GADMCOS.ADOConn
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    Parameters = <>
    SQL.Strings = (
      'SELECT *,'#39#39' DEPT_TEMP FROM mis..GAINSABT')
    Left = 234
    Top = 389
    object CDSetbtID: TStringField
      DisplayLabel = #44060#51064#48264#54840
      FieldName = 'ID'
    end
    object CDSetbtNM: TStringField
      DisplayLabel = #49457#47749
      FieldName = 'NM'
    end
    object CDSetbtENG_NM: TStringField
      DisplayLabel = #50689#47928#47749
      FieldName = 'ENG_NM'
    end
    object CDSetbtHANMUN_NM: TStringField
      FieldName = 'HANMUN_NM'
    end
    object CDSetbtSSN: TStringField
      DisplayLabel = #51452#48124#48264#54840
      FieldName = 'SSN'
      EditMask = '999999-9999999;0; '
    end
    object CDSetbtJOBTYPE_CD: TStringField
      FieldName = 'JOBTYPE_CD'
    end
    object CDSetbtDEPT_CD: TStringField
      FieldName = 'DEPT_CD'
    end
    object CDSetbtIN_DTE: TStringField
      DisplayLabel = #51077#49324#51068
      FieldName = 'IN_DTE'
      EditMask = '!9999-99-99;0; '
    end
    object CDSetbtCOMP_NM: TStringField
      DisplayLabel = #54924#49324#47749
      FieldName = 'COMP_NM'
    end
    object CDSetbtLu_JOBTYPE_CD: TStringField
      DisplayLabel = #51649#51333
      FieldKind = fkLookup
      FieldName = 'Lu_JOBTYPE_CD'
      LookupDataSet = GADMCOS.CDSet005Z
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'JOBTYPE_CD'
      LookupCache = True
      Size = 50
      Lookup = True
    end
    object CDSetbtLu_DEPT_CD: TStringField
      DisplayLabel = #48512#49436
      FieldKind = fkLookup
      FieldName = 'Lu_DEPT_CD'
      LookupDataSet = GADMCOS.CDSet_dept
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'DEPT_CD'
      LookupCache = True
      Size = 50
      Lookup = True
    end
    object CDSetbtJOBTYPE_ENM: TStringField
      FieldName = 'JOBTYPE_ENM'
    end
    object CDSetbtDEPT_TEMP: TStringField
      DisplayLabel = #51076#49884#48512#49436
      FieldName = 'DEPT_TEMP'
    end
    object CDSetbtPOSRK_CD: TStringField
      FieldName = 'POSRK_CD'
      Size = 4
    end
  end
  object CDSetreport2: TADOQuery
    Connection = GADMCOS.ADOConn
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    Parameters = <>
    SQL.Strings = (
      'SELECT   ID,                       NM,'
      '                       ENG_NM,'
      '                       JOBTYPE_ENM,'
      '                       HANMUN_NM,'
      '                       SSN,'
      '                       JOBTYPE_CD,'
      '                       POSRK_CD,'
      '                       DEPT_CD,'
      '                       IN_DTE,'
      '                       COMP_NM,'
      '                       SUBSTRING(EMAIL_ADDR,1,0) DEPT_TEMP'
      '                      FROM mis..GAINSABT')
    Left = 69
    Top = 380
    object CDSetreport2ID: TStringField
      DisplayLabel = #44060#51064#48264#54840
      DisplayWidth = 20
      FieldName = 'ID'
    end
    object CDSetreport2NM: TStringField
      DisplayLabel = #49457#47749
      FieldName = 'NM'
    end
    object CDSetreport2ENG_NM: TStringField
      DisplayLabel = #50689#47928#47749
      FieldName = 'ENG_NM'
    end
    object CDSetreport2HANMUN_NM: TStringField
      FieldName = 'HANMUN_NM'
    end
    object CDSetreport2SSN: TStringField
      DisplayLabel = #51452#48124#48264#54840
      FieldName = 'SSN'
      EditMask = '999999-9999999;0; '
    end
    object CDSetreport2JOBTYPE_CD: TStringField
      FieldName = 'JOBTYPE_CD'
    end
    object CDSetreport2DEPT_CD: TStringField
      FieldName = 'DEPT_CD'
    end
    object CDSetreport2IN_DTE: TStringField
      DisplayLabel = #51077#49324#51068
      FieldName = 'IN_DTE'
      EditMask = '!9999-99-99;0; '
    end
    object CDSetreport2COMP_NM: TStringField
      DisplayLabel = #54924#49324#47749
      FieldName = 'COMP_NM'
    end
    object CDSetreport2Lu_DEPT_CD: TStringField
      DisplayLabel = #48512#49436
      FieldKind = fkLookup
      FieldName = 'Lu_DEPT_CD'
      LookupDataSet = GADMCOS.CDSet_dept
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'DEPT_CD'
      LookupCache = True
      Size = 50
      Lookup = True
    end
    object CDSetreport2JOBTYPE_ENM: TStringField
      FieldName = 'JOBTYPE_ENM'
    end
    object CDSetreport2DEPT_TEMP: TStringField
      DisplayLabel = #51076#49884#48512#49436
      FieldName = 'DEPT_TEMP'
    end
    object CDSetreport2StringField2: TStringField
      DisplayLabel = #51649#51333
      FieldKind = fkLookup
      FieldName = 'Lu_JOBTYPE_CD'
      LookupDataSet = GADMCOS.CDSet_jobtype
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'JOBTYPE_CD'
      LookupCache = True
      Lookup = True
    end
    object CDSetreport2POSRK_CD: TStringField
      FieldName = 'POSRK_CD'
      Size = 4
    end
  end
  object CDSet008: TADOQuery
    Connection = GADMCOS.ADOConn
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    Parameters = <>
    SQL.Strings = (
      'SELECT'
      #9'  CCD,'
      #9'  CODEGUBN,'
      #9'  CODNAME,'
      #9'  ETC,'
      #9'  CODNM2'
      'FROM CCCODEST'
      'WHERE CODEGUBN = '#39'008'#39
      'ORDER BY CODNAME')
    Left = 512
    Top = 304
    object CDSet008CCD: TStringField
      FieldName = 'CCD'
    end
    object CDSet008CODEGUBN: TStringField
      FieldName = 'CODEGUBN'
    end
    object CDSet008CODNAME: TStringField
      FieldName = 'CODNAME'
    end
    object CDSet008ETC: TStringField
      FieldName = 'ETC'
    end
    object CDSet008CODNM2: TStringField
      FieldName = 'CODNM2'
    end
  end
  object CDSetphoto1: TADOTable
    Connection = GADMCOS.ADOConn
    Filter = 'ID'
    Filtered = True
    LockType = ltBatchOptimistic
    TableName = 'GAPHOTOT'
    Left = 575
    Top = 101
    object StringField1: TStringField
      FieldName = 'ID'
    end
    object BlobField2: TBlobField
      FieldName = 'PHOTO'
    end
    object StringField5: TStringField
      FieldName = 'EDIT_DTE'
      Size = 10
    end
    object StringField6: TStringField
      FieldName = 'EDIT_ID'
    end
  end
  object CDSetReport: TADOQuery
    Connection = GADMCOS.ADOConn
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    OnCalcFields = CDSetReportCalcFields
    Parameters = <>
    SQL.Strings = (
      'SELECT   ID,'
      '                        NM,'
      '                        ENG_NM,'
      '                        JOBTYPE_ENM,'
      '                        HANMUN_NM,'
      '                        SSN,'
      '                        JOBTYPE_CD,'
      '                        POSRK_CD,'
      '                        DUTY_CD1,'
      '                        JOB_CD,'
      '                        DEPT_CD,'
      '                        IN_DTE,'
      '                        SUBSTRING(EMAIL_ADDR,1,0) DEPT_TEMP'
      '                      FROM GAINSABT '
      ''
      '')
    Left = 69
    Top = 320
    object CDSetReportLu_POSRK_CD: TStringField
      DisplayLabel = #51649#44553
      FieldKind = fkLookup
      FieldName = 'Lu_POSRK_CD'
      LookupDataSet = GADMCOS.Lockup_Query
      LookupKeyFields = 'ID'
      LookupResultField = 'POSRK_NAME'
      KeyFields = 'ID'
      LookupCache = True
      Lookup = True
    end
    object CDSetReportLu_JOBTYPE_CD: TStringField
      DisplayLabel = #51649#51333
      FieldKind = fkLookup
      FieldName = 'Lu_JOBTYPE_CD'
      LookupDataSet = GADMCOS.Lockup_Query
      LookupKeyFields = 'ID'
      LookupResultField = 'JOBTYPE_NAME'
      KeyFields = 'ID'
      LookupCache = True
      Lookup = True
    end
    object CDSetReportLu_DEPT_CD: TStringField
      DisplayLabel = #48512#49436
      FieldKind = fkLookup
      FieldName = 'Lu_DEPT_CD'
      LookupDataSet = GADMCOS.Lockup_Query
      LookupKeyFields = 'DEPT_CD'
      LookupResultField = 'DEPT_NAME'
      KeyFields = 'DEPT_CD'
      LookupCache = True
      Size = 50
      Lookup = True
    end
    object CDSetReportLu_DUTY_CD1: TStringField
      DisplayLabel = #51649#52293
      FieldKind = fkLookup
      FieldName = 'Lu_DUTY_CD1'
      LookupDataSet = GADMCOS.CDSet008
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'DUTY_CD1'
      LookupCache = True
      Size = 50
      Lookup = True
    end
    object CDSetReportCa_DUTY: TStringField
      DisplayLabel = #51649#52293
      FieldKind = fkCalculated
      FieldName = 'Ca_DUTY'
      Size = 50
      Calculated = True
    end
    object CDSetReportLu_ETC: TStringField
      DisplayLabel = #51649#52293'1'
      FieldKind = fkLookup
      FieldName = 'Lu_ETC'
      LookupDataSet = GADMCOS.CDSet008
      LookupKeyFields = 'CCD'
      LookupResultField = 'ETC'
      KeyFields = 'DUTY_CD1'
      LookupCache = True
      Size = 50
      Lookup = True
    end
    object CDSetReportLu_CODNM2: TStringField
      DisplayLabel = #51649#52293'2'
      FieldKind = fkLookup
      FieldName = 'Lu_CODNM2'
      LookupDataSet = GADMCOS.CDSet008
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNM2'
      KeyFields = 'DUTY_CD1'
      LookupCache = True
      Size = 50
      Lookup = True
    end
    object CDSetReportID: TStringField
      DisplayLabel = #44060#51064#48264#54840
      FieldName = 'ID'
    end
    object CDSetReportNM: TStringField
      DisplayLabel = #49457#47749
      FieldName = 'NM'
    end
    object CDSetReportHANMUN_NM: TStringField
      FieldName = 'HANMUN_NM'
    end
    object CDSetReportENG_NM: TStringField
      DisplayLabel = #50689#47928#47749
      FieldName = 'ENG_NM'
    end
    object CDSetReportJOBTYPE_CD: TStringField
      FieldName = 'JOBTYPE_CD'
    end
    object CDSetReportSSN: TStringField
      DisplayLabel = #51452#48124#46321#47197#48264#54840
      FieldName = 'SSN'
      EditMask = '999999-9999999;0; '
    end
    object CDSetReportPOSRK_CD: TStringField
      FieldName = 'POSRK_CD'
    end
    object CDSetReportDUTY_CD1: TStringField
      FieldName = 'DUTY_CD1'
    end
    object CDSetReportJOB_CD: TStringField
      FieldName = 'JOB_CD'
    end
    object CDSetReportDEPT_CD: TStringField
      FieldName = 'DEPT_CD'
    end
    object CDSetReportIN_DTE: TStringField
      DisplayLabel = #51077#49324#51068
      FieldName = 'IN_DTE'
    end
    object CDSetReportJOBTYPE_ENM: TStringField
      FieldName = 'JOBTYPE_ENM'
    end
    object CDSetReportDEPT_TEMP: TStringField
      DisplayLabel = #51076#49884#48512#49436
      FieldName = 'DEPT_TEMP'
    end
  end
  object CDSetphoto2: TADOQuery
    Connection = GADMCOS.ADOConn
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT * FROM mis..GAPHOTOT'
      'WHERE ID = '#39'E0045'#39)
    Left = 416
    Top = 49
    object CDSetphoto2ID: TStringField
      FieldName = 'ID'
      Size = 5
    end
    object CDSetphoto2PHOTO: TBlobField
      FieldName = 'PHOTO'
    end
    object CDSetphoto2EDIT_DTE: TStringField
      FieldName = 'EDIT_DTE'
      Size = 10
    end
    object CDSetphoto2EDIT_ID: TStringField
      FieldName = 'EDIT_ID'
      Size = 5
    end
  end
end
