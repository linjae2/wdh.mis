object GA9520S: TGA9520S
  Left = 220
  Top = 103
  BorderStyle = bsSingle
  Caption = 'GA9520S '#48124#48169#50948#54788#54889#51064#49604
  ClientHeight = 581
  ClientWidth = 655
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
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object GB_7: TGroupBox
    Left = 289
    Top = 57
    Width = 366
    Height = 521
    Caption = '[ '#48124#48169#50948#45824#50896#44368#50977#54984#47144' '#49548#51665#53685#51648#49436' ('#50896#45236')]'
    TabOrder = 6
    Visible = False
    object Bevel2: TBevel
      Left = 9
      Top = 186
      Width = 348
      Height = 326
    end
    object Label29: TLabel
      Left = 18
      Top = 127
      Width = 75
      Height = 13
      Caption = #9632#49548#51665#51109#49548
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label32: TLabel
      Left = 58
      Top = 91
      Width = 14
      Height = 13
      Caption = #51068
    end
    object Label33: TLabel
      Left = 116
      Top = 91
      Width = 28
      Height = 13
      Caption = #49884#44036
    end
    object Label43: TLabel
      Left = 28
      Top = 201
      Width = 30
      Height = 13
      Caption = #49457#47749
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label44: TLabel
      Left = 188
      Top = 127
      Width = 75
      Height = 13
      Caption = #9632#53685#51648#51068#51088
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label30: TLabel
      Left = 18
      Top = 30
      Width = 75
      Height = 13
      Caption = #9632#49548#51665#44592#44036
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label31: TLabel
      Left = 180
      Top = 232
      Width = 49
      Height = 13
      Caption = 'Label31'
    end
    object Label34: TLabel
      Left = 159
      Top = 60
      Width = 42
      Height = 13
      Caption = #49884#48512#53552
    end
    object Label35: TLabel
      Left = 242
      Top = 60
      Width = 42
      Height = 13
      Caption = #49884#44620#51648
    end
    object Edit5: TEdit
      Left = 18
      Top = 149
      Width = 130
      Height = 21
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 0
    end
    object DTP7: TDateTimePicker
      Left = 21
      Top = 55
      Width = 94
      Height = 21
      Date = 38139.000000000000000000
      Time = 38139.000000000000000000
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 1
    end
    object sped11: TSpinEdit
      Left = 21
      Top = 86
      Width = 36
      Height = 22
      MaxValue = 24
      MinValue = 1
      TabOrder = 2
      Value = 1
    end
    object sped12: TSpinEdit
      Left = 77
      Top = 86
      Width = 36
      Height = 22
      MaxValue = 24
      MinValue = 1
      TabOrder = 3
      Value = 1
    end
    object DBEdit21: TDBEdit
      Tag = 1
      Left = 78
      Top = 196
      Width = 48
      Height = 21
      Color = 12582911
      DataField = 'ID'
      DataSource = DS4
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 5
      ParentFont = False
      TabOrder = 4
    end
    object BitBtn1: TBitBtn
      Tag = 1
      Left = 135
      Top = 196
      Width = 75
      Height = 25
      Caption = #49325#51228'(&D)'
      TabOrder = 5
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
    object DBGrid1: TDBGrid
      Left = 15
      Top = 227
      Width = 334
      Height = 277
      DataSource = DS5_1
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      Options = [dgEditing, dgAlwaysShowEditor, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
      ParentFont = False
      ReadOnly = True
      TabOrder = 6
      TitleFont.Charset = HANGEUL_CHARSET
      TitleFont.Color = clNavy
      TitleFont.Height = -13
      TitleFont.Name = #44404#47548#52404
      TitleFont.Style = [fsBold]
      Columns = <
        item
          Color = 15724527
          Expanded = False
          FieldName = 'ID'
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
          Color = 15724527
          Expanded = False
          FieldName = 'NM'
          Title.Alignment = taCenter
          Title.Caption = #49457#47749
          Title.Font.Charset = HANGEUL_CHARSET
          Title.Font.Color = clNavy
          Title.Font.Height = -12
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = [fsBold]
          Width = 71
          Visible = True
        end
        item
          Color = 15724527
          Expanded = False
          FieldName = 'Ca_DEPT_CD'
          Title.Alignment = taCenter
          Title.Font.Charset = HANGEUL_CHARSET
          Title.Font.Color = clNavy
          Title.Font.Height = -12
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = [fsBold]
          Width = 161
          Visible = True
        end>
    end
    object DTP8: TDateTimePicker
      Left = 190
      Top = 149
      Width = 94
      Height = 21
      Date = 38139.000000000000000000
      Time = 38139.000000000000000000
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 7
    end
    object sped9: TSpinEdit
      Left = 120
      Top = 55
      Width = 39
      Height = 22
      MaxValue = 24
      MinValue = 1
      TabOrder = 8
      Value = 13
    end
    object sped10: TSpinEdit
      Left = 201
      Top = 55
      Width = 40
      Height = 22
      MaxValue = 24
      MinValue = 1
      TabOrder = 9
      Value = 18
    end
    object DBEdit2: TEdit
      Left = 59
      Top = 196
      Width = 71
      Height = 21
      ImeMode = imSHanguel
      ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
      TabOrder = 10
      OnKeyPress = DBEdit2KeyPress
    end
  end
  object GB_4: TGroupBox
    Left = 289
    Top = 58
    Width = 364
    Height = 521
    Caption = '[ '#48124#48169#50948#45824#50896#44368#50977#54984#47144' '#49548#51665#53685#51648#49436' ]'
    TabOrder = 5
    Visible = False
    object Label3: TLabel
      Left = 14
      Top = 192
      Width = 75
      Height = 13
      Caption = #9632#49548#51665#51109#49548
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label7: TLabel
      Left = 152
      Top = 219
      Width = 56
      Height = 13
      Caption = '('#50864#52380#49884')'
    end
    object Label9: TLabel
      Left = 33
      Top = 51
      Width = 56
      Height = 13
      Caption = #49548#51665#44592#44036
    end
    object Label10: TLabel
      Left = 231
      Top = 51
      Width = 42
      Height = 13
      Caption = #49884#48512#53552
    end
    object Label11: TLabel
      Left = 314
      Top = 51
      Width = 42
      Height = 13
      Caption = #49884#44620#51648
    end
    object Label13: TLabel
      Left = 33
      Top = 78
      Width = 42
      Height = 13
      Caption = #50864#52380#49884
    end
    object Label14: TLabel
      Left = 231
      Top = 78
      Width = 42
      Height = 13
      Caption = #49884#48512#53552
    end
    object Label15: TLabel
      Left = 314
      Top = 78
      Width = 42
      Height = 13
      Caption = #49884#44620#51648
    end
    object Label19: TLabel
      Left = 33
      Top = 135
      Width = 56
      Height = 13
      Caption = #49548#51665#44592#44036
    end
    object Label20: TLabel
      Left = 231
      Top = 135
      Width = 42
      Height = 13
      Caption = #49884#48512#53552
    end
    object Label21: TLabel
      Left = 314
      Top = 135
      Width = 42
      Height = 13
      Caption = #49884#44620#51648
    end
    object Label22: TLabel
      Left = 33
      Top = 162
      Width = 42
      Height = 13
      Caption = #50864#52380#49884
    end
    object Label23: TLabel
      Left = 231
      Top = 162
      Width = 42
      Height = 13
      Caption = #49884#48512#53552
    end
    object Label24: TLabel
      Left = 314
      Top = 162
      Width = 42
      Height = 13
      Caption = #49884#44620#51648
    end
    object Label2: TLabel
      Left = 24
      Top = 287
      Width = 30
      Height = 13
      Caption = #49457#47749
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label28: TLabel
      Left = 14
      Top = 245
      Width = 75
      Height = 13
      Caption = #9632#53685#51648#51068#51088
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Bevel1: TBevel
      Left = 8
      Top = 272
      Width = 348
      Height = 242
    end
    object Edit3: TEdit
      Left = 13
      Top = 214
      Width = 130
      Height = 21
      ImeMode = imSHanguel
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 0
    end
    object Edit4: TEdit
      Left = 211
      Top = 214
      Width = 130
      Height = 21
      ImeMode = imSHanguel
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 1
    end
    object DTP2: TDateTimePicker
      Left = 92
      Top = 46
      Width = 94
      Height = 21
      Date = 38139.000000000000000000
      Time = 38139.000000000000000000
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 2
    end
    object sped1: TSpinEdit
      Left = 194
      Top = 46
      Width = 36
      Height = 22
      MaxValue = 24
      MinValue = 1
      TabOrder = 3
      Value = 1
    end
    object sped2: TSpinEdit
      Left = 275
      Top = 46
      Width = 36
      Height = 22
      MaxValue = 24
      MinValue = 1
      TabOrder = 4
      Value = 1
    end
    object DTP3: TDateTimePicker
      Left = 92
      Top = 73
      Width = 94
      Height = 21
      Date = 38139.000000000000000000
      Time = 38139.000000000000000000
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 5
    end
    object sped3: TSpinEdit
      Left = 194
      Top = 73
      Width = 36
      Height = 22
      MaxValue = 24
      MinValue = 1
      TabOrder = 6
      Value = 1
    end
    object sped4: TSpinEdit
      Left = 275
      Top = 73
      Width = 36
      Height = 22
      MaxValue = 24
      MinValue = 1
      TabOrder = 7
      Value = 1
    end
    object DTP4: TDateTimePicker
      Left = 92
      Top = 130
      Width = 94
      Height = 21
      Date = 38139.000000000000000000
      Time = 38139.000000000000000000
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 8
    end
    object sped5: TSpinEdit
      Left = 194
      Top = 130
      Width = 36
      Height = 22
      MaxValue = 24
      MinValue = 1
      TabOrder = 9
      Value = 1
    end
    object sped6: TSpinEdit
      Left = 275
      Top = 130
      Width = 36
      Height = 22
      MaxValue = 24
      MinValue = 1
      TabOrder = 10
      Value = 1
    end
    object DTP5: TDateTimePicker
      Left = 92
      Top = 157
      Width = 94
      Height = 21
      Date = 38139.000000000000000000
      Time = 38139.000000000000000000
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 11
    end
    object sped7: TSpinEdit
      Left = 194
      Top = 157
      Width = 36
      Height = 22
      MaxValue = 24
      MinValue = 1
      TabOrder = 12
      Value = 1
    end
    object sped8: TSpinEdit
      Left = 275
      Top = 157
      Width = 36
      Height = 22
      MaxValue = 24
      MinValue = 1
      TabOrder = 13
      Value = 1
    end
    object rdbtn1: TRadioButton
      Left = 9
      Top = 23
      Width = 82
      Height = 17
      Caption = #44592#48376#44368#50977
      Checked = True
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 14
      TabStop = True
    end
    object rdbtn2: TRadioButton
      Left = 9
      Top = 106
      Width = 82
      Height = 17
      Caption = #48372#52649#44368#50977
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 15
    end
    object DBEdit3: TDBEdit
      Left = 56
      Top = 282
      Width = 48
      Height = 21
      Color = 12582911
      DataField = 'ID'
      DataSource = DS4
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 5
      ParentFont = False
      TabOrder = 16
    end
    object bbt_delete: TBitBtn
      Tag = 1
      Left = 134
      Top = 281
      Width = 80
      Height = 25
      Caption = #49325#51228'(&D)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 17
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
    object DBGrid2: TDBGrid
      Left = 14
      Top = 313
      Width = 334
      Height = 193
      DataSource = DS5_1
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      Options = [dgEditing, dgAlwaysShowEditor, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
      ParentFont = False
      ReadOnly = True
      TabOrder = 18
      TitleFont.Charset = HANGEUL_CHARSET
      TitleFont.Color = clNavy
      TitleFont.Height = -13
      TitleFont.Name = #44404#47548#52404
      TitleFont.Style = [fsBold]
      Columns = <
        item
          Color = 15724527
          Expanded = False
          FieldName = 'ID'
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
          Color = 15724527
          Expanded = False
          FieldName = 'NM'
          Title.Alignment = taCenter
          Title.Caption = #49457#47749
          Title.Font.Charset = HANGEUL_CHARSET
          Title.Font.Color = clNavy
          Title.Font.Height = -12
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = [fsBold]
          Width = 71
          Visible = True
        end
        item
          Color = 15724527
          Expanded = False
          FieldName = 'Ca_DEPT_CD'
          Title.Alignment = taCenter
          Title.Font.Charset = HANGEUL_CHARSET
          Title.Font.Color = clNavy
          Title.Font.Height = -12
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = [fsBold]
          Width = 161
          Visible = True
        end>
    end
    object CHK1: TCheckBox
      Left = 14
      Top = 48
      Width = 15
      Height = 17
      TabOrder = 19
    end
    object CHK2: TCheckBox
      Left = 14
      Top = 72
      Width = 15
      Height = 17
      Caption = 'CHK2'
      TabOrder = 20
    end
    object CHK3: TCheckBox
      Left = 14
      Top = 133
      Width = 15
      Height = 17
      Caption = 'CHK3'
      TabOrder = 21
    end
    object CHK4: TCheckBox
      Left = 14
      Top = 159
      Width = 15
      Height = 17
      Caption = 'CheckBox2'
      TabOrder = 22
    end
    object DTP6: TDateTimePicker
      Left = 92
      Top = 241
      Width = 94
      Height = 21
      Date = 38139.000000000000000000
      Time = 38139.000000000000000000
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 23
    end
    object DBEdit1: TEdit
      Left = 55
      Top = 282
      Width = 70
      Height = 21
      ImeMode = imSHanguel
      ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
      TabOrder = 24
      OnKeyPress = DBEdit1KeyPress
    end
  end
  object GB_6: TGroupBox
    Left = 288
    Top = 170
    Width = 361
    Height = 124
    Caption = '[ '#48124#48169#50948#48512#49436#48324#47749#49464#49436' '#52636#47141#49692' '#49440#53469' ]'
    TabOrder = 3
    Visible = False
    object Label18: TLabel
      Left = 16
      Top = 92
      Width = 126
      Height = 13
      Caption = #49692#51004#47196' '#52636#47141#54633#45768#45796'.'
    end
    object Label25: TLabel
      Left = 261
      Top = 64
      Width = 14
      Height = 13
      Caption = #65291
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clRed
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label26: TLabel
      Left = 90
      Top = 64
      Width = 14
      Height = 13
      Caption = #65291
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clRed
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label27: TLabel
      Left = 176
      Top = 64
      Width = 14
      Height = 13
      Caption = #65291
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clRed
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object cbx_Jobtype_Cd: TCheckBox
      Left = 86
      Top = 35
      Width = 54
      Height = 17
      Hint = 'JOBTYPE_CD'
      Caption = #51649' '#51333
      TabOrder = 0
      OnClick = cbx_Dept_cdClick
    end
    object cbx_Nm: TCheckBox
      Left = 208
      Top = 35
      Width = 60
      Height = 17
      Hint = 'NM'
      Caption = #49457' '#47749
      TabOrder = 1
      OnClick = cbx_Dept_cdClick
    end
    object cbx_Id: TCheckBox
      Left = 270
      Top = 35
      Width = 75
      Height = 17
      Hint = 'ID'
      Caption = #44060#51064#48264#54840
      TabOrder = 2
      OnClick = cbx_Dept_cdClick
    end
    object pn_Seq1: TPanel
      Left = 19
      Top = 61
      Width = 70
      Height = 21
      BevelInner = bvLowered
      BevelOuter = bvNone
      Color = clBlack
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clYellow
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 3
    end
    object pn_Seq3: TPanel
      Left = 190
      Top = 61
      Width = 70
      Height = 21
      BevelInner = bvLowered
      BevelOuter = bvNone
      Color = clBlack
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clYellow
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 4
    end
    object cbx_Dept_cd: TCheckBox
      Left = 19
      Top = 35
      Width = 60
      Height = 17
      Hint = 'DEPT_CD'
      Caption = #48512#49436#47749
      TabOrder = 5
      OnClick = cbx_Dept_cdClick
    end
    object cbx_Posrk_cd: TCheckBox
      Left = 148
      Top = 35
      Width = 54
      Height = 17
      Hint = 'POSRK_CD'
      Caption = #51649' '#44553
      TabOrder = 6
      OnClick = cbx_Dept_cdClick
    end
    object pn_Seq4: TPanel
      Left = 277
      Top = 61
      Width = 70
      Height = 21
      BevelInner = bvLowered
      BevelOuter = bvNone
      Color = clBlack
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clYellow
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 7
    end
    object pn_Seq2: TPanel
      Left = 105
      Top = 61
      Width = 70
      Height = 21
      BevelInner = bvLowered
      BevelOuter = bvNone
      Color = clBlack
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clYellow
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 8
    end
  end
  object GB_3: TGroupBox
    Left = 309
    Top = 73
    Width = 308
    Height = 317
    Caption = '[ '#48124#48169#50948#45824#50896#54200#49457#53685#48372#49436' ]'
    TabOrder = 2
    Visible = False
    object Label4: TLabel
      Left = 21
      Top = 23
      Width = 140
      Height = 13
      Caption = #48516#47448#44592#54840' '#48143' '#47928#49436#48264#54840
    end
    object Label5: TLabel
      Left = 21
      Top = 68
      Width = 42
      Height = 13
      Caption = #49688'  '#49888
    end
    object Label85: TLabel
      Left = 21
      Top = 225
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
      Left = 24
      Top = 198
      Width = 54
      Height = 13
      Caption = #49457'   '#47749
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label84: TLabel
      Left = 21
      Top = 250
      Width = 90
      Height = 13
      Caption = #51452#48124#46321#47197#48264#54840
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label16: TLabel
      Left = 21
      Top = 278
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
    object Label6: TLabel
      Left = 21
      Top = 170
      Width = 56
      Height = 13
      Caption = #52636#47141#51068#51088
    end
    object Label8: TLabel
      Left = 21
      Top = 144
      Width = 56
      Height = 13
      Caption = #51060#46041#49345#54889
    end
    object Label12: TLabel
      Left = 21
      Top = 116
      Width = 56
      Height = 13
      Caption = #54984#47144#49345#54889
    end
    object Edit1: TEdit
      Left = 20
      Top = 42
      Width = 243
      Height = 21
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 0
      Text = #48169#54840'150-'
    end
    object Edit2: TEdit
      Left = 20
      Top = 84
      Width = 243
      Height = 21
      ImeMode = imSHanguel
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 1
    end
    object dbed_SSN: TDBEdit
      Left = 118
      Top = 246
      Width = 113
      Height = 21
      TabStop = False
      Color = clSilver
      DataField = 'SSN'
      DataSource = DSnm
      ImeName = #54620#44397#50612'('#54620#44544')'
      ReadOnly = True
      TabOrder = 2
    end
    object dbed_DEPT_CD: TDBEdit
      Left = 118
      Top = 274
      Width = 161
      Height = 21
      TabStop = False
      Color = clSilver
      DataField = 'Lu_DEPT_CD'
      DataSource = DSnm
      ImeName = #54620#44397#50612'('#54620#44544')'
      ReadOnly = True
      TabOrder = 3
    end
    object DTP1: TDateTimePicker
      Left = 118
      Top = 166
      Width = 97
      Height = 21
      Date = 38139.607781712960000000
      Time = 38139.607781712960000000
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 4
    end
    object RadioButton1: TRadioButton
      Left = 115
      Top = 114
      Width = 53
      Height = 17
      Caption = #52280#49437
      Checked = True
      TabOrder = 5
      TabStop = True
    end
    object RadioButton2: TRadioButton
      Left = 183
      Top = 114
      Width = 62
      Height = 17
      Caption = #48520#52280#49437
      TabOrder = 6
    end
    object ComboBox1: TComboBox
      Left = 118
      Top = 139
      Width = 129
      Height = 21
      Style = csDropDownList
      ImeName = #54620#44397#50612'('#54620#44544')'
      ItemHeight = 13
      TabOrder = 7
      OnKeyDown = ComboBox1KeyDown
      Items.Strings = (
        #53748#51649
        #48372#46972#47588#51204#52636)
    end
    object dbed_ID: TDBEdit
      Left = 118
      Top = 220
      Width = 57
      Height = 21
      Color = clSilver
      DataField = 'ID'
      DataSource = DSnm
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 5
      ReadOnly = True
      TabOrder = 8
    end
    object dbed_NM: TDBEdit
      Left = 118
      Top = 193
      Width = 113
      Height = 21
      TabStop = False
      DataField = 'NM'
      DataSource = DSnm
      ImeMode = imSHanguel
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 9
      OnKeyPress = dbed_NMKeyPress
    end
  end
  object GB_2: TGroupBox
    Left = 313
    Top = 170
    Width = 308
    Height = 105
    Caption = '[ '#48124#48169#50948#45824#50896#50672#47749#48512' '#51312#54924#51312#44148' ]'
    TabOrder = 4
    Visible = False
    object Label1: TLabel
      Left = 81
      Top = 52
      Width = 28
      Height = 13
      Caption = #45380#52264
    end
    object CBoxYear: TComboBox
      Left = 134
      Top = 47
      Width = 99
      Height = 21
      Style = csDropDownList
      ImeName = #54620#44397#50612'('#54620#44544')'
      ItemHeight = 13
      TabOrder = 0
      Items.Strings = (
        #51204#52404
        '1'#45380#52264
        '2'#45380#52264
        '3'#45380#52264
        '4'#45380#52264
        '5'#45380#52264
        '6'#45380#52264
        '7'#45380#52264
        '8'#45380#52264
        '9'#45380#52264#51060#49345)
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 0
    Width = 655
    Height = 41
    Align = alTop
    TabOrder = 0
    object bbt_close: TBitBtn
      Left = 202
      Top = 8
      Width = 90
      Height = 25
      Caption = #51333#47308'(&X)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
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
    object bbt_Preview: TBitBtn
      Tag = 1
      Left = 22
      Top = 8
      Width = 90
      Height = 25
      Caption = #48120#47532#48372#44592
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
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
      NumGlyphs = 2
    end
    object bbt_print: TBitBtn
      Tag = 2
      Left = 112
      Top = 8
      Width = 90
      Height = 25
      Caption = #51064#49604'(&P)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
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
  end
  object rg_1: TRadioGroup
    Left = 0
    Top = 146
    Width = 289
    Height = 337
    Caption = '[ '#51064#49604#47932#49440#53469' ]'
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clNavy
    Font.Height = -13
    Font.Name = #44404#47548#52404
    Font.Style = [fsBold]
    Items.Strings = (
      #48124#48169#50948#45824#54200#49457#54788#54889
      #48124#48169#50948#45824#50896#50672#47749#48512
      #48124#48169#50948#45824#50896#54200#49457#53685#48372#49436
      #48124#48169#50948#45824#50896#44368#50977#54984#47144#49548#51665#53685#51648#49436
      #48124#48169#50948#45824#50896#44368#50977#54984#47144#49548#51665#53685#51648#49436'('#50896#45236')'
      #48124#48169#50948#48512#45824#54200#49457#54364
      #48124#48169#50948#47749#49464#49436)
    ParentFont = False
    TabOrder = 1
    OnClick = rg_1Click
  end
  object pl_Wait2: TPanel
    Left = 208
    Top = 194
    Width = 253
    Height = 56
    BevelInner = bvLowered
    BevelWidth = 2
    Color = 8421631
    TabOrder = 7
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
  object DS1: TDataSource
    DataSet = CDSet1
    Left = 160
    Top = 155
  end
  object DS2: TDataSource
    DataSet = CDSet2
    Left = 160
    Top = 215
  end
  object DS3: TDataSource
    DataSet = CDSet3
    Left = 160
    Top = 275
  end
  object DS4: TDataSource
    DataSet = CDSet4
    Left = 162
    Top = 333
  end
  object DS5: TDataSource
    DataSet = CDSet5
    Left = 160
    Top = 381
  end
  object DS6: TDataSource
    DataSet = CDSet6
    Left = 160
    Top = 437
  end
  object DSnm: TDataSource
    DataSet = CDSetnm
    Left = 584
    Top = 10
  end
  object DS5_1: TDataSource
    DataSet = CDSet5_1
    Left = 556
    Top = 232
  end
  object CDSet1: TADOQuery
    Connection = GADMCOS.ADOConn
    CursorType = ctStatic
    OnCalcFields = CDSet1CalcFields
    Parameters = <>
    SQL.Strings = (
      'SELECT'
      '    ISNULL(A.TOTALCNT,0) '#9'TOTALCNT,'
      '    ISNULL(B.APPCNT,0)'#9#9'  APPCNT,'
      '    ISNULL(C.NOAPPCNT,0)'#9' NOAPCNT,'
      '    ISNULL(D.DTE01,0)'#9#9'   DTE01,'
      '    ISNULL(D.DTE02,0) '#9'   DTE02,'
      '    ISNULL(D.DTE03,0)'#9#9'   DTE03,'
      '    ISNULL(D.DTE04,0)'#9#9'   DTE04,'
      '    ISNULL(D.DTE05,0)'#9#9'   DTE05,'
      '    ISNULL(D.YEARCNT,0)'#9'  YEARCNT,'
      '    ISNULL(E.CHEMCNT,0)'#9'  CHEMCNT'
      'FROM'
      '('
      #9'SELECT'
      '  '#9#9'COUNT(ID) TOTALCNT'
      #9'FROM GAMILSET'
      #9'WHERE MIN_IN_DTE IS NOT NULL'
      #9'AND MIN_OUT_DTE IS NULL'
      ''
      ') A,'
      '('
      #9'SELECT'
      '  '#9#9'COUNT(ID) APPCNT'
      #9'FROM GAMILSET'
      #9'WHERE MIN_IN_DTE IS NOT NULL'
      #9'AND MIN_OUT_DTE IS NULL'
      #9'AND MIN_APP_YN = '#39'Y'#39
      ') B,'
      '('
      #9'SELECT'
      '  '#9#9'COUNT(ID) NOAPPCNT'
      #9'FROM GAMILSET'
      #9'WHERE MIN_IN_DTE IS NOT NULL'
      #9'AND MIN_OUT_DTE IS NULL'
      #9'AND MIN_APP_YN <> '#39'Y'#39
      ') C,'
      '('
      #9'SELECT'
      '        ISNULL(SUM(CASE MIN_YR WHEN 1 THEN 1 END), 0)'#9'DTE01,'
      '        ISNULL(SUM(CASE MIN_YR WHEN 2 THEN 1 END), 0)'#9'DTE02,'
      '        ISNULL(SUM(CASE MIN_YR WHEN 3 THEN 1 END), 0)'#9'DTE03,'
      '        ISNULL(SUM(CASE MIN_YR WHEN 4 THEN 1 END), 0)'#9'DTE04,'
      '        ISNULL(SUM(CASE MIN_YR WHEN 5 THEN 1 END), 0)'#9'DTE05,'
      '        COUNT(ID) YEARCNT'
      #9'FROM'
      '  '#9'GAMILSET'
      #9'WHERE MIN_IN_DTE IS NOT NULL'
      #9'AND MIN_OUT_DTE IS NULL'
      #9'AND MIN_CHEM_YN <> '#39'Y'#39
      #9'AND MIN_YR IS NOT NULL'
      ') D,'
      '('
      #9'SELECT'
      #9'    COUNT(ID) CHEMCNT'
      #9'FROM GAMILSET'
      #9'WHERE MIN_IN_DTE IS NOT NULL'
      #9'AND MIN_OUT_DTE IS NULL'
      #9'AND MIN_CHEM_YN = '#39'Y'#39
      ') E')
    Left = 208
    Top = 157
    object CDSet1TOTALCNT: TIntegerField
      FieldName = 'TOTALCNT'
    end
    object CDSet1APPCNT: TIntegerField
      FieldName = 'APPCNT'
    end
    object CDSet1NOAPCNT: TIntegerField
      FieldName = 'NOAPCNT'
    end
    object CDSet1DTE01: TIntegerField
      FieldName = 'DTE01'
    end
    object CDSet1DTE02: TIntegerField
      FieldName = 'DTE02'
    end
    object CDSet1DTE03: TIntegerField
      FieldName = 'DTE03'
    end
    object CDSet1DTE04: TIntegerField
      FieldName = 'DTE04'
    end
    object CDSet1DTE05: TIntegerField
      FieldName = 'DTE05'
    end
    object CDSet1YEARCNT: TIntegerField
      FieldName = 'YEARCNT'
    end
    object CDSet1CHEMCNT: TIntegerField
      FieldName = 'CHEMCNT'
    end
    object CDSet1Ca_DTE06: TIntegerField
      FieldKind = fkCalculated
      FieldName = 'Ca_DTE06'
      Calculated = True
    end
  end
  object CDSetnm: TADOQuery
    Connection = GADMCOS.ADOConn
    CursorType = ctStatic
    OnCalcFields = CDSetnmCalcFields
    Parameters = <
      item
        Name = 'IN_ID'
        Size = -1
        Value = Null
      end>
    SQL.Strings = (
      'SELECT * FROM GAINSAMT'
      'WHERE ID = :IN_ID')
    Left = 545
    Top = 9
    object CDSetnmLu_JOBTYPE_CD: TStringField
      FieldKind = fkLookup
      FieldName = 'Lu_JOBTYPE_CD'
      LookupDataSet = GADMCOS.CDSet005
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'JOBTYPE_CD'
      Lookup = True
    end
    object CDSetnmLu_POSRK_CD: TStringField
      FieldKind = fkLookup
      FieldName = 'Lu_POSRK_CD'
      LookupDataSet = GADMCOS.CDSet007
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'POSRK_CD'
      Lookup = True
    end
    object CDSetnmLu_JOB_CD: TStringField
      FieldKind = fkLookup
      FieldName = 'Lu_JOB_CD'
      LookupDataSet = GADMCOS.CDSet009
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'JOB_CD'
      Lookup = True
    end
    object CDSetnmID: TStringField
      FieldName = 'ID'
    end
    object CDSetnmNM: TStringField
      FieldName = 'NM'
    end
    object CDSetnmENG_NM: TStringField
      FieldName = 'ENG_NM'
    end
    object CDSetnmHANMUN_NM: TStringField
      FieldName = 'HANMUN_NM'
    end
    object CDSetnmSSN: TStringField
      FieldName = 'SSN'
      EditMask = '999999-9999999;0;_'
    end
    object CDSetnmBRTH: TStringField
      FieldName = 'BRTH'
    end
    object CDSetnmSEX_CLS: TStringField
      FieldName = 'SEX_CLS'
    end
    object CDSetnmJOBTYPE_CD: TStringField
      FieldName = 'JOBTYPE_CD'
    end
    object CDSetnmPOSRK_CD: TStringField
      FieldName = 'POSRK_CD'
    end
    object CDSetnmPYSTEP: TStringField
      FieldName = 'PYSTEP'
    end
    object CDSetnmDUTY_CD1: TStringField
      FieldName = 'DUTY_CD1'
    end
    object CDSetnmPOS_DTE1: TStringField
      FieldName = 'POS_DTE1'
    end
    object CDSetnmDUTY_CD2: TStringField
      FieldName = 'DUTY_CD2'
    end
    object CDSetnmPOS_DTE2: TStringField
      FieldName = 'POS_DTE2'
    end
    object CDSetnmDUTY_CD3: TStringField
      FieldName = 'DUTY_CD3'
    end
    object CDSetnmPOS_DTE3: TStringField
      FieldName = 'POS_DTE3'
    end
    object CDSetnmDUTY_CD4: TStringField
      FieldName = 'DUTY_CD4'
    end
    object CDSetnmPOS_DTE4: TStringField
      FieldName = 'POS_DTE4'
    end
    object CDSetnmDUTY_CD5: TStringField
      FieldName = 'DUTY_CD5'
    end
    object CDSetnmPOS_DTE5: TStringField
      FieldName = 'POS_DTE5'
    end
    object CDSetnmJOB_CD: TStringField
      FieldName = 'JOB_CD'
    end
    object CDSetnmBRANCH_CD: TStringField
      FieldName = 'BRANCH_CD'
    end
    object CDSetnmCOST_UNT_CD: TStringField
      FieldName = 'COST_UNT_CD'
    end
    object CDSetnmENTR_CLS_CD: TStringField
      FieldName = 'ENTR_CLS_CD'
    end
    object CDSetnmPYSTEP_DTE: TStringField
      FieldName = 'PYSTEP_DTE'
      EditMask = '9999-99;0;_'
    end
    object CDSetnmIN_DTE: TStringField
      FieldName = 'IN_DTE'
      EditMask = '9999-99-99;0;_'
    end
    object CDSetnmBLN_DTE: TStringField
      FieldName = 'BLN_DTE'
      EditMask = '9999-99-99;0;_'
    end
    object CDSetnmPOSRK_DTE: TStringField
      FieldName = 'POSRK_DTE'
      EditMask = '9999-99-99;0;_'
    end
    object CDSetnmBOHUN_CD: TStringField
      FieldName = 'BOHUN_CD'
    end
    object CDSetnmBOHUN_NO: TStringField
      FieldName = 'BOHUN_NO'
    end
    object CDSetnmHDC_CD: TStringField
      FieldName = 'HDC_CD'
    end
    object CDSetnmHDC_TYPE: TStringField
      FieldName = 'HDC_TYPE'
    end
    object CDSetnmRET_DTE: TStringField
      FieldName = 'RET_DTE'
      EditMask = '9999-99-99;0;_'
    end
    object CDSetnmADDR1_CD: TStringField
      FieldName = 'ADDR1_CD'
    end
    object CDSetnmHOUSE_HNM: TStringField
      FieldName = 'HOUSE_HNM'
    end
    object CDSetnmRELA_HCD: TStringField
      FieldName = 'RELA_HCD'
    end
    object CDSetnmHOUSEH_NAM: TStringField
      FieldName = 'HOUSEH_NAM'
    end
    object CDSetnmBONKWAN: TStringField
      FieldName = 'BONKWAN'
    end
    object CDSetnmRLIGN_NM: TStringField
      FieldName = 'RLIGN_NM'
    end
    object CDSetnmHOBBY_CD: TStringField
      FieldName = 'HOBBY_CD'
    end
    object CDSetnmHOUSING_YN: TStringField
      FieldName = 'HOUSING_YN'
    end
    object CDSetnmMRY: TStringField
      FieldName = 'MRY'
    end
    object CDSetnmABO: TStringField
      FieldName = 'ABO'
    end
    object CDSetnmADDR: TStringField
      FieldName = 'ADDR'
      Size = 100
    end
    object CDSetnmADDR_ZIP: TStringField
      FieldName = 'ADDR_ZIP'
      EditMask = '999-999;0;_'
    end
    object CDSetnmHOUSE_TEL: TStringField
      FieldName = 'HOUSE_TEL'
    end
    object CDSetnmDEPT_CD: TStringField
      FieldName = 'DEPT_CD'
    end
    object CDSetnmPA_DUTY_YN: TStringField
      FieldName = 'PA_DUTY_YN'
    end
    object CDSetnmPA_PLACE_CD: TStringField
      FieldName = 'PA_PLACE_CD'
    end
    object CDSetnmPA_FROM: TStringField
      FieldName = 'PA_FROM'
      EditMask = '9999-99-99;0;_'
    end
    object CDSetnmPA_TO: TStringField
      FieldName = 'PA_TO'
      EditMask = '9999-99-99;0;_'
    end
    object CDSetnmSUSPN_YN: TStringField
      FieldName = 'SUSPN_YN'
    end
    object CDSetnmSUSPN_FROM: TStringField
      FieldName = 'SUSPN_FROM'
      EditMask = '9999-99-99;0;_'
    end
    object CDSetnmSUSPN_TO: TStringField
      FieldName = 'SUSPN_TO'
      EditMask = '9999-99-99;0;_'
    end
    object CDSetnmPPTIME_FROM: TStringField
      FieldName = 'PPTIME_FROM'
      EditMask = '9999-99-99;0;_'
    end
    object CDSetnmPPTIME_TO: TStringField
      FieldName = 'PPTIME_TO'
      EditMask = '9999-99-99;0;_'
    end
    object CDSetnmINTEL: TStringField
      FieldName = 'INTEL'
    end
    object CDSetnmPAGER_NO: TStringField
      FieldName = 'PAGER_NO'
    end
    object CDSetnmHPHONE_NO: TStringField
      FieldName = 'HPHONE_NO'
    end
    object CDSetnmADDR2: TStringField
      FieldName = 'ADDR2'
    end
    object CDSetnmPREV_ID: TStringField
      FieldName = 'PREV_ID'
    end
    object CDSetnmUNION_YN: TStringField
      FieldName = 'UNION_YN'
    end
    object CDSetnmLICNO: TStringField
      FieldName = 'LICNO'
    end
    object CDSetnmREGIT_NO: TStringField
      FieldName = 'REGIT_NO'
    end
    object CDSetnmEMAIL_ADDR: TStringField
      FieldName = 'EMAIL_ADDR'
    end
    object CDSetnmBOHUN_ORG: TStringField
      FieldName = 'BOHUN_ORG'
    end
    object CDSetnmJIK_CD: TStringField
      FieldName = 'JIK_CD'
    end
    object CDSetnmLu_ADDR_ZIP: TStringField
      DisplayWidth = 100
      FieldKind = fkLookup
      FieldName = 'Lu_ADDR_ZIP'
      LookupDataSet = GADMCOS.CDSetZIP
      LookupKeyFields = 'ZIPCODE'
      LookupResultField = 'ZIPNM'
      KeyFields = 'ADDR_ZIP'
      Size = 100
      Lookup = True
    end
    object CDSetnmLu_DEPT_CD: TStringField
      FieldKind = fkLookup
      FieldName = 'Lu_DEPT_CD'
      LookupDataSet = GADMCOS.CDSet099
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'DEPT_CD'
      Size = 50
      Lookup = True
    end
    object CDSetnmCa_ZIPCODE: TStringField
      FieldKind = fkCalculated
      FieldName = 'Ca_ZIPCODE'
      Size = 200
      Calculated = True
    end
  end
  object CDSet5_1: TADOQuery
    Connection = GADMCOS.ADOConn
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    OnCalcFields = CDSet5_1CalcFields
    Parameters = <
      item
        Name = 'IN_ID'
        Size = -1
        Value = Null
      end>
    SQL.Strings = (
      'SELECT '
      '    A.*,'
      '    B.ADDR_ZIP'#9#9'    ADDR_ZIP,'
      '    B.ADDR'#9#9'    ADDR,'
      '    B.NM'#9#9#9'    NM,'
      '    B.SSN'#9#9'    SSN,'
      '    B.DEPT_CD'#9#9'    DEPT_CD'
      'FROM GAMILSET A, GAINSAMT B'
      'WHERE A.ID = B.ID'
      'AND A.ID = :IN_ID'
      'AND A.MIN_IN_DTE IS NOT NULL'
      'AND A.MIN_OUT_DTE IS NULL'
      'ORDER BY B.NM')
    Left = 601
    Top = 233
    object CDSet5_1Ca_DEPT_CD: TStringField
      DisplayLabel = #48512#49436#47749
      FieldKind = fkLookup
      FieldName = 'Ca_DEPT_CD'
      LookupDataSet = GADMCOS.CDSet099
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'DEPT_CD'
      Size = 100
      Lookup = True
    end
    object CDSet5_1Lu_ADDR_ZIP: TStringField
      FieldKind = fkLookup
      FieldName = 'Lu_ADDR_ZIP'
      LookupDataSet = GADMCOS.CDSetZIP
      LookupKeyFields = 'ZIPCODE'
      LookupResultField = 'ZIPNM'
      KeyFields = 'ADDR_ZIP'
      Size = 100
      Lookup = True
    end
    object CDSet5_1Ca_ADDR_ZIP: TStringField
      FieldKind = fkCalculated
      FieldName = 'Ca_ADDR_ZIP'
      Size = 200
      Calculated = True
    end
    object CDSet5_1ID: TStringField
      FieldName = 'ID'
      Size = 5
    end
    object CDSet5_1NM: TStringField
      FieldName = 'NM'
      Size = 10
    end
    object CDSet5_1SSN: TStringField
      FieldName = 'SSN'
      Size = 13
    end
    object CDSet5_1DEPT_CD: TStringField
      FieldName = 'DEPT_CD'
      Size = 10
    end
    object CDSet5_1ADDR_ZIP: TStringField
      FieldName = 'ADDR_ZIP'
      Size = 6
    end
    object CDSet5_1ADDR: TStringField
      FieldName = 'ADDR'
      Size = 50
    end
  end
  object CDSet4: TADOQuery
    Connection = GADMCOS.ADOConn
    OnCalcFields = CDSet4CalcFields
    Parameters = <
      item
        Name = 'IN_ID'
        Size = -1
        Value = Null
      end>
    SQL.Strings = (
      'SELECT '
      '    A.ID'#9#9#9'    ID,'#9'                /*'#44060#51064#48264#54840'*/'
      '    A.MILSERVE_SDTE'#9#9'MILSERVE_SDTE,'#9#9'/*'#48373#47924#44592#44036'from*/'
      '    A.MILSERVE_EDTE'#9#9'MILSERVE_EDTE,'#9#9'/*'#48373#47924#44592#44036'to*/'
      '    A.MIL_CLS_CD'#9#9'MIL_CLS_CD,'#9#9'    /*'#44400#48324#53076#46300'*/'
      '    A.MIL_OJT_CD'#9#9'MIL_OJT_CD,'#9#9'    /*'#48337#44284#51452#53945#44592#53076#46300'*/'
      '    A.RK_CD'#9#9#9'    RK_CD,'#9#9'        /*'#44228#44553#53076#46300'*/'
      '    A.MIL_NO'#9#9'    MIL_NO,'#9#9'        /*'#44400#48264'*/'
      '    A.MILDIS_CLS_CD'#9#9'MILDIS_CLS_CD,'#9#9'/*'#51228#45824#44396#48516#53076#46300'*/'
      '    A.MIL_NO_CD'#9#9'    MIL_NO_CD,'#9#9'    /*'#48337#50669#48120#54596#49324#50976#53076#46300'*/'
      '    A.SRVCECLS_CD'#9#9'SRVCECLS_CD,'#9#9'/*'#50669#51333#53076#46300'*/'
      '    A.EXEMP_GRD'#9#9'    EXEMP_GRD,'#9#9'    /*'#47732#51228#46321#44553'*/'
      '    A.EXEMP_DTE'#9#9'    EXEMP_DTE,'#9#9'    /*'#47732#51228#51068#51088'*/'
      '    A.VET_CLS'#9#9'    VET_CLS,'#9#9'    /*'#50696#48708#44400#46041#50896#44396#48516'*/'
      '    A.CALL_UNT_NM'#9#9'CALL_UNT_NM,'#9#9'/*'#46041#50896#49548#51665#48512#45824#47749'*/'
      '    A.MIL_DIS_UNT'#9#9'MIL_DIS_UNT,'#9#9'/*'#51204#50669#49884#48512#45824#47749'*/'
      '    A.MIL_DIS_ORD'#9#9'MIL_DIS_ORD,'#9#9'/*'#51204#50669#47749#47161#44540#44144'*/'
      '    A.MIL_DIS_DUTY'#9#9'MIL_DIS_DUTY,'#9#9'/*'#51204#50669#49884#48373#47924#51649#52293'*/'
      '    A.MIN_JOB_CD'#9#9'MIN_JOB_CD,'#9#9'    /*'#48124#48169#50948#46041#50896#51064#47141#50857#51649#51333#53076#46300'*/'
      '    A.MIN_UNIT_CD'#9#9'MIN_UNIT_CD,'#9#9'/*'#48124#48169#50948#48512#45824#54200#49457#53076#46300'*/'
      '    A.MIN_APP_YN'#9#9'MIN_APP_YN,'#9#9'    /*'#48124#48169#50948#51648#50896#50668#48512'*/'
      '    A.MIN_CHEM_YN'#9#9'MIN_CHEM_YN,'#9#9'/*'#48124#48169#50948#54868#49373#48169#50668#48512'*/'
      '    A.DTL_DEPT_NM'#9#9'DTL_DEPT_NM,'#9#9'/*'#49345#49464#48512#49436#47749'*/'
      '    A.DONG_CD'#9#9'    DONG_CD,'#9#9'    /*'#51452#49548#54665#51221#46041#53076#46300'*/'
      '    A.APP_JOBTYPE_CD'#9'APP_JOBTYPE_CD,'#9#9'/*'#51088#50896#51649#51333#53076#46300'*/'
      '    A.APP_LIC_CD'#9#9'APP_LIC_CD,'#9#9'    /*'#51088#50896#51088#44201#47732#54728#53076#46300'*/'
      '    A.APP_LIC_ORG'#9#9'APP_LIC_ORG,'#9#9'/*'#51088#50896#51088#44201#47732#54728#48156#54665#44592#44288'*/'
      '    A.APP_LIC_YR'#9#9'APP_LIC_YR,'#9#9'    /*'#51088#50896#51088#44201#47732#54728#52712#46301#45380#46020'*/'
      '    A.VET_IN_DTE'#9#9'VET_IN_DTE,'#9#9'    /*'#50696#48708#44400#51204#51077#51068#51088'*/'
      '    A.VET_OUT_DTE'#9#9'VET_OUT_DTE,'#9#9'/*'#50696#48708#44400#51204#52636#51068#51088'*/'
      '    A.MIN_NEW_DTE'#9#9'MIN_NEW_DTE,'#9#9'/*'#48124#48169#50948#49888#44508#54200#49457#51068#51088'*/'
      '    A.MIN_IN_DTE'#9#9'MIN_IN_DTE,'#9#9'    /*'#48124#48169#50948#51204#51077#51068#51088'*/'
      '    A.MIN_OUT_DTE'#9#9'MIN_OUT_DTE,'#9#9'/*'#48124#48169#50948#51204#52636#51068#51088'*/'
      '    A.CALL_MAN_IDTE'#9#9'CALL_MAN_IDTE,'#9#9'/*'#46041#50896#51064#47141#51204#51077#51068#51088'*/'
      '    A.CALL_MAN_ODTE'#9#9'CALL_MAN_ODTE,'
      '    A.TEL'#9#9#9'    TEL,'
      '    A.APP_LIC_NO'#9#9'APP_LIC_NO,'
      '    A.FLAG'#9#9#9'    FLAG,'
      '    B.ADDR_ZIP'#9#9'    ADDR_ZIP,'
      '    B.ADDR'#9#9#9'    ADDR,'
      '    B.NM'#9#9#9'    NM,'
      '    B.SSN'#9#9#9'    SSN,'
      '    B.DEPT_CD'#9#9'    DEPT_CD'
      'FROM GAMILSET A, GAINSAMT B'
      'WHERE A.ID = B.ID'
      'AND A.ID = :IN_ID'
      'AND A.MIN_IN_DTE IS NOT NULL'
      'AND A.MIN_OUT_DTE IS NULL'
      'ORDER BY B.NM')
    Left = 200
    Top = 335
    object CDSet4ID: TStringField
      FieldName = 'ID'
    end
    object CDSet4MILSERVE_SDTE: TStringField
      FieldName = 'MILSERVE_SDTE'
    end
    object CDSet4MILSERVE_EDTE: TStringField
      FieldName = 'MILSERVE_EDTE'
    end
    object CDSet4MIL_CLS_CD: TStringField
      FieldName = 'MIL_CLS_CD'
    end
    object CDSet4MIL_OJT_CD: TStringField
      FieldName = 'MIL_OJT_CD'
    end
    object CDSet4RK_CD: TStringField
      FieldName = 'RK_CD'
    end
    object CDSet4MIL_NO: TStringField
      FieldName = 'MIL_NO'
    end
    object CDSet4MILDIS_CLS_CD: TStringField
      FieldName = 'MILDIS_CLS_CD'
    end
    object CDSet4MIL_NO_CD: TStringField
      FieldName = 'MIL_NO_CD'
    end
    object CDSet4SRVCECLS_CD: TStringField
      FieldName = 'SRVCECLS_CD'
    end
    object CDSet4EXEMP_GRD: TStringField
      FieldName = 'EXEMP_GRD'
    end
    object CDSet4EXEMP_DTE: TStringField
      FieldName = 'EXEMP_DTE'
    end
    object CDSet4VET_CLS: TStringField
      FieldName = 'VET_CLS'
    end
    object CDSet4CALL_UNT_NM: TStringField
      FieldName = 'CALL_UNT_NM'
      Size = 100
    end
    object CDSet4MIL_DIS_UNT: TStringField
      FieldName = 'MIL_DIS_UNT'
      Size = 50
    end
    object CDSet4MIL_DIS_ORD: TStringField
      FieldName = 'MIL_DIS_ORD'
    end
    object CDSet4MIL_DIS_DUTY: TStringField
      FieldName = 'MIL_DIS_DUTY'
      Size = 50
    end
    object CDSet4MIN_JOB_CD: TStringField
      FieldName = 'MIN_JOB_CD'
    end
    object CDSet4MIN_UNIT_CD: TStringField
      FieldName = 'MIN_UNIT_CD'
    end
    object CDSet4MIN_APP_YN: TStringField
      FieldName = 'MIN_APP_YN'
    end
    object CDSet4MIN_CHEM_YN: TStringField
      FieldName = 'MIN_CHEM_YN'
    end
    object CDSet4DTL_DEPT_NM: TStringField
      FieldName = 'DTL_DEPT_NM'
      Size = 50
    end
    object CDSet4DONG_CD: TStringField
      FieldName = 'DONG_CD'
    end
    object CDSet4APP_JOBTYPE_CD: TStringField
      FieldName = 'APP_JOBTYPE_CD'
    end
    object CDSet4APP_LIC_CD: TStringField
      FieldName = 'APP_LIC_CD'
    end
    object CDSet4APP_LIC_ORG: TStringField
      FieldName = 'APP_LIC_ORG'
    end
    object CDSet4APP_LIC_YR: TStringField
      FieldName = 'APP_LIC_YR'
    end
    object CDSet4VET_IN_DTE: TStringField
      FieldName = 'VET_IN_DTE'
    end
    object CDSet4VET_OUT_DTE: TStringField
      FieldName = 'VET_OUT_DTE'
    end
    object CDSet4MIN_NEW_DTE: TStringField
      FieldName = 'MIN_NEW_DTE'
    end
    object CDSet4MIN_IN_DTE: TStringField
      FieldName = 'MIN_IN_DTE'
    end
    object CDSet4MIN_OUT_DTE: TStringField
      FieldName = 'MIN_OUT_DTE'
    end
    object CDSet4CALL_MAN_IDTE: TStringField
      FieldName = 'CALL_MAN_IDTE'
    end
    object CDSet4CALL_MAN_ODTE: TStringField
      FieldName = 'CALL_MAN_ODTE'
    end
    object CDSet4TEL: TStringField
      FieldName = 'TEL'
    end
    object CDSet4APP_LIC_NO: TStringField
      FieldName = 'APP_LIC_NO'
      Size = 50
    end
    object CDSet4FLAG: TStringField
      FieldName = 'FLAG'
    end
    object CDSet4ADDR_ZIP: TStringField
      FieldName = 'ADDR_ZIP'
    end
    object CDSet4ADDR: TStringField
      FieldName = 'ADDR'
      Size = 100
    end
    object CDSet4NM: TStringField
      FieldName = 'NM'
    end
    object CDSet4SSN: TStringField
      FieldName = 'SSN'
      EditMask = '000000-0000000;0; '
    end
    object CDSet4DEPT_CD: TStringField
      FieldName = 'DEPT_CD'
    end
    object CDSet4Ca_ADDR_ZIP: TStringField
      FieldKind = fkCalculated
      FieldName = 'Ca_ADDR_ZIP'
      Size = 200
      Calculated = True
    end
    object CDSet4Lu_ADDR_ZIP: TStringField
      FieldKind = fkLookup
      FieldName = 'Lu_ADDR_ZIP'
      LookupDataSet = GADMCOS.CDSetZIP
      LookupKeyFields = 'ZIPCODE'
      LookupResultField = 'ZIPNM'
      KeyFields = 'ADDR_ZIP'
      Size = 200
      Lookup = True
    end
    object CDSet4Lu_DEPT_CD: TStringField
      FieldKind = fkLookup
      FieldName = 'Lu_DEPT_CD'
      LookupDataSet = GADMCOS.CDSet099
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'DEPT_CD'
      Size = 50
      Lookup = True
    end
  end
  object CDSet2: TADOQuery
    Connection = GADMCOS.ADOConn
    CursorType = ctStatic
    BeforeClose = CDSet2BeforeClose
    OnCalcFields = CDSet2CalcFields
    Parameters = <>
    SQL.Strings = (
      'SELECT'
      '   A.*,'
      '   B.ADDR_ZIP      ADDR_ZIP,'
      '   B.ADDR   '#9#9#9'    ADDR,'
      '   B.NM      '#9#9#9'   NM,'
      '   B.SSN'#9#9'    '#9'    SSN,'
      '   B.DEPT_CD       DEPT_CD'
      'FROM GAMILSET A, GAINSAMT B'
      'WHERE A.ID = B.ID')
    Left = 208
    Top = 216
    object CDSet2ID: TStringField
      FieldName = 'ID'
    end
    object CDSet2MILSERVE_SDTE: TStringField
      FieldName = 'MILSERVE_SDTE'
    end
    object CDSet2MILSERVE_EDTE: TStringField
      FieldName = 'MILSERVE_EDTE'
    end
    object CDSet2MIL_CLS_CD: TStringField
      FieldName = 'MIL_CLS_CD'
    end
    object CDSet2MIL_OJT_CD: TStringField
      FieldName = 'MIL_OJT_CD'
    end
    object CDSet2RK_CD: TStringField
      FieldName = 'RK_CD'
    end
    object CDSet2MIL_NO: TStringField
      FieldName = 'MIL_NO'
    end
    object CDSet2MILDIS_CLS_CD: TStringField
      FieldName = 'MILDIS_CLS_CD'
    end
    object CDSet2MIL_NO_CD: TStringField
      FieldName = 'MIL_NO_CD'
    end
    object CDSet2SRVCECLS_CD: TStringField
      FieldName = 'SRVCECLS_CD'
    end
    object CDSet2EXEMP_GRD: TStringField
      FieldName = 'EXEMP_GRD'
    end
    object CDSet2EXEMP_DTE: TStringField
      FieldName = 'EXEMP_DTE'
    end
    object CDSet2VET_CLS: TStringField
      FieldName = 'VET_CLS'
    end
    object CDSet2CALL_UNT_NM: TStringField
      FieldName = 'CALL_UNT_NM'
    end
    object CDSet2MIL_DIS_UNT: TStringField
      FieldName = 'MIL_DIS_UNT'
    end
    object CDSet2MIL_DIS_ORD: TStringField
      FieldName = 'MIL_DIS_ORD'
    end
    object CDSet2MIL_DIS_DUTY: TStringField
      FieldName = 'MIL_DIS_DUTY'
    end
    object CDSet2MIN_JOB_CD: TStringField
      FieldName = 'MIN_JOB_CD'
    end
    object CDSet2MIN_UNIT_CD: TStringField
      FieldName = 'MIN_UNIT_CD'
    end
    object CDSet2MIN_APP_YN: TStringField
      FieldName = 'MIN_APP_YN'
    end
    object CDSet2MIN_CHEM_YN: TStringField
      FieldName = 'MIN_CHEM_YN'
    end
    object CDSet2DTL_DEPT_NM: TStringField
      FieldName = 'DTL_DEPT_NM'
    end
    object CDSet2DONG_CD: TStringField
      FieldName = 'DONG_CD'
    end
    object CDSet2APP_JOBTYPE_CD: TStringField
      FieldName = 'APP_JOBTYPE_CD'
    end
    object CDSet2APP_LIC_CD: TStringField
      FieldName = 'APP_LIC_CD'
    end
    object CDSet2APP_LIC_ORG: TStringField
      FieldName = 'APP_LIC_ORG'
    end
    object CDSet2APP_LIC_YR: TStringField
      FieldName = 'APP_LIC_YR'
    end
    object CDSet2VET_IN_DTE: TStringField
      FieldName = 'VET_IN_DTE'
    end
    object CDSet2VET_OUT_DTE: TStringField
      FieldName = 'VET_OUT_DTE'
    end
    object CDSet2MIN_NEW_DTE: TStringField
      FieldName = 'MIN_NEW_DTE'
      EditMask = '!9999-99-99;0; '
    end
    object CDSet2MIN_IN_DTE: TStringField
      FieldName = 'MIN_IN_DTE'
      EditMask = '!9999-99-99;0; '
    end
    object CDSet2MIN_OUT_DTE: TStringField
      FieldName = 'MIN_OUT_DTE'
      EditMask = '!9999-99-99;0; '
    end
    object CDSet2CALL_MAN_IDTE: TStringField
      FieldName = 'CALL_MAN_IDTE'
    end
    object CDSet2CALL_MAN_ODTE: TStringField
      FieldName = 'CALL_MAN_ODTE'
    end
    object CDSet2TEL: TStringField
      FieldName = 'TEL'
    end
    object CDSet2APP_LIC_NO: TStringField
      FieldName = 'APP_LIC_NO'
    end
    object CDSet2FLAG: TStringField
      FieldName = 'FLAG'
    end
    object CDSet2ADDR_ZIP: TStringField
      FieldName = 'ADDR_ZIP'
    end
    object CDSet2ADDR: TStringField
      FieldName = 'ADDR'
      Size = 100
    end
    object CDSet2Lu_ADDR_ZIP: TStringField
      FieldKind = fkLookup
      FieldName = 'Lu_ADDR_ZIP'
      LookupDataSet = GADMCOS.CDSetZIP
      LookupKeyFields = 'ZIPCODE'
      LookupResultField = 'ZIPNM'
      KeyFields = 'ADDR_ZIP'
      Size = 100
      Lookup = True
    end
    object CDSet2Ca_ADDR_ZIP: TStringField
      FieldKind = fkCalculated
      FieldName = 'Ca_ADDR_ZIP'
      Size = 150
      Calculated = True
    end
    object CDSet2Lu_MIN_UNIT_CD: TStringField
      FieldKind = fkLookup
      FieldName = 'Lu_MIN_UNIT_CD'
      LookupDataSet = GADMCOS.CDSet036
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'MIN_UNIT_CD'
      Size = 50
      Lookup = True
    end
    object CDSet2NM: TStringField
      FieldName = 'NM'
    end
    object CDSet2SSN: TStringField
      FieldName = 'SSN'
      EditMask = '000000-0000000;0; '
    end
    object CDSet2DEPT_CD: TStringField
      FieldName = 'DEPT_CD'
    end
    object CDSet2Lu_DEPT_CD: TStringField
      FieldKind = fkLookup
      FieldName = 'Lu_DEPT_CD'
      LookupDataSet = GADMCOS.CDSet099
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'DEPT_CD'
      Size = 50
      Lookup = True
    end
    object CDSet2Ca_NO: TIntegerField
      FieldKind = fkCalculated
      FieldName = 'Ca_NO'
      Calculated = True
    end
    object CDSet2MIN_YR: TIntegerField
      FieldName = 'MIN_YR'
    end
  end
  object CDSet3: TADOQuery
    Connection = GADMCOS.ADOConn
    CursorType = ctStatic
    Parameters = <
      item
        Name = 'IN_ID'
        Size = -1
        Value = Null
      end>
    SQL.Strings = (
      'SELECT * FROM GAMILSET'
      'WHERE ID = :IN_ID')
    Left = 208
    Top = 274
    object CDSet3ID: TStringField
      FieldName = 'ID'
    end
    object CDSet3MILSERVE_SDTE: TStringField
      FieldName = 'MILSERVE_SDTE'
    end
    object CDSet3MILSERVE_EDTE: TStringField
      FieldName = 'MILSERVE_EDTE'
    end
    object CDSet3MIL_CLS_CD: TStringField
      FieldName = 'MIL_CLS_CD'
    end
    object CDSet3MIL_OJT_CD: TStringField
      FieldName = 'MIL_OJT_CD'
    end
    object CDSet3RK_CD: TStringField
      FieldName = 'RK_CD'
    end
    object CDSet3MIL_NO: TStringField
      FieldName = 'MIL_NO'
    end
    object CDSet3MILDIS_CLS_CD: TStringField
      FieldName = 'MILDIS_CLS_CD'
    end
    object CDSet3MIL_NO_CD: TStringField
      FieldName = 'MIL_NO_CD'
    end
    object CDSet3SRVCECLS_CD: TStringField
      FieldName = 'SRVCECLS_CD'
    end
    object CDSet3EXEMP_GRD: TStringField
      FieldName = 'EXEMP_GRD'
    end
    object CDSet3EXEMP_DTE: TStringField
      FieldName = 'EXEMP_DTE'
    end
    object CDSet3VET_CLS: TStringField
      FieldName = 'VET_CLS'
    end
    object CDSet3CALL_UNT_NM: TStringField
      FieldName = 'CALL_UNT_NM'
    end
    object CDSet3MIL_DIS_UNT: TStringField
      FieldName = 'MIL_DIS_UNT'
    end
    object CDSet3MIL_DIS_ORD: TStringField
      FieldName = 'MIL_DIS_ORD'
    end
    object CDSet3MIL_DIS_DUTY: TStringField
      FieldName = 'MIL_DIS_DUTY'
    end
    object CDSet3MIN_JOB_CD: TStringField
      FieldName = 'MIN_JOB_CD'
    end
    object CDSet3MIN_UNIT_CD: TStringField
      FieldName = 'MIN_UNIT_CD'
    end
    object CDSet3MIN_APP_YN: TStringField
      FieldName = 'MIN_APP_YN'
    end
    object CDSet3MIN_CHEM_YN: TStringField
      FieldName = 'MIN_CHEM_YN'
    end
    object CDSet3DTL_DEPT_NM: TStringField
      FieldName = 'DTL_DEPT_NM'
    end
    object CDSet3DONG_CD: TStringField
      FieldName = 'DONG_CD'
    end
    object CDSet3APP_JOBTYPE_CD: TStringField
      FieldName = 'APP_JOBTYPE_CD'
    end
    object CDSet3APP_LIC_CD: TStringField
      FieldName = 'APP_LIC_CD'
    end
    object CDSet3APP_LIC_ORG: TStringField
      FieldName = 'APP_LIC_ORG'
    end
    object CDSet3APP_LIC_YR: TStringField
      FieldName = 'APP_LIC_YR'
    end
    object CDSet3VET_IN_DTE: TStringField
      FieldName = 'VET_IN_DTE'
    end
    object CDSet3VET_OUT_DTE: TStringField
      FieldName = 'VET_OUT_DTE'
    end
    object CDSet3MIN_NEW_DTE: TStringField
      FieldName = 'MIN_NEW_DTE'
    end
    object CDSet3MIN_IN_DTE: TStringField
      FieldName = 'MIN_IN_DTE'
    end
    object CDSet3MIN_OUT_DTE: TStringField
      FieldName = 'MIN_OUT_DTE'
    end
    object CDSet3CALL_MAN_IDTE: TStringField
      FieldName = 'CALL_MAN_IDTE'
    end
    object CDSet3CALL_MAN_ODTE: TStringField
      FieldName = 'CALL_MAN_ODTE'
    end
    object CDSet3TEL: TStringField
      FieldName = 'TEL'
    end
    object CDSet3APP_LIC_NO: TStringField
      FieldName = 'APP_LIC_NO'
    end
    object CDSet3APP_CLS: TStringField
      FieldName = 'APP_CLS'
    end
    object CDSet3FLAG: TStringField
      FieldName = 'FLAG'
    end
    object CDSet3MIN_YR: TIntegerField
      FieldName = 'MIN_YR'
    end
    object CDSet3EDIT_ID: TStringField
      FieldName = 'EDIT_ID'
    end
  end
  object CDSet5: TADOQuery
    Connection = GADMCOS.ADOConn
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT'
      '    A.*,    '
      '    B.ADDR_ZIP'#9#9'ADDR_ZIP,'
      '    B.ADDR'#9#9#9'ADDR,'
      '    B.NM'#9#9#9'NM,'
      '    B.SSN'#9#9#9'SSN,'
      '    B.DEPT_CD'#9#9'DEPT_CD'
      'FROM GAMILSET A, GAINSAMT B'
      'WHERE A.ID = B.ID'
      'AND A.MIN_IN_DTE IS NOT NULL'
      'AND A.MIN_OUT_DTE IS NULL'
      'ORDER BY B.NM')
    Left = 208
    Top = 384
    object CDSet5ID: TStringField
      FieldName = 'ID'
    end
    object CDSet5MILSERVE_SDTE: TStringField
      FieldName = 'MILSERVE_SDTE'
    end
    object CDSet5MILSERVE_EDTE: TStringField
      FieldName = 'MILSERVE_EDTE'
    end
    object CDSet5MIL_CLS_CD: TStringField
      FieldName = 'MIL_CLS_CD'
    end
    object CDSet5MIL_OJT_CD: TStringField
      FieldName = 'MIL_OJT_CD'
    end
    object CDSet5RK_CD: TStringField
      FieldName = 'RK_CD'
    end
    object CDSet5MIL_NO: TStringField
      FieldName = 'MIL_NO'
    end
    object CDSet5MILDIS_CLS_CD: TStringField
      FieldName = 'MILDIS_CLS_CD'
    end
    object CDSet5MIL_NO_CD: TStringField
      FieldName = 'MIL_NO_CD'
    end
    object CDSet5SRVCECLS_CD: TStringField
      FieldName = 'SRVCECLS_CD'
    end
    object CDSet5EXEMP_GRD: TStringField
      FieldName = 'EXEMP_GRD'
    end
    object CDSet5EXEMP_DTE: TStringField
      FieldName = 'EXEMP_DTE'
    end
    object CDSet5VET_CLS: TStringField
      FieldName = 'VET_CLS'
    end
    object CDSet5CALL_UNT_NM: TStringField
      FieldName = 'CALL_UNT_NM'
    end
    object CDSet5MIL_DIS_UNT: TStringField
      FieldName = 'MIL_DIS_UNT'
    end
    object CDSet5MIL_DIS_ORD: TStringField
      FieldName = 'MIL_DIS_ORD'
    end
    object CDSet5MIL_DIS_DUTY: TStringField
      FieldName = 'MIL_DIS_DUTY'
    end
    object CDSet5MIN_JOB_CD: TStringField
      FieldName = 'MIN_JOB_CD'
    end
    object CDSet5MIN_UNIT_CD: TStringField
      FieldName = 'MIN_UNIT_CD'
    end
    object CDSet5MIN_APP_YN: TStringField
      FieldName = 'MIN_APP_YN'
    end
    object CDSet5MIN_CHEM_YN: TStringField
      FieldName = 'MIN_CHEM_YN'
    end
    object CDSet5DTL_DEPT_NM: TStringField
      FieldName = 'DTL_DEPT_NM'
    end
    object CDSet5DONG_CD: TStringField
      FieldName = 'DONG_CD'
    end
    object CDSet5APP_JOBTYPE_CD: TStringField
      FieldName = 'APP_JOBTYPE_CD'
    end
    object CDSet5APP_LIC_CD: TStringField
      FieldName = 'APP_LIC_CD'
    end
    object CDSet5APP_LIC_ORG: TStringField
      FieldName = 'APP_LIC_ORG'
    end
    object CDSet5APP_LIC_YR: TStringField
      FieldName = 'APP_LIC_YR'
    end
    object CDSet5VET_IN_DTE: TStringField
      FieldName = 'VET_IN_DTE'
    end
    object CDSet5VET_OUT_DTE: TStringField
      FieldName = 'VET_OUT_DTE'
    end
    object CDSet5MIN_NEW_DTE: TStringField
      FieldName = 'MIN_NEW_DTE'
    end
    object CDSet5MIN_IN_DTE: TStringField
      FieldName = 'MIN_IN_DTE'
    end
    object CDSet5MIN_OUT_DTE: TStringField
      FieldName = 'MIN_OUT_DTE'
    end
    object CDSet5CALL_MAN_IDTE: TStringField
      FieldName = 'CALL_MAN_IDTE'
    end
    object CDSet5CALL_MAN_ODTE: TStringField
      FieldName = 'CALL_MAN_ODTE'
    end
    object CDSet5TEL: TStringField
      FieldName = 'TEL'
    end
    object CDSet5APP_LIC_NO: TStringField
      FieldName = 'APP_LIC_NO'
    end
    object CDSet5FLAG: TStringField
      FieldName = 'FLAG'
    end
    object CDSet5ADDR_ZIP: TStringField
      FieldName = 'ADDR_ZIP'
    end
    object CDSet5ADDR: TStringField
      FieldName = 'ADDR'
      Size = 100
    end
    object CDSet5NM: TStringField
      FieldName = 'NM'
    end
    object CDSet5SSN: TStringField
      FieldName = 'SSN'
    end
    object CDSet5DEPT_CD: TStringField
      FieldName = 'DEPT_CD'
    end
    object CDSet5Lu_MIN_UNIT_CD: TStringField
      FieldKind = fkLookup
      FieldName = 'Lu_MIN_UNIT_CD'
      LookupDataSet = GADMCOS.CDSet036
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'MIN_UNIT_CD'
      Size = 50
      Lookup = True
    end
  end
  object CDSet6: TADOQuery
    Connection = GADMCOS.ADOConn
    OnCalcFields = CDSet6CalcFields
    Parameters = <>
    Left = 208
    Top = 440
    object CDSet6ID: TStringField
      FieldName = 'ID'
    end
    object CDSet6MILSERVE_SDTE: TStringField
      FieldName = 'MILSERVE_SDTE'
    end
    object CDSet6MILSERVE_EDTE: TStringField
      FieldName = 'MILSERVE_EDTE'
    end
    object CDSet6MIL_CLS_CD: TStringField
      FieldName = 'MIL_CLS_CD'
    end
    object CDSet6MIL_OJT_CD: TStringField
      FieldName = 'MIL_OJT_CD'
    end
    object CDSet6RK_CD: TStringField
      FieldName = 'RK_CD'
    end
    object CDSet6MIL_NO: TStringField
      FieldName = 'MIL_NO'
    end
    object CDSet6MILDIS_CLS_CD: TStringField
      FieldName = 'MILDIS_CLS_CD'
    end
    object CDSet6MIL_NO_CD: TStringField
      FieldName = 'MIL_NO_CD'
    end
    object CDSet6SRVCECLS_CD: TStringField
      FieldName = 'SRVCECLS_CD'
    end
    object CDSet6EXEMP_GRD: TStringField
      FieldName = 'EXEMP_GRD'
    end
    object CDSet6EXEMP_DTE: TStringField
      FieldName = 'EXEMP_DTE'
    end
    object CDSet6VET_CLS: TStringField
      FieldName = 'VET_CLS'
    end
    object CDSet6CALL_UNT_NM: TStringField
      FieldName = 'CALL_UNT_NM'
    end
    object CDSet6MIL_DIS_UNT: TStringField
      FieldName = 'MIL_DIS_UNT'
    end
    object CDSet6MIL_DIS_ORD: TStringField
      FieldName = 'MIL_DIS_ORD'
    end
    object CDSet6MIL_DIS_DUTY: TStringField
      FieldName = 'MIL_DIS_DUTY'
    end
    object CDSet6MIN_JOB_CD: TStringField
      FieldName = 'MIN_JOB_CD'
    end
    object CDSet6MIN_UNIT_CD: TStringField
      FieldName = 'MIN_UNIT_CD'
    end
    object CDSet6MIN_APP_YN: TStringField
      FieldName = 'MIN_APP_YN'
    end
    object CDSet6MIN_CHEM_YN: TStringField
      FieldName = 'MIN_CHEM_YN'
    end
    object CDSet6DTL_DEPT_NM: TStringField
      FieldName = 'DTL_DEPT_NM'
    end
    object CDSet6DONG_CD: TStringField
      FieldName = 'DONG_CD'
    end
    object CDSet6APP_JOBTYPE_CD: TStringField
      FieldName = 'APP_JOBTYPE_CD'
    end
    object CDSet6APP_LIC_CD: TStringField
      FieldName = 'APP_LIC_CD'
    end
    object CDSet6APP_LIC_ORG: TStringField
      FieldName = 'APP_LIC_ORG'
    end
    object CDSet6APP_LIC_YR: TStringField
      FieldName = 'APP_LIC_YR'
    end
    object CDSet6VET_IN_DTE: TStringField
      FieldName = 'VET_IN_DTE'
    end
    object CDSet6VET_OUT_DTE: TStringField
      FieldName = 'VET_OUT_DTE'
    end
    object CDSet6MIN_NEW_DTE: TStringField
      FieldName = 'MIN_NEW_DTE'
    end
    object CDSet6MIN_IN_DTE: TStringField
      FieldName = 'MIN_IN_DTE'
    end
    object CDSet6MIN_OUT_DTE: TStringField
      FieldName = 'MIN_OUT_DTE'
    end
    object CDSet6CALL_MAN_IDTE: TStringField
      FieldName = 'CALL_MAN_IDTE'
    end
    object CDSet6CALL_MAN_ODTE: TStringField
      FieldName = 'CALL_MAN_ODTE'
    end
    object CDSet6TEL: TStringField
      FieldName = 'TEL'
    end
    object CDSet6APP_LIC_NO: TStringField
      FieldName = 'APP_LIC_NO'
    end
    object CDSet6FLAG: TStringField
      FieldName = 'FLAG'
    end
    object CDSet6ADDR_ZIP: TStringField
      FieldName = 'ADDR_ZIP'
    end
    object CDSet6ADDR: TStringField
      FieldName = 'ADDR'
      Size = 100
    end
    object CDSet6NM: TStringField
      FieldName = 'NM'
    end
    object CDSet6SSN: TStringField
      FieldName = 'SSN'
    end
    object CDSet6DEPT_CD: TStringField
      FieldName = 'DEPT_CD'
    end
    object CDSet6Lu_MIN_UNIT_CD: TStringField
      FieldKind = fkLookup
      FieldName = 'Lu_MIN_UNIT_CD'
      LookupDataSet = GADMCOS.CDSet036
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'MIN_UNIT_CD'
      Size = 50
      Lookup = True
    end
    object CDSet6Lu_ADDR_ZIP: TStringField
      FieldKind = fkLookup
      FieldName = 'Lu_ADDR_ZIP'
      LookupDataSet = GADMCOS.CDSetZIP
      LookupKeyFields = 'ZIPCODE'
      LookupResultField = 'ZIPNM'
      KeyFields = 'ADDR_ZIP'
      Size = 100
      Lookup = True
    end
    object CDSet6Lu_DEPT_CD: TStringField
      FieldKind = fkLookup
      FieldName = 'Lu_DEPT_CD'
      LookupDataSet = GADMCOS.CDSet099
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'DEPT_CD'
      Size = 50
      Lookup = True
    end
    object CDSet6Ca_ADDR_ZIP: TStringField
      FieldKind = fkCalculated
      FieldName = 'Ca_ADDR_ZIP'
      Size = 200
      Calculated = True
    end
  end
end
