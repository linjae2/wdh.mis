object GC3170S: TGC3170S
  Left = 362
  Top = 191
  BorderIcons = [biSystemMenu, biMaximize]
  BorderStyle = bsSingle
  Caption = 'GC3170S '#44033#51333' '#50696#44552#54788#54889' '#51312#54924
  ClientHeight = 592
  ClientWidth = 952
  Color = clBtnFace
  Font.Charset = HANGEUL_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = #44404#47548#52404
  Font.Style = []
  FormStyle = fsMDIChild
  KeyPreview = True
  OldCreateOrder = True
  Position = poScreenCenter
  Visible = True
  OnClose = FormClose
  OnCreate = FormCreate
  OnKeyDown = FormKeyDown
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 12
  object pn_input: TPanel
    Left = 0
    Top = 0
    Width = 952
    Height = 61
    Align = alTop
    TabOrder = 1
    object Label6: TLabel
      Left = 17
      Top = 36
      Width = 36
      Height = 12
      Caption = #49324#50629#51109
    end
    object Label17: TLabel
      Left = 209
      Top = 28
      Width = 24
      Height = 24
      Caption = #51088#44552' '#51333#47448
      WordWrap = True
    end
    object Label2: TLabel
      Left = 397
      Top = 27
      Width = 26
      Height = 24
      AutoSize = False
      Caption = #50696#44552' '#51333#47785
      WordWrap = True
    end
    object Label4: TLabel
      Left = 619
      Top = 29
      Width = 29
      Height = 26
      AutoSize = False
      Caption = #50696#52824' '#44592#44288
      WordWrap = True
    end
    object Label3: TLabel
      Left = 17
      Top = 12
      Width = 36
      Height = 12
      Caption = #44592#51456#51068
    end
    object ed_hospi: TEdit
      Left = 56
      Top = 32
      Width = 25
      Height = 20
      CharCase = ecUpperCase
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 2
      TabOrder = 0
      OnChange = ed_hospiChange
    end
    object ed_Kind: TEdit
      Left = 240
      Top = 30
      Width = 25
      Height = 20
      CharCase = ecUpperCase
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 2
      TabOrder = 1
      OnChange = ed_KindChange
    end
    object ed_Save: TEdit
      Left = 427
      Top = 29
      Width = 23
      Height = 20
      CharCase = ecUpperCase
      ImeMode = imSAlpha
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 2
      TabOrder = 2
      OnChange = ed_SaveChange
    end
    object ed_Bank: TEdit
      Left = 647
      Top = 30
      Width = 23
      Height = 20
      CharCase = ecUpperCase
      ImeMode = imSAlpha
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 2
      TabOrder = 3
      OnChange = ed_BankChange
    end
    object bbt_Select: TBitBtn
      Left = 841
      Top = 15
      Width = 100
      Height = 35
      Caption = #51312#54924'(&F)'
      TabOrder = 4
      OnClick = bbt_SelectClick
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
    object dblcombx_funds_knd: TDBLookupComboBox
      Left = 265
      Top = 30
      Width = 116
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'CCD'
      ListField = 'CODNAME'
      ListSource = GCCmnDMS.DS01
      TabOrder = 5
      OnClick = dblcombx_funds_kndClick
    end
    object dblcombx_save: TDBLookupComboBox
      Left = 450
      Top = 29
      Width = 154
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'CCD'
      ListField = 'CODNAME'
      ListSource = GCCmnDMS.DS09
      TabOrder = 6
      OnClick = dblcombx_saveClick
    end
    object dblcombx_Bank: TDBLookupComboBox
      Left = 671
      Top = 30
      Width = 154
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'CCD'
      ListField = 'CODNAME'
      ListSource = GCCmnDMS.DS08
      TabOrder = 7
      OnClick = dblcombx_BankClick
    end
    object dblcombx_hospi: TDBLookupComboBox
      Left = 80
      Top = 32
      Width = 116
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'CCD'
      ListField = 'CODNAME'
      ListSource = GCCmnDMS.DS18
      TabOrder = 8
      OnClick = dblcombx_hospiClick
    end
    object dtp_fisdte: TDateTimePicker
      Left = 56
      Top = 8
      Width = 85
      Height = 20
      Hint = #44060#49444#51068'. '#50696#52824#50896#44552' '#49328#51221' '#44592#51456' '#51068#51088#51077#45768#45796'.'
      Date = 36228.602468981480000000
      Time = 36228.602468981480000000
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 9
      OnChange = dtp_fisdteChange
    end
  end
  object Panel3: TPanel
    Left = 0
    Top = 547
    Width = 952
    Height = 45
    Align = alBottom
    TabOrder = 0
    object bbt_close: TBitBtn
      Left = 847
      Top = 5
      Width = 100
      Height = 35
      Cursor = crHandPoint
      Caption = #51333#47308'(&X)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 0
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
    object bbt_Print1: TBitBtn
      Left = 9
      Top = 5
      Width = 144
      Height = 35
      Caption = #49345#49464#54788#54889#52636#47141'(&P)'
      Enabled = False
      TabOrder = 1
      OnClick = bbt_Print1Click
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
    object bbt_print2: TBitBtn
      Left = 153
      Top = 5
      Width = 144
      Height = 35
      Caption = #51333#54633#54788#54889#52636#47141'(&O)'
      Enabled = False
      TabOrder = 2
      OnClick = bbt_print2Click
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
    object bbt_Excel: TBitBtn
      Left = 441
      Top = 5
      Width = 113
      Height = 35
      Hint = 'EXCEL'#47196' '#51200#51109#54633#45768#45796'.'
      Caption = #50641#49472#51200#51109'(&E)'
      Enabled = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 3
      OnClick = bbt_ExcelClick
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
    object BitBtn1: TBitBtn
      Left = 297
      Top = 5
      Width = 144
      Height = 35
      Caption = #50696#44552#48324#47749#49464#49436#52636#47141
      Enabled = False
      TabOrder = 4
      OnClick = bitbtn1print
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
  object pn_kbn: TPanel
    Left = 0
    Top = 61
    Width = 952
    Height = 31
    Align = alTop
    BorderWidth = 4
    TabOrder = 2
    object Label9: TLabel
      Left = 374
      Top = 10
      Width = 6
      Height = 12
      Caption = '~'
    end
    object Label1: TLabel
      Left = 12
      Top = 10
      Width = 78
      Height = 12
      Caption = #44208#44284#45236' '#51116#44160#49353
    end
    object lbl_sort: TLabel
      Left = 530
      Top = 5
      Width = 417
      Height = 21
      Align = alRight
      AutoSize = False
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object dtp_from: TDateTimePicker
      Left = 279
      Top = 6
      Width = 87
      Height = 20
      Date = 36228.602468981480000000
      Time = 36228.602468981480000000
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 0
      OnChange = dtp_fromChange
    end
    object dtp_to: TDateTimePicker
      Left = 387
      Top = 6
      Width = 86
      Height = 20
      Date = 36228.602468981480000000
      Time = 36228.602468981480000000
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 1
      OnChange = dtp_fromChange
    end
    object combx_prnKbn: TComboBox
      Left = 105
      Top = 5
      Width = 172
      Height = 20
      Style = csDropDownList
      ImeName = #54620#44397#50612'('#54620#44544')'
      ItemHeight = 12
      TabOrder = 2
      OnChange = combx_prnKbnChange
      Items.Strings = (
        #51204#52404'('#54644#51648#54252#54632')'
        #51204#52404'('#54644#51648#51228#50808')'
        #44060#49444#51068
        #47564#44592#51068
        #54644#51648#51068
        ''
        '')
    end
    object bbtnDateSelector: TBitBtn
      Left = 476
      Top = 6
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
      TabOrder = 3
      OnClick = bbtnDateSelectorClick
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 92
    Width = 952
    Height = 455
    Align = alClient
    BevelInner = bvLowered
    BorderWidth = 8
    TabOrder = 3
    object DBGrid1: TDBGrid
      Left = 10
      Top = 10
      Width = 932
      Height = 372
      Align = alClient
      BorderStyle = bsNone
      DataSource = DataSource1
      ImeName = #54620#44397#50612'('#54620#44544')'
      Options = [dgTitles, dgIndicator, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
      TabOrder = 0
      TitleFont.Charset = HANGEUL_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -12
      TitleFont.Name = #44404#47548#52404
      TitleFont.Style = []
      OnTitleClick = DBGrid1TitleClick
      Columns = <
        item
          Expanded = False
          FieldName = 'FUNDS_KND_NM'
          Title.Alignment = taCenter
          Title.Caption = #51088#44552#51333#47448
          Width = 80
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'SVG_NM'
          Title.Alignment = taCenter
          Title.Caption = #50696#44552#51333#47785
          Width = 117
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'BNK_NM'
          Title.Alignment = taCenter
          Title.Caption = #50696#52824#44592#44288
          Width = 103
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'SEQNO'
          Title.Caption = #44288#47532#48264#54840
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'ACCNO'
          Title.Alignment = taCenter
          Title.Caption = #44228#51340#48264#54840
          Width = 108
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'ACCT_NM'
          Title.Alignment = taCenter
          Title.Caption = #44228#51221#44284#47785
          Width = 125
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'CONT_DTE'
          Title.Alignment = taCenter
          Title.Caption = #44060#49444#51068
          Width = 83
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'EDTE'
          Title.Alignment = taCenter
          Title.Caption = #47564#44592#51068
          Width = 82
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'CLOSE_DTE'
          Title.Alignment = taCenter
          Title.Caption = #54644#51648#51068
          Width = 83
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'YR_RAT'
          Title.Alignment = taCenter
          Title.Caption = #50672#51060#50984
          Width = 47
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'IJA_CLS_NM'
          Title.Alignment = taCenter
          Title.Caption = #51060#51088#51648#44553#48169#49885
          Width = 88
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'CONT_MONY'
          Title.Alignment = taCenter
          Title.Caption = #44228#50557#44552#50529
          Width = 127
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'TOT_AMT'
          Title.Alignment = taCenter
          Title.Caption = #50696#52824#50896#44552
          Width = 139
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'COMMENTS'
          Title.Alignment = taCenter
          Title.Caption = #51201#50836
          Width = 262
          Visible = True
        end>
    end
    object pl_infomsg: TPanel
      Left = 10
      Top = 382
      Width = 932
      Height = 63
      Align = alBottom
      Alignment = taLeftJustify
      BorderWidth = 8
      Font.Charset = HANGEUL_CHARSET
      Font.Color = 10485760
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 1
      object Label5: TLabel
        Left = 14
        Top = 38
        Width = 52
        Height = 12
        Caption = #51088#52404#51088#44552
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clPurple
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label7: TLabel
        Left = 200
        Top = 38
        Width = 39
        Height = 12
        Caption = #52636#50672#44552
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clPurple
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label8: TLabel
        Left = 374
        Top = 38
        Width = 39
        Height = 12
        Caption = #48372#51312#44552
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clPurple
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label10: TLabel
        Left = 546
        Top = 38
        Width = 26
        Height = 12
        Caption = #44592#53440
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clPurple
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label11: TLabel
        Left = 776
        Top = 38
        Width = 26
        Height = 12
        Caption = #51204#52404
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlue
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Lb_cnt: TLabel
        Left = 915
        Top = 11
        Width = 6
        Height = 12
        Alignment = taRightJustify
        Font.Charset = HANGEUL_CHARSET
        Font.Color = 10485760
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object Pnl_FYBDS1: TPanel
        Left = 73
        Top = 34
        Width = 113
        Height = 21
        Alignment = taRightJustify
        BevelOuter = bvLowered
        BorderWidth = 4
        Color = 14342874
        TabOrder = 0
      end
      object Pnl_FYBDS2: TPanel
        Left = 245
        Top = 34
        Width = 113
        Height = 21
        Alignment = taRightJustify
        BevelOuter = bvLowered
        BorderWidth = 4
        Color = 14342874
        TabOrder = 1
      end
      object Pnl_FYBDS3: TPanel
        Left = 419
        Top = 34
        Width = 113
        Height = 21
        Alignment = taRightJustify
        BevelOuter = bvLowered
        BorderWidth = 4
        Color = 14342874
        TabOrder = 2
      end
      object Pnl_FYBDS4: TPanel
        Left = 578
        Top = 34
        Width = 113
        Height = 21
        Alignment = taRightJustify
        BevelOuter = bvLowered
        BorderWidth = 4
        Color = 14342874
        TabOrder = 3
      end
      object Pnl_FYBDS0: TPanel
        Left = 810
        Top = 34
        Width = 113
        Height = 21
        Alignment = taRightJustify
        BevelOuter = bvLowered
        BorderWidth = 4
        Color = 14342874
        TabOrder = 4
      end
    end
  end
  object DataSource1: TDataSource
    DataSet = CDSet1
    Left = 136
    Top = 144
  end
  object CDSet1: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    CursorType = ctStatic
    AfterClose = CDSet1AfterClose
    Parameters = <>
    SQL.Strings = (
      '     SELECT A.ACCNO                   ACCNO,'
      '            A.FUNDS_KND_CD            FUNDS_KND_CD,'
      '            B.CODNAME                 FUNDS_KND_NM,'
      '            A.ACCT_CD                 ACCT_CD,'
      '            C.ACCT_NM                 ACCT_NM,'
      '            A.SVG_CD                  SVG_CD,'
      '            D.CODNAME                 SVG_NM,'
      '            A.BNK_CD                  BNK_CD,'
      '            E.CODNAME                 BNK_NM,'
      '            A.SEQNO                   SEQNO ,'
      '            A.CONT_DTE                CONT_DTE,'
      '            A.EDTE                    EDTE,'
      '            A.CLOSE_DTE               CLOSE_DTE,'
      '            A.YR_RAT                  YR_RAT,'
      '            A.IJA_CLS_CD              IJA_CLS_CD,'
      '            F.CODNAME                 IJA_CLS_NM,'
      '            ISNULL(A.CONT_MONY,0)     CONT_MONY,'
      '            ISNULL(G.TOTAMT,0)        TOT_AMT,'
      '            A.COMMENTS                COMMENTS,'
      
        '            DATEDIFF(DAY, CONVERT(DATE, ISNULL(A.CLOSE_DTE, ISNU' +
        'LL(EDTE, '#39'20050505'#39'))),'
      '                          CONVERT(DATE, A.CONT_DTE) )   ACC_DTE'
      
        '       FROM CCCODEST B, GCCACCTT C, CCCODEST D, CCCODEST E, CCCO' +
        'DEST F,'
      '           ('
      '             SELECT FUNDS_KND_CD,'
      '                    SVG_CD,'
      '                    BNK_CD,'
      '                    SEQNO,'
      
        '                    ISNULL(TOT_DSUM,0) - ISNULL(TOT_CSUM,0) TOTA' +
        'MT'
      '               FROM GCMSVDYT'
      
        '              WHERE (FUNDS_KND_CD + SVG_CD + BNK_CD + SEQNO + FI' +
        'S_DTE)'
      
        '                 IN (SELECT FUNDS_KND_CD + SVG_CD + BNK_CD + SEQ' +
        'NO + MAX(FIS_DTE)'
      '                       FROM GCMSVDYT'
      '                      WHERE FIS_DTE <= '#39'9'#39
      
        '                      GROUP BY FUNDS_KND_CD,SVG_CD,BNK_CD, SEQNO' +
        ')'
      '           )  G,'
      '              GCMSVMBT A'
      '      WHERE A.FUNDS_KND_CD LIKE rtrim('#39#39') + '#39'%'#39
      '        AND A.SEQNO        LIKE rtrim('#39#39') + '#39'%'#39
      '        AND A.SVG_CD       LIKE rtrim('#39#39') + '#39'%'#39
      '        AND A.BNK_CD       LIKE rtrim('#39#39') + '#39'%'#39
      '        AND HOSPI          LIKE rtrim('#39#39') + '#39'%'#39
      '        AND A.CONT_DTE    <= '#39'9'#39
      '        AND B.CCD          = A.FUNDS_KND_CD'
      '        AND B.CODEGUBN     = '#39'106'#39
      '        AND C.ACCT_CD      = A.ACCT_CD'
      '        AND D.CCD          = A.SVG_CD'
      '        AND D.CODEGUBN     = '#39'108'#39
      '        AND E.CCD          = A.BNK_CD'
      '        AND E.CODEGUBN     = '#39'107'#39
      '        AND F.CCD          =* A.IJA_CLS_CD'
      '        AND F.CODEGUBN     = '#39'110'#39
      '        AND G.SEQNO        =* A.SEQNO'
      '        AND G.BNK_CD       =* A.BNK_CD'
      '        AND G.SVG_CD       =* A.SVG_CD'
      '        AND G.FUNDS_KND_CD =* A.FUNDS_KND_CD')
    Left = 104
    Top = 144
    object CDSet1ACCNO: TStringField
      FieldName = 'ACCNO'
      Size = 22
    end
    object CDSet1FUNDS_KND_CD: TStringField
      FieldName = 'FUNDS_KND_CD'
      Size = 2
    end
    object CDSet1FUNDS_KND_NM: TStringField
      FieldName = 'FUNDS_KND_NM'
      Size = 100
    end
    object CDSet1ACCT_CD: TStringField
      DisplayWidth = 9
      FieldName = 'ACCT_CD'
      Size = 9
    end
    object CDSet1ACCT_NM: TStringField
      FieldName = 'ACCT_NM'
      Size = 30
    end
    object CDSet1SVG_CD: TStringField
      FieldName = 'SVG_CD'
      Size = 2
    end
    object CDSet1SVG_NM: TStringField
      FieldName = 'SVG_NM'
      Size = 100
    end
    object CDSet1BNK_CD: TStringField
      FieldName = 'BNK_CD'
      Size = 2
    end
    object CDSet1BNK_NM: TStringField
      FieldName = 'BNK_NM'
      Size = 100
    end
    object CDSet1SEQNO: TStringField
      FieldName = 'SEQNO'
      Size = 5
    end
    object CDSet1CONT_DTE: TStringField
      FieldName = 'CONT_DTE'
      EditMask = '9999-99-99;0;'
      Size = 10
    end
    object CDSet1EDTE: TStringField
      FieldName = 'EDTE'
      EditMask = '9999-99-99;0;'
      Size = 10
    end
    object CDSet1CLOSE_DTE: TStringField
      FieldName = 'CLOSE_DTE'
      EditMask = '9999-99-99;0;'
      Size = 10
    end
    object CDSet1YR_RAT: TBCDField
      FieldName = 'YR_RAT'
      Precision = 4
      Size = 2
    end
    object CDSet1IJA_CLS_CD: TStringField
      FieldName = 'IJA_CLS_CD'
      Size = 2
    end
    object CDSet1IJA_CLS_NM: TStringField
      FieldName = 'IJA_CLS_NM'
      Size = 100
    end
    object CDSet1CONT_MONY: TBCDField
      FieldName = 'CONT_MONY'
      DisplayFormat = '\##,##0'
      Precision = 16
      Size = 2
    end
    object CDSet1TOT_AMT: TBCDField
      FieldName = 'TOT_AMT'
      DisplayFormat = '\##,##0'
      Precision = 17
      Size = 2
    end
    object CDSet1COMMENTS: TStringField
      FieldName = 'COMMENTS'
      Size = 200
    end
    object CDSet1ACC_DTE: TIntegerField
      FieldName = 'ACC_DTE'
    end
  end
end
