object GA4270S: TGA4270S
  Left = 280
  Top = 156
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsSingle
  Caption = 'GA4270S '#44368#50977#49888#52397#49436' '#51064#49604
  ClientHeight = 523
  ClientWidth = 892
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
  object GroupBox1: TGroupBox
    Left = 0
    Top = 0
    Width = 892
    Height = 78
    Align = alTop
    Caption = #51312#54924#51312#44148
    TabOrder = 0
    object Label1: TLabel
      Left = 22
      Top = 24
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
      Left = 7
      Top = 51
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
      Left = 347
      Top = 24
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
      Left = 347
      Top = 48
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
    object DBLCBox037: TDBLookupComboBox
      Left = 88
      Top = 20
      Width = 230
      Height = 21
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'CCD'
      ListField = 'CODNAME'
      ListSource = DS037
      TabOrder = 0
    end
    object DBLCBox_edu: TDBLookupComboBox
      Left = 88
      Top = 47
      Width = 230
      Height = 21
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'EDU_CRSE_CD'
      ListField = 'EDU_CRSE_NM'
      ListSource = DS_edu
      TabOrder = 1
    end
    object bbt_find: TBitBtn
      Left = 477
      Top = 29
      Width = 80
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
      Left = 413
      Top = 20
      Width = 57
      Height = 22
      MaxLength = 4
      MaxValue = 2100
      MinValue = 1980
      TabOrder = 2
      Value = 2004
    end
    object SpinEd_Chasu: TSpinEdit
      Left = 413
      Top = 44
      Width = 41
      Height = 22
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
    object bbt_close: TBitBtn
      Left = 739
      Top = 29
      Width = 80
      Height = 25
      Caption = #51333#47308'(&X)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 6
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
      Left = 558
      Top = 29
      Width = 80
      Height = 25
      Caption = #51064#49604'(&P)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 7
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
    object btn_EXCEL: TBitBtn
      Left = 639
      Top = 29
      Width = 99
      Height = 25
      Caption = '&EXCEL'#48320#54872
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 8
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
  end
  object DBGrid1: TDBGrid
    Left = 0
    Top = 78
    Width = 892
    Height = 426
    Align = alClient
    DataSource = DS1
    ImeName = #54620#44397#50612'('#54620#44544')'
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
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
        FieldName = 'Ca_NO'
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
        FieldName = 'ID'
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
        FieldName = 'NM'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Width = 97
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
        Width = 73
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Lu_JOBTYPE_CD'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Width = 114
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Lu_POSRK_CD'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Width = 132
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
        Width = 127
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Lu_COST_UNT_CD'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Width = 114
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Lu_JOB_CD'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Width = 88
        Visible = True
      end>
  end
  object pl_Wait2: TPanel
    Left = 304
    Top = 162
    Width = 253
    Height = 56
    BevelInner = bvLowered
    BevelWidth = 2
    Color = 8421631
    TabOrder = 2
    Visible = False
    object Label17: TLabel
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
    Top = 504
    Width = 892
    Height = 19
    Panels = <>
  end
  object DS1: TDataSource
    DataSet = CDSet1
    Left = 424
    Top = 248
  end
  object CDSet037: TADOQuery
    Active = True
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
    Top = 65525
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
    Top = 65524
  end
  object CDSet_edu: TADOQuery
    Connection = GADMCOS.ADOConn
    Parameters = <>
    SQL.Strings = (
      'Select           '
      '    EDU_CRSE_CD, '
      '    EDU_YR,      '
      '    EDU_ORD_NUM, '
      '    JOBTYPE_CD,'#9
      '    SEX,'#9'        '
      '    POSRK_CD,'#9'  '
      '    BLNDEPT,'#9'    '
      '    JOB_CD,      '
      '    EDU_CAPA,    '
      '    ATT_NUM      '
      'From GAEDCAPT')
    Left = 364
    Top = 65515
    object CDSet_eduEDU_CRSE_CD: TStringField
      DisplayWidth = 8
      FieldName = 'EDU_CRSE_CD'
      Size = 8
    end
    object CDSet_eduEDU_CRSE_NM: TStringField
      DisplayWidth = 100
      FieldName = 'EDU_CRSE_NM'
      Size = 100
    end
  end
  object DS_edu: TDataSource
    DataSet = CDSet_edu
    Left = 419
    Top = 65515
  end
  object CDSet1: TADOQuery
    Connection = GADMCOS.ADOConn
    OnCalcFields = CDSet1CalcFields
    Parameters = <>
    Left = 368
    Top = 248
    object CDSet1ID: TStringField
      Tag = 1
      DisplayLabel = #44060#51064#48264#54840
      FieldName = 'ID'
    end
    object CDSet1NM: TStringField
      Tag = 1
      DisplayLabel = #49457#47749
      FieldName = 'NM'
    end
    object CDSet1Lu_DEPT_CD: TStringField
      Tag = 1
      DisplayLabel = #49548#49549
      FieldKind = fkLookup
      FieldName = 'Lu_DEPT_CD'
      LookupDataSet = GADMCOS.CDSet099
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'DEPT_CD'
      Lookup = True
    end
    object CDSet1Lu_JOBTYPE_CD: TStringField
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
    object CDSet1Lu_POSRK_CD: TStringField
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
    object CDSet1Lu_COST_UNT_CD: TStringField
      Tag = 1
      DisplayLabel = #44540#47924#51648
      FieldKind = fkLookup
      FieldName = 'Lu_COST_UNT_CD'
      LookupDataSet = GADMCOS.CDSet_dept
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'COST_UNT_CD'
      Lookup = True
    end
    object CDSet1Lu_JOB_CD: TStringField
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
    object CDSet1EDU_YR: TStringField
      Tag = 1
      DisplayLabel = #44368#50977#45380#46020
      FieldName = 'EDU_YR'
    end
    object CDSet1Lu_EDU_CRSE: TStringField
      Tag = 1
      DisplayLabel = #44368#50977#44284#51221#47749
      FieldKind = fkLookup
      FieldName = 'Lu_EDU_CRSE'
      LookupDataSet = GADMCOS.CDSet_edu
      LookupKeyFields = 'EDU_CRSE_CD'
      LookupResultField = 'EDU_CRSE_NM'
      KeyFields = 'EDU_CRSE_CD'
      Lookup = True
    end
    object CDSet1EDU_ORD_NUM: TIntegerField
      Tag = 1
      DisplayLabel = #44368#50977#52264#49688
      FieldName = 'EDU_ORD_NUM'
    end
    object CDSet1EDU_CRSE_CD: TStringField
      DisplayLabel = #44368#50977#53076#46300
      FieldName = 'EDU_CRSE_CD'
    end
    object CDSet1DEPT_CD: TStringField
      FieldName = 'DEPT_CD'
    end
    object CDSet1COST_UNT_CD: TStringField
      FieldName = 'COST_UNT_CD'
    end
    object CDSet1JOBTYPE_CD: TStringField
      FieldName = 'JOBTYPE_CD'
    end
    object CDSet1POSRK_CD: TStringField
      FieldName = 'POSRK_CD'
    end
    object CDSet1JOB_CD: TStringField
      FieldName = 'JOB_CD'
    end
    object CDSet1INTEL: TStringField
      DisplayLabel = #51204#54868#48264#54840
      FieldName = 'INTEL'
    end
    object CDSet1REQ_DTETM: TStringField
      DisplayLabel = #49888#52397#51068#49884
      FieldName = 'REQ_DTETM'
    end
    object CDSet1APPR_ID: TStringField
      FieldName = 'APPR_ID'
    end
    object CDSet1EDU_APPR_YN: TStringField
      FieldName = 'EDU_APPR_YN'
    end
    object CDSet1Ca_NO: TIntegerField
      DisplayLabel = #49692#48264
      FieldKind = fkCalculated
      FieldName = 'Ca_NO'
      Calculated = True
    end
    object CDSet1EDIT_ID: TStringField
      DisplayLabel = #51077#47141#51088
      FieldName = 'EDIT_ID'
    end
  end
  object AdvExcel1: TAdvExcel
    ExeName = 'Excel'
    FilterReturnedData = False
    StripCRLF = False
    Left = 663
    Top = 65530
  end
end
