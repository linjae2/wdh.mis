object GE4401S0: TGE4401S0
  Left = 240
  Top = 160
  BorderStyle = bsSingle
  Caption = 'GE4401S0 '#47932#54408#48324' '#45225#54408#51648#49884' '#51060#54665#54788#54889
  ClientHeight = 541
  ClientWidth = 818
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
  object Panel2: TPanel
    Left = 0
    Top = 0
    Width = 818
    Height = 73
    Align = alTop
    BevelInner = bvLowered
    TabOrder = 0
    object Panel1: TPanel
      Left = 2
      Top = 2
      Width = 814
      Height = 71
      Align = alTop
      TabOrder = 0
      object Label1: TLabel
        Left = 16
        Top = 17
        Width = 57
        Height = 13
        Alignment = taRightJustify
        AutoSize = False
        Caption = #44592'   '#44036
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label3: TLabel
        Left = 180
        Top = 17
        Width = 7
        Height = 13
        Alignment = taRightJustify
        Caption = '~'
      end
      object Label7: TLabel
        Left = 16
        Top = 44
        Width = 61
        Height = 13
        Alignment = taRightJustify
        AutoSize = False
        Caption = #47932#54408#53076#46300
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label2: TLabel
        Left = 298
        Top = 15
        Width = 48
        Height = 13
        Alignment = taRightJustify
        AutoSize = False
        Caption = #47932#54408#47749
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label4: TLabel
        Left = 303
        Top = 45
        Width = 39
        Height = 13
        Alignment = taRightJustify
        AutoSize = False
        Caption = #44508' '#44201
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label5: TLabel
        Left = 522
        Top = 45
        Width = 37
        Height = 13
        Alignment = taRightJustify
        AutoSize = False
        Caption = #45800' '#50948
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
      end
      object DBText1: TDBText
        Left = 350
        Top = 14
        Width = 273
        Height = 17
        Color = 14411752
        DataField = 'C_MTR_NM_KOR'
        DataSource = DS_CONT
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlue
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentColor = False
        ParentFont = False
      end
      object DBText2: TDBText
        Left = 350
        Top = 43
        Width = 165
        Height = 17
        Color = 14411752
        DataField = 'C_SZ'
        DataSource = DS_CONT
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlue
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentColor = False
        ParentFont = False
      end
      object DBText3: TDBText
        Left = 563
        Top = 43
        Width = 60
        Height = 17
        Color = 14411752
        DataField = 'C_UNT'
        DataSource = DS_CONT
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlue
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentColor = False
        ParentFont = False
      end
      object DTP_F: TDateTimePicker
        Left = 82
        Top = 13
        Width = 95
        Height = 21
        Date = 36116.429973148150000000
        Time = 36116.429973148150000000
        ImeName = #54620#44397#50612'('#54620#44544')'
        TabOrder = 0
      end
      object DTP_T: TDateTimePicker
        Left = 191
        Top = 13
        Width = 95
        Height = 21
        Date = 36116.429973148150000000
        Time = 36116.429973148150000000
        ImeName = #54620#44397#50612'('#54620#44544')'
        TabOrder = 1
      end
      object bbt_Exit: TBitBtn
        Left = 719
        Top = 11
        Width = 88
        Height = 48
        Caption = #51333#47308'(&X)'
        TabOrder = 2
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
        Left = 633
        Top = 12
        Width = 85
        Height = 48
        Caption = #51312#54924'(&F)'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clRed
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        TabOrder = 3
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
      object Edit_MtrCd: TEdit
        Left = 82
        Top = 40
        Width = 65
        Height = 21
        HideSelection = False
        ImeName = #54620#44397#50612'('#54620#44544')'
        MaxLength = 7
        TabOrder = 4
      end
      object Edit_Subcd: TEdit
        Left = 150
        Top = 40
        Width = 21
        Height = 21
        HideSelection = False
        ImeName = #54620#44397#50612'('#54620#44544')'
        MaxLength = 2
        TabOrder = 5
        Text = '01'
      end
    end
  end
  object DBGrid1: TDBGrid
    Left = 0
    Top = 73
    Width = 818
    Height = 468
    Align = alClient
    DataSource = DS_CONT
    ImeName = #54620#44397#50612'('#54620#44544')'
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
    ParentShowHint = False
    ShowHint = False
    TabOrder = 1
    TitleFont.Charset = HANGEUL_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -13
    TitleFont.Name = #44404#47548#52404
    TitleFont.Style = []
    Columns = <
      item
        Alignment = taCenter
        Color = 14286847
        Expanded = False
        FieldName = 'A_CONT_EDTE'
        Title.Alignment = taCenter
        Title.Caption = #45225#54408#51068#51088
        Width = 84
        Visible = True
      end
      item
        Alignment = taCenter
        Color = 14286847
        Expanded = False
        FieldName = 'CONT_SEND_NO'
        Title.Alignment = taCenter
        Title.Caption = #45225#54408#51648#49884#48264#54840
        Width = 149
        Visible = True
      end
      item
        Alignment = taCenter
        Color = 14286847
        Expanded = False
        FieldName = 'LuDeptNm'
        Title.Alignment = taCenter
        Title.Caption = #48512#49436#47749
        Width = 102
        Visible = True
      end
      item
        Color = 14286847
        Expanded = False
        FieldName = 'LuVendorNm'
        Title.Alignment = taCenter
        Title.Caption = #44144#47000#52376
        Width = 121
        Visible = True
      end
      item
        Color = 14286847
        Expanded = False
        FieldName = 'B_CONT_POINT_QTY'
        Title.Alignment = taCenter
        Title.Caption = #45225#54408#51648#49884#47049
        Width = 85
        Visible = True
      end
      item
        Alignment = taCenter
        Color = 14286847
        Expanded = False
        FieldName = 'CaPutInNo'
        Title.Alignment = taCenter
        Title.Caption = #51077#44256#48264#54840
        Width = 154
        Visible = True
      end
      item
        Color = 14286847
        Expanded = False
        FieldName = 'E_QTY'
        Title.Alignment = taCenter
        Title.Caption = #51077#44256#49688#47049
        Visible = True
      end>
  end
  object DS_CONT: TDataSource
    DataSet = CDSet_CON
    Left = 488
    Top = 144
  end
  object CDSet_CON: TADOQuery
    Connection = DM0.ADOConnection1
    OnCalcFields = CDSet_CON_backupCalcFields
    Parameters = <>
    Left = 616
    Top = 152
    object CDSet_CONA_CONT_EDTE: TStringField
      FieldName = 'A_CONT_EDTE'
    end
    object CDSet_CONA_CNSLT_NO: TStringField
      FieldName = 'A_CNSLT_NO'
    end
    object CDSet_CONA_DEPT_CD: TStringField
      FieldName = 'A_DEPT_CD'
    end
    object CDSet_CONA_VENDOR_CD: TStringField
      FieldName = 'A_VENDOR_CD'
    end
    object CDSet_CONA_PUTIN_NO: TStringField
      FieldName = 'A_PUTIN_NO'
    end
    object CDSet_CONE_QTY: TFloatField
      FieldName = 'E_QTY'
      DisplayFormat = '#,##0.##'
    end
    object CDSet_CONB_CONT_POINT_QTY: TFloatField
      FieldName = 'B_CONT_POINT_QTY'
      DisplayFormat = '#,##0.##'
    end
    object CDSet_CONC_ASSET_CLS: TStringField
      FieldName = 'C_ASSET_CLS'
    end
    object CDSet_CONC_MTR_CD: TStringField
      FieldName = 'C_MTR_CD'
    end
    object CDSet_CONC_MTR_SUBCD: TStringField
      FieldName = 'C_MTR_SUBCD'
    end
    object CDSet_CONC_SZ: TStringField
      FieldName = 'C_SZ'
      Size = 30
    end
    object CDSet_CONC_UNT: TStringField
      FieldName = 'C_UNT'
    end
    object CDSet_CONC_MTR_NM_KOR: TStringField
      FieldName = 'C_MTR_NM_KOR'
      Size = 50
    end
    object CDSet_CONLuDeptNm: TStringField
      FieldKind = fkLookup
      FieldName = 'LuDeptNm'
      LookupDataSet = DM1.CDSet_Dept
      LookupKeyFields = 'DEPT_CD'
      LookupResultField = 'DEPT_NM'
      KeyFields = 'A_DEPT_CD'
      Lookup = True
    end
    object CDSet_CONLuVendorNm: TStringField
      FieldKind = fkLookup
      FieldName = 'LuVendorNm'
      LookupDataSet = DM1.CDSet_VendorNm
      LookupKeyFields = 'VENDOR_CD'
      LookupResultField = 'VENDOR_NM'
      KeyFields = 'A_VENDOR_CD'
      Lookup = True
    end
    object CDSet_CONCaPutInNo: TStringField
      FieldKind = fkCalculated
      FieldName = 'CaPutInNo'
      Calculated = True
    end
    object CDSet_CONCONT_SEND_NO: TStringField
      FieldName = 'CONT_SEND_NO'
    end
  end
end
