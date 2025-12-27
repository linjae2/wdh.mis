object GB54401S: TGB54401S
  Left = 283
  Top = 130
  BorderStyle = bsSingle
  Caption = 'GB5440S-'#50672#47568#51221#49328' DATA '#51312#54924
  ClientHeight = 713
  ClientWidth = 787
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
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 787
    Height = 52
    Align = alTop
    BevelInner = bvLowered
    TabOrder = 0
    object Label5: TLabel
      Left = 9
      Top = 3
      Width = 66
      Height = 22
      Alignment = taCenter
      AutoSize = False
      Caption = #51221#49328#51068#51088
      Color = clNavy
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Layout = tlCenter
    end
    object lb_Id: TLabel
      Left = 255
      Top = 3
      Width = 66
      Height = 22
      Alignment = taCenter
      AutoSize = False
      Caption = #44060#51064#48264#54840
      Color = clNavy
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Layout = tlCenter
    end
    object Label6: TLabel
      Left = 424
      Top = 3
      Width = 66
      Height = 22
      Alignment = taCenter
      AutoSize = False
      Caption = #49457'   '#47749
      Color = clNavy
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Layout = tlCenter
    end
    object Label11: TLabel
      Left = 424
      Top = 27
      Width = 66
      Height = 22
      Alignment = taCenter
      AutoSize = False
      Caption = #51452#48124#48264#54840
      Color = clNavy
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Layout = tlCenter
    end
    object Label45: TLabel
      Left = 255
      Top = 27
      Width = 66
      Height = 22
      Alignment = taCenter
      AutoSize = False
      Caption = #49457'   '#47749
      Color = clNavy
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Layout = tlCenter
    end
    object bbt_Query: TBitBtn
      Left = 617
      Top = 5
      Width = 82
      Height = 34
      Caption = #51312#54924'(&F)'
      TabOrder = 2
      OnClick = bbt_QueryClick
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
    object dtp_Adj_Dt: TDateTimePicker
      Left = 77
      Top = 4
      Width = 97
      Height = 21
      Date = 36076.659805787040000000
      Time = 36076.659805787040000000
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 3
    end
    object ed_Id: TEdit
      Left = 325
      Top = 4
      Width = 49
      Height = 21
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 5
      TabOrder = 0
      OnChange = ed_IdChange
      OnKeyDown = ed_IdKeyDown
    end
    object ed_Nm: TEdit
      Left = 495
      Top = 4
      Width = 95
      Height = 21
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 1
      OnKeyPress = ed_NmKeyPress
    end
    object bbt_Exit: TBitBtn
      Left = 699
      Top = 5
      Width = 82
      Height = 34
      Caption = #51333#47308'(&X)'
      TabOrder = 4
      OnClick = bbt_ExitClick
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
    object dbed_SSN: TDBEdit
      Left = 495
      Top = 28
      Width = 121
      Height = 21
      TabStop = False
      Color = clTeal
      DataField = 'SSN'
      DataSource = DS1
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clAqua
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      ReadOnly = True
      TabOrder = 5
    end
    object dbed_Nm: TDBEdit
      Left = 325
      Top = 28
      Width = 98
      Height = 21
      TabStop = False
      Color = clTeal
      DataField = 'NM'
      DataSource = DS1
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clAqua
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      ReadOnly = True
      TabOrder = 6
    end
    object cb_deptcd: TColumnComboBox
      Left = 3
      Top = 26
      Width = 198
      Height = 22
      Color = clWindow
      Ctl3D = True
      Columns = <
        item
          Color = 15918847
          ColumnType = ctText
          Width = 140
          Alignment = taLeftJustify
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = []
        end
        item
          Color = 16768494
          ColumnType = ctText
          Width = 50
          Alignment = taLeftJustify
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = []
        end>
      ComboItems = <>
      EditColumn = -1
      EditHeight = 16
      DropWidth = 198
      DropHeight = 200
      Etched = False
      Flat = False
      FlatParentColor = True
      FlatLineColor = clBlack
      FocusBorder = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      GridLines = True
      ItemIndex = -1
      LookupColumn = 0
      ParentCtl3D = False
      ParentFont = False
      ShowItemHint = False
      SortColumn = 0
      Sorted = False
      TabOrder = 7
      OnChange = cb_deptcdChange
    end
    object bbt_Treeview: TBitBtn
      Left = 203
      Top = 8
      Width = 51
      Height = 40
      Cursor = crHandPoint
      Caption = #44160#49353
      TabOrder = 8
      OnClick = bbt_TreeviewClick
      Glyph.Data = {
        36040000424D3604000000000000360000002800000010000000100000000100
        2000000000000004000000000000000000000000000000000000FFFFFF00FFFF
        FF00FFFFFF00FFFFFF00FFFFFF00000000000000000000000000000000000000
        000000000000FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
        FF00808000000080800000808000008080000080800000808000008080000080
        8000008080000000000000000000FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
        FF00008080000080800000FFFF0000FFFF0000FFFF0000808000008080000080
        800000808000008080000080800000000000FFFFFF00FFFFFF00FFFFFF0000FF
        FF000080800000000000FFFFFF00FFFFFF0000FFFF0000808000008080000080
        80000080800000808000008080000080800000000000FFFFFF00FFFFFF0000FF
        FF000080800000000000FFFFFF00FFFFFF0000FFFF0000808000008080000080
        800000808000008080000080800000808000000000000000000000FFFF000080
        80000080800000000000FFFFFF00FFFFFF0000FFFF000080800000FFFF0000FF
        FF0000FFFF0000FFFF000080800000808000008080000000000000FFFF000080
        80000080800000000000FFFFFF00FFFFFF0000FFFF0000000000FFFFFF00FFFF
        FF00FFFFFF0000FFFF0000FFFF0000808000008080000000000000FFFF000080
        80000080800000000000FFFFFF00FFFFFF0000FFFF0000000000FFFFFF000000
        000000000000FFFFFF00FFFFFF0000FFFF00008080000000000000FFFF000080
        8000008080000000000000000000000000000080800000000000000000000000
        00000000000000000000FFFFFF0000FFFF00008080000000000000FFFF000080
        8000008080000080800000FFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FF
        FF0000000000FFFFFF00FFFFFF0000FFFF00008080000000000000FFFF000080
        80000080800000000000FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
        FF00FFFFFF00FFFFFF00FFFFFF0000FFFF000080800000000000FFFFFF0000FF
        FF000080800000000000FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
        FF00FFFFFF00FFFFFF00008080000080800000808000FFFFFF00FFFFFF0000FF
        FF00008080000000000000000000000000000000000000000000000000000000
        00000000000000808000008080000080800000808000FFFFFF00FFFFFF00FFFF
        FF0000FFFF000080800000808000008080000080800000808000008080000080
        800000808000008080000080800000808000FFFFFF00FFFFFF00FFFFFF00FFFF
        FF00FFFFFF0000FFFF0000FFFF00008080000080800000808000008080000080
        80000080800000FFFF0000FFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
        FF00FFFFFF00FFFFFF00FFFFFF0000FFFF0000FFFF0000FFFF0000FFFF0000FF
        FF0000FFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00}
    end
  end
  object GroupBox1: TGroupBox
    Left = 0
    Top = 52
    Width = 787
    Height = 641
    Align = alClient
    TabOrder = 1
    object Panel6: TPanel
      Left = 376
      Top = 6
      Width = 100
      Height = 21
      Caption = '(13)'#44553#50668#52509#50529
      Color = clBlue
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 0
    end
    object Panel7: TPanel
      Left = 476
      Top = 6
      Width = 100
      Height = 21
      Caption = '(14)'#49345#50668#52509#50529
      Color = clBlue
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 1
    end
    object Panel8: TPanel
      Left = 577
      Top = 6
      Width = 100
      Height = 21
      Caption = '(15)'#51064#51221#49345#50668
      Color = clBlue
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 2
    end
    object Panel9: TPanel
      Left = 677
      Top = 6
      Width = 100
      Height = 21
      Caption = '(16)'#44228
      Color = clBlue
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 3
    end
    object ne_sTotmon: TNumEdit
      Left = 376
      Top = 28
      Width = 100
      Height = 20
      BiDiMode = bdRightToLeft
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlue
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
      ParentBiDiMode = False
      ParentFont = False
      TabOrder = 4
      Text = '              0'
      DisplayFormat = '##,##0'
      ErrorMessage = '[No Text]'
    end
    object ne_sTotbon: TNumEdit
      Left = 476
      Top = 28
      Width = 100
      Height = 20
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlue
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
      ParentFont = False
      TabOrder = 5
      Text = '              0'
      DisplayFormat = '##,##0'
      ErrorMessage = '[No Text]'
    end
    object ne_sAppbon: TNumEdit
      Left = 577
      Top = 28
      Width = 100
      Height = 20
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlue
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
      ParentFont = False
      TabOrder = 6
      Text = '              0'
      DisplayFormat = '##,##0'
      ErrorMessage = '[No Text]'
    end
    object ne_total1: TNumEdit
      Left = 677
      Top = 28
      Width = 100
      Height = 20
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlue
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
      ParentFont = False
      TabOrder = 7
      Text = '              0'
      DisplayFormat = '##,##0'
      ErrorMessage = '[No Text]'
    end
    object Panel4: TPanel
      Left = 252
      Top = 69
      Width = 122
      Height = 42
      Caption = #48708#44284#49464' '#49548#46301
      Color = 4194432
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 8
    end
    object ne_sNontot: TNumEdit
      Left = 577
      Top = 91
      Width = 100
      Height = 20
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlue
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
      ParentFont = False
      TabOrder = 9
      Text = '              0'
      DisplayFormat = '##,##0'
      ErrorMessage = '[No Text]'
    end
    object Panel10: TPanel
      Left = 251
      Top = 112
      Width = 143
      Height = 21
      Alignment = taRightJustify
      Caption = '(21)  '#52509'  '#44553'  '#50668
      Color = 4194432
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 10
    end
    object Panel11: TPanel
      Left = 251
      Top = 133
      Width = 143
      Height = 21
      Alignment = taRightJustify
      Caption = '(22)'#44540#47196#49548#46301#44277#51228
      Color = 4194432
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 11
    end
    object Panel12: TPanel
      Left = 251
      Top = 154
      Width = 143
      Height = 21
      Alignment = taRightJustify
      Caption = '(23)'#44540#47196#49548#46301#44552#50529
      Color = 4194432
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 12
    end
    object ne_total2: TNumEdit
      Left = 395
      Top = 113
      Width = 130
      Height = 20
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clMaroon
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
      ParentFont = False
      TabOrder = 13
      Text = '                   0'
      DisplayFormat = '##,##0'
      ErrorMessage = '[No Text]'
    end
    object ne_sIncded: TNumEdit
      Left = 395
      Top = 134
      Width = 130
      Height = 20
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clMaroon
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
      ParentFont = False
      TabOrder = 14
      Text = '                   0'
      DisplayFormat = '##,##0'
      ErrorMessage = '[No Text]'
    end
    object ne_sRinamt: TNumEdit
      Left = 395
      Top = 154
      Width = 130
      Height = 20
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clMaroon
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
      ParentFont = False
      TabOrder = 15
      Text = '                   0'
      DisplayFormat = '##,##0'
      ErrorMessage = '[No Text]'
    end
    object Panel13: TPanel
      Left = 293
      Top = 176
      Width = 100
      Height = 21
      Alignment = taRightJustify
      Caption = '(24)        '#48376#51064
      Color = 4227072
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 16
    end
    object Panel14: TPanel
      Left = 293
      Top = 197
      Width = 100
      Height = 21
      Alignment = taRightJustify
      Caption = '(25)      '#48176#50864#51088
      Color = 4227072
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 17
    end
    object Panel15: TPanel
      Left = 293
      Top = 218
      Width = 100
      Height = 21
      Alignment = taRightJustify
      Caption = '(26)    '#48512#50577#44032#51313
      Color = 4227072
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 18
    end
    object Panel16: TPanel
      Left = 251
      Top = 175
      Width = 21
      Height = 358
      Alignment = taRightJustify
      Color = 8421440
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 19
      object Label17: TLabel
        Left = 5
        Top = 85
        Width = 12
        Height = 12
        Caption = #51333
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentColor = False
        ParentFont = False
      end
      object Label18: TLabel
        Left = 5
        Top = 145
        Width = 12
        Height = 12
        Caption = #49548
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentColor = False
        ParentFont = False
      end
      object Label19: TLabel
        Left = 5
        Top = 212
        Width = 12
        Height = 12
        Caption = #44277
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentColor = False
        ParentFont = False
      end
      object Label20: TLabel
        Left = 5
        Top = 245
        Width = 12
        Height = 12
        Caption = #51228
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentColor = False
        ParentFont = False
      end
      object Label21: TLabel
        Left = 5
        Top = 115
        Width = 12
        Height = 12
        Caption = #54633
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentColor = False
        ParentFont = False
      end
      object Label22: TLabel
        Left = 5
        Top = 175
        Width = 12
        Height = 12
        Caption = #46301
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentColor = False
        ParentFont = False
      end
    end
    object Panel17: TPanel
      Left = 272
      Top = 176
      Width = 21
      Height = 63
      Alignment = taRightJustify
      Color = 16185078
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 20
      object Label1: TLabel
        Left = 4
        Top = 4
        Width = 12
        Height = 12
        Caption = #44592
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentColor = False
        ParentFont = False
      end
      object Label2: TLabel
        Left = 4
        Top = 18
        Width = 12
        Height = 12
        Caption = #48376
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentColor = False
        ParentFont = False
      end
      object Label3: TLabel
        Left = 4
        Top = 32
        Width = 12
        Height = 12
        Caption = #44277
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentColor = False
        ParentFont = False
      end
      object Label4: TLabel
        Left = 4
        Top = 47
        Width = 12
        Height = 12
        Caption = #51228
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentColor = False
        ParentFont = False
      end
    end
    object ne_sBasded: TNumEdit
      Left = 425
      Top = 177
      Width = 100
      Height = 20
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clGreen
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
      ParentFont = False
      TabOrder = 21
      Text = '              0'
      DisplayFormat = '##,##0'
      ErrorMessage = '[No Text]'
    end
    object ne_sSpuamt: TNumEdit
      Left = 425
      Top = 198
      Width = 100
      Height = 20
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clGreen
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
      ParentFont = False
      TabOrder = 22
      Text = '              0'
      DisplayFormat = '##,##0'
      ErrorMessage = '[No Text]'
    end
    object ne_sFamded: TNumEdit
      Left = 425
      Top = 218
      Width = 100
      Height = 20
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clGreen
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
      ParentFont = False
      TabOrder = 23
      Text = '              0'
      DisplayFormat = '##,##0'
      ErrorMessage = '[No Text]'
    end
    object ne_bonins: TNumEdit
      Left = 393
      Top = 177
      Width = 32
      Height = 20
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clGreen
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
      ParentFont = False
      TabOrder = 24
      Text = '   0'
      DisplayFormat = '##,##0'
      ErrorMessage = '[No Text]'
    end
    object ne_sSptype: TNumEdit
      Left = 393
      Top = 198
      Width = 32
      Height = 20
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clGreen
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
      ParentFont = False
      TabOrder = 25
      Text = '   0'
      DisplayFormat = '##,##0'
      ErrorMessage = '[No Text]'
    end
    object ne_sByang1: TNumEdit
      Left = 393
      Top = 218
      Width = 32
      Height = 20
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clGreen
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
      ParentFont = False
      TabOrder = 26
      Text = '   0'
      DisplayFormat = '##,##0'
      ErrorMessage = '[No Text]'
    end
    object Panel18: TPanel
      Left = 293
      Top = 240
      Width = 100
      Height = 21
      Alignment = taRightJustify
      Caption = '(27)    '#44221#47196#50864#45824
      Color = 4227072
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 27
    end
    object Panel19: TPanel
      Left = 293
      Top = 261
      Width = 100
      Height = 21
      Alignment = taRightJustify
      Caption = '(28)      '#51109#50528#51064
      Color = 4227072
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 28
    end
    object Panel20: TPanel
      Left = 293
      Top = 282
      Width = 100
      Height = 21
      Alignment = taRightJustify
      Caption = '(29)      '#48512#45376#51088
      Color = 4227072
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 29
    end
    object Panel21: TPanel
      Left = 272
      Top = 240
      Width = 21
      Height = 84
      Alignment = taRightJustify
      Color = 16185078
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 30
      object Label8: TLabel
        Left = 4
        Top = 13
        Width = 12
        Height = 12
        Caption = #52628
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentColor = False
        ParentFont = False
      end
      object Label9: TLabel
        Left = 4
        Top = 27
        Width = 12
        Height = 12
        Caption = #44032
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentColor = False
        ParentFont = False
      end
      object Label10: TLabel
        Left = 4
        Top = 41
        Width = 12
        Height = 12
        Caption = #44277
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentColor = False
        ParentFont = False
      end
      object Label7: TLabel
        Left = 4
        Top = 56
        Width = 12
        Height = 12
        Caption = #51228
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentColor = False
        ParentFont = False
      end
    end
    object ne_sOldded: TNumEdit
      Left = 425
      Top = 241
      Width = 100
      Height = 20
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clGreen
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
      ParentFont = False
      TabOrder = 31
      Text = '              0'
      DisplayFormat = '##,##0'
      ErrorMessage = '[No Text]'
    end
    object ne_sHndded: TNumEdit
      Left = 425
      Top = 262
      Width = 100
      Height = 20
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clGreen
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
      ParentFont = False
      TabOrder = 32
      Text = '              0'
      DisplayFormat = '##,##0'
      ErrorMessage = '[No Text]'
    end
    object ne_sWomded: TNumEdit
      Left = 425
      Top = 282
      Width = 100
      Height = 20
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clGreen
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
      ParentFont = False
      TabOrder = 33
      Text = '              0'
      DisplayFormat = '##,##0'
      ErrorMessage = '[No Text]'
    end
    object ne_sOldnum: TNumEdit
      Left = 393
      Top = 241
      Width = 32
      Height = 20
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clGreen
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
      ParentFont = False
      TabOrder = 34
      Text = '   0'
      DisplayFormat = '##,##0'
      ErrorMessage = '[No Text]'
    end
    object ne_sHndnum: TNumEdit
      Left = 393
      Top = 262
      Width = 32
      Height = 20
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clGreen
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
      ParentFont = False
      TabOrder = 35
      Text = '   0'
      DisplayFormat = '##,##0'
      ErrorMessage = '[No Text]'
    end
    object ne_sWomtyp: TNumEdit
      Left = 393
      Top = 282
      Width = 32
      Height = 20
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clGreen
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
      ParentFont = False
      TabOrder = 36
      Text = '   0'
      DisplayFormat = '##,##0'
      ErrorMessage = '[No Text]'
    end
    object Panel22: TPanel
      Left = 293
      Top = 303
      Width = 100
      Height = 21
      Alignment = taRightJustify
      Caption = '(30)    '#51088#45376#50577#50977
      Color = 4227072
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 37
    end
    object ne_sRchded: TNumEdit
      Left = 425
      Top = 303
      Width = 100
      Height = 20
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clGreen
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
      ParentFont = False
      TabOrder = 38
      Text = '              0'
      DisplayFormat = '##,##0'
      ErrorMessage = '[No Text]'
    end
    object ne_sRchild: TNumEdit
      Left = 393
      Top = 303
      Width = 32
      Height = 20
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clGreen
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
      ParentFont = False
      TabOrder = 39
      Text = '   0'
      DisplayFormat = '##,##0'
      ErrorMessage = '[No Text]'
    end
    object Panel23: TPanel
      Left = 271
      Top = 324
      Width = 123
      Height = 21
      Caption = '(31)'#49548#49688#44277#51228#52628#44032#44277#51228
      Color = 16744703
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 40
    end
    object ne_sSosded: TNumEdit
      Left = 395
      Top = 324
      Width = 130
      Height = 20
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clFuchsia
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
      ParentFont = False
      TabOrder = 41
      Text = '                   0'
      DisplayFormat = '##,##0'
      ErrorMessage = '[No Text]'
    end
    object Panel24: TPanel
      Left = 271
      Top = 345
      Width = 123
      Height = 21
      Caption = '(32)'#50672#44552' '#48372#54744#47308' '#44277#51228
      Color = 16744703
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 42
    end
    object ne_sPerded: TNumEdit
      Left = 395
      Top = 345
      Width = 130
      Height = 20
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clFuchsia
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
      ParentFont = False
      TabOrder = 43
      Text = '                   0'
      DisplayFormat = '##,##0'
      ErrorMessage = '[No Text]'
    end
    object Panel25: TPanel
      Left = 294
      Top = 366
      Width = 100
      Height = 21
      Alignment = taRightJustify
      Caption = '(33)    '#48372' '#54744' '#47308
      Color = clPurple
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 44
    end
    object Panel26: TPanel
      Left = 294
      Top = 387
      Width = 100
      Height = 21
      Alignment = taRightJustify
      Caption = '(34)    '#51032' '#47308' '#48708
      Color = clPurple
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 45
    end
    object Panel27: TPanel
      Left = 294
      Top = 408
      Width = 100
      Height = 21
      Alignment = taRightJustify
      Caption = '(35)    '#44368' '#50977' '#48708
      Color = clPurple
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 46
    end
    object Panel28: TPanel
      Left = 273
      Top = 366
      Width = 21
      Height = 167
      Alignment = taRightJustify
      Color = 16185078
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 47
      object Label12: TLabel
        Left = 4
        Top = 46
        Width = 12
        Height = 12
        Caption = #53945
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentColor = False
        ParentFont = False
      end
      object Label13: TLabel
        Left = 4
        Top = 60
        Width = 12
        Height = 12
        Caption = #48324
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentColor = False
        ParentFont = False
      end
      object Label14: TLabel
        Left = 4
        Top = 74
        Width = 12
        Height = 12
        Caption = #44277
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentColor = False
        ParentFont = False
      end
      object Label15: TLabel
        Left = 4
        Top = 89
        Width = 12
        Height = 12
        Caption = #51228
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentColor = False
        ParentFont = False
      end
    end
    object ne_sInsded: TNumEdit
      Left = 395
      Top = 367
      Width = 130
      Height = 20
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clPurple
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
      ParentFont = False
      TabOrder = 48
      Text = '                   0'
      DisplayFormat = '##,##0'
      ErrorMessage = '[No Text]'
    end
    object ne_sMedded: TNumEdit
      Left = 395
      Top = 388
      Width = 130
      Height = 20
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clPurple
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
      ParentFont = False
      TabOrder = 49
      Text = '                   0'
      DisplayFormat = '##,##0'
      ErrorMessage = '[No Text]'
    end
    object ne_sEduded: TNumEdit
      Left = 395
      Top = 408
      Width = 130
      Height = 20
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clPurple
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
      ParentFont = False
      TabOrder = 50
      Text = '                   0'
      DisplayFormat = '##,##0'
      ErrorMessage = '[No Text]'
    end
    object Panel29: TPanel
      Left = 294
      Top = 429
      Width = 100
      Height = 21
      Alignment = taRightJustify
      Caption = '(36)    '#51452#53469#51088#44552
      Color = clPurple
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 51
    end
    object ne_sHusded: TNumEdit
      Left = 395
      Top = 429
      Width = 130
      Height = 20
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clPurple
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
      ParentFont = False
      TabOrder = 52
      Text = '                   0'
      DisplayFormat = '##,##0'
      ErrorMessage = '[No Text]'
    end
    object Panel30: TPanel
      Left = 294
      Top = 450
      Width = 100
      Height = 21
      Alignment = taRightJustify
      Caption = '(37)    '#44592' '#48512' '#44552
      Color = clPurple
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 53
    end
    object Panel31: TPanel
      Left = 294
      Top = 491
      Width = 100
      Height = 21
      Alignment = taRightJustify
      Caption = '(40)          '#44228
      Color = clPurple
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 54
    end
    object ne_sGided1: TNumEdit
      Left = 395
      Top = 451
      Width = 130
      Height = 20
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clPurple
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
      ParentFont = False
      TabOrder = 55
      Text = '                   0'
      DisplayFormat = '##,##0'
      ErrorMessage = '[No Text]'
    end
    object ne_total3: TNumEdit
      Left = 395
      Top = 492
      Width = 130
      Height = 20
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clPurple
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
      ParentFont = False
      TabOrder = 56
      Text = '                   0'
      DisplayFormat = '##,##0'
      ErrorMessage = '[No Text]'
    end
    object Panel32: TPanel
      Left = 294
      Top = 512
      Width = 100
      Height = 21
      Alignment = taRightJustify
      Caption = '(41)    '#54364#51456#44277#51228
      Color = clPurple
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 57
    end
    object ne_sPyjded: TNumEdit
      Left = 395
      Top = 513
      Width = 130
      Height = 20
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clPurple
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
      ParentFont = False
      TabOrder = 58
      Text = '                   0'
      DisplayFormat = '##,##0'
      ErrorMessage = '[No Text]'
    end
    object Panel33: TPanel
      Left = 525
      Top = 112
      Width = 123
      Height = 21
      Alignment = taRightJustify
      Caption = '(42)  '#52264#44048' '#49548#46301' '#44552#50529
      Color = 12615680
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 59
    end
    object Panel34: TPanel
      Left = 525
      Top = 133
      Width = 123
      Height = 21
      Alignment = taRightJustify
      Caption = '(43)'#44060#51064#50672#44552#51200#52629#44277#51228
      Color = 12615680
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 60
    end
    object Panel35: TPanel
      Left = 525
      Top = 154
      Width = 123
      Height = 21
      Alignment = taRightJustify
      Caption = '(44)'#50672#44552#51200#52629#49548#46301#44277#51228
      Color = 12615680
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 61
    end
    object Panel36: TPanel
      Left = 525
      Top = 176
      Width = 123
      Height = 21
      Alignment = taRightJustify
      Caption = '(45)'#53804#51088#51312#54633#49548#46301#44277#51228
      Color = 12615680
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 62
    end
    object Panel37: TPanel
      Left = 525
      Top = 197
      Width = 123
      Height = 21
      Alignment = taRightJustify
      Caption = '(46)'#49888#50857#52852#46300#49548#46301#44277#51228
      Color = 12615680
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 63
    end
    object Panel38: TPanel
      Left = 525
      Top = 218
      Width = 123
      Height = 21
      Alignment = taRightJustify
      Caption = '(47)'#50864#47532#49324#51452#51312#54633#52636#54788
      Color = 12615680
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 64
    end
    object Panel39: TPanel
      Left = 525
      Top = 239
      Width = 123
      Height = 21
      Alignment = taRightJustify
      Caption = '(50)'#51333#54633#49548#46301#44284#49464#54364#51456
      Color = 12615680
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 65
    end
    object Panel40: TPanel
      Left = 525
      Top = 260
      Width = 123
      Height = 21
      Alignment = taRightJustify
      Caption = '(51) '#49328'  '#52636'  '#49464'  '#50529' '
      Color = 12615680
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 66
    end
    object Panel41: TPanel
      Left = 526
      Top = 282
      Width = 21
      Height = 84
      Alignment = taRightJustify
      Color = 16185078
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 67
      object Label23: TLabel
        Left = 5
        Top = 13
        Width = 12
        Height = 12
        Caption = #49464
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlue
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentColor = False
        ParentFont = False
      end
      object Label24: TLabel
        Left = 5
        Top = 27
        Width = 12
        Height = 12
        Caption = #50529
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlue
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentColor = False
        ParentFont = False
      end
      object Label25: TLabel
        Left = 5
        Top = 41
        Width = 12
        Height = 12
        Caption = #44048
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlue
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentColor = False
        ParentFont = False
      end
      object Label26: TLabel
        Left = 5
        Top = 56
        Width = 12
        Height = 12
        Caption = #47732
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlue
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentColor = False
        ParentFont = False
      end
    end
    object Panel42: TPanel
      Left = 547
      Top = 282
      Width = 100
      Height = 21
      Alignment = taRightJustify
      Caption = '(52)    '#49548#46301#49464#48277
      Color = 4194432
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 68
    end
    object Panel43: TPanel
      Left = 547
      Top = 303
      Width = 100
      Height = 21
      Alignment = taRightJustify
      Caption = '(53)'#51312#49464#53945#47168#51228#54620
      Color = 4194432
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 69
    end
    object Panel44: TPanel
      Left = 547
      Top = 324
      Width = 100
      Height = 21
      Alignment = taRightJustify
      Caption = '(54)            '
      Color = 4194432
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 70
    end
    object Panel45: TPanel
      Left = 547
      Top = 345
      Width = 100
      Height = 21
      Alignment = taRightJustify
      Caption = '(55)  '#44048#47732#49464#50529#44228
      Color = 4194432
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 71
    end
    object Panel46: TPanel
      Left = 526
      Top = 366
      Width = 21
      Height = 166
      Alignment = taRightJustify
      Color = 16185078
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 72
      object Label27: TLabel
        Left = 5
        Top = 45
        Width = 12
        Height = 12
        Caption = #49464
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlue
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentColor = False
        ParentFont = False
      end
      object Label28: TLabel
        Left = 4
        Top = 59
        Width = 12
        Height = 12
        Caption = #50529
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlue
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentColor = False
        ParentFont = False
      end
      object Label29: TLabel
        Left = 4
        Top = 73
        Width = 12
        Height = 12
        Caption = #44277
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlue
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentColor = False
        ParentFont = False
      end
      object Label30: TLabel
        Left = 4
        Top = 88
        Width = 12
        Height = 12
        Caption = #51228
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlue
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentColor = False
        ParentFont = False
      end
    end
    object Panel47: TPanel
      Left = 548
      Top = 366
      Width = 100
      Height = 21
      Alignment = taRightJustify
      Caption = '(56) '#44540' '#47196' '#49548' '#46301
      Color = clNavy
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 73
    end
    object Panel48: TPanel
      Left = 548
      Top = 387
      Width = 100
      Height = 21
      Alignment = taRightJustify
      Caption = '(57)'#45225#49464#51312#54633#44277#51228
      Color = clNavy
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 74
    end
    object Panel49: TPanel
      Left = 548
      Top = 408
      Width = 100
      Height = 21
      Alignment = taRightJustify
      Caption = '(58)  '#51452#53469#52264#51077#44552
      Color = clNavy
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 75
    end
    object Panel50: TPanel
      Left = 548
      Top = 429
      Width = 100
      Height = 21
      Alignment = taRightJustify
      Caption = '(59)'#51109#44592#51613#44428#51200#52629
      Color = clNavy
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 76
    end
    object Panel51: TPanel
      Left = 548
      Top = 450
      Width = 100
      Height = 21
      Alignment = taRightJustify
      Caption = '(60) '#50808' '#44397' '#45225' '#48512
      Color = clNavy
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 77
    end
    object Panel52: TPanel
      Left = 548
      Top = 490
      Width = 100
      Height = 21
      Alignment = taRightJustify
      Caption = '(62)            '
      Color = clNavy
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 78
    end
    object Panel53: TPanel
      Left = 548
      Top = 511
      Width = 100
      Height = 21
      Alignment = taRightJustify
      Caption = '(63)  '#49464#50529#44277#51228#44228
      Color = clNavy
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 79
    end
    object ne_sRrincs: TNumEdit
      Left = 648
      Top = 113
      Width = 130
      Height = 20
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
      ParentFont = False
      TabOrder = 80
      Text = '                   0'
      DisplayFormat = '##,##0'
      ErrorMessage = '[No Text]'
    end
    object ne_sJhtaxd: TNumEdit
      Left = 648
      Top = 134
      Width = 130
      Height = 20
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
      ParentFont = False
      TabOrder = 81
      Text = '                   0'
      DisplayFormat = '##,##0'
      ErrorMessage = '[No Text]'
    end
    object ne_sSectax: TNumEdit
      Left = 648
      Top = 154
      Width = 130
      Height = 20
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
      ParentFont = False
      TabOrder = 82
      Text = '                   0'
      DisplayFormat = '##,##0'
      ErrorMessage = '[No Text]'
    end
    object ne_sVenamt: TNumEdit
      Left = 648
      Top = 176
      Width = 130
      Height = 20
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
      ParentFont = False
      TabOrder = 83
      Text = '                   0'
      DisplayFormat = '##,##0'
      ErrorMessage = '[No Text]'
    end
    object ne_sCarded: TNumEdit
      Left = 648
      Top = 197
      Width = 130
      Height = 20
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
      ParentFont = False
      TabOrder = 84
      Text = '                   0'
      DisplayFormat = '##,##0'
      ErrorMessage = '[No Text]'
    end
    object ne_11: TNumEdit
      Left = 648
      Top = 218
      Width = 130
      Height = 20
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
      ParentFont = False
      TabOrder = 85
      Text = '                   0'
      DisplayFormat = '##,##0'
      ErrorMessage = '[No Text]'
    end
    object ne_sStdamt: TNumEdit
      Left = 648
      Top = 239
      Width = 130
      Height = 20
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
      ParentFont = False
      TabOrder = 86
      Text = '                   0'
      DisplayFormat = '##,##0'
      ErrorMessage = '[No Text]'
    end
    object ne_sOuttax: TNumEdit
      Left = 648
      Top = 260
      Width = 130
      Height = 20
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
      ParentFont = False
      TabOrder = 87
      Text = '                   0'
      DisplayFormat = '##,##0'
      ErrorMessage = '[No Text]'
    end
    object ne_sSodgam: TNumEdit
      Left = 648
      Top = 282
      Width = 130
      Height = 20
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clMaroon
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
      ParentFont = False
      TabOrder = 88
      Text = '                   0'
      DisplayFormat = '##,##0'
      ErrorMessage = '[No Text]'
    end
    object ne_sJoogam: TNumEdit
      Left = 648
      Top = 303
      Width = 130
      Height = 20
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clMaroon
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
      ParentFont = False
      TabOrder = 89
      Text = '                   0'
      DisplayFormat = '##,##0'
      ErrorMessage = '[No Text]'
    end
    object ne_12: TNumEdit
      Left = 648
      Top = 323
      Width = 130
      Height = 20
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clMaroon
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
      ParentFont = False
      TabOrder = 90
      Text = '                   0'
      DisplayFormat = '##,##0'
      ErrorMessage = '[No Text]'
    end
    object ne_sGamtax: TNumEdit
      Left = 648
      Top = 345
      Width = 130
      Height = 20
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clMaroon
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
      ParentFont = False
      TabOrder = 91
      Text = '                   0'
      DisplayFormat = '##,##0'
      ErrorMessage = '[No Text]'
    end
    object ne_sInctax: TNumEdit
      Left = 648
      Top = 366
      Width = 130
      Height = 20
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlue
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
      ParentFont = False
      TabOrder = 92
      Text = '                   0'
      DisplayFormat = '##,##0'
      ErrorMessage = '[No Text]'
    end
    object ne_13: TNumEdit
      Left = 648
      Top = 387
      Width = 130
      Height = 20
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlue
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
      ParentFont = False
      TabOrder = 93
      Text = '                   0'
      DisplayFormat = '##,##0'
      ErrorMessage = '[No Text]'
    end
    object ne_sHustax: TNumEdit
      Left = 648
      Top = 408
      Width = 130
      Height = 20
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlue
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
      ParentFont = False
      TabOrder = 94
      Text = '                   0'
      DisplayFormat = '##,##0'
      ErrorMessage = '[No Text]'
    end
    object ne_14: TNumEdit
      Left = 648
      Top = 429
      Width = 130
      Height = 20
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlue
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
      ParentFont = False
      TabOrder = 95
      Text = '                   0'
      DisplayFormat = '##,##0'
      ErrorMessage = '[No Text]'
    end
    object ne_sForded: TNumEdit
      Left = 648
      Top = 451
      Width = 130
      Height = 20
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlue
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
      ParentFont = False
      TabOrder = 96
      Text = '                   0'
      DisplayFormat = '##,##0'
      ErrorMessage = '[No Text]'
    end
    object ne_15: TNumEdit
      Left = 648
      Top = 491
      Width = 130
      Height = 20
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlue
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
      ParentFont = False
      TabOrder = 97
      Text = '                   0'
      DisplayFormat = '##,##0'
      ErrorMessage = '[No Text]'
    end
    object ne_sTded03: TNumEdit
      Left = 648
      Top = 512
      Width = 130
      Height = 20
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlue
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
      ParentFont = False
      TabOrder = 98
      Text = '                   0'
      DisplayFormat = '##,##0'
      ErrorMessage = '[No Text]'
    end
    object Panel54: TPanel
      Left = 251
      Top = 555
      Width = 128
      Height = 21
      Alignment = taRightJustify
      Caption = '(64) '#44208' '#51221' '#49464' '#50529
      Color = 8421440
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 99
    end
    object Panel55: TPanel
      Left = 379
      Top = 534
      Width = 100
      Height = 21
      Caption = #49548' '#46301' '#49464
      Color = clPurple
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 100
    end
    object Panel56: TPanel
      Left = 479
      Top = 534
      Width = 100
      Height = 21
      Caption = #51452' '#48124' '#49464
      Color = 4194432
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 101
    end
    object Panel57: TPanel
      Left = 678
      Top = 534
      Width = 100
      Height = 21
      Caption = #44228
      Color = 12615935
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 102
    end
    object Panel58: TPanel
      Left = 578
      Top = 534
      Width = 100
      Height = 21
      Caption = #45453' '#53945' '#49464
      Color = 8421440
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 103
    end
    object Panel59: TPanel
      Left = 251
      Top = 576
      Width = 128
      Height = 21
      Alignment = taRightJustify
      Caption = '(65)'#51333'('#51204')'#44540#47924#51648
      Color = 8421440
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 104
    end
    object Panel60: TPanel
      Left = 251
      Top = 595
      Width = 128
      Height = 21
      Alignment = taRightJustify
      Caption = '(66)'#51452'('#54788')'#44540#47924#51648
      Color = 8421440
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 105
    end
    object Panel61: TPanel
      Left = 251
      Top = 616
      Width = 128
      Height = 21
      Alignment = taRightJustify
      Caption = '(67)'#52264#44048#51669#49688#49464#50529
      Color = 8421440
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 106
    end
    object ne_sRedtax: TNumEdit
      Left = 379
      Top = 555
      Width = 100
      Height = 20
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clPurple
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
      ParentFont = False
      TabOrder = 107
      Text = '              0'
      DisplayFormat = '##,##0'
      ErrorMessage = '[No Text]'
    end
    object ne_sBrdtax: TNumEdit
      Left = 379
      Top = 576
      Width = 100
      Height = 20
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clPurple
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
      ParentFont = False
      TabOrder = 108
      Text = '              0'
      DisplayFormat = '##,##0'
      ErrorMessage = '[No Text]'
    end
    object ne_sPrrtax: TNumEdit
      Left = 379
      Top = 596
      Width = 100
      Height = 20
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clPurple
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
      ParentFont = False
      TabOrder = 109
      Text = '              0'
      DisplayFormat = '##,##0'
      ErrorMessage = '[No Text]'
    end
    object ne_sTrdtax: TNumEdit
      Left = 379
      Top = 618
      Width = 100
      Height = 20
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clPurple
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
      ParentFont = False
      TabOrder = 110
      Text = '              0'
      DisplayFormat = '##,##0'
      ErrorMessage = '[No Text]'
    end
    object ne_sRestax: TNumEdit
      Left = 479
      Top = 555
      Width = 100
      Height = 20
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clMaroon
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
      ParentFont = False
      TabOrder = 111
      Text = '              0'
      DisplayFormat = '##,##0'
      ErrorMessage = '[No Text]'
    end
    object ne_sBrstax: TNumEdit
      Left = 479
      Top = 576
      Width = 100
      Height = 20
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clMaroon
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
      ParentFont = False
      TabOrder = 112
      Text = '              0'
      DisplayFormat = '##,##0'
      ErrorMessage = '[No Text]'
    end
    object ne_sPrstax: TNumEdit
      Left = 479
      Top = 596
      Width = 100
      Height = 20
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clMaroon
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
      ParentFont = False
      TabOrder = 113
      Text = '              0'
      DisplayFormat = '##,##0'
      ErrorMessage = '[No Text]'
    end
    object ne_sTrstax: TNumEdit
      Left = 479
      Top = 618
      Width = 100
      Height = 20
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clMaroon
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
      ParentFont = False
      TabOrder = 114
      Text = '              0'
      DisplayFormat = '##,##0'
      ErrorMessage = '[No Text]'
    end
    object ne_sNontax: TNumEdit
      Left = 579
      Top = 555
      Width = 100
      Height = 20
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clGreen
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
      ParentFont = False
      TabOrder = 115
      Text = '              0'
      DisplayFormat = '##,##0'
      ErrorMessage = '[No Text]'
    end
    object ne_sBrntax: TNumEdit
      Left = 579
      Top = 576
      Width = 100
      Height = 20
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clGreen
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
      ParentFont = False
      TabOrder = 116
      Text = '              0'
      DisplayFormat = '##,##0'
      ErrorMessage = '[No Text]'
    end
    object ne_sPrntax: TNumEdit
      Left = 579
      Top = 596
      Width = 100
      Height = 20
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clGreen
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
      ParentFont = False
      TabOrder = 117
      Text = '              0'
      DisplayFormat = '##,##0'
      ErrorMessage = '[No Text]'
    end
    object ne_sTrntax: TNumEdit
      Left = 579
      Top = 618
      Width = 100
      Height = 20
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clGreen
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
      ParentFont = False
      TabOrder = 118
      Text = '              0'
      DisplayFormat = '##,##0'
      ErrorMessage = '[No Text]'
    end
    object ne_total4: TNumEdit
      Left = 679
      Top = 555
      Width = 100
      Height = 20
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clRed
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
      ParentFont = False
      TabOrder = 119
      Text = '              0'
      DisplayFormat = '##,##0'
      ErrorMessage = '[No Text]'
    end
    object ne_total5: TNumEdit
      Left = 679
      Top = 576
      Width = 100
      Height = 20
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clRed
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
      ParentFont = False
      TabOrder = 120
      Text = '              0'
      DisplayFormat = '##,##0'
      ErrorMessage = '[No Text]'
    end
    object ne_total6: TNumEdit
      Left = 679
      Top = 596
      Width = 100
      Height = 20
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clRed
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
      ParentFont = False
      TabOrder = 121
      Text = '              0'
      DisplayFormat = '##,##0'
      ErrorMessage = '[No Text]'
    end
    object ne_total7: TNumEdit
      Left = 679
      Top = 618
      Width = 100
      Height = 20
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clRed
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
      ParentFont = False
      TabOrder = 122
      Text = '              0'
      DisplayFormat = '##,##0'
      ErrorMessage = '[No Text]'
    end
    object Panel62: TPanel
      Left = 251
      Top = 534
      Width = 128
      Height = 21
      Caption = #49464#50529#44288#47144#44552#50529
      Color = clBlue
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 123
    end
    object Panel2: TPanel
      Left = 2
      Top = 15
      Width = 237
      Height = 624
      Align = alLeft
      BevelOuter = bvLowered
      TabOrder = 124
      object AdvStringGrid1: TAdvStringGrid
        Left = 1
        Top = 1
        Width = 235
        Height = 622
        Cursor = crDefault
        Align = alClient
        ColCount = 3
        DefaultRowHeight = 21
        DefaultDrawing = False
        FixedColor = 11786713
        FixedCols = 0
        RowCount = 30
        FixedRows = 1
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        GridLineWidth = 1
        Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goDrawFocusSelected, goRowMoving, goColMoving, goRowSelect]
        ParentFont = False
        ScrollBars = ssVertical
        TabOrder = 0
        GridLineColor = clSilver
        ActiveCellShow = False
        ActiveCellFont.Charset = DEFAULT_CHARSET
        ActiveCellFont.Color = clWindowText
        ActiveCellFont.Height = -11
        ActiveCellFont.Name = 'MS Sans Serif'
        ActiveCellFont.Style = [fsBold]
        ActiveCellColor = clGray
        Bands.PrimaryColor = clInfoBk
        Bands.PrimaryLength = 1
        Bands.SecondaryColor = clWindow
        Bands.SecondaryLength = 1
        Bands.Print = False
        AutoNumAlign = False
        AutoSize = False
        VAlignment = vtaTop
        EnhTextSize = False
        EnhRowColMove = False
        SizeWithForm = False
        Multilinecells = False
        OnClickCell = AdvStringGrid1ClickCell
        DragDropSettings.OleAcceptFiles = True
        DragDropSettings.OleAcceptText = True
        SortSettings.AutoColumnMerge = False
        SortSettings.Column = 0
        SortSettings.Show = False
        SortSettings.IndexShow = False
        SortSettings.IndexColor = clYellow
        SortSettings.Full = True
        SortSettings.SingleColumn = False
        SortSettings.IgnoreBlanks = False
        SortSettings.BlankPos = blFirst
        SortSettings.AutoFormat = True
        SortSettings.Direction = sdAscending
        SortSettings.InitSortDirection = sdAscending
        SortSettings.FixedCols = False
        SortSettings.NormalCellsOnly = False
        SortSettings.Row = 0
        SortSettings.UndoSort = False
        FloatingFooter.Color = clBtnFace
        FloatingFooter.Column = 0
        FloatingFooter.FooterStyle = fsFixedLastRow
        FloatingFooter.Visible = False
        ControlLook.Color = clBlack
        ControlLook.CheckSize = 15
        ControlLook.RadioSize = 10
        ControlLook.ControlStyle = csClassic
        ControlLook.DropDownAlwaysVisible = False
        ControlLook.FlatButton = False
        ControlLook.ProgressMarginX = 2
        ControlLook.ProgressMarginY = 2
        ControlLook.ProgressXP = False
        EnableBlink = False
        EnableHTML = True
        EnableWheel = True
        Flat = False
        Look = glXP
        HintColor = clInfoBk
        SelectionColor = clBlue
        SelectionTextColor = clWhite
        SelectionRectangle = False
        SelectionResizer = False
        SelectionRTFKeep = False
        HintShowCells = False
        HintShowLargeText = False
        HintShowSizing = False
        PrintSettings.FooterSize = 0
        PrintSettings.HeaderSize = 0
        PrintSettings.Time = ppNone
        PrintSettings.Date = ppNone
        PrintSettings.DateFormat = 'dd/mm/yyyy'
        PrintSettings.PageNr = ppNone
        PrintSettings.Title = ppNone
        PrintSettings.Font.Charset = DEFAULT_CHARSET
        PrintSettings.Font.Color = clWindowText
        PrintSettings.Font.Height = -11
        PrintSettings.Font.Name = 'MS Sans Serif'
        PrintSettings.Font.Style = []
        PrintSettings.FixedFont.Charset = DEFAULT_CHARSET
        PrintSettings.FixedFont.Color = clWindowText
        PrintSettings.FixedFont.Height = -11
        PrintSettings.FixedFont.Name = 'MS Sans Serif'
        PrintSettings.FixedFont.Style = []
        PrintSettings.HeaderFont.Charset = DEFAULT_CHARSET
        PrintSettings.HeaderFont.Color = clWindowText
        PrintSettings.HeaderFont.Height = -11
        PrintSettings.HeaderFont.Name = 'MS Sans Serif'
        PrintSettings.HeaderFont.Style = []
        PrintSettings.FooterFont.Charset = DEFAULT_CHARSET
        PrintSettings.FooterFont.Color = clWindowText
        PrintSettings.FooterFont.Height = -11
        PrintSettings.FooterFont.Name = 'MS Sans Serif'
        PrintSettings.FooterFont.Style = []
        PrintSettings.Borders = pbNoborder
        PrintSettings.BorderStyle = psSolid
        PrintSettings.Centered = False
        PrintSettings.RepeatFixedRows = False
        PrintSettings.RepeatFixedCols = False
        PrintSettings.LeftSize = 0
        PrintSettings.RightSize = 0
        PrintSettings.ColumnSpacing = 0
        PrintSettings.RowSpacing = 0
        PrintSettings.TitleSpacing = 0
        PrintSettings.Orientation = poPortrait
        PrintSettings.PageNumberOffset = 0
        PrintSettings.MaxPagesOffset = 0
        PrintSettings.FixedWidth = 0
        PrintSettings.FixedHeight = 0
        PrintSettings.UseFixedHeight = False
        PrintSettings.UseFixedWidth = False
        PrintSettings.FitToPage = fpNever
        PrintSettings.PageNumSep = '/'
        PrintSettings.NoAutoSize = False
        PrintSettings.NoAutoSizeRow = False
        PrintSettings.PrintGraphics = False
        PrintSettings.UseDisplayFont = True
        HTMLSettings.Width = 100
        HTMLSettings.XHTML = False
        Navigation.AdvanceDirection = adLeftRight
        Navigation.InsertPosition = pInsertBefore
        Navigation.HomeEndKey = heFirstLastColumn
        Navigation.TabToNextAtEnd = False
        Navigation.TabAdvanceDirection = adLeftRight
        ColumnSize.Location = clRegistry
        CellNode.Color = clSilver
        CellNode.ExpandOne = False
        CellNode.NodeColor = clBlack
        CellNode.NodeIndent = 12
        CellNode.ShowTree = False
        MaxEditLength = 0
        Grouping.HeaderColor = clNone
        Grouping.HeaderColorTo = clNone
        Grouping.HeaderTextColor = clNone
        Grouping.MergeHeader = False
        Grouping.MergeSummary = False
        Grouping.Summary = False
        Grouping.SummaryColor = clNone
        Grouping.SummaryColorTo = clNone
        Grouping.SummaryTextColor = clNone
        IntelliPan = ipVertical
        URLColor = clBlue
        URLShow = False
        URLFull = False
        URLEdit = False
        ScrollType = ssNormal
        ScrollColor = clNone
        ScrollWidth = 16
        ScrollSynch = False
        ScrollProportional = False
        ScrollHints = shNone
        OemConvert = False
        FixedFooters = 0
        FixedRightCols = 0
        FixedColWidth = 36
        FixedRowHeight = 21
        FixedFont.Charset = DEFAULT_CHARSET
        FixedFont.Color = clWindowText
        FixedFont.Height = -12
        FixedFont.Name = #44404#47548#52404
        FixedFont.Style = []
        FixedAsButtons = False
        FloatFormat = '%.2f'
        IntegralHeight = False
        WordWrap = False
        ColumnHeaders.Strings = (
          'No.'
          #49324'    '#48264
          #49324' '#50896' '#47749)
        Lookup = False
        LookupCaseSensitive = False
        LookupHistory = False
        BackGround.Top = 0
        BackGround.Left = 0
        BackGround.Display = bdTile
        BackGround.Cells = bcNormal
        Filter = <>
        ColWidths = (
          36
          105
          80)
        RowHeights = (
          21
          21
          21
          21
          21
          21
          21
          21
          21
          21
          21
          21
          21
          21
          21
          21
          21
          21
          21
          21
          21
          21
          21
          21
          21
          21
          21
          21
          21
          21)
      end
    end
    object ne_sTotBmon: TNumEdit
      Left = 376
      Top = 48
      Width = 100
      Height = 20
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlue
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
      ParentFont = False
      TabOrder = 125
      Text = '              0'
      DisplayFormat = '##,##0'
      ErrorMessage = '[No Text]'
    end
    object ne_sTotBbon: TNumEdit
      Left = 476
      Top = 48
      Width = 100
      Height = 20
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlue
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
      ParentFont = False
      TabOrder = 126
      Text = '              0'
      DisplayFormat = '##,##0'
      ErrorMessage = '[No Text]'
    end
    object NumEdit3: TNumEdit
      Left = 577
      Top = 48
      Width = 100
      Height = 20
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlue
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
      ParentFont = False
      TabOrder = 127
      Text = '              0'
      DisplayFormat = '##,##0'
      ErrorMessage = '[No Text]'
    end
    object NumEdit4: TNumEdit
      Left = 677
      Top = 48
      Width = 100
      Height = 20
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlue
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
      ParentFont = False
      TabOrder = 128
      Text = '              0'
      DisplayFormat = '##,##0'
      ErrorMessage = '[No Text]'
    end
    object NumEdit5: TNumEdit
      Left = 476
      Top = 91
      Width = 100
      Height = 20
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlue
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
      ParentFont = False
      TabOrder = 129
      Text = '              0'
      DisplayFormat = '##,##0'
      ErrorMessage = '[No Text]'
    end
    object Panel3: TPanel
      Left = 252
      Top = 27
      Width = 122
      Height = 21
      Alignment = taRightJustify
      Caption = #51452'('#54788')'
      Color = 4194432
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 130
    end
    object Panel5: TPanel
      Left = 252
      Top = 47
      Width = 122
      Height = 21
      Alignment = taRightJustify
      Caption = #51333'('#51204')'
      Color = 4194432
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 131
    end
    object Panel63: TPanel
      Left = 376
      Top = 70
      Width = 100
      Height = 21
      Caption = '(17)'#44397#50808#44540#47196
      Color = clBlue
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 132
    end
    object Panel64: TPanel
      Left = 476
      Top = 70
      Width = 100
      Height = 21
      Caption = '(18)'#50556#44036#44540#47196#49688#45817
      Color = clBlue
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 133
    end
    object Panel65: TPanel
      Left = 577
      Top = 70
      Width = 100
      Height = 21
      Caption = '(19)'#44592#53440#48708#44284#49464
      Color = clBlue
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 134
    end
    object NumEdit1: TNumEdit
      Left = 376
      Top = 91
      Width = 100
      Height = 20
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlue
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
      ParentFont = False
      TabOrder = 135
      Text = '              0'
      DisplayFormat = '##,##0'
      ErrorMessage = '[No Text]'
    end
    object Panel66: TPanel
      Left = 677
      Top = 69
      Width = 100
      Height = 21
      Caption = '(20)'#44228
      Color = clBlue
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 136
    end
    object NumEdit2: TNumEdit
      Left = 677
      Top = 90
      Width = 100
      Height = 20
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlue
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
      ParentFont = False
      TabOrder = 137
      Text = '              0'
      DisplayFormat = '##,##0'
      ErrorMessage = '[No Text]'
    end
    object Panel67: TPanel
      Left = 294
      Top = 470
      Width = 100
      Height = 21
      Alignment = taRightJustify
      Caption = '(38)   '#54844#51064'.'#51060#49324
      Color = clPurple
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 138
    end
    object NumEdit6: TNumEdit
      Left = 394
      Top = 471
      Width = 130
      Height = 20
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clPurple
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
      ParentFont = False
      TabOrder = 139
      Text = '                   0'
      DisplayFormat = '##,##0'
      ErrorMessage = '[No Text]'
    end
    object Panel68: TPanel
      Left = 548
      Top = 469
      Width = 100
      Height = 21
      Alignment = taRightJustify
      Caption = '(61)'#44592#48512#51221#52824#51088#44552
      Color = clNavy
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 140
    end
    object NumEdit7: TNumEdit
      Left = 648
      Top = 470
      Width = 130
      Height = 20
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlue
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
      ParentFont = False
      TabOrder = 141
      Text = '                   0'
      DisplayFormat = '##,##0'
      ErrorMessage = '[No Text]'
    end
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 693
    Width = 787
    Height = 20
    Panels = <>
    SimplePanel = True
    SimpleText = '  F4 : '#54868#47732' Clear,  F5 : ID Focus'
  end
  object Memo1: TMemo
    Left = 24
    Top = 128
    Width = 177
    Height = 89
    ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
    Lines.Strings = (
      'Memo1')
    TabOrder = 3
    Visible = False
  end
  object DS1: TDataSource
    DataSet = CDSet1
    Left = 208
    Top = 7
  end
  object CDSet1: TADOQuery
    Connection = GBDMS.ADOConnection1
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    OnCalcFields = CDSet1CalcFields
    Parameters = <>
    SQL.Strings = (
      'SELECT   *  FROM GBYRADJT')
    Left = 160
    Top = 10
    object CDSet1ID: TStringField
      FieldName = 'ID'
      Size = 5
    end
    object CDSet1ADJMT_DT: TStringField
      FieldName = 'ADJMT_DT'
      Size = 10
    end
    object CDSet1JOBTYPE_CD: TStringField
      FieldName = 'JOBTYPE_CD'
      Size = 4
    end
    object CDSet1NM: TStringField
      FieldName = 'NM'
    end
    object CDSet1SSN: TStringField
      FieldName = 'SSN'
      Size = 13
    end
    object CDSet1JOBTYPE1_CD: TStringField
      FieldName = 'JOBTYPE1_CD'
      Size = 5
    end
    object CDSet1POSRK_CD: TStringField
      FieldName = 'POSRK_CD'
      Size = 4
    end
    object CDSet1NEW_PYSTEP: TStringField
      FieldName = 'NEW_PYSTEP'
      Size = 2
    end
    object CDSet1OLD_PYSTEP: TStringField
      FieldName = 'OLD_PYSTEP'
      Size = 2
    end
    object CDSet1CU_DUTY_CD: TStringField
      FieldName = 'CU_DUTY_CD'
      Size = 4
    end
    object CDSet1COST_UNT_CD: TStringField
      FieldName = 'COST_UNT_CD'
      Size = 5
    end
    object CDSet1ADDR_ZIP: TStringField
      FieldName = 'ADDR_ZIP'
      Size = 6
    end
    object CDSet1ADDR2: TStringField
      FieldName = 'ADDR2'
      Size = 100
    end
    object CDSet1ADDR: TStringField
      FieldName = 'ADDR'
      Size = 50
    end
    object CDSet1IN_HOSPI_DT: TStringField
      FieldName = 'IN_HOSPI_DT'
      Size = 8
    end
    object CDSet1SPSE: TStringField
      FieldName = 'SPSE'
      Size = 3
    end
    object CDSet1DTAX_SPRT: TIntegerField
      FieldName = 'DTAX_SPRT'
    end
    object CDSet1SPRT: TIntegerField
      FieldName = 'SPRT'
    end
    object CDSet1ROLD_SPRT: TIntegerField
      FieldName = 'ROLD_SPRT'
    end
    object CDSet1CRIPPLE: TIntegerField
      FieldName = 'CRIPPLE'
    end
    object CDSet1F_HUSEH: TStringField
      FieldName = 'F_HUSEH'
      Size = 1
    end
    object CDSet1BRNGUP: TStringField
      FieldName = 'BRNGUP'
      Size = 1
    end
    object CDSet1WOMAN_D_CLS: TStringField
      FieldName = 'WOMAN_D_CLS'
      Size = 1
    end
    object CDSet1SPARE_1: TBCDField
      FieldName = 'SPARE_1'
      Precision = 16
      Size = 2
    end
    object CDSet1SPARE_2: TBCDField
      FieldName = 'SPARE_2'
      Precision = 16
      Size = 2
    end
    object CDSet1NOW_PY_SUM: TBCDField
      FieldName = 'NOW_PY_SUM'
      Precision = 16
      Size = 2
    end
    object CDSet1NOW_B_SUM: TBCDField
      FieldName = 'NOW_B_SUM'
      Precision = 16
      Size = 2
    end
    object CDSet1PRE_PY_SUM: TBCDField
      FieldName = 'PRE_PY_SUM'
      Precision = 16
      Size = 2
    end
    object CDSet1PRE_B_SUM: TBCDField
      FieldName = 'PRE_B_SUM'
      Precision = 16
      Size = 2
    end
    object CDSet1PRE_PY_SUM1: TBCDField
      FieldName = 'PRE_PY_SUM1'
      Precision = 16
      Size = 2
    end
    object CDSet1PRE_B_SUM2: TBCDField
      FieldName = 'PRE_B_SUM2'
      Precision = 16
      Size = 2
    end
    object CDSet1YMVAC_ALW: TBCDField
      FieldName = 'YMVAC_ALW'
      Precision = 16
      Size = 2
    end
    object CDSet1ATT_ALW: TBCDField
      FieldName = 'ATT_ALW'
      Precision = 16
      Size = 2
    end
    object CDSet1OTH_NTAX: TBCDField
      FieldName = 'OTH_NTAX'
      Precision = 16
      Size = 2
    end
    object CDSet1WKINCM: TBCDField
      FieldName = 'WKINCM'
      Precision = 16
      Size = 2
    end
    object CDSet1INSMONY_D: TBCDField
      FieldName = 'INSMONY_D'
      Precision = 16
      Size = 2
    end
    object CDSet1MEDMONY_D: TBCDField
      FieldName = 'MEDMONY_D'
      Precision = 16
      Size = 2
    end
    object CDSet1EDUMONY_D: TBCDField
      FieldName = 'EDUMONY_D'
      Precision = 16
      Size = 2
    end
    object CDSet1HOUSE_FUND: TBCDField
      FieldName = 'HOUSE_FUND'
      Precision = 16
      Size = 2
    end
    object CDSet1WKINCM_D: TBCDField
      FieldName = 'WKINCM_D'
      Precision = 16
      Size = 2
    end
    object CDSet1OUTGO_D: TBCDField
      FieldName = 'OUTGO_D'
      Precision = 16
      Size = 2
    end
    object CDSet1SPARE2_D: TBCDField
      FieldName = 'SPARE2_D'
      Precision = 16
      Size = 2
    end
    object CDSet1WKINCM_MN: TBCDField
      FieldName = 'WKINCM_MN'
      Precision = 16
      Size = 2
    end
    object CDSet1SUM_ST_D: TBCDField
      FieldName = 'SUM_ST_D'
      Precision = 16
      Size = 2
    end
    object CDSet1SPACE: TBCDField
      FieldName = 'SPACE'
      Precision = 16
      Size = 2
    end
    object CDSet1BASE_D: TBCDField
      FieldName = 'BASE_D'
      Precision = 16
      Size = 2
    end
    object CDSet1SPSE_D: TBCDField
      FieldName = 'SPSE_D'
      Precision = 16
      Size = 2
    end
    object CDSet1FAMILY_D: TBCDField
      FieldName = 'FAMILY_D'
      Precision = 16
      Size = 2
    end
    object CDSet1HDC_D: TBCDField
      FieldName = 'HDC_D'
      Precision = 16
      Size = 2
    end
    object CDSet1SPACE2: TBCDField
      FieldName = 'SPACE2'
      Precision = 12
      Size = 0
    end
    object CDSet1SPACE3: TBCDField
      FieldName = 'SPACE3'
      Precision = 12
      Size = 0
    end
    object CDSet1ROLD_D: TBCDField
      FieldName = 'ROLD_D'
      Precision = 16
      Size = 2
    end
    object CDSet1WOMAN_D: TBCDField
      FieldName = 'WOMAN_D'
      Precision = 16
      Size = 2
    end
    object CDSet1BRNGUP_D: TBCDField
      FieldName = 'BRNGUP_D'
      Precision = 16
      Size = 2
    end
    object CDSet1RARE_D: TBCDField
      FieldName = 'RARE_D'
      Precision = 16
      Size = 2
    end
    object CDSet1PEN_SVG_D: TBCDField
      FieldName = 'PEN_SVG_D'
      Precision = 16
      Size = 2
    end
    object CDSet1GAP_IC_MN: TBCDField
      FieldName = 'GAP_IC_MN'
      Precision = 16
      Size = 2
    end
    object CDSet1TAXST_MN: TBCDField
      FieldName = 'TAXST_MN'
      Precision = 16
      Size = 2
    end
    object CDSet1COMPUT_TAX: TBCDField
      FieldName = 'COMPUT_TAX'
      Precision = 16
      Size = 2
    end
    object CDSet1FR_PY_TAX: TBCDField
      FieldName = 'FR_PY_TAX'
      Precision = 16
      Size = 2
    end
    object CDSet1WK_TAX_D: TBCDField
      FieldName = 'WK_TAX_D'
      Precision = 16
      Size = 2
    end
    object CDSet1SVG_TAX_DM: TBCDField
      FieldName = 'SVG_TAX_DM'
      Precision = 16
      Size = 2
    end
    object CDSet1HOUSE_LOAN: TBCDField
      FieldName = 'HOUSE_LOAN'
      Precision = 16
      Size = 2
    end
    object CDSet1FR_WK_D: TBCDField
      FieldName = 'FR_WK_D'
      Precision = 16
      Size = 2
    end
    object CDSet1STOSVG_D: TBCDField
      FieldName = 'STOSVG_D'
      Precision = 16
      Size = 2
    end
    object CDSet1TAX_DCNT: TBCDField
      FieldName = 'TAX_DCNT'
      Precision = 16
      Size = 2
    end
    object CDSet1TAX_S1: TBCDField
      FieldName = 'TAX_S1'
      Precision = 16
      Size = 2
    end
    object CDSet1TAX_S2: TBCDField
      FieldName = 'TAX_S2'
      Precision = 16
      Size = 2
    end
    object CDSet1OTH_TAX_D: TBCDField
      FieldName = 'OTH_TAX_D'
      Precision = 16
      Size = 2
    end
    object CDSet1TAX_D_SUM: TBCDField
      FieldName = 'TAX_D_SUM'
      Precision = 16
      Size = 2
    end
    object CDSet1INCM_DCSN: TBCDField
      FieldName = 'INCM_DCSN'
      Precision = 16
      Size = 2
    end
    object CDSet1DC_SPC_TAX: TBCDField
      FieldName = 'DC_SPC_TAX'
      Precision = 16
      Size = 2
    end
    object CDSet1DC_R_TAX: TBCDField
      FieldName = 'DC_R_TAX'
      Precision = 16
      Size = 2
    end
    object CDSet1NOW_JITAX: TBCDField
      FieldName = 'NOW_JITAX'
      Precision = 16
      Size = 2
    end
    object CDSet1NOW_JSTAX: TBCDField
      FieldName = 'NOW_JSTAX'
      Precision = 16
      Size = 2
    end
    object CDSet1NOW_JRTAX: TBCDField
      FieldName = 'NOW_JRTAX'
      Precision = 16
      Size = 2
    end
    object CDSet1PRE_JITAX: TBCDField
      FieldName = 'PRE_JITAX'
      Precision = 16
      Size = 2
    end
    object CDSet1PRE_JSTAX: TBCDField
      FieldName = 'PRE_JSTAX'
      Precision = 16
      Size = 2
    end
    object CDSet1PRE_JRTAX: TBCDField
      FieldName = 'PRE_JRTAX'
      Precision = 16
      Size = 2
    end
    object CDSet1GAP_JITAX: TBCDField
      FieldName = 'GAP_JITAX'
      Precision = 16
      Size = 2
    end
    object CDSet1GAP_JSTAX: TBCDField
      FieldName = 'GAP_JSTAX'
      Precision = 16
      Size = 2
    end
    object CDSet1GAP_JRTAX: TBCDField
      FieldName = 'GAP_JRTAX'
      Precision = 16
      Size = 2
    end
    object CDSet1LST_SAL: TBCDField
      FieldName = 'LST_SAL'
      Precision = 16
      Size = 2
    end
    object CDSet1SPARE1: TBCDField
      FieldName = 'SPARE1'
      Precision = 12
      Size = 0
    end
    object CDSet1SPARE2: TBCDField
      FieldName = 'SPARE2'
      Precision = 12
      Size = 0
    end
    object CDSet1EDIT_DT: TStringField
      FieldName = 'EDIT_DT'
      Size = 10
    end
    object CDSet1EDIT_ID: TStringField
      FieldName = 'EDIT_ID'
      Size = 5
    end
    object CDSet1GUI_FDT: TStringField
      FieldName = 'GUI_FDT'
    end
    object CDSet1GUI_TDT: TStringField
      FieldName = 'GUI_TDT'
    end
    object CDSet1CREDIT_D: TBCDField
      FieldName = 'CREDIT_D'
      Precision = 16
      Size = 2
    end
    object CDSet1EDU_MONY: TBCDField
      FieldName = 'EDU_MONY'
      Precision = 16
      Size = 2
    end
    object CDSet1EDUMONY2: TBCDField
      FieldName = 'EDUMONY2'
      Precision = 16
      Size = 2
    end
    object CDSet1SEDAEJU_YN: TStringField
      FieldName = 'SEDAEJU_YN'
    end
    object CDSet1BAEUJA_YN: TStringField
      FieldName = 'BAEUJA_YN'
    end
    object CDSet1STD_D: TBCDField
      FieldName = 'STD_D'
      Precision = 16
      Size = 2
    end
    object CDSet1LONG_SAVE_D: TBCDField
      FieldName = 'LONG_SAVE_D'
      Precision = 16
      Size = 2
    end
    object CDSet1NOW_BB_SUM: TBCDField
      FieldName = 'NOW_BB_SUM'
      Precision = 16
      Size = 2
    end
    object CDSet1PRE_BB_SUM: TBCDField
      FieldName = 'PRE_BB_SUM'
      Precision = 18
      Size = 0
    end
    object CDSet1PRE_BB_SUM2: TBCDField
      FieldName = 'PRE_BB_SUM2'
      Precision = 18
      Size = 0
    end
    object CDSet1OUTGO2_D: TBCDField
      FieldName = 'OUTGO2_D'
      Precision = 16
      Size = 2
    end
    object CDSet1UNI_CNT: TIntegerField
      FieldName = 'UNI_CNT'
    end
    object CDSet1MIDDLE_CNT: TIntegerField
      FieldName = 'MIDDLE_CNT'
    end
    object CDSet1SMALL_CNT: TIntegerField
      FieldName = 'SMALL_CNT'
    end
    object CDSet1HMV_SUM: TBCDField
      FieldName = 'HMV_SUM'
      Precision = 16
      Size = 2
    end
    object CDSet1ROLD_SPRT2: TIntegerField
      FieldName = 'ROLD_SPRT2'
    end
    object CDSet1BROTH_CLS: TStringField
      FieldName = 'BROTH_CLS'
      Size = 1
    end
    object CDSet1OFC_TEL: TStringField
      FieldName = 'OFC_TEL'
      Size = 10
    end
    object CDSet1HAND_TEL: TStringField
      FieldName = 'HAND_TEL'
    end
    object CDSet1HOME_TEL: TStringField
      FieldName = 'HOME_TEL'
    end
    object CDSet1BF_COMP2: TStringField
      FieldName = 'BF_COMP2'
      Size = 5
    end
    object CDSet1BF_COMP1: TStringField
      FieldName = 'BF_COMP1'
      Size = 5
    end
    object CDSet1BB_TEL: TStringField
      FieldName = 'BB_TEL'
      Size = 10
    end
  end
  object CDSet2: TADOQuery
    Connection = GBDMS.ADOConnection1
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    OnCalcFields = CDSet1CalcFields
    Parameters = <>
    SQL.Strings = (
      
        '   SELECT     /*'#44060#51064#48264#54840'*/                  A.ID             ID     ' +
        '     ,'
      
        '              /*'#51221#49328#51068#51088'*/                  A.ADJMT_DT       ADJMT_D' +
        'T    ,'
      
        '              /*'#51649#51333#53076#46300'*/                  A.JOBTYPE_CD     JOBTYPE' +
        '_CD  ,'
      
        '              /*'#49457#47749'*/                      A.NM             NM   ' +
        '       ,'
      
        '              /*'#51452#48124#46321#47197#48264#54840'*/              A.SSN            SSN      ' +
        '   ,'
      
        '              /*'#51649#51333#44396#48516'*/                  A.JOBTYPE1_CD    JOBTYPE' +
        '1_CD ,'
      
        '              /*'#51649#44553#53076#46300'*/                  A.POSRK_CD       POSRK_C' +
        'D    ,'
      
        '              /*'#52572#49888#54840#48393'*/                  A.NEW_PYSTEP     NEW_PYS' +
        'TEP  ,'
      
        '              /*'#44396#54840#48393'*/                    A.OLD_PYSTEP     OLD_PY' +
        'STEP  ,'
      
        '              /*'#54788#51116#51649#52293#53076#46300'*/              A.CU_DUTY_CD     CU_DUTY_C' +
        'D  ,'
      
        '              /*'#52293#51076#54924#44228#45800#50948#53076#46300'*/          A.COST_UNT_CD    COST_UNT_CD' +
        ' ,'
      
        '              /*'#51452#49548#50864#54200#48264#54840'*/              A.ADDR_ZIP       ADDR_ZIP ' +
        '   ,'
      
        '              /*'#51452#49548#49884#44396#46041'*/                A.ADDR2          ADDR2   ' +
        '    ,'
      
        '              /*'#51452#49548#48264#51648'*/                  A.ADDR           ADDR   ' +
        '     ,'
      
        '              /*'#51077#49324#51068#51088'*/                  A.IN_HOSPI_DT    IN_HOSP' +
        'I_DT ,'
      
        '              /*'#48176#50864#51088'*/                    A.SPSE           SPSE  ' +
        '      ,'
      
        '              /*'#49464#44277#51228#48512#50577#44032#51313'*/            A.DTAX_SPRT      DTAX_SPRT ' +
        '  ,'
      
        '              /*'#48512#50577#44032#51313'*/                  A.SPRT           SPRT   ' +
        '     ,'
      
        '              /*'#44221#47196#48512#50577'*/                  A.ROLD_SPRT      ROLD_SP' +
        'RT   ,'
      
        '              /*'#51109#50528#51088'*/                    A.CRIPPLE        CRIPPL' +
        'E     ,'
      
        '              /*'#50668#51088#49464#45824#51452'*/                A.F_HUSEH        F_HUSEH ' +
        '    ,'
      
        '              /*'#51088#45376#50577#50977'*/                  A.BRNGUP         BRNGUP ' +
        '     ,'
      
        '              /*'#48512#45376#51088#44277#51228'*/                A.WOMAN_D_CLS    WOMAN_D_' +
        'CLS ,'
      
        '              /*'#50696#48708'1*/                     A.SPARE_1        SPARE' +
        '_1     ,'
      
        '              /*'#50696#48708'2*/                     A.SPARE_2        SPARE' +
        '_2     ,'
      
        '              /*'#54788#44540#47924#51648#44553#50668#52509#50529'*/          A.NOW_PY_SUM     NOW_PY_SUM ' +
        ' ,'
      
        '              /*'#54788#44540#47924#51648#49345#50668#52509#50529'*/          A.NOW_B_SUM      NOW_B_SUM  ' +
        ' ,'
      
        '              /*'#51204#44540#47924#51648#44553#50668#52509#50529'*/          A.PRE_PY_SUM     PRE_PY_SUM ' +
        ' ,'
      
        '              /*'#51204#44540#47924#51648#49345#50668#52509#50529'*/          A.PRE_B_SUM      PRE_B_SUM  ' +
        ' ,'
      
        '              /*'#51204#44540#47924#51648#44553#50668#52509#50529'*/          A.PRE_PY_SUM1    PRE_PY_SUM1' +
        ' ,'
      
        '              /*'#51204#44540#47924#51648#49345#50668#52509#50529'*/          A.PRE_B_SUM2     PRE_B_SUM2 ' +
        ' ,'
      
        '              /*'#45380#50900#52264#48143#55092#51068#49688#45817'*/          A.YMVAC_ALW      YMVAC_ALW  ' +
        ' ,'
      
        '              /*'#51221#44540#49688#45817'*/                  A.ATT_ALW        ATT_ALW' +
        '     ,'
      
        '              /*'#44592#53440#48708#44284#49464'*/                A.OTH_NTAX       OTH_NTAX' +
        '    ,'
      
        '              /*'#44540#47196#49548#46301'*/                  A.WKINCM         WKINCM ' +
        '     ,'
      
        '              /*'#48372#54744#47308#44277#51228#50529'*/              A.INSMONY_D      INSMONY_D' +
        '   ,'
      
        '              /*'#51032#47308#48708#44277#51228#50529'*/              A.MEDMONY_D      MEDMONY_D' +
        '   ,'
      
        '              /*'#44368#50977#48708#44277#51228#50529'*/              A.EDUMONY_D      EDUMONY_D' +
        '   ,'
      
        '              /*'#51452#53469#51088#44552'*/                  A.HOUSE_FUND     HOUSE_F' +
        'UND  ,'
      
        '              /*'#44540#47196#49548#46301#44277#51228'*/              A.WKINCM_D       WKINCM_D ' +
        '   ,'
      
        '              /*'#44592#48512#44552'*/                    A.OUTGO_D        OUTGO_' +
        'D     ,'
      
        '              /*'#44221#48708#50696#48708'2*/                 A.SPARE2_D       SPARE2_' +
        'D    ,'
      
        '              /*'#44540#47196#49548#46301#44552#50529'*/              A.WKINCM_MN      WKINCM_MN' +
        '   ,'
      
        '              /*'#44228#54364#51456#44277#51228'*/                A.SUM_ST_D       SUM_ST_D' +
        '    ,'
      
        '              /*'#44277#46976'*/                      A.SPACE          SPACE' +
        '       ,'
      
        '              /*'#44592#52488#44277#51228'*/                  A.BASE_D         BASE_D ' +
        '     ,'
      
        '              /*'#48176#50864#51088#44277#51228'*/                A.SPSE_D         SPSE_D  ' +
        '    ,'
      
        '              /*'#48512#50577#44032#51313#44277#51228'*/              A.FAMILY_D       FAMILY_D ' +
        '   ,'
      
        '              /*'#51109#50528#51088#44277#51228'*/                A.HDC_D          HDC_D   ' +
        '    ,'
      
        '              /*'#44277#46976'2*/                     A.SPACE2         SPACE' +
        '2      ,'
      
        '              /*'#44277#46976'3*/                     A.SPACE3         SPACE' +
        '3      ,'
      
        '              /*'#44221#47196#50864#45824#44277#51228'*/              A.ROLD_D         ROLD_D   ' +
        '   ,'
      
        '              /*'#48512#45376#51088#44277#51228'*/                A.WOMAN_D        WOMAN_D ' +
        '    ,'
      
        '              /*'#51088#45376#50577#50977#44277#51228'*/              A.BRNGUP_D       BRNGUP_D ' +
        '   ,'
      
        '              /*'#49548#49688#44277#51228'*/                  A.RARE_D         RARE_D ' +
        '     ,'
      
        '              /*'#50672#44552#51200#52629#49548#46301#44277#51228'*/          A.PEN_SVG_D      PEN_SVG_D  ' +
        ' ,'
      
        '              /*'#52264#44048#49548#46301#44552#50529'*/              A.GAP_IC_MN      GAP_IC_MN' +
        '   ,'
      
        '              /*'#44284#49464#54364#51456#44552#50529'*/              A.TAXST_MN       TAXST_MN ' +
        '   ,'
      
        '              /*'#49328#52636#49464#50529'*/                  A.COMPUT_TAX     COMPUT_' +
        'TAX  ,'
      
        '              /*'#50808#44397#45225#48512#49464#50529'*/              A.FR_PY_TAX      FR_PY_TAX' +
        '   ,'
      
        '              /*'#44540#47196#49548#46301#49464#50529#44277#51228'*/          A.WK_TAX_D       WK_TAX_D   ' +
        ' ,'
      
        '              /*'#51200#52629#49464#50529#44277#51228#44592#44552'*/          A.SVG_TAX_DM     SVG_TAX_DM ' +
        ' ,'
      
        '              /*'#51452#53469#52264#51077#44552#48120#48516#50577'*/          A.HOUSE_LOAN     HOUSE_LOAN ' +
        ' ,'
      
        '              /*'#44397#50808#44540#47196#49548#46301#44277#51228'*/          A.FR_WK_D        FR_WK_D    ' +
        ' ,'
      
        '              /*'#51452#49885#51200#52629#44277#51228'*/              A.STOSVG_D       STOSVG_D ' +
        '   ,'
      
        '              /*'#49464#50529#44048#47732'*/                  A.TAX_DCNT       TAX_DCN' +
        'T    ,'
      
        '              /*'#49464#50529#44277#51228#50696#48708#65297'*/            A.TAX_S1         TAX_S1    ' +
        '  ,'
      
        '              /*'#49464#50529#44277#51228#50696#48708#65298'*/            A.TAX_S2         TAX_S2    ' +
        '  ,'
      
        '              /*'#44592#53440#49464#50529#44277#51228'*/              A.OTH_TAX_D      OTH_TAX_D' +
        '   ,'
      
        '              /*'#49464#50529#44277#51228#48143#44048#47732#44228'*/          A.TAX_D_SUM      TAX_D_SUM  ' +
        ' ,'
      
        '              /*'#49548#46301#44208#51221#49464#50529'*/              A.INCM_DCSN      INCM_DCSN' +
        '   ,'
      
        '              /*'#44208#51221#45453#50612#52492#53945#48324#49464'*/          A.DC_SPC_TAX     DC_SPC_TAX ' +
        ' ,'
      
        '              /*'#44208#51221#51452#48124#49464'*/                A.DC_R_TAX       DC_R_TAX' +
        '    ,'
      
        '              /*'#54788#44540#47924#51648#51669#49688#49548#46301#49464'*/        A.NOW_JITAX      NOW_JITAX   ' +
        ','
      '              /*'#54788#44540#47924#51648#51669#49688#45453#50612#52492#53945#48324#49464'*/  A.NOW_JSTAX      NOW_JSTAX   ,'
      
        '              /*'#54788#44540#47924#51648#51669#49688#51452#48124#49464'*/        A.NOW_JRTAX      NOW_JRTAX   ' +
        ','
      
        '              /*'#51204#44540#47924#51648#51669#49688#49548#46301#49464'*/        A.PRE_JITAX      PRE_JITAX   ' +
        ','
      '              /*'#51204#44540#47924#51648#51669#49688#45453#50612#52492#53945#48324#49464'*/  A.PRE_JSTAX      PRE_JSTAX   ,'
      
        '              /*'#51204#44540#47924#51648#51669#49688#51452#48124#49464'*/        A.PRE_JRTAX      PRE_JRTAX   ' +
        ','
      
        '              /*'#52264#44048#51669#49688#49548#46301#49464'*/            A.GAP_JITAX      GAP_JITAX ' +
        '  ,'
      '              /*'#52264#44048#51669#49688#45453#50612#52492#53945#48324#49464'*/      A.GAP_JSTAX      GAP_JSTAX   ,'
      
        '              /*'#52264#44048#51669#49688#51452#48124#49464'*/            A.GAP_JRTAX      GAP_JRTAX ' +
        '  ,'
      
        '              /*'#52572#51333#50900#51221#44553#50668'*/              A.LST_SAL        LST_SAL  ' +
        '   ,'
      
        '              /*'#50696#48708'1*/                     A.SPARE1         SPARE' +
        '1      ,'
      
        '              /*'#50696#48708'2*/                     A.SPARE2         SPARE' +
        '2      ,'
      
        '              /*'#49688#51221#51068'*/                    A.EDIT_DT        EDIT_D' +
        'T     ,'
      
        '                                            A.EDIT_ID        EDI' +
        'T_ID     ,'
      
        '              /* '#48372#54744#47308'        1  */        B.INS_MONY       GJINS_' +
        'MONY    ,'
      
        '              /* '#51032#47308#48708'        2  */        B.CARE_COST      GJCARE' +
        '_COST   ,'
      
        '              /* '#44221#47196#51032#47308#48708'    3  */        B.ROLD_CARE      GJROLD_C' +
        'ARE   ,'
      
        '              /* '#44368#50977#48708'        4  */        B.EDU_COST       GJEDU_' +
        'COST    ,'
      
        '              /* '#51452#53469#51088#44552'      5  */        B.HOUSE_FUND     GJHOUSE' +
        '_FUND  ,'
      
        '              /* '#44592#48512#44552'        6  */        B.DONAT_MONY     GJDONA' +
        'T_MONY  ,'
      
        '              /* '#49324#47549#44592#48512#44552'    7  */        B.PRIVT_DONA     GJPRIVT_' +
        'DONA  ,'
      
        '              /* '#51204#50529#44592#48512#44552'    8  */        B.ALL_DONA       GJALL_DO' +
        'NA    ,'
      
        '              /* '#44060#51064#50672#44552'      9  */        B.PSN_PEN        GJPSN_P' +
        'EN     ,'
      
        '              /* '#44592#44552#52636#50672#44552'   10  */        B.FUND_OUTGO     GJFUND_O' +
        'UTGO  ,'
      
        '              /* '#51452#49885#51200#52629'     11  */        B.STOCK_SVG      GJSTOCK' +
        '_SVG   ,'
      
        '              /* '#48120#48516#50577#51452#53469'   12  */        B.NOTSLD_HSE     GJNOTSLD' +
        '_HSE  ,'
      
        '              /* '#49888#50857#52852#46300'     13  */        B.CREDITCARD     CREDITC' +
        'ARD'
      '     FROM GBYRADJT A, GBYRGJDT B'
      '    WHERE A.ADJMT_DT = '#39'20040531'#39
      '      AND A.ID = ISNULL('#39'12242'#39',A.ID)'
      '      AND SUBSTRING( A.ADJMT_DT, 1, 4 ) *= B.ADJMT_YR'
      '      AND A.ID *= B.ID')
    Left = 96
    Top = 2
  end
end
