object GA3100S: TGA3100S
  Left = 420
  Top = 325
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsSingle
  Caption = 'GA3100S '#48156#47161#54788#54889#51064#49604
  ClientHeight = 414
  ClientWidth = 707
  Color = clBtnFace
  Font.Charset = ANSI_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = #44404#47548#52404
  Font.Style = []
  FormStyle = fsMDIChild
  KeyPreview = True
  OldCreateOrder = True
  Position = poScreenCenter
  Visible = True
  OnClose = FormClose
  OnKeyDown = FormKeyDown
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 12
  object grpbx_3: TGroupBox
    Left = 237
    Top = 46
    Width = 469
    Height = 244
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = #44404#47548#52404
    Font.Style = []
    ParentFont = False
    TabOrder = 8
    object Label17: TLabel
      Left = 40
      Top = 141
      Width = 30
      Height = 13
      Caption = #51649#51333
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label19: TLabel
      Left = 256
      Top = 141
      Width = 30
      Height = 13
      Caption = #51649#44553
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label12: TLabel
      Left = 40
      Top = 90
      Width = 30
      Height = 13
      Caption = #49548#49549
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object cbb_DEPT2: TComboBox
      Left = 80
      Top = 85
      Width = 160
      Height = 21
      Color = 14548991
      DropDownCount = 30
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ImeMode = imSHanguel
      ImeName = #54620#44397#50612'('#54620#44544')'
      ItemHeight = 13
      ParentFont = False
      TabOrder = 2
      TabStop = False
      OnExit = cbb_DEPT2Exit
      OnKeyPress = cbb_DEPT2KeyPress
    end
    object DBLCBox099_2: TDBLookupComboBox
      Left = 80
      Top = 85
      Width = 160
      Height = 21
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'CCD'
      ListField = 'CODNAME'
      ListSource = GADMCOS.DS099
      ParentFont = False
      TabOrder = 3
      OnEnter = DBLCBox099_2Enter
      OnKeyDown = DBLCBox099_2KeyDown
    end
    object DBLCBox005_2: TDBLookupComboBox
      Left = 80
      Top = 137
      Width = 160
      Height = 21
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'CCD'
      ListField = 'CODNAME'
      ListSource = GADMCOS.DS005
      ParentFont = False
      TabOrder = 0
      OnClick = DBLCBox005_2Click
      OnExit = DBLCBox005_2Exit
      OnKeyDown = DBLCBox005_2KeyDown
    end
    object DBLCBox0507_2: TDBLookupComboBox
      Left = 296
      Top = 137
      Width = 160
      Height = 21
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'POSRK_CD'
      ListField = 'NM'
      ListSource = GADMCOS.DS0507
      ParentFont = False
      TabOrder = 1
      OnKeyDown = DBLCBox0507_2KeyDown
    end
  end
  object grpbx_2: TGroupBox
    Left = 237
    Top = 46
    Width = 469
    Height = 244
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = #44404#47548#52404
    Font.Style = []
    ParentFont = False
    TabOrder = 7
    object Label8: TLabel
      Left = 40
      Top = 39
      Width = 30
      Height = 13
      Caption = #49548#49549
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label10: TLabel
      Left = 40
      Top = 79
      Width = 30
      Height = 13
      Caption = #51649#51333
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label16: TLabel
      Left = 245
      Top = 127
      Width = 8
      Height = 13
      Caption = '~'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label18: TLabel
      Left = 245
      Top = 216
      Width = 8
      Height = 13
      Caption = '~'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label11: TLabel
      Left = 245
      Top = 172
      Width = 8
      Height = 13
      Caption = '~'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object cbb_DEPT1: TComboBox
      Left = 80
      Top = 34
      Width = 160
      Height = 21
      Color = 14548991
      DropDownCount = 30
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ImeMode = imSHanguel
      ImeName = #54620#44397#50612'('#54620#44544')'
      ItemHeight = 13
      ParentFont = False
      TabOrder = 1
      TabStop = False
      OnExit = cbb_DEPT1Exit
      OnKeyPress = cbb_DEPT1KeyPress
    end
    object DBLCBox099_1: TDBLookupComboBox
      Left = 80
      Top = 34
      Width = 160
      Height = 21
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'CCD'
      ListField = 'CODNAME'
      ListSource = GADMCOS.DS099
      ParentFont = False
      TabOrder = 0
      OnEnter = DBLCBox099_1Enter
      OnKeyDown = DBLCBox099_1KeyDown
    end
    object DBLCBox005_1: TDBLookupComboBox
      Left = 80
      Top = 75
      Width = 160
      Height = 21
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'CCD'
      ListField = 'CODNAME'
      ListSource = GADMCOS.DS005
      ParentFont = False
      TabOrder = 2
      OnKeyDown = DBLCBox005_1KeyDown
    end
    object DTP_1From: TDateTimePicker
      Left = 141
      Top = 123
      Width = 99
      Height = 21
      Date = 38139.578402893500000000
      Time = 38139.578402893500000000
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      TabOrder = 4
    end
    object DTP_1To: TDateTimePicker
      Left = 261
      Top = 123
      Width = 99
      Height = 21
      Date = 38139.578402893500000000
      Time = 38139.578402893500000000
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      TabOrder = 5
    end
    object chk1: TCheckBox
      Left = 40
      Top = 125
      Width = 96
      Height = 17
      Caption = #52572#52488#51076#50857#51068
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 3
    end
    object DTP_4From: TDateTimePicker
      Left = 141
      Top = 212
      Width = 99
      Height = 21
      Date = 38139.578402893500000000
      Time = 38139.578402893500000000
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      TabOrder = 7
    end
    object DTP_4To: TDateTimePicker
      Left = 261
      Top = 212
      Width = 99
      Height = 21
      Date = 38139.578402893500000000
      Time = 38139.578402893500000000
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      TabOrder = 8
    end
    object chk3: TCheckBox
      Left = 40
      Top = 214
      Width = 65
      Height = 17
      Caption = #48156#47161#51068
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 6
    end
    object DTP_3From: TDateTimePicker
      Left = 141
      Top = 168
      Width = 99
      Height = 21
      Date = 38139.578402893500000000
      Time = 38139.578402893500000000
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      TabOrder = 9
    end
    object DTP_3To: TDateTimePicker
      Left = 261
      Top = 168
      Width = 99
      Height = 21
      Date = 38139.578402893500000000
      Time = 38139.578402893500000000
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      TabOrder = 10
    end
    object chk2: TCheckBox
      Left = 40
      Top = 170
      Width = 65
      Height = 17
      Caption = #51076#50857#51068
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 11
    end
  end
  object grpbx_1: TGroupBox
    Left = 237
    Top = 46
    Width = 469
    Height = 244
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clNavy
    Font.Height = -12
    Font.Name = #44404#47548#52404
    Font.Style = []
    ParentFont = False
    TabOrder = 2
    object Label1: TLabel
      Left = 26
      Top = 63
      Width = 44
      Height = 13
      Alignment = taRightJustify
      AutoSize = False
      Caption = #49548'   '#49549
      Font.Charset = ANSI_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = 'Arial'
      Font.Style = []
      ParentFont = False
    end
    object Label2: TLabel
      Left = 26
      Top = 92
      Width = 44
      Height = 13
      Alignment = taRightJustify
      AutoSize = False
      Caption = #51649'   '#51333
      Font.Charset = ANSI_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = 'Arial'
      Font.Style = []
      ParentFont = False
    end
    object Label3: TLabel
      Left = 245
      Top = 63
      Width = 48
      Height = 13
      Alignment = taRightJustify
      AutoSize = False
      Caption = #51649'   '#44553
      Font.Charset = ANSI_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = 'Arial'
      Font.Style = []
      ParentFont = False
    end
    object Label4: TLabel
      Left = 246
      Top = 92
      Width = 47
      Height = 13
      Alignment = taRightJustify
      AutoSize = False
      Caption = #51649'   '#47924
      Font.Charset = ANSI_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = 'Arial'
      Font.Style = []
      ParentFont = False
    end
    object Label5: TLabel
      Left = 218
      Top = 123
      Width = 7
      Height = 15
      Caption = '~'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Arial'
      Font.Style = []
      ParentFont = False
    end
    object Label6: TLabel
      Left = 54
      Top = 151
      Width = 48
      Height = 15
      Caption = #48156#47161#44396#48516
      Font.Charset = ANSI_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = 'Arial'
      Font.Style = []
      ParentFont = False
    end
    object Label7: TLabel
      Left = 218
      Top = 181
      Width = 7
      Height = 15
      Caption = '~'
      Font.Charset = ANSI_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = 'Arial'
      Font.Style = []
      ParentFont = False
    end
    object DTP_indate1: TDateTimePicker
      Left = 113
      Top = 119
      Width = 99
      Height = 23
      Date = 38139.578402893500000000
      Time = 38139.578402893500000000
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Arial'
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      TabOrder = 6
    end
    object cbb_Dept: TComboBox
      Left = 80
      Top = 59
      Width = 160
      Height = 21
      Color = 14548991
      DropDownCount = 30
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ImeMode = imSHanguel
      ImeName = #54620#44397#50612'('#54620#44544')'
      ItemHeight = 13
      ParentFont = False
      TabOrder = 1
      TabStop = False
      OnExit = cbb_DeptExit
      OnKeyPress = cbb_DeptKeyPress
    end
    object DBLCBox099: TDBLookupComboBox
      Left = 80
      Top = 59
      Width = 160
      Height = 23
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Arial'
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'CCD'
      ListField = 'CODNAME'
      ListSource = GADMCOS.DS099
      ParentFont = False
      TabOrder = 0
      OnEnter = DBLCBox099Enter
      OnKeyDown = DBLCBox099KeyDown
    end
    object DBLCBox005: TDBLookupComboBox
      Left = 80
      Top = 87
      Width = 160
      Height = 23
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Arial'
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'CCD'
      ListField = 'CODNAME'
      ListSource = GADMCOS.DS005
      ParentFont = False
      TabOrder = 2
      OnClick = DBLCBox005Click
      OnExit = DBLCBox005Click
      OnKeyDown = DBLCBox005KeyDown
    end
    object DBLCBox0507: TDBLookupComboBox
      Left = 296
      Top = 59
      Width = 160
      Height = 23
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Arial'
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'CCD'
      ListField = 'CODNAME'
      ListSource = GADMCOS.DS007
      ParentFont = False
      TabOrder = 3
      OnKeyDown = DBLCBox0507KeyDown
    end
    object DBLCBox009: TDBLookupComboBox
      Left = 296
      Top = 87
      Width = 160
      Height = 23
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Arial'
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'CCD'
      ListField = 'CODNAME'
      ListSource = GADMCOS.DS009
      ParentFont = False
      TabOrder = 4
      OnKeyDown = DBLCBox009KeyDown
    end
    object DTP_indate2: TDateTimePicker
      Left = 231
      Top = 119
      Width = 99
      Height = 23
      Date = 38139.578402893500000000
      Time = 38139.578402893500000000
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Arial'
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      TabOrder = 7
    end
    object cbx_indate: TCheckBox
      Left = 41
      Top = 122
      Width = 65
      Height = 17
      Caption = #51077' '#49324' '#51068
      Font.Charset = ANSI_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = 'Arial'
      Font.Style = []
      ParentFont = False
      TabOrder = 5
    end
    object DTP_2From: TDateTimePicker
      Left = 113
      Top = 178
      Width = 99
      Height = 23
      Date = 38139.578402893500000000
      Time = 38139.578402893500000000
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Arial'
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      TabOrder = 10
    end
    object DTP_2To: TDateTimePicker
      Left = 231
      Top = 178
      Width = 99
      Height = 23
      Date = 38139.578402893500000000
      Time = 38139.578402893500000000
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Arial'
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      TabOrder = 11
    end
    object DBLCBox: TDBLookupComboBox
      Left = 113
      Top = 148
      Width = 130
      Height = 23
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Arial'
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'CCD'
      ListField = 'CODNAME'
      ParentFont = False
      TabOrder = 8
      OnKeyDown = DBLCBoxKeyDown
    end
    object cbx_date: TCheckBox
      Left = 41
      Top = 181
      Width = 65
      Height = 17
      Caption = #48156' '#47161' '#51068
      Font.Charset = ANSI_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = 'Arial'
      Font.Style = []
      ParentFont = False
      TabOrder = 9
    end
    object cbx_YN: TCheckBox
      Left = 256
      Top = 151
      Width = 74
      Height = 19
      Caption = #49849#44553#51228#50808
      Color = clBtnFace
      Font.Charset = ANSI_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = 'Arial'
      Font.Style = []
      ParentColor = False
      ParentFont = False
      TabOrder = 12
    end
  end
  object gbx_3401B: TGroupBox
    Left = 237
    Top = 294
    Width = 469
    Height = 119
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clNavy
    Font.Height = -12
    Font.Name = #44404#47548#52404
    Font.Style = []
    ParentFont = False
    TabOrder = 3
    object Label9: TLabel
      Left = 332
      Top = 73
      Width = 102
      Height = 15
      Caption = #49692#51004#47196' '#52636#47141#54633#45768#45796'.'
      Font.Charset = ANSI_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = 'Arial'
      Font.Style = []
      ParentFont = False
    end
    object Label13: TLabel
      Left = 94
      Top = 71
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
      Left = 172
      Top = 71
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
      Left = 249
      Top = 71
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
      Left = 108
      Top = 41
      Width = 56
      Height = 17
      Hint = 'JOBTYPE_CD'
      Caption = #51649'  '#51333
      Font.Charset = ANSI_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = 'Arial'
      Font.Style = []
      ParentFont = False
      TabOrder = 1
      OnClick = cbx_Dept_cdClick
    end
    object cbx_Nm: TCheckBox
      Left = 177
      Top = 41
      Width = 58
      Height = 17
      Hint = 'NM'
      Caption = #49457'  '#47749
      Font.Charset = ANSI_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = 'Arial'
      Font.Style = []
      ParentFont = False
      TabOrder = 2
      OnClick = cbx_Dept_cdClick
    end
    object cbx_Id: TCheckBox
      Left = 240
      Top = 41
      Width = 80
      Height = 17
      Hint = 'ID'
      Caption = #44060#51064#48264#54840
      Font.Charset = ANSI_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = 'Arial'
      Font.Style = []
      ParentFont = False
      TabOrder = 3
      OnClick = cbx_Dept_cdClick
    end
    object pn_Seq1: TPanel
      Left = 31
      Top = 69
      Width = 62
      Height = 21
      BevelInner = bvLowered
      BevelOuter = bvNone
      Color = clBlack
      Font.Charset = ANSI_CHARSET
      Font.Color = clYellow
      Font.Height = -12
      Font.Name = 'Arial'
      Font.Style = []
      ParentFont = False
      TabOrder = 5
    end
    object pn_Seq3: TPanel
      Left = 187
      Top = 69
      Width = 62
      Height = 21
      BevelInner = bvLowered
      BevelOuter = bvNone
      Color = clBlack
      Font.Charset = ANSI_CHARSET
      Font.Color = clYellow
      Font.Height = -12
      Font.Name = 'Arial'
      Font.Style = []
      ParentFont = False
      TabOrder = 7
    end
    object cbx_Dept_cd: TCheckBox
      Left = 31
      Top = 41
      Width = 64
      Height = 17
      Hint = 'DEPT_CD'
      Caption = #48512#49436#47749
      Font.Charset = ANSI_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = 'Arial'
      Font.Style = []
      ParentFont = False
      TabOrder = 0
      OnClick = cbx_Dept_cdClick
    end
    object cbx_Posrk_cd: TCheckBox
      Left = 321
      Top = 41
      Width = 57
      Height = 17
      Hint = 'POSRK_CD'
      Caption = #51649'  '#44553
      Font.Charset = ANSI_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = 'Arial'
      Font.Style = []
      ParentFont = False
      TabOrder = 4
      OnClick = cbx_Dept_cdClick
    end
    object pn_Seq4: TPanel
      Left = 264
      Top = 69
      Width = 62
      Height = 21
      BevelInner = bvLowered
      BevelOuter = bvNone
      Color = clBlack
      Font.Charset = ANSI_CHARSET
      Font.Color = clYellow
      Font.Height = -12
      Font.Name = 'Arial'
      Font.Style = []
      ParentFont = False
      TabOrder = 8
    end
    object pn_Seq2: TPanel
      Left = 109
      Top = 69
      Width = 62
      Height = 21
      BevelInner = bvLowered
      BevelOuter = bvNone
      Color = clBlack
      Font.Charset = ANSI_CHARSET
      Font.Color = clYellow
      Font.Height = -12
      Font.Name = 'Arial'
      Font.Style = []
      ParentFont = False
      TabOrder = 6
    end
  end
  object rg_1: TRadioGroup
    Left = 0
    Top = 46
    Width = 231
    Height = 367
    Font.Charset = ANSI_CHARSET
    Font.Color = clNavy
    Font.Height = -12
    Font.Name = 'Arial'
    Font.Style = []
    ItemIndex = 0
    Items.Strings = (
      #50900' '#51064#49324#48156#47161#49324#54637
      #51076#44592#44288#47532#54788#54889
      #49345#54984#44288#47532#45824#51109
      #51669#44228#54788#54889
      #44060#51064#48324' '#48156#47161#49324#54637' '#47749#49464#49436
      #48372#51649#51088#44288#47532#45824#51109
      #44060#51064#48324' '#44221#47141#54217#51221' '#47749#49464#49436)
    ParentFont = False
    TabOrder = 1
    OnClick = rg_1Click
  end
  object Panel2: TPanel
    Left = 0
    Top = 0
    Width = 707
    Height = 41
    Align = alTop
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = #44404#47548#52404
    Font.Style = []
    ParentFont = False
    TabOrder = 0
    object bbt_close: TBitBtn
      Left = 600
      Top = 8
      Width = 100
      Height = 25
      Caption = #51333#47308'(&X)'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Arial'
      Font.Style = []
      ParentFont = False
      TabOrder = 0
      OnClick = bbt_closeClick
      Glyph.Data = {
        36060000424D3606000000000000360400002800000020000000100000000100
        08000000000000020000730B0000730B00000001000000000000000000003300
        00006600000099000000CC000000FF0000000033000033330000663300009933
        0000CC330000FF33000000660000336600006666000099660000CC660000FF66
        000000990000339900006699000099990000CC990000FF99000000CC000033CC
        000066CC000099CC0000CCCC0000FFCC000000FF000033FF000066FF000099FF
        0000CCFF0000FFFF000000003300330033006600330099003300CC003300FF00
        330000333300333333006633330099333300CC333300FF333300006633003366
        33006666330099663300CC663300FF6633000099330033993300669933009999
        3300CC993300FF99330000CC330033CC330066CC330099CC3300CCCC3300FFCC
        330000FF330033FF330066FF330099FF3300CCFF3300FFFF3300000066003300
        66006600660099006600CC006600FF0066000033660033336600663366009933
        6600CC336600FF33660000666600336666006666660099666600CC666600FF66
        660000996600339966006699660099996600CC996600FF99660000CC660033CC
        660066CC660099CC6600CCCC6600FFCC660000FF660033FF660066FF660099FF
        6600CCFF6600FFFF660000009900330099006600990099009900CC009900FF00
        990000339900333399006633990099339900CC339900FF339900006699003366
        99006666990099669900CC669900FF6699000099990033999900669999009999
        9900CC999900FF99990000CC990033CC990066CC990099CC9900CCCC9900FFCC
        990000FF990033FF990066FF990099FF9900CCFF9900FFFF99000000CC003300
        CC006600CC009900CC00CC00CC00FF00CC000033CC003333CC006633CC009933
        CC00CC33CC00FF33CC000066CC003366CC006666CC009966CC00CC66CC00FF66
        CC000099CC003399CC006699CC009999CC00CC99CC00FF99CC0000CCCC0033CC
        CC0066CCCC0099CCCC00CCCCCC00FFCCCC0000FFCC0033FFCC0066FFCC0099FF
        CC00CCFFCC00FFFFCC000000FF003300FF006600FF009900FF00CC00FF00FF00
        FF000033FF003333FF006633FF009933FF00CC33FF00FF33FF000066FF003366
        FF006666FF009966FF00CC66FF00FF66FF000099FF003399FF006699FF009999
        FF00CC99FF00FF99FF0000CCFF0033CCFF0066CCFF0099CCFF00CCCCFF00FFCC
        FF0000FFFF0033FFFF0066FFFF0099FFFF00CCFFFF00FFFFFF00000080000080
        000000808000800000008000800080800000C0C0C00080808000191919004C4C
        4C00B2B2B200E5E5E500C8AC2800E0CC6600F2EABF00B59B2400D8E9EC009933
        6600D075A300ECC6D900646F710099A8AC00E2EFF10000000000000000000000
        0000000000000000000000000000000000000000000000000000000000000000
        0000000000000000000000000000000000000000000000000000E8E8E8E8E8E8
        EEE8E8E8E8E8E8E8E8E8E8E8E8E8E8E8EEE8E8E8E8E8E8E8E8E8E8E8E8EEE3AC
        E3EEE8E8E8E8E8E8E8E8E8E8E8EEE8ACE3EEE8E8E8E8E8E8E8E8E8EEE3E28257
        57E2ACE3EEE8E8E8E8E8E8EEE8E2818181E2ACE8EEE8E8E8E8E8E382578282D7
        578181E2E3E8E8E8E8E8E881818181D7818181E2E8E8E8E8E8E857828989ADD7
        57797979EEE8E8E8E8E88181DEDEACD781818181EEE8E8E8E8E857898989ADD7
        57AAAAA2D7ADE8E8E8E881DEDEDEACD781DEDE81D7ACE8E8E8E857898989ADD7
        57AACEA3AD10E8E8E8E881DEDEDEACD781DEAC81AC81E8E8E8E85789825EADD7
        57ABCFE21110E8E8E8E881DE8181ACD781ACACE28181E8E8E8E8578957D7ADD7
        57ABDE101010101010E881DE56D7ACD781ACDE818181818181E857898257ADD7
        57E810101010101010E881DE8156ACD781E381818181818181E857898989ADD7
        57E882101010101010E881DEDEDEACD781E381818181818181E857898989ADD7
        57ACEE821110E8E8E8E881DEDEDEACD781ACEE818181E8E8E8E857898989ADD7
        57ABE8AB8910E8E8E8E881DEDEDEACD781ACE3ACDE81E8E8E8E857828989ADD7
        57ACE8A3E889E8E8E8E88181DEDEACD781ACE381E8DEE8E8E8E8E8DE5E8288D7
        57A2A2A2E8E8E8E8E8E8E8DE8181DED781818181E8E8E8E8E8E8E8E8E8AC8257
        57E8E8E8E8E8E8E8E8E8E8E8E8AC818181E8E8E8E8E8E8E8E8E8}
      NumGlyphs = 2
    end
    object bbt_print: TBitBtn
      Tag = 2
      Left = 103
      Top = 8
      Width = 100
      Height = 25
      Caption = #51064#49604'(&P)'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Arial'
      Font.Style = []
      ParentFont = False
      TabOrder = 1
      OnClick = bbt_printClick
      Glyph.Data = {
        36030000424D3603000000000000360000002800000010000000100000000100
        18000000000000030000120B0000120B00000000000000000000FFFFFFFFFFFF
        FFFFFFC89662CA9865CA9765CA9765CA9765CA9764C99764C99764CA9865C895
        62FFFFFFFFFFFFFFFFFFA1A1A17A7A7A585858C79561F9F7F6F9F1ECF9F1EBF8
        F0E9F7EDE6F4EAE1F2E8DEFAF8F6C794612424244B4B4B9696966B6B6BA7A7A7
        B5B5B5818181AFACAAC5C0BDC5C0BDC5C0BDC5C0BDC5C0BDC5C0BDADAAA82C2C
        2CB5B5B59B9B9B232323707070B5B5B5B5B5B59595958181818181817979796E
        6E6E6161615252524343434242426E6E6EB5B5B5B5B5B5252525757575BBBBBB
        BBBBBB8D8D8DD4D4D4B9B9B9B9B9B9B9B9B9B9B9B9B9B9B9B9B9B9D3D3D38383
        83BBBBBBBBBBBB2A2A2A7A7A7AD7D7D7D7D7D7979797D8D8D8BFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFD7D7D78E8E8ED7D7D7D7D7D73F3F3F7E7E7EF9F9F9
        F9F9F9ABABABDFDFDFCBCBCBCBCBCBCBCBCBCBCBCBCBCBCBCBCBCBDFDFDFA3A3
        A3F9F9F9F9F9F9616161848484FCFCFCFCFCFCCBCBCBF2F2F2F2F2F2F2F2F2F2
        F2F2F2F2F2F2F2F2F2F2F2F2F2F2C6C6C6FCFCFCFCFCFC717171979797D2D2D2
        E8E8E87D7D7D7D7D7D7D7D7D7D7D7D7D7D7D7D7D7D7D7D7D7D7D7D7D7D7D7D7D
        7DE8E8E8C4C4C46D6D6DDDDDDD9A9A9ACCCCCCC78B4EF9F4EDFEE8D8FEE8D7FD
        E5D3FCE4D1FAE0C7F9DDC3FAF4EDC7854AC3C3C3747474CDCDCDFFFFFFCECECE
        878787C5894CF9F4EFFEE7D7FDE7D5FCE6D2FBE1CCF8DCC2F6DABDFAF4EFC483
        48616161BCBCBCFFFFFFFFFFFFFFFFFFFBFBFBC68C4FF9F4F0FCE6D3FDE7D3FB
        E3CDFAE0C8F5D6BBF3D4B5F8F4F0C4854AF9F9F9FFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFC88D51F9F5F1FCE3CFFCE4CFFAE1CAF9DDC4F4E9DFF7F2ECF5EFE9C380
        48FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFC88D52F9F5F1FCE3CDFBE3CDF9
        E0C8F8DCC2FDFBF8FCE6CDE2B684D5A884FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFC5884DF7F2ECF8F4EEF8F3EDF8F3EDF8F2ECF2E6D7E2B27DDB9569FDFB
        FAFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFE8CEB9D7AA7CC88C50C88C4FCA
        9155CB9055C5894DDDAF8DFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF}
    end
    object BitBtn1: TBitBtn
      Left = 203
      Top = 8
      Width = 100
      Height = 25
      Caption = '&Excel'#48320#54872
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Arial'
      Font.Style = []
      ParentFont = False
      TabOrder = 2
      OnClick = BitBtn1Click
      Glyph.Data = {
        36030000424D3603000000000000360000002800000010000000100000000100
        18000000000000030000120B0000120B00000000000000000000FFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFF5786585786585786585786585786585786585786
        58578658578658578658FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF578658EC
        F4EDEBF3ECE9F2E8E7F0E6E0ECE0D9E8DADAE9DBD8E7D9578658FFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFF578658E1FEE4E3FAE4E2F8E5E0F6E378B27B1E59
        27304E35D0EED5578658FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF578658E4
        FFE7768D77354B38354B38326C3556915F3B5940D0EED5578658FFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFF578658F3F9F4F1F7F26296676AB16F75C4812764
        328BAA8DD3F2D5578658FFFFFF52483E52483E52483E52483E52483E578658F8
        FBF9F7FAF8DBFFDC44834B569D5EBDFFBEE3EEE4E0EBE1578658FFFFFF52483E
        D1B8A8D1B8A8D1B8A8D1B8A8578658FAFDFBF9FCFA57865895D49C3C83440E5C
        0FE5F0E6E3EEE4578658FFFFFF52483EFFEBDBFFFAE9A38873FFEBDB578658E7
        FFE97DA37F6BA87066A36BDBFFE0478A4C578257D5FED8578658FFFFFF52483E
        FDEDE0FFFAE9A38873FDEDE0578658FFFEFFFDFCFEFEFEFEFCFCFCF6F9F77646
        2EEEF5EEECF3EC578658FFFFFF52483EFFF2E5C4AB9B98877AFFF2E557865857
        865857865857865857865876462E76462E76462E578658578658FFFFFF52483E
        FFFFF7FFFEFEFFFEFDFFFDFDFFFEFEFFF6E252483EFFFFFF76462EFBAE87FBAE
        87FBAE8776462EFFFFFFFFFFFF52483EFFFFF7FFFEFDFFFCF952483E52483E52
        483E52483E76462E76462E76462EFBAE8776462E76462E76462EFFFFFF52483E
        FFFFF8DDCFC3FFFDF652483EF3DECFE7D5C452483EFFFFFFFFFFFFFBAE87FBAE
        8776462EFFFFFFFFFFFFFFFFFF52483EFFFFF9FFFFF4FFFDF652483EF3DECF52
        483EFFFFFFFFFFFFFFFFFFFBAE87FBAE8776462EFFFFFFFFFFFFFFFFFF52483E
        FFFFF7FFFFF7FFFEF252483E52483EFFFFFFFFFFFFFFFFFFFFFFFFFBAE87FBAE
        8776462EFFFFFFFFFFFFFFFFFF52483E52483E52483E52483E52483EFFFFFFFF
        FFFF76462E76462E76462E76462E76462EFFFFFFFFFFFFFFFFFF}
    end
    object bbt_Preview: TBitBtn
      Tag = 1
      Left = 3
      Top = 8
      Width = 100
      Height = 25
      Caption = #48120#47532#48372#44592
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Arial'
      Font.Style = []
      ParentFont = False
      TabOrder = 3
      OnClick = bbt_printClick
      Glyph.Data = {
        36030000424D3603000000000000360000002800000010000000100000000100
        18000000000000030000120B0000120B00000000000000000000FFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF1F4F994A9
        CBF9FAFCFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFB6C7E0335CA54880B94B73B3EFF2F8FFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFB8C9E15184BC7DB5D77FB5
        D65691C34572B1F5F7FBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFB9CBE2588EC18FC5DFA0D3E793C7E0619BC9466197F7F9FCFFFFFFFFFFFF
        D8E5F183ABD15A8FC14D87BE4C85BD5286BB4C81BB87BFDBA3D5E8A5D7E980BB
        DA3F65ACEDF1F7FFFFFFFFFFFFB9D1E6609AC86FA0CAA6C3DEE2EBF4E2EBF4A4
        BEDC538DC179B4D699CCE38DC4DE4F83BCEDF1F8FFFFFFFFFFFFD9E7F2659FCA
        A3C4DEFEFBF9FCF8F3FBF5EFFBF5EFFCF8F4FEFCFA5894C46FABD24073BEBBCD
        E3FFFFFFFFFFFFFFFFFF8BB9D876AAD1FDFBF9FBF5EFFAF4ECFAF4ECFAF4EDFA
        F4EDFBF6F0FEFCFA4F85BB6B95C5FFFFFFFFFFFFFFFFFFFFFFFF68A7CDACCCE4
        FCF7F1FAF3EBFAF3EBFAF3EBFAF4ECFAF4ECFAF4EDFCF8F3A5BFDC5589BEFFFF
        FFFFFFFFFFFFFFFFFFFF62A6CDE4EFF6FAF3ECFAF2EAFAF2EAFAF3EBFAF3EBFA
        F3ECFAF4ECFBF5EFE2EBF44D87BEFFFFFFFFFFFFFFFFFFFFFFFF63A8CFE5EFF7
        FAF3EBFAF2E9FAF2EAFAF2EAFAF3EBFAF3EBFAF3ECFBF5EEE2EBF4508BBFFFFF
        FFFFFFFFFFFFFFFFFFFF6CADD2AED1E6FBF6F0F9F1E8F9F2E9FAF2E9FAF2EAFA
        F3EBFAF3EBFCF7F2A7C4DF5B92C3FFFFFFFFFFFFFFFFFFFFFFFF91C2DD7DB6D7
        FDFAF7FAF3EBF9F1E8F9F2E9FAF2E9FAF2EAFBF5EEFDFBF971A4CD84AED2FFFF
        FFFFFFFFFFFFFFFFFFFFDCECF470B0D4A9CFE5FDFAF7FBF5EFFAF2EAFAF3EBFB
        F6F1FDFBF9A3C5DF639BC9D8E6F1FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFDCEC
        70B0D47DB7D7AFD1E6E5F0F7E4EFF6ACCEE477ADD267A1CCBAD3E7FFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDCECF491C3DD6DAED265A9CF63A7CE6A
        A8D08CBBD9DAE8F3FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF}
    end
  end
  object Panel5: TPanel
    Left = 0
    Top = 41
    Width = 120
    Height = 19
    BevelOuter = bvNone
    Caption = #52636#47141#47932#44396#48516
    Color = clNavy
    Font.Charset = ANSI_CHARSET
    Font.Color = clWhite
    Font.Height = -12
    Font.Name = 'Arial'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 5
  end
  object Panel3: TPanel
    Left = 237
    Top = 294
    Width = 120
    Height = 19
    BevelOuter = bvNone
    Caption = #52636#47141#49692' '#49440#53469
    Color = clNavy
    Font.Charset = ANSI_CHARSET
    Font.Color = clWhite
    Font.Height = -12
    Font.Name = 'Arial'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 6
  end
  object Panel1: TPanel
    Left = 237
    Top = 42
    Width = 120
    Height = 19
    BevelOuter = bvNone
    Caption = #51312#54924#51312#44148
    Color = clNavy
    Font.Charset = ANSI_CHARSET
    Font.Color = clWhite
    Font.Height = -12
    Font.Name = 'Arial'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 4
  end
  object Panel4: TPanel
    Left = 366
    Top = 61
    Width = 210
    Height = 19
    AutoSize = True
    BevelOuter = bvNone
    Caption = #52636#47141#47932#51012' '#49440#53469#54616#49901#49884#50724
    Font.Charset = ANSI_CHARSET
    Font.Color = 10485760
    Font.Height = -12
    Font.Name = 'Arial'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 9
  end
  object Memo1: TMemo
    Left = 616
    Top = 264
    Width = 81
    Height = 65
    ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
    Lines.Strings = (
      'Memo1')
    TabOrder = 10
    Visible = False
  end
  object DS8750R: TDataSource
    DataSet = CDSet8750R
    Left = 197
    Top = 216
  end
  object DS8740R: TDataSource
    DataSet = CDSet8740R
    Left = 197
    Top = 159
  end
  object DS8810R: TDataSource
    DataSet = CDSet8810R
    Left = 197
    Top = 51
  end
  object DS8710R: TDataSource
    DataSet = CDSet8710R
    Left = 197
    Top = 107
  end
  object DS8510R: TDataSource
    DataSet = CDSet8510R
    Left = 197
    Top = 319
  end
  object DS8350R: TDataSource
    DataSet = CDSet8350R
    Left = 197
    Top = 365
  end
  object CDSet8810R: TADOQuery
    Connection = GADMCOS.ADOConn
    Parameters = <>
    Left = 165
    Top = 51
    object CDSet8810RID: TStringField
      DisplayLabel = #44060#51064#48264#54840
      FieldName = 'ID'
    end
    object CDSet8810RM_NM: TStringField
      DisplayLabel = #49457#47749
      FieldName = 'NM'
    end
    object CDSet8810RDTE: TStringField
      DisplayLabel = #51068#51088
      FieldName = 'DTE'
      EditMask = '!0000-!90-!90;0;'
    end
    object CDSet8810RLu_BLN_CD: TStringField
      DisplayLabel = #49548#49549
      FieldKind = fkLookup
      FieldName = 'Lu_BLN_CD'
      LookupDataSet = GADMCOS.CDSet099
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'BLN_CD'
      Lookup = True
    end
    object CDSet8810RLu_JOBTYPE_CD: TStringField
      DisplayLabel = #51649#51333
      FieldKind = fkLookup
      FieldName = 'Lu_JOBTYPE_CD'
      LookupDataSet = GADMCOS.CDSet005
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'JOBTYPE_CD'
      Lookup = True
    end
    object CDSet8810RLu_POSRK_CD: TStringField
      DisplayLabel = #51649#44553
      FieldKind = fkLookup
      FieldName = 'Lu_POSRK_CD'
      LookupDataSet = GADMCOS.CDSet007
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'POSRK_CD'
      Lookup = True
    end
    object CDSet8810RLu_CLS_CD: TStringField
      DisplayLabel = #48156#47161#44396#48516
      FieldKind = fkLookup
      FieldName = 'Lu_CLS_CD'
      LookupDataSet = GADMCOS.CDSet010
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'CLS_CD'
      Lookup = True
    end
    object CDSet8810RCTNT: TStringField
      DisplayLabel = #48156#47161#49324#54637
      DisplayWidth = 200
      FieldName = 'CTNT'
      Size = 200
    end
    object CDSet8810RBLN_CD: TStringField
      FieldName = 'BLN_CD'
    end
    object CDSet8810RJOBTYPE_CD: TStringField
      FieldName = 'JOBTYPE_CD'
    end
    object CDSet8810RPOSRK_CD: TStringField
      FieldName = 'POSRK_CD'
    end
    object CDSet8810RCLS_CD: TStringField
      FieldName = 'CLS_CD'
    end
  end
  object CDSet8710R: TADOQuery
    Connection = GADMCOS.ADOConn
    Parameters = <>
    Left = 165
    Top = 107
    object CDSet8710Rid: TStringField
      DisplayLabel = #49457#47749
      FieldName = 'ID'
    end
    object CDSet8710Rnm: TStringField
      DisplayLabel = #49457#47749
      FieldName = 'NM'
    end
    object CDSet8710RJOBTYPE_CD: TStringField
      DisplayLabel = #51649#51333
      FieldName = 'JOBTYPE_CD'
    end
    object CDSet8710RDEPT_CD: TStringField
      DisplayLabel = #48512#49436
      FieldName = 'DEPT_CD'
    end
    object CDSet8710RDUTY_CD: TStringField
      DisplayLabel = #48372#51649#53076#46300
      FieldName = 'DUTY_CD'
    end
    object CDSet8710RCODNAME: TStringField
      DisplayLabel = #48372#51649#47749
      DisplayWidth = 50
      FieldName = 'CODNAME'
      Size = 50
    end
    object CDSet8710RPOS_SDTE: TStringField
      DisplayLabel = #52572#52488#51076#50857#51068
      FieldName = 'POS_SDTE'
      EditMask = '!9999-99-99;0; '
    end
    object CDSet8710RPOS_EDTE: TStringField
      DisplayLabel = #47564#47308#51068
      FieldName = 'POS_EDTE'
      EditMask = '!9999-99-99;0; '
    end
    object CDSet8710RPOS_DTE: TStringField
      DisplayLabel = #51076#50857#51068
      FieldName = 'POS_DTE'
      EditMask = '!9999-99-99;0; '
    end
  end
  object CDSet8740R: TADOQuery
    Connection = GADMCOS.ADOConn
    Parameters = <>
    Left = 165
    Top = 159
    object CDSet8740RID: TStringField
      DisplayLabel = #44060#51064#48264#54840
      FieldName = 'ID'
    end
    object CDSet8740RGIV_DTE: TStringField
      DisplayLabel = #54364#52285#51068#51088
      FieldName = 'GIV_DTE'
      EditMask = '!0000-!90-!90;0;_'
    end
    object CDSet8740RTHN_DEPT_CD: TStringField
      FieldName = 'THN_DEPT_CD'
    end
    object CDSet8740RLu_THN_JOBTYPE_CD: TStringField
      DisplayLabel = #45817#49884#51649#51333
      FieldKind = fkLookup
      FieldName = 'Lu_THN_JOBTYPE_CD'
      LookupDataSet = GADMCOS.CDSet005
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'THN_JOBTYPE_CD'
      Lookup = True
    end
    object CDSet8740RLu_THN_POSRK_CD: TStringField
      DisplayLabel = #51649#44553
      FieldKind = fkLookup
      FieldName = 'Lu_THN_POSRK_CD'
      LookupDataSet = GADMCOS.CDSet007
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'THN_POSRK_CD'
      Lookup = True
    end
    object CDSet8740RLu_THN_DEPT_CD: TStringField
      DisplayLabel = #45817#49884#49548#49549#48512#49436
      FieldKind = fkLookup
      FieldName = 'Lu_THN_DEPT_CD'
      LookupDataSet = GADMCOS.CDSet099
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'THN_DEPT_CD'
      Lookup = True
    end
    object CDSet8740RTHN_JOBTYPE_CD: TStringField
      FieldName = 'THN_JOBTYPE_CD'
    end
    object CDSet8740RNM: TStringField
      DisplayLabel = #49457#47749
      FieldName = 'NM'
    end
    object CDSet8740RAWARD_CD: TStringField
      FieldName = 'AWARD_CD'
    end
    object CDSet8740RLu_AWARD_CD: TStringField
      DisplayLabel = #49345#54984#47749
      FieldKind = fkLookup
      FieldName = 'Lu_AWARD_CD'
      LookupDataSet = GADMCOS.CDSet044
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'AWARD_CD'
      Lookup = True
    end
    object CDSet8740RGIV_ORGN_CD: TStringField
      FieldName = 'GIV_ORGN_CD'
    end
    object CDSet8740RLu_GIV_ORGN_CD: TStringField
      DisplayLabel = #49688#50668#44592#44288
      FieldKind = fkLookup
      FieldName = 'Lu_GIV_ORGN_CD'
      LookupDataSet = GADMCOS.CDSet032
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'GIV_ORGN_CD'
      Lookup = True
    end
    object CDSet8740RREM: TStringField
      DisplayLabel = #48708#44256
      FieldName = 'REM'
    end
    object CDSet8740RTHN_POSRK_CD: TStringField
      FieldName = 'THN_POSRK_CD'
    end
    object CDSet8740RJOBTYPE_CD: TStringField
      FieldName = 'JOBTYPE_CD'
    end
    object CDSet8740RPOSRK_CD: TStringField
      FieldName = 'POSRK_CD'
    end
    object CDSet8740RDEPT_CD: TStringField
      FieldName = 'DEPT_CD'
    end
  end
  object CDSet8750R: TADOQuery
    Connection = GADMCOS.ADOConn
    Parameters = <>
    Left = 165
    Top = 216
    object CDSet8750RID: TStringField
      DisplayLabel = #44060#51064#48264#54840
      FieldName = 'ID'
    end
    object CDSet8750RNM: TStringField
      DisplayLabel = #49457#47749
      FieldName = 'NM'
    end
    object CDSet8750RDEPT_CD: TStringField
      FieldName = 'DEPT_CD'
    end
    object CDSet8750RLu_DEPT_CD: TStringField
      DisplayLabel = #49548#49549#48512#49436#47749
      FieldKind = fkLookup
      FieldName = 'Lu_DEPT_CD'
      LookupDataSet = GADMCOS.CDSet099
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'DEPT_CD'
      Lookup = True
    end
    object CDSet8750RJOBTYPE_CD: TStringField
      FieldName = 'JOBTYPE_CD'
    end
    object CDSet8750RLu_JOBTYPE_CD: TStringField
      DisplayLabel = #51649#51333
      FieldKind = fkLookup
      FieldName = 'Lu_JOBTYPE_CD'
      LookupDataSet = GADMCOS.CDSet005
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'JOBTYPE_CD'
      Lookup = True
    end
    object CDSet8750RPOSRK_CD: TStringField
      FieldName = 'POSRK_CD'
    end
    object CDSet8750RLu_POSRK_CD: TStringField
      DisplayLabel = #51649#44553
      FieldKind = fkLookup
      FieldName = 'Lu_POSRK_CD'
      LookupDataSet = GADMCOS.CDSet007
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'POSRK_CD'
      Lookup = True
    end
    object CDSet8750RDTE: TStringField
      DisplayLabel = #51669#44228#51068#51088
      FieldName = 'DTE'
      EditMask = '!0000-!90-90;0;_'
    end
    object CDSet8750RLu_CD: TStringField
      DisplayLabel = #51669#44228#44396#48516
      FieldKind = fkLookup
      FieldName = 'Lu_CD'
      LookupDataSet = GADMCOS.CDSet033
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'CD'
      Lookup = True
    end
    object CDSet8750RCD: TStringField
      FieldName = 'CD'
    end
    object CDSet8750RPYSTEP_DTE: TStringField
      DisplayLabel = #54840#48393#49849#44553#44592#51456#51068
      FieldName = 'PYSTEP_DTE'
      EditMask = '!0000-!90;0;_'
    end
  end
  object CDSet8510R: TADOQuery
    Connection = GADMCOS.ADOConn
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT A.ID ID, A.BLN_CD BLN_CD, B.NM NM, B.POSRK_CD POSRK_CD,'
      '    B.DUTY_CD1 DUTY_CD1, B.BRTH BRTH, B.IN_DTE IN_DTE,'
      '    B.POSRK_DTE POSRK_DTE, B.POS_SDTE1 POS_SDTE1,'
      '    B.POS_DTE1 POS_DTE1, D.DEPT_NM DEPT_NM, A.DTE DTE,'
      '    E.SCHOLAR_CLS_CD SCHOLAR_CLS_CD, E.SUBJECT_CD SUBJECT_CD'
      'FROM'
      '('
      '  SELECT A.ID,A.DUTY_CD, A.BLN_CD BLN_CD, B.DTE DTE'
      '  FROM'
      '     ( SELECT DISTINCT ID,DUTY_CD,BLN_CD'
      '       FROM GAAPOINT'
      '     ) A, GAAPOINT B'
      '  WHERE A.ID = B.ID'
      '  AND A.DUTY_CD = B.DUTY_CD'
      '  AND A.BLN_CD = B.BLN_CD'
      '  GROUP BY A.ID,A.DUTY_CD,A.BLN_CD'
      ') A, GAINSAMT B, CCDEPART D,'
      '('
      
        '  SELECT B.ID ID,B.SCHOOL_NM_CD SCHOLAR_CLS_CD, B.SUBJECT_CD SUB' +
        'JECT_CD'
      '  FROM'
      '     ( SELECT ID, SCHOLAR_EDTE'
      '       FROM GASCHOLT'
      '       GROUP BY ID'
      '     ) A, GASCHOLT B'
      '  WHERE A.ID = B.ID'
      '  AND   A.SCHOLAR_EDTE = B.SCHOLAR_EDTE'
      ') E'
      'WHERE A.ID    = B.ID'
      'AND A.ID      =  E.ID'
      'AND A.BLN_CD  =  D.DEPT_CD'
      'AND A.DUTY_CD <> B.DUTY_CD1'
      'AND RET_DTE IS NULL'
      'ORDER BY A.ID, A.DTE DESC')
    Left = 165
    Top = 319
    object CDSet8510RLu_SCHOLAR_CLS_CD: TStringField
      FieldKind = fkLookup
      FieldName = 'Lu_SCHOLAR_CLS_CD'
      LookupDataSet = GADMCOS.CDSet001
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'SCHOLAR_CLS_CD'
      Size = 50
      Lookup = True
    end
    object CDSet8510RLu_SUBJECT_CD: TStringField
      FieldKind = fkLookup
      FieldName = 'Lu_SUBJECT_CD'
      LookupDataSet = GADMCOS.CDSet023
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'SUBJECT_CD'
      Size = 50
      Lookup = True
    end
    object CDSet8510RLu_BLN_CD: TStringField
      FieldKind = fkLookup
      FieldName = 'Lu_BLN_CD'
      LookupDataSet = GADMCOS.CDSet_dept
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'BLN_CD'
      Size = 50
      Lookup = True
    end
    object CDSet8510RCa_DUTY_CD: TStringField
      FieldKind = fkLookup
      FieldName = 'Ca_DUTY_CD'
      LookupDataSet = GADMCOS.CDSet008
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'DUTY_CD1'
      Size = 50
      Lookup = True
    end
    object CDSet8510RCa_POSRK: TStringField
      FieldKind = fkCalculated
      FieldName = 'Ca_POSRK'
      LookupDataSet = GADMCOS.CDSet007
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'POSRK_CD'
      Size = 100
      Calculated = True
    end
    object CDSet8510RID: TStringField
      DisplayLabel = #44060#51064#48264#54840
      FieldName = 'ID'
    end
    object CDSet8510RNM: TStringField
      DisplayLabel = #49457#47749
      FieldName = 'NM'
    end
    object CDSet8510RDUTY_CD1: TStringField
      DisplayLabel = #54788#48372#51649
      FieldName = 'DUTY_CD1'
    end
    object CDSet8510RBRTH: TStringField
      DisplayLabel = #49373#45380#50900#51068
      FieldName = 'BRTH'
      EditMask = '!9999-99-99;0; '
    end
    object CDSet8510RPOSRK_DTE: TStringField
      DisplayLabel = #54788#48372#51649#51076#50857#51068
      FieldName = 'POSRK_DTE'
      EditMask = '!9999-99-99;0; '
    end
    object CDSet8510RPOS_SDTE1: TStringField
      FieldName = 'POS_SDTE1'
      EditMask = '!9999-99-99;0; '
    end
    object CDSet8510RPOS_DTE1: TStringField
      FieldName = 'POS_DTE1'
      EditMask = '!9999-99-99;0; '
    end
    object CDSet8510RIN_DTE: TStringField
      DisplayLabel = #51077#49324#51068
      FieldName = 'IN_DTE'
    end
    object CDSet8510RDEPT_NM: TStringField
      DisplayLabel = #48512#49436
      FieldName = 'DEPT_NM'
    end
    object CDSet8510RDTE: TStringField
      FieldName = 'DTE'
      EditMask = '!9999-99-99;0; '
    end
    object CDSet8510RSCHOLAR_CLS_CD: TStringField
      DisplayLabel = #54617#44368#47749
      FieldName = 'SCHOLAR_CLS_CD'
    end
    object CDSet8510RSUBJECT_CD: TStringField
      DisplayLabel = #51204#44277#47749
      FieldName = 'SUBJECT_CD'
    end
    object CDSet8510RBLN_CD: TStringField
      FieldName = 'BLN_CD'
    end
    object CDSet8510RPOSRK_CD: TStringField
      FieldName = 'POSRK_CD'
      Size = 4
    end
  end
  object CDSet8350R: TADOQuery
    Connection = GADMCOS.ADOConn
    CursorType = ctStatic
    Parameters = <>
    Left = 166
    Top = 365
    object CDSet8350RLu_DEPT_CD: TStringField
      DisplayLabel = #49548#49549#48512#49436#47749
      FieldKind = fkLookup
      FieldName = 'Lu_DEPT_CD'
      LookupDataSet = GADMCOS.CDSet099
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'DEPT_CD'
      Lookup = True
    end
    object CDSet8350RLu_JOBTYPE_CD: TStringField
      DisplayLabel = #51649#51333
      FieldKind = fkLookup
      FieldName = 'Lu_JOBTYPE_CD'
      LookupDataSet = GADMCOS.CDSet005
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'JOBTYPE_CD'
      Lookup = True
    end
    object CDSet8350RLu_POSRK_CD: TStringField
      DisplayLabel = #51649#44553
      FieldKind = fkLookup
      FieldName = 'Lu_POSRK_CD'
      LookupDataSet = GADMCOS.CDSet007
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'POSRK_CD'
      Lookup = True
    end
    object CDSet8350RCa_Point: TFloatField
      FieldKind = fkCalculated
      FieldName = 'Ca_Point'
      Calculated = True
    end
    object CDSet8350RCa_Total: TFloatField
      FieldKind = fkCalculated
      FieldName = 'Ca_Total'
      Calculated = True
    end
    object CDSet8350RID: TStringField
      DisplayLabel = #44060#51064#48264#54840
      FieldName = 'ID'
      Size = 5
    end
    object CDSet8350RNM: TStringField
      DisplayLabel = #49457#47749
      FieldName = 'NM'
      Size = 10
    end
    object CDSet8350RIN_DTE: TStringField
      DisplayLabel = #51077#49324#51068#51088
      FieldName = 'IN_DTE'
    end
    object CDSet8350RSSN: TStringField
      FieldName = 'SSN'
      Size = 13
    end
    object CDSet8350RJOBTYPE_CD: TStringField
      FieldName = 'JOBTYPE_CD'
      Size = 4
    end
    object CDSet8350RPOSRK_CD: TStringField
      DisplayLabel = #54788#48372#51649
      FieldName = 'POSRK_CD'
      Size = 4
    end
    object CDSet8350RPOSRK_DTE: TStringField
      DisplayLabel = #54788#48372#51649#51076#50857#51068
      FieldName = 'POSRK_DTE'
      Size = 10
    end
    object CDSet8350RDEPT_CD: TStringField
      FieldName = 'DEPT_CD'
      Size = 10
    end
    object CDSet8350RSDTE: TStringField
      DisplayLabel = #51077#49324#51068#51088
      FieldName = 'SDTE'
      Size = 8
    end
    object CDSet8350REDTE: TStringField
      FieldName = 'EDTE'
      Size = 8
    end
    object CDSet8350RTERM: TIntegerField
      FieldName = 'TERM'
    end
    object CDSet8350RRATE: TBCDField
      FieldName = 'RATE'
      Precision = 12
      Size = 0
    end
    object CDSet8350RRATE2: TBCDField
      FieldName = 'RATE2'
      Precision = 4
      Size = 3
    end
  end
  object DS8500R: TDataSource
    DataSet = CDSet8500R
    Left = 197
    Top = 278
  end
  object CDSet8500R: TADOQuery
    Connection = GADMCOS.ADOConn
    Parameters = <>
    SQL.Strings = (
      ' SELECT '
      '    B.ID             M_ID,         '
      '    B.NM             M_NM,         '
      '    B.JOBTYPE_CD     M_JOBTYPE_CD, '
      '    B.POSRK_CD       M_POSRK_CD,   '
      '    B.PYSTEP         M_PYSTEP,     '
      '    B.DEPT_CD        M_DEPT_CD,    '
      '    B.IN_DTE         M_IN_DTE,     '
      '    B.POSRK_DTE      M_POSRK_DTE,  '
      '    B.BLN_DTE        M_BLN_DTE,    '
      '    B.NM             NM,           '
      '    B.DEPT_CD        DEPT_CD,      '
      '    A.ID             ID,           '
      '    A.DTE            DTE,          '
      '    A.CLS_CD         CLS_CD,       '
      '    A.JOBTYPE_CD     JOBTYPE_CD,   '
      '    A.POSRK_CD       POSRK_CD,     '
      '    A.DUTY_CD        DUTY_CD,      '
      '    A.PYSTEP         PYSTEP,       '
      '    A.BLN_CD         BLN_CD,       '
      '    A.WKAT_CD        WKAT_CD,      '
      '    A.CTNT           CTNT          '
      ' FROM  GAAPOINT A, GAINSAMT B  '
      ' WHERE B.ID = A.ID '
      ' AND B.POSRK_CD = '#39'11'#39' '
      ' AND B.DEPT_CD = '#39'11GA'#39' '
      '  ORDER BY ID,DTE DESC ')
    Left = 166
    Top = 278
    object CDSet8500RM_ID: TStringField
      DisplayLabel = #49324#48264
      FieldName = 'M_ID'
    end
    object CDSet8500RM_NM: TStringField
      DisplayLabel = #49457#47749
      FieldName = 'M_NM'
    end
    object CDSet8500RM_JOBTYPE_CD: TStringField
      FieldName = 'M_JOBTYPE_CD'
    end
    object CDSet8500RLu_M_JOBTYPE_CD: TStringField
      FieldKind = fkLookup
      FieldName = 'Lu_M_JOBTYPE_CD'
      LookupDataSet = GADMCOS.CDSet005
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'M_JOBTYPE_CD'
      Lookup = True
    end
    object CDSet8500RM_POSRK_CD: TStringField
      FieldName = 'M_POSRK_CD'
    end
    object CDSet8500RLu_M_POSRK_CD: TStringField
      FieldKind = fkLookup
      FieldName = 'Lu_M_POSRK_CD'
      LookupDataSet = GADMCOS.CDSet007
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'M_POSRK_CD'
      Lookup = True
    end
    object CDSet8500RM_PYSTEP: TStringField
      FieldName = 'M_PYSTEP'
    end
    object CDSet8500RM_DEPT_CD: TStringField
      FieldName = 'M_DEPT_CD'
    end
    object CDSet8500RLu_M_DEPT_CD: TStringField
      FieldKind = fkLookup
      FieldName = 'Lu_M_DEPT_CD'
      LookupDataSet = GADMCOS.CDSet099
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'M_DEPT_CD'
      Lookup = True
    end
    object CDSet8500RM_IN_DTE: TStringField
      FieldName = 'M_IN_DTE'
      EditMask = '!0000-!90-!90;0;_'
    end
    object CDSet8500RM_POSRK_DTE: TStringField
      FieldName = 'M_POSRK_DTE'
      EditMask = '!0000-!90-!90;0;_'
    end
    object CDSet8500RM_BLN_DTE: TStringField
      FieldName = 'M_BLN_DTE'
      EditMask = '!0000-!90-!90;0;_'
    end
    object CDSet8500RID: TStringField
      FieldName = 'ID'
    end
    object CDSet8500RDTE: TStringField
      DisplayLabel = #48156#47161#51068#51088
      FieldName = 'DTE'
      EditMask = '!0000-!90-!90;0;_'
    end
    object CDSet8500REDTE: TStringField
      DisplayLabel = #48156#47161#51333#47308#51068#51088
      DisplayWidth = 20
      FieldName = 'EDTE'
      Size = 10
    end
    object CDSet8500RCLS_CD: TStringField
      FieldName = 'CLS_CD'
    end
    object CDSet8500RLu_CLS_CD: TStringField
      DisplayLabel = #48156#47161#44396#48516
      FieldKind = fkLookup
      FieldName = 'Lu_CLS_CD'
      LookupDataSet = GADMCOS.CDSet010
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'CLS_CD'
      Lookup = True
    end
    object CDSet8500RJOBTYPE_CD: TStringField
      FieldName = 'JOBTYPE_CD'
    end
    object CDSet8500RLu_JOBTYPE_CD: TStringField
      DisplayLabel = #48156#47161#51649#51333
      FieldKind = fkLookup
      FieldName = 'Lu_JOBTYPE_CD'
      LookupDataSet = GADMCOS.CDSet005
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'JOBTYPE_CD'
      Lookup = True
    end
    object CDSet8500RPOSRK_CD: TStringField
      FieldName = 'POSRK_CD'
    end
    object CDSet8500RLu_POSRK_CD: TStringField
      DisplayLabel = #48156#47161#51649#44553
      FieldKind = fkLookup
      FieldName = 'Lu_POSRK_CD'
      LookupDataSet = GADMCOS.CDSet007
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'POSRK_CD'
      Lookup = True
    end
    object CDSet8500RDUTY_CD: TStringField
      FieldName = 'DUTY_CD'
    end
    object CDSet8500RPYSTEP: TStringField
      DisplayLabel = #54840#48393
      FieldName = 'PYSTEP'
    end
    object CDSet8500RLu_DUTY_CD: TStringField
      DisplayLabel = #48156#47161#51649#52293
      FieldKind = fkLookup
      FieldName = 'Lu_DUTY_CD'
      LookupDataSet = GADMCOS.CDSet008
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'DUTY_CD'
      Lookup = True
    end
    object CDSet8500RBLN_CD: TStringField
      FieldName = 'BLN_CD'
    end
    object CDSet8500RWKAT_CD: TStringField
      FieldName = 'WKAT_CD'
    end
    object CDSet8500RCTNT: TStringField
      DisplayLabel = #48156#47161#45236#50669
      FieldName = 'CTNT'
      Size = 150
    end
    object CDSet8500RLu_BLN_CD: TStringField
      DisplayLabel = #48156#47161#48512#49436
      FieldKind = fkLookup
      FieldName = 'Lu_BLN_CD'
      LookupDataSet = GADMCOS.CDSet099
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'BLN_CD'
      Lookup = True
    end
    object CDSet8500RLu_WKAT_CD: TStringField
      DisplayLabel = #48156#47161#44540#47924#51648
      FieldKind = fkLookup
      FieldName = 'Lu_WKAT_CD'
      LookupDataSet = GADMCOS.CDSet099
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'WKAT_CD'
      Lookup = True
    end
  end
end
