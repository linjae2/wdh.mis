object GC3160S: TGC3160S
  Left = 86
  Top = 96
  BorderIcons = [biSystemMenu, biMaximize]
  BorderStyle = bsSingle
  Caption = 'GC3160S '#51068#48324#51088#44552#50896#52380#44288#47532#45824#51109' '#51312#54924
  ClientHeight = 507
  ClientWidth = 841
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
  object Panel5: TPanel
    Left = 0
    Top = 75
    Width = 841
    Height = 392
    Align = alClient
    BevelInner = bvLowered
    BevelOuter = bvNone
    BorderWidth = 8
    TabOrder = 2
    object Panel1: TPanel
      Left = 9
      Top = 9
      Width = 823
      Height = 28
      Align = alTop
      TabOrder = 0
      object Label3: TLabel
        Left = 577
        Top = 9
        Width = 48
        Height = 12
        Caption = #51204#51068#51092#50529
      end
      object pn_pretot: TPanel
        Left = 642
        Top = 4
        Width = 178
        Height = 21
        Alignment = taRightJustify
        BevelOuter = bvNone
        BorderStyle = bsSingle
        Color = clWhite
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 0
      end
    end
    object Panel2: TPanel
      Left = 9
      Top = 357
      Width = 823
      Height = 26
      Align = alBottom
      TabOrder = 1
      object Label5: TLabel
        Left = 238
        Top = 6
        Width = 36
        Height = 12
        Caption = #54633'  '#44228
      end
      object pn_dsum: TPanel
        Left = 284
        Top = 1
        Width = 179
        Height = 21
        Alignment = taRightJustify
        BevelOuter = bvNone
        BorderStyle = bsSingle
        Color = clWhite
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 0
      end
      object pn_csum: TPanel
        Left = 463
        Top = 1
        Width = 179
        Height = 21
        Alignment = taRightJustify
        BevelOuter = bvNone
        BorderStyle = bsSingle
        Color = clWhite
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 1
      end
      object pn_tot_amt: TPanel
        Left = 642
        Top = 1
        Width = 178
        Height = 21
        Alignment = taRightJustify
        BevelOuter = bvNone
        BorderStyle = bsSingle
        Color = clWhite
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 2
      end
    end
    object sgd_data: TStringGrid
      Left = 9
      Top = 37
      Width = 823
      Height = 320
      Align = alClient
      BorderStyle = bsNone
      ColCount = 6
      DefaultColWidth = 13
      DefaultRowHeight = 17
      RowCount = 20
      Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRowSelect]
      TabOrder = 2
      OnDrawCell = sgd_dataDrawCell
      ColWidths = (
        13
        116
        152
        176
        178
        178)
    end
  end
  object pn_input: TPanel
    Left = 0
    Top = 0
    Width = 841
    Height = 75
    Align = alTop
    BevelOuter = bvNone
    TabOrder = 0
    object Label17: TLabel
      Left = 22
      Top = 12
      Width = 48
      Height = 12
      Caption = #51088#44552#51333#47448
    end
    object Label2: TLabel
      Left = 235
      Top = 12
      Width = 48
      Height = 12
      Caption = #50696#44552#51333#47785
    end
    object Label35: TLabel
      Left = 488
      Top = 12
      Width = 48
      Height = 12
      Caption = #50696#52824#44592#44288
    end
    object Panel4: TPanel
      Left = 6
      Top = 36
      Width = 710
      Height = 38
      TabOrder = 0
      object Label9: TLabel
        Left = 174
        Top = 13
        Width = 6
        Height = 12
        Caption = '~'
      end
      object Label1: TLabel
        Left = 18
        Top = 14
        Width = 48
        Height = 12
        Caption = #51312#54924#44592#44036
      end
      object Label8: TLabel
        Left = 324
        Top = 13
        Width = 48
        Height = 12
        Caption = #51312#54924#44396#48516
      end
      object dtp_from: TDateTimePicker
        Left = 80
        Top = 8
        Width = 87
        Height = 20
        Date = 36228.602468981480000000
        Time = 36228.602468981480000000
        ImeName = #54620#44397#50612'('#54620#44544')'
        TabOrder = 0
        OnChange = dtp_fromChange
      end
      object dtp_to: TDateTimePicker
        Left = 189
        Top = 8
        Width = 89
        Height = 20
        Date = 36228.602468981480000000
        Time = 36228.602468981480000000
        ImeName = #54620#44397#50612'('#54620#44544')'
        TabOrder = 1
        OnChange = dtp_fromChange
      end
      object combx_kbn: TComboBox
        Left = 386
        Top = 8
        Width = 170
        Height = 20
        Style = csDropDownList
        ImeName = #54620#44397#50612'('#54620#44544')'
        ItemHeight = 12
        TabOrder = 2
        OnChange = combx_kbnChange
        Items.Strings = (
          #51068#51088#48324
          #51068#51088'+'#50696#44552#51333#47785#48324
          #51068#51088'+'#50696#52824#44592#44288#48324)
      end
      object bbtnDateSelector: TBitBtn
        Left = 280
        Top = 8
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
    object bbt_select: TBitBtn
      Left = 732
      Top = 7
      Width = 100
      Height = 35
      Caption = #51312#54924'(&F)'
      TabOrder = 1
      OnClick = bbt_selectClick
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
    object ed_Kind: TEdit
      Left = 84
      Top = 8
      Width = 25
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 2
      TabOrder = 2
      OnChange = ed_kindChange
    end
    object dblcombx_funds_knd: TDBLookupComboBox
      Left = 110
      Top = 8
      Width = 116
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'CCD'
      ListField = 'CODNAME'
      ListSource = GCCmnDMS.DS01
      TabOrder = 3
      OnClick = dblcombx_funds_kndClick
    end
    object ed_Save: TEdit
      Left = 297
      Top = 8
      Width = 23
      Height = 20
      CharCase = ecUpperCase
      ImeMode = imSAlpha
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 2
      TabOrder = 4
      OnChange = ed_SaveChange
    end
    object dblcombx_save: TDBLookupComboBox
      Left = 321
      Top = 8
      Width = 154
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'CCD'
      ListField = 'CODNAME'
      ListSource = GCCmnDMS.DS09
      TabOrder = 5
      OnClick = dblcombx_saveClick
    end
    object ed_Bank: TEdit
      Left = 548
      Top = 8
      Width = 23
      Height = 20
      CharCase = ecUpperCase
      ImeMode = imSAlpha
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 2
      TabOrder = 6
      OnChange = ed_BankChange
    end
    object dblcombx_Bank: TDBLookupComboBox
      Left = 571
      Top = 8
      Width = 144
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'CCD'
      ListField = 'CODNAME'
      ListSource = GCCmnDMS.DS08
      TabOrder = 7
    end
  end
  object Panel3: TPanel
    Left = 0
    Top = 467
    Width = 841
    Height = 40
    Align = alBottom
    BevelOuter = bvNone
    TabOrder = 1
    object bbt_close: TBitBtn
      Left = 735
      Top = 0
      Width = 100
      Height = 35
      Cursor = crHandPoint
      Caption = #51333#47308'(&X)'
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
  end
  object CDSet1: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    Parameters = <>
    Left = 40
    Top = 101
  end
end
