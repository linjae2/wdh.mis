object GA2210S: TGA2210S
  Left = 96
  Top = 173
  BorderStyle = bsSingle
  Caption = 'GA2210S '#51025#49884#51088#49688#51221
  ClientHeight = 114
  ClientWidth = 748
  Color = clBtnFace
  Font.Charset = HANGEUL_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = #44404#47548#52404
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnCreate = FormCreate
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object GroupBox1: TGroupBox
    Left = 0
    Top = 0
    Width = 748
    Height = 114
    Align = alClient
    TabOrder = 0
    object Label4: TLabel
      Left = 16
      Top = 23
      Width = 60
      Height = 13
      Caption = #49688#54744#48264#54840
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label5: TLabel
      Left = 184
      Top = 23
      Width = 46
      Height = 13
      Caption = #49457'  '#47749
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label7: TLabel
      Left = 360
      Top = 23
      Width = 60
      Height = 13
      Caption = #49373#45380#50900#51068
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label6: TLabel
      Left = 30
      Top = 56
      Width = 45
      Height = 13
      Caption = #54617#44368#47749
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label8: TLabel
      Left = 280
      Top = 56
      Width = 60
      Height = 13
      Caption = #51204#44277#54617#44284
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label22: TLabel
      Left = 16
      Top = 88
      Width = 60
      Height = 13
      Caption = #54596#49688#44284#47785
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label23: TLabel
      Left = 560
      Top = 56
      Width = 30
      Height = 13
      Caption = #44032#51216
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label24: TLabel
      Left = 280
      Top = 88
      Width = 60
      Height = 13
      Caption = #49440#53469#44284#47785
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label9: TLabel
      Left = 546
      Top = 88
      Width = 45
      Height = 13
      Caption = #50808#44397#50612
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label2: TLabel
      Left = 532
      Top = 23
      Width = 60
      Height = 13
      Caption = #48372#54984#50668#48512
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object cbb_School: TComboBox
      Left = 82
      Top = 53
      Width = 150
      Height = 21
      Color = 14548991
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeMode = imSHanguel
      ImeName = #54620#44397#50612'('#54620#44544')'
      ItemHeight = 13
      ParentFont = False
      TabOrder = 4
      Visible = False
      OnExit = cbb_SchoolExit
      OnKeyPress = cbb_SchoolKeyPress
    end
    object DBLCBoxSchool: TDBLookupComboBox
      Left = 82
      Top = 52
      Width = 150
      Height = 21
      DataField = 'LST_SCHOOL_NM'
      DataSource = GA2200S.DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'CCD'
      ListField = 'CODNAME'
      ListSource = GADMCOS.DS001
      TabOrder = 3
      OnEnter = DBLCBoxSchoolEnter
    end
    object cbb_Subject: TComboBox
      Left = 354
      Top = 52
      Width = 150
      Height = 21
      Color = 14548991
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeMode = imSHanguel
      ImeName = #54620#44397#50612'('#54620#44544')'
      ItemHeight = 13
      ParentFont = False
      TabOrder = 6
      Visible = False
      OnExit = cbb_SubjectExit
      OnKeyPress = cbb_SubjectKeyPress
    end
    object DBLCBoxSubject: TDBLookupComboBox
      Left = 354
      Top = 52
      Width = 150
      Height = 21
      DataField = 'SUBJECT_CD'
      DataSource = GA2200S.DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'CCD'
      ListField = 'CODNAME'
      ListSource = GADMCOS.DS023
      TabOrder = 5
      OnEnter = DBLCBoxSubjectEnter
    end
    object bbt_save: TBitBtn
      Left = 663
      Top = 12
      Width = 80
      Height = 25
      Caption = #49688#51221'(&S)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 12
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
      Left = 663
      Top = 41
      Width = 80
      Height = 25
      Caption = #51333#47308'(&X)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 13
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
    object EditNm: TEdit
      Left = 232
      Top = 19
      Width = 113
      Height = 21
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeMode = imSHanguel
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 20
      ParentFont = False
      TabOrder = 0
    end
    object MaskEditSn: TMaskEdit
      Left = 432
      Top = 19
      Width = 49
      Height = 21
      EditMask = '!999999;0;_'
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 6
      TabOrder = 1
    end
    object DBLCBoxNec: TDBLookupComboBox
      Left = 82
      Top = 84
      Width = 150
      Height = 21
      DataField = 'NEC_SBJT_CD'
      DataSource = GA2200S.DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'CCD'
      ListField = 'CODNAME'
      ListSource = GADMCOS.DS026
      TabOrder = 8
    end
    object DBLCBoxSelect: TDBLookupComboBox
      Left = 354
      Top = 84
      Width = 150
      Height = 21
      DataField = 'SELECT_SBJT_CD'
      DataSource = GA2200S.DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'CCD'
      ListField = 'CODNAME'
      ListSource = GADMCOS.DS026
      TabOrder = 9
    end
    object DBLCBoxEng: TDBLookupComboBox
      Left = 594
      Top = 84
      Width = 150
      Height = 21
      DataField = 'ENG_SBJT_CD'
      DataSource = GA2200S.DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'CCD'
      ListField = 'CODNAME'
      ListSource = GADMCOS.DS025
      TabOrder = 10
    end
    object CBoxBohun: TComboBox
      Left = 594
      Top = 19
      Width = 49
      Height = 21
      Style = csDropDownList
      ImeName = #54620#44397#50612'('#54620#44544')'
      ItemHeight = 13
      MaxLength = 1
      TabOrder = 2
      Items.Strings = (
        'Y'
        'N'
        '')
    end
    object MaskEditNo: TMaskEdit
      Left = 82
      Top = 19
      Width = 49
      Height = 21
      TabStop = False
      Color = clSilver
      EditMask = '99999;0;_'
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 5
      ReadOnly = True
      TabOrder = 11
    end
    object CBoxAddpts: TComboBox
      Left = 594
      Top = 52
      Width = 57
      Height = 21
      Style = csDropDownList
      ImeName = #54620#44397#50612'('#54620#44544')'
      ItemHeight = 13
      MaxLength = 3
      TabOrder = 7
      Items.Strings = (
        '0'
        '1'
        '2'
        '3'
        '4'
        '5'
        '')
    end
  end
end
