object GC4200S: TGC4200S
  Left = 47
  Top = 86
  BorderStyle = bsSingle
  Caption = 'GC4200S  '#44428#48264#54840#51068#46988#51312#54924
  ClientHeight = 600
  ClientWidth = 1002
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
  OnCreate = FormCreate
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 1002
    Height = 41
    Align = alTop
    TabOrder = 0
    object Label1: TLabel
      Left = 32
      Top = 14
      Width = 42
      Height = 13
      Caption = #49324#50629#51109
    end
    object Label3: TLabel
      Left = 458
      Top = 14
      Width = 28
      Height = 13
      Caption = #48516#44592
    end
    object Label4: TLabel
      Left = 320
      Top = 14
      Width = 56
      Height = 13
      Caption = #54924#44228#45380#46020
    end
    object UpDown1: TUpDown
      Left = 438
      Top = 11
      Width = 12
      Height = 21
      Associate = Med_Quarter
      Min = 1
      Max = 4
      Position = 1
      TabOrder = 0
    end
    object DBCHospi: TDBLookupComboBox
      Left = 79
      Top = 11
      Width = 143
      Height = 21
      ImeName = #54620#44397#50612'('#54620#44544')'
      KeyField = 'CCD'
      ListField = 'CODNAME'
      ListSource = GCCmnDMS.DS07
      TabOrder = 1
      OnKeyDown = BackKeyDown
      OnKeyPress = EnterKeyPress
    end
    object Med_FisYr: TMaskEdit
      Left = 380
      Top = 11
      Width = 41
      Height = 21
      EditMask = '9999;0;_'
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 4
      TabOrder = 2
      OnKeyPress = EnterKeyPress
    end
    object Med_Quarter: TEdit
      Left = 421
      Top = 11
      Width = 17
      Height = 21
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 3
      Text = '1'
      OnKeyPress = EnterKeyPress
    end
    object BitBtnSel: TBitBtn
      Left = 907
      Top = 7
      Width = 85
      Height = 30
      Hint = #51312#44148#50640' '#47582#45716' '#51088#47308#47484' '#51312#54924#54616#44256' '#50630#51004#47732' '#49888#44508#46321#47197#54624#49688' '#51080#49845#45768#45796'.'
      Caption = #51312#54924'(&F)'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlue
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 4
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
  end
  object Panel2: TPanel
    Left = 0
    Top = 41
    Width = 1002
    Height = 518
    Align = alClient
    TabOrder = 1
    object DBGrid1: TDBGrid
      Left = 1
      Top = 1
      Width = 1000
      Height = 516
      Align = alClient
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
      TabOrder = 0
      TitleFont.Charset = HANGEUL_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -13
      TitleFont.Name = #44404#47548#52404
      TitleFont.Style = []
      OnKeyPress = EnterKeyPress
      Columns = <
        item
          Expanded = False
          FieldName = 'LuHospi'
          ReadOnly = True
          Title.Alignment = taCenter
          Title.Caption = #49324#50629#51109
          Visible = True
        end
        item
          Alignment = taCenter
          Expanded = False
          FieldName = 'BOOK_NO'
          ReadOnly = True
          Title.Alignment = taCenter
          Title.Caption = #44428#48264#54840
          Width = 50
          Visible = True
        end
        item
          Alignment = taCenter
          Expanded = False
          FieldName = 'BUY_YN'
          ReadOnly = True
          Title.Alignment = taCenter
          Title.Caption = #47588#51077#44396#48516
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'TOT_CNT'
          ReadOnly = True
          Title.Alignment = taCenter
          Title.Caption = #52509#44148#49688
          Width = 65
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'VENDOR_CD'
          ReadOnly = True
          Title.Alignment = taCenter
          Title.Caption = #50629#52404#49688
          Width = 63
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'T1'
          ReadOnly = True
          Title.Alignment = taCenter
          Title.Caption = #51221#49345
          Width = 61
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'T2'
          ReadOnly = True
          Title.Alignment = taCenter
          Title.Caption = #51201#49436
          Width = 65
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'T3'
          ReadOnly = True
          Title.Alignment = taCenter
          Title.Caption = #50689#49464
          Width = 70
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'T4'
          ReadOnly = True
          Title.Alignment = taCenter
          Title.Caption = #48520#44277#51228
          Width = 70
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'SUP_MONY'
          ReadOnly = True
          Title.Alignment = taCenter
          Title.Caption = #44277#44553#44032#50529
          Width = 141
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'TAX'
          ReadOnly = True
          Title.Alignment = taCenter
          Title.Caption = #49464#50529
          Width = 118
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'MONY'
          ReadOnly = True
          Title.Alignment = taCenter
          Title.Caption = #52509#44552#50529
          Width = 117
          Visible = True
        end>
    end
  end
  object Panel3: TPanel
    Left = 0
    Top = 559
    Width = 1002
    Height = 41
    Align = alBottom
    TabOrder = 2
    object BitBtnEnd: TBitBtn
      Left = 907
      Top = 6
      Width = 85
      Height = 30
      Hint = #51089#50629#51012' '#51333#47308#54633#45768#45796'.'
      Caption = #51333#47308'(&X)'
      ParentShowHint = False
      ShowHint = True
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
    AutoEdit = False
    DataSet = CDSet1
    Left = 88
    Top = 96
  end
  object CDSet1: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      ' select /*+ rule */'
      '        HOSPI,'
      '        BOOK_NO ,'
      
        '        (case BUY_YN WHEN '#39'1'#39' THEN '#39#47588#52636#39' WHEN '#39'2'#39' THEN '#39#47588#51077#39' else ' +
        #39#39' END) BUY_YN,'
      '        COUNT(*)                  TOT_CNT,'
      '        COUNT(VENDOR_CD)          VENDOR_CD,'
      
        '        COUNT(CASE MTR_CLS_CD WHEN '#39'1'#39' THEN MTR_CLS_CD ELSE '#39#39' E' +
        'ND) T1,'
      
        '        COUNT(CASE MTR_CLS_CD WHEN '#39'2'#39' THEN MTR_CLS_CD ELSE '#39#39' E' +
        'ND) T2,'
      
        '        COUNT(CASE MTR_CLS_CD WHEN '#39'3'#39' THEN MTR_CLS_CD ELSE '#39#39' E' +
        'ND) T3,'
      
        '        COUNT(CASE MTR_CLS_CD WHEN '#39'4'#39' THEN MTR_CLS_CD ELSE '#39#39' E' +
        'ND) T4,'
      '        ISNULL(SUM(SUP_MONY), 0)  SUP_MONY ,'
      '        ISNULL(SUM(TAX),  0)      TAX ,'
      '        ISNULL(SUM(MONY), 0)      MONY'
      '   from GCTAXBLT'
      '  where HOSPI like  '#39'%'#39
      '    and FIS_YR  = '#39'2004'#39
      '    and QUARTER = '#39'2'#39
      '    and BOOK_NO > 0'
      '    and SEQNO   > 0'
      '  group by HOSPI, BOOK_NO, BUY_YN')
    Left = 64
    Top = 97
    object CDSet1LuHospi: TStringField
      DisplayWidth = 10
      FieldKind = fkLookup
      FieldName = 'LuHospi'
      LookupDataSet = GCCmnDMS.CDSet07
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'HOSPI'
      LookupCache = True
      Lookup = True
    end
    object CDSet1HOSPI: TStringField
      FieldName = 'HOSPI'
      Size = 1
    end
    object CDSet1BOOK_NO: TIntegerField
      DisplayWidth = 8
      FieldName = 'BOOK_NO'
    end
    object CDSet1BUY_YN: TStringField
      FieldName = 'BUY_YN'
      Size = 4
    end
    object CDSet1TOT_CNT: TIntegerField
      FieldName = 'TOT_CNT'
      DisplayFormat = '#,##0'
    end
    object CDSet1VENDOR_CD: TIntegerField
      FieldName = 'VENDOR_CD'
      DisplayFormat = '#,##0'
    end
    object CDSet1T1: TIntegerField
      FieldName = 'T1'
      DisplayFormat = '#,##0'
    end
    object CDSet1T2: TIntegerField
      FieldName = 'T2'
      DisplayFormat = '#,##0'
    end
    object CDSet1T3: TIntegerField
      FieldName = 'T3'
      DisplayFormat = '#,##0'
    end
    object CDSet1T4: TIntegerField
      FieldName = 'T4'
      DisplayFormat = '#,##0'
    end
    object CDSet1SUP_MONY: TBCDField
      DisplayWidth = 30
      FieldName = 'SUP_MONY'
      DisplayFormat = '\#,##0'
      Precision = 32
      Size = 2
    end
    object CDSet1TAX: TBCDField
      DisplayWidth = 30
      FieldName = 'TAX'
      DisplayFormat = '\#,##0'
      Precision = 32
      Size = 2
    end
    object CDSet1MONY: TBCDField
      DisplayWidth = 30
      FieldName = 'MONY'
      DisplayFormat = '\#,##0'
      Precision = 32
      Size = 2
    end
  end
end
