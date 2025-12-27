object frmRecalc: TfrmRecalc
  Left = 211
  Top = 194
  BorderStyle = bsSingle
  Caption = #51116#44256#49688#47049' '#51116#44228#49328' '#51089#50629
  ClientHeight = 334
  ClientWidth = 618
  Color = clBtnFace
  Font.Charset = HANGEUL_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = #44404#47548#52404
  Font.Style = []
  FormStyle = fsMDIChild
  KeyPreview = True
  OldCreateOrder = False
  Position = poScreenCenter
  Visible = True
  OnClose = FormClose
  OnCreate = FormCreate
  OnKeyDown = FormKeyDown
  PixelsPerInch = 96
  TextHeight = 13
  object Bevel1: TBevel
    Left = 8
    Top = 12
    Width = 349
    Height = 273
    Shape = bsFrame
  end
  object Shape1: TShape
    Left = 88
    Top = 292
    Width = 517
    Height = 4
    Brush.Color = clYellow
  end
  object Label1: TLabel
    Left = 20
    Top = 23
    Width = 68
    Height = 16
    Caption = #49324#50857#48512#49436
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = #44404#47548#52404
    Font.Style = [fsBold]
    ParentFont = False
    Transparent = True
  end
  object Label2: TLabel
    Left = 20
    Top = 51
    Width = 68
    Height = 16
    Caption = #44288#47532#48512#49436
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = #44404#47548#52404
    Font.Style = [fsBold]
    ParentFont = False
    Transparent = True
  end
  object Label3: TLabel
    Left = 20
    Top = 98
    Width = 68
    Height = 16
    Caption = #47932#54408#53076#46300
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = #44404#47548#52404
    Font.Style = [fsBold]
    ParentFont = False
    Transparent = True
  end
  object Label4: TLabel
    Left = 20
    Top = 128
    Width = 68
    Height = 16
    Caption = #44592#51456#51068#51088
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = #44404#47548#52404
    Font.Style = [fsBold]
    ParentFont = False
    Transparent = True
  end
  object Label5: TLabel
    Left = 194
    Top = 128
    Width = 9
    Height = 16
    Caption = '~'
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = #44404#47548#52404
    Font.Style = [fsBold]
    ParentFont = False
    Transparent = True
  end
  object edtDept: TEdit
    Left = 92
    Top = 21
    Width = 53
    Height = 21
    Color = clInfoBk
    Ctl3D = False
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clBlack
    Font.Height = -15
    Font.Name = #44404#47548#52404
    Font.Style = [fsBold]
    ImeName = #54620#44397#50612'('#54620#44544')'
    MaxLength = 5
    ParentCtl3D = False
    ParentFont = False
    TabOrder = 0
    OnExit = edtDeptExit
  end
  object stxDept: TStaticText
    Left = 148
    Top = 21
    Width = 201
    Height = 21
    AutoSize = False
    BorderStyle = sbsSingle
    Color = clInfoBk
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clWindowText
    Font.Height = -16
    Font.Name = #44404#47548#52404
    Font.Style = [fsBold]
    ParentColor = False
    ParentFont = False
    TabOrder = 1
  end
  object cboMgt: TComboBox
    Left = 91
    Top = 49
    Width = 62
    Height = 21
    Style = csDropDownList
    ImeName = #54620#44397#50612'('#54620#44544')'
    ItemHeight = 13
    MaxLength = 5
    TabOrder = 2
    OnChange = cboMgtChange
  end
  object stxMgt: TStaticText
    Left = 152
    Top = 49
    Width = 197
    Height = 21
    AutoSize = False
    BorderStyle = sbsSingle
    Color = clInfoBk
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clBlack
    Font.Height = -16
    Font.Name = #44404#47548#52404
    Font.Style = [fsBold]
    ParentColor = False
    ParentFont = False
    TabOrder = 3
  end
  object edtCd: TEdit
    Left = 92
    Top = 96
    Width = 60
    Height = 21
    ImeName = #54620#44397#50612'('#54620#44544')'
    MaxLength = 7
    TabOrder = 4
  end
  object edtSub: TEdit
    Left = 152
    Top = 96
    Width = 25
    Height = 21
    ImeName = #54620#44397#50612'('#54620#44544')'
    MaxLength = 2
    TabOrder = 5
  end
  object meMsg: TMemo
    Left = 368
    Top = 12
    Width = 237
    Height = 273
    Color = clInfoBk
    ImeName = #54620#44397#50612'('#54620#44544')'
    TabOrder = 6
  end
  object btnRun: TBitBtn
    Left = 440
    Top = 304
    Width = 75
    Height = 25
    Caption = #44228#49328
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = #44404#47548#52404
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 7
    OnClick = btnRunClick
    Glyph.Data = {
      76010000424D7601000000000000760000002800000020000000100000000100
      04000000000000010000120B0000120B00001000000000000000000000000000
      800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
      FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00300130000031
      00333773F77777FF7733331000909000133333377737F777FF33330098F0F890
      0333337733F733F77F33370980FFF08907333373373F373373F33099FFFFFFF9
      903337F3F373F33FF7F33090F000FF00903337F73337F37737F3B099FFF0FFF9
      90B3373F33F7F3F33733070980F0F0890703337FF737F7337F33BB0098F0F890
      0BB33F77FF3733377FFF000009999900000377777FFFFF77777F088700000008
      77037F3377777773337F088887707888870373F3337773F33373B078800B0088
      70B3373FF733373FF73303700BBBBB007303337773F3F3777F33330BB0B0B0BB
      033333733737F73F73F330BB03B0B30BB0333733733733733733}
    NumGlyphs = 2
  end
  object btnClose: TBitBtn
    Left = 528
    Top = 304
    Width = 75
    Height = 25
    Caption = #51333#47308
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clRed
    Font.Height = -13
    Font.Name = #44404#47548#52404
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 8
    OnClick = btnCloseClick
    Glyph.Data = {
      76010000424D7601000000000000760000002800000020000000100000000100
      04000000000000010000130B0000130B00001000000000000000000000000000
      800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
      FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
      333333333333333333333333333333333333333FFF33FF333FFF339993370733
      999333777FF37FF377733339993000399933333777F777F77733333399970799
      93333333777F7377733333333999399933333333377737773333333333990993
      3333333333737F73333333333331013333333333333777FF3333333333910193
      333333333337773FF3333333399000993333333337377737FF33333399900099
      93333333773777377FF333399930003999333337773777F777FF339993370733
      9993337773337333777333333333333333333333333333333333333333333333
      3333333333333333333333333333333333333333333333333333}
    NumGlyphs = 2
  end
  object dtpFrom: TDateTimePicker
    Left = 96
    Top = 126
    Width = 97
    Height = 21
    Date = 36452.729069791670000000
    Time = 36452.729069791670000000
    ImeName = #54620#44397#50612'('#54620#44544')'
    TabOrder = 9
  end
  object dtpTo: TDateTimePicker
    Left = 205
    Top = 126
    Width = 97
    Height = 21
    Date = 36452.729069791670000000
    Time = 36452.729069791670000000
    ImeName = #54620#44397#50612'('#54620#44544')'
    TabOrder = 10
  end
  object rg_cls: TRadioGroup
    Left = 27
    Top = 181
    Width = 294
    Height = 78
    Caption = #47932#54408#44396#48516
    Columns = 3
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = #44404#47548#52404
    Font.Style = []
    ItemIndex = 0
    Items.Strings = (
      #51068#48152#50557#54408
      #53685#44228#50557#54408
      #51068#48152#47932#54408)
    ParentFont = False
    TabOrder = 11
  end
  object Memo1: TMemo
    Left = 312
    Top = 176
    Width = 185
    Height = 89
    ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
    Lines.Strings = (
      'Memo1')
    TabOrder = 12
  end
  object ADOQuery1: TADOQuery
    Connection = DM0.ADOConnection1
    Parameters = <>
    Left = 304
    Top = 96
  end
end
