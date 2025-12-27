object GA9010S: TGA9010S
  Left = 252
  Top = 140
  BorderStyle = bsSingle
  Caption = 'GA9010S '#49345#44540#48708#51649#50896#51312#54924
  ClientHeight = 472
  ClientWidth = 901
  Color = clBtnFace
  Font.Charset = HANGEUL_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = #44404#47548#52404
  Font.Style = []
  FormStyle = fsMDIChild
  OldCreateOrder = False
  Position = poDesktopCenter
  Visible = True
  OnClose = FormClose
  OnCloseQuery = FormCloseQuery
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object GroupBox1: TGroupBox
    Left = 0
    Top = 0
    Width = 901
    Height = 72
    Align = alTop
    Caption = '['#51312#54924#51312#44148']'
    TabOrder = 0
    object Label6: TLabel
      Left = 617
      Top = 23
      Width = 7
      Height = 13
      Caption = '~'
    end
    object Label7: TLabel
      Left = 617
      Top = 45
      Width = 7
      Height = 13
      Caption = '~'
    end
    object Label1: TLabel
      Left = 11
      Top = 23
      Width = 62
      Height = 13
      Caption = #49548'    '#49549
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label2: TLabel
      Left = 262
      Top = 23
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
    object Label3: TLabel
      Left = 11
      Top = 45
      Width = 60
      Height = 13
      Caption = #44540#47924#51648#47749
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object DTP_INDTE1: TDateTimePicker
      Left = 513
      Top = 19
      Width = 97
      Height = 21
      Date = 35855.578402893500000000
      Time = 35855.578402893500000000
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 6
    end
    object DTP_INDTE2: TDateTimePicker
      Left = 633
      Top = 19
      Width = 97
      Height = 21
      Date = 36220.578402893500000000
      Time = 36220.578402893500000000
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 7
    end
    object DTP_RETDTE1: TDateTimePicker
      Left = 513
      Top = 41
      Width = 97
      Height = 21
      Date = 35855.578402893500000000
      Time = 35855.578402893500000000
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 9
    end
    object DTP_RETDTE2: TDateTimePicker
      Left = 633
      Top = 41
      Width = 97
      Height = 21
      Date = 36220.578402893500000000
      Time = 36220.578402893500000000
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 10
    end
    object CBoxIN_DTE: TCheckBox
      Left = 441
      Top = 21
      Width = 65
      Height = 17
      Caption = #51077#49324#51068
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 5
    end
    object CBoxRET_DTE: TCheckBox
      Left = 441
      Top = 43
      Width = 65
      Height = 17
      Caption = #53748#49324#51068
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 8
    end
    object DBLCBox005Z: TDBLookupComboBox
      Left = 302
      Top = 19
      Width = 137
      Height = 21
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'CCD'
      ListField = 'CODNAME'
      ListSource = GADMCOS.DS005Z
      TabOrder = 2
      OnKeyDown = DBLCBox005ZKeyDown
    end
    object cbb_Dept: TComboBox
      Left = 80
      Top = 19
      Width = 180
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
      TabOrder = 0
      TabStop = False
      OnExit = cbb_DeptExit
      OnKeyPress = cbb_DeptKeyPress
    end
    object DBLCBox099: TDBLookupComboBox
      Left = 80
      Top = 19
      Width = 180
      Height = 21
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'CCD'
      ListField = 'CODNAME'
      ListSource = GADMCOS.DS099
      ParentFont = False
      TabOrder = 1
      OnEnter = DBLCBox099Enter
      OnKeyDown = DBLCBox099KeyDown
    end
    object cbb_Dept2: TComboBox
      Left = 80
      Top = 41
      Width = 180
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
      OnExit = cbb_Dept2Exit
      OnKeyPress = cbb_Dept2KeyPress
    end
    object DBLCBox0992: TDBLookupComboBox
      Left = 80
      Top = 41
      Width = 180
      Height = 21
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'CCD'
      ListField = 'CODNAME'
      ListSource = GADMCOS.DS_dept
      ParentFont = False
      TabOrder = 4
      OnEnter = DBLCBox0992Enter
      OnKeyDown = DBLCBox0992KeyDown
    end
    object bbt_close: TBitBtn
      Left = 814
      Top = 8
      Width = 81
      Height = 30
      Caption = #51333#47308'(&X)'
      TabOrder = 12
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
      Left = 733
      Top = 8
      Width = 81
      Height = 30
      Caption = #51312#54924'(&F)'
      TabOrder = 11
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
    object bbt_Text: TBitBtn
      Left = 733
      Top = 39
      Width = 163
      Height = 30
      Caption = 'TEXT '#48320#54872
      TabOrder = 13
      OnClick = bbt_TextClick
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000120B0000120B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00500000000055
        555557777777775F55550FFFFFFFFF0555557F5555555F7FFF5F0FEEEEEE0000
        05007F555555777775770FFFFFF0BFBFB00E7F5F5557FFF557770F0EEEE000FB
        FB0E7F75FF57775555770FF00F0FBFBFBF0E7F57757FFFF555770FE0B00000FB
        FB0E7F575777775555770FFF0FBFBFBFBF0E7F5575FFFFFFF5770FEEE0000000
        FB0E7F555777777755770FFFFF0B00BFB0007F55557577FFF7770FEEEEE0B000
        05557F555557577775550FFFFFFF0B0555557FF5F5F57575F55500F0F0F0F0B0
        555577F7F7F7F7F75F5550707070700B055557F7F7F7F7757FF5507070707050
        9055575757575757775505050505055505557575757575557555}
      NumGlyphs = 2
    end
  end
  object DBGrid1: TDBGrid
    Left = 0
    Top = 72
    Width = 901
    Height = 381
    Align = alClient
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
    TabOrder = 1
    TitleFont.Charset = HANGEUL_CHARSET
    TitleFont.Color = clNavy
    TitleFont.Height = -13
    TitleFont.Name = #44404#47548#52404
    TitleFont.Style = [fsBold]
    Columns = <
      item
        Expanded = False
        FieldName = 'ID'
        Width = 61
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'NM'
        Width = 56
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'ENG_NM'
        Width = 88
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'SSN'
        Width = 100
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Lu_DEPT_CD'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Lu_JOBTYPE_CD'
        Width = 89
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Lu_COST_UNT_CD'
        Width = 105
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'IN_DTE'
        Width = 97
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'RET_DTE'
        Width = 82
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'HOUSE_TEL'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'INTEL'
        Width = 97
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'PAGER_NO'
        Width = 85
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'HPHONE_NO'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'REGIT_NO'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'COMP_NM'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'JOBTYPE_ENM'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'ACCNO'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'CARD'
        Width = 111
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'GAUN'
        Width = 80
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'GIJANG'
        Width = 75
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'SOMEA'
        Width = 75
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'EMAIL_ADDR'
        Width = 179
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Lu_ADDR_ZIP'
        Width = 130
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'ADDR'
        Width = 374
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'ADDR2'
        Width = 240
        Visible = True
      end>
  end
  object pl_Wait2: TPanel
    Left = 307
    Top = 225
    Width = 196
    Height = 42
    BevelInner = bvLowered
    BevelWidth = 2
    Caption = 'pl_Wait2'
    Color = 8421631
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clBlack
    Font.Height = -13
    Font.Name = #44404#47548#52404
    Font.Style = []
    ParentFont = False
    TabOrder = 2
    Visible = False
    object Label10: TLabel
      Left = 18
      Top = 14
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
  end
  object Panel5: TPanel
    Left = 10
    Top = -1
    Width = 83
    Height = 19
    BevelOuter = bvNone
    Caption = #51312#54924' '#51312#44148
    Color = clNavy
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clWhite
    Font.Height = -13
    Font.Name = #44404#47548#52404
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 3
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 453
    Width = 901
    Height = 19
    Panels = <>
  end
  object Memo1: TMemo
    Left = 56
    Top = 328
    Width = 809
    Height = 89
    ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
    Lines.Strings = (
      'Memo1')
    TabOrder = 5
    Visible = False
  end
  object DS1: TDataSource
    DataSet = CDSet1
    Left = 344
    Top = 128
  end
  object SaveDialog1: TSaveDialog
    Filter = #53581#49828#53944' '#54028#51068'|*.txt'
    Options = [ofOverwritePrompt, ofHideReadOnly, ofEnableSizing]
    Title = 'Text'#48320#54872' '#51200#51109
    Left = 60
    Top = 196
  end
  object CDSet1: TADOQuery
    Connection = GADMCOS.ADOConn
    Parameters = <>
    Left = 288
    Top = 128
    object CDSet1ID: TStringField
      DisplayLabel = #44060#51064#48264#54840
      FieldName = 'ID'
    end
    object CDSet1NM: TStringField
      DisplayLabel = #49457#47749
      FieldName = 'NM'
    end
    object CDSet1ENG_NM: TStringField
      DisplayLabel = #50689#47928#49457#47749
      FieldName = 'ENG_NM'
    end
    object CDSet1HANMUN_NM: TStringField
      DisplayLabel = #54620#47928#47749
      FieldName = 'HANMUN_NM'
    end
    object CDSet1SSN: TStringField
      DisplayLabel = #51452#48124#46321#47197#48264#54840
      FieldName = 'SSN'
      EditMask = '000000-0000000;0;_'
    end
    object CDSet1Lu_DEPT_CD: TStringField
      DisplayLabel = #49548#49549#48512#49436#47749
      FieldKind = fkLookup
      FieldName = 'Lu_DEPT_CD'
      LookupDataSet = GADMCOS.LU_INSAMBT_VIEW
      LookupKeyFields = 'ID'
      LookupResultField = 'DEPT_NAME'
      KeyFields = 'ID'
      Lookup = True
    end
    object CDSet1Lu_JOBTYPE_CD: TStringField
      DisplayLabel = #51649#51333
      FieldKind = fkLookup
      FieldName = 'Lu_JOBTYPE_CD'
      LookupDataSet = GADMCOS.LU_INSAMBT_VIEW
      LookupKeyFields = 'ID'
      LookupResultField = 'JOBTYPE_NAME'
      KeyFields = 'ID'
      Lookup = True
    end
    object CDSet1Lu_COST_UNT_CD: TStringField
      DisplayLabel = #44540#47924#51648#47749
      FieldKind = fkLookup
      FieldName = 'Lu_COST_UNT_CD'
      LookupDataSet = GADMCOS.LU_INSAMBT_VIEW
      LookupKeyFields = 'ID'
      LookupResultField = 'COST_UNT_CD'
      KeyFields = 'ID'
      Lookup = True
    end
    object CDSet1IN_DTE: TStringField
      DisplayLabel = #51077#49324#51068#51088
      FieldName = 'IN_DTE'
      EditMask = '!0000-!90-90;0;_'
    end
    object CDSet1RET_DTE: TStringField
      DisplayLabel = #53748#51649#51068#51088
      FieldName = 'RET_DTE'
      EditMask = '!0000-!90-90;0;_'
    end
    object CDSet1Lu_ADDR_ZIP: TStringField
      DisplayLabel = #51452#49548#46041
      DisplayWidth = 100
      FieldKind = fkLookup
      FieldName = 'Lu_ADDR_ZIP'
      LookupDataSet = GADMCOS.LU_INSAMBT_VIEW
      LookupKeyFields = 'ID'
      LookupResultField = 'ZIPNAME'
      KeyFields = 'ID'
      Size = 100
      Lookup = True
    end
    object CDSet1ADDR: TStringField
      DisplayLabel = #51452#49548#48264#51648
      FieldName = 'ADDR'
      Size = 100
    end
    object CDSet1HOUSE_TEL: TStringField
      DisplayLabel = #51204#54868#48264#54840
      FieldName = 'HOUSE_TEL'
    end
    object CDSet1INTEL: TStringField
      DisplayLabel = #44396#45236#51204#54868#48264#54840
      FieldName = 'INTEL'
    end
    object CDSet1PAGER_NO: TStringField
      DisplayLabel = #54840#52636#48264#54840
      FieldName = 'PAGER_NO'
    end
    object CDSet1HPHONE_NO: TStringField
      DisplayLabel = #55092#45824#54256#48264#54840
      FieldName = 'HPHONE_NO'
    end
    object CDSet1ADDR2: TStringField
      DisplayLabel = #48376#51201
      FieldName = 'ADDR2'
      Size = 100
    end
    object CDSet1REGIT_NO: TStringField
      DisplayLabel = #51204#44277#51032#46321#47197#48264#54840
      FieldName = 'REGIT_NO'
    end
    object CDSet1JOBTYPE_ENM: TStringField
      DisplayLabel = #51649#51333#50557#50612
      FieldName = 'JOBTYPE_ENM'
    end
    object CDSet1EMAIL_ADDR: TStringField
      DisplayLabel = 'EMAIL '#51452#49548
      FieldName = 'EMAIL_ADDR'
      Size = 100
    end
    object CDSet1ACCNO: TStringField
      DisplayLabel = #51008#54665#44228#51340#48264#54840
      FieldName = 'ACCNO'
    end
    object CDSet1COMP_NM: TStringField
      DisplayLabel = #54924#49324#47749
      FieldName = 'COMP_NM'
      Size = 30
    end
    object CDSet1GAUN: TStringField
      DisplayLabel = #44032#50868
      FieldName = 'GAUN'
    end
    object CDSet1GIJANG: TStringField
      DisplayLabel = #44592#51109
      FieldName = 'GIJANG'
    end
    object CDSet1SOMEA: TStringField
      DisplayLabel = #49548#47588
      FieldName = 'SOMEA'
    end
    object CDSet1SUBJECT: TStringField
      DisplayLabel = #44368#50977#45236#50857
      FieldName = 'SUBJECT'
      Size = 50
    end
    object CDSet1ADM_DTE: TStringField
      DisplayLabel = #49849#51064#51068#51088
      FieldName = 'ADM_DTE'
    end
    object CDSet1Lu_POSRK_CD: TStringField
      DisplayLabel = #51649#44553
      FieldKind = fkLookup
      FieldName = 'Lu_POSRK_CD'
      LookupDataSet = GADMCOS.CDSet007
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'POSRK_CD'
      Lookup = True
    end
    object CDSet1SINGUM: TStringField
      FieldName = 'SINGUM'
    end
    object CDSet1CARD: TStringField
      DisplayLabel = #49888#48516#51473#48156#44553#50668#48512
      FieldName = 'CARD'
    end
    object CDSet1Ca_NO: TIntegerField
      DisplayLabel = 'NO'
      FieldKind = fkCalculated
      FieldName = 'Ca_NO'
      Calculated = True
    end
    object CDSet1BRTH_CLS: TStringField
      FieldName = 'BRTH_CLS'
    end
    object CDSet1JOBTYPE_CD: TStringField
      FieldName = 'JOBTYPE_CD'
    end
    object CDSet1DEPT_CD: TStringField
      FieldName = 'DEPT_CD'
    end
    object CDSet1COST_UNT_CD: TStringField
      FieldName = 'COST_UNT_CD'
    end
    object CDSet1LICNO: TStringField
      FieldName = 'LICNO'
    end
    object CDSet1BRTH: TStringField
      DisplayLabel = #49373#51068
      FieldName = 'BRTH'
    end
    object CDSet1ADDR_ZIP: TStringField
      FieldName = 'ADDR_ZIP'
    end
    object CDSet1POSRK_CD: TStringField
      FieldName = 'POSRK_CD'
    end
  end
end
