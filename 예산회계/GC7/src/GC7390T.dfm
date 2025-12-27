object GC7390S: TGC7390S
  Left = 241
  Top = 148
  Width = 802
  Height = 607
  Caption = 'GC7390S - '#45236#50857#45380#49688#53685#44228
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
    Width = 794
    Height = 80
    Align = alTop
    TabOrder = 0
    object Label3: TLabel
      Left = 28
      Top = 10
      Width = 48
      Height = 12
      Caption = #44288#47532#48512#49436
    end
    object Label5: TLabel
      Left = 26
      Top = 33
      Width = 48
      Height = 12
      Caption = #44228'    '#51221
    end
    object Label7: TLabel
      Left = 26
      Top = 57
      Width = 48
      Height = 12
      Caption = #48512'    '#49436
    end
    object Label2: TLabel
      Left = 342
      Top = 32
      Width = 48
      Height = 12
      Caption = #44592#51456#45380#50900
    end
    object Label4: TLabel
      Left = 317
      Top = 57
      Width = 72
      Height = 12
      Caption = #51088#49328#48516#47448#53076#46300
    end
    object Label6: TLabel
      Left = 488
      Top = 56
      Width = 6
      Height = 12
      Caption = '~'
    end
    object DBLCBoxCUFA: TDBLookupComboBox
      Left = 83
      Top = 6
      Width = 129
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'COST_UNT'
      ListField = 'DEPT_NM'
      TabOrder = 0
      OnClick = DBLCBoxCUFAClick
    end
    object cbo_acct_f: TComboBox
      Left = 83
      Top = 29
      Width = 129
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      ItemHeight = 12
      TabOrder = 1
      Text = 'cbo_acct_f'
    end
    object BitBtnSel: TBitBtn
      Left = 670
      Top = 20
      Width = 100
      Height = 36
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
    object Edit3: TEdit
      Left = 83
      Top = 53
      Width = 63
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 3
      OnKeyPress = Edit3KeyPress
    end
    object DBLCBoxCU: TDBLookupComboBox
      Left = 146
      Top = 53
      Width = 144
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'DEPT_CD'
      ListField = 'DEPT_NM'
      ListSource = GC7DMS.DSCU
      TabOrder = 4
      OnClick = DBLCBoxCUClick
      OnKeyDown = DBLCBoxCUKeyDown
    end
    object ed_year: TEdit
      Left = 398
      Top = 27
      Width = 41
      Height = 21
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      TabOrder = 5
      Text = '1999'
    end
    object UpDown2: TUpDown
      Left = 439
      Top = 27
      Width = 15
      Height = 21
      Associate = ed_year
      Min = 1900
      Max = 2100
      Position = 1999
      TabOrder = 6
      Thousands = False
    end
    object ed_mon: TEdit
      Left = 455
      Top = 27
      Width = 25
      Height = 21
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      TabOrder = 7
      Text = '10'
    end
    object UpDown1: TUpDown
      Left = 480
      Top = 27
      Width = 15
      Height = 21
      Associate = ed_mon
      Min = 1
      Max = 12
      Position = 10
      TabOrder = 8
    end
    object ed_frct_f: TEdit
      Left = 398
      Top = 52
      Width = 84
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 9
    end
    object ed_frct_t: TEdit
      Left = 503
      Top = 52
      Width = 89
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 10
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 80
    Width = 794
    Height = 450
    Align = alClient
    TabOrder = 1
    object DBGrid1: TDBGrid
      Left = 1
      Top = 1
      Width = 792
      Height = 448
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
          FieldName = 'ASSET_OPER_DEPT'
          Title.Alignment = taCenter
          Title.Caption = #50868#50689#48512#49436#53076#46300
          Width = 93
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'lu_aseet_oper_nm'
          Title.Alignment = taCenter
          Title.Caption = #50868#50689#48512#49436#47749
          Width = 135
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'ASSET_FRCT_CD'
          Title.Alignment = taCenter
          Title.Caption = #51088#49328#48516#47448#53076#46300
          Width = 85
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'lu_frct_nm'
          Title.Alignment = taCenter
          Title.Caption = #51088#49328#48516#47448#47749
          Width = 137
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'NOT_OVER'
          Title.Alignment = taCenter
          Title.Caption = #45236#50857#45380#49688#51060#54616#48516
          Width = 107
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'OVER'
          Title.Alignment = taCenter
          Title.Caption = #45236#50857#45380#49688#52488#44284#48516
          Width = 107
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'CA_SUM'
          Title.Caption = #45236#50857#45380#49688#54633#44228
          Visible = True
        end>
    end
  end
  object Panel3: TPanel
    Left = 0
    Top = 530
    Width = 794
    Height = 50
    Align = alBottom
    TabOrder = 2
    object BitBtnEnd: TBitBtn
      Left = 686
      Top = 8
      Width = 100
      Height = 35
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
  end
  object DS1: TDataSource
    DataSet = CDSET1
    Left = 288
    Top = 153
  end
  object CDSET1: TADOQuery
    Connection = GC7DMS.ADOConnection1
    OnCalcFields = CDSET1CalcFields
    Parameters = <>
    Left = 256
    Top = 157
    object CDSET1ASSET_OPER_DEPT: TStringField
      FieldName = 'ASSET_OPER_DEPT'
    end
    object CDSET1ASSET_FRCT_CD: TStringField
      FieldName = 'ASSET_FRCT_CD'
    end
    object CDSET1lu_frct_nm: TStringField
      FieldKind = fkLookup
      FieldName = 'lu_frct_nm'
      LookupDataSet = CDSET_FRCT
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'ASSET_FRCT_CD'
      LookupCache = True
      Size = 30
      Lookup = True
    end
    object CDSET1lu_aseet_oper_nm: TStringField
      FieldKind = fkLookup
      FieldName = 'lu_aseet_oper_nm'
      LookupDataSet = GC7DMS.CDSetCU
      LookupKeyFields = 'DEPT_CD'
      LookupResultField = 'DEPT_NM'
      KeyFields = 'ASSET_OPER_DEPT'
      LookupCache = True
      Size = 30
      Lookup = True
    end
    object CDSET1CA_SUM: TFloatField
      FieldKind = fkCalculated
      FieldName = 'CA_SUM'
      Calculated = True
    end
    object CDSET1OVER1: TFloatField
      FieldName = 'OVER1'
    end
    object CDSET1NOT_OVER: TFloatField
      FieldName = 'NOT_OVER'
    end
  end
  object CDSET_FRCT: TADOQuery
    Connection = GC7DMS.ADOConnection1
    Parameters = <>
    Left = 112
    Top = 181
    object CDSET_FRCTCODEGUBN: TStringField
      FieldName = 'CODEGUBN'
    end
    object CDSET_FRCTCCD: TStringField
      FieldName = 'CCD'
    end
    object CDSET_FRCTCODNAME: TStringField
      FieldName = 'CODNAME'
    end
  end
  object DSSET1: TDataSource
    DataSet = CDSET_FRCT
    Left = 168
    Top = 185
  end
end
