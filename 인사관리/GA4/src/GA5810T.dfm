object GA5810S: TGA5810S
  Left = 103
  Top = 215
  BorderStyle = bsSingle
  Caption = 'GA5810S '#44540#47924#54788#54889#51064#49604
  ClientHeight = 386
  ClientWidth = 699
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
  object Panel3: TPanel
    Left = 397
    Top = 91
    Width = 204
    Height = 19
    BevelOuter = bvNone
    Caption = #52636#47141#47932#51012' '#49440#53469#54616#49464#50836
    Color = clSilver
    Font.Charset = HANGEUL_CHARSET
    Font.Color = 10485760
    Font.Height = -13
    Font.Name = #44404#47548#52404
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 7
  end
  object gbbx_2: TGroupBox
    Left = 345
    Top = 54
    Width = 333
    Height = 307
    TabOrder = 5
    object Label4: TLabel
      Left = 158
      Top = 119
      Width = 113
      Height = 13
      Caption = #52636#47141#54624' '#54028#50629#51068#51088
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label6: TLabel
      Left = 104
      Top = 16
      Width = 62
      Height = 13
      Caption = #49548'    '#49549
      Enabled = False
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      Visible = False
    end
    object cbb_DEPT2: TComboBox
      Left = 111
      Top = 12
      Width = 186
      Height = 21
      Color = 14548991
      DropDownCount = 30
      Enabled = False
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeMode = imSHanguel
      ImeName = #54620#44397#50612'('#54620#44544')'
      ItemHeight = 13
      ParentFont = False
      TabOrder = 2
      TabStop = False
      Visible = False
      OnExit = cbb_DEPT2Exit
      OnKeyPress = cbb_DEPT2KeyPress
    end
    object DTP1: TDateTimePicker
      Left = 160
      Top = 144
      Width = 94
      Height = 21
      Date = 36161.000000000000000000
      Time = 36161.000000000000000000
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      TabOrder = 0
    end
    object DBLCBox099_2: TDBLookupComboBox
      Left = 111
      Top = 10
      Width = 186
      Height = 21
      Enabled = False
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'CCD'
      ListField = 'CODNAME'
      ListSource = GADMCOS.DS099
      ParentFont = False
      TabOrder = 1
      Visible = False
      OnEnter = DBLCBox099_2Enter
      OnKeyDown = DBLCBox099_2KeyDown
    end
    object DBGrid1: TDBGrid
      Left = 14
      Top = 28
      Width = 123
      Height = 244
      TabStop = False
      DataSource = DS1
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
          FieldName = 'DTE'
          Width = 89
          Visible = True
        end>
    end
  end
  object gbbx_0: TGroupBox
    Left = 344
    Top = 54
    Width = 333
    Height = 307
    TabOrder = 6
    object Label001: TLabel
      Left = 48
      Top = 148
      Width = 30
      Height = 13
      Caption = #45380#46020
      Font.Charset = HANGEUL_CHARSET
      Font.Color = 10485760
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label002: TLabel
      Left = 172
      Top = 148
      Width = 15
      Height = 13
      Caption = #50900
      Font.Charset = HANGEUL_CHARSET
      Font.Color = 10485760
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object SpinEditYY: TSpinEdit
      Left = 88
      Top = 143
      Width = 57
      Height = 22
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      MaxLength = 4
      MaxValue = 2020
      MinValue = 1960
      ParentFont = False
      TabOrder = 0
      Value = 1999
    end
    object combx_MM: TComboBox
      Left = 196
      Top = 142
      Width = 53
      Height = 21
      Style = csDropDownList
      DropDownCount = 12
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ItemHeight = 13
      ParentFont = False
      TabOrder = 1
      Items.Strings = (
        '01'
        '02'
        '03'
        '04'
        '05'
        '06'
        '07'
        '08'
        '09'
        '10'
        '11'
        '12')
    end
  end
  object gbbx_1: TGroupBox
    Left = 344
    Top = 54
    Width = 333
    Height = 307
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clNavy
    Font.Height = -13
    Font.Name = #44404#47548#52404
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 2
    object Label1: TLabel
      Left = 40
      Top = 86
      Width = 30
      Height = 13
      Caption = #49548#49549
    end
    object Label2: TLabel
      Left = 40
      Top = 136
      Width = 30
      Height = 13
      Caption = #51649#51333
    end
    object Label3: TLabel
      Left = 40
      Top = 186
      Width = 30
      Height = 13
      Caption = #51649#44553
    end
    object Label5: TLabel
      Left = 184
      Top = 239
      Width = 8
      Height = 13
      Caption = '~'
    end
    object Label10: TLabel
      Left = 40
      Top = 239
      Width = 30
      Height = 13
      Caption = #44592#44036
    end
    object cbb_Dept: TComboBox
      Left = 80
      Top = 82
      Width = 213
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
      TabOrder = 5
      TabStop = False
      OnExit = cbb_DeptExit
      OnKeyPress = cbb_DeptKeyPress
    end
    object DBLCBox099: TDBLookupComboBox
      Left = 80
      Top = 82
      Width = 213
      Height = 21
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'CCD'
      ListField = 'CODNAME'
      ListSource = GADMCOS.DS099
      ParentFont = False
      TabOrder = 4
      OnEnter = DBLCBox099Enter
      OnKeyDown = DBLCBox099KeyDown
    end
    object DBLCBox005: TDBLookupComboBox
      Left = 80
      Top = 132
      Width = 213
      Height = 21
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'CCD'
      ListField = 'CODNAME'
      ListSource = GADMCOS.DS005
      ParentFont = False
      TabOrder = 0
      OnClick = DBLCBox005Click
      OnExit = DBLCBox005Click
      OnKeyDown = DBLCBox005KeyDown
    end
    object DBLCBox0507: TDBLookupComboBox
      Left = 80
      Top = 182
      Width = 213
      Height = 21
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'POSRK_CD'
      ListField = 'NM'
      ListSource = GADMCOS.DS0507
      ParentFont = False
      TabOrder = 1
      OnKeyDown = DBLCBox0507KeyDown
    end
    object DTP_from: TDateTimePicker
      Left = 80
      Top = 235
      Width = 94
      Height = 21
      Date = 36161.000000000000000000
      Time = 36161.000000000000000000
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      TabOrder = 2
    end
    object DTP_to: TDateTimePicker
      Left = 200
      Top = 235
      Width = 94
      Height = 21
      Date = 36280.000000000000000000
      Time = 36280.000000000000000000
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      TabOrder = 3
    end
  end
  object rg_1: TRadioGroup
    Left = 29
    Top = 54
    Width = 305
    Height = 307
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clNavy
    Font.Height = -13
    Font.Name = #44404#47548#52404
    Font.Style = [fsBold]
    Items.Strings = (
      #51204#45380#50900#52488#44284#44540#47924#48708#44368#54364
      #50900#48324#52488#44284#44540#47924#54788#54889
      #48512#49436#48324#54028#50629#44032#45812#51088#54788#54889
      #51068#51088#48324' '#53945#44540#51088#47308#54788#54889
      #50900#48324' '#53945#44540#51088#47308#54788#54889)
    ParentFont = False
    TabOrder = 0
    OnClick = rg_1Click
  end
  object Panel2: TPanel
    Left = 0
    Top = 0
    Width = 699
    Height = 41
    Align = alTop
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = #44404#47548#52404
    Font.Style = []
    ParentFont = False
    TabOrder = 1
    object bbt_close: TBitBtn
      Left = 216
      Top = 8
      Width = 90
      Height = 25
      Caption = #51333#47308'(&X)'
      TabOrder = 2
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
      Left = 112
      Top = 8
      Width = 90
      Height = 25
      Caption = #51064#49604'(&P)'
      TabOrder = 1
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
    object bbt_Preview: TBitBtn
      Tag = 1
      Left = 21
      Top = 8
      Width = 90
      Height = 25
      Caption = #48120#47532#48372#44592
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 0
      OnClick = bbt_printClick
      Glyph.Data = {
        6E040000424D6E04000000000000360000002800000013000000120000000100
        18000000000038040000CE0E0000C40E00000000000000000000BFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBF000000BFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF00000000
        7F7F000000BFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000007F7F7F7F00BFBF
        BFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBF000000007F7F7F7F00BFBFBFBFBFBFBFBFBF
        BFBFBF000000BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBF000000007F7F7F7F00BFBFBFBFBFBFBFBFBFBFBFBFBFBFBF00
        0000BFBFBFBFBFBFBFBFBFBFBFBF0000000000000000000000007F7F7FBFBFBF
        000000FFFFFF7F7F00BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000BFBF
        BFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBF0000000000007F7F0000
        0000BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBF
        000000BFBFBFFFFF00FFFFFFFFFFFFFFFFFFFFFF00000000000000BFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBF000000BFBFBFFF
        FF00FFFF00BFBFBF7F7F007F7F00FFFFFFFFFF000000007F7F7FBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBF000000FFFF00FFFF00FFFF
        00FFFF00FFFF00BFBFBF7F7F00FFFFFFBFBFBF000000BFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBF000000BFBFBF000000FFFF00FFFFFFFFFF00FFFF00
        FFFF00FFFF007F7F00FFFFFFBFBFBF000000BFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBF000000BFBFBF000000FFFF00FFFFFFFFFF00FFFF00FFFFFFFF
        FF00BFBFBFFFFFFFBFBFBF000000BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBF000000BFBFBFBFBFBFBFBFBFFFFF00FFFFFFFFFF00FFFF00FFFF00FFFF
        00FFFF00000000000000BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF00
        0000BFBFBF000000000000BFBFBFFFFF00FFFFFFFFFFFFFFFFFFFFFF00BFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000BFBF
        BFBFBFBF000000000000BFBFBFFFFF00FFFF00BFBFBFBFBFBF000000BFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBF
        BFBFBF000000BFBFBF000000000000000000000000BFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000}
    end
  end
  object Panel5: TPanel
    Left = 33
    Top = 51
    Width = 120
    Height = 19
    BevelOuter = bvNone
    Caption = #52636#47141#47932#44396#48516
    Color = clNavy
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clWhite
    Font.Height = -13
    Font.Name = #44404#47548#52404
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 3
  end
  object Panel1: TPanel
    Left = 357
    Top = 51
    Width = 120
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
    TabOrder = 4
  end
  object CDSet8420R: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'EP8420R'
    Left = 168
    Top = 280
    object CDSet8420RNM: TStringField
      FieldName = 'NM'
    end
    object CDSet8420RDEPT_CD: TStringField
      FieldName = 'DEPT_CD'
    end
    object CDSet8420RID: TStringField
      FieldName = 'ID'
    end
    object CDSet8420RDTE: TStringField
      FieldName = 'DTE'
      EditMask = '!0000-!90-90;0;_'
    end
    object CDSet8420ROT: TIntegerField
      FieldName = 'OT'
    end
    object CDSet8420RHOLI: TIntegerField
      FieldName = 'HOLI'
    end
    object CDSet8420RNGT: TIntegerField
      FieldName = 'NGT'
    end
    object CDSet8420RNNGT: TIntegerField
      FieldName = 'NNGT'
    end
    object CDSet8420RLu_DEPT_CD: TStringField
      FieldKind = fkLookup
      FieldName = 'Lu_DEPT_CD'
      LookupDataSet = GADMCOS.CDSet_dept
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'DEPT_CD'
      Lookup = True
    end
    object CDSet8420RTVAC: TIntegerField
      FieldName = 'TVAC'
    end
  end
  object DS8420R: TDataSource
    DataSet = CDSet8420R
    Left = 240
    Top = 280
  end
  object CDSet8430R: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'EP8430R'
    Left = 174
    Top = 333
    object CDSet8430RNM: TStringField
      FieldName = 'NM'
    end
    object CDSet8430RDEPT_CD: TStringField
      FieldName = 'DEPT_CD'
    end
    object CDSet8430RID: TStringField
      FieldName = 'ID'
    end
    object CDSet8430ROT: TIntegerField
      FieldName = 'OT'
    end
    object CDSet8430RHOLI: TIntegerField
      FieldName = 'HOLI'
    end
    object CDSet8430RLu_DEPT_CD: TStringField
      FieldKind = fkLookup
      FieldName = 'Lu_DEPT_CD'
      LookupDataSet = GADMCOS.CDSet_dept
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'DEPT_CD'
      Lookup = True
    end
    object CDSet8430RNGT: TIntegerField
      FieldName = 'NGT'
    end
    object CDSet8430RNNGT: TIntegerField
      FieldName = 'NNGT'
    end
    object CDSet8430RTVAC: TIntegerField
      FieldName = 'TVAC'
    end
  end
  object DS8430R: TDataSource
    DataSet = CDSet8430R
    Left = 246
    Top = 333
  end
  object CDSet8860R: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'EP8860R'
    Left = 176
    Top = 150
    object CDSet8860RMM: TStringField
      FieldName = 'MM'
    end
    object CDSet8860ROT: TIntegerField
      FieldName = 'OT'
    end
    object CDSet8860RHOLI: TIntegerField
      FieldName = 'HOLI'
    end
    object CDSet8860RNGT: TIntegerField
      FieldName = 'NGT'
    end
    object CDSet8860RNNGT: TIntegerField
      FieldName = 'NNGT'
    end
    object CDSet8860RTVAC: TIntegerField
      FieldName = 'TVAC'
    end
  end
  object DS8860R: TDataSource
    DataSet = CDSet8860R
    Left = 240
    Top = 150
  end
  object CDSet8910R: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'EP8910R'
    OnCalcFields = CDSet8910RCalcFields
    Left = 176
    Top = 210
    object CDSet8910RDEPT_CD: TStringField
      FieldName = 'DEPT_CD'
    end
    object CDSet8910RCa_TOTALCNT: TIntegerField
      FieldKind = fkCalculated
      FieldName = 'Ca_TOTALCNT'
      DisplayFormat = '#,###'
      Calculated = True
    end
    object CDSet8910RCa_REMAINCNT: TIntegerField
      FieldKind = fkCalculated
      FieldName = 'Ca_REMAINCNT'
      DisplayFormat = '#,###'
      Calculated = True
    end
    object CDSet8910RDEPT_NM: TStringField
      FieldName = 'DEPT_NM'
    end
    object CDSet8910RHYUNCNT: TIntegerField
      FieldName = 'HYUNCNT'
      DisplayFormat = '#,###'
    end
    object CDSet8910RUNFEECNT: TIntegerField
      FieldName = 'UNFEECNT'
      DisplayFormat = '#,###'
    end
    object CDSet8910RYNCNT: TIntegerField
      FieldName = 'YNCNT'
    end
    object CDSet8910RMCHT: TIntegerField
      FieldName = 'MCHT'
    end
    object CDSet8910RLCNT: TIntegerField
      FieldName = 'LCNT'
    end
  end
  object DS8910R: TDataSource
    Left = 239
    Top = 208
  end
  object CDSet1: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'EP1'
    AfterScroll = CDSet1AfterScroll
    Left = 523
    Top = 9
    object CDSet1DTE: TStringField
      DisplayLabel = #54028#50629#51068#51088
      FieldName = 'DTE'
      EditMask = '!9999-99-99;0; '
    end
  end
  object DS1: TDataSource
    DataSet = CDSet1
    Left = 621
    Top = 29
  end
  object CDSet8850R: TClientDataSet
    Aggregates = <>
    Params = <>
    ProviderName = 'EP8850R'
    Left = 168
    Top = 104
    object CDSet8850RLu_DEPT_CD: TStringField
      FieldKind = fkLookup
      FieldName = 'Lu_DEPT_CD'
      LookupDataSet = GADMCOS.CDSet_dept
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'DEPT_CD'
      Lookup = True
    end
    object CDSet8850RDEPT_CD: TStringField
      FieldName = 'DEPT_CD'
    end
    object CDSet8850ROT: TIntegerField
      FieldName = 'OT'
    end
    object CDSet8850RHOLI: TIntegerField
      FieldName = 'HOLI'
    end
    object CDSet8850RNGT: TIntegerField
      FieldName = 'NGT'
    end
    object CDSet8850RNNGT: TIntegerField
      FieldName = 'NNGT'
    end
    object CDSet8850ROT2: TIntegerField
      FieldName = 'OT2'
    end
    object CDSet8850RHOLI2: TIntegerField
      FieldName = 'HOLI2'
    end
    object CDSet8850RNGT2: TIntegerField
      FieldName = 'NGT2'
    end
    object CDSet8850RNNGT2: TIntegerField
      FieldName = 'NNGT2'
    end
  end
  object DS8850R: TDataSource
    DataSet = CDSet8850R
    Left = 240
    Top = 104
  end
end
