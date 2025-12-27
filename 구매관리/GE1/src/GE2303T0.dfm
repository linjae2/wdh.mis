object GE2303S0: TGE2303S0
  Left = 268
  Top = 205
  BorderStyle = bsSingle
  Caption = 'GE2303S0-'#45225#54408#51648#49884' '#48120#51060#54665' '#54788#54889' '#51312#54924
  ClientHeight = 643
  ClientWidth = 868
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
  PixelsPerInch = 96
  TextHeight = 13
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 868
    Height = 85
    Align = alTop
    TabOrder = 0
    object rg_DelayDate: TRadioGroup
      Left = 316
      Top = 3
      Width = 183
      Height = 72
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ItemIndex = 1
      Items.Strings = (
        #51648#52404#51068'        '#51068' '#51060#54616
        #51204' '#52404)
      ParentFont = False
      TabOrder = 4
      OnClick = rg_DelayDateClick
    end
    object bbt_Exit: TBitBtn
      Left = 695
      Top = 15
      Width = 96
      Height = 53
      Caption = #51333#47308'(&X)'
      TabOrder = 1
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
    object bbt_Query: TBitBtn
      Left = 567
      Top = 15
      Width = 96
      Height = 53
      Caption = #51312#54924'(&F)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clRed
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 0
      OnClick = bbt_QueryClick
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
    object GroupBox1: TGroupBox
      Left = 10
      Top = 3
      Width = 297
      Height = 72
      TabOrder = 2
      object CheckBox_Send: TCheckBox
        Left = 8
        Top = 16
        Width = 113
        Height = 22
        Caption = #45225#54408#51648#49884#48264#54840
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        TabOrder = 0
        OnClick = CheckBox_SendClick
      end
      object CheckBox_Vendor: TCheckBox
        Left = 8
        Top = 48
        Width = 97
        Height = 17
        Caption = #44277#44553#52376#53076#46300
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        TabOrder = 1
        OnClick = CheckBox_VendorClick
      end
      object StaticText1: TStaticText
        Left = 120
        Top = 14
        Width = 13
        Height = 20
        BorderStyle = sbsSunken
        Caption = 'R'
        Color = clWhite
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentColor = False
        ParentFont = False
        TabOrder = 2
      end
      object Edit_Dept: TEdit
        Left = 140
        Top = 14
        Width = 41
        Height = 21
        ImeName = #54620#44397#50612'('#54620#44544')'
        TabOrder = 3
      end
      object SpinEdit_Yr: TSpinEdit
        Left = 184
        Top = 14
        Width = 52
        Height = 22
        MaxValue = 0
        MinValue = 0
        TabOrder = 4
        Value = 2004
      end
      object Edit_Seq: TEdit
        Left = 238
        Top = 14
        Width = 47
        Height = 21
        ImeName = #54620#44397#50612'('#54620#44544')'
        MaxLength = 5
        TabOrder = 5
      end
      object Edit_Vendor: TEdit
        Left = 120
        Top = 43
        Width = 66
        Height = 21
        ImeName = #54620#44397#50612'('#54620#44544')'
        MaxLength = 5
        TabOrder = 6
      end
    end
    object SpinEdit_Delay: TSpinEdit
      Left = 387
      Top = 18
      Width = 50
      Height = 22
      MaxLength = 3
      MaxValue = 100
      MinValue = 0
      TabOrder = 3
      Value = 0
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 85
    Width = 868
    Height = 558
    Align = alClient
    Caption = '  '
    TabOrder = 1
    object DBGrid1: TDBGrid
      Left = 1
      Top = 1
      Width = 866
      Height = 200
      Align = alTop
      DataSource = DS_NoSend
      ImeName = #54620#44397#50612'('#54620#44544')'
      Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
      ParentShowHint = False
      ShowHint = False
      TabOrder = 0
      TitleFont.Charset = HANGEUL_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -13
      TitleFont.Name = #44404#47548#52404
      TitleFont.Style = []
      Columns = <
        item
          Color = 14286847
          Expanded = False
          FieldName = 'CaSendNo'
          Title.Alignment = taCenter
          Title.Caption = #51648#49884#48264#54840
          Width = 135
          Visible = True
        end
        item
          Color = 14286847
          Expanded = False
          FieldName = 'CONT_DTE'
          Title.Alignment = taCenter
          Title.Caption = #48156#54665#51068#51088
          Width = 104
          Visible = True
        end
        item
          Color = 14286847
          Expanded = False
          FieldName = 'CONT_EDTE'
          Title.Alignment = taCenter
          Title.Caption = #45225#54408#51068#51088
          Width = 88
          Visible = True
        end
        item
          Alignment = taCenter
          Color = 14286847
          Expanded = False
          FieldName = 'DelayDate'
          Title.Caption = #51648#52404#51068#51088
          Visible = True
        end
        item
          Color = 14286847
          Expanded = False
          FieldName = 'LuVendorNm'
          Title.Alignment = taCenter
          Title.Caption = #44277#44553#52376#47749
          Width = 211
          Visible = True
        end
        item
          Color = 14286847
          Expanded = False
          FieldName = 'MTR_CNT'
          Title.Alignment = taCenter
          Title.Caption = #54408#47785#49688
          Width = 72
          Visible = True
        end
        item
          Color = 14286847
          Expanded = False
          FieldName = 'CONT_MONY'
          Title.Alignment = taCenter
          Title.Caption = #44552#50529
          Width = 99
          Visible = True
        end>
    end
    object DBGrid2: TDBGrid
      Left = 1
      Top = 224
      Width = 866
      Height = 333
      Align = alClient
      DataSource = DS_NoSendMtr
      ImeName = #54620#44397#50612'('#54620#44544')'
      Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
      TabOrder = 1
      TitleFont.Charset = HANGEUL_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -13
      TitleFont.Name = #44404#47548#52404
      TitleFont.Style = []
      Columns = <
        item
          Color = 16768477
          Expanded = False
          FieldName = 'A_MTR_CD'
          Title.Alignment = taCenter
          Title.Caption = #47932#54408#53076#46300
          Width = 87
          Visible = True
        end
        item
          Color = 16768477
          Expanded = False
          FieldName = 'B_MTR_NM_KOR'
          Title.Alignment = taCenter
          Title.Caption = #47932#54408#47749
          Width = 299
          Visible = True
        end
        item
          Color = 16768477
          Expanded = False
          FieldName = 'B_SZ'
          Title.Alignment = taCenter
          Title.Caption = #44508#44201
          Width = 128
          Visible = True
        end
        item
          Color = 16768477
          Expanded = False
          FieldName = 'B_UNT'
          Title.Alignment = taCenter
          Title.Caption = #45800#50948
          Width = 62
          Visible = True
        end
        item
          Color = 16768477
          Expanded = False
          FieldName = 'A_CONT_POINT_QTY'
          Title.Alignment = taCenter
          Title.Caption = #51648#49884#49688#47049
          Width = 92
          Visible = True
        end
        item
          Color = 16768477
          Expanded = False
          FieldName = 'A_PUTIN_SUM_QTY'
          Title.Alignment = taCenter
          Title.Caption = #51077#44256#49688#47049
          Width = 70
          Visible = True
        end
        item
          Color = 16768477
          Expanded = False
          FieldName = 'A_LST_PUTIN_DTE'
          Title.Alignment = taCenter
          Title.Caption = #52572#51333#51077#44256#51068#51088
          Width = 97
          Visible = True
        end>
    end
    object Panel5: TPanel
      Left = 1
      Top = 201
      Width = 866
      Height = 23
      Align = alTop
      Caption = '  '
      TabOrder = 2
      object Label1: TLabel
        Left = 4
        Top = 4
        Width = 189
        Height = 13
        Caption = #45225#54408#51648#49884#48324' '#47932#54408' '#48120#51060#54665' '#54788#54889
      end
    end
  end
  object DS_NoSend: TDataSource
    DataSet = CDSet_NoSend
    OnDataChange = DS_NoSendDataChange
    Left = 404
    Top = 209
  end
  object DS_NoSendMtr: TDataSource
    DataSet = CDSet_NoSendMtr
    Left = 396
    Top = 369
  end
  object CDSet_NoSend: TADOQuery
    Connection = DM0.ADOConnection1
    OnCalcFields = CDSet_NoSend_backupCalcFields
    Parameters = <>
    Left = 504
    Top = 205
    object CDSet_NoSendCONT_SEND_CD: TStringField
      FieldName = 'CONT_SEND_CD'
    end
    object CDSet_NoSendDEPT_CD: TStringField
      FieldName = 'DEPT_CD'
    end
    object CDSet_NoSendYR: TStringField
      FieldName = 'YR'
    end
    object CDSet_NoSendCONT_DTE: TStringField
      FieldName = 'CONT_DTE'
    end
    object CDSet_NoSendCONT_EDTE: TStringField
      FieldName = 'CONT_EDTE'
    end
    object CDSet_NoSendVENDOR_CD: TStringField
      FieldName = 'VENDOR_CD'
    end
    object CDSet_NoSendMTR_CNT: TIntegerField
      FieldName = 'MTR_CNT'
    end
    object CDSet_NoSendCONT_MONY: TFloatField
      FieldName = 'CONT_MONY'
      DisplayFormat = '#,##0.'
    end
    object CDSet_NoSendCaSendNo: TStringField
      FieldKind = fkCalculated
      FieldName = 'CaSendNo'
      Calculated = True
    end
    object CDSet_NoSendCaDelayDay: TIntegerField
      FieldKind = fkCalculated
      FieldName = 'CaDelayDay'
      Calculated = True
    end
    object CDSet_NoSendLuVendorNm: TStringField
      FieldKind = fkLookup
      FieldName = 'LuVendorNm'
      LookupDataSet = DM1.CDSet_VendorNm
      LookupKeyFields = 'VENDOR_CD'
      LookupResultField = 'VENDOR_NM'
      KeyFields = 'VENDOR_CD'
      Lookup = True
    end
    object CDSet_NoSendSEQ: TFloatField
      FieldName = 'SEQ'
    end
    object CDSet_NoSendDelayDate: TFloatField
      FieldName = 'DelayDate'
    end
  end
  object CDSet_NoSendMtr: TADOQuery
    Connection = DM0.ADOConnection1
    Parameters = <>
    Left = 489
    Top = 374
  end
end
