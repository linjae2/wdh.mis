object GA9510S: TGA9510S
  Left = 115
  Top = 4
  BorderStyle = bsSingle
  Caption = 'GA9510S '#48124#48169#50948#54788#54889#51312#54924
  ClientHeight = 580
  ClientWidth = 981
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
  object DBNavigator1: TDBNavigator
    Left = 0
    Top = 155
    Width = 981
    Height = 20
    DataSource = DS1
    VisibleButtons = [nbFirst, nbPrior, nbNext, nbLast]
    Align = alTop
    Hints.Strings = (
      #52376#51020#51004#47196
      #51060#51204#51004#47196
      #45796#51020#51004#47196
      #47560#51648#47561#51004#47196)
    TabOrder = 0
  end
  object DBGrid1: TDBGrid
    Left = 0
    Top = 175
    Width = 981
    Height = 405
    Align = alClient
    DataSource = DS1
    ImeName = #54620#44397#50612'('#54620#44544')'
    Options = [dgAlwaysShowEditor, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
    ReadOnly = True
    TabOrder = 1
    TitleFont.Charset = HANGEUL_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -13
    TitleFont.Name = #44404#47548#52404
    TitleFont.Style = []
    Columns = <
      item
        Expanded = False
        FieldName = 'MIN_DUTY'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Width = 62
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Lu_GAMILSET_MIN_UNIT_CD'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Width = 89
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'ID'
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
        FieldName = 'Lu_DEPT_CD'
        Title.Alignment = taCenter
        Title.Caption = #48512#49436
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Width = 92
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'NM'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Width = 69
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
        Width = 102
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Ca_ADDR'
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
        FieldName = 'YEAR'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Width = 34
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'MIN_NEW_DTE'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Width = 85
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Ca_CHEM_YN'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Width = 72
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Lu_GAMILSET_MIL_OJT_CD'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Width = 83
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'MIN_IN_DTE'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Width = 62
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Lu_GAINSAMT_JOBTYPE_CD'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Width = 69
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Lu_GAINSAMT_POSRK_CD'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Width = 57
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'INTEL'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Width = 61
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'HOUSE_TEL'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Width = 60
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'PAGER_NO'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Width = 54
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'HPHONE_NO'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Width = 53
        Visible = True
      end>
  end
  object pl_Wait2: TPanel
    Left = 395
    Top = 226
    Width = 253
    Height = 56
    BevelInner = bvLowered
    BevelWidth = 2
    Color = 8421631
    TabOrder = 2
    Visible = False
    object Label6: TLabel
      Left = 77
      Top = 23
      Width = 160
      Height = 13
      Caption = #51088#47308#51312#54924' '#51473' '#51077#45768#45796'...'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Animate1: TAnimate
      Left = 17
      Top = 5
      Width = 16
      Height = 16
      Active = True
      CommonAVI = aviFindComputer
      StopFrame = 8
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 0
    Width = 981
    Height = 155
    Align = alTop
    TabOrder = 3
    object GroupBox1: TGroupBox
      Left = 0
      Top = 4
      Width = 612
      Height = 114
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      object Label1: TLabel
        Left = 9
        Top = 24
        Width = 75
        Height = 13
        Caption = #54200#49457#51228#45824#47749
      end
      object Label59: TLabel
        Left = 452
        Top = 24
        Width = 46
        Height = 13
        Caption = #50672'  '#52264
      end
      object Label2: TLabel
        Left = 242
        Top = 24
        Width = 75
        Height = 13
        Caption = #48337#44284#51452#53945#44592
      end
      object Label3: TLabel
        Left = 185
        Top = 85
        Width = 12
        Height = 21
        Caption = '~'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -21
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label4: TLabel
        Left = 488
        Top = 85
        Width = 12
        Height = 21
        Caption = '~'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -21
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label5: TLabel
        Left = 9
        Top = 56
        Width = 45
        Height = 13
        Caption = #48512#49436#48324
      end
      object cbb_Dept: TComboBox
        Left = 91
        Top = 52
        Width = 141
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
        TabOrder = 4
        TabStop = False
        OnClick = cbb_DeptClick
        OnExit = cbb_DeptExit
        OnKeyPress = cbb_DeptKeyPress
      end
      object dblkcb_COST: TDBLookupComboBox
        Left = 91
        Top = 52
        Width = 141
        Height = 21
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        KeyField = 'CCD'
        ListField = 'CODNAME'
        ListSource = GADMCOS.DS099
        ParentFont = False
        TabOrder = 3
        OnEnter = dblkcb_COSTEnter
        OnKeyDown = dblkcb_COSTKeyDown
      end
      object CBoxYear: TComboBox
        Left = 504
        Top = 20
        Width = 99
        Height = 21
        Style = csDropDownList
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        ItemHeight = 13
        ParentFont = False
        TabOrder = 1
        Items.Strings = (
          #51204#52404
          '1'#45380#52264
          '2'#45380#52264
          '3'#45380#52264
          '4'#45380#52264
          '5'#45380#52264
          '6'#45380#52264
          '7'#45380#52264
          '8'#45380#52264
          '9'#45380#52264#51060#49345)
      end
      object DBLCBox036: TDBLookupComboBox
        Left = 91
        Top = 20
        Width = 141
        Height = 21
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        KeyField = 'CCD'
        ListField = 'CODNAME'
        ListSource = GADMCOS.DS036
        ParentFont = False
        TabOrder = 0
        OnKeyDown = DBLCBox036KeyDown
      end
      object DTP2: TDateTimePicker
        Left = 199
        Top = 84
        Width = 94
        Height = 21
        Date = 38139.000000000000000000
        Time = 38139.000000000000000000
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        ParentFont = False
        TabOrder = 7
      end
      object DTP3: TDateTimePicker
        Left = 386
        Top = 84
        Width = 94
        Height = 21
        Date = 38139.000000000000000000
        Time = 38139.000000000000000000
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        ParentFont = False
        TabOrder = 9
      end
      object DBLCBoxLu_MIL_OJT_CD: TDBLookupComboBox
        Left = 322
        Top = 20
        Width = 121
        Height = 21
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        KeyField = 'CCD'
        ListField = 'CODNAME'
        ListSource = GADMCOS.DS014
        ParentFont = False
        TabOrder = 2
        OnKeyDown = DBLCBoxLu_MIL_OJT_CDKeyDown
      end
      object DTP1: TDateTimePicker
        Left = 90
        Top = 84
        Width = 94
        Height = 21
        Date = 38139.868393634260000000
        Time = 38139.868393634260000000
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        ParentFont = False
        TabOrder = 6
      end
      object DTP4: TDateTimePicker
        Left = 503
        Top = 84
        Width = 94
        Height = 21
        Date = 38139.868396180560000000
        Time = 38139.868396180560000000
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        ParentFont = False
        TabOrder = 10
      end
      object chk_1: TCheckBox
        Left = 8
        Top = 87
        Width = 80
        Height = 17
        Caption = #51204#51077#51068#51088
        TabOrder = 5
      end
      object chk_2: TCheckBox
        Left = 302
        Top = 87
        Width = 80
        Height = 17
        Caption = #51204#52636#51068#51088
        TabOrder = 8
      end
      object chk_3: TCheckBox
        Left = 302
        Top = 55
        Width = 97
        Height = 17
        Caption = #54868#49373#48169#50836#50896
        TabOrder = 11
      end
      object chk_4: TCheckBox
        Left = 452
        Top = 55
        Width = 68
        Height = 17
        Caption = #51648#50896#51088
        TabOrder = 12
      end
    end
    object Panel4: TPanel
      Left = 13
      Top = 0
      Width = 100
      Height = 19
      BevelOuter = bvNone
      Caption = #51312#54924#51312#44148
      Color = clNavy
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 1
    end
    object gbx_3401B: TGroupBox
      Left = 614
      Top = 4
      Width = 367
      Height = 114
      Ctl3D = True
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentCtl3D = False
      ParentFont = False
      TabOrder = 2
      object Label7: TLabel
        Left = 15
        Top = 86
        Width = 136
        Height = 13
        Caption = #49692#51004#47196' '#52636#47141#54633#45768#45796'.'
      end
      object Label8: TLabel
        Left = 257
        Top = 58
        Width = 14
        Height = 13
        Caption = #65291
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clRed
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object Label14: TLabel
        Left = 86
        Top = 58
        Width = 14
        Height = 13
        Caption = #65291
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clRed
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object Label15: TLabel
        Left = 172
        Top = 58
        Width = 14
        Height = 13
        Caption = #65291
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clRed
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object cbx_Jobtype_Cd: TCheckBox
        Left = 80
        Top = 29
        Width = 57
        Height = 17
        Hint = 'MIN_YR'
        Caption = #45380' '#52264
        TabOrder = 1
        OnClick = cbx_Dept_cdClick
      end
      object cbx_Nm: TCheckBox
        Left = 222
        Top = 29
        Width = 60
        Height = 17
        Hint = 'NM'
        Caption = #49457' '#47749
        TabOrder = 2
        OnClick = cbx_Dept_cdClick
      end
      object cbx_Id: TCheckBox
        Left = 282
        Top = 29
        Width = 79
        Height = 17
        Hint = 'SSN'
        Caption = #51452#48124#48264#54840
        TabOrder = 3
        OnClick = cbx_Dept_cdClick
      end
      object pn_Seq1: TPanel
        Left = 15
        Top = 55
        Width = 70
        Height = 21
        BevelInner = bvLowered
        BevelOuter = bvNone
        Color = clBlack
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clYellow
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        TabOrder = 5
      end
      object pn_Seq3: TPanel
        Left = 186
        Top = 55
        Width = 70
        Height = 21
        BevelInner = bvLowered
        BevelOuter = bvNone
        Color = clBlack
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clYellow
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        TabOrder = 6
      end
      object cbx_Dept_cd: TCheckBox
        Left = 15
        Top = 29
        Width = 60
        Height = 17
        Hint = 'DEPT_CD'
        Caption = #48512#49436#47749
        TabOrder = 0
        OnClick = cbx_Dept_cdClick
      end
      object cbx_Posrk_cd: TCheckBox
        Left = 140
        Top = 29
        Width = 79
        Height = 17
        Hint = 'MIN_UNIT_CD'
        Caption = #54200#49457#48512#45824
        TabOrder = 4
        OnClick = cbx_Dept_cdClick
      end
      object pn_Seq4: TPanel
        Left = 273
        Top = 55
        Width = 70
        Height = 21
        BevelInner = bvLowered
        BevelOuter = bvNone
        Color = clBlack
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clYellow
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        TabOrder = 7
      end
      object pn_Seq2: TPanel
        Left = 101
        Top = 55
        Width = 70
        Height = 21
        BevelInner = bvLowered
        BevelOuter = bvNone
        Color = clBlack
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clYellow
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        TabOrder = 8
      end
    end
    object Panel5: TPanel
      Left = 628
      Top = 0
      Width = 120
      Height = 19
      BevelOuter = bvNone
      Caption = #52636#47141#49692' '#49440#53469
      Color = clNavy
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 3
    end
    object Panel1: TPanel
      Left = 1
      Top = 117
      Width = 979
      Height = 37
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 4
      object bbt_close: TBitBtn
        Left = 360
        Top = 5
        Width = 80
        Height = 25
        Caption = #51333#47308'(&X)'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 1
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
      object bbt_find: TBitBtn
        Left = 17
        Top = 5
        Width = 80
        Height = 25
        Caption = #51312#54924'(&F)'
        Default = True
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 0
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
      object bbt_Preview: TBitBtn
        Tag = 1
        Left = 98
        Top = 5
        Width = 80
        Height = 25
        Caption = #48120#47532#48372#44592
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 2
        OnClick = bbt_PreviewClick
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
        NumGlyphs = 2
      end
      object bbt_print: TBitBtn
        Tag = 2
        Left = 178
        Top = 5
        Width = 80
        Height = 25
        Caption = #51064#49604'(&P)'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 3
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
      object BitBtn1: TBitBtn
        Left = 259
        Top = 5
        Width = 100
        Height = 25
        Caption = '&EXCEL'#48320#54872
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 4
        OnClick = BitBtn1Click
        Glyph.Data = {
          76010000424D7601000000000000760000002800000020000000100000000100
          04000000000000010000130B0000130B00001000000000000000000000000000
          800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333303
          333333333333337FF3333333333333903333333333333377FF33333333333399
          03333FFFFFFFFF777FF3000000999999903377777777777777FF0FFFF0999999
          99037F3337777777777F0FFFF099999999907F3FF777777777770F00F0999999
          99037F773777777777730FFFF099999990337F3FF777777777330F00FFFFF099
          03337F773333377773330FFFFFFFF09033337F3FF3FFF77733330F00F0000003
          33337F773777777333330FFFF0FF033333337F3FF7F3733333330F08F0F03333
          33337F7737F7333333330FFFF003333333337FFFF77333333333000000333333
          3333777777333333333333333333333333333333333333333333}
        NumGlyphs = 2
      end
    end
  end
  object DS1: TDataSource
    DataSet = CDSet1
    Left = 674
    Top = 4
  end
  object SaveDialog1: TSaveDialog
    Filter = 'EXCEL FILE|*.xls'
    Options = [ofOverwritePrompt, ofHideReadOnly, ofEnableSizing]
    Left = 812
    Top = 126
  end
  object AdvExcel1: TAdvExcel
    ExeName = 'Excel'
    FilterReturnedData = False
    StripCRLF = False
    Left = 731
    Top = 10
  end
  object CDSet1: TADOQuery
    Connection = GADMCOS.ADOConn
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT'
      '   B.MIN_YR'#9'    YEAR,'
      '   B.MIN_NEW_DTE'#9'MIN_NEW_DTE,'
      '   A.ID'#9#9'    ID,'
      '   B.MIN_UNIT_CD'#9'MIN_UNIT_CD,'
      '   B.MIL_OJT_CD'#9'MIL_OJT_CD,'
      '   A.NM'#9#9'    NM,'
      '   A.SSN'#9#9'    SSN,'
      '   B.MIN_IN_DTE'#9'MIN_IN_DTE,'
      '   B.MIN_OUT_DTE'#9'MIN_OUT_DTE,'
      '   A.DEPT_CD'#9'    DEPT_CD,'
      '   B.DTL_DEPT_NM'#9'DTL_DEPT_NM,'
      '   A.JOBTYPE_CD'#9'JOBTYPE_CD,'
      '   A.POSRK_CD'#9'    POSRK_CD,'
      '   A.ADDR_ZIP'#9'    ADDR_ZIP,'
      '   A.ADDR'#9#9'    ADDR,'
      '   A.INTEL'#9#9'    INTEL,'
      '   A.HOUSE_TEL'#9'    HOUSE_TEL,'
      '   A.PAGER_NO'#9'    PAGER_NO,'
      '   A.HPHONE_NO'#9'    HPHONE_NO,'
      '   B.MIN_DUTY'#9'    MIN_DUTY,'
      '   B.MIN_CHEM_YN'#9'MIN_CHEM_YN,'
      '   B.ADDR'#9#9'    APP_ADDR,'
      '   B.DONG_CD'#9'    DONG_CD'
      'FROM GAINSAMT A, GAMILSET B'
      'WHERE A.ID = B.ID')
    Left = 632
    Top = 5
    object CDSet1Lu_GAMILSET_MIN_UNIT_CD: TStringField
      Tag = 1
      DisplayLabel = #54200#49457#48512#45824
      FieldKind = fkLookup
      FieldName = 'Lu_GAMILSET_MIN_UNIT_CD'
      LookupDataSet = GADMCOS.CDSet036
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'MIN_UNIT_CD'
      Size = 50
      Lookup = True
    end
    object CDSet1Lu_GAMILSET_MIL_OJT_CD: TStringField
      DisplayLabel = #51452#53945#44592
      FieldKind = fkLookup
      FieldName = 'Lu_GAMILSET_MIL_OJT_CD'
      LookupDataSet = GADMCOS.CDSet014
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'MIL_OJT_CD'
      Lookup = True
    end
    object CDSet1Lu_GAINSAMT_JOBTYPE_CD: TStringField
      DisplayLabel = #51649#51333
      FieldKind = fkLookup
      FieldName = 'Lu_GAINSAMT_JOBTYPE_CD'
      LookupDataSet = GADMCOS.CDSet005
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'JOBTYPE_CD'
      Lookup = True
    end
    object CDSet1Lu_GAINSAMT_POSRK_CD: TStringField
      DisplayLabel = #51649#44553
      FieldKind = fkLookup
      FieldName = 'Lu_GAINSAMT_POSRK_CD'
      LookupDataSet = GADMCOS.CDSet007
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'POSRK_CD'
      Lookup = True
    end
    object CDSet1Lu_GAINSAMT_ADDR_ZIP: TStringField
      DisplayWidth = 200
      FieldKind = fkLookup
      FieldName = 'Lu_GAINSAMT_ADDR_ZIP'
      LookupDataSet = GADMCOS.CDSetZIP
      LookupKeyFields = 'ZIPCODE'
      LookupResultField = 'ZIPNM'
      KeyFields = 'ADDR_ZIP'
      Size = 200
      Lookup = True
    end
    object CDSet1Ca_ADDR: TStringField
      Tag = 1
      DisplayLabel = #51452#49548
      DisplayWidth = 200
      FieldKind = fkCalculated
      FieldName = 'Ca_ADDR'
      Size = 200
      Calculated = True
    end
    object CDSet1Ca_CHEM_YN: TStringField
      Tag = 1
      DisplayLabel = #48708#44256
      FieldKind = fkCalculated
      FieldName = 'Ca_CHEM_YN'
      Calculated = True
    end
    object CDSet1YEAR: TIntegerField
      Tag = 1
      DisplayLabel = #45380#52264
      FieldName = 'YEAR'
    end
    object CDSet1MIN_NEW_DTE: TStringField
      Tag = 1
      DisplayLabel = #54200#49457#51068
      FieldName = 'MIN_NEW_DTE'
      Size = 10
    end
    object CDSet1ID: TStringField
      Tag = 1
      DisplayLabel = #44060#51064#48264#54840
      FieldName = 'ID'
      Size = 5
    end
    object CDSet1MIN_UNIT_CD: TStringField
      FieldName = 'MIN_UNIT_CD'
    end
    object CDSet1MIL_OJT_CD: TStringField
      FieldName = 'MIL_OJT_CD'
    end
    object CDSet1NM: TStringField
      Tag = 1
      DisplayLabel = #49457#47749
      FieldName = 'NM'
      Size = 10
    end
    object CDSet1SSN: TStringField
      Tag = 1
      DisplayLabel = #51452#48124#46321#47197#48264#54840
      FieldName = 'SSN'
      Size = 13
    end
    object CDSet1MIN_IN_DTE: TStringField
      Tag = 1
      DisplayLabel = #51204#51077#51068#51088
      FieldName = 'MIN_IN_DTE'
      Size = 10
    end
    object CDSet1MIN_OUT_DTE: TStringField
      DisplayLabel = #51204#52636#51068#51088
      FieldName = 'MIN_OUT_DTE'
      Size = 10
    end
    object CDSet1DEPT_CD: TStringField
      FieldName = 'DEPT_CD'
      Size = 10
    end
    object CDSet1DTL_DEPT_NM: TStringField
      Tag = 1
      FieldName = 'DTL_DEPT_NM'
      Size = 50
    end
    object CDSet1JOBTYPE_CD: TStringField
      FieldName = 'JOBTYPE_CD'
      Size = 4
    end
    object CDSet1POSRK_CD: TStringField
      FieldName = 'POSRK_CD'
      Size = 4
    end
    object CDSet1ADDR_ZIP: TStringField
      FieldName = 'ADDR_ZIP'
      Size = 6
    end
    object CDSet1ADDR: TStringField
      FieldName = 'ADDR'
      Size = 50
    end
    object CDSet1INTEL: TStringField
      Tag = 1
      DisplayLabel = #44396#45236#51204#54868
      FieldName = 'INTEL'
    end
    object CDSet1HOUSE_TEL: TStringField
      Tag = 1
      DisplayLabel = #51665#51204#54868
      FieldName = 'HOUSE_TEL'
    end
    object CDSet1PAGER_NO: TStringField
      Tag = 1
      DisplayLabel = #54840#52636#44592
      FieldName = 'PAGER_NO'
    end
    object CDSet1HPHONE_NO: TStringField
      Tag = 1
      DisplayLabel = #54648#46300#54256
      FieldName = 'HPHONE_NO'
    end
    object CDSet1MIN_DUTY: TStringField
      DisplayLabel = #51649#52293#53076#46300
      FieldName = 'MIN_DUTY'
    end
    object CDSet1MIN_CHEM_YN: TStringField
      FieldName = 'MIN_CHEM_YN'
      Size = 1
    end
    object CDSet1APP_ADDR: TStringField
      FieldName = 'APP_ADDR'
      Size = 50
    end
    object CDSet1DONG_CD: TStringField
      FieldName = 'DONG_CD'
    end
  end
end
