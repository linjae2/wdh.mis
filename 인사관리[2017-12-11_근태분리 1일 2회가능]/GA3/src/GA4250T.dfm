object GA4250S: TGA4250S
  Left = 314
  Top = 150
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsSingle
  Caption = 'GA4250S '#44368#50977#49888#52397
  ClientHeight = 537
  ClientWidth = 836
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
  OnKeyPress = FormKeyPress
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Label11: TLabel
    Left = 64
    Top = 319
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
    Width = 836
    Height = 47
    Align = alTop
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
      Left = 200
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
      Left = 434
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
      Left = 651
      Top = 20
      Width = 56
      Height = 13
      Caption = #44368#50977#52264#49688
      Enabled = False
    end
    object DBLCBox037: TDBLookupComboBox
      Left = 68
      Top = 17
      Width = 131
      Height = 21
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'CCD'
      ListField = 'CODNAME'
      ListSource = DS037
      TabOrder = 0
    end
    object bbt_find: TBitBtn
      Left = 752
      Top = 12
      Width = 77
      Height = 25
      Caption = #51312#54924'(&F)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 4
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
      Left = 495
      Top = 17
      Width = 57
      Height = 22
      MaxLength = 4
      MaxValue = 2090
      MinValue = 1980
      TabOrder = 1
      Value = 2004
    end
    object ChkBox1: TCheckBox
      Left = 554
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
      TabOrder = 2
      OnClick = ChkBox1Click
    end
    object SpinEd_Chasu: TSpinEdit
      Left = 709
      Top = 15
      Width = 41
      Height = 22
      Enabled = False
      MaxLength = 4
      MaxValue = 100
      MinValue = 1
      TabOrder = 3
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
      TabOrder = 5
    end
    object DBLCBox_edu: TDBLookupComboBox
      Left = 276
      Top = 17
      Width = 156
      Height = 21
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'EDU_CRSE_CD'
      ListField = 'EDU_CRSE_NM'
      ListSource = DS_edu
      TabOrder = 6
    end
  end
  object GroupBox2: TGroupBox
    Left = 0
    Top = 47
    Width = 836
    Height = 80
    Align = alTop
    Caption = #49888#52397#49324#54637
    TabOrder = 1
    object Label3: TLabel
      Left = 108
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
      Left = 109
      Top = 54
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
      TabOrder = 4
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
      TabOrder = 5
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
      TabOrder = 6
    end
    object ed_ID: TEdit
      Left = 259
      Top = 23
      Width = 51
      Height = 21
      TabStop = False
      Color = clSilver
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 5
      ReadOnly = True
      TabOrder = 3
    end
    object ed_APPR_NAME: TEdit
      Left = 156
      Top = 51
      Width = 98
      Height = 21
      ImeMode = imSHanguel
      ImeName = #54620#44397#50612'('#54620#44544')'
      ReadOnly = True
      TabOrder = 1
      OnKeyDown = ed_APPR_NAMEKeyDown
    end
    object BitBtn3: TBitBtn
      Left = 323
      Top = 49
      Width = 80
      Height = 25
      Caption = #44368#50977#49888#52397
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 2
      OnClick = BitBtn3Click
    end
    object bbt_close: TBitBtn
      Left = 505
      Top = 49
      Width = 80
      Height = 25
      Caption = #51333#47308'(&X)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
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
    object btn_EXCEL: TBitBtn
      Left = 404
      Top = 49
      Width = 100
      Height = 25
      Caption = '&EXCEL'#48320#54872
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 10
      OnClick = btn_EXCELClick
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
    object ed_APPR_ID: TEdit
      Left = 259
      Top = 51
      Width = 51
      Height = 21
      TabStop = False
      Color = clSilver
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 5
      ReadOnly = True
      TabOrder = 11
    end
    object ed_NAME: TEdit
      Left = 155
      Top = 23
      Width = 101
      Height = 21
      AutoSize = False
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeMode = imSHanguel
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      TabOrder = 0
      OnKeyDown = ed_NAMEKeyDown
    end
  end
  object DBGrid1: TDBGrid
    Left = 0
    Top = 127
    Width = 836
    Height = 183
    TabStop = False
    Align = alTop
    DataSource = DS1
    ImeName = #54620#44397#50612'('#54620#44544')'
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
    TabOrder = 2
    TitleFont.Charset = HANGEUL_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -13
    TitleFont.Name = #44404#47548#52404
    TitleFont.Style = []
    OnCellClick = DBGrid1CellClick
    Columns = <
      item
        Expanded = False
        FieldName = 'Lu_EDU_CRSE_CD'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Width = 187
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'EDU_YR'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Width = 63
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'EDU_ORD_NUM'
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
        FieldName = 'EDU_PLACE'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Width = 166
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'EDU_SDTE'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Width = 110
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'EDU_EDTE'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Width = 96
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'LECT_NM'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Width = 122
        Visible = True
      end>
  end
  object DBGrid_APPT: TDBGrid
    Left = 0
    Top = 340
    Width = 836
    Height = 178
    TabStop = False
    Align = alBottom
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
        FieldName = 'NM'
        Title.Alignment = taCenter
        Title.Caption = #49888#52397#51088
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clWindowText
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Width = 83
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Lu_EDU_CRSE_CD'
        Title.Alignment = taCenter
        Title.Caption = #44368#50977#44284#51221#47749
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Width = 204
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'EDU_APPR_YN'
        Title.Alignment = taCenter
        Title.Caption = #44368#50977#49849#51064#50668#48512
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Width = 88
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'EDU_YR'
        Title.Alignment = taCenter
        Title.Caption = #44368#50977#45380#46020
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Width = 80
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'REQ_DTETM'
        Title.Alignment = taCenter
        Title.Caption = #49888#52397#51068#49884
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Width = 108
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'WORDER'
        Title.Alignment = taCenter
        Title.Caption = #45824#44592#49692#50948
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
        FieldName = 'APPR_YN'
        Title.Alignment = taCenter
        Title.Caption = #48512#49436#51109#44208#51116#50668#48512
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Width = 116
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'APPR_ID'
        Title.Alignment = taCenter
        Title.Caption = #48512#49436#51109#44060#51064#48264#54840
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Visible = False
      end>
  end
  object DBEdit1: TDBEdit
    Left = 6
    Top = 319
    Width = 53
    Height = 13
    TabStop = False
    BorderStyle = bsNone
    Color = clSilver
    DataField = 'NM'
    DataSource = DS_APPT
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
    Top = 313
    Width = 99
    Height = 25
    Caption = #44368#50977#49888#52397#52712#49548
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = #44404#47548#52404
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 5
    OnClick = BitBtn1Click
  end
  object pl_Wait2: TPanel
    Left = 268
    Top = 162
    Width = 253
    Height = 56
    BevelInner = bvLowered
    BevelWidth = 2
    Color = 8421631
    TabOrder = 6
    Visible = False
    object Label12: TLabel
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
  object StatusBar1: TStatusBar
    Left = 0
    Top = 518
    Width = 836
    Height = 19
    Panels = <>
  end
  object DS_INSA: TDataSource
    DataSet = CDSet_INSA
    Left = 100
    Top = 172
  end
  object DS1: TDataSource
    DataSet = CDSet1
    Left = 388
    Top = 174
  end
  object DS_APPT: TDataSource
    DataSet = CDSet_APPT
    Left = 475
    Top = 456
  end
  object CDSet037: TADOQuery
    Connection = GADMCOS.ADOConn
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT '
      '    CCD,'#9
      '    CODEGUBN,'
      '    CODNAME,'#9
      '    ETC,'
      '    ISNULL(SORT,0) SORT,'
      '    YN'
      'FROM CCCODEST'
      'WHERE CODEGUBN = '#39'037'#39
      'AND YN IN ('#39'Y'#39', '#39'y'#39')'
      'ORDER BY SORT, CCD')
    Left = 158
    Top = 29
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
    object CDSet037ETC: TStringField
      FieldName = 'ETC'
      Size = 100
    end
    object CDSet037SORT: TBCDField
      FieldName = 'SORT'
      Precision = 18
      Size = 0
    end
    object CDSet037YN: TStringField
      DisplayWidth = 1
      FieldName = 'YN'
      Size = 1
    end
  end
  object DS037: TDataSource
    DataSet = CDSet037
    OnDataChange = DS037DataChange
    Left = 204
    Top = 28
  end
  object CDSet_edu: TADOQuery
    Connection = GADMCOS.ADOConn
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    Parameters = <>
    SQL.Strings = (
      'SELECT            '
      '    *     '
      'FROM GAEDCURT')
    Left = 408
    Top = 32
    object CDSet_eduEDU_CRSE_CD: TStringField
      FieldName = 'EDU_CRSE_CD'
      Size = 10
    end
    object CDSet_eduEDU_CRSE_NM: TStringField
      FieldName = 'EDU_CRSE_NM'
      Size = 100
    end
    object CDSet_eduEDU_CLS_CD: TStringField
      FieldName = 'EDU_CLS_CD'
      Size = 2
    end
    object CDSet_eduEDU_CTNT: TStringField
      FieldName = 'EDU_CTNT'
      Size = 200
    end
    object CDSet_eduEDU_PTS: TBCDField
      FieldName = 'EDU_PTS'
      Precision = 5
      Size = 1
    end
    object CDSet_eduPERSN_CON: TStringField
      FieldName = 'PERSN_CON'
    end
    object CDSet_eduNEC_CLS: TStringField
      FieldName = 'NEC_CLS'
      Size = 1
    end
    object CDSet_eduREGDTE: TStringField
      FieldName = 'REGDTE'
      Size = 10
    end
    object CDSet_eduCHA_DTE: TStringField
      FieldName = 'CHA_DTE'
      Size = 10
    end
    object CDSet_eduYN_YN: TStringField
      FieldName = 'YN_YN'
      Size = 1
    end
    object CDSet_eduRE_YN: TStringField
      FieldName = 'RE_YN'
      Size = 1
    end
    object CDSet_eduEDIT_DTE: TStringField
      FieldName = 'EDIT_DTE'
      Size = 10
    end
    object CDSet_eduEDIT_ID: TStringField
      FieldName = 'EDIT_ID'
      Size = 5
    end
    object CDSet_eduCLS_CD: TStringField
      FieldName = 'CLS_CD'
      Size = 5
    end
    object CDSet_eduGAR_DTE: TStringField
      FieldName = 'GAR_DTE'
      Size = 10
    end
    object CDSet_eduYR: TStringField
      FieldName = 'YR'
      Size = 4
    end
  end
  object DS_edu: TDataSource
    DataSet = CDSet_edu
    Left = 455
    Top = 32
  end
  object CDSet_INSA: TADOQuery
    Connection = GADMCOS.ADOConn
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT * FROM GAINSAMT')
    Left = 39
    Top = 172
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
  object CDSet_SinChung: TADOQuery
    Connection = GADMCOS.ADOConn
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'select * from GAEDAPPT')
    Left = 513
    Top = 172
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
    object CDSet_SinChungEDIT_DTE: TStringField
      FieldName = 'EDIT_DTE'
      Size = 10
    end
    object CDSet_SinChungEDIT_ID: TStringField
      FieldName = 'EDIT_ID'
      Size = 5
    end
  end
  object CDSet_jungwon: TADOQuery
    Connection = GADMCOS.ADOConn
    Parameters = <>
    Left = 235
    Top = 172
  end
  object CDSet1: TADOQuery
    Connection = GADMCOS.ADOConn
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    Parameters = <>
    SQL.Strings = (
      'Select         '
      '   EDU_CRSE_CD,'
      '   EDU_YR,     '
      '   EDU_ORD_NUM,'
      '   EDU_PLACE,'#9
      '   EDU_SDTE,'#9#9
      '   EDU_EDTE,'#9#9
      '   LECT_NM     '
      'From GAEDCHAT  ')
    Left = 352
    Top = 174
    object CDSet1EDU_YR: TStringField
      Tag = 1
      DisplayLabel = #44368#50977#45380#46020
      FieldName = 'EDU_YR'
    end
    object CDSet1Lu_EDU_CRSE_CD: TStringField
      Tag = 1
      DisplayLabel = #44368#50977#44284#51221#47749
      FieldKind = fkLookup
      FieldName = 'Lu_EDU_CRSE_CD'
      LookupDataSet = CDSet_edu
      LookupKeyFields = 'EDU_CRSE_CD'
      LookupResultField = 'EDU_CRSE_NM'
      KeyFields = 'EDU_CRSE_CD'
      Lookup = True
    end
    object CDSet1EDU_CRSE_CD: TStringField
      Tag = 1
      DisplayLabel = #44368#50977#44284#51221#53076#46300
      FieldName = 'EDU_CRSE_CD'
    end
    object CDSet1EDU_ORD_NUM: TIntegerField
      Tag = 1
      DisplayLabel = #44368#50977#52264#49688
      FieldName = 'EDU_ORD_NUM'
    end
    object CDSet1EDU_PLACE: TStringField
      Tag = 1
      DisplayLabel = #44368#50977#51109#49548
      FieldName = 'EDU_PLACE'
      Size = 100
    end
    object CDSet1EDU_SDTE: TStringField
      Tag = 1
      DisplayLabel = #44368#50977#49884#51089#51068
      FieldName = 'EDU_SDTE'
      EditMask = '9999-99-99;0;_'
    end
    object CDSet1EDU_EDTE: TStringField
      Tag = 1
      DisplayLabel = #44368#50977#51333#47308#51068
      FieldName = 'EDU_EDTE'
      EditMask = '9999-99-99;0;_'
    end
    object CDSet1LECT_NM: TStringField
      Tag = 1
      DisplayLabel = #44053#49324#47749
      FieldName = 'LECT_NM'
      Size = 50
    end
  end
  object CDSetChk: TADOQuery
    Connection = GADMCOS.ADOConn
    Parameters = <>
    Left = 352
    Top = 221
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
      LookupDataSet = CDSet_edu
      LookupKeyFields = 'EDU_CRSE_CD'
      LookupResultField = 'EDU_CRSE_NM'
      KeyFields = 'EDU_CRSE_CD'
      Lookup = True
    end
  end
  object CDSetChk_GAEDUSAT: TADOQuery
    Connection = GADMCOS.ADOConn
    Parameters = <>
    Left = 551
    Top = 228
  end
  object CDSetChk_GAEDCHAT: TADOQuery
    Connection = GADMCOS.ADOConn
    Parameters = <>
    Left = 552
    Top = 288
  end
  object CDSet_APPT: TADOQuery
    Connection = GADMCOS.ADOConn
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    Parameters = <>
    SQL.Strings = (
      'SELECT A.*,B.NM FROM GAEDAPPT A,GAINSAMT B'
      'WHERE A.ID = B.ID')
    Left = 392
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
      LookupDataSet = CDSet_edu
      LookupKeyFields = 'EDU_CRSE_CD'
      LookupResultField = 'EDU_CRSE_NM'
      KeyFields = 'EDU_CRSE_CD'
      Lookup = True
    end
    object CDSet_APPTEDIT_DTE: TStringField
      FieldName = 'EDIT_DTE'
      Size = 10
    end
    object CDSet_APPTEDIT_ID: TStringField
      FieldName = 'EDIT_ID'
      Size = 5
    end
    object CDSet_APPTNM: TStringField
      FieldName = 'NM'
      Size = 10
    end
  end
  object AdvExcel1: TAdvExcel
    ExeName = 'Excel'
    FilterReturnedData = False
    StripCRLF = False
    Left = 455
    Top = 106
  end
end
