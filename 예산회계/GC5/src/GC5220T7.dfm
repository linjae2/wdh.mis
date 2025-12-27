object GC5220S7: TGC5220S7
  Left = 16
  Top = 85
  BorderStyle = bsSingle
  Caption = 'GC5220S7 '#50696#49328#54801#51032'('#45800#44032#44228#50557' '#44396#47588#50836#44396#49436')'
  ClientHeight = 559
  ClientWidth = 978
  Color = clBtnFace
  Font.Charset = HANGEUL_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = #44404#47548#52404
  Font.Style = []
  FormStyle = fsMDIChild
  KeyPreview = True
  OldCreateOrder = False
  Position = poScreenCenter
  Visible = True
  OnClose = FormClose
  OnKeyDown = FormKeyDown
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 12
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 978
    Height = 59
    Align = alTop
    TabOrder = 0
    object Label12: TLabel
      Left = 14
      Top = 8
      Width = 231
      Height = 16
      Caption = #45800#44032#44228#50557' '#44396#47588#50836#44396' '#50696#49328' '#54801#51032
      Font.Charset = HANGEUL_CHARSET
      Font.Color = 10134953
      Font.Height = -16
      Font.Name = #48148#53461#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label1: TLabel
      Left = 18
      Top = 33
      Width = 72
      Height = 12
      Caption = #44396#47588#50836#44396#51068#51088
    end
    object Label7: TLabel
      Left = 191
      Top = 34
      Width = 18
      Height = 12
      Caption = ' - '
    end
    object Label2: TLabel
      Left = 324
      Top = 12
      Width = 24
      Height = 12
      Caption = #48512#49436
    end
    object Label3: TLabel
      Left = 585
      Top = 12
      Width = 72
      Height = 12
      Caption = #44396#47588#50836#44396#48264#54840
    end
    object Label4: TLabel
      Left = 689
      Top = 12
      Width = 6
      Height = 12
      Caption = '-'
    end
    object Label6: TLabel
      Left = 775
      Top = 12
      Width = 6
      Height = 12
      Caption = '-'
    end
    object Label8: TLabel
      Left = 736
      Top = 12
      Width = 6
      Height = 12
      Caption = '-'
    end
    object Label9: TLabel
      Left = 11
      Top = 6
      Width = 231
      Height = 16
      Caption = #45800#44032#44228#50557' '#44396#47588#50836#44396' '#50696#49328' '#54801#51032
      Font.Charset = HANGEUL_CHARSET
      Font.Color = 33023
      Font.Height = -16
      Font.Name = #48148#53461#52404
      Font.Style = [fsBold]
      ParentFont = False
      Transparent = True
    end
    object dtp_From: TDateTimePicker
      Left = 98
      Top = 30
      Width = 95
      Height = 20
      Date = 36136.666351041700000000
      Time = 36136.666351041700000000
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 0
    end
    object dtp_To: TDateTimePicker
      Left = 210
      Top = 30
      Width = 95
      Height = 20
      Date = 36137.444003240700000000
      Time = 36137.444003240700000000
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 1
    end
    object ed_Dept: TEdit
      Left = 354
      Top = 9
      Width = 41
      Height = 20
      CharCase = ecUpperCase
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 2
      OnChange = ed_DeptChange
    end
    object dblcombx_Dept: TDBLookupComboBox
      Left = 395
      Top = 9
      Width = 158
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'DEPT_CD'
      ListField = 'DEPT_NM'
      ListSource = GC7DMS.DSCU
      TabOrder = 3
      OnClick = dblcombx_DeptClick
    end
    object ed_buy_cls: TEdit
      Left = 671
      Top = 9
      Width = 19
      Height = 20
      CharCase = ecUpperCase
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 1
      TabOrder = 4
    end
    object ed_Dept_cd: TEdit
      Left = 697
      Top = 9
      Width = 41
      Height = 20
      CharCase = ecUpperCase
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 5
      TabOrder = 5
    end
    object ed_YR: TEdit
      Left = 745
      Top = 9
      Width = 31
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 4
      TabOrder = 6
    end
    object ed_Seq: TEdit
      Left = 783
      Top = 9
      Width = 43
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 5
      TabOrder = 7
    end
    object bbt_Select1: TBitBtn
      Left = 856
      Top = 5
      Width = 109
      Height = 25
      Hint = #51312#44148#50640' '#47582#45716' '#48120#52376#47532#45236#50669#51012' '#51312#54924#54633#45768#45796'.'
      Caption = #48120#54801#51032#45236#50669'(&F)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlue
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 8
      OnClick = bbt_Select1Click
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
    object bbt_Select2: TBitBtn
      Left = 856
      Top = 30
      Width = 109
      Height = 25
      Hint = #51312#44148#50640' '#47582#45716' '#54633#51032#45236#50669#51012'  '#51312#54924#54633#45768#45796'.'
      Caption = '  '#54801#51032#45236#50669'(&R)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlue
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 9
      OnClick = bbt_Select1Click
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
    object BitBtn1: TBitBtn
      Left = 553
      Top = 9
      Width = 22
      Height = 21
      TabOrder = 10
      OnClick = BitBtn1Click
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
    object bbtnDateSelector: TBitBtn
      Left = 308
      Top = 30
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
      TabOrder = 11
      OnClick = bbtnDateSelectorClick
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 59
    Width = 978
    Height = 33
    Align = alTop
    TabOrder = 1
    object Label5: TLabel
      Left = 27
      Top = 11
      Width = 52
      Height = 12
      Caption = #54801#51032#51068#51088
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clMaroon
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object dtp_BudDte: TDateTimePicker
      Left = 91
      Top = 8
      Width = 95
      Height = 20
      Date = 36303.718518865700000000
      Time = 36303.718518865700000000
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 0
    end
  end
  object Panel3: TPanel
    Left = 0
    Top = 520
    Width = 978
    Height = 39
    Align = alBottom
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = #44404#47548#52404
    Font.Style = []
    ParentFont = False
    TabOrder = 2
    object bbt_Exit: TBitBtn
      Left = 884
      Top = 5
      Width = 85
      Height = 30
      Cursor = crHandPoint
      Caption = #51333#47308'(&X)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 0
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
  end
  object Panel4: TPanel
    Left = 354
    Top = 33
    Width = 473
    Height = 56
    Caption = 'Panel4'
    TabOrder = 3
    object Label17: TLabel
      Left = 21
      Top = 3
      Width = 27
      Height = 52
      AutoSize = False
      Caption = #44396#48516
      Color = 14342874
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
    end
    object Label25: TLabel
      Left = 21
      Top = 21
      Width = 26
      Height = 12
      Caption = #50672#44036
      Color = 14342874
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
    end
    object Label26: TLabel
      Left = 21
      Top = 39
      Width = 26
      Height = 12
      Caption = #48516#44592
      Color = 14342874
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
    end
    object Label16: TLabel
      Left = 188
      Top = 4
      Width = 140
      Height = 12
      Alignment = taCenter
      AutoSize = False
      Caption = #52628#49328#50529
      Color = 14342874
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
    end
    object Label10: TLabel
      Left = 49
      Top = 4
      Width = 140
      Height = 12
      Alignment = taCenter
      AutoSize = False
      Caption = #50696#49328#49444#51221
      Color = 14342874
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
    end
    object Label11: TLabel
      Left = 330
      Top = 5
      Width = 140
      Height = 12
      Alignment = taCenter
      AutoSize = False
      Caption = #52628#49328#51092#50529
      Color = 14342874
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
    end
    object Label36: TLabel
      Left = 2
      Top = 2
      Width = 15
      Height = 52
      AutoSize = False
      Caption = #50696#49328#54788#54889
      Color = 14342874
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clTeal
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      WordWrap = True
    end
    object sttxt_YrBud: TStaticText
      Left = 49
      Top = 18
      Width = 140
      Height = 17
      Alignment = taRightJustify
      AutoSize = False
      BorderStyle = sbsSunken
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 0
    end
    object sttxt_QBud: TStaticText
      Left = 49
      Top = 36
      Width = 140
      Height = 17
      Alignment = taRightJustify
      AutoSize = False
      BorderStyle = sbsSunken
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 1
    end
    object sttxt_YrEst1: TStaticText
      Left = 190
      Top = 18
      Width = 140
      Height = 17
      Alignment = taRightJustify
      AutoSize = False
      BorderStyle = sbsSunken
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 2
    end
    object sttxt_QEst1: TStaticText
      Left = 190
      Top = 36
      Width = 140
      Height = 17
      Alignment = taRightJustify
      AutoSize = False
      BorderStyle = sbsSunken
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 3
    end
    object sttxt_YrRslt: TStaticText
      Left = 331
      Top = 18
      Width = 140
      Height = 17
      Alignment = taRightJustify
      AutoSize = False
      BorderStyle = sbsSunken
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 4
    end
    object sttxt_QRslt: TStaticText
      Left = 331
      Top = 36
      Width = 140
      Height = 17
      Alignment = taRightJustify
      AutoSize = False
      BorderStyle = sbsSunken
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 5
    end
  end
  object pn_data: TPanel
    Left = 0
    Top = 92
    Width = 978
    Height = 428
    Align = alClient
    TabOrder = 4
    object DBGridEH1: TDBGridEH
      Left = 1
      Top = 1
      Width = 976
      Height = 234
      Align = alClient
      Color = 15727341
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      Options = [dgEditing, dgAlwaysShowEditor, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit]
      TabOrder = 0
      TitleFont.Charset = HANGEUL_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -12
      TitleFont.Name = #44404#47548#52404
      TitleFont.Style = []
      OnDblClick = DBGridEH1DblClick
      FooterRowCount = 0
      FrozenCols = 0
      TitleHeight = 0
      TitleLines = 0
      RowsHeight = 0
      RowLines = 0
      DrawMemoText = False
      Columns = <
        item
          Color = clWhite
          FieldName = 'VENDOR'
          Title.Alignment = taCenter
          Title.Color = 13691853
          Title.TitleButton = False
          Title.SortMarker = smNoneEh
          Title.EndEllipsis = False
          Width = 134
          AlwaysShowEditButton = False
          EndEllipsis = False
          DropDownWidth = 0
          AutoDropDown = False
        end
        item
          Color = clWhite
          FieldName = 'BUD_DTE'
          Title.Alignment = taCenter
          Title.Caption = #54801#51032#51068#51088
          Title.Color = 13691853
          Title.TitleButton = False
          Title.SortMarker = smNoneEh
          Title.EndEllipsis = False
          Width = 83
          AlwaysShowEditButton = False
          EndEllipsis = False
          DropDownWidth = 0
          AutoDropDown = False
        end
        item
          Color = clWhite
          FieldName = 'AGRE_FLAG'
          PickList.Strings = (
            '3 '#50696#49328#54801#51032
            '2 '#50696#49328#48152#47140)
          Title.Alignment = taCenter
          Title.Caption = #54801#51032#50668#48512
          Title.Color = 13691853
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
          FieldName = 'FIS_DTE'
          Title.Alignment = taCenter
          Title.Color = 13691853
          Title.TitleButton = False
          Title.SortMarker = smNoneEh
          Title.EndEllipsis = False
          Width = 77
          AlwaysShowEditButton = False
          EndEllipsis = False
          DropDownWidth = 0
          AutoDropDown = False
        end
        item
          FieldName = 'LuCOST_UNT'
          Title.Alignment = taCenter
          Title.Color = 13691853
          Title.TitleButton = False
          Title.SortMarker = smNoneEh
          Title.EndEllipsis = False
          Width = 108
          AlwaysShowEditButton = False
          EndEllipsis = False
          DropDownWidth = 0
          AutoDropDown = False
        end
        item
          FieldName = 'BUD_REQ_NO'
          Title.Alignment = taCenter
          Title.Color = 13691853
          Title.TitleButton = False
          Title.SortMarker = smNoneEh
          Title.EndEllipsis = False
          Width = 132
          AlwaysShowEditButton = False
          EndEllipsis = False
          DropDownWidth = 0
          AutoDropDown = False
        end
        item
          FieldName = 'ACCT_NM'
          Title.Alignment = taCenter
          Title.Color = 13691853
          Title.TitleButton = False
          Title.SortMarker = smNoneEh
          Title.EndEllipsis = False
          Width = 162
          AlwaysShowEditButton = False
          EndEllipsis = False
          DropDownWidth = 0
          AutoDropDown = False
        end
        item
          FieldName = 'TOT_MONY'
          Title.Alignment = taCenter
          Title.Color = 13691853
          Title.TitleButton = False
          Title.SortMarker = smNoneEh
          Title.EndEllipsis = False
          Width = 130
          AlwaysShowEditButton = False
          EndEllipsis = False
          DropDownWidth = 0
          AutoDropDown = False
        end
        item
          FieldName = 'BUY_REQ_RSN'
          Title.Color = 13691853
          Title.TitleButton = False
          Title.SortMarker = smNoneEh
          Title.EndEllipsis = False
          Width = 215
          AlwaysShowEditButton = False
          EndEllipsis = False
          DropDownWidth = 0
          AutoDropDown = False
        end>
    end
    object Panel5: TPanel
      Left = 1
      Top = 235
      Width = 976
      Height = 32
      Align = alBottom
      BevelOuter = bvSpace
      Caption = 'Panel5'
      Color = 15265791
      TabOrder = 1
      object Panel6: TPanel
        Left = 29
        Top = 2
        Width = 192
        Height = 15
        Caption = #44228#51221#44284#47785
        Font.Charset = HANGEUL_CHARSET
        Font.Color = 13238272
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentColor = True
        ParentFont = False
        TabOrder = 0
      end
      object Panel7: TPanel
        Left = 221
        Top = 2
        Width = 71
        Height = 15
        Caption = #47932#54408#53076#46300
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentColor = True
        ParentFont = False
        TabOrder = 1
      end
      object Panel8: TPanel
        Left = 292
        Top = 2
        Width = 259
        Height = 15
        Caption = #47932#54408#47749
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentColor = True
        ParentFont = False
        TabOrder = 2
      end
      object Panel9: TPanel
        Left = 551
        Top = 2
        Width = 105
        Height = 15
        Caption = #44508#44201
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentColor = True
        ParentFont = False
        TabOrder = 3
      end
      object Panel10: TPanel
        Left = 656
        Top = 2
        Width = 30
        Height = 15
        Caption = #45800#50948
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentColor = True
        ParentFont = False
        TabOrder = 4
      end
      object Panel11: TPanel
        Left = 686
        Top = 2
        Width = 43
        Height = 15
        Caption = #49688#47049
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentColor = True
        ParentFont = False
        TabOrder = 5
      end
      object Panel12: TPanel
        Left = 729
        Top = 2
        Width = 106
        Height = 15
        Caption = #52628#51221#45800#44032
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentColor = True
        ParentFont = False
        TabOrder = 6
      end
      object Panel13: TPanel
        Left = 29
        Top = 17
        Width = 134
        Height = 15
        Caption = #44552#50529
        Font.Charset = HANGEUL_CHARSET
        Font.Color = 13238272
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentColor = True
        ParentFont = False
        TabOrder = 7
      end
      object Panel14: TPanel
        Left = 2
        Top = 2
        Width = 27
        Height = 30
        Caption = #49692#48264
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentColor = True
        ParentFont = False
        TabOrder = 8
      end
      object Panel15: TPanel
        Left = 835
        Top = 2
        Width = 131
        Height = 15
        Caption = #48708#44256
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentColor = True
        ParentFont = False
        TabOrder = 9
      end
      object Panel16: TPanel
        Left = 163
        Top = 17
        Width = 129
        Height = 15
        Caption = #50672#44036#49444#51221#50529
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentColor = True
        ParentFont = False
        TabOrder = 10
      end
      object Panel17: TPanel
        Left = 292
        Top = 17
        Width = 130
        Height = 15
        Caption = #50672#44036#52628#49328#50529
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentColor = True
        ParentFont = False
        TabOrder = 11
      end
      object Panel18: TPanel
        Left = 422
        Top = 17
        Width = 129
        Height = 15
        Caption = #50672#44036#52628#49328#51092#50529
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentColor = True
        ParentFont = False
        TabOrder = 12
      end
      object Panel19: TPanel
        Left = 811
        Top = 17
        Width = 155
        Height = 15
        Caption = #48516#44592#52628#49328#51092#50529
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentColor = True
        ParentFont = False
        TabOrder = 13
      end
      object Panel20: TPanel
        Left = 686
        Top = 17
        Width = 125
        Height = 15
        Caption = #48516#44592#52628#49328#50529
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentColor = True
        ParentFont = False
        TabOrder = 14
      end
      object Panel21: TPanel
        Left = 551
        Top = 17
        Width = 135
        Height = 15
        Caption = #48516#44592#49444#51221#50529
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentColor = True
        ParentFont = False
        TabOrder = 15
      end
    end
    object DBCtrlGrid1: TDBCtrlGrid
      Left = 1
      Top = 267
      Width = 976
      Height = 160
      Hint = '1'
      Align = alBottom
      Color = clSilver
      DataSource = DS2
      PanelHeight = 40
      PanelWidth = 960
      ParentColor = False
      TabOrder = 2
      RowCount = 4
      SelectedColor = 16509948
      OnKeyDown = DBCtrlGrid1KeyDown
      object DBEdit3: TDBEdit
        Left = 0
        Top = 1
        Width = 29
        Height = 37
        Hint = '1'
        AutoSize = False
        Ctl3D = False
        DataField = 'CaRecNo'
        DataSource = DS2
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        ParentColor = True
        ParentCtl3D = False
        ParentFont = False
        ReadOnly = True
        TabOrder = 0
      end
      object DBEdit2: TDBEdit
        Left = 28
        Top = 1
        Width = 50
        Height = 19
        Hint = '1'
        AutoSize = False
        Ctl3D = False
        DataField = 'ACCT_CD'
        DataSource = DS2
        Font.Charset = HANGEUL_CHARSET
        Font.Color = 13238272
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        ParentColor = True
        ParentCtl3D = False
        ParentFont = False
        ReadOnly = True
        TabOrder = 1
      end
      object DBEdit1: TDBEdit
        Left = 77
        Top = 1
        Width = 142
        Height = 19
        Hint = '1'
        AutoSize = False
        Ctl3D = False
        DataField = 'LuACCT_CD'
        DataSource = DS2
        Font.Charset = HANGEUL_CHARSET
        Font.Color = 13238272
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        ParentColor = True
        ParentCtl3D = False
        ParentFont = False
        ReadOnly = True
        TabOrder = 2
      end
      object DBEdit4: TDBEdit
        Left = 218
        Top = 1
        Width = 75
        Height = 19
        Hint = '1'
        AutoSize = False
        Ctl3D = False
        DataField = 'MTR_CD'
        DataSource = DS2
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        ParentColor = True
        ParentCtl3D = False
        ParentFont = False
        ReadOnly = True
        TabOrder = 3
      end
      object DBEdit5: TDBEdit
        Left = 292
        Top = 1
        Width = 259
        Height = 19
        Hint = '1'
        AutoSize = False
        Ctl3D = False
        DataField = 'MTR_NM_KOR'
        DataSource = DS2
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        ParentColor = True
        ParentCtl3D = False
        ParentFont = False
        ReadOnly = True
        TabOrder = 4
      end
      object DBEdit6: TDBEdit
        Left = 550
        Top = 1
        Width = 106
        Height = 19
        Hint = '1'
        AutoSize = False
        Ctl3D = False
        DataField = 'SZ'
        DataSource = DS2
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        ParentColor = True
        ParentCtl3D = False
        ParentFont = False
        ReadOnly = True
        TabOrder = 5
      end
      object DBEdit7: TDBEdit
        Left = 655
        Top = 1
        Width = 32
        Height = 19
        Hint = '1'
        AutoSize = False
        Ctl3D = False
        DataField = 'UNT'
        DataSource = DS2
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        ParentColor = True
        ParentCtl3D = False
        ParentFont = False
        ReadOnly = True
        TabOrder = 6
      end
      object DBEdit8: TDBEdit
        Left = 686
        Top = 1
        Width = 44
        Height = 19
        Hint = '1'
        AutoSize = False
        Ctl3D = False
        DataField = 'REQ_QTY'
        DataSource = DS2
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        ParentColor = True
        ParentCtl3D = False
        ParentFont = False
        ReadOnly = True
        TabOrder = 7
      end
      object DBEdit9: TDBEdit
        Left = 729
        Top = 1
        Width = 106
        Height = 19
        Hint = '1'
        AutoSize = False
        Ctl3D = False
        DataField = 'MAYB_PRC'
        DataSource = DS2
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        ParentColor = True
        ParentCtl3D = False
        ParentFont = False
        ReadOnly = True
        TabOrder = 8
      end
      object DBEdit11: TDBEdit
        Left = 834
        Top = 1
        Width = 116
        Height = 19
        Hint = '1'
        AutoSize = False
        Ctl3D = False
        DataField = 'CMT'
        DataSource = DS2
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        ParentColor = True
        ParentCtl3D = False
        ParentFont = False
        ReadOnly = True
        TabOrder = 9
      end
      object DBEdit10: TDBEdit
        Left = 28
        Top = 19
        Width = 135
        Height = 19
        Hint = '1'
        AutoSize = False
        Ctl3D = False
        DataField = 'MONY'
        DataSource = DS2
        Font.Charset = HANGEUL_CHARSET
        Font.Color = 13238272
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        ParentColor = True
        ParentCtl3D = False
        ParentFont = False
        ReadOnly = True
        TabOrder = 10
      end
      object DBEdit12: TDBEdit
        Left = 162
        Top = 19
        Width = 131
        Height = 19
        Hint = '1'
        AutoSize = False
        Ctl3D = False
        DataField = 'CaYR_BUD'
        DataSource = DS2
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        ParentColor = True
        ParentCtl3D = False
        ParentFont = False
        ReadOnly = True
        TabOrder = 11
      end
      object DBEdit13: TDBEdit
        Left = 292
        Top = 19
        Width = 130
        Height = 19
        Hint = '1'
        AutoSize = False
        Ctl3D = False
        DataField = 'CaYR_ESTI'
        DataSource = DS2
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        ParentColor = True
        ParentCtl3D = False
        ParentFont = False
        ReadOnly = True
        TabOrder = 12
      end
      object DBEdit14: TDBEdit
        Left = 421
        Top = 19
        Width = 130
        Height = 19
        Hint = '1'
        AutoSize = False
        Ctl3D = False
        DataField = 'CaYR_RSLT'
        DataSource = DS2
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        ParentColor = True
        ParentCtl3D = False
        ParentFont = False
        ReadOnly = True
        TabOrder = 13
      end
      object DBEdit17: TDBEdit
        Left = 550
        Top = 19
        Width = 137
        Height = 19
        Hint = '1'
        AutoSize = False
        Ctl3D = False
        DataField = 'CaQ_BUD'
        DataSource = DS2
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        ParentColor = True
        ParentCtl3D = False
        ParentFont = False
        ReadOnly = True
        TabOrder = 14
      end
      object DBEdit16: TDBEdit
        Left = 686
        Top = 19
        Width = 126
        Height = 19
        Hint = '1'
        AutoSize = False
        Ctl3D = False
        DataField = 'CaQ_ESTI'
        DataSource = DS2
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        ParentColor = True
        ParentCtl3D = False
        ParentFont = False
        ReadOnly = True
        TabOrder = 15
      end
      object DBEdit15: TDBEdit
        Left = 811
        Top = 19
        Width = 139
        Height = 19
        Hint = '1'
        AutoSize = False
        Ctl3D = False
        DataField = 'CaQ_RSLT'
        DataSource = DS2
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        ParentColor = True
        ParentCtl3D = False
        ParentFont = False
        ReadOnly = True
        TabOrder = 16
      end
    end
  end
  object DS1: TDataSource
    DataSet = CDSet1
    Left = 162
    Top = 157
  end
  object DS2: TDataSource
    DataSet = CDSet2
    Left = 171
    Top = 257
  end
  object CDSet1: TADOQuery
    Connection = GC7DMS.ADOConnection1
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    AfterClose = CDSet1AfterClose
    BeforeInsert = CDSet1BeforeInsert
    AfterScroll = CDSet1AfterScroll
    Parameters = <>
    Left = 127
    Top = 156
    object CDSet1LuCOST_UNT: TStringField
      DisplayLabel = #48512#49436
      FieldKind = fkLookup
      FieldName = 'LuCOST_UNT'
      LookupDataSet = GC7DMS.CDSetCU
      LookupKeyFields = 'DEPT_CD'
      LookupResultField = 'DEPT_NM'
      KeyFields = 'DEPT_CD'
      LookupCache = True
      ReadOnly = True
      Size = 50
      Lookup = True
    end
    object CDSet1BUY_CLS: TStringField
      DisplayLabel = #44396#47588#44396#48516
      FieldName = 'BUY_CLS'
      ReadOnly = True
    end
    object CDSet1DEPT_CD: TStringField
      DisplayLabel = #48512#49436
      FieldName = 'DEPT_CD'
      ReadOnly = True
    end
    object CDSet1YR: TStringField
      DisplayLabel = #45380#46020
      FieldName = 'YR'
      ReadOnly = True
    end
    object CDSet1FIS_DTE: TStringField
      DisplayLabel = #44396#47588#50836#44396#51068
      FieldName = 'FIS_DTE'
      ReadOnly = True
    end
    object CDSet1BUD_REQ_NO: TStringField
      DisplayLabel = #44396#47588#50836#44396#48264#54840
      FieldName = 'BUD_REQ_NO'
      ReadOnly = True
    end
    object CDSet1ACCT_NM: TStringField
      DisplayLabel = #44228#51221#44284#47785
      FieldName = 'ACCT_NM'
      ReadOnly = True
    end
    object CDSet1BUD_AGRE_NO: TStringField
      DisplayLabel = #50696#49328#54633#51032#48264#54840
      FieldName = 'BUD_AGRE_NO'
      ReadOnly = True
    end
    object CDSet1BUD_AGRE_YN: TStringField
      DisplayLabel = #54633#51032#50668#48512
      FieldName = 'BUD_AGRE_YN'
    end
    object CDSet1BUY_REQ_RSN: TStringField
      DisplayLabel = #44396#47588#49324#50976
      FieldName = 'BUY_REQ_RSN'
      ReadOnly = True
      Size = 50
    end
    object CDSet1ACPTNO: TStringField
      DisplayLabel = #51217#49688#48264#54840
      FieldName = 'ACPTNO'
      ReadOnly = True
    end
    object CDSet1TOT_MONY: TFloatField
      DisplayLabel = #52509#44552#50529
      FieldName = 'TOT_MONY'
      ReadOnly = True
      currency = True
    end
    object CDSet1AGRE_FLAG: TStringField
      DisplayLabel = #54633#51032#50668#48512
      FieldName = 'AGRE_FLAG'
      OnChange = CDSet1AGRE_FLAGChange
    end
    object CDSet1BUD_DTE: TStringField
      DisplayLabel = #54633#51032#51068#51088
      FieldName = 'BUD_DTE'
      EditMask = '####-##-##;0;'
    end
    object CDSet1VENDOR: TStringField
      DisplayLabel = #52292#51452
      FieldName = 'VENDOR'
    end
    object CDSet1SEQ: TIntegerField
      FieldName = 'SEQ'
    end
  end
  object CDSet2: TADOQuery
    Connection = GC7DMS.ADOConnection1
    LockType = ltReadOnly
    OnCalcFields = CDSet2CalcFields
    Parameters = <>
    Left = 139
    Top = 258
    object CDSet2BUY_CLS: TStringField
      DisplayLabel = #44396#47588#44396#48516
      FieldName = 'BUY_CLS'
    end
    object CDSet2DEPT_CD: TStringField
      DisplayLabel = #48512#49436#53076#46300
      FieldName = 'DEPT_CD'
    end
    object CDSet2YR: TStringField
      DisplayLabel = #50672#46020
      FieldName = 'YR'
    end
    object CDSet2FIS_DTE: TStringField
      DisplayLabel = #44396#47588#50836#44396#51068
      FieldName = 'FIS_DTE'
    end
    object CDSet2TOT_MONY: TFloatField
      DisplayLabel = #52509#44552#50529
      FieldName = 'TOT_MONY'
    end
    object CDSet2MTR_CNT: TIntegerField
      DisplayLabel = #52509#49688#47049
      FieldName = 'MTR_CNT'
    end
    object CDSet2BUY_REQ_RSN: TStringField
      DisplayLabel = #44396#47588#50836#44396#49324#50976
      FieldName = 'BUY_REQ_RSN'
    end
    object CDSet2BUD_AGRE_NO: TStringField
      DisplayLabel = #50696#49328#54633#51032#48264#54840
      FieldName = 'BUD_AGRE_NO'
    end
    object CDSet2ACCT_CD: TStringField
      DisplayLabel = #44228#51221#44284#47785
      FieldName = 'ACCT_CD'
    end
    object CDSet2MAYB_PRC: TFloatField
      DisplayLabel = #52628#51221#45800#44032
      FieldName = 'MAYB_PRC'
      currency = True
    end
    object CDSet2MONY: TFloatField
      DisplayLabel = #44552#50529
      FieldName = 'MONY'
      currency = True
    end
    object CDSet2REQ_DTE: TStringField
      DisplayLabel = #50836#44396#51068#51088
      FieldName = 'REQ_DTE'
    end
    object CDSet2CASE_UNT: TStringField
      DisplayLabel = #54252#51109#45800#50948
      FieldName = 'CASE_UNT'
    end
    object CDSet2REQ_QTY: TFloatField
      DisplayLabel = #49688#47049
      FieldName = 'REQ_QTY'
    end
    object CDSet2CONV_QTY: TFloatField
      DisplayLabel = #54872#49328#49688#47049
      FieldName = 'CONV_QTY'
    end
    object CDSet2ASSET_CLS: TStringField
      DisplayLabel = #51088#49328#44396#48516
      FieldName = 'ASSET_CLS'
    end
    object CDSet2MTR_CD: TStringField
      DisplayLabel = #47932#54408#53076#46300
      FieldName = 'MTR_CD'
    end
    object CDSet2MTR_SUBCD: TStringField
      DisplayLabel = #47932#54408#48512#53076#46300
      FieldName = 'MTR_SUBCD'
    end
    object CDSet2MTR_NM_KOR: TStringField
      DisplayLabel = #47932#54408#47749
      FieldName = 'MTR_NM_KOR'
      Size = 50
    end
    object CDSet2SZ: TStringField
      DisplayLabel = #44508#44201
      FieldName = 'SZ'
    end
    object CDSet2UNT: TStringField
      DisplayLabel = #45800#50948
      FieldName = 'UNT'
    end
    object CDSet2CMT: TStringField
      DisplayLabel = #48708#44256
      FieldName = 'CMT'
    end
    object CDSet2CaYR_BUD: TFloatField
      DisplayLabel = #50672#44036#49444#51221#50529
      FieldKind = fkCalculated
      FieldName = 'CaYR_BUD'
      currency = True
      Calculated = True
    end
    object CDSet2CaYR_ESTI: TFloatField
      DisplayLabel = #50672#44036#52628#49328#50529
      FieldKind = fkCalculated
      FieldName = 'CaYR_ESTI'
      currency = True
      Calculated = True
    end
    object CDSet2CaYR_RSLT: TFloatField
      DisplayLabel = #50672#44036#52628#49328#51092#50529
      FieldKind = fkCalculated
      FieldName = 'CaYR_RSLT'
      currency = True
      Calculated = True
    end
    object CDSet2CaQ_BUD: TFloatField
      FieldKind = fkCalculated
      FieldName = 'CaQ_BUD'
      currency = True
      Calculated = True
    end
    object CDSet2CaQ_ESTI: TFloatField
      FieldKind = fkCalculated
      FieldName = 'CaQ_ESTI'
      currency = True
      Calculated = True
    end
    object CDSet2CaQ_RSLT: TFloatField
      FieldKind = fkCalculated
      FieldName = 'CaQ_RSLT'
      currency = True
      Calculated = True
    end
    object CDSet2LuACCT_CD: TStringField
      DisplayLabel = #44228#51221#47749
      FieldKind = fkLookup
      FieldName = 'LuACCT_CD'
      LookupDataSet = GC7DMS.CDSET_ACBUD
      LookupKeyFields = 'BUD_ACCT_CD'
      LookupResultField = 'ACCT_NM'
      KeyFields = 'ACCT_CD'
      Lookup = True
    end
    object CDSet2CaRecNo: TIntegerField
      DisplayLabel = 'NO'
      FieldKind = fkCalculated
      FieldName = 'CaRecNo'
      Calculated = True
    end
    object CDSet2SEQ: TIntegerField
      FieldName = 'SEQ'
    end
  end
end
