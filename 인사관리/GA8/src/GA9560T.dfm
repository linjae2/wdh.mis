object GA9560S: TGA9560S
  Left = 33
  Top = 65
  BorderStyle = bsSingle
  Caption = 'GA9560S '#50696#48708#44400#54788#54889#51312#54924
  ClientHeight = 582
  ClientWidth = 972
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
  OnCreate = FormCreate
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object DBGrid1: TDBGrid
    Left = 0
    Top = 169
    Width = 972
    Height = 413
    Align = alClient
    DataSource = DS1
    ImeName = #54620#44397#50612'('#54620#44544')'
    Options = [dgEditing, dgAlwaysShowEditor, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
    TabOrder = 2
    TitleFont.Charset = HANGEUL_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -13
    TitleFont.Name = #44404#47548#52404
    TitleFont.Style = []
    Columns = <
      item
        Expanded = False
        FieldName = 'NO'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Width = 40
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'ID'
        Title.Alignment = taCenter
        Title.Caption = #44060#51064#48264#54840
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Width = 59
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'NM'
        Title.Alignment = taCenter
        Title.Caption = #49457#47749
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Width = 81
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'YEAR'
        Title.Alignment = taCenter
        Title.Caption = #45380#52264
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'VET_IN_DTE'
        Title.Alignment = taCenter
        Title.Caption = #51204#51077#51068#51088
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Width = 81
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
        Width = 113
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
        Width = 90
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
        Width = 102
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Lu_GAMILSET_MIL_CLS_CD'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Width = 82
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
        Width = 82
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'MIL_OJT_NM'
        Title.Alignment = taCenter
        Title.Caption = #50696#48708#44400#51452#53945#44592
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Width = 76
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Lu_GAMILSET_RK_CD'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Width = 45
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Lu_GAMILSET_SRVCECLS_CD'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Width = 41
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'MIL_DIS_ORD'
        Title.Alignment = taCenter
        Title.Caption = #51204#50669#47749#47161#44540#44144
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
        FieldName = 'MIL_DIS_DUTY'
        Title.Alignment = taCenter
        Title.Caption = #51204#50669#49884#48373#47924#51649#52293
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Width = 101
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'CALL_UNT_NM'
        Title.Alignment = taCenter
        Title.Caption = #46041#50896#49548#51665#48512#45824#47749
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Width = 99
        Visible = True
      end>
  end
  object DBNavigator1: TDBNavigator
    Left = 0
    Top = 149
    Width = 972
    Height = 20
    DataSource = DS1
    VisibleButtons = [nbFirst, nbPrior, nbNext, nbLast]
    Align = alTop
    Hints.Strings = (
      #52376#51020#51004#47196
      #51060#51204#51004#47196
      #45796#51020#51004#47196
      #47560#51648#47561#51004#47196)
    ParentShowHint = False
    ShowHint = True
    TabOrder = 0
  end
  object Panel2: TPanel
    Left = 0
    Top = 0
    Width = 972
    Height = 114
    Align = alTop
    Ctl3D = False
    ParentCtl3D = False
    TabOrder = 1
    object gbx_3401B: TGroupBox
      Left = 610
      Top = 1
      Width = 360
      Height = 114
      Ctl3D = True
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentCtl3D = False
      ParentFont = False
      TabOrder = 3
      object Label1: TLabel
        Left = 15
        Top = 86
        Width = 136
        Height = 13
        Caption = #49692#51004#47196' '#52636#47141#54633#45768#45796'.'
      end
      object Label3: TLabel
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
        Left = 82
        Top = 29
        Width = 54
        Height = 17
        Hint = 'JOBTYPE_CD'
        Caption = #51649' '#51333
        TabOrder = 1
        OnClick = cbx_Dept_cdClick
      end
      object cbx_Nm: TCheckBox
        Left = 204
        Top = 29
        Width = 60
        Height = 17
        Hint = 'NM'
        Caption = #49457' '#47749
        TabOrder = 2
        OnClick = cbx_Dept_cdClick
      end
      object cbx_Id: TCheckBox
        Left = 266
        Top = 29
        Width = 75
        Height = 17
        Hint = 'ID'
        Caption = #44060#51064#48264#54840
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
        Left = 144
        Top = 29
        Width = 54
        Height = 17
        Hint = 'POSRK_CD'
        Caption = #51649' '#44553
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
    object GroupBox1: TGroupBox
      Left = 1
      Top = 1
      Width = 607
      Height = 114
      Ctl3D = True
      ParentCtl3D = False
      TabOrder = 0
      object Label26: TLabel
        Left = 23
        Top = 28
        Width = 60
        Height = 13
        Caption = #46041#50896#44396#48516
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label59: TLabel
        Left = 321
        Top = 84
        Width = 46
        Height = 13
        Caption = #50672'  '#52264
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label9: TLabel
        Left = 201
        Top = 51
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
      object Label11: TLabel
        Left = 201
        Top = 79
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
      object Label2: TLabel
        Left = 321
        Top = 57
        Width = 45
        Height = 13
        Caption = #48512#49436#48324
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label32: TLabel
        Left = 321
        Top = 28
        Width = 46
        Height = 13
        Caption = #44400'  '#48324
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
      end
      object cbb_Dept: TComboBox
        Left = 372
        Top = 52
        Width = 219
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
        TabOrder = 10
        TabStop = False
        OnClick = cbb_DeptClick
        OnExit = cbb_DeptExit
        OnKeyPress = cbb_DeptKeyPress
      end
      object dblkcb_COST: TDBLookupComboBox
        Left = 372
        Top = 52
        Width = 219
        Height = 21
        ImeName = #54620#44397#50612'('#54620#44544')'
        KeyField = 'CCD'
        ListField = 'CODNAME'
        ListSource = GADMCOS.DS099
        TabOrder = 2
        OnEnter = dblkcb_COSTEnter
        OnKeyDown = dblkcb_COSTKeyDown
      end
      object CBoxYear: TComboBox
        Left = 372
        Top = 80
        Width = 89
        Height = 21
        Style = csDropDownList
        ImeName = #54620#44397#50612'('#54620#44544')'
        ItemHeight = 13
        TabOrder = 9
        OnKeyUp = CBoxYearKeyUp
        Items.Strings = (
          #51204#52404
          '0'#45380#52264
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
      object DTP2: TDateTimePicker
        Left = 214
        Top = 52
        Width = 95
        Height = 21
        Date = 38139.000000000000000000
        Time = 38139.000000000000000000
        ImeName = #54620#44397#50612'('#54620#44544')'
        TabOrder = 4
      end
      object DTP3: TDateTimePicker
        Left = 105
        Top = 80
        Width = 95
        Height = 21
        Date = 38139.000000000000000000
        Time = 38139.000000000000000000
        ImeName = #54620#44397#50612'('#54620#44544')'
        TabOrder = 5
      end
      object DTP1: TDateTimePicker
        Left = 105
        Top = 52
        Width = 95
        Height = 21
        Date = 38139.868393634260000000
        Time = 38139.868393634260000000
        ImeName = #54620#44397#50612'('#54620#44544')'
        TabOrder = 7
      end
      object DTP4: TDateTimePicker
        Left = 214
        Top = 80
        Width = 95
        Height = 21
        Date = 38139.868396180560000000
        Time = 38139.868396180560000000
        ImeName = #54620#44397#50612'('#54620#44544')'
        TabOrder = 8
      end
      object chk_1: TCheckBox
        Left = 22
        Top = 55
        Width = 78
        Height = 17
        Caption = #51204#51077#51068#51088
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 3
      end
      object chk_2: TCheckBox
        Left = 22
        Top = 83
        Width = 80
        Height = 17
        Caption = #51204#52636#51068#51088
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 6
      end
      object DBLCBoxLu_VET_CLS: TDBLookupComboBox
        Left = 105
        Top = 24
        Width = 205
        Height = 21
        ImeName = #54620#44397#50612'('#54620#44544')'
        KeyField = 'CCD'
        ListField = 'CODNAME'
        ListSource = GADMCOS.DS051
        TabOrder = 0
        OnKeyUp = DBLCBoxLu_VET_CLSKeyUp
      end
      object DBLCBoxLu_MIL_CLS_CD: TDBLookupComboBox
        Left = 372
        Top = 24
        Width = 219
        Height = 21
        ImeName = #54620#44397#50612'('#54620#44544')'
        KeyField = 'CCD'
        ListField = 'CODNAME'
        ListSource = GADMCOS.DS013
        TabOrder = 1
        TabStop = False
        OnKeyUp = DBLCBoxLu_MIL_CLS_CDKeyUp
      end
    end
    object Panel4: TPanel
      Left = 1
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
    object Panel5: TPanel
      Left = 610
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
      TabOrder = 2
    end
  end
  object pl_Wait2: TPanel
    Left = 340
    Top = 262
    Width = 253
    Height = 56
    BevelInner = bvLowered
    BevelWidth = 2
    Color = 8421631
    TabOrder = 3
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
  object Panel1: TPanel
    Left = 0
    Top = 114
    Width = 972
    Height = 35
    Align = alTop
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = #44404#47548#52404
    Font.Style = []
    ParentFont = False
    TabOrder = 4
    object bbt_close: TBitBtn
      Left = 209
      Top = 4
      Width = 85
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
      Left = 23
      Top = 4
      Width = 85
      Height = 25
      Caption = #51312#54924'(&F)'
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
    object BitBtn1: TBitBtn
      Left = 109
      Top = 4
      Width = 100
      Height = 25
      Caption = '&EXCEL'#48320#54872
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 2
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
  object DS1: TDataSource
    DataSet = CDSet1
    Left = 495
    Top = 9
  end
  object SaveDialog1: TSaveDialog
    Filter = 'EXCEL FILE|*.xls'
    Options = [ofOverwritePrompt, ofHideReadOnly, ofEnableSizing]
    Left = 756
    Top = 94
  end
  object CDSet1: TADOQuery
    Connection = GADMCOS.ADOConn
    Parameters = <>
    SQL.Strings = (
      'SELECT'
      '   A.ID,'
      '   A.NM,'
      '   A.SSN,'
      '   A.DEPT_CD,'
      '   A.JOBTYPE_CD,'
      '   A.POSRK_CD,'
      '   A.ADDR_ZIP,'
      '   A.ADDR,'
      '   A.INTEL,'
      '   A.HOUSE_TEL,'
      '   A.PAGER_NO,'
      '   A.HPHONE_NO,'
      
        '   ISNULL(DATEDIFF(YY, SUBSTRING(B.MILSERVE_EDTE,1,4), CONVERT(D' +
        'ATETIME,  GETDATE())), 0)+1 YEAR,'
      '   B.*'
      'FROM GAINSAMT A, GAMILSET B'
      'WHERE A.ID = B.ID'
      'AND B.VET_OUT_DTE IS NULL')
    Left = 456
    Top = 8
    object CDSet1NO: TIntegerField
      Tag = 1
      DisplayLabel = #49692#49436
      FieldKind = fkCalculated
      FieldName = 'NO'
      Calculated = True
    end
    object CDSet1Lu_GAMILSET_MIL_OJT_CD: TStringField
      Tag = 1
      DisplayLabel = #51452#53945#44592
      FieldKind = fkLookup
      FieldName = 'Lu_GAMILSET_MIL_OJT_CD'
      LookupDataSet = GADMCOS.CDSet014
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'MIL_OJT_CD'
      Size = 50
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
      Size = 50
      Lookup = True
    end
    object CDSet1Lu_GAINSAMT_POSRK_CD: TStringField
      Tag = 1
      DisplayLabel = #51649#44553
      FieldKind = fkLookup
      FieldName = 'Lu_GAINSAMT_POSRK_CD'
      LookupDataSet = GADMCOS.CDSet007
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'POSRK_CD'
      Size = 50
      Lookup = True
    end
    object CDSet1Lu_GAMILSET_RK_CD: TStringField
      Tag = 1
      DisplayLabel = #44228#44553
      FieldKind = fkLookup
      FieldName = 'Lu_GAMILSET_RK_CD'
      LookupDataSet = GADMCOS.CDSet015
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'RK_CD'
      Size = 50
      Lookup = True
    end
    object CDSet1Lu_GAMILSET_MIL_CLS_CD: TStringField
      Tag = 1
      DisplayLabel = #44400#48324
      FieldKind = fkLookup
      FieldName = 'Lu_GAMILSET_MIL_CLS_CD'
      LookupDataSet = GADMCOS.CDSet013
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'MIL_CLS_CD'
      Size = 50
      Lookup = True
    end
    object CDSet1Lu_GAMILSET_SRVCECLS_CD: TStringField
      Tag = 1
      DisplayLabel = #50669#51333
      FieldKind = fkLookup
      FieldName = 'Lu_GAMILSET_SRVCECLS_CD'
      LookupDataSet = GADMCOS.CDSet017
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'SRVCECLS_CD'
      Size = 50
      Lookup = True
    end
    object CDSet1Lu_DEPT_CD: TStringField
      DisplayLabel = #48512#49436
      FieldKind = fkLookup
      FieldName = 'Lu_DEPT_CD'
      LookupDataSet = GADMCOS.CDSet099
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'DEPT_CD'
      Size = 50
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
    object CDSet1ID: TStringField
      FieldName = 'ID'
      Size = 5
    end
    object CDSet1NM: TStringField
      FieldName = 'NM'
      Size = 10
    end
    object CDSet1SSN: TStringField
      FieldName = 'SSN'
      Size = 13
    end
    object CDSet1DEPT_CD: TStringField
      FieldName = 'DEPT_CD'
      Size = 10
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
      FieldName = 'INTEL'
    end
    object CDSet1HOUSE_TEL: TStringField
      FieldName = 'HOUSE_TEL'
    end
    object CDSet1PAGER_NO: TStringField
      FieldName = 'PAGER_NO'
    end
    object CDSet1HPHONE_NO: TStringField
      FieldName = 'HPHONE_NO'
    end
    object CDSet1YEAR: TIntegerField
      FieldName = 'YEAR'
    end
    object CDSet1ID_1: TStringField
      FieldName = 'ID_1'
      Size = 5
    end
    object CDSet1MILSERVE_SDTE: TStringField
      FieldName = 'MILSERVE_SDTE'
      Size = 10
    end
    object CDSet1MILSERVE_EDTE: TStringField
      FieldName = 'MILSERVE_EDTE'
      Size = 10
    end
    object CDSet1MIL_CLS_CD: TStringField
      FieldName = 'MIL_CLS_CD'
    end
    object CDSet1MIL_OJT_CD: TStringField
      FieldName = 'MIL_OJT_CD'
    end
    object CDSet1RK_CD: TStringField
      FieldName = 'RK_CD'
    end
    object CDSet1MIL_NO: TStringField
      FieldName = 'MIL_NO'
    end
    object CDSet1MILDIS_CLS_CD: TStringField
      FieldName = 'MILDIS_CLS_CD'
    end
    object CDSet1MIL_NO_CD: TStringField
      FieldName = 'MIL_NO_CD'
    end
    object CDSet1EXEMP_GRD: TStringField
      FieldName = 'EXEMP_GRD'
    end
    object CDSet1EXEMP_DTE: TStringField
      FieldName = 'EXEMP_DTE'
      Size = 10
    end
    object CDSet1VET_CLS: TStringField
      FieldName = 'VET_CLS'
    end
    object CDSet1CALL_UNT_NM: TStringField
      FieldName = 'CALL_UNT_NM'
    end
    object CDSet1MIL_DIS_UNT: TStringField
      FieldName = 'MIL_DIS_UNT'
    end
    object CDSet1MIL_DIS_ORD: TStringField
      FieldName = 'MIL_DIS_ORD'
    end
    object CDSet1MIL_DIS_DUTY: TStringField
      FieldName = 'MIL_DIS_DUTY'
    end
    object CDSet1MIN_JOB_CD: TStringField
      FieldName = 'MIN_JOB_CD'
    end
    object CDSet1MIN_UNIT_CD: TStringField
      FieldName = 'MIN_UNIT_CD'
    end
    object CDSet1MIN_APP_YN: TStringField
      FieldName = 'MIN_APP_YN'
      Size = 1
    end
    object CDSet1MIN_CHEM_YN: TStringField
      FieldName = 'MIN_CHEM_YN'
      Size = 1
    end
    object CDSet1DTL_DEPT_NM: TStringField
      FieldName = 'DTL_DEPT_NM'
      Size = 50
    end
    object CDSet1DONG_CD: TStringField
      FieldName = 'DONG_CD'
    end
    object CDSet1APP_JOBTYPE_CD: TStringField
      FieldName = 'APP_JOBTYPE_CD'
    end
    object CDSet1APP_LIC_CD: TStringField
      FieldName = 'APP_LIC_CD'
    end
    object CDSet1APP_LIC_ORG: TStringField
      FieldName = 'APP_LIC_ORG'
    end
    object CDSet1APP_LIC_YR: TStringField
      FieldName = 'APP_LIC_YR'
      Size = 4
    end
    object CDSet1VET_IN_DTE: TStringField
      FieldName = 'VET_IN_DTE'
      Size = 10
    end
    object CDSet1VET_OUT_DTE: TStringField
      FieldName = 'VET_OUT_DTE'
      Size = 10
    end
    object CDSet1MIN_NEW_DTE: TStringField
      FieldName = 'MIN_NEW_DTE'
      Size = 10
    end
    object CDSet1MIN_IN_DTE: TStringField
      FieldName = 'MIN_IN_DTE'
      Size = 10
    end
    object CDSet1MIN_OUT_DTE: TStringField
      FieldName = 'MIN_OUT_DTE'
      Size = 10
    end
    object CDSet1CALL_MAN_IDTE: TStringField
      FieldName = 'CALL_MAN_IDTE'
      Size = 10
    end
    object CDSet1CALL_MAN_ODTE: TStringField
      FieldName = 'CALL_MAN_ODTE'
    end
    object CDSet1TEL: TStringField
      FieldName = 'TEL'
    end
    object CDSet1APP_LIC_NO: TStringField
      FieldName = 'APP_LIC_NO'
    end
    object CDSet1EDIT_DTE: TStringField
      FieldName = 'EDIT_DTE'
      Size = 10
    end
    object CDSet1EDIT_ID: TStringField
      FieldName = 'EDIT_ID'
      Size = 5
    end
    object CDSet1FLAG: TStringField
      FieldName = 'FLAG'
      Size = 1
    end
    object CDSet1APP_CLS: TStringField
      FieldName = 'APP_CLS'
    end
    object CDSet1MIN_YR: TIntegerField
      FieldName = 'MIN_YR'
    end
    object CDSet1ADDR_1: TStringField
      FieldName = 'ADDR_1'
      Size = 50
    end
    object CDSet1MIN_DUTY: TStringField
      FieldName = 'MIN_DUTY'
    end
    object CDSet1MIL_OJT_NM: TStringField
      FieldName = 'MIL_OJT_NM'
    end
    object CDSet1SRVCECLS_CD: TStringField
      FieldName = 'SRVCECLS_CD'
    end
  end
  object AdvExcel1: TAdvExcel
    ExeName = 'Excel'
    FilterReturnedData = False
    StripCRLF = False
    Left = 855
    Top = 122
  end
end
