object GA4250S: TGA4250S
  Left = 127
  Top = 90
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsSingle
  Caption = 'GA4250S '#44368#50977#49888#52397
  ClientHeight = 518
  ClientWidth = 934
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
  object Label11: TLabel
    Left = 55
    Top = 320
    Width = 113
    Height = 13
    Caption = #51032' '#44368#50977#49888#52397#49324#54637
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clNavy
    Font.Height = -13
    Font.Name = #44404#47548#52404
    Font.Style = [fsBold]
    ParentFont = False
  end
  object GroupBox1: TGroupBox
    Left = 0
    Top = 0
    Width = 934
    Height = 47
    Caption = #51312#54924#51312#44148
    TabOrder = 0
    object Label1: TLabel
      Left = 10
      Top = 21
      Width = 60
      Height = 13
      Caption = #44368#50977#44396#48516
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label2: TLabel
      Left = 233
      Top = 21
      Width = 75
      Height = 13
      Caption = #44368#50977#44284#51221#47749
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label10: TLabel
      Left = 525
      Top = 21
      Width = 60
      Height = 13
      Caption = #44368#50977#45380#46020
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label4: TLabel
      Left = 752
      Top = 20
      Width = 56
      Height = 13
      Caption = #44368#50977#52264#49688
      Enabled = False
    end
    object DBLCBox037: TDBLookupComboBox
      Left = 68
      Top = 17
      Width = 163
      Height = 21
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'CCD'
      ListField = 'CODNAME'
      ListSource = DS037
      TabOrder = 0
    end
    object DBLCBox_edu: TDBLookupComboBox
      Left = 307
      Top = 17
      Width = 215
      Height = 21
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'EDU_CRSE_CD'
      ListField = 'EDU_CRSE_NM'
      ListSource = DS_edu
      TabOrder = 1
      OnClick = bbt_findClick
    end
    object bbt_find: TBitBtn
      Left = 854
      Top = 12
      Width = 75
      Height = 25
      Caption = #51312#54924'(&F)'
      TabOrder = 5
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
    object SpinEd_Yr: TSpinEdit
      Left = 591
      Top = 17
      Width = 57
      Height = 22
      MaxLength = 4
      MaxValue = 2090
      MinValue = 1980
      TabOrder = 2
      Value = 2004
    end
    object ChkBox1: TCheckBox
      Left = 655
      Top = 19
      Width = 97
      Height = 17
      Caption = #52264#49688#48324#51312#54924
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 3
      OnClick = ChkBox1Click
    end
    object SpinEd_Chasu: TSpinEdit
      Left = 810
      Top = 15
      Width = 41
      Height = 22
      Enabled = False
      MaxLength = 4
      MaxValue = 100
      MinValue = 1
      TabOrder = 4
      Value = 1
    end
    object Panel5: TPanel
      Left = 0
      Top = 0
      Width = 73
      Height = 19
      AutoSize = True
      BevelOuter = bvNone
      Caption = #51312#54924#51312#44148
      Color = clNavy
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 6
    end
  end
  object GroupBox2: TGroupBox
    Left = 0
    Top = 46
    Width = 934
    Height = 87
    Caption = #49888#52397#49324#54637
    TabOrder = 1
    object Label3: TLabel
      Left = 246
      Top = 26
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
    object Label5: TLabel
      Left = 121
      Top = 27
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
    object Label6: TLabel
      Left = 608
      Top = 26
      Width = 46
      Height = 13
      Caption = #51649'  '#51333
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label7: TLabel
      Left = 390
      Top = 26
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
    object Label17: TLabel
      Left = 608
      Top = 53
      Width = 46
      Height = 13
      Caption = #51649'  '#44553
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label8: TLabel
      Left = 135
      Top = 62
      Width = 45
      Height = 13
      Caption = #44208#51116#51088
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      Visible = False
    end
    object Label9: TLabel
      Left = 11
      Top = 26
      Width = 60
      Height = 13
      Caption = #44368#50977#52264#49688
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object DBEd_NM: TDBEdit
      Left = 298
      Top = 23
      Width = 81
      Height = 21
      TabStop = False
      Color = clSilver
      DataField = 'NM'
      DataSource = DS_INSA
      ImeName = #54620#44397#50612'('#54620#44544')'
      ReadOnly = True
      TabOrder = 2
    end
    object DBEd_DEPT_CD: TDBEdit
      Left = 453
      Top = 23
      Width = 137
      Height = 21
      TabStop = False
      Color = clSilver
      DataField = 'Lu_DEPT_CD'
      DataSource = DS_INSA
      ImeName = #54620#44397#50612'('#54620#44544')'
      ReadOnly = True
      TabOrder = 3
    end
    object DBEd_JOB: TDBEdit
      Left = 658
      Top = 23
      Width = 121
      Height = 21
      TabStop = False
      Color = clSilver
      DataField = 'Lu_JOBTYPE_CD'
      DataSource = DS_INSA
      ImeName = #54620#44397#50612'('#54620#44544')'
      ReadOnly = True
      TabOrder = 4
    end
    object DBEd_POSRK: TDBEdit
      Left = 658
      Top = 51
      Width = 121
      Height = 21
      TabStop = False
      Color = clSilver
      DataField = 'Lu_POSRK_CD'
      DataSource = DS_INSA
      ImeName = #54620#44397#50612'('#54620#44544')'
      ReadOnly = True
      TabOrder = 5
    end
    object Ed_Emp_No: TEdit
      Left = 181
      Top = 23
      Width = 51
      Height = 21
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 5
      ReadOnly = True
      TabOrder = 0
      OnKeyPress = Ed_Emp_NoKeyPress
    end
    object Ed_APPR_ID: TEdit
      Left = 181
      Top = 56
      Width = 51
      Height = 21
      ImeName = #54620#44397#50612'('#54620#44544')'
      ReadOnly = True
      TabOrder = 1
      Visible = False
      OnKeyPress = Ed_APPR_IDKeyPress
    end
    object BitBtn3: TBitBtn
      Left = 238
      Top = 54
      Width = 75
      Height = 25
      Caption = #44368#50977#49888#52397
      TabOrder = 6
      OnClick = BitBtn3Click
    end
    object bbt_close: TBitBtn
      Left = 336
      Top = 54
      Width = 75
      Height = 25
      Caption = #51333#47308'(&X)'
      TabOrder = 7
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
    object DB_CHASU: TDBEdit
      Left = 74
      Top = 23
      Width = 28
      Height = 21
      TabStop = False
      Color = clSilver
      DataField = 'EDU_ORD_NUM'
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 8
    end
    object Panel1: TPanel
      Left = 0
      Top = 0
      Width = 73
      Height = 19
      AutoSize = True
      BevelOuter = bvNone
      Caption = #49888#52397#49324#54637
      Color = clNavy
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 9
    end
  end
  object DBGrid1: TDBGrid
    Left = 0
    Top = 134
    Width = 933
    Height = 178
    DataSource = DS1
    ImeName = #54620#44397#50612'('#54620#44544')'
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
    TabOrder = 2
    TitleFont.Charset = HANGEUL_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -13
    TitleFont.Name = #44404#47548#52404
    TitleFont.Style = []
    Columns = <
      item
        Expanded = False
        FieldName = 'Lu_EDU_CRSE_CD'
        Title.Caption = #44368#50977#44284#51221#47749
        Width = 142
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'EDU_CRSE_CD'
        Title.Caption = #44368#50977#44284#51221#53076#46300
        Width = 85
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'EDU_YR'
        Title.Caption = #44368#50977#45380#46020
        Width = 63
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'EDU_ORD_NUM'
        Title.Caption = #44368#50977#52264#49688
        Width = 61
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'EDU_PLACE'
        Title.Caption = #44368#50977#51109#49548
        Width = 192
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'EDU_SDTE'
        Title.Caption = #44368#50977#49884#51089#51068
        Width = 86
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'EDU_EDTE'
        Title.Caption = #44368#50977#51333#47308#51068
        Width = 84
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'LECT_NM'
        Title.Caption = #44053#49324#47749
        Width = 167
        Visible = True
      end>
  end
  object DBGrid_APPT: TDBGrid
    Left = 0
    Top = 341
    Width = 931
    Height = 178
    DataSource = DS_APPT
    ImeName = #54620#44397#50612'('#54620#44544')'
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
    ReadOnly = True
    TabOrder = 3
    TitleFont.Charset = HANGEUL_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -13
    TitleFont.Name = #44404#47548#52404
    TitleFont.Style = []
    Columns = <
      item
        Expanded = False
        FieldName = 'Lu_EDU_CRSE_CD'
        Title.Caption = #44368#50977#44284#51221#47749
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'EDU_CRSE_CD'
        Title.Caption = #44368#50977#44284#51221#53076#46300
        Width = 89
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'EDU_YR'
        Title.Caption = #44368#50977#45380#46020
        Width = 96
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'EDU_ORD_NUM'
        Title.Caption = #44368#50977#52264#49688
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'REQ_DTETM'
        Title.Caption = #49888#52397#51068#49884
        Width = 67
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'WORDER'
        Title.Caption = #45824#44592#49692#50948
        Width = 62
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'APPR_YN'
        Title.Caption = #48512#49436#51109#44208#51116#50668#48512
        Width = 105
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'APPR_ID'
        Title.Caption = #48512#49436#51109#44060#51064#48264#54840
        Visible = False
      end
      item
        Expanded = False
        FieldName = 'EDU_APPR_YN'
        Title.Caption = #44368#50977#49849#51064#50668#48512
        Width = 92
        Visible = True
      end>
  end
  object DBEdit1: TDBEdit
    Left = 1
    Top = 320
    Width = 53
    Height = 13
    TabStop = False
    BorderStyle = bsNone
    Color = clSilver
    DataField = 'NM'
    DataSource = DS_INSA
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clNavy
    Font.Height = -13
    Font.Name = #44404#47548#52404
    Font.Style = [fsBold]
    ImeName = #54620#44397#50612'('#54620#44544')'
    ParentFont = False
    ReadOnly = True
    TabOrder = 4
  end
  object BitBtn1: TBitBtn
    Left = 185
    Top = 314
    Width = 99
    Height = 25
    Caption = #44368#50977#49888#52397#52712#49548
    TabOrder = 5
    OnClick = BitBtn1Click
  end
  object DS_INSA: TDataSource
    Left = 132
    Top = 84
  end
  object EP_INSA: TEnteraProvider
    DeleteRPC.Index = 213
    DeleteRPC.Params = <
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'ID'
        ParamType = ptOldValue
      end>
    InsertRPC.Index = 92
    InsertRPC.Params = <
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'ID'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'NM'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'ENG_NM'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'HANMUN_NM'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'SSN'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'BRTH'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'SEX_CLS'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'JOBTYPE_CD'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'POSRK_CD'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'PYSTEP'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'DUTY_CD1'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'POS_DTE1'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'DUTY_CD2'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'POS_DTE2'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'DUTY_CD3'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'POS_DTE3'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'DUTY_CD4'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'POS_DTE4'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'DUTY_CD5'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'POS_DTE5'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'JOB_CD'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'JIK_CD'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'BRANCH_CD'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'COST_UNT_CD'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'ENTR_CLS_CD'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'PYSTEP_DTE'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'IN_DTE'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'BLN_DTE'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'POSRK_DTE'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'BOHUN_CD'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'BOHUN_NO'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'BOHUN_ORG'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'HDC_CD'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'HDC_TYPE'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'OFFI_SDTE'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'OFFI_EDTE'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'RET_DTE'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'ADDR1_CD'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'HOUSE_HNM'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'RELA_HCD'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'HOUSEH_NAM'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'BONKWAN'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'RLIGN_NM'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'HOBBY_CD'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'HOUSING_YN'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'MRY'
        ParamType = ptNewValue
      end
      item
        DataType = dtInteger
        FieldType = ftInteger
        ParamName = 'HGHT'
        ParamType = ptNewValue
      end
      item
        DataType = dtInteger
        FieldType = ftInteger
        ParamName = 'BWT'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'ABO'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'ADDR'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'ADDR_ZIP'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'HOUSE_TEL'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'HOUSEH_YN'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'DEPT_CD'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'PA_DUTY_YN'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'PA_PLACE_CD'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'PA_FROM'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'PA_TO'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'SUSPN_YN'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'SUSPN_FROM'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'SUSPN_TO'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'PPTIME_FROM'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'PPTIME_TO'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'INTEL'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'PAGER_NO'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'HPHONE_NO'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'ADDR2'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'PREV_ID'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'UNION_YN'
        ParamType = ptNewValue
      end
      item
        DataType = dtInteger
        FieldType = ftInteger
        ParamName = 'PTM_WKTM'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'LICNO'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'REGIT_NO'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'EMAIL_ADDR'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'BLN_DP'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'BLN_DP1'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'BLN_DP2'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'BLN_DP3'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'PTR_ACT_YN'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'CLNC_ACT_YN'
        ParamType = ptNewValue
      end>
    SelectRPC.Attributes = [raIdempotent]
    SelectRPC.Index = 24
    SelectRPC.Name = 'gaa_sel_GAINSAMT'
    SelectRPC.Params = <
      item
        DataType = dtString
        FieldName = 'ID'
        FieldSize = 20
        FieldType = ftString
        ParamName = 'iID'
        ParamType = ptInput
      end
      item
        DataType = dtInteger
        FieldType = ftInteger
        ParamName = 'Rows'
        ParamType = ptOutput
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'ID'
        ParamType = ptColumn
      end
      item
        FieldSize = 20
        FieldType = ftString
        ParamName = 'NM'
        ParamType = ptColumn
      end
      item
        FieldSize = 20
        FieldType = ftString
        ParamName = 'SSN'
        ParamType = ptColumn
      end
      item
        FieldSize = 20
        FieldType = ftString
        ParamName = 'BRTH'
        ParamType = ptColumn
      end
      item
        FieldSize = 20
        FieldType = ftString
        ParamName = 'SEX_CLS'
        ParamType = ptColumn
      end
      item
        FieldSize = 20
        FieldType = ftString
        ParamName = 'JOBTYPE_CD'
        ParamType = ptColumn
      end
      item
        FieldSize = 20
        FieldType = ftString
        ParamName = 'POSRK_CD'
        ParamType = ptColumn
      end
      item
        FieldSize = 20
        FieldType = ftString
        ParamName = 'JOB_CD'
        ParamType = ptColumn
      end
      item
        FieldSize = 20
        FieldType = ftString
        ParamName = 'DEPT_CD'
        ParamType = ptColumn
      end>
    UpdateRPC.Index = 153
    UpdateRPC.Params = <
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'NM'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'ENG_NM'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'HANMUN_NM'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'SSN'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'BRTH'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'SEX_CLS'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'JOBTYPE_CD'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'POSRK_CD'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'PYSTEP'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'DUTY_CD1'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'POS_DTE1'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'DUTY_CD2'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'POS_DTE2'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'DUTY_CD3'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'POS_DTE3'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'DUTY_CD4'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'POS_DTE4'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'DUTY_CD5'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'POS_DTE5'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'JOB_CD'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'JIK_CD'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'BRANCH_CD'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'COST_UNT_CD'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'ENTR_CLS_CD'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'PYSTEP_DTE'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'IN_DTE'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'BLN_DTE'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'POSRK_DTE'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'BOHUN_CD'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'BOHUN_NO'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'BOHUN_ORG'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'HDC_CD'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'HDC_TYPE'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'OFFI_SDTE'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'OFFI_EDTE'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'RET_DTE'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'ADDR1_CD'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'HOUSE_HNM'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'RELA_HCD'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'HOUSEH_NAM'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'BONKWAN'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'RLIGN_NM'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'HOBBY_CD'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'HOUSING_YN'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'MRY'
        ParamType = ptNewValue
      end
      item
        DataType = dtInteger
        FieldType = ftInteger
        ParamName = 'HGHT'
        ParamType = ptNewValue
      end
      item
        DataType = dtInteger
        FieldType = ftInteger
        ParamName = 'BWT'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'ABO'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'ADDR'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'ADDR_ZIP'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'HOUSE_TEL'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'HOUSEH_YN'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'DEPT_CD'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'PA_DUTY_YN'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'PA_PLACE_CD'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'PA_FROM'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'PA_TO'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'SUSPN_YN'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'SUSPN_FROM'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'SUSPN_TO'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'PPTIME_FROM'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'PPTIME_TO'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'INTEL'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'PAGER_NO'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'HPHONE_NO'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'ADDR2'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'PREV_ID'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'UNION_YN'
        ParamType = ptNewValue
      end
      item
        DataType = dtInteger
        FieldType = ftInteger
        ParamName = 'PTM_WKTM'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'LICNO'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'REGIT_NO'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'EMAIL_ADDR'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'BLN_DP'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'BLN_DP1'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'BLN_DP2'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'BLN_DP3'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'PTR_ACT_YN'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'CLNC_ACT_YN'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'ID'
        ParamType = ptOldValue
      end>
    Left = 14
    Top = 84
  end
  object EP1: TEnteraProvider
    SelectRPC.Attributes = [raIdempotent]
    SelectRPC.Index = 16
    SelectRPC.Name = 'gaa_sel_GAEDCHAT02'
    SelectRPC.Params = <
      item
        DataType = dtString
        FieldName = '(EDU_CRSE_CD'
        FieldSize = 20
        FieldType = ftString
        ParamName = 'iEDU_CRSE_CD'
        ParamType = ptInput
      end
      item
        DataType = dtString
        FieldName = '(EDU_YR'
        FieldSize = 20
        FieldType = ftString
        ParamName = 'iEDU_YR'
        ParamType = ptInput
      end
      item
        DataType = dtInteger
        FieldType = ftInteger
        ParamName = 'iEDU_ORD_NUM1'
        ParamType = ptInput
      end
      item
        DataType = dtInteger
        FieldType = ftInteger
        ParamName = 'iEDU_ORD_NUM2'
        ParamType = ptInput
      end
      item
        DataType = dtInteger
        FieldType = ftInteger
        ParamName = 'Rows'
        ParamType = ptOutput
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'EDU_CRSE_CD'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'EDU_YR'
        ParamType = ptColumn
      end
      item
        DataType = dtInteger
        FieldType = ftInteger
        ParamName = 'EDU_ORD_NUM'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 100
        FieldType = ftString
        ParamName = 'EDU_PLACE'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'EDU_SDTE'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'EDU_EDTE'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 50
        FieldType = ftString
        ParamName = 'LECT_NM'
        ParamType = ptColumn
      end>
    Left = 218
    Top = 206
  end
  object DS1: TDataSource
    Left = 296
    Top = 206
  end
  object DS037: TDataSource
    DataSet = CDSet037
    OnDataChange = DS037DataChange
    Left = 185
    Top = 65529
  end
  object EP_edu: TEnteraProvider
    SelectRPC.Attributes = [raIdempotent]
    SelectRPC.Index = 16
    SelectRPC.Name = 'gaa_sel_GAEDCURT01'
    SelectRPC.Params = <
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'iedu_cls_cd'
        ParamType = ptInput
      end
      item
        DataType = dtInteger
        FieldType = ftInteger
        ParamName = 'Rows'
        ParamType = ptOutput
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'EDU_CRSE_CD'
        ParamType = ptColumn
      end
      item
        FieldSize = 100
        FieldType = ftString
        ParamName = 'EDU_CRSE_NM'
        ParamType = ptColumn
      end
      item
        FieldSize = 20
        FieldType = ftString
        ParamName = 'EDU_CLS_CD'
        ParamType = ptColumn
      end
      item
        FieldSize = 20
        FieldType = ftString
        ParamName = 'EDU_CTNT'
        ParamType = ptColumn
      end
      item
        DataType = dtFloat
        FieldType = ftFloat
        ParamName = 'EDU_PTS'
        ParamType = ptColumn
      end
      item
        FieldSize = 20
        FieldType = ftString
        ParamName = 'PERSN_CON'
        ParamType = ptColumn
      end
      item
        FieldSize = 20
        FieldType = ftString
        ParamName = 'NEC_CLS'
        ParamType = ptColumn
      end
      item
        FieldSize = 20
        FieldType = ftString
        ParamName = 'REGDTE'
        ParamType = ptColumn
      end
      item
        FieldSize = 20
        FieldType = ftString
        ParamName = 'CHA_DTE'
        ParamType = ptColumn
      end
      item
        FieldSize = 20
        FieldType = ftString
        ParamName = 'YN_YN'
        ParamType = ptColumn
      end
      item
        FieldSize = 20
        FieldType = ftString
        ParamName = 'RE_YN'
        ParamType = ptColumn
      end>
    Left = 359
    Top = 50
  end
  object DS_edu: TDataSource
    OnDataChange = DS_eduDataChange
    Left = 474
    Top = 50
  end
  object EP_SinChung: TEnteraProvider
    InsertRPC.Index = 33
    InsertRPC.Name = 'gaa_ins_GAEDAPPT'
    InsertRPC.Params = <
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'EDU_CRSE_CD'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'EDU_YR'
        ParamType = ptNewValue
      end
      item
        DataType = dtInteger
        FieldType = ftInteger
        ParamName = 'EDU_ORD_NUM'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'ID'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'REQ_DTETM'
        ParamType = ptNewValue
      end
      item
        DataType = dtInteger
        FieldType = ftInteger
        ParamName = 'WORDER'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'APPR_YN'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'APPR_ID'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'EDU_APPR_YN'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'EDIT_ID'
        ParamType = ptNewValue
      end>
    SelectRPC.Attributes = [raIdempotent]
    SelectRPC.Index = 5
    SelectRPC.Name = 'gaa_sel_GAEDAPPT01'
    SelectRPC.Params = <
      item
        DataType = dtString
        FieldName = '(ID'
        FieldSize = 20
        FieldType = ftString
        ParamName = 'iID'
        ParamType = ptInput
      end
      item
        DataType = dtString
        FieldName = '(EDU_CRSE_CD'
        FieldSize = 20
        FieldType = ftString
        ParamName = 'iEDU_CRSE_CD'
        ParamType = ptInput
      end
      item
        DataType = dtString
        FieldName = '(EDU_YR'
        FieldSize = 20
        FieldType = ftString
        ParamName = 'iEDU_YR'
        ParamType = ptInput
      end
      item
        DataType = dtInteger
        FieldName = '(EDU_ORD_NUM'
        FieldType = ftInteger
        ParamName = 'iEDU_ORD_NUM'
        ParamType = ptInput
      end
      item
        DataType = dtInteger
        FieldType = ftInteger
        ParamName = 'Rows'
        ParamType = ptOutput
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'EDU_CRSE_CD'
        ParamType = ptColumn
      end
      item
        FieldSize = 20
        FieldType = ftString
        ParamName = 'EDU_YR'
        ParamType = ptColumn
      end
      item
        DataType = dtInteger
        FieldType = ftInteger
        ParamName = 'EDU_ORD_NUM'
        ParamType = ptColumn
      end
      item
        FieldSize = 20
        FieldType = ftString
        ParamName = 'ID'
        ParamType = ptColumn
      end
      item
        FieldSize = 20
        FieldType = ftString
        ParamName = 'REQ_DTETM'
        ParamType = ptColumn
      end
      item
        DataType = dtInteger
        FieldType = ftInteger
        ParamName = 'WORDER'
        ParamType = ptColumn
      end
      item
        FieldSize = 20
        FieldType = ftString
        ParamName = 'APPR_YN'
        ParamType = ptColumn
      end
      item
        FieldSize = 20
        FieldType = ftString
        ParamName = 'APPR_ID'
        ParamType = ptColumn
      end
      item
        FieldSize = 20
        FieldType = ftString
        ParamName = 'EDU_APPR_YN'
        ParamType = ptColumn
      end>
    Left = 560
    Top = 116
  end
  object EPChk_GAEDUSAT: TEnteraProvider
    SelectRPC.Attributes = [raIdempotent]
    SelectRPC.Index = 23
    SelectRPC.Name = 'gaa_sel_GAEDUSAT05'
    SelectRPC.Params = <
      item
        DataType = dtString
        FieldName = '(EDU_CRSE_CD'
        FieldSize = 20
        FieldType = ftString
        ParamName = 'iEDU_CRSE_CD'
        ParamType = ptInput
      end
      item
        DataType = dtString
        FieldName = '(ID'
        FieldSize = 20
        FieldType = ftString
        ParamName = 'iID'
        ParamType = ptInput
      end
      item
        DataType = dtInteger
        FieldType = ftInteger
        ParamName = 'Rows'
        ParamType = ptOutput
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'EDU_CRSE_CD'
        ParamType = ptColumn
      end
      item
        FieldSize = 20
        FieldType = ftString
        ParamName = 'EDU_YR'
        ParamType = ptColumn
      end
      item
        DataType = dtInteger
        FieldType = ftInteger
        ParamName = 'EDU_ORD_NUM'
        ParamType = ptColumn
      end
      item
        FieldSize = 20
        FieldType = ftString
        ParamName = 'COMP_YN'
        ParamType = ptColumn
      end>
    Left = 575
    Top = 206
  end
  object EPChk_GAEDCHAT: TEnteraProvider
    SelectRPC.Attributes = [raIdempotent]
    SelectRPC.Index = 8
    SelectRPC.Name = 'gaa_sel_GAEDAPPT04'
    SelectRPC.Params = <
      item
        DataType = dtString
        FieldName = '(EDU_CRSE_CD'
        FieldSize = 20
        FieldType = ftString
        ParamName = 'iEDU_CRSE_CD'
        ParamType = ptInput
      end
      item
        DataType = dtString
        FieldName = '(EDU_YR'
        FieldSize = 20
        FieldType = ftString
        ParamName = 'iEDU_YR'
        ParamType = ptInput
      end
      item
        DataType = dtString
        FieldName = '(ID'
        FieldSize = 20
        FieldType = ftString
        ParamName = 'iID'
        ParamType = ptInput
      end
      item
        DataType = dtString
        FieldName = '(EDU_CRSE_CD'
        FieldSize = 20
        FieldType = ftString
        ParamName = 'iEDU_CRSE_CD'
        ParamType = ptInput
      end
      item
        DataType = dtString
        FieldName = '(EDU_YR'
        FieldSize = 20
        FieldType = ftString
        ParamName = 'iEDU_YR'
        ParamType = ptInput
      end
      item
        DataType = dtInteger
        FieldType = ftInteger
        ParamName = 'Rows'
        ParamType = ptOutput
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'EDU_EDTE'
        ParamType = ptColumn
      end>
    Left = 578
    Top = 292
  end
  object EP_SANG: TEnteraProvider
    DeleteRPC.Index = 213
    DeleteRPC.Params = <
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'ID'
        ParamType = ptOldValue
      end>
    InsertRPC.Index = 92
    InsertRPC.Params = <
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'ID'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'NM'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'ENG_NM'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'HANMUN_NM'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'SSN'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'BRTH'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'SEX_CLS'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'JOBTYPE_CD'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'POSRK_CD'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'PYSTEP'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'DUTY_CD1'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'POS_DTE1'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'DUTY_CD2'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'POS_DTE2'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'DUTY_CD3'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'POS_DTE3'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'DUTY_CD4'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'POS_DTE4'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'DUTY_CD5'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'POS_DTE5'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'JOB_CD'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'JIK_CD'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'BRANCH_CD'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'COST_UNT_CD'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'ENTR_CLS_CD'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'PYSTEP_DTE'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'IN_DTE'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'BLN_DTE'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'POSRK_DTE'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'BOHUN_CD'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'BOHUN_NO'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'BOHUN_ORG'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'HDC_CD'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'HDC_TYPE'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'OFFI_SDTE'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'OFFI_EDTE'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'RET_DTE'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'ADDR1_CD'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'HOUSE_HNM'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'RELA_HCD'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'HOUSEH_NAM'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'BONKWAN'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'RLIGN_NM'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'HOBBY_CD'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'HOUSING_YN'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'MRY'
        ParamType = ptNewValue
      end
      item
        DataType = dtInteger
        FieldType = ftInteger
        ParamName = 'HGHT'
        ParamType = ptNewValue
      end
      item
        DataType = dtInteger
        FieldType = ftInteger
        ParamName = 'BWT'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'ABO'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'ADDR'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'ADDR_ZIP'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'HOUSE_TEL'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'HOUSEH_YN'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'DEPT_CD'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'PA_DUTY_YN'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'PA_PLACE_CD'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'PA_FROM'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'PA_TO'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'SUSPN_YN'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'SUSPN_FROM'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'SUSPN_TO'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'PPTIME_FROM'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'PPTIME_TO'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'INTEL'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'PAGER_NO'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'HPHONE_NO'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'ADDR2'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'PREV_ID'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'UNION_YN'
        ParamType = ptNewValue
      end
      item
        DataType = dtInteger
        FieldType = ftInteger
        ParamName = 'PTM_WKTM'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'LICNO'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'REGIT_NO'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'EMAIL_ADDR'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'BLN_DP'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'BLN_DP1'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'BLN_DP2'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'BLN_DP3'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'PTR_ACT_YN'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'CLNC_ACT_YN'
        ParamType = ptNewValue
      end>
    SelectRPC.Attributes = [raIdempotent]
    SelectRPC.Index = 24
    SelectRPC.Name = 'gaa_sel_GAINSAMT'
    SelectRPC.Params = <
      item
        DataType = dtString
        FieldName = 'ID'
        FieldSize = 20
        FieldType = ftString
        ParamName = 'iID'
        ParamType = ptInput
      end
      item
        DataType = dtInteger
        FieldType = ftInteger
        ParamName = 'Rows'
        ParamType = ptOutput
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'ID'
        ParamType = ptColumn
      end
      item
        FieldSize = 20
        FieldType = ftString
        ParamName = 'NM'
        ParamType = ptColumn
      end
      item
        FieldSize = 20
        FieldType = ftString
        ParamName = 'SSN'
        ParamType = ptColumn
      end
      item
        FieldSize = 20
        FieldType = ftString
        ParamName = 'BRTH'
        ParamType = ptColumn
      end
      item
        FieldSize = 20
        FieldType = ftString
        ParamName = 'SEX_CLS'
        ParamType = ptColumn
      end
      item
        FieldSize = 20
        FieldType = ftString
        ParamName = 'JOBTYPE_CD'
        ParamType = ptColumn
      end
      item
        FieldSize = 20
        FieldType = ftString
        ParamName = 'POSRK_CD'
        ParamType = ptColumn
      end
      item
        FieldSize = 20
        FieldType = ftString
        ParamName = 'JOB_CD'
        ParamType = ptColumn
      end
      item
        FieldSize = 20
        FieldType = ftString
        ParamName = 'DEPT_CD'
        ParamType = ptColumn
      end>
    UpdateRPC.Index = 153
    UpdateRPC.Params = <
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'NM'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'ENG_NM'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'HANMUN_NM'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'SSN'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'BRTH'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'SEX_CLS'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'JOBTYPE_CD'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'POSRK_CD'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'PYSTEP'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'DUTY_CD1'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'POS_DTE1'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'DUTY_CD2'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'POS_DTE2'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'DUTY_CD3'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'POS_DTE3'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'DUTY_CD4'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'POS_DTE4'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'DUTY_CD5'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'POS_DTE5'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'JOB_CD'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'JIK_CD'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'BRANCH_CD'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'COST_UNT_CD'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'ENTR_CLS_CD'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'PYSTEP_DTE'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'IN_DTE'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'BLN_DTE'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'POSRK_DTE'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'BOHUN_CD'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'BOHUN_NO'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'BOHUN_ORG'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'HDC_CD'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'HDC_TYPE'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'OFFI_SDTE'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'OFFI_EDTE'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'RET_DTE'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'ADDR1_CD'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'HOUSE_HNM'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'RELA_HCD'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'HOUSEH_NAM'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'BONKWAN'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'RLIGN_NM'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'HOBBY_CD'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'HOUSING_YN'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'MRY'
        ParamType = ptNewValue
      end
      item
        DataType = dtInteger
        FieldType = ftInteger
        ParamName = 'HGHT'
        ParamType = ptNewValue
      end
      item
        DataType = dtInteger
        FieldType = ftInteger
        ParamName = 'BWT'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'ABO'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'ADDR'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'ADDR_ZIP'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'HOUSE_TEL'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'HOUSEH_YN'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'DEPT_CD'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'PA_DUTY_YN'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'PA_PLACE_CD'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'PA_FROM'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'PA_TO'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'SUSPN_YN'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'SUSPN_FROM'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'SUSPN_TO'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'PPTIME_FROM'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'PPTIME_TO'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'INTEL'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'PAGER_NO'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'HPHONE_NO'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'ADDR2'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'PREV_ID'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'UNION_YN'
        ParamType = ptNewValue
      end
      item
        DataType = dtInteger
        FieldType = ftInteger
        ParamName = 'PTM_WKTM'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'LICNO'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'REGIT_NO'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'EMAIL_ADDR'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'BLN_DP'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'BLN_DP1'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'BLN_DP2'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'BLN_DP3'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'PTR_ACT_YN'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'CLNC_ACT_YN'
        ParamType = ptNewValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'ID'
        ParamType = ptOldValue
      end>
    Left = 23
    Top = 206
  end
  object EP_jungwon: TEnteraProvider
    SelectRPC.Attributes = [raIdempotent]
    SelectRPC.Index = 10
    SelectRPC.Name = 'gaa_sel_GAEDCAPT01'
    SelectRPC.Params = <
      item
        DataType = dtString
        FieldName = '(EDU_CRSE_CD'
        FieldSize = 20
        FieldType = ftString
        ParamName = 'iEDU_CRSE_CD'
        ParamType = ptInput
      end
      item
        DataType = dtString
        FieldName = '(EDU_YR'
        FieldSize = 20
        FieldType = ftString
        ParamName = 'iEDU_YR'
        ParamType = ptInput
      end
      item
        DataType = dtInteger
        FieldName = '(EDU_ORD_NUM'
        FieldType = ftInteger
        ParamName = 'iEDU_ORD_NUM'
        ParamType = ptInput
      end
      item
        DataType = dtInteger
        FieldType = ftInteger
        ParamName = 'Rows'
        ParamType = ptOutput
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'EDU_CRSE_CD'
        ParamType = ptColumn
      end
      item
        FieldSize = 20
        FieldType = ftString
        ParamName = 'EDU_YR'
        ParamType = ptColumn
      end
      item
        DataType = dtInteger
        FieldType = ftInteger
        ParamName = 'EDU_ORD_NUM'
        ParamType = ptColumn
      end
      item
        FieldSize = 20
        FieldType = ftString
        ParamName = 'JOBTYPE_CD'
        ParamType = ptColumn
      end
      item
        FieldSize = 20
        FieldType = ftString
        ParamName = 'SEX'
        ParamType = ptColumn
      end
      item
        FieldSize = 20
        FieldType = ftString
        ParamName = 'POSRK_CD'
        ParamType = ptColumn
      end
      item
        FieldSize = 20
        FieldType = ftString
        ParamName = 'BLNDEPT'
        ParamType = ptColumn
      end
      item
        FieldSize = 20
        FieldType = ftString
        ParamName = 'JOB_CD'
        ParamType = ptColumn
      end
      item
        DataType = dtInteger
        FieldType = ftInteger
        ParamName = 'EDU_CAPA'
        ParamType = ptColumn
      end
      item
        DataType = dtInteger
        FieldType = ftInteger
        ParamName = 'ATT_NUM'
        ParamType = ptColumn
      end>
    Left = 358
    Top = 206
  end
  object EP_APPT: TEnteraProvider
    DeleteRPC.Index = 49
    DeleteRPC.Name = 'gaa_del_GAEDAPPT'
    DeleteRPC.Params = <
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'EDU_CRSE_CD'
        ParamType = ptOldValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'EDU_YR'
        ParamType = ptOldValue
      end
      item
        DataType = dtInteger
        FieldType = ftInteger
        ParamName = 'EDU_ORD_NUM'
        ParamType = ptOldValue
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'ID'
        ParamType = ptOldValue
      end>
    SelectRPC.Attributes = [raIdempotent]
    SelectRPC.Index = 4
    SelectRPC.Name = 'gaa_sel_GAEDAPPT'
    SelectRPC.Params = <
      item
        DataType = dtString
        FieldName = 'ID'
        FieldSize = 20
        FieldType = ftString
        ParamName = 'iID'
        ParamType = ptInput
      end
      item
        DataType = dtInteger
        FieldType = ftInteger
        ParamName = 'Rows'
        ParamType = ptOutput
      end
      item
        DataType = dtString
        FieldSize = 20
        FieldType = ftString
        ParamName = 'EDU_CRSE_CD'
        ParamType = ptColumn
      end
      item
        FieldSize = 20
        FieldType = ftString
        ParamName = 'EDU_YR'
        ParamType = ptColumn
      end
      item
        DataType = dtInteger
        FieldType = ftInteger
        ParamName = 'EDU_ORD_NUM'
        ParamType = ptColumn
      end
      item
        FieldSize = 20
        FieldType = ftString
        ParamName = 'ID'
        ParamType = ptColumn
      end
      item
        FieldSize = 20
        FieldType = ftString
        ParamName = 'REQ_DTETM'
        ParamType = ptColumn
      end
      item
        DataType = dtInteger
        FieldType = ftInteger
        ParamName = 'WORDER'
        ParamType = ptColumn
      end
      item
        FieldSize = 20
        FieldType = ftString
        ParamName = 'APPR_YN'
        ParamType = ptColumn
      end
      item
        FieldSize = 20
        FieldType = ftString
        ParamName = 'APPR_ID'
        ParamType = ptColumn
      end
      item
        FieldSize = 20
        FieldType = ftString
        ParamName = 'EDU_APPR_YN'
        ParamType = ptColumn
      end>
    Left = 328
    Top = 456
  end
  object DS_APPT: TDataSource
    DataSet = CDSet_APPT
    Left = 491
    Top = 456
  end
  object EP037: TEnteraProvider
    SelectRPC.Attributes = [raIdempotent]
    SelectRPC.Index = 17
    SelectRPC.Name = 'gaa_sel_CCCODEST037'
    SelectRPC.Params = <
      item
        DataType = dtInteger
        FieldType = ftInteger
        ParamName = 'Rows'
        ParamType = ptOutput
      end
      item
        DataType = dtString
        FieldSize = 10
        FieldType = ftString
        ParamName = 'CCD'
        ParamType = ptColumn
      end
      item
        FieldSize = 3
        FieldType = ftString
        ParamName = 'CODEGUBN'
        ParamType = ptColumn
      end
      item
        FieldSize = 50
        FieldType = ftString
        ParamName = 'CODNAME'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 100
        FieldType = ftString
        ParamName = 'ETC'
        ParamType = ptColumn
      end
      item
        DataType = dtInteger
        FieldType = ftInteger
        ParamName = 'SORT'
        ParamType = ptColumn
      end
      item
        DataType = dtString
        FieldSize = 1
        FieldType = ftString
        ParamName = 'YN'
        ParamType = ptColumn
      end>
    Left = 88
    Top = 65528
  end
  object CDSet037: TADOQuery
    Connection = GADMCOS.ADOConn
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT '
      '    CCD,'#9'    '
      '    CODEGUBN,'#9
      '    CODNAME,'#9
      '    ETC,'
      '    ISNULL(SORT, 0) SORT,'
      '    YN'
      'FROM CCCODEST'
      'WHERE CODEGUBN = '#39'037'#39
      'AND YN IN ('#39'Y'#39', '#39'y'#39')'
      'ORDER BY SORT, CCD')
    Left = 136
    Top = 65528
    object CDSet037CCD: TStringField
      DisplayWidth = 10
      FieldName = 'CCD'
      Size = 10
    end
    object CDSet037CODEGUBN: TStringField
      DisplayWidth = 3
      FieldName = 'CODEGUBN'
      Size = 3
    end
    object CDSet037CODNAME: TStringField
      DisplayWidth = 50
      FieldName = 'CODNAME'
      Size = 50
    end
  end
  object CDSet_INSA: TADOQuery
    Connection = GADMCOS.ADOConn
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT * FROM GAINSAMT')
    Left = 72
    Top = 94
    object CDSet_INSALu_DEPT_CD: TStringField
      FieldKind = fkLookup
      FieldName = 'Lu_DEPT_CD'
      LookupDataSet = GADMCOS.CDSet099
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'DEPT_CD'
      Lookup = True
    end
    object CDSet_INSALu_JOBTYPE_CD: TStringField
      FieldKind = fkLookup
      FieldName = 'Lu_JOBTYPE_CD'
      LookupDataSet = GADMCOS.CDSet005
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'JOBTYPE_CD'
      Lookup = True
    end
    object CDSet_INSALu_POSRK_CD: TStringField
      FieldKind = fkLookup
      FieldName = 'Lu_POSRK_CD'
      LookupDataSet = GADMCOS.CDSet007
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'POSRK_CD'
      Lookup = True
    end
    object CDSet_INSAID: TStringField
      FieldName = 'ID'
    end
    object CDSet_INSANM: TStringField
      FieldName = 'NM'
    end
    object CDSet_INSAJOBTYPE_CD: TStringField
      FieldName = 'JOBTYPE_CD'
    end
    object CDSet_INSAPOSRK_CD: TStringField
      FieldName = 'POSRK_CD'
    end
    object CDSet_INSADEPT_CD: TStringField
      FieldName = 'DEPT_CD'
    end
    object CDSet_INSASSN: TStringField
      FieldName = 'SSN'
    end
    object CDSet_INSAJOB_CD: TStringField
      FieldName = 'JOB_CD'
    end
  end
  object CDSet_edu: TADOQuery
    Connection = GADMCOS.ADOConn
    Parameters = <>
    Left = 416
    Top = 54
    object CDSet_eduEDU_CRSE_CD: TStringField
      FieldName = 'EDU_CRSE_CD'
    end
    object CDSet_eduEDU_CRSE_NM: TStringField
      DisplayWidth = 100
      FieldName = 'EDU_CRSE_NM'
      Size = 100
    end
    object CDSet_eduYN_YN: TStringField
      FieldName = 'YN_YN'
    end
    object CDSet_eduRE_YN: TStringField
      FieldName = 'RE_YN'
    end
  end
  object CDSet_SinChung: TADOQuery
    Connection = GADMCOS.ADOConn
    Parameters = <>
    Left = 648
    Top = 118
    object CDSet_SinChungEDU_CRSE_CD: TStringField
      FieldName = 'EDU_CRSE_CD'
    end
    object CDSet_SinChungEDU_YR: TStringField
      FieldName = 'EDU_YR'
    end
    object CDSet_SinChungEDU_ORD_NUM: TIntegerField
      FieldName = 'EDU_ORD_NUM'
    end
    object CDSet_SinChungID: TStringField
      FieldName = 'ID'
    end
    object CDSet_SinChungREQ_DTETM: TStringField
      FieldName = 'REQ_DTETM'
    end
    object CDSet_SinChungWORDER: TIntegerField
      FieldName = 'WORDER'
    end
    object CDSet_SinChungAPPR_YN: TStringField
      FieldName = 'APPR_YN'
    end
    object CDSet_SinChungAPPR_ID: TStringField
      FieldName = 'APPR_ID'
    end
    object CDSet_SinChungEDU_APPR_YN: TStringField
      FieldName = 'EDU_APPR_YN'
    end
  end
  object CDSet_SANG: TADOQuery
    Connection = GADMCOS.ADOConn
    Parameters = <>
    Left = 88
    Top = 208
    object CDSet_SANGLu_DEPT_CD: TStringField
      FieldKind = fkLookup
      FieldName = 'Lu_DEPT_CD'
      LookupDataSet = GADMCOS.CDSet099
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'DEPT_CD'
      Lookup = True
    end
    object CDSet_SANGLu_JOBTYPE_CD: TStringField
      FieldKind = fkLookup
      FieldName = 'Lu_JOBTYPE_CD'
      LookupDataSet = GADMCOS.CDSet005
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'JOBTYPE_CD'
      Lookup = True
    end
    object CDSet_SANGLu_POSRK_CD: TStringField
      FieldKind = fkLookup
      FieldName = 'Lu_POSRK_CD'
      LookupDataSet = GADMCOS.CDSet007
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'POSRK_CD'
      Lookup = True
    end
    object CDSet_SANGID: TStringField
      FieldName = 'ID'
    end
    object CDSet_SANGNM: TStringField
      FieldName = 'NM'
    end
    object CDSet_SANGJOBTYPE_CD: TStringField
      FieldName = 'JOBTYPE_CD'
    end
    object CDSet_SANGPOSRK_CD: TStringField
      FieldName = 'POSRK_CD'
    end
    object CDSet_SANGDEPT_CD: TStringField
      FieldName = 'DEPT_CD'
    end
  end
  object CDSet1: TADOQuery
    Connection = GADMCOS.ADOConn
    Parameters = <>
    Left = 256
    Top = 209
    object CDSet1EDU_CRSE_CD: TStringField
      FieldName = 'EDU_CRSE_CD'
    end
    object CDSet1EDU_YR: TStringField
      FieldName = 'EDU_YR'
    end
    object CDSet1EDU_ORD_NUM: TIntegerField
      FieldName = 'EDU_ORD_NUM'
    end
    object CDSet1EDU_PLACE: TStringField
      FieldName = 'EDU_PLACE'
      Size = 100
    end
    object CDSet1EDU_SDTE: TStringField
      FieldName = 'EDU_SDTE'
    end
    object CDSet1EDU_EDTE: TStringField
      FieldName = 'EDU_EDTE'
    end
    object CDSet1LECT_NM: TStringField
      FieldName = 'LECT_NM'
      Size = 50
    end
    object CDSet1Lu_EDU_CRSE_CD: TStringField
      FieldKind = fkLookup
      FieldName = 'Lu_EDU_CRSE_CD'
      LookupDataSet = GADMCOS.CDSet_edu
      LookupKeyFields = 'EDU_CRSE_CD'
      LookupResultField = 'EDU_CRSE_NM'
      KeyFields = 'EDU_CRSE_CD'
      Lookup = True
    end
  end
  object CDSet_jungwon: TADOQuery
    Connection = GADMCOS.ADOConn
    Parameters = <>
    Left = 432
    Top = 208
  end
  object CDSetChk_GAEDUSAT: TADOQuery
    Connection = GADMCOS.ADOConn
    Parameters = <>
    Left = 696
    Top = 208
  end
  object CDSetChk_GAEDCHAT: TADOQuery
    Connection = GADMCOS.ADOConn
    Parameters = <>
    Left = 696
    Top = 296
  end
  object CDSetChk: TADOQuery
    Connection = GADMCOS.ADOConn
    Parameters = <>
    Left = 352
    Top = 296
    object CDSetChkEDU_CRSE_CD: TStringField
      FieldName = 'EDU_CRSE_CD'
    end
    object CDSetChkEDU_YR: TStringField
      FieldName = 'EDU_YR'
    end
    object CDSetChkEDU_ORD_NUM: TIntegerField
      FieldName = 'EDU_ORD_NUM'
    end
    object CDSetChkEDU_PLACE: TStringField
      FieldName = 'EDU_PLACE'
      Size = 100
    end
    object CDSetChkEDU_SDTE: TStringField
      FieldName = 'EDU_SDTE'
    end
    object CDSetChkEDU_EDTE: TStringField
      FieldName = 'EDU_EDTE'
    end
    object CDSetChkLECT_NM: TStringField
      FieldName = 'LECT_NM'
      Size = 50
    end
    object CDSetChkLu_EDU_CRSE_CD: TStringField
      FieldKind = fkLookup
      FieldName = 'Lu_EDU_CRSE_CD'
      LookupDataSet = GADMCOS.CDSet_edu
      LookupKeyFields = 'EDU_CRSE_CD'
      LookupResultField = 'EDU_CRSE_NM'
      KeyFields = 'EDU_CRSE_CD'
      Lookup = True
    end
  end
  object CDSet_APPT: TADOQuery
    Connection = GADMCOS.ADOConn
    Parameters = <>
    Left = 400
    Top = 456
    object CDSet_APPTEDU_CRSE_CD: TStringField
      FieldName = 'EDU_CRSE_CD'
    end
    object CDSet_APPTEDU_YR: TStringField
      FieldName = 'EDU_YR'
    end
    object CDSet_APPTEDU_ORD_NUM: TIntegerField
      FieldName = 'EDU_ORD_NUM'
    end
    object CDSet_APPTID: TStringField
      FieldName = 'ID'
    end
    object CDSet_APPTREQ_DTETM: TStringField
      FieldName = 'REQ_DTETM'
    end
    object CDSet_APPTWORDER: TIntegerField
      FieldName = 'WORDER'
    end
    object CDSet_APPTAPPR_YN: TStringField
      FieldName = 'APPR_YN'
    end
    object CDSet_APPTAPPR_ID: TStringField
      FieldName = 'APPR_ID'
    end
    object CDSet_APPTEDU_APPR_YN: TStringField
      FieldName = 'EDU_APPR_YN'
    end
    object CDSet_APPTLu_EDU_CRSE_CD: TStringField
      FieldKind = fkLookup
      FieldName = 'Lu_EDU_CRSE_CD'
      LookupDataSet = GADMCOS.CDSet_edu
      LookupKeyFields = 'EDU_CRSE_CD'
      LookupResultField = 'EDU_CRSE_NM'
      KeyFields = 'EDU_CRSE_CD'
      Lookup = True
    end
  end
end
