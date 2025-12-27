object GA6050S: TGA6050S
  Left = 245
  Top = 138
  BorderStyle = bsSingle
  Caption = 'GA6050S '#50629#51201#44256#44284#51088' '#49440#51221
  ClientHeight = 488
  ClientWidth = 880
  Color = clBtnFace
  Font.Charset = HANGEUL_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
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
  TextHeight = 13
  object DBGrid2: TDBGrid
    Left = 0
    Top = 79
    Width = 880
    Height = 390
    Align = alClient
    DataSource = DSh
    ImeName = #54620#44397#50612'('#54620#44544')'
    Options = [dgEditing, dgAlwaysShowEditor, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
    TabOrder = 0
    TitleFont.Charset = HANGEUL_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -13
    TitleFont.Name = #44404#47548#52404
    TitleFont.Style = []
    OnKeyPress = DBGrid2KeyPress
    Columns = <
      item
        Color = clSilver
        Expanded = False
        FieldName = 'ID'
        ReadOnly = True
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Width = 67
        Visible = True
      end
      item
        Color = clSilver
        Expanded = False
        FieldName = 'NM'
        ReadOnly = True
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Width = 71
        Visible = True
      end
      item
        Color = clSilver
        Expanded = False
        FieldName = 'Lu_JOBTYPE_CD'
        ReadOnly = True
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Width = 71
        Visible = True
      end
      item
        Color = clSilver
        Expanded = False
        FieldName = 'Lu_POSRK_CD'
        ReadOnly = True
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Width = 92
        Visible = True
      end
      item
        Color = clSilver
        Expanded = False
        FieldName = 'Lu_JOB_CD'
        ReadOnly = True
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
        Color = clSilver
        Expanded = False
        FieldName = 'Lu_TYPE_CD'
        Title.Alignment = taCenter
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
        FieldName = 'EV_ID1'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Width = 79
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'NM1'
        ReadOnly = True
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Width = 95
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'EV_ID2'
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
        FieldName = 'NM2'
        ReadOnly = True
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Width = 100
        Visible = True
      end>
  end
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 880
    Height = 79
    Align = alTop
    TabOrder = 1
    object Label1: TLabel
      Left = 81
      Top = 18
      Width = 15
      Height = 13
      Caption = #45380
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      OnClick = bbt_closeClick
    end
    object Label12: TLabel
      Left = 441
      Top = 18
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
    object cbb_DEPT: TComboBox
      Left = 479
      Top = 14
      Width = 220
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
      TabOrder = 7
      TabStop = False
      OnExit = cbb_DEPTExit
      OnKeyPress = cbb_DEPTKeyPress
    end
    object se_Year: TSpinEdit
      Left = 23
      Top = 14
      Width = 55
      Height = 22
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      MaxValue = 2090
      MinValue = 1990
      ParentFont = False
      TabOrder = 0
      Value = 2004
    end
    object rg_1: TRadioGroup
      Left = 125
      Top = 4
      Width = 289
      Height = 36
      Columns = 2
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ItemIndex = 0
      Items.Strings = (
        #51204#48152#44592#50629#51201
        #54980#48152#44592#50629#51201)
      ParentFont = False
      TabOrder = 1
    end
    object bbt_search: TBitBtn
      Left = 23
      Top = 44
      Width = 80
      Height = 30
      Caption = #51312#54924'(&F)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 2
      OnClick = bbt_searchClick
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
    object bbt_save: TBitBtn
      Left = 103
      Top = 44
      Width = 80
      Height = 30
      Caption = #51200#51109'(&S)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 3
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
      Left = 283
      Top = 44
      Width = 80
      Height = 30
      Caption = #51333#47308'(&X)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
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
    object BitBtn1: TBitBtn
      Left = 624
      Top = 43
      Width = 122
      Height = 30
      Caption = #44256#44284' '#51649#44400' '#49440#51221
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 5
      Visible = False
    end
    object DBLCBox099: TDBLookupComboBox
      Left = 479
      Top = 14
      Width = 220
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
      TabOrder = 6
      OnEnter = DBLCBox099Enter
      OnKeyDown = DBLCBox099KeyDown
    end
    object bbn_EXCEL: TBitBtn
      Left = 184
      Top = 44
      Width = 98
      Height = 30
      Caption = '&EXCEL'#48320#54872
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 8
      OnClick = bbn_EXCELClick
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
  object StatusBar1: TStatusBar
    Left = 0
    Top = 469
    Width = 880
    Height = 19
    Panels = <>
  end
  object Memo1: TMemo
    Left = 64
    Top = 312
    Width = 657
    Height = 105
    ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
    Lines.Strings = (
      'Memo1')
    TabOrder = 3
    Visible = False
  end
  object DSh: TDataSource
    DataSet = CDSeth
    Left = 136
    Top = 112
  end
  object DSnm: TDataSource
    DataSet = CDSetnm
    Left = 776
    Top = 96
  end
  object CDSeth: TADOQuery
    Connection = GADMCOS.ADOConn
    LockType = ltBatchOptimistic
    BeforePost = CDSethBeforePost
    Parameters = <>
    SQL.Strings = (
      'SELECT * FROM GAEVHAIT')
    Left = 96
    Top = 112
    object CDSethYR: TStringField
      Tag = 1
      DisplayLabel = #45380#46020
      FieldName = 'YR'
    end
    object CDSethID: TStringField
      Tag = 1
      DisplayLabel = #44060#51064#48264#54840
      FieldName = 'ID'
    end
    object CDSethNM: TStringField
      Tag = 1
      DisplayLabel = #49457#47749
      FieldName = 'NM'
    end
    object CDSethLu_JOBTYPE_CD: TStringField
      Tag = 1
      DisplayLabel = #51649#51333
      FieldKind = fkLookup
      FieldName = 'Lu_JOBTYPE_CD'
      LookupDataSet = GADMCOS.CDSet005
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'JOBTYPE_CD'
      Lookup = True
    end
    object CDSethLu_POSRK_CD: TStringField
      Tag = 1
      DisplayLabel = #51649#44553
      FieldKind = fkLookup
      FieldName = 'Lu_POSRK_CD'
      LookupDataSet = GADMCOS.CDSet007
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'POSRK_CD'
      Lookup = True
    end
    object CDSethLu_JOB_CD: TStringField
      Tag = 1
      DisplayLabel = #51649#47924
      FieldKind = fkLookup
      FieldName = 'Lu_JOB_CD'
      LookupDataSet = GADMCOS.CDSet009
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'JOB_CD'
      Lookup = True
    end
    object CDSethLu_TYPE_CD: TStringField
      Tag = 1
      DisplayLabel = #44256#44284#51649#44400
      FieldKind = fkLookup
      FieldName = 'Lu_TYPE_CD'
      LookupDataSet = GADMCOS.CDSet055
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'TYPE_CD'
      Lookup = True
    end
    object CDSethEV_ID1: TStringField
      Tag = 1
      DisplayLabel = '1'#52264#44060#51064#48264#54840
      FieldName = 'EV_ID1'
      OnChange = CDSethEV_ID1Change
    end
    object CDSethNM1: TStringField
      Tag = 1
      DisplayLabel = '1'#52264#44256#44284#51088#49457#47749
      FieldName = 'NM1'
    end
    object CDSethEV_ID2: TStringField
      Tag = 1
      DisplayLabel = '2'#52264#44060#51064#48264#54840
      FieldName = 'EV_ID2'
      OnChange = CDSethEV_ID2Change
    end
    object CDSethNM2: TStringField
      Tag = 1
      DisplayLabel = '2'#52264#44256#44284#51088#49457#47749
      FieldName = 'NM2'
    end
    object CDSethLu_DEPT_CD: TStringField
      DisplayLabel = #49548#49549#48512#49436
      FieldKind = fkLookup
      FieldName = 'Lu_DEPT_CD'
      LookupDataSet = GADMCOS.CDSet099
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'DEPT_CD'
      Lookup = True
    end
    object CDSethHALF: TStringField
      DisplayLabel = #48152#44592
      FieldName = 'HALF'
    end
    object CDSethJOBTYPE_CD: TStringField
      FieldName = 'JOBTYPE_CD'
    end
    object CDSethPOSRK_CD: TStringField
      FieldName = 'POSRK_CD'
    end
    object CDSethJOB_CD: TStringField
      FieldName = 'JOB_CD'
    end
    object CDSethDEPT_CD: TStringField
      FieldName = 'DEPT_CD'
    end
    object CDSethCOST_UNT_CD: TStringField
      FieldName = 'COST_UNT_CD'
    end
    object CDSethTYPE_CD: TStringField
      FieldName = 'TYPE_CD'
    end
    object CDSethT_PT1: TBCDField
      FieldName = 'T_PT1'
      Precision = 12
      Size = 0
    end
    object CDSethT_PT2: TBCDField
      FieldName = 'T_PT2'
      Precision = 12
      Size = 0
    end
    object CDSethT_COM_PT: TBCDField
      FieldName = 'T_COM_PT'
      Precision = 12
      Size = 0
    end
    object CDSethT_COM_PT2: TBCDField
      FieldName = 'T_COM_PT2'
      Precision = 12
      Size = 0
    end
    object CDSethT_PT: TBCDField
      FieldName = 'T_PT'
      Precision = 12
      Size = 0
    end
    object CDSethABCD1: TStringField
      FieldName = 'ABCD1'
    end
    object CDSethABCD2: TStringField
      FieldName = 'ABCD2'
    end
    object CDSethEDIT_DTE: TStringField
      FieldName = 'EDIT_DTE'
      Size = 10
    end
    object CDSethEDIT_ID: TStringField
      FieldName = 'EDIT_ID'
    end
  end
  object CDSetnm: TADOQuery
    Connection = GADMCOS.ADOConn
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT * FROM GAINSAMT')
    Left = 720
    Top = 104
    object CDSetnmID: TStringField
      FieldName = 'ID'
    end
    object CDSetnmNM: TStringField
      FieldName = 'NM'
    end
    object CDSetnmDEPT_CD: TStringField
      FieldName = 'DEPT_CD'
    end
    object CDSetnmLu_DEPT_CD: TStringField
      FieldKind = fkLookup
      FieldName = 'Lu_DEPT_CD'
      LookupDataSet = GADMCOS.CDSet_dept
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'DEPT_CD'
      Lookup = True
    end
    object CDSetnmRET_DTE: TStringField
      FieldName = 'RET_DTE'
    end
    object CDSetnmJOBTYPE_CD: TStringField
      FieldName = 'JOBTYPE_CD'
    end
    object CDSetnmPOSRK_CD: TStringField
      FieldName = 'POSRK_CD'
    end
    object CDSetnmCOST_UNT_CD: TStringField
      FieldName = 'COST_UNT_CD'
    end
  end
end
