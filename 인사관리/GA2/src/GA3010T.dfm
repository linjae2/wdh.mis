object GA3010S: TGA3010S
  Left = 267
  Top = 172
  BorderIcons = []
  BorderStyle = bsSingle
  Caption = 'GA3010S '#48156#47161
  ClientHeight = 236
  ClientWidth = 993
  Color = clBtnFace
  Font.Charset = HANGEUL_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = #44404#47548#52404
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnClose = FormClose
  OnCloseQuery = FormCloseQuery
  OnCreate = FormCreate
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object GroupBox1: TGroupBox
    Left = 0
    Top = 0
    Width = 993
    Height = 236
    Align = alClient
    TabOrder = 0
    object Label85: TLabel
      Left = 9
      Top = 25
      Width = 60
      Height = 13
      Caption = #44060#51064#48264#54840
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label81: TLabel
      Left = 142
      Top = 25
      Width = 46
      Height = 13
      Caption = #49457'  '#47749
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label17: TLabel
      Left = 318
      Top = 25
      Width = 60
      Height = 13
      Caption = #48156#47161#44396#48516
      Color = clSilver
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
    end
    object Label19: TLabel
      Left = 542
      Top = 25
      Width = 60
      Height = 13
      Caption = #48156#47161#51068#51088
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label10: TLabel
      Left = 9
      Top = 81
      Width = 62
      Height = 13
      Caption = #51649'    '#51333
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label11: TLabel
      Left = 9
      Top = 105
      Width = 62
      Height = 13
      Caption = #51649'    '#44553
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label14: TLabel
      Left = 278
      Top = 56
      Width = 62
      Height = 13
      Caption = #51649'    '#47924
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label16: TLabel
      Left = 9
      Top = 56
      Width = 60
      Height = 13
      Caption = #49548#49549#48512#49436
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label2: TLabel
      Left = 278
      Top = 81
      Width = 61
      Height = 13
      Caption = #44540' '#47924' '#51648
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label12: TLabel
      Left = 542
      Top = 56
      Width = 62
      Height = 13
      Caption = #54840'    '#48393
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label1: TLabel
      Left = 542
      Top = 81
      Width = 60
      Height = 13
      Caption = #48156#47161#45236#50669
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label3: TLabel
      Left = 278
      Top = 105
      Width = 62
      Height = 13
      Caption = #51649'    '#52293
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object dbed_ID: TDBEdit
      Left = 74
      Top = 21
      Width = 57
      Height = 21
      TabStop = False
      Color = clSilver
      DataField = 'ID'
      DataSource = GA1000S.DSnm
      ImeName = #54620#44397#50612'('#54620#44544')'
      ReadOnly = True
      TabOrder = 14
    end
    object DBLCBox0507: TDBLookupComboBox
      Left = 74
      Top = 101
      Width = 190
      Height = 21
      DataField = 'POSRK_CD'
      DataSource = GA1000S.DS11
      DropDownRows = 4
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'POSRK_CD'
      ListField = 'NM'
      ListSource = GADMCOS.DS0507
      ParentShowHint = False
      ShowHint = True
      TabOrder = 5
      OnExit = DBLCBox0507Exit
      OnKeyDown = DBLCBox0507KeyDown
    end
    object DBLCBox005: TDBLookupComboBox
      Left = 74
      Top = 77
      Width = 190
      Height = 21
      DataField = 'JOBTYPE_CD'
      DataSource = GA1000S.DS11
      DropDownRows = 14
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'CCD'
      ListField = 'CODNAME'
      ListSource = GADMCOS.DS005
      TabOrder = 4
      OnClick = DBLCBox005Click
      OnExit = DBLCBox005Click
      OnKeyDown = DBLCBox005KeyDown
    end
    object dblcbx_DEPT_CD: TDBLookupComboBox
      Left = 74
      Top = 52
      Width = 190
      Height = 21
      DataField = 'BLN_CD'
      DataSource = GA1000S.DS11
      ImeMode = imSHanguel
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'CCD'
      ListField = 'CODNAME'
      ListSource = GADMCOS.DS_dept
      TabOrder = 2
      OnEnter = dblcbx_DEPT_CDEnter
      OnKeyDown = dblcbx_DEPT_CDKeyDown
    end
    object cbb_Dept: TComboBox
      Left = 74
      Top = 52
      Width = 190
      Height = 21
      DropDownCount = 14
      ImeMode = imSHanguel
      ImeName = #54620#44397#50612'('#54620#44544')'
      ItemHeight = 13
      TabOrder = 3
      OnExit = cbb_DeptExit
      OnKeyPress = cbb_DeptKeyPress
    end
    object dblcbx_COST_UNT_CD: TDBLookupComboBox
      Left = 346
      Top = 77
      Width = 190
      Height = 21
      DataField = 'WKAT_CD'
      DataSource = GA1000S.DS11
      DropDownRows = 14
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeMode = imSHanguel
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'CCD'
      ListField = 'CODNAME'
      ListSource = GADMCOS.DS_dept
      ParentFont = False
      TabOrder = 7
      OnEnter = dblcbx_DEPT_CDEnter
      OnKeyDown = dblcbx_COST_UNT_CDKeyDown
    end
    object cbb_Dept2: TComboBox
      Left = 346
      Top = 77
      Width = 190
      Height = 21
      DropDownCount = 14
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeMode = imSHanguel
      ImeName = #54620#44397#50612'('#54620#44544')'
      ItemHeight = 13
      ParentFont = False
      TabOrder = 8
      TabStop = False
      OnExit = cbb_Dept2Exit
      OnKeyPress = cbb_Dept2KeyPress
    end
    object DBLCBox008: TDBLookupComboBox
      Left = 346
      Top = 101
      Width = 190
      Height = 21
      DataField = 'DUTY_CD'
      DataSource = GA1000S.DS11
      DropDownRows = 14
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'CCD'
      ListField = 'CODNAME'
      ListSource = GADMCOS.DS008
      ParentFont = False
      TabOrder = 9
      OnEnter = DBLCBox008Enter
      OnKeyDown = DBLCBox008KeyDown
    end
    object dbed_NM: TDBEdit
      Left = 198
      Top = 21
      Width = 97
      Height = 21
      TabStop = False
      Color = clSilver
      DataField = 'NM'
      DataSource = GA1000S.DSnm
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 15
    end
    object DBLCBox010: TDBLookupComboBox
      Left = 382
      Top = 21
      Width = 153
      Height = 21
      Color = clWhite
      DataField = 'CLS_CD'
      DataSource = GA1000S.DS11
      DropDownRows = 14
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'CCD'
      ListField = 'CODNAME'
      ListSource = GADMCOS.DS010
      TabOrder = 0
      OnCloseUp = DBLCBox010CloseUp
    end
    object cbx_YN: TCheckBox
      Left = 734
      Top = 23
      Width = 96
      Height = 17
      TabStop = False
      Caption = #48156#47161#51333#47308#51068
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 17
      OnClick = cbx_YNClick
    end
    object dbed_PYSTEP: TDBEdit
      Left = 610
      Top = 52
      Width = 33
      Height = 21
      CharCase = ecUpperCase
      DataField = 'PYSTEP'
      DataSource = GA1000S.DS11
      ImeMode = imSAlpha
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 2
      TabOrder = 11
    end
    object dblcbx_JOB_CD: TDBLookupComboBox
      Left = 346
      Top = 52
      Width = 190
      Height = 21
      DataField = 'JOB_CD'
      DataSource = GA1000S.DS11
      DropDownRows = 14
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'CCD'
      ListField = 'CODNAME'
      ListSource = GADMCOS.DS009
      TabOrder = 6
      OnKeyDown = dblcbx_JOB_CDKeyDown
    end
    object bbt_save: TBitBtn
      Left = 739
      Top = 108
      Width = 75
      Height = 25
      Caption = #48156#47161'(&S)'
      TabOrder = 12
      OnClick = bbt_saveClick
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000130B0000130B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333330070
        7700333333337777777733333333008088003333333377F73377333333330088
        88003333333377FFFF7733333333000000003FFFFFFF77777777000000000000
        000077777777777777770FFFFFFF0FFFFFF07F3333337F3333370FFFFFFF0FFF
        FFF07F3FF3FF7FFFFFF70F00F0080CCC9CC07F773773777777770FFFFFFFF039
        99337F3FFFF3F7F777F30F0000F0F09999937F7777373777777F0FFFFFFFF999
        99997F3FF3FFF77777770F00F000003999337F773777773777F30FFFF0FF0339
        99337F3FF7F3733777F30F08F0F0337999337F7737F73F7777330FFFF0039999
        93337FFFF7737777733300000033333333337777773333333333}
      NumGlyphs = 2
    end
    object bbt_close: TBitBtn
      Left = 823
      Top = 108
      Width = 75
      Height = 25
      Caption = #51333#47308'(&X)'
      TabOrder = 13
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
    object DTP_from: TDateTimePicker
      Left = 608
      Top = 21
      Width = 97
      Height = 21
      Date = 36404.000000000000000000
      Time = 36404.000000000000000000
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 1
      OnExit = DTP_fromExit
    end
    object DTP_to: TDateTimePicker
      Left = 832
      Top = 21
      Width = 97
      Height = 21
      Date = 36404.000000000000000000
      Time = 36404.000000000000000000
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 16
      TabStop = False
    end
    object cbb_008: TComboBox
      Left = 346
      Top = 101
      Width = 190
      Height = 21
      DropDownCount = 14
      ImeMode = imSHanguel
      ImeName = #54620#44397#50612'('#54620#44544')'
      ItemHeight = 13
      TabOrder = 10
      OnExit = cbb_008Exit
      OnKeyPress = cbb_008KeyPress
    end
    object Memo1: TMemo
      Left = 24
      Top = 128
      Width = 705
      Height = 81
      ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
      Lines.Strings = (
        'Memo1')
      TabOrder = 18
    end
    object ed_CTNT: TDBEdit
      Left = 610
      Top = 77
      Width = 359
      Height = 21
      DataField = 'CTNT'
      DataSource = GA1000S.DS11
      ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
      TabOrder = 19
    end
  end
  object ADOQueryExecsql: TADOQuery
    Connection = GADMCOS.ADOConn
    Parameters = <>
    Left = 555
    Top = 27
  end
end
