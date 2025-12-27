object GC7201S: TGC7201S
  Left = 495
  Top = 153
  Width = 509
  Height = 365
  Caption = 'GC7201S- '#48372#54744#53076#46300#51068#44292#48320#44221
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = #44404#47548#52404
  Font.Style = []
  FormStyle = fsMDIChild
  OldCreateOrder = False
  Position = poScreenCenter
  Visible = True
  OnClose = FormClose
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 12
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 501
    Height = 281
    Align = alClient
    TabOrder = 0
    object Label1: TLabel
      Left = 93
      Top = 72
      Width = 48
      Height = 12
      Caption = #48372#54744#53076#46300
    end
    object Label2: TLabel
      Left = 93
      Top = 104
      Width = 48
      Height = 12
      Caption = #48372#54744#44592#44036
    end
    object Label4: TLabel
      Left = 93
      Top = 184
      Width = 48
      Height = 12
      Caption = #48372#54744#53076#46300
    end
    object Label5: TLabel
      Left = 93
      Top = 216
      Width = 48
      Height = 12
      Caption = #48372#54744#44592#44036
    end
    object Label3: TLabel
      Left = 280
      Top = 104
      Width = 8
      Height = 13
      Caption = '~'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label6: TLabel
      Left = 281
      Top = 214
      Width = 8
      Height = 13
      Caption = '~'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Panel6: TPanel
      Left = 68
      Top = 35
      Width = 81
      Height = 25
      Caption = 'Panel2'
      Color = 8761814
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 9
    end
    object ed_oldins: TEdit
      Left = 174
      Top = 67
      Width = 65
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 0
      OnChange = ed_oldinsChange
    end
    object DBLCBox08_1: TDBLookupComboBox
      Left = 242
      Top = 179
      Width = 153
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'CCD'
      ListField = 'CODNAME'
      TabOrder = 1
      OnClick = DBLCBox08_1Click
    end
    object DBLCBox08: TDBLookupComboBox
      Left = 240
      Top = 67
      Width = 153
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'CCD'
      ListField = 'CODNAME'
      TabOrder = 2
      OnClick = DBLCBox08Click
    end
    object ed_newins: TEdit
      Left = 176
      Top = 179
      Width = 65
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 3
      OnChange = ed_newinsChange
    end
    object dtp_1: TDateTimePicker
      Left = 175
      Top = 100
      Width = 97
      Height = 20
      Date = 36465.780416782410000000
      Time = 36465.780416782410000000
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 4
    end
    object dtp_2: TDateTimePicker
      Left = 297
      Top = 100
      Width = 97
      Height = 20
      Date = 36465.780437847220000000
      Time = 36465.780437847220000000
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 5
    end
    object dtp_3: TDateTimePicker
      Left = 176
      Top = 211
      Width = 97
      Height = 20
      Date = 36465.780459375000000000
      Time = 36465.780459375000000000
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 6
    end
    object dtp_4: TDateTimePicker
      Left = 298
      Top = 211
      Width = 97
      Height = 20
      Date = 36465.780480439820000000
      Time = 36465.780480439820000000
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 7
    end
    object Panel5: TPanel
      Left = 64
      Top = 32
      Width = 81
      Height = 24
      Caption = #48320#44221#51204
      Color = 12309223
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 8
    end
    object Panel3: TPanel
      Left = 67
      Top = 140
      Width = 81
      Height = 25
      Caption = 'Panel2'
      Color = 8761814
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 10
    end
    object Panel4: TPanel
      Left = 63
      Top = 137
      Width = 81
      Height = 24
      Caption = #48320#44221#54980
      Color = 12309223
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 11
    end
    object bbtnDateSelector: TBitBtn
      Left = 396
      Top = 100
      Width = 20
      Height = 20
      Hint = 'getSearchDateRange(DTPR1, DTPR2);'
      Caption = #9679#9679#9679
      Font.Charset = HANGEUL_CHARSET
      Font.Color = 4227327
      Font.Height = -4
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 12
      OnClick = bbtnDateSelectorClick
    end
    object BitBtn1: TBitBtn
      Left = 396
      Top = 210
      Width = 20
      Height = 20
      Hint = 'getSearchDateRange(DTPR1, DTPR2);'
      Caption = #9679#9679#9679
      Font.Charset = HANGEUL_CHARSET
      Font.Color = 4227327
      Font.Height = -4
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 13
      OnClick = BitBtn1Click
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 281
    Width = 501
    Height = 57
    Align = alBottom
    TabOrder = 1
    object BitBtnSav: TBitBtn
      Left = 283
      Top = 8
      Width = 90
      Height = 36
      Caption = #51200#51109
      TabOrder = 0
      OnClick = BitBtnSavClick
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
    object BitBtnEnd: TBitBtn
      Left = 374
      Top = 8
      Width = 90
      Height = 36
      Caption = #51333#47308
      TabOrder = 1
      OnClick = BitBtnEndClick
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
  end
  object CDSET1: TADOQuery
    Connection = GC7DMS.ADOConnection1
    Parameters = <>
    Left = 72
    Top = 248
    object CDSET1MGTNO: TStringField
      FieldName = 'MGTNO'
    end
  end
end
