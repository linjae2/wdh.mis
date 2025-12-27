object GC7160S: TGC7160S
  Left = 509
  Top = 258
  BorderStyle = bsSingle
  Caption = 'GC7160S - '#51452#50836#44256#51221#51088#49328#51312#54924
  ClientHeight = 429
  ClientWidth = 522
  Color = clBtnFace
  Font.Charset = HANGEUL_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = #44404#47548#52404
  Font.Style = []
  FormStyle = fsMDIChild
  OldCreateOrder = True
  Position = poScreenCenter
  Visible = True
  OnClose = FormClose
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 12
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 522
    Height = 367
    Align = alClient
    TabOrder = 0
    object Label1: TLabel
      Left = 63
      Top = 134
      Width = 63
      Height = 12
      Alignment = taRightJustify
      AutoSize = False
      Caption = #52712#46301#44552#50529
    end
    object Label4: TLabel
      Left = 63
      Top = 15
      Width = 63
      Height = 12
      Alignment = taRightJustify
      AutoSize = False
      Caption = #44288#47532#48512#49436
      Color = clBtnFace
      ParentColor = False
    end
    object Label2: TLabel
      Left = 63
      Top = 86
      Width = 63
      Height = 12
      Alignment = taRightJustify
      AutoSize = False
      Caption = #49324#50857#48512#49436
    end
    object Label3: TLabel
      Left = 63
      Top = 38
      Width = 63
      Height = 12
      Alignment = taRightJustify
      AutoSize = False
      Caption = #44228#51221#44284#47785
    end
    object Label5: TLabel
      Left = 63
      Top = 110
      Width = 63
      Height = 12
      Alignment = taRightJustify
      AutoSize = False
      Caption = #52712#46301#51068#51088
    end
    object Label7: TLabel
      Left = 240
      Top = 111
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
    object Label8: TLabel
      Left = 224
      Top = 136
      Width = 42
      Height = 12
      Caption = #50896' '#51060#49345
    end
    object Label9: TLabel
      Left = 370
      Top = 134
      Width = 42
      Height = 12
      Caption = #50896' '#51060#54616
    end
    object Label19: TLabel
      Left = 63
      Top = 62
      Width = 63
      Height = 12
      Alignment = taRightJustify
      AutoSize = False
      Caption = #49324#50629#51109
    end
    object Label10: TLabel
      Left = 63
      Top = 157
      Width = 63
      Height = 12
      Alignment = taRightJustify
      AutoSize = False
      Caption = #44592#51456#51068#51088
    end
    object Label6: TLabel
      Left = 63
      Top = 182
      Width = 63
      Height = 12
      Alignment = taRightJustify
      AutoSize = False
      Caption = #51088#44552#51333#47448
    end
    object Label11: TLabel
      Left = 7
      Top = 207
      Width = 119
      Height = 12
      Alignment = taRightJustify
      AutoSize = False
      Caption = #51032#47308#48156#51204#54924#44228' '#51088#49328
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlue
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object dtp_t: TDateTimePicker
      Left = 260
      Top = 107
      Width = 100
      Height = 20
      Date = 36480.635425578700000000
      Time = 36480.635425578700000000
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 8
      OnChange = dtp_tChange
    end
    object dtp_f: TDateTimePicker
      Left = 132
      Top = 107
      Width = 101
      Height = 20
      Date = 36480.635400810180000000
      Time = 36480.635400810180000000
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 6
      OnChange = dtp_fChange
    end
    object DBLCBoxCUFA: TDBLookupComboBox
      Left = 131
      Top = 11
      Width = 223
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'COST_UNT'
      ListField = 'DEPT_NM'
      ListSource = GC7DMS.DSCUFA
      TabOrder = 0
      OnClick = DBLCBoxCUFAClick
    end
    object cbo_acct: TComboBox
      Left = 131
      Top = 34
      Width = 177
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      ItemHeight = 12
      TabOrder = 1
    end
    object DBLCBox101: TDBLookupComboBox
      Left = 131
      Top = 59
      Width = 228
      Height = 20
      DataField = 'LK_HOSPI'
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'CCD'
      ListField = 'CODNAME'
      ListSource = GC7DMS.DS07
      TabOrder = 2
      OnKeyDown = DBLCBox101KeyDown
    end
    object ed_dept: TEdit
      Left = 131
      Top = 83
      Width = 71
      Height = 20
      CharCase = ecUpperCase
      ImeMode = imSAlpha
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 3
      OnExit = ed_deptExit
      OnKeyPress = ed_deptKeyPress
    end
    object DBLCBoxCU: TDBLookupComboBox
      Left = 204
      Top = 83
      Width = 288
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'DEPT_CD'
      ListField = 'DEPT_NM'
      ListSource = GC7DMS.DSCU
      TabOrder = 4
      OnClick = DBLCBoxCUClick
    end
    object med_mdte_f: TMaskEdit
      Left = 131
      Top = 107
      Width = 82
      Height = 20
      EditMask = '!####/##/##;1;_'
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 10
      TabOrder = 5
      Text = '    -  -  '
    end
    object med_mdte_t: TMaskEdit
      Left = 258
      Top = 107
      Width = 83
      Height = 20
      EditMask = '!####/##/##;1;_'
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 10
      TabOrder = 7
      Text = '    -  -  '
    end
    object ed_f: TEdit
      Left = 131
      Top = 131
      Width = 87
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 9
    end
    object ed_t: TEdit
      Left = 271
      Top = 131
      Width = 87
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 10
    end
    object rg1: TRadioGroup
      Left = 62
      Top = 242
      Width = 329
      Height = 114
      Caption = #51221#47148#49692#49436
      ItemIndex = 0
      Items.Strings = (
        #44228#51221' + '#52712#46301#44552#50529' + '#52712#46301#51068#51088
        #44228#51221' + '#52712#46301#51068#51088
        #44228#51221' + '#47932#54408#47749' + '#49324#50857#48512#49436' + '#44288#47532#48264#54840
        #44228#51221' + '#49324#50857#48512#49436' + '#44288#47532#48264#54840)
      TabOrder = 11
    end
    object DateTimePicker2: TDateTimePicker
      Left = 131
      Top = 154
      Width = 87
      Height = 20
      Date = 36707.613827314800000000
      Time = 36707.613827314800000000
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 12
    end
    object bbtnDateSelector: TBitBtn
      Left = 364
      Top = 107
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
      OnClick = bbtnDateSelectorClick
    end
    object cbxCapitalYN: TCheckBox
      Left = 131
      Top = 228
      Width = 171
      Height = 17
      Caption = #51088#48376#51201' '#51648#52636' '#47749#49464' '#51312#54924
      Font.Charset = HANGEUL_CHARSET
      Font.Color = 872166
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 14
      Visible = False
    end
    object ed_capital: TEdit
      Left = 131
      Top = 179
      Width = 71
      Height = 20
      CharCase = ecUpperCase
      ImeMode = imSAlpha
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 1
      TabOrder = 15
      OnExit = ed_deptExit
      OnKeyPress = ed_deptKeyPress
    end
    object DBLCBoxCapital: TDBLookupComboBox
      Left = 204
      Top = 179
      Width = 201
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'CCD'
      ListField = 'CODNAME'
      ListSource = GC7DMS.DS14
      TabOrder = 16
      OnClick = DBLCBoxCapitalClick
    end
    object cbx_medaccount: TComboBox
      Left = 132
      Top = 204
      Width = 192
      Height = 20
      Style = csDropDownList
      ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
      ItemHeight = 12
      ItemIndex = 0
      TabOrder = 17
      Text = #51204#52404#51088#49328
      Items.Strings = (
        #51204#52404#51088#49328
        #51032#47308#48156#51204#54924#44228'(Y)'
        #51032#47308#48156#51204#54924#44228#51228#50808'(N)')
    end
  end
  object Panel3: TPanel
    Left = 0
    Top = 367
    Width = 522
    Height = 62
    Align = alBottom
    TabOrder = 1
    object BitBtnEnd: TBitBtn
      Left = 419
      Top = 11
      Width = 100
      Height = 40
      Caption = #51333#47308
      TabOrder = 0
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
    object Bbt_Preview: TBitBtn
      Left = 11
      Top = 12
      Width = 100
      Height = 40
      Caption = #48120#47532#48372#44592
      TabOrder = 1
      OnClick = Bbt_PreviewClick
      Glyph.Data = {
        4E010000424D4E01000000000000760000002800000012000000120000000100
        040000000000D800000000000000000000001000000010000000000000000000
        BF0000BF000000BFBF00BF000000BF00BF00BFBF0000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00DDDDDDDDDDDD
        DDDDDD000000DDDDDDDDDDDDDDDDDD000000D000000000000DD00D000000D0FF
        FFFFFFFF0D000D000000D0FFFFFFF0000800DD000000D0FFFFFF0877808DDD00
        0000D0FFFFF0877E880DDD000000D0FFFFF07777870DDD000000D0FFFFF07E77
        870DDD000000D0FFFFF08EE7880DDD000000D0FFFFFF087780DDDD000000D0FF
        FFFFF0000DDDDD000000D0FFFFFFFFFF0DDDDD000000D0FFFFFFF0000DDDDD00
        0000D0FFFFFFF070DDDDDD000000D0FFFFFFF00DDDDDDD000000DD00000000DD
        DDDDDD000000DDDDDDDDDDDDDDDDDD000000}
    end
    object Bbt_Print: TBitBtn
      Left = 112
      Top = 12
      Width = 100
      Height = 40
      Caption = #52636#47141
      TabOrder = 2
      OnClick = Bbt_PreviewClick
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
    object BtnExcel: TBitBtn
      Left = 213
      Top = 12
      Width = 100
      Height = 40
      Caption = 'Excel'
      TabOrder = 3
      OnClick = BtnExcelClick
      Glyph.Data = {
        B6050000424DB605000000000000360000002800000015000000160000000100
        18000000000080050000CE0E0000D80E00000000000000000000BFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF00BFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF00BFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BF0000FF0000FF7F7F007F7F007F7F007F7F007F7F007F7F00007F7F7F7F7F7F
        7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7FBFBF
        BF0000FF0000FFFFFF00FFFF00FFFF00FFFF00FFFFFFBFBFBF00FFFF007F7F00
        7F7F007F7F007F7F007F7F007F7F007F7F007F7F007F7F007F7F000000FF0000
        FF0000FF0000FF0000FF0000FFFFFF00FFFFFFBFBFBFBFBFBF00BFBFBFFFFF00
        7F7F007F7F007F7F007F7F007F7F007F7F007F7F007F7F00BFBFBF0000FF0000
        FF0000FF0000FF0000FF0000FFFFFFFFBFBFBFBFBFBFBFBFBF00BFBFBFBFBFBF
        FFFF007F7F007F7F007F7F007F7F007F7F007F7F00BFBFBF7F7F00FFFF00FFFF
        000000FF0000FFFFFF00FFFFFFBFBFBF7F7F00BFBFBFBFBFBF00BFBFBFBFBFBF
        BFBFBFFFFF007F7F007F7F007F7F007F7F00BFBFBF7F7F00FFFF00FFFF00FFFF
        000000FF0000FFFFFFFFBFBFBF7F7F007F7F007F7F00BFBFBF00BFBFBFBFBFBF
        BFBFBFBFBFBFFFFF007F7F007F7F00BFBFBF7F7F00FFFF00FFFF00FFFF00FFFF
        00FFFF00FFFFFFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF00BFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFFFFF00BFBFBF7F7F00FFFF00FFFF00FFFF00FFFF00FFFF
        00FFFFFFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF00BFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBF7F7F00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
        FFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF00BFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBF7F7F00FFFF00FFFF00FFFF00FFFF00FFFF00FFFFFFBFBF
        BF7F7F7FBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF00BFBFBFBFBFBF
        BFBFBFBFBFBF7F7F00FFFF00FFFF00FFFF00FFFF00FFFF00FFFFFFBFBFBF7F7F
        007F7F007F7F7FBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF00BFBFBFBFBFBF
        BFBFBF7F7F00FFFF00FFFF00FFFF00FFFF00FFFF00FFFFFFBFBFBF7F7F007F7F
        007F7F007F7F007F7F7FBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF00BFBFBFBFBFBF
        7F7F00FFFF00FFFF00FFFF00FFFF00FFFF00FFFFFFBFBFBFFFFF007F7F007F7F
        007F7F007F7F007F7F007F7F7FBFBFBFBFBFBFBFBFBFBFBFBF00BFBFBF7F7F00
        FFFF00FFFF00FFFF00FFFF00FFFF00FFFFFFBFBFBFBFBFBFBFBFBFFFFF007F7F
        007F7F007F7F007F7F007F7F007F7F7FBFBFBFBFBFBFBFBFBF007F7F00FFFF00
        FFFF00FFFF00FFFF00FFFF00FFFFFFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFFFFF
        007F7F007F7F007F7F007F7F007F7F007F7F7FBFBFBFBFBFBF00BFBFBFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFFFFF00FFFF00FFFF00FFFF00FFFF00FFFF007F7F7FBFBFBF00BFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF00BFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF00BFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF00BFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF00}
    end
  end
  object CDSet1: TADOQuery
    Connection = GC7DMS.ADOConnection1
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    OnCalcFields = CDSet1CalcFields
    Parameters = <>
    SQL.Strings = (
      '  SELECT'
      '           B.ASSET_KBN                             ASSET_KBN,'
      '           B.HOSPI                                 HOSPI,'
      
        '           A.MGTNO + (CASE WHEN A.CAPITALNO > 0 THEN '#39'-'#39'+ CONVER' +
        'T(VARCHAR,A.CAPITALNO) ELSE '#39'  '#39' END)    MGTNO,'
      '           B.MED_ACCOUNT_YN, '
      '           COUNT(A.SEQNO)                          SEQNO,'
      '           MAX(A.ACQ_DTE)                          ACQ_DTE,'
      '           MAX(SUBSTRING(A.ACQ_DTE,1,4))           ADTE,'
      '           SUM(A.ACQ_PRC)                          ACQ_PRC,'
      '           MAX(B.ENDUYR)                           ENDUYR,'
      '           MAX(A.REMAIN_MM)                        REMAIN_MM,'
      '           B.ACCT_CD                               ACCT_CD,'
      
        '           MAX(B.ASSET_OPER_DEPT)                  ASSET_OPER_DE' +
        'PT,'
      
        '           MAX(B.ASSET_USE_DEPT)                   ASSET_USE_DEP' +
        'T,'
      
        '           MAX(B.ASSET_FRCT_CD)                    ASSET_FRCT_CD' +
        ','
      
        '           MAX(CASE WHEN A.SEQNO = 1 OR A.CAPITALNO > 0 THEN A.M' +
        'ODEL_NM     ELSE '#39' '#39' END)   MODEL_NM,'
      
        '           MAX(CASE WHEN A.SEQNO = 1 OR A.CAPITALNO > 0 THEN A.S' +
        'Z           ELSE '#39' '#39' END)         SZ,'
      
        '           MAX(CASE WHEN A.SEQNO = 1 OR A.CAPITALNO > 0 THEN A.A' +
        'SSET_ACQ_CD ELSE '#39' '#39' END)   ASSET_ACQ_CD,'
      '           SUM(CASE '#39'01'#39' WHEN '#39'01'#39' THEN C.DPRC01'
      '                         WHEN '#39'02'#39' THEN C.DPRC01+C.DPRC02'
      
        '                         WHEN '#39'03'#39' THEN C.DPRC01+C.DPRC02+C.DPRC' +
        '03'
      
        '                         WHEN '#39'04'#39' THEN C.DPRC01+C.DPRC02+C.DPRC' +
        '03+C.DPRC04'
      
        '                         WHEN '#39'05'#39' THEN C.DPRC01+C.DPRC02+C.DPRC' +
        '03+C.DPRC04+C.DPRC05'
      
        '                         WHEN '#39'06'#39' THEN C.DPRC01+C.DPRC02+C.DPRC' +
        '03+C.DPRC04+C.DPRC05+C.DPRC06'
      
        '                         WHEN '#39'07'#39' THEN C.DPRC01+C.DPRC02+C.DPRC' +
        '03+C.DPRC04+C.DPRC05+C.DPRC06+C.DPRC07'
      
        '                         WHEN '#39'08'#39' THEN C.DPRC01+C.DPRC02+C.DPRC' +
        '03+C.DPRC04+C.DPRC05+C.DPRC06+C.DPRC07+C.DPRC08'
      
        '                         WHEN '#39'09'#39' THEN C.DPRC01+C.DPRC02+C.DPRC' +
        '03+C.DPRC04+C.DPRC05+C.DPRC06+C.DPRC07+C.DPRC08+C.DPRC09'
      
        '                         WHEN '#39'10'#39' THEN C.DPRC01+C.DPRC02+C.DPRC' +
        '03+C.DPRC04+C.DPRC05+C.DPRC06+C.DPRC07+C.DPRC08+C.DPRC09+C.DPRC1' +
        '0'
      
        '                         WHEN '#39'11'#39' THEN C.DPRC01+C.DPRC02+C.DPRC' +
        '03+C.DPRC04+C.DPRC05+C.DPRC06+C.DPRC07+C.DPRC08+C.DPRC09+C.DPRC1' +
        '0+C.DPRC11'
      
        '                                   ELSE C.DPRC01+C.DPRC02+C.DPRC' +
        '03+C.DPRC04+C.DPRC05+C.DPRC06+C.DPRC07+C.DPRC08+C.DPRC09+C.DPRC1' +
        '0+C.DPRC11+C.DPRC12 END)        DPRC,'
      '            SUM(C.PRE_DPRC_SUM)        PRE_DPRC_SUM'
      '       FROM GCFXASDT A, GCFXASTT B, GCFADYDT C'
      '       WHERE A.MGTNO = C.MGTNO'
      '         AND A.SEQNO = C.SEQNO'
      '       AND C.FIS_YR  = '#39'2006'#39
      '       AND A.MGTNO     = B.MGTNO'
      '       AND B.HOSPI     = '#39'1'#39
      '       AND B.ACCT_CD   = rtrim('#39'12380'#39')'
      '       AND B.ASSET_OPER_DEPT  = rtrim('#39'22EO'#39')'
      
        '       AND B.ACCT_CD IN (SELECT ACCT_CD FROM GCFXMGDT WHERE COST' +
        '_UNT = rtrim('#39'22CB'#39'))'
      '       AND (A.DEAL_DTE IS NULL OR A.DEAL_DTE > '#39'20061214'#39')'
      ' AND A.ACQ_DTE BETWEEN '#39'00000000'#39' AND '#39'20061214'#39
      
        ' GROUP BY B.HOSPI, B.ASSET_KBN,  B.ACCT_CD , A.MGTNO, A.CAPITALN' +
        'O,B.MED_ACCOUNT_YN'
      
        ' ORDER BY  HOSPI,  ASSET_KBN,  ACCT_CD,  ACQ_PRC,  ACQ_DTE, A.CA' +
        'PITALNO')
    Left = 32
    Top = 232
    object CDSet1ca_ASSET_KBN: TStringField
      DisplayLabel = #51088#49328#44396#48516#47749
      FieldKind = fkCalculated
      FieldName = 'ca_ASSET_KBN'
      Size = 50
      Calculated = True
    end
    object CDSet1lu_Hospi: TStringField
      DisplayLabel = #49324#50629#51109#47749
      FieldKind = fkLookup
      FieldName = 'lu_Hospi'
      LookupDataSet = GC7DMS.CDSet07
      LookupKeyFields = 'ccd'
      LookupResultField = 'codname'
      KeyFields = 'HOSPI'
      Size = 30
      Lookup = True
    end
    object CDSet1lu_opernm: TStringField
      DisplayLabel = #49324#50857#48512#49436#47749
      FieldKind = fkLookup
      FieldName = 'lu_opernm'
      LookupDataSet = GC7DMS.CDSetCU
      LookupKeyFields = 'DEPT_CD'
      LookupResultField = 'DEPT_NM'
      KeyFields = 'ASSET_OPER_DEPT'
      Lookup = True
    end
    object CDSet1ASSET_KBN: TStringField
      DisplayLabel = #51088#49328#44396#48516#53076#46300
      FieldName = 'ASSET_KBN'
      Size = 1
    end
    object CDSet1HOSPI: TStringField
      DisplayLabel = #49324#50629#51109#53076#46300
      FieldName = 'HOSPI'
      Size = 1
    end
    object CDSet1MGTNO: TStringField
      DisplayLabel = #44288#47532#48264#54840
      FieldName = 'MGTNO'
      Size = 15
    end
    object CDSet1SEQNO: TIntegerField
      DisplayLabel = #51068#47144#48264#54840
      FieldName = 'SEQNO'
    end
    object CDSet1ACQ_DTE: TStringField
      DisplayLabel = #52712#46301#51068
      FieldName = 'ACQ_DTE'
      Size = 10
    end
    object CDSet1ADTE: TStringField
      DisplayLabel = #52712#46301#45380#46020
      FieldName = 'ADTE'
      Size = 4
    end
    object CDSet1ACQ_PRC: TFloatField
      DisplayLabel = #52712#46301#44032#44201
      FieldName = 'ACQ_PRC'
    end
    object CDSet1DPRC: TFloatField
      DisplayLabel = #45817#54644' '#44048#44032#49345#44033#48708
      FieldName = 'DPRC'
    end
    object CDSet1ca_DPRC_SUM: TFloatField
      DisplayLabel = #44048#44032#49345#44033#45572#44228#50529
      FieldKind = fkCalculated
      FieldName = 'ca_DPRC_SUM'
      Calculated = True
    end
    object CDSet1ca_REMAIN_NM: TFloatField
      DisplayLabel = #51092#51316#44032#50529
      FieldKind = fkCalculated
      FieldName = 'ca_REMAIN_NM'
      Calculated = True
    end
    object CDSet1ENDUYR: TIntegerField
      DisplayLabel = #45236#50857#45380#49688
      FieldName = 'ENDUYR'
    end
    object CDSet1REMAIN_MM: TIntegerField
      DisplayLabel = #51092#50668#44060#50900#49688
      FieldName = 'REMAIN_MM'
    end
    object CDSet1ACCT_CD: TStringField
      DisplayLabel = #44228#51221#53076#46300
      FieldName = 'ACCT_CD'
      Size = 9
    end
    object CDSet1ASSET_OPER_DEPT: TStringField
      DisplayLabel = #49324#50857#48512#49436#53076#46300
      FieldName = 'ASSET_OPER_DEPT'
      Size = 5
    end
    object CDSet1ASSET_FRCT_CD: TStringField
      DisplayLabel = #51088#49328#48516#47448#53076#46300
      FieldName = 'ASSET_FRCT_CD'
      Size = 6
    end
    object CDSet1MODEL_NM: TStringField
      DisplayLabel = #47932#54408#47749
      FieldName = 'MODEL_NM'
      Size = 60
    end
    object CDSet1SZ: TStringField
      DisplayLabel = #44508#44201
      FieldName = 'SZ'
      Size = 30
    end
    object CDSet1ASSET_ACQ_CD: TStringField
      DisplayLabel = #52712#46301#44396#48516#53076#46300
      FieldName = 'ASSET_ACQ_CD'
      Size = 2
    end
    object CDSet1ASSET_USE_DEPT: TStringField
      FieldName = 'ASSET_USE_DEPT'
      Size = 5
    end
    object CDSet1PRE_DPRC_SUM: TBCDField
      FieldName = 'PRE_DPRC_SUM'
      Precision = 32
      Size = 2
    end
    object CDSet1MED_ACCOUNT_YN: TStringField
      FieldName = 'MED_ACCOUNT_YN'
      Size = 1
    end
  end
end
