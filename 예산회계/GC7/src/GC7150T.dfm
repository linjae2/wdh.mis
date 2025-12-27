object GC7150S: TGC7150S
  Left = 67
  Top = 126
  Width = 1012
  Height = 617
  Caption = 'GC7150S - '#50976#54805#51088#49328#48320#46041#54788#54889#51312#54924'('#50868#50689#48512#49436#50857')'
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
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 1004
    Height = 81
    Align = alTop
    TabOrder = 0
    object Label1: TLabel
      Left = 16
      Top = 16
      Width = 56
      Height = 13
      Caption = #44288#47532#48512#49436
    end
    object Label3: TLabel
      Left = 372
      Top = 43
      Width = 56
      Height = 13
      Caption = #51060#46041#51068#51088
    end
    object Label4: TLabel
      Left = 535
      Top = 41
      Width = 21
      Height = 13
      Caption = ' - '
    end
    object Label6: TLabel
      Left = 16
      Top = 43
      Width = 56
      Height = 13
      Caption = #50868#50689#48512#49436
    end
    object Label2: TLabel
      Left = 325
      Top = 16
      Width = 105
      Height = 13
      Caption = '('#48120#51077#47141#49884' '#51204#52404')'
    end
    object Chk1: TCheckBox
      Left = 684
      Top = 20
      Width = 81
      Height = 17
      Caption = #52712#46301#45236#50669
      TabOrder = 0
    end
    object Chk3: TCheckBox
      Left = 684
      Top = 41
      Width = 81
      Height = 17
      Caption = #52376#48516#45236#50669
      TabOrder = 1
    end
    object Chk4: TCheckBox
      Left = 772
      Top = 40
      Width = 81
      Height = 17
      Caption = #51064#44228#45236#50669
      TabOrder = 2
    end
    object Chk2: TCheckBox
      Left = 772
      Top = 20
      Width = 81
      Height = 17
      Caption = #51064#49688#45236#50669
      TabOrder = 3
    end
    object DTP1: TDateTimePicker
      Left = 436
      Top = 38
      Width = 97
      Height = 21
      Date = 36161.227944560180000000
      Time = 36161.227944560180000000
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 4
    end
    object DTP2: TDateTimePicker
      Left = 559
      Top = 38
      Width = 97
      Height = 21
      Date = 36161.227967476850000000
      Time = 36161.227967476850000000
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 5
    end
    object BitBtnSel: TBitBtn
      Left = 872
      Top = 18
      Width = 100
      Height = 40
      Caption = #51312#54924
      TabOrder = 6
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
    object DBLCBoxCUFA: TDBLookupComboBox
      Left = 140
      Top = 12
      Width = 180
      Height = 21
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'COST_UNT'
      ListField = 'DEPT_NM'
      ListSource = GCCmnDMS.DSCUFA
      ParentFont = False
      TabOrder = 7
      OnClick = DBLCBoxCUFAClick
    end
    object ed_dept1: TEdit
      Left = 83
      Top = 40
      Width = 57
      Height = 21
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 8
      OnExit = ed_dept1Exit
      OnKeyPress = ed_dept1KeyPress
    end
    object DBLCBoxCU1: TDBLookupComboBox
      Left = 140
      Top = 40
      Width = 181
      Height = 21
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'DEPT_CD'
      ListField = 'DEPT_NM'
      ListSource = GC7DMS.DSCU
      TabOrder = 9
      OnClick = DBLCBoxCU1Click
    end
    object ed_dept: TEdit
      Left = 83
      Top = 12
      Width = 57
      Height = 21
      CharCase = ecUpperCase
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 10
      OnExit = ed_deptExit
      OnKeyPress = ed_deptKeyPress
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 81
    Width = 1004
    Height = 448
    Align = alClient
    TabOrder = 1
    object DBGrid1: TDBGrid
      Left = 1
      Top = 3
      Width = 1000
      Height = 446
      DataSource = DS_1
      ImeName = #54620#44397#50612'('#54620#44544')'
      Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
      TabOrder = 0
      TitleFont.Charset = HANGEUL_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -13
      TitleFont.Name = #44404#47548#52404
      TitleFont.Style = []
      Columns = <
        item
          Expanded = False
          FieldName = 'asset_oper_dept'
          Title.Alignment = taCenter
          Title.Caption = #50868#50689#48512#49436
          Title.Font.Charset = HANGEUL_CHARSET
          Title.Font.Color = clWindowText
          Title.Font.Height = -13
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = [fsBold]
          Width = 65
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'mgtno'
          Title.Alignment = taCenter
          Title.Caption = #44288#47532#48264#54840
          Title.Font.Charset = HANGEUL_CHARSET
          Title.Font.Color = clWindowText
          Title.Font.Height = -13
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = [fsBold]
          Width = 75
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'acct_cd'
          Title.Alignment = taCenter
          Title.Caption = #44228#51221
          Title.Font.Charset = HANGEUL_CHARSET
          Title.Font.Color = clWindowText
          Title.Font.Height = -13
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = [fsBold]
          Width = 60
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'seqno'
          Title.Alignment = taCenter
          Title.Caption = #49692#48264
          Title.Font.Charset = HANGEUL_CHARSET
          Title.Font.Color = clWindowText
          Title.Font.Height = -13
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = [fsBold]
          Width = 30
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'model_nm'
          Title.Alignment = taCenter
          Title.Caption = #47932#54408#47749
          Title.Font.Charset = HANGEUL_CHARSET
          Title.Font.Color = clWindowText
          Title.Font.Height = -13
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = [fsBold]
          Width = 170
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'sz'
          Title.Alignment = taCenter
          Title.Caption = #44508#44201
          Title.Font.Charset = HANGEUL_CHARSET
          Title.Font.Color = clWindowText
          Title.Font.Height = -13
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = [fsBold]
          Width = 100
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'enduyr'
          Title.Alignment = taCenter
          Title.Caption = #45380#49688
          Title.Font.Charset = HANGEUL_CHARSET
          Title.Font.Color = clWindowText
          Title.Font.Height = -13
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = [fsBold]
          Width = 50
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'acq_dte'
          Title.Alignment = taCenter
          Title.Caption = #52712#46301#51068#51088
          Title.Font.Charset = HANGEUL_CHARSET
          Title.Font.Color = clWindowText
          Title.Font.Height = -13
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = [fsBold]
          Width = 80
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'acq_prc'
          Title.Alignment = taCenter
          Title.Caption = #52712#46301#44552#50529
          Title.Font.Charset = HANGEUL_CHARSET
          Title.Font.Color = clWindowText
          Title.Font.Height = -13
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = [fsBold]
          Width = 80
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'mv_dte'
          Title.Alignment = taCenter
          Title.Caption = #51060#46041#51068#51088
          Title.Font.Charset = HANGEUL_CHARSET
          Title.Font.Color = clWindowText
          Title.Font.Height = -13
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = [fsBold]
          Width = 80
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'old_cost_unt'
          Title.Alignment = taCenter
          Title.Caption = #51064#44228#48512#49436
          Title.Font.Charset = HANGEUL_CHARSET
          Title.Font.Color = clWindowText
          Title.Font.Height = -13
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = [fsBold]
          Width = 65
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'new_cost_unt'
          Title.Alignment = taCenter
          Title.Caption = #51064#49688#48512#49436
          Title.Font.Charset = HANGEUL_CHARSET
          Title.Font.Color = clWindowText
          Title.Font.Height = -13
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = [fsBold]
          Width = 65
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'chk'
          Title.Alignment = taCenter
          Title.Caption = #45236#50669
          Title.Font.Charset = HANGEUL_CHARSET
          Title.Font.Color = clWindowText
          Title.Font.Height = -13
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = [fsBold]
          Width = 50
          Visible = True
        end>
    end
    object Memo1: TMemo
      Left = 296
      Top = 176
      Width = 601
      Height = 201
      ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
      Lines.Strings = (
        'Memo1')
      TabOrder = 1
      Visible = False
    end
  end
  object Panel3: TPanel
    Left = 0
    Top = 529
    Width = 1004
    Height = 61
    Align = alBottom
    TabOrder = 2
    object BitBtnEnd: TBitBtn
      Left = 894
      Top = 10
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
      Left = 8
      Top = 10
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
    object BtnPrint: TBitBtn
      Left = 109
      Top = 10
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
  object DS_1: TDataSource
    DataSet = CDSET_1
    Left = 232
    Top = 185
  end
  object CDSET_1: TADOQuery
    Connection = GC7DMS.ADOConnection1
    Parameters = <>
    Left = 184
    Top = 185
    object CDSET_1mgtno: TStringField
      FieldName = 'mgtno'
    end
    object CDSET_1model_nm: TStringField
      FieldName = 'model_nm'
      Size = 60
    end
    object CDSET_1sz: TStringField
      FieldName = 'sz'
    end
    object CDSET_1enduyr: TIntegerField
      FieldName = 'enduyr'
    end
    object CDSET_1asset_oper_dept: TStringField
      FieldName = 'asset_oper_dept'
    end
    object CDSET_1acq_dte: TStringField
      FieldName = 'acq_dte'
      EditMask = '####/##/##;0;_'
    end
    object CDSET_1acq_prc: TFloatField
      FieldName = 'acq_prc'
      DisplayFormat = '#,##0'
    end
    object CDSET_1mv_dte: TStringField
      FieldName = 'mv_dte'
      EditMask = '####/##/##;0;_'
    end
    object CDSET_1old_cost_unt: TStringField
      FieldName = 'old_cost_unt'
    end
    object CDSET_1new_cost_unt: TStringField
      FieldName = 'new_cost_unt'
    end
    object CDSET_1chk: TStringField
      FieldName = 'chk'
    end
    object CDSET_1seqno: TIntegerField
      FieldName = 'seqno'
    end
    object CDSET_1acct_cd: TStringField
      FieldName = 'acct_cd'
    end
  end
end
