object GA1110S: TGA1110S
  Left = 265
  Top = 328
  ActiveControl = Edit1
  BorderStyle = bsSingle
  Caption = '[GA1100S] '#44060#51064' '#51064#49324' '#51221#48372' '#51088#47308' '#52636#47141
  ClientHeight = 408
  ClientWidth = 568
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  FormStyle = fsMDIChild
  OldCreateOrder = False
  Position = poScreenCenter
  Visible = True
  OnClose = FormClose
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object StatusBar1: TStatusBar
    Left = 0
    Top = 389
    Width = 568
    Height = 19
    Panels = <>
  end
  object Panel1: TPanel
    Left = 0
    Top = 75
    Width = 568
    Height = 314
    Align = alClient
    BevelInner = bvLowered
    TabOrder = 1
    object DBGrid1: TDBGrid
      Left = 2
      Top = 2
      Width = 564
      Height = 310
      Align = alClient
      DataSource = DataSource1
      FixedColor = 12176070
      ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
      Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit]
      PopupMenu = PopupMenu1
      TabOrder = 0
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -11
      TitleFont.Name = 'MS Sans Serif'
      TitleFont.Style = []
      Columns = <
        item
          Alignment = taCenter
          Expanded = False
          FieldName = 'ID'
          Title.Alignment = taCenter
          Width = 54
          Visible = True
        end
        item
          Alignment = taCenter
          Expanded = False
          FieldName = 'NM'
          Title.Alignment = taCenter
          Title.Caption = #49457' '#47749
          Width = 62
          Visible = True
        end
        item
          Alignment = taCenter
          Expanded = False
          FieldName = 'DEPT_NAME'
          Title.Alignment = taCenter
          Title.Caption = #48512' '#49436' '#47749
          Width = 121
          Visible = True
        end
        item
          Alignment = taCenter
          Expanded = False
          FieldName = 'JOBTYPE_NAME'
          Title.Alignment = taCenter
          Title.Caption = #51649' '#51333' '#47749
          Width = 87
          Visible = True
        end
        item
          Alignment = taCenter
          Expanded = False
          FieldName = 'POSRK_NAME'
          Title.Alignment = taCenter
          Title.Caption = #51649' '#44553' '#47749
          Width = 84
          Visible = True
        end
        item
          Alignment = taCenter
          Expanded = False
          FieldName = 'PYSTEP'
          Title.Alignment = taCenter
          Title.Caption = #54840' '#48393
          Width = 49
          Visible = True
        end>
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 0
    Width = 568
    Height = 75
    Align = alTop
    BevelInner = bvLowered
    TabOrder = 2
    object RadioGroup1: TRadioGroup
      Left = 2
      Top = 2
      Width = 67
      Height = 71
      Align = alLeft
      Caption = #52636#47141#44396#48516
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = 'Arial'
      Font.Style = []
      ItemIndex = 0
      Items.Strings = (
        #44060'  '#51064
        #51204'  '#52404
        #48512'  '#49436)
      ParentFont = False
      TabOrder = 1
      OnClick = RadioGroup1Click
    end
    object Panel3: TPanel
      Left = 69
      Top = 2
      Width = 497
      Height = 71
      Align = alClient
      BevelInner = bvLowered
      TabOrder = 0
      object cb_deptcd: TColumnComboBox
        Left = 91
        Top = 46
        Width = 175
        Height = 22
        Color = clWindow
        Version = '1.3.1.1'
        Visible = True
        Ctl3D = True
        Columns = <
          item
            Color = clWindow
            ColumnType = ctText
            Width = 180
            Alignment = taLeftJustify
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = []
          end
          item
            Color = clWindow
            ColumnType = ctText
            Width = 30
            Alignment = taLeftJustify
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = []
          end>
        ComboItems = <>
        EditColumn = -1
        EditHeight = 16
        DropWidth = 239
        DropHeight = 200
        Enabled = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        GridLines = True
        ItemIndex = -1
        LookupColumn = 0
        ParentCtl3D = False
        ParentFont = False
        SortColumn = 0
        TabOrder = 1
      end
      object Edit1: TEdit
        Left = 91
        Top = 22
        Width = 71
        Height = 21
        ImeMode = imSHanguel
        ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
        TabOrder = 0
        OnKeyPress = Edit1KeyPress
      end
      object Edit2: TEdit
        Left = 163
        Top = 22
        Width = 102
        Height = 21
        Color = 12176070
        Enabled = False
        ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
        TabOrder = 2
      end
      object StaticText1: TStaticText
        Left = 7
        Top = 27
        Width = 80
        Height = 17
        Caption = #44060#51064#48264#54840'/'#49457#47749
        Color = clBtnFace
        ParentColor = False
        TabOrder = 3
      end
      object StaticText2: TStaticText
        Left = 7
        Top = 50
        Width = 82
        Height = 17
        Caption = #48512'                  '#49436
        Color = clBtnFace
        ParentColor = False
        TabOrder = 4
      end
      object bbt_find: TBitBtn
        Left = 332
        Top = 11
        Width = 80
        Height = 25
        Caption = #51312#54924'(&F)'
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        TabOrder = 5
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
      object bbt_Preview: TBitBtn
        Tag = 1
        Left = 332
        Top = 36
        Width = 80
        Height = 25
        Caption = #48120#47532#48372#44592
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        TabOrder = 6
        OnClick = bbt_PreviewClick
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
        NumGlyphs = 2
      end
      object bbt_close: TBitBtn
        Left = 412
        Top = 36
        Width = 80
        Height = 25
        Caption = #51333#47308'(&X)'
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        TabOrder = 7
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
      object CheckBox1: TCheckBox
        Left = 154
        Top = 5
        Width = 97
        Height = 14
        Caption = #53748#51649#51088' '#54252#54632
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        TabOrder = 8
      end
      object bbt_print: TBitBtn
        Tag = 2
        Left = 412
        Top = 11
        Width = 80
        Height = 25
        Caption = #51064#49604'(&P)'
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        TabOrder = 9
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
      object CheckBox2: TCheckBox
        Left = 8
        Top = 5
        Width = 136
        Height = 14
        Caption = #44060#51064#48156#47161#49324#54637#47564' '#52636#47141
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        TabOrder = 10
      end
    end
  end
  object CDSet_Temp: TADOQuery
    Connection = GADMCOS.ADOConn
    LockType = ltBatchOptimistic
    Parameters = <>
    SQL.Strings = (
      '')
    Left = 81
    Top = 119
  end
  object CDSet1: TADOQuery
    Connection = GADMCOS.ADOConn
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    Parameters = <>
    SQL.Strings = (
      
        'SELECT ID,NM,SSN,DEPT_CD,COST_UNT_CD,JOBTYPE_CD,POSRK_CD,PYSTEP ' +
        'FROM GAINSAMT '
      'WHERE ID = '#39'ZZZZZZZ'#39
      '')
    Left = 336
    Top = 119
    object CDSet1ID: TStringField
      FieldName = 'ID'
      Size = 5
    end
    object CDSet1NM: TStringField
      FieldName = 'NM'
      Size = 10
    end
    object CDSet1SSN: TStringField
      FieldName = 'SSN'
      Size = 13
    end
    object CDSet1DEPT_CD: TStringField
      FieldName = 'DEPT_CD'
      Size = 10
    end
    object CDSet1COST_UNT_CD: TStringField
      FieldName = 'COST_UNT_CD'
      Size = 5
    end
    object CDSet1JOBTYPE_CD: TStringField
      FieldName = 'JOBTYPE_CD'
      Size = 4
    end
    object CDSet1POSRK_CD: TStringField
      FieldName = 'POSRK_CD'
      Size = 4
    end
    object CDSet1PYSTEP: TStringField
      FieldName = 'PYSTEP'
      Size = 2
    end
    object CDSet1DEPT_NAME: TStringField
      FieldKind = fkLookup
      FieldName = 'DEPT_NAME'
      LookupDataSet = GADMCOS.CDSet_dept
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'DEPT_CD'
      LookupCache = True
      Lookup = True
    end
    object CDSet1JOBTYPE_NAME: TStringField
      FieldKind = fkLookup
      FieldName = 'JOBTYPE_NAME'
      LookupDataSet = GADMCOS.CDSet005
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'JOBTYPE_CD'
      LookupCache = True
      Lookup = True
    end
    object CDSet1POSRK_NAME: TStringField
      FieldKind = fkLookup
      FieldName = 'POSRK_NAME'
      LookupDataSet = GADMCOS.CDSet007
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'POSRK_CD'
      LookupCache = True
      Lookup = True
    end
  end
  object DataSource1: TDataSource
    DataSet = CDSet1
    Left = 368
    Top = 119
  end
  object PopupMenu1: TPopupMenu
    Left = 112
    Top = 119
    object N1: TMenuItem
      Caption = #49325'      '#51228
      OnClick = N1Click
    end
    object N2: TMenuItem
      Caption = #51204#52404#49325#51228
      OnClick = N2Click
    end
  end
  object CDSet2: TADOQuery
    Connection = GADMCOS.ADOConn
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    DataSource = DataSource1
    Parameters = <>
    Prepared = True
    SQL.Strings = (
      'SELECT * FROM GAPHOTOT'
      'WHERE ID = '#39'ZZZZZZ'#39
      '')
    Left = 304
    Top = 119
  end
  object GAINSAMT_CDSet: TADOQuery
    Connection = GADMCOS.ADOConn
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    Parameters = <>
    SQL.Strings = (
      'SELECT * FROM GAINSAMT'
      'WHERE ID = '#39'D4403'#39)
    Left = 143
    Top = 119
    object GAINSAMT_CDSetLu_ADDR_ZIP: TStringField
      DisplayLabel = #51452#49548#46041
      DisplayWidth = 100
      FieldKind = fkLookup
      FieldName = 'Lu_ADDR_ZIP'
      LookupDataSet = GADMCOS.CDSetZIP
      LookupKeyFields = 'ZIPCODE'
      LookupResultField = 'ZIPNM'
      KeyFields = 'ADDR_ZIP'
      LookupCache = True
      Size = 100
      Lookup = True
    end
    object GAINSAMT_CDSetID: TStringField
      DisplayLabel = #44060#51064#48264#54840
      FieldName = 'ID'
    end
    object GAINSAMT_CDSetNM: TStringField
      DisplayLabel = #49457#47749
      DisplayWidth = 20
      FieldName = 'NM'
    end
    object GAINSAMT_CDSetENG_NM: TStringField
      DisplayLabel = #50689#47928#49457#47749
      FieldName = 'ENG_NM'
      Size = 50
    end
    object GAINSAMT_CDSetHANMUN_NM: TStringField
      DisplayLabel = #54620#47928#49457#47749
      DisplayWidth = 20
      FieldName = 'HANMUN_NM'
    end
    object GAINSAMT_CDSetSSN: TStringField
      DisplayLabel = #51452#48124#46321#47197#48264#54840
      FieldName = 'SSN'
      EditMask = '999999-9999999;0;_'
    end
    object GAINSAMT_CDSetBRTH: TStringField
      DisplayLabel = #49373#45380#50900#51068
      FieldName = 'BRTH'
      EditMask = '9999-99-99;0;_'
    end
    object GAINSAMT_CDSetSEX_CLS: TStringField
      DisplayLabel = #45224#45376#44396#48516
      FieldName = 'SEX_CLS'
    end
    object GAINSAMT_CDSetJOBTYPE_CD: TStringField
      DisplayLabel = #51649#51333#53076#46300
      FieldName = 'JOBTYPE_CD'
    end
    object GAINSAMT_CDSetPOSRK_CD: TStringField
      DisplayLabel = #51649#44553#53076#46300
      FieldName = 'POSRK_CD'
    end
    object GAINSAMT_CDSetPYSTEP: TStringField
      DisplayLabel = #54840#48393
      FieldName = 'PYSTEP'
    end
    object GAINSAMT_CDSetDUTY_CD1: TStringField
      DisplayLabel = #51649#52293#53076#46300'1'
      FieldName = 'DUTY_CD1'
    end
    object GAINSAMT_CDSetPOS_DTE1: TStringField
      DisplayLabel = #51649#52293#51068#51088'1'
      FieldName = 'POS_DTE1'
      EditMask = '9999-99-99;0;_'
    end
    object GAINSAMT_CDSetDUTY_CD2: TStringField
      DisplayLabel = #51649#52293#53076#46300'2'
      FieldName = 'DUTY_CD2'
    end
    object GAINSAMT_CDSetPOS_DTE2: TStringField
      DisplayLabel = #51649#52293#51068#51088'2'
      FieldName = 'POS_DTE2'
      EditMask = '9999-99-99;0;_'
    end
    object GAINSAMT_CDSetDUTY_CD3: TStringField
      DisplayLabel = #51649#52293#53076#46300'3'
      FieldName = 'DUTY_CD3'
    end
    object GAINSAMT_CDSetPOS_DTE3: TStringField
      DisplayLabel = #51649#52293#51068#51088'3'
      FieldName = 'POS_DTE3'
      EditMask = '9999-99-99;0;_'
    end
    object GAINSAMT_CDSetDUTY_CD4: TStringField
      DisplayLabel = #51649#52293#53076#46300'4'
      FieldName = 'DUTY_CD4'
    end
    object GAINSAMT_CDSetPOS_DTE4: TStringField
      DisplayLabel = #51649#52293#51068#51088'4'
      FieldName = 'POS_DTE4'
      EditMask = '9999-99-99;0;_'
    end
    object GAINSAMT_CDSetDUTY_CD5: TStringField
      DisplayLabel = #51649#52293#53076#46300'5'
      FieldName = 'DUTY_CD5'
    end
    object GAINSAMT_CDSetPOS_DTE5: TStringField
      DisplayLabel = #51649#52293#51068#51088'5'
      FieldName = 'POS_DTE5'
      EditMask = '9999-99-99;0;_'
    end
    object GAINSAMT_CDSetJOB_CD: TStringField
      DisplayLabel = #51649#47749#53076#46300
      FieldName = 'JOB_CD'
    end
    object GAINSAMT_CDSetBRANCH_CD: TStringField
      DisplayLabel = #48512#47928#49548#49549#53076#46300
      FieldName = 'BRANCH_CD'
    end
    object GAINSAMT_CDSetCOST_UNT_CD: TStringField
      DisplayLabel = #44540#47924#51648#53076#46300
      FieldName = 'COST_UNT_CD'
    end
    object GAINSAMT_CDSetENTR_CLS_CD: TStringField
      DisplayLabel = #48156#47161#44396#48516#53076#46300
      FieldName = 'ENTR_CLS_CD'
    end
    object GAINSAMT_CDSetPYSTEP_DTE: TStringField
      DisplayLabel = #54840#48393#49849#44553#44592#51456#50900
      FieldName = 'PYSTEP_DTE'
      EditMask = '9999-99;0;_'
    end
    object GAINSAMT_CDSetIN_DTE: TStringField
      DisplayLabel = #51077#49324#51068#51088
      FieldName = 'IN_DTE'
      EditMask = '9999-99-99;0;_'
    end
    object GAINSAMT_CDSetBLN_DTE: TStringField
      DisplayLabel = #54788#49548#49549#48156#47161#51068#51088
      FieldName = 'BLN_DTE'
      EditMask = '9999-99-99;0;_'
    end
    object GAINSAMT_CDSetPOSRK_DTE: TStringField
      DisplayLabel = #54788#51649#44553#48156#47161#51068#51088
      FieldName = 'POSRK_DTE'
      EditMask = '9999-99-99;0;_'
    end
    object GAINSAMT_CDSetBOHUN_CD: TStringField
      DisplayLabel = #48372#54984#46181#44553#53076#46300
      FieldName = 'BOHUN_CD'
    end
    object GAINSAMT_CDSetBOHUN_NO: TStringField
      DisplayLabel = #48372#54984#48264#54840
      FieldName = 'BOHUN_NO'
    end
    object GAINSAMT_CDSetHDC_CD: TStringField
      DisplayLabel = #51109#50528#46321#44553#53076#46300
      FieldName = 'HDC_CD'
    end
    object GAINSAMT_CDSetHDC_TYPE: TStringField
      DisplayLabel = #51109#50528#50976#54805#53076#46300
      FieldName = 'HDC_TYPE'
    end
    object GAINSAMT_CDSetRET_DTE: TStringField
      DisplayLabel = #53748#51649#51068#51088
      FieldName = 'RET_DTE'
      EditMask = '9999-99-99;0;_'
    end
    object GAINSAMT_CDSetADDR1_CD: TStringField
      DisplayLabel = #50896#51201#53076#46300
      FieldName = 'ADDR1_CD'
    end
    object GAINSAMT_CDSetHOUSE_HNM: TStringField
      DisplayLabel = #54840#51452#49457#47749
      FieldName = 'HOUSE_HNM'
    end
    object GAINSAMT_CDSetRELA_HCD: TStringField
      DisplayLabel = #54840#51452#50752#51032#44288#44228#53076#46300
      FieldName = 'RELA_HCD'
    end
    object GAINSAMT_CDSetHOUSEH_NAM: TStringField
      DisplayLabel = #49464#45824#51452#49457#47749
      FieldName = 'HOUSEH_NAM'
    end
    object GAINSAMT_CDSetBONKWAN: TStringField
      DisplayLabel = #48376#44288
      FieldName = 'BONKWAN'
      Size = 50
    end
    object GAINSAMT_CDSetRLIGN_NM: TStringField
      DisplayLabel = #51333#44368#53076#46300
      FieldName = 'RLIGN_NM'
    end
    object GAINSAMT_CDSetHOBBY_CD: TStringField
      DisplayLabel = #52712#48120#53076#46300
      FieldName = 'HOBBY_CD'
    end
    object GAINSAMT_CDSetHOUSING_YN: TStringField
      DisplayLabel = #51452#53469#49548#50976#47924
      FieldName = 'HOUSING_YN'
    end
    object GAINSAMT_CDSetMRY: TStringField
      DisplayLabel = #44208#54844#50668#48512
      FieldName = 'MRY'
    end
    object GAINSAMT_CDSetABO: TStringField
      DisplayLabel = #54792#50529#54805
      FieldName = 'ABO'
    end
    object GAINSAMT_CDSetADDR: TStringField
      DisplayLabel = #54788#51452#49548#51648
      DisplayWidth = 100
      FieldName = 'ADDR'
      Size = 100
    end
    object GAINSAMT_CDSetADDR_ZIP: TStringField
      DisplayLabel = #50864#54200#48264#54840
      DisplayWidth = 20
      FieldName = 'ADDR_ZIP'
      EditMask = '999-999;0;_'
    end
    object GAINSAMT_CDSetHOUSE_TEL: TStringField
      DisplayLabel = #44144#51452#51648#51204#54868#48264#54840
      FieldName = 'HOUSE_TEL'
      EditMask = '!9999-9999-9999;1;_'
    end
    object GAINSAMT_CDSetDEPT_CD: TStringField
      DisplayLabel = #49548#49549#48512#49436#53076#46300
      FieldName = 'DEPT_CD'
    end
    object GAINSAMT_CDSetPA_DUTY_YN: TStringField
      DisplayLabel = #54028#44204#44540#47924#50668#48512
      FieldName = 'PA_DUTY_YN'
    end
    object GAINSAMT_CDSetPA_PLACE_CD: TStringField
      DisplayLabel = #54028#44204#51648#53076#46300
      FieldName = 'PA_PLACE_CD'
    end
    object GAINSAMT_CDSetPA_FROM: TStringField
      DisplayLabel = #54028#44204#44540#47924#49884#51089#51068#51088
      FieldName = 'PA_FROM'
      EditMask = '9999-99-99;0;_'
    end
    object GAINSAMT_CDSetPA_TO: TStringField
      DisplayLabel = #54028#44204#44540#47924#51333#47308#51068#51088
      FieldName = 'PA_TO'
      EditMask = '9999-99-99;0;_'
    end
    object GAINSAMT_CDSetSUSPN_YN: TStringField
      DisplayLabel = #55092#51649#50668#48512
      FieldName = 'SUSPN_YN'
    end
    object GAINSAMT_CDSetSUSPN_FROM: TStringField
      DisplayLabel = #55092#51649#49884#51089#51068#51088
      FieldName = 'SUSPN_FROM'
      EditMask = '9999-99-99;0;_'
    end
    object GAINSAMT_CDSetSUSPN_TO: TStringField
      DisplayLabel = #55092#51649#51333#47308#51068#51088
      FieldName = 'SUSPN_TO'
      EditMask = '9999-99-99;0;_'
    end
    object GAINSAMT_CDSetPPTIME_FROM: TStringField
      DisplayLabel = #49884#44036#51228#44228#50557#49884#51089#51068#51088
      FieldName = 'PPTIME_FROM'
      EditMask = '9999-99-99;0;_'
    end
    object GAINSAMT_CDSetPPTIME_TO: TStringField
      DisplayLabel = #49884#44036#51228#44228#50557#51333#47308#51068#51088
      FieldName = 'PPTIME_TO'
      EditMask = '9999-99-99;0;_'
    end
    object GAINSAMT_CDSetINTEL: TStringField
      DisplayLabel = #50896#45236#51204#54868#48264#54840
      FieldName = 'INTEL'
    end
    object GAINSAMT_CDSetPAGER_NO: TStringField
      DisplayLabel = #54840#52636#44592#48264#54840
      FieldName = 'PAGER_NO'
      EditMask = '!999-9999-9999;1;_'
    end
    object GAINSAMT_CDSetHPHONE_NO: TStringField
      DisplayLabel = #55092#45824#54256#48264#54840
      FieldName = 'HPHONE_NO'
      EditMask = '!999-9999-9999;1;_'
    end
    object GAINSAMT_CDSetADDR2: TStringField
      DisplayLabel = #48376#51201
      FieldName = 'ADDR2'
      Size = 100
    end
    object GAINSAMT_CDSetPREV_ID: TStringField
      DisplayLabel = #51204#48264#44060#51064#48264#54840
      FieldName = 'PREV_ID'
    end
    object GAINSAMT_CDSetUNION_YN: TStringField
      DisplayLabel = #45432#51312#44032#51077#50668#48512
      FieldName = 'UNION_YN'
    end
    object GAINSAMT_CDSetLICNO: TStringField
      DisplayLabel = #47732#54728#48264#54840
      FieldName = 'LICNO'
    end
    object GAINSAMT_CDSetREGIT_NO: TStringField
      DisplayLabel = #51204#44277#51032#46321#47197#48264#54840
      FieldName = 'REGIT_NO'
    end
    object GAINSAMT_CDSetEMAIL_ADDR: TStringField
      DisplayLabel = 'EMAIL'#51452#49548
      DisplayWidth = 100
      FieldName = 'EMAIL_ADDR'
      Size = 100
    end
    object GAINSAMT_CDSetLu_HDC_CD: TStringField
      DisplayLabel = #51109#50528#45824#49345#51088#46321#44553#47749
      FieldKind = fkLookup
      FieldName = 'Lu_HDC_CD'
      LookupDataSet = GADMCOS.CDSet043
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'HDC_CD'
      LookupCache = True
      Lookup = True
    end
    object GAINSAMT_CDSetLu_HDC_TYPE: TStringField
      DisplayLabel = #51109#50528#50976#54805#47749
      FieldKind = fkLookup
      FieldName = 'Lu_HDC_TYPE'
      LookupDataSet = GADMCOS.CDSet045
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'HDC_TYPE'
      LookupCache = True
      Lookup = True
    end
    object GAINSAMT_CDSetBOHUN_ORG: TStringField
      DisplayLabel = #48372#54984#51648#52397
      FieldName = 'BOHUN_ORG'
      Size = 50
    end
    object GAINSAMT_CDSetJIK_CD: TStringField
      DisplayLabel = #51649#47749
      FieldName = 'JIK_CD'
    end
    object GAINSAMT_CDSetLu_DUTY_CD1: TStringField
      FieldKind = fkLookup
      FieldName = 'Lu_DUTY_CD1'
      LookupDataSet = GADMCOS.CDSet008
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'DUTY_CD1'
      LookupCache = True
      Size = 50
      Lookup = True
    end
    object GAINSAMT_CDSetLu_DUTY_CD2: TStringField
      FieldKind = fkLookup
      FieldName = 'Lu_DUTY_CD2'
      LookupDataSet = GADMCOS.CDSet008
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'DUTY_CD2'
      LookupCache = True
      Size = 50
      Lookup = True
    end
    object GAINSAMT_CDSetLu_DUTY_CD3: TStringField
      FieldKind = fkLookup
      FieldName = 'Lu_DUTY_CD3'
      LookupDataSet = GADMCOS.CDSet008
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'DUTY_CD3'
      LookupCache = True
      Size = 50
      Lookup = True
    end
    object GAINSAMT_CDSetLu_DUTY_CD4: TStringField
      FieldKind = fkLookup
      FieldName = 'Lu_DUTY_CD4'
      LookupDataSet = GADMCOS.CDSet008
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'DUTY_CD4'
      LookupCache = True
      Size = 50
      Lookup = True
    end
    object GAINSAMT_CDSetLu_DUTY_CD5: TStringField
      FieldKind = fkLookup
      FieldName = 'Lu_DUTY_CD5'
      LookupDataSet = GADMCOS.CDSet008
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'DUTY_CD5'
      LookupCache = True
      Size = 50
      Lookup = True
    end
    object GAINSAMT_CDSetBRTH_CLS: TStringField
      FieldName = 'BRTH_CLS'
    end
    object GAINSAMT_CDSetPOS_EDTE1: TStringField
      FieldName = 'POS_EDTE1'
      EditMask = '9999-99-99;0;_'
    end
    object GAINSAMT_CDSetPOS_EDTE2: TStringField
      FieldName = 'POS_EDTE2'
      EditMask = '9999-99-99;0;_'
    end
    object GAINSAMT_CDSetPOS_EDTE3: TStringField
      FieldName = 'POS_EDTE3'
      EditMask = '9999-99-99;0;_'
    end
    object GAINSAMT_CDSetPOS_EDTE4: TStringField
      FieldName = 'POS_EDTE4'
      EditMask = '9999-99-99;0;_'
    end
    object GAINSAMT_CDSetPOS_EDTE5: TStringField
      FieldName = 'POS_EDTE5'
      EditMask = '9999-99-99;0;_'
    end
    object GAINSAMT_CDSetPOS_SDTE1: TStringField
      DisplayLabel = #52572#52488#51076#50857#51068'1'
      DisplayWidth = 20
      FieldName = 'POS_SDTE1'
      EditMask = '9999-99-99;0;_'
    end
    object GAINSAMT_CDSetPOS_SDTE2: TStringField
      DisplayLabel = #52572#52488#51076#50857#51068'2'
      FieldName = 'POS_SDTE2'
      EditMask = '9999-99-99;0;_'
    end
    object GAINSAMT_CDSetPOS_SDTE3: TStringField
      DisplayLabel = #52572#52488#51076#50857#51068'3'
      FieldName = 'POS_SDTE3'
      EditMask = '9999-99-99;0;_'
    end
    object GAINSAMT_CDSetPOS_SDTE4: TStringField
      DisplayLabel = #52572#52488#51076#50857#51068'4'
      FieldName = 'POS_SDTE4'
      EditMask = '9999-99-99;0;_'
    end
    object GAINSAMT_CDSetPOS_SDTE5: TStringField
      DisplayLabel = #52572#52488#51076#50857#51068'5'
      FieldName = 'POS_SDTE5'
      EditMask = '9999-99-99;0;_'
    end
    object GAINSAMT_CDSetJOBTYPE_ENM: TStringField
      FieldName = 'JOBTYPE_ENM'
    end
    object GAINSAMT_CDSetHOBBY: TStringField
      FieldName = 'HOBBY'
    end
    object GAINSAMT_CDSetGAUN: TStringField
      FieldName = 'GAUN'
    end
    object GAINSAMT_CDSetGIJANG: TStringField
      FieldName = 'GIJANG'
    end
    object GAINSAMT_CDSetSOMEA: TStringField
      FieldName = 'SOMEA'
    end
    object GAINSAMT_CDSetHGHT: TFloatField
      FieldName = 'HGHT'
    end
    object GAINSAMT_CDSetBWT: TFloatField
      FieldName = 'BWT'
    end
    object GAINSAMT_CDSetPTM_WKTM: TFloatField
      FieldName = 'PTM_WKTM'
    end
    object GAINSAMT_CDSetBLN_DP: TStringField
      FieldName = 'BLN_DP'
    end
    object GAINSAMT_CDSetBLN_DP1: TStringField
      FieldName = 'BLN_DP1'
    end
    object GAINSAMT_CDSetBLN_DP2: TStringField
      FieldName = 'BLN_DP2'
    end
    object GAINSAMT_CDSetBLN_DP3: TStringField
      FieldName = 'BLN_DP3'
    end
    object GAINSAMT_CDSetPTR_ACT_YN: TStringField
      FieldName = 'PTR_ACT_YN'
    end
    object GAINSAMT_CDSetCLNC_ACT_YN: TStringField
      FieldName = 'CLNC_ACT_YN'
    end
    object GAINSAMT_CDSetEDIT_DTE: TStringField
      FieldName = 'EDIT_DTE'
      Size = 10
    end
    object GAINSAMT_CDSetEDIT_ID: TStringField
      FieldName = 'EDIT_ID'
      Size = 5
    end
    object GAINSAMT_CDSetPWD: TStringField
      FieldName = 'PWD'
    end
    object GAINSAMT_CDSetINSA_CLS: TStringField
      FieldName = 'INSA_CLS'
      Size = 1
    end
    object GAINSAMT_CDSetGUN_BO: TStringField
      FieldName = 'GUN_BO'
      Size = 1
    end
    object GAINSAMT_CDSetDUTY_OLDCD1: TStringField
      FieldName = 'DUTY_OLDCD1'
    end
    object GAINSAMT_CDSetLU_JOBTYPE_CD: TStringField
      FieldKind = fkLookup
      FieldName = 'LU_JOBTYPE_CD'
      LookupDataSet = GADMCOS.CDSet_jobtype
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'JOBTYPE_CD'
      LookupCache = True
      Size = 30
      Lookup = True
    end
    object GAINSAMT_CDSetDEPT_NAME: TStringField
      FieldKind = fkLookup
      FieldName = 'DEPT_NAME'
      LookupDataSet = GADMCOS.Lockup_Query
      LookupKeyFields = 'ID'
      LookupResultField = 'DEPT_NAME'
      KeyFields = 'ID'
      Lookup = True
    end
    object GAINSAMT_CDSetRLIGN_CD_NAME: TStringField
      FieldKind = fkLookup
      FieldName = 'RLIGN_CD_NAME'
      LookupDataSet = GADMCOS.CDSet027
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'RLIGN_NM'
      Lookup = True
    end
    object GAINSAMT_CDSetHOBBY_NAME: TStringField
      FieldKind = fkLookup
      FieldName = 'HOBBY_NAME'
      LookupDataSet = GADMCOS.CDSet028
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'HOBBY_CD'
      Size = 30
      Lookup = True
    end
  end
  object GAPHOTOT_CDSet: TADOQuery
    Connection = GADMCOS.ADOConn
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    Parameters = <>
    SQL.Strings = (
      'SELECT * FROM GAAPOINT'
      'WHERE ID = '#39'02146'#39
      'ORDER BY DTE ,SEQ ')
    Left = 175
    Top = 119
  end
  object GAQULICT_CDSet: TADOQuery
    Connection = GADMCOS.ADOConn
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    Parameters = <>
    SQL.Strings = (
      'SELECT * FROM GAAPOINT'
      'WHERE ID = '#39'02146'#39
      'ORDER BY DTE ,SEQ ')
    Left = 239
    Top = 119
    object GAQULICT_CDSetLIC_CD: TStringField
      FieldName = 'LIC_CD'
    end
    object GAQULICT_CDSetLIC_ACQ_DTE: TStringField
      DisplayLabel = #52712#46301#51068#51088
      FieldName = 'LIC_ACQ_DTE'
      EditMask = '9999-99-99;0;_'
    end
    object GAQULICT_CDSetLIC_NO: TStringField
      DisplayLabel = #51088#44201#47732#54728#51064#44032#48264#54840
      FieldName = 'LIC_NO'
    end
    object GAQULICT_CDSetLu_ORGN_CD: TStringField
      DisplayLabel = #48156#54665#44592#44288
      FieldKind = fkLookup
      FieldName = 'Lu_ORGN_CD'
      LookupDataSet = GADMCOS.CDSet032
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'ORGN_CD'
      LookupCache = True
      Lookup = True
    end
    object GAQULICT_CDSetID: TStringField
      FieldName = 'ID'
    end
    object GAQULICT_CDSetORGN_CD: TStringField
      FieldName = 'ORGN_CD'
    end
    object GAQULICT_CDSetLIC_NM: TStringField
      DisplayLabel = #51088#44201#47732#54728#47749
      FieldKind = fkLookup
      FieldName = 'LIC_NM'
      LookupDataSet = GADMCOS.CDSet024
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'LIC_CD'
      LookupCache = True
      Lookup = True
    end
    object GAQULICT_CDSetEDIT_DTE: TStringField
      FieldName = 'EDIT_DTE'
      Size = 10
    end
    object GAQULICT_CDSetEDIT_ID: TStringField
      FieldName = 'EDIT_ID'
    end
  end
  object GAFAMLYT_CDSet: TADOQuery
    Connection = GADMCOS.ADOConn
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    Parameters = <>
    SQL.Strings = (
      'SELECT * FROM GAAPOINT'
      'WHERE ID = '#39'02146'#39
      'ORDER BY DTE ,SEQ ')
    Left = 207
    Top = 119
    object GAFAMLYT_CDSetFAMLY_NM: TStringField
      DisplayLabel = #44032#51313#49457#47749
      FieldName = 'FAMLY_NM'
    end
    object GAFAMLYT_CDSetSSN: TStringField
      DisplayLabel = #51452#48124#46321#47197#48264#54840
      FieldName = 'SSN'
      EditMask = '999999-9999999;0;_'
    end
    object GAFAMLYT_CDSetLu_FAMLY_CD: TStringField
      DisplayLabel = #44032#51313#44288#44228
      FieldKind = fkLookup
      FieldName = 'FAMLY_CD_NAME'
      LookupDataSet = GADMCOS.CDSet012
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'FAMLY_CD'
      LookupCache = True
      Lookup = True
    end
    object GAFAMLYT_CDSetBRTH: TStringField
      DisplayLabel = #49373#51068
      FieldName = 'BRTH'
      EditMask = '9999-99-99;0;_'
    end
    object GAFAMLYT_CDSetLu_SCHOLAR_CD: TStringField
      DisplayLabel = #54617#47141
      FieldKind = fkLookup
      FieldName = 'Lu_SCHOLAR_CD'
      LookupDataSet = GADMCOS.CDSet021
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'SCHOLAR_CD'
      LookupCache = True
      Lookup = True
    end
    object GAFAMLYT_CDSetID: TStringField
      FieldName = 'ID'
    end
    object GAFAMLYT_CDSetSCHOLAR_CD: TStringField
      FieldName = 'SCHOLAR_CD'
    end
    object GAFAMLYT_CDSetLu_JOB_CD: TStringField
      DisplayLabel = #51649#50629'('#44396')'
      FieldKind = fkLookup
      FieldName = 'Lu_JOB_CD'
      LookupDataSet = GADMCOS.CDSet029
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'JOB_CD'
      LookupCache = True
      Lookup = True
    end
    object GAFAMLYT_CDSetJOB_CD: TStringField
      FieldName = 'JOB_CD'
    end
    object GAFAMLYT_CDSetFAMLY_CD: TStringField
      FieldName = 'FAMLY_CD'
    end
    object GAFAMLYT_CDSetFSPRT_YN: TStringField
      FieldName = 'FSPRT_YN'
    end
    object GAFAMLYT_CDSetMONY_DSC_YN: TStringField
      FieldName = 'MONY_DSC_YN'
    end
    object GAFAMLYT_CDSetCRIPPLE_YN: TStringField
      FieldName = 'CRIPPLE_YN'
    end
    object GAFAMLYT_CDSetOLD_SPRT_YN: TStringField
      FieldName = 'OLD_SPRT_YN'
    end
    object GAFAMLYT_CDSetINS_CRDNO: TStringField
      FieldName = 'INS_CRDNO'
    end
    object GAFAMLYT_CDSetORGN_CD: TStringField
      FieldName = 'ORGN_CD'
    end
    object GAFAMLYT_CDSetJOB: TStringField
      FieldKind = fkLookup
      FieldName = 'JOB'
      LookupDataSet = GADMCOS.CDSet029
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'JOB_CD'
      LookupCache = True
      Lookup = True
    end
    object GAFAMLYT_CDSetEDIT_DTE: TStringField
      FieldName = 'EDIT_DTE'
      Size = 10
    end
    object GAFAMLYT_CDSetEDIT_ID: TStringField
      FieldName = 'EDIT_ID'
      Size = 5
    end
  end
  object GASCHOLT_CDSet: TADOQuery
    Connection = GADMCOS.ADOConn
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    Parameters = <>
    SQL.Strings = (
      'SELECT * FROM GASCHOLT'
      'WHERE ID = '#39'02146'#39
      '')
    Left = 399
    Top = 119
    object GASCHOLT_CDSetLu_SCHOLAR_CLS_CD: TStringField
      DisplayLabel = #54617#47141#44396#48516
      FieldKind = fkLookup
      FieldName = 'Lu_SCHOLAR_CLS_CD'
      LookupDataSet = GADMCOS.CDSet021
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'SCHOLAR_CLS_CD'
      LookupCache = True
      Lookup = True
    end
    object GASCHOLT_CDSetSCHOLAR_SDTE: TStringField
      DisplayLabel = #49884#51089#51068
      FieldName = 'SCHOLAR_SDTE'
      EditMask = '9999-99-99;0;_'
    end
    object GASCHOLT_CDSetSCHOLAR_EDTE: TStringField
      DisplayLabel = #51333#47308#51068
      FieldName = 'SCHOLAR_EDTE'
      EditMask = '9999-99-99;0;_'
    end
    object GASCHOLT_CDSetDAY_NHT_CD: TStringField
      DisplayLabel = #50556#44036#50668#48512
      FieldName = 'DAY_NHT_CD'
    end
    object GASCHOLT_CDSetSCHOOL_NM_CD: TStringField
      FieldName = 'SCHOOL_NM_CD'
      Visible = False
    end
    object GASCHOLT_CDSetSUBJECT_CD: TStringField
      FieldName = 'SUBJECT_CD'
      Visible = False
    end
    object GASCHOLT_CDSetMAJ2_CD: TStringField
      FieldName = 'MAJ2_CD'
      Visible = False
    end
    object GASCHOLT_CDSetSCHOLAR_CLS_CD: TStringField
      FieldName = 'SCHOLAR_CLS_CD'
    end
    object GASCHOLT_CDSetSUBJECT_NM: TStringField
      DisplayLabel = #51204#44277#54617#44284
      FieldKind = fkLookup
      FieldName = 'SUBJECT_NM'
      LookupDataSet = GADMCOS.CDSet023
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'SUBJECT_CD'
      LookupCache = True
      Lookup = True
    end
    object GASCHOLT_CDSetMAJ2_NM: TStringField
      DisplayLabel = #48512#51204#44277#54617#44284#47749
      FieldKind = fkLookup
      FieldName = 'MAJ2_NM'
      LookupDataSet = GADMCOS.CDSet023
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'MAJ2_CD'
      LookupCache = True
      Lookup = True
    end
    object GASCHOLT_CDSetID: TStringField
      FieldName = 'ID'
    end
    object GASCHOLT_CDSetLECTURE_DUE_DTE: TBCDField
      FieldName = 'LECTURE_DUE_DTE'
      Precision = 12
      Size = 0
    end
    object GASCHOLT_CDSetEDIT_DTE: TStringField
      FieldName = 'EDIT_DTE'
      Size = 10
    end
    object GASCHOLT_CDSetEDIT_ID: TStringField
      FieldName = 'EDIT_ID'
    end
  end
  object CDSet8: TADOQuery
    Connection = GADMCOS.ADOConn
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    Parameters = <
      item
        Name = 'IN_ID'
        Size = -1
        Value = Null
      end>
    SQL.Strings = (
      'SELECT * FROM GAAWARDT'
      'WHERE ID = :IN_ID')
    Left = 274
    Top = 119
    object CDSet8GIV_DTE: TStringField
      DisplayLabel = #49688#50668#51068#51088
      FieldName = 'GIV_DTE'
      EditMask = '9999-99-99;0;_'
    end
    object CDSet8Lu_AWARD_CD: TStringField
      DisplayLabel = #49345#54984#47749
      FieldKind = fkLookup
      FieldName = 'Lu_AWARD_CD'
      LookupDataSet = GADMCOS.CDSet044
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'AWARD_CD'
      LookupCache = True
      Lookup = True
    end
    object CDSet8Lu_GIV_ORGN_CD: TStringField
      DisplayLabel = #49688#50668#44592#44288
      FieldKind = fkLookup
      FieldName = 'Lu_GIV_ORGN_CD'
      LookupDataSet = GADMCOS.CDSet032
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'GIV_ORGN_CD'
      LookupCache = True
      Lookup = True
    end
    object CDSet8ADDPTS: TFloatField
      DisplayLabel = #44032#51216
      FieldName = 'ADDPTS'
    end
    object CDSet8Lu_THN_POSRK_CD: TStringField
      DisplayLabel = #45817#49884#51649#44553
      FieldKind = fkLookup
      FieldName = 'Lu_THN_POSRK_CD'
      LookupDataSet = GADMCOS.CDSet007
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'THN_POSRK_CD'
      LookupCache = True
      Lookup = True
    end
    object CDSet8Lu_THN_DEPT_CD: TStringField
      DisplayLabel = #45817#49884#49548#49549#48512#49436
      FieldKind = fkLookup
      FieldName = 'Lu_THN_DEPT_CD'
      LookupDataSet = GADMCOS.CDSet_dept
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'THN_DEPT_CD'
      LookupCache = True
      Lookup = True
    end
    object CDSet8Lu_THN_JOBTYPE_CD: TStringField
      DisplayLabel = #45817#49884#51649#51333
      FieldKind = fkLookup
      FieldName = 'Lu_THN_JOBTYPE_CD'
      LookupDataSet = GADMCOS.CDSet_jobtype
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'THN_JOBTYPE_CD'
      LookupCache = True
      Lookup = True
    end
    object CDSet8REM: TStringField
      DisplayLabel = #48708#44256
      FieldName = 'REM'
    end
    object CDSet8ID: TStringField
      FieldName = 'ID'
    end
    object CDSet8THN_JOBTYPE_CD: TStringField
      FieldName = 'THN_JOBTYPE_CD'
    end
    object CDSet8THN_DEPT_CD: TStringField
      FieldName = 'THN_DEPT_CD'
    end
    object CDSet8THN_POSRK_CD: TStringField
      FieldName = 'THN_POSRK_CD'
    end
    object CDSet8GIV_ORGN_CD: TStringField
      FieldName = 'GIV_ORGN_CD'
    end
    object CDSet8AWARD_CD: TStringField
      FieldName = 'AWARD_CD'
    end
    object CDSet8EDIT_DTE: TStringField
      FieldName = 'EDIT_DTE'
      Size = 10
    end
    object CDSet8EDIT_ID: TStringField
      FieldName = 'EDIT_ID'
      Size = 5
    end
  end
end
