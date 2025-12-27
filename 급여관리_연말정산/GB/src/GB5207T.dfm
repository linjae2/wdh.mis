object GB5207S: TGB5207S
  Left = 328
  Top = 184
  BorderStyle = bsSingle
  Caption = 'GB5207S  '#49888#50857#52852#46300' '#49324#50857#46321#47197
  ClientHeight = 518
  ClientWidth = 773
  Color = clBtnFace
  Font.Charset = ANSI_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = #44404#47548#52404
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnClose = FormClose
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Panel2: TPanel
    Left = 0
    Top = 0
    Width = 773
    Height = 49
    Align = alTop
    BevelOuter = bvLowered
    TabOrder = 0
    object ed_SSN: TEdit
      Left = 533
      Top = 3
      Width = 124
      Height = 21
      Color = clCream
      Enabled = False
      ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
      TabOrder = 9
      Visible = False
    end
    object Panel9: TPanel
      Left = 5
      Top = 5
      Width = 70
      Height = 22
      Caption = #51221#49328#45380#46020
      Color = 8421440
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -15
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 0
    end
    object up_YR: TUpDown
      Left = 123
      Top = 4
      Width = 15
      Height = 24
      Associate = edt_YEAR_DT
      Min = 1900
      Max = 2100
      Position = 2004
      TabOrder = 1
      Thousands = False
    end
    object edt_YEAR_DT: TEdit
      Left = 79
      Top = 4
      Width = 44
      Height = 24
      Color = clInfoBk
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 4
      ParentFont = False
      TabOrder = 2
      Text = '2004'
    end
    object bbt_Query: TBitBtn
      Left = 555
      Top = 13
      Width = 88
      Height = 33
      Caption = #51312#54924'(&F)'
      TabOrder = 3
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
    object bbt_Exit: TBitBtn
      Left = 643
      Top = 13
      Width = 88
      Height = 33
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
    object Panel14: TPanel
      Left = 150
      Top = 2
      Width = 70
      Height = 23
      Caption = #49324#50896#48264#54840
      Color = clMenu
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNone
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 5
    end
    object ed_id: TEdit
      Left = 221
      Top = 4
      Width = 103
      Height = 21
      Color = clCream
      Enabled = False
      ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
      MaxLength = 5
      TabOrder = 6
      Text = '50531'
    end
    object Panel15: TPanel
      Left = 329
      Top = 2
      Width = 79
      Height = 22
      Caption = #49457'    '#47749
      Color = clMenu
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNone
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 7
    end
    object ed_NM: TEdit
      Left = 408
      Top = 3
      Width = 124
      Height = 21
      Color = clCream
      Enabled = False
      ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
      TabOrder = 8
    end
    object ed_CostUnt: TEdit
      Left = 408
      Top = 26
      Width = 124
      Height = 21
      Color = clCream
      Enabled = False
      ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
      TabOrder = 10
    end
    object Panel16: TPanel
      Left = 329
      Top = 25
      Width = 79
      Height = 22
      Caption = #48512'    '#49436
      Color = clMenu
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNone
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 11
    end
    object ed_Jobtype: TEdit
      Left = 221
      Top = 26
      Width = 103
      Height = 21
      Color = clCream
      Enabled = False
      ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
      TabOrder = 12
    end
    object Panel17: TPanel
      Left = 150
      Top = 25
      Width = 70
      Height = 22
      Caption = #51649'    '#51333
      Color = clMenu
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNone
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 13
    end
  end
  object DBGrid1: TDBGrid
    Left = 0
    Top = 49
    Width = 773
    Height = 260
    Align = alTop
    DataSource = DS1
    ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
    TabOrder = 1
    TitleFont.Charset = ANSI_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -13
    TitleFont.Name = #44404#47548#52404
    TitleFont.Style = []
    OnDblClick = DBGrid1DblClick
    Columns = <
      item
        Expanded = False
        FieldName = 'FAMLY_NM'
        Title.Caption = #44032#51313#49457#47749
        Width = 68
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'SSN'
        Title.Caption = #51452#48124#48264#54840
        Width = 113
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'CODNAME'
        Title.Caption = #44288#44228
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'CARDSIN_G'
        Title.Caption = #49888#50857#52852#46300#44277#51228
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'CARDJIK_G'
        Title.Caption = #51649#48520#52852#46300#44277#51228
        Width = 98
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'CARDSUN_G'
        Title.Caption = #49440#48520#52852#46300#44277#51228
        Width = 94
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'CARDJIRO_G'
        Title.Caption = #51648#47196#44277#51228
        Width = 99
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'CARDTOT_G'
        Title.Caption = #44277#51228#52509#50529
        Width = 105
        Visible = True
      end>
  end
  object Memo1: TMemo
    Left = 360
    Top = 104
    Width = 249
    Height = 65
    ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
    Lines.Strings = (
      'Me'
      'mo'
      '1')
    TabOrder = 2
    Visible = False
  end
  object Panel1: TPanel
    Left = 0
    Top = 313
    Width = 773
    Height = 176
    Align = alBottom
    BevelInner = bvRaised
    BevelOuter = bvLowered
    TabOrder = 3
    object edt_FAMLY_CD: TEdit
      Left = 312
      Top = 12
      Width = 81
      Height = 21
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
      ParentFont = False
      TabOrder = 0
      Visible = False
    end
    object edt_SSN: TEdit
      Left = 390
      Top = 12
      Width = 105
      Height = 21
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
      ParentFont = False
      TabOrder = 1
      Visible = False
    end
    object edt_CRIPPLE_KB: TEdit
      Left = 494
      Top = 12
      Width = 65
      Height = 21
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
      ParentFont = False
      TabOrder = 2
      Visible = False
    end
    object cbo_name: TComboBox
      Left = 109
      Top = 12
      Width = 192
      Height = 21
      Style = csDropDownList
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
      ItemHeight = 13
      ParentFont = False
      TabOrder = 3
      OnClick = cbo_nameClick
    end
    object Panel4: TPanel
      Left = 108
      Top = 51
      Width = 170
      Height = 24
      Caption = #52852#46300#49324#50857#50529
      Color = clScrollBar
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 4
    end
    object Panel5: TPanel
      Left = 278
      Top = 51
      Width = 170
      Height = 24
      Caption = #48708#51221#49345#51201#49324#50857#44277#51228#51228#50808#45824#49345#50529
      Color = clScrollBar
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 5
    end
    object Panel6: TPanel
      Left = 448
      Top = 51
      Width = 170
      Height = 24
      Caption = #44277#51228#50529#45824#49345#44552#50529
      Color = clScrollBar
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 6
    end
    object Panel7: TPanel
      Left = 7
      Top = 76
      Width = 100
      Height = 21
      Caption = #49888#50857#52852#46300
      Color = clScrollBar
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 7
    end
    object Panel8: TPanel
      Left = 7
      Top = 97
      Width = 100
      Height = 21
      Caption = #51649#48520#52852#46300
      Color = clScrollBar
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 8
    end
    object Panel10: TPanel
      Left = 7
      Top = 118
      Width = 100
      Height = 21
      Caption = #49440#48520#52852#46300
      Color = clScrollBar
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 9
    end
    object Panel11: TPanel
      Left = 7
      Top = 139
      Width = 100
      Height = 21
      Caption = #51648#47196#45225#48512
      Color = clScrollBar
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 10
    end
    object Panel12: TPanel
      Left = 7
      Top = 51
      Width = 101
      Height = 25
      Color = clScrollBar
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 11
    end
    object Panel13: TPanel
      Left = 8
      Top = 12
      Width = 101
      Height = 22
      Caption = #45824' '#49345' '#51088
      Color = clScrollBar
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clNone
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 12
    end
    object bbt_refresh: TButton
      Left = 672
      Top = 149
      Width = 65
      Height = 27
      Caption = #44552#50529#51221#47532
      TabOrder = 13
      Visible = False
      OnClick = bbt_refreshClick
    end
    object ed_CARDSIN_S: TNumEdit
      Left = 108
      Top = 76
      Width = 170
      Height = 21
      ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
      TabOrder = 14
      Text = '                      0'
      OnExit = bbt_refreshClick
      DisplayFormat = '##,##0'
      ErrorMessage = '[No Text]'
    end
    object ed_CARDSIN_J: TNumEdit
      Left = 278
      Top = 76
      Width = 170
      Height = 21
      ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
      TabOrder = 15
      Text = '                      0'
      OnExit = bbt_refreshClick
      DisplayFormat = '##,##0'
      ErrorMessage = '[No Text]'
    end
    object ed_CARDSIN_G: TNumEdit
      Left = 448
      Top = 76
      Width = 170
      Height = 21
      Enabled = False
      ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
      ReadOnly = True
      TabOrder = 16
      Text = '                      0'
      DisplayFormat = '##,##0'
      ErrorMessage = '[No Text]'
    end
    object ed_CARDJIK_S: TNumEdit
      Left = 108
      Top = 97
      Width = 170
      Height = 21
      ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
      TabOrder = 17
      Text = '                      0'
      OnExit = bbt_refreshClick
      DisplayFormat = '##,##0'
      ErrorMessage = '[No Text]'
    end
    object ed_CARDJIK_J: TNumEdit
      Left = 278
      Top = 96
      Width = 170
      Height = 21
      ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
      TabOrder = 18
      Text = '                      0'
      OnExit = bbt_refreshClick
      DisplayFormat = '##,##0'
      ErrorMessage = '[No Text]'
    end
    object ed_CARDJIK_G: TNumEdit
      Left = 448
      Top = 97
      Width = 170
      Height = 21
      Enabled = False
      ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
      ReadOnly = True
      TabOrder = 19
      Text = '                      0'
      DisplayFormat = '##,##0'
      ErrorMessage = '[No Text]'
    end
    object ed_CARDSUN_S: TNumEdit
      Left = 108
      Top = 118
      Width = 170
      Height = 21
      ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
      TabOrder = 20
      Text = '                      0'
      OnExit = bbt_refreshClick
      DisplayFormat = '##,##0'
      ErrorMessage = '[No Text]'
    end
    object ed_CARDSUN_J: TNumEdit
      Left = 278
      Top = 117
      Width = 170
      Height = 21
      ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
      TabOrder = 21
      Text = '                      0'
      OnExit = bbt_refreshClick
      DisplayFormat = '##,##0'
      ErrorMessage = '[No Text]'
    end
    object ed_CARDSUN_G: TNumEdit
      Left = 448
      Top = 117
      Width = 170
      Height = 21
      Enabled = False
      ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
      ReadOnly = True
      TabOrder = 22
      Text = '                      0'
      DisplayFormat = '##,##0'
      ErrorMessage = '[No Text]'
    end
    object ed_CARDJIRO_S: TNumEdit
      Left = 108
      Top = 139
      Width = 170
      Height = 21
      ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
      TabOrder = 23
      Text = '                      0'
      OnExit = bbt_refreshClick
      DisplayFormat = '##,##0'
      ErrorMessage = '[No Text]'
    end
    object ed_CARDJIRO_J: TNumEdit
      Left = 278
      Top = 138
      Width = 170
      Height = 21
      ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
      TabOrder = 24
      Text = '                      0'
      OnExit = bbt_refreshClick
      DisplayFormat = '##,##0'
      ErrorMessage = '[No Text]'
    end
    object ed_CARDJIRO_G: TNumEdit
      Left = 448
      Top = 137
      Width = 170
      Height = 21
      Enabled = False
      ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
      ReadOnly = True
      TabOrder = 25
      Text = '                      0'
      DisplayFormat = '##,##0'
      ErrorMessage = '[No Text]'
    end
  end
  object Panel3: TPanel
    Left = 0
    Top = 489
    Width = 773
    Height = 29
    Align = alBottom
    Alignment = taLeftJustify
    BevelOuter = bvLowered
    Caption = '*'#45824#49345#51088#48324#47196' '#50672#44036' '#47784#46304#52852#46300#45236#50669#51012' '#51077#47141#54644' '#51452#49884#44592' '#48148#46989#45768#45796'.~!!'
    Font.Charset = ANSI_CHARSET
    Font.Color = clRed
    Font.Height = -12
    Font.Name = #44404#47548#52404
    Font.Style = []
    ParentFont = False
    TabOrder = 4
    object bbt_update: TBitBtn
      Left = 430
      Top = 2
      Width = 80
      Height = 25
      Caption = #49688#51221'(&U)'
      Enabled = False
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 1
      OnClick = bbt_updateClick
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
    object bbt_delete: TBitBtn
      Left = 511
      Top = 2
      Width = 80
      Height = 25
      Caption = #49325#51228'(&D)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clRed
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 2
      OnClick = bbt_deleteClick
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000130B0000130B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
        3333333333333333FF3333333333333003333333333333377F33333333333307
        733333FFF333337773333C003333307733333777FF333777FFFFC0CC03330770
        000077777FF377777777C033C03077FFFFF077FF77F777FFFFF7CC00000F7777
        777077777777777777773CCCCC00000000003777777777777777333330030FFF
        FFF03333F77F7F3FF3F7333C0C030F00F0F03337777F7F77373733C03C030FFF
        FFF03377F77F7F3F333733C03C030F0FFFF03377F7737F733FF733C000330FFF
        0000337777F37F3F7777333CCC330F0F0FF0333777337F737F37333333330FFF
        0F03333333337FFF7F7333333333000000333333333377777733}
      NumGlyphs = 2
    end
    object bbt_clear: TBitBtn
      Left = 591
      Top = 2
      Width = 80
      Height = 25
      Caption = #51648#50880'(&C)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 3
      OnClick = bbt_clearClick
      Glyph.Data = {
        6E040000424D6E04000000000000360000002800000013000000120000000100
        18000000000038040000CE0E0000C40E00000000000000000000BFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBF7F
        7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F
        7F7F7FBFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000BF
        BFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000BFBFBFBFBF
        BFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000BFBFBFBFBFBFBFBFBF
        BFBFBF000000BFBFBFBFBFBFBFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000BFBFBFBFBFBFBFBFBFBFBFBF00
        0000BFBFBFBFBFBFBFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFF000000BFBFBFBFBFBFBFBFBFBFBFBF000000BFBF
        BFBFBFBFBFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFF000000BFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBF
        BFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFF000000BFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        000000BFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000BF
        BFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000BFBFBFBFBF
        BFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000BFBFBFBFBFBFBFBFBF
        BFBFBF000000BFBFBFBFBFBFBFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000BFBFBFBFBFBFBFBFBFBFBFBF00
        0000BFBFBFBFBFBFBFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFF000000FFFFFF7F7F7FBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000BFBF
        BFBFBFBFBFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF00
        00007F7F7FBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBF
        BFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000BFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000}
    end
    object bbt_printlist: TBitBtn
      Left = 671
      Top = 2
      Width = 87
      Height = 25
      Caption = #52636#47141'(&P)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 4
      OnClick = bbt_printlistClick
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
    object bbt_save: TBitBtn
      Left = 349
      Top = 2
      Width = 80
      Height = 25
      Caption = #51200#51109'(&S)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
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
  end
  object CDSet2: TADOQuery
    Connection = GBDMS.ADOConnection1
    Parameters = <>
    Left = 640
    Top = 376
  end
  object CDSet1: TADOQuery
    Connection = GBDMS.ADOConnection1
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    Parameters = <>
    SQL.Strings = (
      'SELECT'
      '*'
      'FROM GBYRCARD')
    Left = 242
    Top = 110
    object CDSet1ID: TStringField
      FieldName = 'ID'
      FixedChar = True
      Size = 5
    end
    object CDSet1YEAR_DT: TStringField
      FieldName = 'YEAR_DT'
      FixedChar = True
      Size = 4
    end
    object CDSet1FAMLY_NM: TStringField
      FieldName = 'FAMLY_NM'
      Size = 10
    end
    object CDSet1FAMLY_CD: TStringField
      FieldName = 'FAMLY_CD'
      FixedChar = True
      Size = 2
    end
    object CDSet1SSN: TStringField
      FieldName = 'SSN'
      EditMask = '999999-9999999;0;_'
      Size = 13
    end
    object CDSet1CARDSIN_S: TBCDField
      FieldName = 'CARDSIN_S'
      DisplayFormat = '#,##0'
      Precision = 10
      Size = 0
    end
    object CDSet1CARDSIN_J: TBCDField
      FieldName = 'CARDSIN_J'
      DisplayFormat = '#,##0'
      Precision = 10
      Size = 0
    end
    object CDSet1CARDSIN_G: TBCDField
      FieldName = 'CARDSIN_G'
      DisplayFormat = '#,##0'
      Precision = 10
      Size = 0
    end
    object CDSet1CARDJIK_S: TBCDField
      FieldName = 'CARDJIK_S'
      DisplayFormat = '#,##0'
      Precision = 10
      Size = 0
    end
    object CDSet1CARDJIK_J: TBCDField
      FieldName = 'CARDJIK_J'
      DisplayFormat = '#,##0'
      Precision = 10
      Size = 0
    end
    object CDSet1CARDJIK_G: TBCDField
      FieldName = 'CARDJIK_G'
      DisplayFormat = '#,##0'
      Precision = 10
      Size = 0
    end
    object CDSet1CARDSUN_S: TBCDField
      FieldName = 'CARDSUN_S'
      DisplayFormat = '#,##0'
      Precision = 10
      Size = 0
    end
    object CDSet1CARDSUN_J: TBCDField
      FieldName = 'CARDSUN_J'
      DisplayFormat = '#,##0'
      Precision = 10
      Size = 0
    end
    object CDSet1CARDSUN_G: TBCDField
      FieldName = 'CARDSUN_G'
      DisplayFormat = '#,##0'
      Precision = 10
      Size = 0
    end
    object CDSet1CARDJIRO_S: TBCDField
      FieldName = 'CARDJIRO_S'
      DisplayFormat = '#,##0'
      Precision = 10
      Size = 0
    end
    object CDSet1CARDJIRO_J: TBCDField
      FieldName = 'CARDJIRO_J'
      DisplayFormat = '#,##0'
      Precision = 10
      Size = 0
    end
    object CDSet1CARDJIRO_G: TBCDField
      FieldName = 'CARDJIRO_G'
      DisplayFormat = '#,##0'
      Precision = 10
      Size = 0
    end
    object CDSet1CARDTOT_S: TBCDField
      FieldName = 'CARDTOT_S'
      DisplayFormat = '#,##0'
      Precision = 10
      Size = 0
    end
    object CDSet1CARDTOT_J: TBCDField
      FieldName = 'CARDTOT_J'
      DisplayFormat = '#,##0'
      Precision = 10
      Size = 0
    end
    object CDSet1CARDTOT_G: TBCDField
      FieldName = 'CARDTOT_G'
      DisplayFormat = '#,##0'
      Precision = 10
      Size = 0
    end
  end
  object DS1: TDataSource
    DataSet = CDSet1
    Left = 296
    Top = 112
  end
end
