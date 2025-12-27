object GA4600S: TGA4600S
  Left = 289
  Top = 163
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsSingle
  Caption = 'GA4600S '#50948#53441#44368#50977#51088#44288#47532
  ClientHeight = 520
  ClientWidth = 824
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
  object GroupBox1: TGroupBox
    Left = 0
    Top = 0
    Width = 824
    Height = 49
    Align = alTop
    Caption = '['#44368#50977#51088']'
    TabOrder = 0
    object Label8: TLabel
      Left = 384
      Top = 24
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
    object Label2: TLabel
      Left = 599
      Top = 24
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
    object Label7: TLabel
      Left = 37
      Top = 24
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
    object Label3: TLabel
      Left = 202
      Top = 24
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
    object Panel1: TPanel
      Left = 0
      Top = -1
      Width = 80
      Height = 19
      AutoSize = True
      BevelOuter = bvNone
      Caption = #44368#50977#51088
      Color = clNavy
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
    end
    object ed_NAME: TEdit
      Left = 75
      Top = 20
      Width = 111
      Height = 21
      ImeMode = imSHanguel
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 30
      TabOrder = 1
      OnChange = ed_NAMEChange
      OnKeyDown = ed_NAMEKeyDown
    end
    object ed_ID: TEdit
      Left = 266
      Top = 20
      Width = 70
      Height = 21
      Color = clSilver
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 5
      ReadOnly = True
      TabOrder = 2
    end
    object ed_DEPT_NM: TStaticText
      Left = 447
      Top = 20
      Width = 141
      Height = 21
      AutoSize = False
      BorderStyle = sbsSunken
      TabOrder = 3
    end
    object ed_JOBTYPE_NM: TStaticText
      Left = 631
      Top = 20
      Width = 141
      Height = 21
      AutoSize = False
      BorderStyle = sbsSunken
      TabOrder = 4
    end
  end
  object GroupBox2: TGroupBox
    Left = 0
    Top = 49
    Width = 824
    Height = 136
    Align = alTop
    Caption = '['#44368#50977#49324#54637']'
    TabOrder = 1
    object Label45: TLabel
      Left = 16
      Top = 22
      Width = 75
      Height = 13
      Caption = #44368#50977#49884#51089#51068
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label46: TLabel
      Left = 260
      Top = 22
      Width = 75
      Height = 13
      Caption = #44368#50977#51333#47308#51068
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label1: TLabel
      Left = 498
      Top = 54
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
    object Label4: TLabel
      Left = 260
      Top = 82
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
    object Label9: TLabel
      Left = 16
      Top = 50
      Width = 45
      Height = 13
      Caption = #44368#50977#48708
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label10: TLabel
      Left = 260
      Top = 50
      Width = 90
      Height = 13
      Caption = #50948#53441#44368#50977#44592#44288
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label5: TLabel
      Left = 538
      Top = 26
      Width = 30
      Height = 13
      Caption = #44592#44036
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object DateTimePicker12: TDateTimePicker
      Left = 100
      Top = 18
      Width = 97
      Height = 21
      Date = 38139.659805787040000000
      Time = 38139.659805787040000000
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 0
      OnChange = DateTimePicker12Change
    end
    object DateTimePicker13: TDateTimePicker
      Left = 350
      Top = 18
      Width = 97
      Height = 21
      Date = 38139.659805787040000000
      Time = 38139.659805787040000000
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 1
      OnChange = DateTimePicker13Change
    end
    object DBEd_TRUST_EDU_ORG: TDBEdit
      Left = 350
      Top = 48
      Width = 133
      Height = 21
      DataField = 'TRUST_EDU_ORG'
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 3
      OnChange = DBEd_TRUST_EDU_ORGChange
    end
    object DBEd_EDU_CRSE_NM: TDBEdit
      Left = 576
      Top = 48
      Width = 185
      Height = 21
      DataField = 'EDU_CRSE_NM'
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 4
      OnChange = DBEd_EDU_CRSE_NMChange
    end
    object DBEd_EDU_CLS: TDBEdit
      Left = 350
      Top = 78
      Width = 411
      Height = 21
      DataField = 'EDU_CLS'
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 6
      OnChange = DBEd_EDU_CLSChange
    end
    object DBCBx1: TDBCheckBox
      Left = 20
      Top = 83
      Width = 136
      Height = 17
      Caption = #44256#50857#48372#54744#54644#45817#50668#48512
      DataField = 'EMP_INS_YN'
      DataSource = DS1
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 5
      ValueChecked = 'Y'
      ValueUnchecked = 'N'
      OnClick = DBCBx1Click
    end
    object DBEd_Gigan: TDBEdit
      Left = 576
      Top = 18
      Width = 76
      Height = 21
      TabStop = False
      Color = clSilver
      DataField = 'Ca_Gigan'
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 11
    end
    object DBEd_SDTE: TDBEdit
      Left = 200
      Top = 18
      Width = 36
      Height = 21
      TabStop = False
      DataField = 'EDU_SDTE'
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 12
      Visible = False
    end
    object DBEd_EDTE: TDBEdit
      Left = 452
      Top = 18
      Width = 31
      Height = 21
      TabStop = False
      DataField = 'EDU_EDTE'
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 13
      Visible = False
      OnChange = DBEd_EDTEChange
    end
    object bbt_input: TBitBtn
      Left = 114
      Top = 106
      Width = 80
      Height = 25
      Caption = #52628#44032'(&N)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 7
      OnClick = bbt_inputClick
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
    object bbt_delete: TBitBtn
      Left = 195
      Top = 106
      Width = 80
      Height = 25
      Caption = #49325#51228'(&D)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 8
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
    object bbt_save: TBitBtn
      Left = 275
      Top = 106
      Width = 80
      Height = 25
      Caption = #51200#51109'(&S)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 9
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
      Left = 456
      Top = 106
      Width = 80
      Height = 25
      Caption = #51333#47308'(&X)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 10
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
    object DBEd_EDU_COST: TDBEdit
      Left = 100
      Top = 48
      Width = 106
      Height = 21
      DataField = 'EDU_COST'
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 2
    end
    object Panel2: TPanel
      Left = 0
      Top = 0
      Width = 80
      Height = 19
      AutoSize = True
      BevelOuter = bvNone
      Caption = #44368#50977#49324#54637
      Color = clNavy
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 14
    end
    object BitBtn1: TBitBtn
      Left = 356
      Top = 106
      Width = 99
      Height = 25
      Caption = '&EXCEL'#48320#54872
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 15
      OnClick = BitBtn1Click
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
    object bbt_find: TBitBtn
      Left = 21
      Top = 106
      Width = 80
      Height = 25
      Caption = #51312#54924'(&F)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 16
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
  end
  object DBGridEH1: TDBGridEH
    Left = 0
    Top = 185
    Width = 824
    Height = 316
    Align = alClient
    DataSource = DS1
    Font.Charset = HANGEUL_CHARSET
    Font.Color = 8388672
    Font.Height = -13
    Font.Name = #44404#47548#52404
    Font.Style = []
    ImeName = #54620#44397#50612'('#54620#44544')'
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
    ParentFont = False
    ReadOnly = True
    TabOrder = 2
    TitleFont.Charset = HANGEUL_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -13
    TitleFont.Name = #44404#47548#52404
    TitleFont.Style = []
    FooterRowCount = 0
    FrozenCols = 0
    TitleHeight = 0
    TitleLines = 0
    RowsHeight = 0
    RowLines = 0
    DrawMemoText = False
    Columns = <
      item
        FieldName = 'EDU_SDTE'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ReadOnly = False
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Title.TitleButton = False
        Title.SortMarker = smNoneEh
        Title.EndEllipsis = False
        Width = 79
        AlwaysShowEditButton = False
        EndEllipsis = False
        DropDownWidth = 0
        AutoDropDown = False
      end
      item
        FieldName = 'EDU_EDTE'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Title.TitleButton = False
        Title.SortMarker = smNoneEh
        Title.EndEllipsis = False
        Width = 80
        AlwaysShowEditButton = False
        EndEllipsis = False
        DropDownWidth = 0
        AutoDropDown = False
      end
      item
        FieldName = 'Ca_Gigan'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Title.TitleButton = False
        Title.SortMarker = smNoneEh
        Title.EndEllipsis = False
        Width = 60
        AlwaysShowEditButton = False
        EndEllipsis = False
        DropDownWidth = 0
        AutoDropDown = False
      end
      item
        FieldName = 'EDU_CRSE_NM'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Title.TitleButton = False
        Title.SortMarker = smNoneEh
        Title.EndEllipsis = False
        Width = 139
        AlwaysShowEditButton = False
        EndEllipsis = False
        DropDownWidth = 0
        AutoDropDown = False
      end
      item
        FieldName = 'EDU_COST'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Title.TitleButton = False
        Title.SortMarker = smNoneEh
        Title.EndEllipsis = False
        Width = 70
        AlwaysShowEditButton = False
        EndEllipsis = False
        DropDownWidth = 0
        AutoDropDown = False
      end
      item
        FieldName = 'TRUST_EDU_ORG'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Title.TitleButton = False
        Title.SortMarker = smNoneEh
        Title.EndEllipsis = False
        Width = 101
        AlwaysShowEditButton = False
        EndEllipsis = False
        DropDownWidth = 0
        AutoDropDown = False
      end
      item
        FieldName = 'EMP_INS_YN'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Title.TitleButton = False
        Title.SortMarker = smNoneEh
        Title.EndEllipsis = False
        Width = 85
        AlwaysShowEditButton = False
        EndEllipsis = False
        DropDownWidth = 0
        AutoDropDown = False
      end
      item
        FieldName = 'EDU_CLS'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        Title.Alignment = taCenter
        Title.Font.Charset = HANGEUL_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = #44404#47548#52404
        Title.Font.Style = [fsBold]
        Title.TitleButton = False
        Title.SortMarker = smNoneEh
        Title.EndEllipsis = False
        Width = 154
        AlwaysShowEditButton = False
        EndEllipsis = False
        DropDownWidth = 0
        AutoDropDown = False
      end>
  end
  object pl_Wait2: TPanel
    Left = 289
    Top = 201
    Width = 253
    Height = 56
    BevelInner = bvLowered
    BevelWidth = 2
    Caption = 'pl_Wait2'
    Color = 8421631
    TabOrder = 3
    Visible = False
    object Label6: TLabel
      Left = 59
      Top = 21
      Width = 160
      Height = 13
      Caption = #51088#47308#48320#54872' '#51473' '#51077#45768#45796'...'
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
    Top = 501
    Width = 824
    Height = 19
    Panels = <>
  end
  object DS_INSA: TDataSource
    DataSet = CDSet_INSA
    Left = 789
    Top = 43
  end
  object DS1: TDataSource
    DataSet = CDSet1
    Left = 377
    Top = 253
  end
  object CDSet_INSA: TADOQuery
    Connection = GADMCOS.ADOConn
    Parameters = <>
    Left = 729
    Top = 43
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
    object CDSet_INSAJOB_CD: TStringField
      FieldName = 'JOB_CD'
    end
    object CDSet_INSAIN_DTE: TStringField
      FieldName = 'IN_DTE'
    end
    object CDSet_INSAPOSRK_DTE: TStringField
      FieldName = 'POSRK_DTE'
    end
    object CDSet_INSALu_JOB_CD: TStringField
      FieldKind = fkLookup
      FieldName = 'Lu_JOB_CD'
      LookupDataSet = GADMCOS.CDSet009
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'JOB_CD'
      Lookup = True
    end
  end
  object CDSet1: TADOQuery
    Connection = GADMCOS.ADOConn
    CursorType = ctStatic
    AfterOpen = CDSet1AfterOpen
    AfterInsert = CDSet1AfterInsert
    BeforePost = CDSet1BeforePost
    AfterPost = CDSet1AfterPost
    AfterScroll = CDSet1AfterScroll
    OnCalcFields = CDSet1CalcFields
    Parameters = <>
    SQL.Strings = (
      'Select * From GATREDUT')
    Left = 312
    Top = 255
    object CDSet1ID: TStringField
      Tag = 1
      DisplayLabel = #44060#51064#48264#54840
      FieldName = 'ID'
    end
    object CDSet1EDU_SDTE: TStringField
      Tag = 1
      DisplayLabel = #44368#50977#49884#51089#51068
      FieldName = 'EDU_SDTE'
      OnChange = CDSet1EDU_SDTEChange
      EditMask = '9999-99-99;0;_'
    end
    object CDSet1EDU_EDTE: TStringField
      Tag = 1
      DisplayLabel = #44368#50977#51333#47308#51068
      FieldName = 'EDU_EDTE'
      EditMask = '9999-99-99;0;_'
    end
    object CDSet1Ca_Gigan: TIntegerField
      Tag = 1
      DisplayLabel = #44368#50977#44592#44036
      FieldKind = fkCalculated
      FieldName = 'Ca_Gigan'
      Calculated = True
    end
    object CDSet1EDU_CRSE_NM: TStringField
      Tag = 1
      DisplayLabel = #44368#50977#44284#51221#47749
      DisplayWidth = 100
      FieldName = 'EDU_CRSE_NM'
      Size = 100
    end
    object CDSet1EDU_COST: TBCDField
      Tag = 1
      DisplayLabel = #44368#50977#48708
      FieldName = 'EDU_COST'
      DisplayFormat = '###,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1TRUST_EDU_ORG: TStringField
      Tag = 1
      DisplayLabel = #50948#53441#44368#50977#44592#44288
      DisplayWidth = 50
      FieldName = 'TRUST_EDU_ORG'
      Size = 50
    end
    object CDSet1EMP_INS_YN: TStringField
      Tag = 1
      DisplayLabel = #44256#50857#48372#54744#50668#48512
      FieldName = 'EMP_INS_YN'
    end
    object CDSet1EDU_CLS: TStringField
      Tag = 1
      DisplayLabel = #44368#50977#44396#48516
      DisplayWidth = 100
      FieldName = 'EDU_CLS'
      Size = 100
    end
    object CDSet1EDIT_DTE: TStringField
      FieldName = 'EDIT_DTE'
      Size = 10
    end
    object CDSet1EDIT_ID: TStringField
      FieldName = 'EDIT_ID'
      Size = 5
    end
  end
  object CDSetChk: TADOQuery
    Connection = GADMCOS.ADOConn
    Parameters = <>
    Left = 312
    Top = 312
    object CDSetChkEDU_SDTE: TStringField
      FieldName = 'EDU_SDTE'
    end
    object CDSetChkEDU_EDTE: TStringField
      FieldName = 'EDU_EDTE'
    end
  end
  object AdvExcel1: TAdvExcel
    ExeName = 'Excel'
    FilterReturnedData = False
    StripCRLF = False
    Left = 495
    Top = 146
  end
end
