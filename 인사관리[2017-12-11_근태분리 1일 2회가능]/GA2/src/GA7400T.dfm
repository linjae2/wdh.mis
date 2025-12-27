object GA7400S: TGA7400S
  Left = 293
  Top = 206
  BorderStyle = bsSingle
  Caption = 'GA7400S '#51064#53556#48176#52824' '#48143' '#54217#44032#44288#47532
  ClientHeight = 558
  ClientWidth = 942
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
  OnCloseQuery = FormCloseQuery
  OnKeyDown = FormKeyDown
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object GroupBox1: TGroupBox
    Left = 0
    Top = 0
    Width = 942
    Height = 58
    Align = alTop
    Caption = #51312#54924#51312#44148
    TabOrder = 0
    object Label2: TLabel
      Left = 15
      Top = 26
      Width = 30
      Height = 13
      Caption = #45380#50900
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label1: TLabel
      Left = 162
      Top = 27
      Width = 30
      Height = 13
      Caption = #44284#47785
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      Visible = False
    end
    object SpinEditYY: TSpinEdit
      Left = 50
      Top = 23
      Width = 57
      Height = 22
      MaxValue = 2090
      MinValue = 1980
      TabOrder = 0
      Value = 2004
    end
    object bbt_search: TBitBtn
      Left = 361
      Top = 21
      Width = 85
      Height = 30
      Caption = #51312#54924'(&F)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 1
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
    object bbt_print: TBitBtn
      Left = 531
      Top = 21
      Width = 85
      Height = 30
      Caption = #51064#49604'(&P)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 2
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
    object bbt_close: TBitBtn
      Left = 717
      Top = 21
      Width = 85
      Height = 30
      Caption = #51333#47308'(&X)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 3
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
    object bbt_save: TBitBtn
      Left = 446
      Top = 21
      Width = 85
      Height = 30
      Caption = #51200#51109'(&S)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 4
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
    object btn_EXCEL: TBitBtn
      Left = 617
      Top = 21
      Width = 100
      Height = 30
      Caption = '&EXCEL'#48320#54872
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 5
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
    object bbt_Find: TBitBtn
      Left = 804
      Top = 21
      Width = 108
      Height = 30
      Caption = #54217#44032#51312#54924'(&Q)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 6
      OnClick = bbt_FindClick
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
    object DBLCBox049: TDBLookupComboBox
      Left = 196
      Top = 23
      Width = 161
      Height = 21
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'CCD'
      ListField = 'CDNM'
      ListSource = GADMCOS.DS049
      ParentFont = False
      TabOrder = 7
      Visible = False
    end
    object SpinEditMM: TSpinEdit
      Left = 108
      Top = 23
      Width = 41
      Height = 22
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      MaxLength = 2
      MaxValue = 12
      MinValue = 1
      ParentFont = False
      TabOrder = 8
      Value = 6
    end
  end
  object DBGrid1: TDBGrid
    Left = 0
    Top = 58
    Width = 942
    Height = 481
    Align = alClient
    DataSource = DS1
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clBlack
    Font.Height = -13
    Font.Name = #44404#47548#52404
    Font.Style = []
    ImeName = #54620#44397#50612'('#54620#44544')'
    Options = [dgEditing, dgAlwaysShowEditor, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit]
    ParentFont = False
    TabOrder = 1
    TitleFont.Charset = HANGEUL_CHARSET
    TitleFont.Color = clNavy
    TitleFont.Height = -13
    TitleFont.Name = #44404#47548#52404
    TitleFont.Style = [fsBold]
    OnDblClick = DBGrid1DblClick
    OnKeyPress = DBGrid1KeyPress
    Columns = <
      item
        Expanded = False
        FieldName = 'ID'
        ReadOnly = True
        Title.Alignment = taCenter
        Title.Caption = #44060#51064#48264#54840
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
        FieldName = 'NM'
        ReadOnly = True
        Title.Alignment = taCenter
        Title.Caption = #49457#47749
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
        FieldName = 'SSN'
        ReadOnly = True
        Title.Alignment = taCenter
        Title.Caption = #51452#48124#46321#47197#48264#54840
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
        FieldName = 'Lu_DEPT_CD03'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Width = 55
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Lu_DEPT_CD04'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Width = 55
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Lu_DEPT_CD05'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Width = 55
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Lu_DEPT_CD06'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Width = 55
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Lu_DEPT_CD07'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Width = 55
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Lu_DEPT_CD08'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Width = 55
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Lu_DEPT_CD09'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Width = 55
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Lu_DEPT_CD10'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Width = 55
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Lu_DEPT_CD11'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Width = 55
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Lu_DEPT_CD12'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Width = 55
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Lu_DEPT_CD01'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Width = 55
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Lu_DEPT_CD02'
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Width = 55
        Visible = True
      end>
  end
  object Panel5: TPanel
    Left = 3
    Top = -2
    Width = 86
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
    TabOrder = 2
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 539
    Width = 942
    Height = 19
    Panels = <>
  end
  object pl_Wait2: TPanel
    Left = 325
    Top = 229
    Width = 253
    Height = 56
    BevelInner = bvLowered
    BevelWidth = 2
    Color = 8421631
    TabOrder = 4
    Visible = False
    object Label17: TLabel
      Left = 56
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
      Left = 10
      Top = 5
      Width = 16
      Height = 16
      Active = True
      CommonAVI = aviFindComputer
      StopFrame = 8
    end
  end
  object Memo1: TMemo
    Left = 128
    Top = 352
    Width = 633
    Height = 97
    ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
    Lines.Strings = (
      'Memo1')
    TabOrder = 5
    Visible = False
  end
  object DS1: TDataSource
    DataSet = CDSet1
    Left = 232
    Top = 176
  end
  object CDSet1: TADOQuery
    Connection = GADMCOS.ADOConn
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    BeforePost = CDSet1BeforePost
    Parameters = <>
    SQL.Strings = (
      'SELECT A.*, B.NM, B.SSN FROM GAINRTPT A, GAINSAMT B'
      'WHERE A.ID = B.ID'
      'AND B.JOBTYPE_CD = '#39'16'#39
      'AND B.POSRK_CD   = '#39'25'#39
      'AND SUBSTRING(BLN_DTE, 1,4) = '#39'2004'#39)
    Left = 184
    Top = 176
    object CDSet1YR: TStringField
      Tag = 1
      FieldName = 'YR'
      Size = 4
    end
    object CDSet1ID: TStringField
      Tag = 1
      FieldName = 'ID'
      Size = 5
    end
    object CDSet1NM: TStringField
      Tag = 1
      FieldName = 'NM'
      Size = 10
    end
    object CDSet1SSN: TStringField
      Tag = 1
      FieldName = 'SSN'
      EditMask = '000000-0000000;0;_'
      Size = 13
    end
    object CDSet1Lu_DEPT_CD01: TStringField
      Tag = 1
      DisplayLabel = '1'#50900
      FieldKind = fkLookup
      FieldName = 'Lu_DEPT_CD01'
      LookupDataSet = GADMCOS.CDSet049
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'DEPT_CD01'
      Lookup = True
    end
    object CDSet1Lu_DEPT_CD02: TStringField
      Tag = 1
      DisplayLabel = '2'#50900
      FieldKind = fkLookup
      FieldName = 'Lu_DEPT_CD02'
      LookupDataSet = GADMCOS.CDSet049
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'DEPT_CD02'
      Lookup = True
    end
    object CDSet1Lu_DEPT_CD03: TStringField
      Tag = 1
      DisplayLabel = '3'#50900
      FieldKind = fkLookup
      FieldName = 'Lu_DEPT_CD03'
      LookupDataSet = GADMCOS.CDSet049
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'DEPT_CD03'
      Lookup = True
    end
    object CDSet1Lu_DEPT_CD04: TStringField
      Tag = 1
      DisplayLabel = '4'#50900
      FieldKind = fkLookup
      FieldName = 'Lu_DEPT_CD04'
      LookupDataSet = GADMCOS.CDSet049
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'DEPT_CD04'
      Lookup = True
    end
    object CDSet1Lu_DEPT_CD05: TStringField
      Tag = 1
      DisplayLabel = '5'#50900
      FieldKind = fkLookup
      FieldName = 'Lu_DEPT_CD05'
      LookupDataSet = GADMCOS.CDSet049
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'DEPT_CD05'
      Lookup = True
    end
    object CDSet1Lu_DEPT_CD06: TStringField
      Tag = 1
      DisplayLabel = '6'#50900
      FieldKind = fkLookup
      FieldName = 'Lu_DEPT_CD06'
      LookupDataSet = GADMCOS.CDSet049
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'DEPT_CD06'
      Lookup = True
    end
    object CDSet1Lu_DEPT_CD07: TStringField
      Tag = 1
      DisplayLabel = '7'#50900
      FieldKind = fkLookup
      FieldName = 'Lu_DEPT_CD07'
      LookupDataSet = GADMCOS.CDSet049
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'DEPT_CD07'
      Lookup = True
    end
    object CDSet1Lu_DEPT_CD08: TStringField
      Tag = 1
      DisplayLabel = '8'#50900
      FieldKind = fkLookup
      FieldName = 'Lu_DEPT_CD08'
      LookupDataSet = GADMCOS.CDSet049
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'DEPT_CD08'
      Lookup = True
    end
    object CDSet1Lu_DEPT_CD09: TStringField
      Tag = 1
      DisplayLabel = '9'#50900
      FieldKind = fkLookup
      FieldName = 'Lu_DEPT_CD09'
      LookupDataSet = GADMCOS.CDSet049
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'DEPT_CD09'
      Lookup = True
    end
    object CDSet1Lu_DEPT_CD10: TStringField
      Tag = 1
      DisplayLabel = '10'#50900
      FieldKind = fkLookup
      FieldName = 'Lu_DEPT_CD10'
      LookupDataSet = GADMCOS.CDSet049
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'DEPT_CD10'
      Lookup = True
    end
    object CDSet1Lu_DEPT_CD11: TStringField
      Tag = 1
      DisplayLabel = '11'#50900
      FieldKind = fkLookup
      FieldName = 'Lu_DEPT_CD11'
      LookupDataSet = GADMCOS.CDSet049
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'DEPT_CD11'
      Lookup = True
    end
    object CDSet1Lu_DEPT_CD12: TStringField
      Tag = 1
      DisplayLabel = '12'#50900
      FieldKind = fkLookup
      FieldName = 'Lu_DEPT_CD12'
      LookupDataSet = GADMCOS.CDSet049
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'DEPT_CD12'
      Lookup = True
    end
    object CDSet1DEPT_CD03: TStringField
      FieldName = 'DEPT_CD03'
    end
    object CDSet1DEPT_CD04: TStringField
      FieldName = 'DEPT_CD04'
    end
    object CDSet1DEPT_CD05: TStringField
      FieldName = 'DEPT_CD05'
    end
    object CDSet1DEPT_CD06: TStringField
      FieldName = 'DEPT_CD06'
    end
    object CDSet1DEPT_CD07: TStringField
      FieldName = 'DEPT_CD07'
    end
    object CDSet1DEPT_CD08: TStringField
      FieldName = 'DEPT_CD08'
    end
    object CDSet1DEPT_CD09: TStringField
      FieldName = 'DEPT_CD09'
    end
    object CDSet1DEPT_CD10: TStringField
      FieldName = 'DEPT_CD10'
    end
    object CDSet1DEPT_CD11: TStringField
      FieldName = 'DEPT_CD11'
    end
    object CDSet1DEPT_CD12: TStringField
      FieldName = 'DEPT_CD12'
    end
    object CDSet1DEPT_CD01: TStringField
      FieldName = 'DEPT_CD01'
    end
    object CDSet1DEPT_CD02: TStringField
      FieldName = 'DEPT_CD02'
    end
    object CDSet1R3: TBCDField
      FieldName = 'R3'
      Precision = 12
      Size = 0
    end
    object CDSet1R4: TBCDField
      FieldName = 'R4'
      Precision = 12
      Size = 0
    end
    object CDSet1R5: TBCDField
      FieldName = 'R5'
      Precision = 12
      Size = 0
    end
    object CDSet1R6: TBCDField
      FieldName = 'R6'
      Precision = 12
      Size = 0
    end
    object CDSet1R7: TBCDField
      FieldName = 'R7'
      Precision = 12
      Size = 0
    end
    object CDSet1R8: TBCDField
      FieldName = 'R8'
      Precision = 12
      Size = 0
    end
    object CDSet1R9: TBCDField
      FieldName = 'R9'
      Precision = 12
      Size = 0
    end
    object CDSet1R10: TBCDField
      FieldName = 'R10'
      Precision = 12
      Size = 0
    end
    object CDSet1R11: TBCDField
      FieldName = 'R11'
      Precision = 12
      Size = 0
    end
    object CDSet1R12: TBCDField
      FieldName = 'R12'
      Precision = 12
      Size = 0
    end
    object CDSet1R1: TBCDField
      FieldName = 'R1'
      Precision = 12
      Size = 0
    end
    object CDSet1R2: TBCDField
      FieldName = 'R2'
      Precision = 12
      Size = 0
    end
    object CDSet1RKNG: TBCDField
      FieldName = 'RKNG'
      Precision = 12
      Size = 0
    end
    object CDSet1T_PT: TBCDField
      FieldName = 'T_PT'
      Precision = 10
      Size = 2
    end
    object CDSet1AVR: TBCDField
      FieldName = 'AVR'
      Precision = 12
      Size = 2
    end
    object CDSet1GRD: TStringField
      FieldName = 'GRD'
    end
    object CDSet1EDIT_DTE: TStringField
      FieldName = 'EDIT_DTE'
      Size = 10
    end
    object CDSet1EDIT_ID: TStringField
      FieldName = 'EDIT_ID'
      Size = 5
    end
    object CDSet1DEPT_GUBN: TStringField
      FieldName = 'DEPT_GUBN'
      Size = 1
    end
  end
  object AdvExcel1: TAdvExcel
    ExeName = 'Excel'
    FilterReturnedData = False
    StripCRLF = False
    Left = 799
    Top = 122
  end
end
