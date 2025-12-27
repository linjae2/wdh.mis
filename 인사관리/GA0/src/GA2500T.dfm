object GA2500S: TGA2500S
  Left = 53
  Top = 75
  BorderStyle = bsSingle
  Caption = 'GA2500S '#52292#50857#54633#44201#51088#51312#54924
  ClientHeight = 571
  ClientWidth = 932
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
  object Panel3: TPanel
    Left = 0
    Top = 0
    Width = 933
    Height = 574
    Caption = 'Panel3'
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = #44404#47548#52404
    Font.Style = []
    ParentFont = False
    TabOrder = 0
    object DBGrid1: TDBGrid
      Left = 1
      Top = 83
      Width = 931
      Height = 490
      Align = alClient
      DataSource = DS1
      ImeName = #54620#44397#50612'('#54620#44544')'
      Options = [dgTitles, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
      ReadOnly = True
      TabOrder = 1
      TitleFont.Charset = HANGEUL_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -13
      TitleFont.Name = #44404#47548#52404
      TitleFont.Style = []
      OnDrawColumnCell = DBGrid1DrawColumnCell
      OnTitleClick = DBGrid1TitleClick
      Columns = <
        item
          Expanded = False
          FieldName = 'EXMNO'
          Title.Alignment = taCenter
          Title.Font.Charset = HANGEUL_CHARSET
          Title.Font.Color = clNavy
          Title.Font.Height = -12
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = [fsBold]
          Width = 70
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'NM'
          Title.Alignment = taCenter
          Title.Font.Charset = HANGEUL_CHARSET
          Title.Font.Color = clNavy
          Title.Font.Height = -12
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = [fsBold]
          Width = 94
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'SSN_BIRTH'
          Title.Alignment = taCenter
          Title.Font.Charset = HANGEUL_CHARSET
          Title.Font.Color = clNavy
          Title.Font.Height = -12
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = [fsBold]
          Width = 69
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'LuSCHOOL'
          Title.Alignment = taCenter
          Title.Font.Charset = HANGEUL_CHARSET
          Title.Font.Color = clNavy
          Title.Font.Height = -12
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = [fsBold]
          Width = 100
          Visible = True
        end
        item
          Alignment = taCenter
          Expanded = False
          FieldName = 'BOHUN_YN'
          Title.Alignment = taCenter
          Title.Font.Charset = HANGEUL_CHARSET
          Title.Font.Color = clNavy
          Title.Font.Height = -12
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = [fsBold]
          Width = 96
          Visible = True
        end
        item
          Alignment = taCenter
          Expanded = False
          FieldName = 'EXM_AVR'
          Title.Alignment = taCenter
          Title.Font.Charset = HANGEUL_CHARSET
          Title.Font.Color = clNavy
          Title.Font.Height = -12
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = [fsBold]
          Width = 96
          Visible = True
        end
        item
          Alignment = taCenter
          Expanded = False
          FieldName = 'INTV_TEST_AVR'
          Title.Alignment = taCenter
          Title.Font.Charset = HANGEUL_CHARSET
          Title.Font.Color = clNavy
          Title.Font.Height = -12
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = [fsBold]
          Width = 124
          Visible = True
        end
        item
          Alignment = taCenter
          Expanded = False
          FieldName = 'INTV_TEST_RKNG'
          Title.Alignment = taCenter
          Title.Font.Charset = HANGEUL_CHARSET
          Title.Font.Color = clNavy
          Title.Font.Height = -12
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = [fsBold]
          Width = 43
          Visible = True
        end
        item
          Alignment = taCenter
          Expanded = False
          FieldName = 'INTV_TEST_PASS'
          Title.Alignment = taCenter
          Title.Font.Charset = HANGEUL_CHARSET
          Title.Font.Color = clNavy
          Title.Font.Height = -12
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = [fsBold]
          Width = 71
          Visible = True
        end
        item
          Alignment = taCenter
          Expanded = False
          FieldName = 'PTEST_PASSYN'
          Title.Alignment = taCenter
          Title.Font.Charset = HANGEUL_CHARSET
          Title.Font.Color = clNavy
          Title.Font.Height = -12
          Title.Font.Name = #44404#47548#52404
          Title.Font.Style = [fsBold]
          Width = 97
          Visible = True
        end>
    end
    object GroupBox1: TGroupBox
      Left = 1
      Top = 1
      Width = 931
      Height = 82
      Align = alTop
      TabOrder = 0
      object Label2: TLabel
        Left = 31
        Top = 26
        Width = 38
        Height = 13
        Caption = #45380' '#46020
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label3: TLabel
        Left = 153
        Top = 26
        Width = 38
        Height = 13
        Caption = #52264' '#49688
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label10: TLabel
        Left = 259
        Top = 26
        Width = 38
        Height = 13
        Caption = #51649' '#51333
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label1: TLabel
        Left = 465
        Top = 26
        Width = 38
        Height = 13
        Caption = #48516' '#50556
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label11: TLabel
        Left = 673
        Top = 26
        Width = 38
        Height = 13
        Caption = #51649' '#44553
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label6: TLabel
        Left = 9
        Top = 57
        Width = 60
        Height = 13
        Caption = #49324#51221#44208#44284
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label8: TLabel
        Left = 166
        Top = 57
        Width = 60
        Height = 13
        Caption = #49888#44160#44208#44284
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
      end
      object SpinYr: TSpinEdit
        Left = 72
        Top = 23
        Width = 57
        Height = 22
        MaxLength = 4
        MaxValue = 2090
        MinValue = 1980
        TabOrder = 0
        Value = 2004
      end
      object SpinWorkAt: TSpinEdit
        Left = 195
        Top = 23
        Width = 49
        Height = 22
        MaxLength = 1
        MaxValue = 15
        MinValue = 1
        TabOrder = 1
        Value = 1
      end
      object DBLCBoxJob: TDBLookupComboBox
        Left = 301
        Top = 23
        Width = 145
        Height = 21
        ImeName = #54620#44397#50612'('#54620#44544')'
        KeyField = 'CCD'
        ListField = 'CODNAME'
        ListSource = DS005
        TabOrder = 2
        OnClick = DBLCBoxJobClick
        OnExit = DBLCBoxJobClick
      end
      object DBLCBoxField: TDBLookupComboBox
        Left = 509
        Top = 23
        Width = 145
        Height = 21
        ImeName = #54620#44397#50612'('#54620#44544')'
        KeyField = 'CCD'
        ListField = 'CODNAME'
        ListSource = GADMCOS.DS006
        TabOrder = 3
        OnKeyDown = DBLCBoxFieldKeyDown
      end
      object DBLCBoxPos: TDBLookupComboBox
        Left = 715
        Top = 23
        Width = 145
        Height = 21
        ImeName = #54620#44397#50612'('#54620#44544')'
        KeyField = 'POSRK_CD'
        ListField = 'NM'
        ListSource = GADMCOS.DS0507
        TabOrder = 4
      end
      object bbt_close: TBitBtn
        Left = 571
        Top = 51
        Width = 80
        Height = 25
        Caption = #51333#47308'(&X)'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 5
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
      object bbt_print: TBitBtn
        Left = 391
        Top = 51
        Width = 80
        Height = 25
        Caption = #51064#49604'(&P)'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 6
        OnClick = bbt_printClick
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
      object bbt_find: TBitBtn
        Left = 310
        Top = 51
        Width = 80
        Height = 25
        Caption = #51312#54924'(&F)'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 7
        OnClick = bbt_findClick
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
      object Panel2: TPanel
        Left = 0
        Top = -1
        Width = 107
        Height = 19
        BevelOuter = bvNone
        Caption = #51312#54924#51312#44148
        Color = clNavy
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 8
      end
      object cbxIpass: TComboBox
        Left = 72
        Top = 53
        Width = 73
        Height = 21
        Style = csDropDownList
        ImeName = #54620#44397#50612'('#54620#44544')'
        ItemHeight = 13
        TabOrder = 9
        Items.Strings = (
          #54633#44201
          #48520#54633#44201)
      end
      object cbxPpass: TComboBox
        Left = 231
        Top = 53
        Width = 73
        Height = 21
        Style = csDropDownList
        ImeName = #54620#44397#50612'('#54620#44544')'
        ItemHeight = 13
        TabOrder = 10
        Items.Strings = (
          ''
          #54633#44201
          #48520#54633#44201)
      end
      object bbn_EXCEL: TBitBtn
        Left = 472
        Top = 51
        Width = 98
        Height = 25
        Caption = '&EXCEL'#48320#54872
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 11
        OnClick = bbn_EXCELClick
        Glyph.Data = {
          76010000424D7601000000000000760000002800000020000000100000000100
          04000000000000010000130B0000130B00001000000000000000000000000000
          800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333303
          333333333333337FF3333333333333903333333333333377FF33333333333399
          03333FFFFFFFFF777FF3000000999999903377777777777777FF0FFFF0999999
          99037F3337777777777F0FFFF099999999907F3FF777777777770F00F0999999
          99037F773777777777730FFFF099999990337F3FF777777777330F00FFFFF099
          03337F773333377773330FFFFFFFF09033337F3FF3FFF77733330F00F0000003
          33337F773777777333330FFFF0FF033333337F3FF7F3733333330F08F0F03333
          33337F7737F7333333330FFFF003333333337FFFF77333333333000000333333
          3333777777333333333333333333333333333333333333333333}
        NumGlyphs = 2
      end
    end
  end
  object DS1: TDataSource
    DataSet = CDSet1
    Left = 323
    Top = 130
  end
  object CDSet005: TADOQuery
    Connection = GADMCOS.ADOConn
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT'
      '    DISTINCT B.JOBTYPE_CD CCD,'
      '    A.CODEGUBN CODEGUBN,'
      '    A.CODNAME CODNAME,'
      '    A.ETC ETC,'
      '    ISNULL(A.SORT,0) SORT,'
      '    A.YN YN'
      'FROM CCCODEST A, GARECNOT B'
      'WHERE A.CODEGUBN = '#39'005'#39
      'AND A.CCD = B.JOBTYPE_CD'
      'ORDER BY SORT, CODNAME')
    Left = 70
    Top = 130
    object StringField1: TStringField
      FieldName = 'CCD'
    end
    object StringField2: TStringField
      FieldName = 'CODEGUBN'
    end
    object StringField3: TStringField
      FieldName = 'CODNAME'
    end
    object StringField4: TStringField
      FieldName = 'ETC'
    end
    object BCDField1: TBCDField
      FieldName = 'SORT'
      Precision = 18
      Size = 0
    end
    object StringField5: TStringField
      FieldName = 'YN'
    end
  end
  object DS005: TDataSource
    DataSet = CDSet005
    Left = 120
    Top = 130
  end
  object CDSet1: TADOQuery
    Connection = GADMCOS.ADOConn
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'SELECT * FROM GATESTET ')
    Left = 264
    Top = 130
    object CDSet1YR: TStringField
      Tag = 1
      DisplayLabel = #45380#46020
      FieldName = 'YR'
      Size = 4
    end
    object CDSet1EXP_WORKAT: TBCDField
      Tag = 1
      DisplayLabel = #52264#49688
      FieldName = 'EXP_WORKAT'
      Precision = 16
      Size = 2
    end
    object CDSet1EXMNO: TStringField
      Tag = 1
      DisplayLabel = #49688#54744#48264#54840
      FieldName = 'EXMNO'
    end
    object CDSet1NM: TStringField
      Tag = 1
      DisplayLabel = #49457#47749
      FieldName = 'NM'
      Size = 10
    end
    object CDSet1SSN_BIRTH: TStringField
      Tag = 1
      DisplayLabel = #49373#45380#50900#51068
      FieldName = 'SSN_BIRTH'
      Size = 8
    end
    object CDSet1LuSCHOOL: TStringField
      Tag = 1
      DisplayLabel = #52636#49888#54617#44368
      FieldKind = fkLookup
      FieldName = 'LuSCHOOL'
      LookupDataSet = GADMCOS.CDSet001
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'LST_SCHOOL_NM'
      Lookup = True
    end
    object CDSet1BOHUN_YN: TStringField
      Tag = 1
      DisplayLabel = #48372#54984#45824#49345#50668#48512
      FieldName = 'BOHUN_YN'
    end
    object CDSet1EXM_AVR: TBCDField
      Tag = 1
      DisplayLabel = #54596#44592#49884#54744#51216#49688
      FieldName = 'EXM_AVR'
      Precision = 12
      Size = 0
    end
    object CDSet1INTV_TEST_AVR: TBCDField
      Tag = 1
      DisplayLabel = #47732#51217#49892#44592#49884#54744#51216#49688
      FieldName = 'INTV_TEST_AVR'
      Precision = 12
      Size = 0
    end
    object CDSet1INTV_TEST_RKNG: TBCDField
      Tag = 1
      DisplayLabel = #49437#52264
      FieldName = 'INTV_TEST_RKNG'
      Precision = 12
      Size = 0
    end
    object CDSet1INTV_TEST_PASS: TStringField
      Tag = 1
      DisplayLabel = #49324#51221#44208#44284
      FieldName = 'INTV_TEST_PASS'
    end
    object CDSet1PTEST_PASSYN: TStringField
      Tag = 1
      DisplayLabel = #49888#44160#54633#44201#50668#48512
      FieldName = 'PTEST_PASSYN'
    end
    object CDSet1JOBTYPE_CD: TStringField
      FieldName = 'JOBTYPE_CD'
      Size = 4
    end
    object CDSet1POSRK_CD: TStringField
      FieldName = 'POSRK_CD'
      Size = 4
    end
    object CDSet1FIELD_CD: TStringField
      FieldName = 'FIELD_CD'
    end
    object CDSet1LST_SCHOOL_NM: TStringField
      FieldName = 'LST_SCHOOL_NM'
    end
    object CDSet1SUBJECT_CD: TStringField
      FieldName = 'SUBJECT_CD'
    end
    object CDSet1ADDPTS: TBCDField
      FieldName = 'ADDPTS'
      Precision = 12
      Size = 0
    end
    object CDSet1NEC_SBJT_CD: TStringField
      FieldName = 'NEC_SBJT_CD'
    end
    object CDSet1ENG_SBJT_CD: TStringField
      FieldName = 'ENG_SBJT_CD'
    end
    object CDSet1SELECT_SBJT_CD: TStringField
      FieldName = 'SELECT_SBJT_CD'
    end
    object CDSet1EXM_RSLT_NEC: TBCDField
      FieldName = 'EXM_RSLT_NEC'
      Precision = 12
      Size = 0
    end
    object CDSet1EXM_RSLT_ENG: TBCDField
      FieldName = 'EXM_RSLT_ENG'
      Precision = 12
      Size = 0
    end
    object CDSet1EXM_RSLT_SELECT: TBCDField
      FieldName = 'EXM_RSLT_SELECT'
      Precision = 12
      Size = 0
    end
    object CDSet1EXM_TOTAL: TBCDField
      FieldName = 'EXM_TOTAL'
      Precision = 12
      Size = 0
    end
    object CDSet1EXM_RKNG: TBCDField
      FieldName = 'EXM_RKNG'
      Precision = 12
      Size = 0
    end
    object CDSet1EXM_PASS: TStringField
      FieldName = 'EXM_PASS'
    end
    object CDSet1FACE_TEST_T: TBCDField
      FieldName = 'FACE_TEST_T'
      Precision = 12
      Size = 0
    end
    object CDSet1PRAC_TEST_T: TBCDField
      FieldName = 'PRAC_TEST_T'
      Precision = 12
      Size = 0
    end
    object CDSet1INTV_TEST_T: TBCDField
      FieldName = 'INTV_TEST_T'
      Precision = 12
      Size = 0
    end
    object CDSet1EDIT_DTE: TStringField
      FieldName = 'EDIT_DTE'
      Size = 10
    end
    object CDSet1EDIT_ID: TStringField
      FieldName = 'EDIT_ID'
      Size = 5
    end
  end
end
