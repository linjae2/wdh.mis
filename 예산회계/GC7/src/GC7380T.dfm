object GC7380S: TGC7380S
  Left = 51
  Top = 131
  Width = 917
  Height = 587
  Caption = 'GC7380S - '#49324#50629#51109#48324' '#44048#44032#49345#44033#54788#54889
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
  object Panel2: TPanel
    Left = 0
    Top = 98
    Width = 909
    Height = 394
    Align = alClient
    TabOrder = 0
    object DBGrid1: TDBGrid
      Left = 1
      Top = 1
      Width = 907
      Height = 392
      Align = alClient
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
      TabOrder = 0
      TitleFont.Charset = HANGEUL_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -12
      TitleFont.Name = #44404#47548#52404
      TitleFont.Style = []
      Columns = <
        item
          Expanded = False
          FieldName = 'CODANME'
          Title.Caption = #49324#50629#51109
          Width = 45
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'ACCT_CD'
          Title.Alignment = taCenter
          Title.Caption = #44228#51221
          Width = 45
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'ASSET_USE_DEPT'
          Title.Alignment = taCenter
          Title.Caption = #53076#46300
          Width = 70
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'DEPT_NM'
          Title.Alignment = taCenter
          Title.Caption = #52293#51076#54924#44228#45800#50948#47749
          Width = 140
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'MGTNO'
          Title.Alignment = taCenter
          Title.Caption = #51216#49688
          Width = 50
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'ACQ_PRC'
          Title.Alignment = taCenter
          Title.Caption = #52712#46301#44552#50529
          Width = 105
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'ca_gichodprc'
          Title.Alignment = taCenter
          Title.Caption = #44592#52488#49345#44033#48708
          Width = 105
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'ca_currdprc'
          Title.Alignment = taCenter
          Title.Caption = #45817#44592#49345#44033#48708
          Width = 105
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'ca_sum'
          Title.Alignment = taCenter
          Title.Caption = #49345#44033#48708#45572#44228
          Width = 105
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'ca_remain'
          Title.Alignment = taCenter
          Title.Caption = #48120#49345#44033#51092#50529
          Width = 105
          Visible = True
        end>
    end
  end
  object Panel3: TPanel
    Left = 0
    Top = 492
    Width = 909
    Height = 61
    Align = alBottom
    TabOrder = 1
    object BitBtnEnd: TBitBtn
      Left = 800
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
      Left = 12
      Top = 11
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
      Left = 113
      Top = 11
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
  end
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 909
    Height = 98
    Align = alTop
    Caption = 'Panel1'
    TabOrder = 2
    object Label1: TLabel
      Left = 489
      Top = 45
      Width = 48
      Height = 12
      Caption = #52376#47532#44592#44036
    end
    object Label3: TLabel
      Left = 220
      Top = 44
      Width = 48
      Height = 12
      Caption = #44228#51221#44284#47785
    end
    object Label26: TLabel
      Left = 220
      Top = 14
      Width = 48
      Height = 12
      Caption = #44288#47532#48512#49436
    end
    object Label4: TLabel
      Left = 375
      Top = 45
      Width = 7
      Height = 13
      Caption = '~'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label5: TLabel
      Left = 220
      Top = 72
      Width = 48
      Height = 12
      Caption = #49324' '#50629' '#51109
    end
    object Label6: TLabel
      Left = 490
      Top = 74
      Width = 48
      Height = 12
      Caption = #52712#46301#45380#46020
    end
    object Label8: TLabel
      Left = 634
      Top = 45
      Width = 7
      Height = 13
      Caption = '~'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object dtp_f: TDateTimePicker
      Left = 555
      Top = 40
      Width = 69
      Height = 20
      Date = 36172.402612731480000000
      Format = 'yyyy-MM'
      Time = 36172.402612731480000000
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 0
    end
    object dtp_t: TDateTimePicker
      Left = 651
      Top = 40
      Width = 71
      Height = 20
      Date = 36172.402612731480000000
      Format = 'yyyy-MM'
      Time = 36172.402612731480000000
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 1
    end
    object BitBtnSel: TBitBtn
      Left = 791
      Top = 38
      Width = 100
      Height = 40
      Caption = #51312#54924
      TabOrder = 2
      OnClick = BitBtnSelClick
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
    object cbo_acct_f: TComboBox
      Left = 287
      Top = 40
      Width = 84
      Height = 21
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ItemHeight = 13
      ParentFont = False
      TabOrder = 3
      OnClick = cbo_acct_fClick
    end
    object cbo_acct_t: TComboBox
      Left = 388
      Top = 40
      Width = 82
      Height = 21
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ItemHeight = 13
      ParentFont = False
      TabOrder = 4
    end
    object DBLCBoxCUFA: TDBLookupComboBox
      Left = 287
      Top = 10
      Width = 125
      Height = 21
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'COST_UNT'
      ListField = 'DEPT_NM'
      ParentFont = False
      TabOrder = 5
      OnClick = DBLCBoxCUFAClick
      OnKeyDown = DBLCBoxCUFAKeyDown
    end
    object DBLCBox101: TDBLookupComboBox
      Left = 323
      Top = 69
      Width = 130
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'CCD'
      ListField = 'CODNAME'
      ListSource = GC7DMS.DS07
      TabOrder = 6
      OnClick = DBLCBox101Click
      OnKeyDown = DBLCBox101KeyDown
    end
    object rg1: TRadioGroup
      Left = 17
      Top = 35
      Width = 185
      Height = 53
      Caption = #50577#49885#49440#53469
      ItemIndex = 1
      Items.Strings = (
        #52293#51076#54924#44228#45800#50948#48324#54788#54889
        #44228#51221#48324#51665#44228#54788#54889)
      TabOrder = 7
    end
    object ed_hospi: TEdit
      Left = 287
      Top = 69
      Width = 37
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 8
      OnKeyPress = ed_hospiKeyPress
    end
    object UpDown1: TUpDown
      Left = 605
      Top = 72
      Width = 15
      Height = 20
      Associate = ed_acq_yr
      Min = 1990
      Max = 2100
      Position = 2000
      TabOrder = 9
      Thousands = False
    end
    object ed_acq_yr: TEdit
      Left = 556
      Top = 72
      Width = 49
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 10
      Text = '2000'
    end
    object bbtnDateSelector: TBitBtn
      Left = 726
      Top = 40
      Width = 20
      Height = 20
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
  object DS1: TDataSource
    DataSet = CDSet1
    Left = 128
    Top = 145
  end
  object CDSet1: TADOQuery
    Connection = GC7DMS.ADOConnection1
    OnCalcFields = CDSet1CalcFields
    Parameters = <>
    Left = 248
    Top = 186
    object CDSet1ASSET_USE_DEPT: TStringField
      FieldName = 'ASSET_USE_DEPT'
    end
    object CDSet1ACQ_PRC: TFloatField
      FieldName = 'ACQ_PRC'
      DisplayFormat = '#,##0'
    end
    object CDSet1ACCT_CD: TStringField
      FieldName = 'ACCT_CD'
    end
    object CDSet1PRE_DPRC_SUM: TFloatField
      FieldName = 'PRE_DPRC_SUM'
      DisplayFormat = '#,##0'
    end
    object CDSet1DPRC01: TFloatField
      FieldName = 'DPRC01'
    end
    object CDSet1DPRC02: TFloatField
      FieldName = 'DPRC02'
    end
    object CDSet1DPRC03: TFloatField
      FieldName = 'DPRC03'
    end
    object CDSet1DPRC04: TFloatField
      FieldName = 'DPRC04'
    end
    object CDSet1DPRC05: TFloatField
      FieldName = 'DPRC05'
    end
    object CDSet1DPRC06: TFloatField
      FieldName = 'DPRC06'
    end
    object CDSet1DPRC07: TFloatField
      FieldName = 'DPRC07'
    end
    object CDSet1DPRC08: TFloatField
      FieldName = 'DPRC08'
    end
    object CDSet1DPRC09: TFloatField
      FieldName = 'DPRC09'
    end
    object CDSet1DPRC10: TFloatField
      FieldName = 'DPRC10'
    end
    object CDSet1DPRC11: TFloatField
      FieldName = 'DPRC11'
    end
    object CDSet1DPRC12: TFloatField
      FieldName = 'DPRC12'
    end
    object CDSet1ca_gichodprc: TFloatField
      FieldKind = fkCalculated
      FieldName = 'ca_gichodprc'
      DisplayFormat = '#,##0'
      Calculated = True
    end
    object CDSet1ca_currdprc: TFloatField
      FieldKind = fkCalculated
      FieldName = 'ca_currdprc'
      DisplayFormat = '#,##0'
      Calculated = True
    end
    object CDSet1ca_sum: TFloatField
      FieldKind = fkCalculated
      FieldName = 'ca_sum'
      DisplayFormat = '#,##0'
      Calculated = True
    end
    object CDSet1ca_remain: TFloatField
      FieldKind = fkCalculated
      FieldName = 'ca_remain'
      DisplayFormat = '#,##0'
      Calculated = True
    end
    object CDSet1DEPT_NM: TStringField
      FieldName = 'DEPT_NM'
      Size = 50
    end
    object CDSet1HOSPI: TStringField
      FieldName = 'HOSPI'
    end
    object CDSet1MGTNO: TIntegerField
      FieldName = 'MGTNO'
      DisplayFormat = '#,##0'
    end
    object CDSet1CODANME: TStringField
      FieldName = 'CODANME'
    end
    object CDSet1ACCT_NM: TStringField
      FieldName = 'ACCT_NM'
    end
  end
end
