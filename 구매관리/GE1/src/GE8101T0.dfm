object GE8101S0: TGE8101S0
  Left = 443
  Top = 139
  Width = 400
  Height = 523
  Caption = 'GE8101S0 - '#51204#54364#48264#54840' '#51312#54924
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
  PixelsPerInch = 96
  TextHeight = 13
  object Panel1: TPanel
    Left = 0
    Top = 439
    Width = 392
    Height = 50
    Align = alBottom
    Caption = ' '
    TabOrder = 0
    object BBExit: TBitBtn
      Left = 144
      Top = 5
      Width = 96
      Height = 41
      Hint = #51333#47308
      Caption = #51333#47308'(&X)'
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      OnClick = BBExitClick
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
  object Panel2: TPanel
    Left = 0
    Top = 0
    Width = 392
    Height = 439
    Align = alClient
    TabOrder = 1
    object dbgd_SlipNo: TDBGrid
      Left = 1
      Top = 58
      Width = 390
      Height = 380
      Align = alClient
      DataSource = DS_SlipNo
      ImeName = #54620#44397#50612'('#54620#44544')'
      Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
      TabOrder = 0
      TitleFont.Charset = HANGEUL_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -13
      TitleFont.Name = #44404#47548#52404
      TitleFont.Style = []
      OnTitleClick = dbgd_SlipNoTitleClick
      Columns = <
        item
          Color = clSilver
          Expanded = False
          FieldName = 'SLP_CLS'
          Title.Caption = #51204#54364#44396#48516
          Width = 34
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'DEPT_CD'
          Title.Caption = #48512#49436#53076#46300
          Width = 74
          Visible = True
        end
        item
          Color = clBtnFace
          Expanded = False
          FieldName = 'LuDeptNm'
          Title.Alignment = taCenter
          Title.Caption = #48512#49436#47749
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'YR'
          Title.Alignment = taCenter
          Title.Caption = #45380#46020
          Width = 47
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'SEQ'
          Title.Caption = #52572#51333'SEQ'
          Width = 59
          Visible = True
        end>
    end
    object Panel3: TPanel
      Left = 1
      Top = 1
      Width = 390
      Height = 57
      Align = alTop
      TabOrder = 1
      object Label1: TLabel
        Left = 12
        Top = 9
        Width = 56
        Height = 13
        Caption = #51204#54364#44396#48516
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object Label2: TLabel
        Left = 90
        Top = 9
        Width = 56
        Height = 13
        Caption = #48512#49436#53076#46300
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object sbt_Dept: TSpeedButton
        Left = 151
        Top = 27
        Width = 22
        Height = 20
        Hint = #48512#49436#51312#54924
        Flat = True
        Glyph.Data = {
          6E040000424D6E04000000000000360000002800000013000000120000000100
          18000000000038040000CE0E0000C40E00000000000000000000BFBFBFBFBFBF
          BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
          BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFBF
          BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
          BFBFBF000000BFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFBFBFBFBFBF
          BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF00000000
          7F7F000000BFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
          BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000007F7F7F7F00BFBF
          BFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
          BFBFBFBFBFBFBFBFBFBFBFBFBFBF000000007F7F7F7F00BFBFBFBFBFBFBFBFBF
          BFBFBF000000BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
          BFBFBFBFBFBFBF000000007F7F7F7F00BFBFBFBFBFBFBFBFBFBFBFBFBFBFBF00
          0000BFBFBFBFBFBFBFBFBFBFBFBF0000000000000000000000007F7F7FBFBFBF
          000000FFFFFF7F7F00BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000BFBF
          BFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBF0000000000007F7F0000
          0000BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBF
          000000BFBFBFFFFF00FFFFFFFFFFFFFFFFFFFFFF00000000000000BFBFBFBFBF
          BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBF000000BFBFBFFF
          FF00FFFF00BFBFBF7F7F007F7F00FFFFFFFFFF000000007F7F7FBFBFBFBFBFBF
          BFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBF000000FFFF00FFFF00FFFF
          00FFFF00FFFF00BFBFBF7F7F00FFFFFFBFBFBF000000BFBFBFBFBFBFBFBFBFBF
          BFBFBFBFBFBFBFBFBFBFBF000000BFBFBF000000FFFF00FFFFFFFFFF00FFFF00
          FFFF00FFFF007F7F00FFFFFFBFBFBF000000BFBFBFBFBFBFBFBFBFBFBFBFBFBF
          BFBFBFBFBFBFBF000000BFBFBF000000FFFF00FFFFFFFFFF00FFFF00FFFFFFFF
          FF00BFBFBFFFFFFFBFBFBF000000BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
          BFBFBF000000BFBFBFBFBFBFBFBFBFFFFF00FFFFFFFFFF00FFFF00FFFF00FFFF
          00FFFF00000000000000BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF00
          0000BFBFBF000000000000BFBFBFFFFF00FFFFFFFFFFFFFFFFFFFFFF00BFBFBF
          BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000BFBF
          BFBFBFBF000000000000BFBFBFFFFF00FFFF00BFBFBFBFBFBF000000BFBFBFBF
          BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBF
          BFBFBF000000BFBFBF000000000000000000000000BFBFBFBFBFBFBFBFBFBFBF
          BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFBF
          BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
          BFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000}
        ParentShowHint = False
        ShowHint = True
        OnClick = sbt_DeptClick
      end
      object Label3: TLabel
        Left = 219
        Top = 9
        Width = 42
        Height = 13
        Caption = #45380'  '#46020
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clNavy
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object bbt_MtrQry: TBitBtn
        Left = 301
        Top = 12
        Width = 64
        Height = 36
        Caption = #51312#54924
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        TabOrder = 0
        OnClick = bbt_MtrQryClick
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
      object combx_SlipCls: TComboBox
        Left = 17
        Top = 27
        Width = 47
        Height = 21
        ImeName = #54620#44397#50612'('#54620#44544')'
        ItemHeight = 13
        MaxLength = 1
        TabOrder = 1
        OnChange = combx_SlipClsChange
        Items.Strings = (
          'ALL'
          'A'
          'B'
          'C'
          'D'
          'E'
          'K'
          'L'
          'M'
          'N'
          'R'
          'T'
          'P'
          'Q'
          'O')
      end
      object combx_Dept: TComboBox
        Left = 86
        Top = 27
        Width = 63
        Height = 21
        ImeName = #54620#44397#50612'('#54620#44544')'
        ItemHeight = 13
        MaxLength = 5
        TabOrder = 2
        OnChange = combx_SlipClsChange
        OnClick = combx_DeptClick
        OnKeyDown = combx_DeptKeyDown
      end
      object sed_Yr: TSpinEdit
        Left = 215
        Top = 25
        Width = 54
        Height = 22
        MaxValue = 0
        MinValue = 0
        TabOrder = 3
        Value = 1999
        OnChange = combx_SlipClsChange
      end
    end
  end
  object DS_SlipNo: TDataSource
    DataSet = CDSet_SlipNo
    Left = 232
    Top = 120
  end
  object CDSet_SlipNo: TADOQuery
    Connection = DM0.ADOConnection1
    Parameters = <>
    SQL.Strings = (
      ' select '#9'SLP_CLS,'
      #9#9'DEPT_CD,'
      #9#9'YR,'
      #9#9'SEQ'
      '   from'
      #9'GESSSNMT')
    Left = 168
    Top = 120
    object CDSet_SlipNoSLP_CLS: TStringField
      DisplayWidth = 1
      FieldName = 'SLP_CLS'
      Size = 1
    end
    object CDSet_SlipNoDEPT_CD: TStringField
      DisplayWidth = 5
      FieldName = 'DEPT_CD'
      Size = 5
    end
    object CDSet_SlipNoYR: TStringField
      DisplayWidth = 4
      FieldName = 'YR'
      Size = 4
    end
    object CDSet_SlipNoLuDeptNm: TStringField
      FieldKind = fkLookup
      FieldName = 'LuDeptNm'
      LookupDataSet = DM1.CDSet_Dept
      LookupKeyFields = 'DEPT_CD'
      LookupResultField = 'DEPT_NM'
      KeyFields = 'DEPT_CD'
      Lookup = True
    end
    object CDSet_SlipNoSEQ: TIntegerField
      FieldName = 'SEQ'
    end
  end
  object CDSet_SlipNo_backup: TADOQuery
    Connection = DM0.ADOConnection1
    Parameters = <>
    SQL.Strings = (
      ' select '#9'SLP_CLS,'
      #9#9'DEPT_CD,'
      #9#9'YR,'
      #9#9'SEQ'
      '   from'
      #9'GESSSNMT')
    Left = 248
    Top = 240
    object StringField1: TStringField
      DisplayWidth = 1
      FieldName = 'SLP_CLS'
      Size = 1
    end
    object StringField2: TStringField
      DisplayWidth = 5
      FieldName = 'DEPT_CD'
      Size = 5
    end
    object StringField3: TStringField
      DisplayWidth = 4
      FieldName = 'YR'
      Size = 4
    end
    object StringField4: TStringField
      FieldKind = fkLookup
      FieldName = 'LuDeptNm'
      LookupDataSet = DM1.CDSet_Dept
      LookupKeyFields = 'DEPT_CD'
      LookupResultField = 'DEPT_NM'
      KeyFields = 'DEPT_CD'
      Lookup = True
    end
    object IntegerField1: TIntegerField
      FieldName = 'SEQ'
    end
  end
end
