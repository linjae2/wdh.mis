object GA5200S: TGA5200S
  Left = 1879
  Top = 228
  BorderStyle = bsSingle
  Caption = 'GA5200S '#44540#53468#49324#54637#44288#47532
  ClientHeight = 627
  ClientWidth = 1128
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
  OnCloseQuery = FormCloseQuery
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 12
  object DBGrid1: TDBGrid
    Left = 0
    Top = 213
    Width = 1128
    Height = 395
    Align = alClient
    DataSource = DS1
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -12
    Font.Name = 'Arial'
    Font.Style = [fsBold]
    ImeName = #54620#44397#50612'('#54620#44544')'
    Options = [dgEditing, dgAlwaysShowEditor, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit]
    ParentFont = False
    TabOrder = 1
    TitleFont.Charset = HANGEUL_CHARSET
    TitleFont.Color = clNavy
    TitleFont.Height = -13
    TitleFont.Name = #44404#47548#52404
    TitleFont.Style = [fsBold]
    OnCellClick = DBGrid1CellClick
    OnDrawColumnCell = DBGrid1DrawColumnCell
    OnDblClick = DBGrid1DblClick
    Columns = <
      item
        Expanded = False
        FieldName = 'Lu_DEPT_CD'
        Font.Charset = ANSI_CHARSET
        Font.Color = 8388672
        Font.Height = -12
        Font.Name = 'Arial'
        Font.Style = []
        ReadOnly = True
        Title.Alignment = taCenter
        Title.Font.Charset = ANSI_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = 'Arial'
        Title.Font.Style = [fsBold]
        Width = 91
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Lu_JOBTYPE_CD'
        Font.Charset = ANSI_CHARSET
        Font.Color = 8388672
        Font.Height = -12
        Font.Name = 'Arial'
        Font.Style = []
        ReadOnly = True
        Title.Alignment = taCenter
        Title.Font.Charset = ANSI_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = 'Arial'
        Title.Font.Style = [fsBold]
        Width = 90
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Lu_POSRK_CD'
        Font.Charset = ANSI_CHARSET
        Font.Color = 8388672
        Font.Height = -12
        Font.Name = 'Arial'
        Font.Style = []
        ReadOnly = True
        Title.Alignment = taCenter
        Title.Font.Charset = ANSI_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = 'Arial'
        Title.Font.Style = [fsBold]
        Width = 73
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'ID'
        Font.Charset = ANSI_CHARSET
        Font.Color = 8388672
        Font.Height = -12
        Font.Name = 'Arial'
        Font.Style = []
        ReadOnly = True
        Title.Alignment = taCenter
        Title.Font.Charset = ANSI_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = 'Arial'
        Title.Font.Style = [fsBold]
        Width = 63
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'NM'
        Font.Charset = ANSI_CHARSET
        Font.Color = 8388672
        Font.Height = -12
        Font.Name = 'Arial'
        Font.Style = []
        ReadOnly = True
        Title.Alignment = taCenter
        Title.Font.Charset = ANSI_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = 'Arial'
        Title.Font.Style = [fsBold]
        Width = 63
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'SDTE'
        Font.Charset = ANSI_CHARSET
        Font.Color = 8388672
        Font.Height = -12
        Font.Name = 'Arial'
        Font.Style = []
        ReadOnly = True
        Title.Alignment = taCenter
        Title.Font.Charset = ANSI_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = 'Arial'
        Title.Font.Style = [fsBold]
        Width = 78
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'EDTE'
        Font.Charset = ANSI_CHARSET
        Font.Color = 8388672
        Font.Height = -12
        Font.Name = 'Arial'
        Font.Style = []
        ReadOnly = True
        Title.Alignment = taCenter
        Title.Font.Charset = ANSI_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = 'Arial'
        Title.Font.Style = [fsBold]
        Width = 78
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'DTE_CNT'
        Font.Charset = ANSI_CHARSET
        Font.Color = 8388672
        Font.Height = -12
        Font.Name = 'Arial'
        Font.Style = []
        Title.Alignment = taCenter
        Title.Font.Charset = ANSI_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = 'Arial'
        Title.Font.Style = [fsBold]
        Width = 33
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'CNT'
        Font.Charset = ANSI_CHARSET
        Font.Color = 8388672
        Font.Height = -12
        Font.Name = 'Arial'
        Font.Style = []
        ReadOnly = True
        Title.Alignment = taCenter
        Title.Font.Charset = ANSI_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = 'Arial'
        Title.Font.Style = [fsBold]
        Width = 47
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Lu_CLS_CD'
        Font.Charset = ANSI_CHARSET
        Font.Color = 8388672
        Font.Height = -12
        Font.Name = 'Arial'
        Font.Style = []
        ReadOnly = True
        Title.Alignment = taCenter
        Title.Font.Charset = ANSI_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = 'Arial'
        Title.Font.Style = [fsBold]
        Width = 62
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Lu_RSN_CD'
        Font.Charset = ANSI_CHARSET
        Font.Color = 8388672
        Font.Height = -12
        Font.Name = 'Arial'
        Font.Style = []
        ReadOnly = True
        Title.Alignment = taCenter
        Title.Font.Charset = ANSI_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = 'Arial'
        Title.Font.Style = [fsBold]
        Width = 85
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'YN'
        Font.Charset = ANSI_CHARSET
        Font.Color = 8388672
        Font.Height = -12
        Font.Name = 'Arial'
        Font.Style = []
        ImeMode = imSAlpha
        ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
        PickList.Strings = (
          'Y'
          'N')
        Title.Alignment = taCenter
        Title.Font.Charset = ANSI_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = 'Arial'
        Title.Font.Style = [fsBold]
        Width = 63
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'ACPTNO'
        Font.Charset = ANSI_CHARSET
        Font.Color = 8388672
        Font.Height = -12
        Font.Name = 'Arial'
        Font.Style = []
        Title.Alignment = taCenter
        Title.Font.Charset = ANSI_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = 'Arial'
        Title.Font.Style = [fsBold]
        Width = 0
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'REM'
        Font.Charset = ANSI_CHARSET
        Font.Color = 8388672
        Font.Height = -12
        Font.Name = 'Arial'
        Font.Style = []
        Title.Alignment = taCenter
        Title.Font.Charset = ANSI_CHARSET
        Title.Font.Color = clNavy
        Title.Font.Height = -12
        Title.Font.Name = 'Arial'
        Title.Font.Style = [fsBold]
        Width = 252
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'MONY'
        Font.Charset = ANSI_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        Title.Alignment = taCenter
        Visible = True
      end>
  end
  object Panel2: TPanel
    Left = 0
    Top = 0
    Width = 1128
    Height = 193
    Align = alTop
    TabOrder = 0
    object GroupBox1: TGroupBox
      Left = 1
      Top = 1
      Width = 1126
      Height = 191
      Align = alClient
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      object Label2: TLabel
        Left = 14
        Top = 36
        Width = 59
        Height = 14
        AutoSize = False
        Caption = #44540#53468#51068#51088
        Font.Charset = ANSI_CHARSET
        Font.Color = clNavy
        Font.Height = -12
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
      end
      object Label1: TLabel
        Left = 180
        Top = 37
        Width = 7
        Height = 15
        Caption = '~'
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
      end
      object DTP1: TDateTimePicker
        Left = 76
        Top = 33
        Width = 97
        Height = 23
        Date = 38139.492979745400000000
        Time = 38139.492979745400000000
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = 'Arial'
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        ParentFont = False
        TabOrder = 0
        OnChange = DTP1Change
      end
      object DTP2: TDateTimePicker
        Left = 196
        Top = 33
        Width = 97
        Height = 23
        Date = 38139.493113310200000000
        Time = 38139.493113310200000000
        Font.Charset = ANSI_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = 'Arial'
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        ParentFont = False
        TabOrder = 1
        OnChange = DTP2Change
      end
      object RG1: TRadioGroup
        Left = 330
        Top = 27
        Width = 198
        Height = 37
        Caption = #44208#51116#49324#54637
        Columns = 3
        Font.Charset = ANSI_CHARSET
        Font.Color = clNavy
        Font.Height = -12
        Font.Name = 'Arial'
        Font.Style = []
        ItemIndex = 0
        Items.Strings = (
          #51204#52404
          #48120#54869#51064
          #44208#51116)
        ParentFont = False
        TabOrder = 2
      end
      object rg_1: TRadioGroup
        Left = 16
        Top = 58
        Width = 291
        Height = 37
        Caption = #44396'     '#48516
        Columns = 2
        Font.Charset = ANSI_CHARSET
        Font.Color = clNavy
        Font.Height = -12
        Font.Name = 'Arial'
        Font.Style = []
        ItemIndex = 0
        Items.Strings = (
          #51204#52404#51312#54924
          #48512#49436#51312#54924)
        ParentFont = False
        TabOrder = 3
      end
      object RG2: TRadioGroup
        Left = 16
        Top = 100
        Width = 291
        Height = 38
        Caption = #51649#51333#44396#48516
        Columns = 4
        Font.Charset = ANSI_CHARSET
        Font.Color = clNavy
        Font.Height = -12
        Font.Name = 'Arial'
        Font.Style = []
        ItemIndex = 0
        Items.Strings = (
          #51204'  '#52404
          #51032#47308#51649
          #49324#47924#51649
          #44036#54840#183#48372#44148#51649)
        ParentFont = False
        TabOrder = 4
      end
      object GroupBox2: TGroupBox
        Left = 329
        Top = 66
        Width = 199
        Height = 105
        TabOrder = 5
        object Label7: TLabel
          Left = 13
          Top = 75
          Width = 59
          Height = 14
          AutoSize = False
          Caption = #49457'        '#47749
          Font.Charset = ANSI_CHARSET
          Font.Color = clNavy
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          ParentFont = False
        end
        object Label9: TLabel
          Left = 13
          Top = 14
          Width = 52
          Height = 14
          AutoSize = False
          Caption = #49548#49549#48512#49436
          Font.Charset = ANSI_CHARSET
          Font.Color = clNavy
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          ParentFont = False
        end
        object Label5: TLabel
          Left = 13
          Top = 44
          Width = 59
          Height = 14
          AutoSize = False
          Caption = #44540#53468#44396#48516
          Font.Charset = ANSI_CHARSET
          Font.Color = clNavy
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          ParentFont = False
        end
        object ed_ID: TEdit
          Left = 70
          Top = 74
          Width = 123
          Height = 23
          Font.Charset = ANSI_CHARSET
          Font.Color = clNavy
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          ImeName = #54620#44397#50612'('#54620#44544')'
          ParentFont = False
          TabOrder = 0
          OnKeyDown = ed_IDKeyDown
        end
        object cb_deptcd: TColumnComboBox
          Left = 70
          Top = 12
          Width = 124
          Height = 22
          Color = clWindow
          Version = '1.4.0.2'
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
          Enabled = True
          Font.Charset = ANSI_CHARSET
          Font.Color = clNavy
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          GridLines = True
          ItemIndex = -1
          LookupColumn = 0
          LabelFont.Charset = DEFAULT_CHARSET
          LabelFont.Color = clWindowText
          LabelFont.Height = -11
          LabelFont.Name = 'MS Sans Serif'
          LabelFont.Style = []
          ParentCtl3D = False
          ParentFont = False
          SortColumn = 0
          TabOrder = 1
        end
        object DBLCBox003: TDBLookupComboBox
          Left = 70
          Top = 45
          Width = 124
          Height = 23
          Font.Charset = ANSI_CHARSET
          Font.Color = clNavy
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          ImeName = #54620#44397#50612'('#54620#44544')'
          KeyField = 'CCD'
          ListField = 'CODNAME'
          ListSource = GADMCOS.DS003
          ParentFont = False
          TabOrder = 2
          OnClick = DBLCBox003Click
          OnKeyDown = DBLCBox003KeyDown
        end
      end
      object GroupBox3: TGroupBox
        Left = 537
        Top = 96
        Width = 297
        Height = 47
        TabOrder = 6
        object BitBtn2: TBitBtn
          Left = 4
          Top = 15
          Width = 95
          Height = 25
          Caption = #51068#44292#44208#51116
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          ParentFont = False
          TabOrder = 0
          OnClick = BitBtn2Click
          Glyph.Data = {
            36030000424D3603000000000000360000002800000010000000100000000100
            18000000000000030000120B0000120B00000000000000000000FFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFD6DBDBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFD6DBDB6BAE94D6DBDBFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFD6DBDB6BAE9493CBB76BAE94D6DBDBFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFD6DBDB6BAE9486C9B2A1EDD986C9B26B
            AE94D6DBDBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFD6DBDB
            6BAE9482C8B18AE8D082E6CD8AE8D082C8B16BAE94D6DBDBFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFD6DBDB6BAE9486C9B28CE8D179E5C974E3C778E4C988
            E7CF82C8B16BAE94D6DBDBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF6BAE9493CBB8
            A6EDDB8AE8D07DE5CB79E5C979E5C97DE5CB8AE8D082C8B16BAE94D6DBDBFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFF6BAE948ACAB4A0ECD97DC7AF6BAE9478C6AD84
            E7CE82E6CD8AE8D082C8B16BAE94D6DBDBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            6BAE949ECCBB6BAE94FFFFFF6BAE9496C9B7CCEDE5C9ECE3CCEDE597CAB76BAE
            94D6DBDBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF6BAE94FFFFFFFFFFFFFFFFFF6B
            AE949BCAB9D8F0EAD5EFE9D9F1EB9DCBBA6BAE94D6DBDBFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF6BAE949FCCBCE5F5F1E5F5F1EBF7
            F4A3CEBE6BAE94FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFF6BAE94A3CEBEF3FAF9A4CEBE6BAE94FFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF6BAE94A7CFBF6BAE
            94FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFF6BAE94FFFFFFFFFFFFFFFFFFFFFFFF}
        end
        object BitBtn3: TBitBtn
          Left = 100
          Top = 15
          Width = 95
          Height = 25
          Caption = #51068#44292#48120#44208#51116
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          ParentFont = False
          TabOrder = 1
          OnClick = BitBtn3Click
          Glyph.Data = {
            36030000424D3603000000000000360000002800000010000000100000000100
            18000000000000030000120B0000120B00000000000000000000FFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFD6DBDB4646C1D6DBDBFFFFFFFFFFFFFF
            FFFFD6DBDB4646C1D6DBDBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFD6DBDB
            4646C17C7CDB4646C1D6DBDBFFFFFFD6DBDB4646C17C7CDB4646C1D6DBDBFFFF
            FFFFFFFFFFFFFFFFFFFFD6DBDB4646C17272DB9D9DFF6A6ADB4646C1D6DBDB46
            46C16A6ADB9D9DFF7272DB4646C1D6DBDBFFFFFFFFFFFFFFFFFF4646C17C7CDB
            9D9DFF8484FF7D7DFF5E5EDB4646C15E5EDB7D7DFF8484FF9D9DFF7C7CDB4646
            C1FFFFFFFFFFFFFFFFFFFFFFFF4646C16A6ADB7D7DFF6C6CFF6868FF6A6AFF68
            68FF6C6CFF7D7DFF6A6ADB4646C1FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            4646C15E5EDB6868FF5E5EFF5C5CFF5E5EFF6868FF5E5EDB4646C1FFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFD6DBDB4646C16A6AFF5C5CFF5858FF5C
            5CFF6A6AFF4646C1D6DBDBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFD6DBDB
            4646C17777DBB1B1FFABABFFAAAAFFABABFFB1B1FF7777DB4646C1D6DBDBFFFF
            FFFFFFFFFFFFFFFFFFFFD6DBDB4646C18282DBC9C9FFC2C2FFC1C1FFC1C1FFC1
            C1FFC2C2FFC9C9FF8282DB4646C1D6DBDBFFFFFFFFFFFFFFFFFF4646C18C8CDB
            E2E2FFDBDBFFD9D9FF8383DB4646C18383DBD9D9FFDBDBFFE2E2FF8C8CDB4646
            C1FFFFFFFFFFFFFFFFFFFFFFFF4646C18C8CDBEEEEFF8B8BDB4646C1FFFFFF46
            46C18B8BDBEEEEFF8C8CDB4646C1FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            4646C19191DB4646C1FFFFFFFFFFFFFFFFFF4646C19191DB4646C1FFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF4646C1FFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFF4646C1FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF}
        end
        object BitBtn4: TBitBtn
          Left = 196
          Top = 15
          Width = 95
          Height = 25
          Caption = #51200#51109
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          ParentFont = False
          TabOrder = 2
          OnClick = BitBtn4Click
          Glyph.Data = {
            36040000424D3604000000000000360000002800000010000000100000000100
            20000000000000040000120B0000120B00000000000000000000FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF003E361B003E36
            1B007F7F7F003E361B007F7F7F007F7F7F003E361B003E361B00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF003E361B003E36
            1B00BFBFBF003E361B00BFBFBF00BFBFBF003E361B003E361B00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF003E361B003E36
            1B00BFBFBF00BFBFBF00BFBFBF00BFBFBF003E361B003E361B00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF003E361B003E36
            1B003E361B003E361B003E361B003E361B003E361B003E361B0052483E005248
            3E0052483E0052483E0052483E0052483E0052483E0052483E003E361B003E36
            1B003E361B003E361B003E361B003E361B003E361B003E361B0052483E00FDF8
            F200FDF8F200FDF8F200FDF8F200FDF8F200FDF8F200FDF8F2003E361B00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF003E361B0052483E00FDF8
            F200FDF8F200FDF8F200FDF8F200FDF8F200FDF8F200FDF8F2003E361B00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF003E361B0052483E00FDF8
            F200C5AC9C00C5AC9C00FDF8F200C5AC9C00C5AC9C0098877A003E361B00FF00
            0000FF000000FF0000009B4C2300FF000000FF0000003E361B0052483E00FDF8
            F200FDF8F200FDF8F200FDF8F200FDF8F200FDF8F200FDF8F200FDF8F2005248
            3E00FFFFFF009B4C2300FBAE87009B4C2300FFFFFF00FFFFFF0052483E00FDF8
            F200C5AC9C00C5AC9C00C5AC9C00C5AC9C00FDF8F200C5AC9C00FDF8F2000000
            00009B4C23009B4C2300FBAE87009B4C23009B4C2300FFFFFF0052483E00FDF8
            F200FDF8F200FDF8F200FDF8F200FDF8F200FDF8F200FDF8F200FDF8F2009B4C
            23009B4C2300FBAE8700FBAE8700FBAE87009B4C23009B4C230052483E00FDF8
            F200C5AC9C00C5AC9C00FDF8F20052483E0052483E0052483E0052483E005248
            3E00FFFFFF009B4C2300FBAE87009B4C2300FFFFFF00FFFFFF0052483E00FDF8
            F200FDF8F200FDF8F200FDF8F20052483E00FDF8F200FDF8F20052483E00FFFF
            FF00FFFFFF009B4C2300FBAE87009B4C2300FFFFFF00FFFFFF0052483E00FDF8
            F200C5AC9C0098877A00FDF8F20052483E00FDF8F20052483E00FFFFFF00FFFF
            FF00FFFFFF009B4C23009B4C23009B4C2300FFFFFF00FFFFFF0052483E00FDF8
            F200FDF8F200FDF8F200FDF8F20052483E0052483E00FFFFFF009B4C23009B4C
            23009B4C23009B4C23009B4C2300FFFFFF00FFFFFF00FFFFFF0052483E005248
            3E0052483E0052483E0052483E0052483E00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00}
        end
      end
      object GroupBox4: TGroupBox
        Left = 537
        Top = 164
        Width = 297
        Height = 47
        TabOrder = 7
        Visible = False
        object bbt_delete: TBitBtn
          Left = 199
          Top = 13
          Width = 90
          Height = 25
          Caption = #49325#51228'(&D)'
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          ParentFont = False
          TabOrder = 0
          Visible = False
          OnClick = bbt_deleteClick
          Glyph.Data = {
            36030000424D3603000000000000360000002800000010000000100000000100
            18000000000000030000120B0000120B00000000000000000000FFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF7178C83B45CB5F67
            C5A2A6D7FFFFFFFFFFFFFFFFFFCC9966CC9966CC9966CC9966A2A6D7A2A6D7CC
            9966CC9966979BD3404BD94850C83D47D16E74C8FFFFFFFFFFFFFFFFFFCC9966
            F9F9FCF9F9FCA2A6D76C73D06B72D3646BC5E7E8F4686FCC3741CCFFFFFF7A81
            CC3A43C7A2A6D7FFFFFFFFFFFFCC9966F9F9FCE5E5E54A53C64A53CF5962C53F
            4ADD555DC0515AC23C46C9FFFFFF9095D13741C8A2A6D7FFFFFFFFFFFFCC9966
            F9F9FCF9F9FC414BC76870C7FFFFFF767CCB4250D2CBA376414FD67076C6525A
            CB4851C6FFFFFFFFFFFFFFFFFFCC9966F9F9FCE5E5E5757BCA3B46CCC7C9E6AE
            B2DB3B48D4DBBD9CEECCA6404CDE3A43D19CA0D5FFFFFFFFFFFFFFFFFFCC9966
            F9F9FCF9F9FCF9F9FC4D55C43C46CF3D48CD3F4CD7D8BC9AF6EAE1CCAD83CC99
            66FFFFFFFFFFFFFFFFFFFFFFFFCC9966F9F9FCE5E5E5E5E5E5E5E5E5767DCA55
            5DC87F85CAC9AD87F0E0D0C7AA83CC9966FFFFFFFFFFFFFFFFFFFFFFFFCC9966
            F9F9FCF9F9FCF9F9FCF9F9FCF9F9FCF9F9FCF9F9FCD5BFA2F6EADDE1CDB4C5AA
            86FFFFFFFFFFFFFFFFFFFFFFFFCC9966F9F9FCE5E5E5E5E5E5E5E5E5E5E5E5E5
            E5E5E5E5E5D6C1A5F1E2D4D0B593F5EBE0FFFFFFFFFFFFFFFFFFFFFFFFCC9966
            F9F9FCF9F9FCF9F9FCF9F9FCF9F9FCF9F9FCF9F9FCD7C2A6EEDFCED6C2A7CBB0
            8FE9D8C5D6C3AAFFFFFFFFFFFFCC9966F9F9FCE5E5E5E5E5E5E5E5E5E5E5E5E5
            E5E5F9F9FCD8C5AAE7D5C1EDE5D9F3EEE6CAAF8FDAC4A9E3D5C3FFFFFFCC9966
            F9F9FCF9F9FCF9F9FCF9F9FCF9F9FCF9F9FCF9F9FCD9C6ACDEC9AFCC9966FFFF
            FFEFE7DCC8AB86C4A783FFFFFFCC9966F9F9FCF9F9FCF9F9FCF9F9FCF9F9FCF9
            F9FCF9F9FCDAC8AFD7BFA2FFFFFFFFFFFFFFFFFFEDE5D9BB9A70FFFFFFCC9966
            CC9966CC9966CC9966CC9966CC9966CC9966CC9966DBC9B1D2BA99FFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
            FFFFFFFFFFECE3D5FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF}
        end
        object bbt_input: TBitBtn
          Left = 17
          Top = 13
          Width = 90
          Height = 25
          Caption = #52628#44032'(&N)'
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          ParentFont = False
          TabOrder = 1
          Visible = False
          OnClick = bbt_inputClick
          Glyph.Data = {
            36030000424D3603000000000000360000002800000010000000100000000100
            18000000000000030000120B0000120B00000000000000000000FFFFFFE2E2E2
            CBCBCBC9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C96B977B22703E196B
            3722703E77A286FFFFFFFFFFFFCBCBCBF9F9F9FCFCFCFCFCFCFCFCFCFCFCFCFC
            FCFCFCFCFC86B196288C5364BA8D95D2B264BA8D288C5381AE91FEFEFEC9C9C9
            FCFCFCFCFCFCFCFCFCFCFCFCFCFCFCFCFCFCFCFCFC22713F62BA8B60BA87FFFF
            FF60B98767BC8F20703DFEFEFEC9C9C9FCFCFCFCFCFCFCFCFCFCFCFCFCFCFCFB
            FBFBFBFBFB317B4C9CD4B6FFFFFFFFFFFFFFFFFF95D2B2196B37FEFEFEC9C9C9
            FCFCFCFCFCFCFCFCFCFCFCFCFBFBFBFBFBFBFAFAFA4A8B6290D3B192D6B1FFFF
            FF65BC8C67BC8F20703DFEFEFEC9C9C9FCFCFCFCFCFCFCFCFCFCFCFCFBFBFBFB
            FBFBFBFBFBA5C4B161AB8195D4B4BAE6D06ABB8F2D8F5781AE91FEFEFEC9C9C9
            FCFCFCFCFCFCFCFCFCFCFCFCFCFCFCFCFCFCFCFCFCFBFBFBABC8B66099754F8E
            664A8A617EA18BFEFEFEFEFEFEC9C9C9FCFCFCFCFCFCFCFCFCFCFCFCFCFCFCFC
            FCFCFCFCFCFAFAFAF9F9F9F6F6F6F6F6F6FCFCFCC9C9C9FEFEFEFEFEFEC9C9C9
            FCFCFCFCFCFCFCFCFCFCFCFCFCFCFCFCFCFCFBFBFBF8F8F8F6F6F6F3F3F3F2F2
            F2FCFCFCC9C9C9FEFEFEFEFEFEC9C9C9FCFCFCFCFCFCFCFCFCFCFCFCFCFCFCFB
            FBFBF8F8F8F5F5F5F2F2F2EFEFEFEDEDEDFCFCFCC9C9C9FEFEFEFEFEFEC9C9C9
            FCFCFCFBFBFBFCFCFCFCFCFCFBFBFBF8F8F8F5F5F5F1F1F1ECECECEAEAEAE6E6
            E6FCFCFCC9C9C9FEFEFEFEFEFEC9C9C9FCFCFCF9F9F9F9F9F9F9F9F9F7F7F7F6
            F6F6F2F2F2EBEBEBFCFCFCFCFCFCFCFCFCFCFCFCC9C9C9FEFEFEFEFEFEC9C9C9
            FCFCFCF7F7F7F9F9F9F7F7F7F7F7F7F3F3F3F0F0F0EAEAEAFCFCFCF6F6F6F4F4
            F4C5C5C5DFDFDFFFFFFFFFFFFFC9C9C9FBFBFBF4F4F4F5F5F5F5F5F5F5F5F5F1
            F1F1EFEFEFE9E9E9FCFCFCE7E7E7C3C3C3DFDFDFFDFDFDFFFFFFFFFFFFCCCCCC
            F8F8F8FBFBFBFCFCFCFCFCFCFCFCFCFCFCFCFCFCFCFCFCFCF8F8F8C2C2C2DFDF
            DFFDFDFDFFFFFFFFFFFFFFFFFFE3E3E3CCCCCCC9C9C9C9C9C9C9C9C9C9C9C9C9
            C9C9C9C9C9C9C9C9C9C9C9DFDFDFFDFDFDFFFFFFFFFFFFFFFFFF}
        end
        object bbt_save: TBitBtn
          Left = 108
          Top = 13
          Width = 90
          Height = 25
          Caption = #51200#51109'(&S)'
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          ParentFont = False
          TabOrder = 2
          Visible = False
          OnClick = bbt_saveClick
          Glyph.Data = {
            36040000424D3604000000000000360000002800000010000000100000000100
            20000000000000040000120B0000120B00000000000000000000FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF003E361B003E36
            1B007F7F7F003E361B007F7F7F007F7F7F003E361B003E361B00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF003E361B003E36
            1B00BFBFBF003E361B00BFBFBF00BFBFBF003E361B003E361B00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF003E361B003E36
            1B00BFBFBF00BFBFBF00BFBFBF00BFBFBF003E361B003E361B00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF003E361B003E36
            1B003E361B003E361B003E361B003E361B003E361B003E361B0052483E005248
            3E0052483E0052483E0052483E0052483E0052483E0052483E003E361B003E36
            1B003E361B003E361B003E361B003E361B003E361B003E361B0052483E00FDF8
            F200FDF8F200FDF8F200FDF8F200FDF8F200FDF8F200FDF8F2003E361B00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF003E361B0052483E00FDF8
            F200FDF8F200FDF8F200FDF8F200FDF8F200FDF8F200FDF8F2003E361B00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF003E361B0052483E00FDF8
            F200C5AC9C00C5AC9C00FDF8F200C5AC9C00C5AC9C0098877A003E361B00FF00
            0000FF000000FF0000009B4C2300FF000000FF0000003E361B0052483E00FDF8
            F200FDF8F200FDF8F200FDF8F200FDF8F200FDF8F200FDF8F200FDF8F2005248
            3E00FFFFFF009B4C2300FBAE87009B4C2300FFFFFF00FFFFFF0052483E00FDF8
            F200C5AC9C00C5AC9C00C5AC9C00C5AC9C00FDF8F200C5AC9C00FDF8F2000000
            00009B4C23009B4C2300FBAE87009B4C23009B4C2300FFFFFF0052483E00FDF8
            F200FDF8F200FDF8F200FDF8F200FDF8F200FDF8F200FDF8F200FDF8F2009B4C
            23009B4C2300FBAE8700FBAE8700FBAE87009B4C23009B4C230052483E00FDF8
            F200C5AC9C00C5AC9C00FDF8F20052483E0052483E0052483E0052483E005248
            3E00FFFFFF009B4C2300FBAE87009B4C2300FFFFFF00FFFFFF0052483E00FDF8
            F200FDF8F200FDF8F200FDF8F20052483E00FDF8F200FDF8F20052483E00FFFF
            FF00FFFFFF009B4C2300FBAE87009B4C2300FFFFFF00FFFFFF0052483E00FDF8
            F200C5AC9C0098877A00FDF8F20052483E00FDF8F20052483E00FFFFFF00FFFF
            FF00FFFFFF009B4C23009B4C23009B4C2300FFFFFF00FFFFFF0052483E00FDF8
            F200FDF8F200FDF8F200FDF8F20052483E0052483E00FFFFFF009B4C23009B4C
            23009B4C23009B4C23009B4C2300FFFFFF00FFFFFF00FFFFFF0052483E005248
            3E0052483E0052483E0052483E0052483E00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00}
        end
      end
      object GroupBox5: TGroupBox
        Left = 537
        Top = 37
        Width = 297
        Height = 47
        TabOrder = 8
        object bbt_close: TBitBtn
          Left = 198
          Top = 14
          Width = 90
          Height = 25
          Caption = #51333#47308'(&X)'
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          ParentFont = False
          TabOrder = 0
          OnClick = bbt_closeClick
          Glyph.Data = {
            36060000424D3606000000000000360400002800000020000000100000000100
            08000000000000020000730B0000730B00000001000000000000000000003300
            00006600000099000000CC000000FF0000000033000033330000663300009933
            0000CC330000FF33000000660000336600006666000099660000CC660000FF66
            000000990000339900006699000099990000CC990000FF99000000CC000033CC
            000066CC000099CC0000CCCC0000FFCC000000FF000033FF000066FF000099FF
            0000CCFF0000FFFF000000003300330033006600330099003300CC003300FF00
            330000333300333333006633330099333300CC333300FF333300006633003366
            33006666330099663300CC663300FF6633000099330033993300669933009999
            3300CC993300FF99330000CC330033CC330066CC330099CC3300CCCC3300FFCC
            330000FF330033FF330066FF330099FF3300CCFF3300FFFF3300000066003300
            66006600660099006600CC006600FF0066000033660033336600663366009933
            6600CC336600FF33660000666600336666006666660099666600CC666600FF66
            660000996600339966006699660099996600CC996600FF99660000CC660033CC
            660066CC660099CC6600CCCC6600FFCC660000FF660033FF660066FF660099FF
            6600CCFF6600FFFF660000009900330099006600990099009900CC009900FF00
            990000339900333399006633990099339900CC339900FF339900006699003366
            99006666990099669900CC669900FF6699000099990033999900669999009999
            9900CC999900FF99990000CC990033CC990066CC990099CC9900CCCC9900FFCC
            990000FF990033FF990066FF990099FF9900CCFF9900FFFF99000000CC003300
            CC006600CC009900CC00CC00CC00FF00CC000033CC003333CC006633CC009933
            CC00CC33CC00FF33CC000066CC003366CC006666CC009966CC00CC66CC00FF66
            CC000099CC003399CC006699CC009999CC00CC99CC00FF99CC0000CCCC0033CC
            CC0066CCCC0099CCCC00CCCCCC00FFCCCC0000FFCC0033FFCC0066FFCC0099FF
            CC00CCFFCC00FFFFCC000000FF003300FF006600FF009900FF00CC00FF00FF00
            FF000033FF003333FF006633FF009933FF00CC33FF00FF33FF000066FF003366
            FF006666FF009966FF00CC66FF00FF66FF000099FF003399FF006699FF009999
            FF00CC99FF00FF99FF0000CCFF0033CCFF0066CCFF0099CCFF00CCCCFF00FFCC
            FF0000FFFF0033FFFF0066FFFF0099FFFF00CCFFFF00FFFFFF00000080000080
            000000808000800000008000800080800000C0C0C00080808000191919004C4C
            4C00B2B2B200E5E5E500C8AC2800E0CC6600F2EABF00B59B2400D8E9EC009933
            6600D075A300ECC6D900646F710099A8AC00E2EFF10000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000E8E8E8E8E8E8
            EEE8E8E8E8E8E8E8E8E8E8E8E8E8E8E8EEE8E8E8E8E8E8E8E8E8E8E8E8EEE3AC
            E3EEE8E8E8E8E8E8E8E8E8E8E8EEE8ACE3EEE8E8E8E8E8E8E8E8E8EEE3E28257
            57E2ACE3EEE8E8E8E8E8E8EEE8E2818181E2ACE8EEE8E8E8E8E8E382578282D7
            578181E2E3E8E8E8E8E8E881818181D7818181E2E8E8E8E8E8E857828989ADD7
            57797979EEE8E8E8E8E88181DEDEACD781818181EEE8E8E8E8E857898989ADD7
            57AAAAA2D7ADE8E8E8E881DEDEDEACD781DEDE81D7ACE8E8E8E857898989ADD7
            57AACEA3AD10E8E8E8E881DEDEDEACD781DEAC81AC81E8E8E8E85789825EADD7
            57ABCFE21110E8E8E8E881DE8181ACD781ACACE28181E8E8E8E8578957D7ADD7
            57ABDE101010101010E881DE56D7ACD781ACDE818181818181E857898257ADD7
            57E810101010101010E881DE8156ACD781E381818181818181E857898989ADD7
            57E882101010101010E881DEDEDEACD781E381818181818181E857898989ADD7
            57ACEE821110E8E8E8E881DEDEDEACD781ACEE818181E8E8E8E857898989ADD7
            57ABE8AB8910E8E8E8E881DEDEDEACD781ACE3ACDE81E8E8E8E857828989ADD7
            57ACE8A3E889E8E8E8E88181DEDEACD781ACE381E8DEE8E8E8E8E8DE5E8288D7
            57A2A2A2E8E8E8E8E8E8E8DE8181DED781818181E8E8E8E8E8E8E8E8E8AC8257
            57E8E8E8E8E8E8E8E8E8E8E8E8AC818181E8E8E8E8E8E8E8E8E8}
          NumGlyphs = 2
        end
        object bbt_find: TBitBtn
          Tag = 1
          Left = 17
          Top = 14
          Width = 90
          Height = 25
          Caption = #51312#54924'(&F)'
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          ParentFont = False
          TabOrder = 1
          OnClick = bbt_findClick
          Glyph.Data = {
            36030000424D3603000000000000360000002800000010000000100000000100
            18000000000000030000120B0000120B00000000000000000000FFFFFFE2E2E2
            CBCBCBC9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9C9
            C993ABBE598FBD508ABAFFFFFFCBCBCBF9F9F9FCFCFCFCFCFCFCFCFCFCFCFCFC
            FCFCFCFCFCFCFCFCFCFCFCFCFCFCB5CADE6C9ECC92B9DE5088B9FFFFFFC9C9C9
            FCFCFCFCFCFCFCFCFCFCFCFCFCFCFCF8F3EEEEDBCBE6C6ABE6C5A9DFBB9CB6A3
            979CB8D36397C8B6CCE0FFFFFFC9C9C9FCFCFCFCFCFCFCFCFCFCFCFCFCFCFCE7
            D3C1F2DCC9F8E3CEF7E0C7F8E2CBF3D1B3B2A39997ADC3FFFFFFFFFFFFC9C9C9
            FCFCFCFCFCFCFCFCFCFCFCFCFBFBFBE5C4A8F5E5D6F4DAC1F3D8BDF3D8BDF8E3
            CCD9B69AC9C9C9FFFFFFFFFFFFC9C9C9FCFCFCFCFCFCFCFCFCFCFCFCFBFBFBE0
            BD9EF8EADCF4DDC6F4DCC4F3D8BDF8E2CDE4C1A4C9C9C9FFFFFFFFFFFFC9C9C9
            FCFCFCFCFCFCFCFCFCFCFCFCFCFCFCE6C6AAF3E4D6F6E0CAF5DEC6F5DEC5F8E6
            D3E0C2A8C9C9C9FFFFFFFFFFFFC9C9C9FCFCFCFCFCFCFCFCFCFCFCFCFCFCFCE1
            D2C2E9CDB4F5E7DBF8ECDFF2DDC9EBD0B8E2CFBDC9C9C9FFFFFFFFFFFFC9C9C9
            FCFCFCFCFCFCFCFCFCFCFCFCFCFCFCFBFCFCE2D3C1DAC6ACE1BFA0E5C4A7E3CD
            B6F5F9FAC9C9C9FFFFFFFFFFFFC9C9C9FCFCFCFCFCFCFCFCFCFCFCFCFCFCFCFB
            FBFBF8F8F8F5F5F5F2F2F2EFEFEFEDEDEDFCFCFCC9C9C9FFFFFFFFFFFFC9C9C9
            FCFCFCFBFBFBFCFCFCFCFCFCFBFBFBF8F8F8F5F5F5F1F1F1ECECECEAEAEAE6E6
            E6FCFCFCC9C9C9FFFFFFFFFFFFC9C9C9FCFCFCF9F9F9F9F9F9F9F9F9F7F7F7F6
            F6F6F2F2F2EBEBEBFCFCFCFCFCFCFCFCFCFCFCFCC9C9C9FFFFFFFFFFFFC9C9C9
            FCFCFCF7F7F7F9F9F9F7F7F7F7F7F7F3F3F3F0F0F0EAEAEAFCFCFCF6F6F6F4F4
            F4C5C5C5DFDFDFFFFFFFFFFFFFC9C9C9FBFBFBF4F4F4F5F5F5F5F5F5F5F5F5F1
            F1F1EFEFEFE9E9E9FCFCFCE7E7E7C3C3C3DFDFDFFFFFFFFFFFFFFFFFFFCCCCCC
            F8F8F8FBFBFBFCFCFCFCFCFCFCFCFCFCFCFCFCFCFCFCFCFCF8F8F8C2C2C2DFDF
            DFFFFFFFFFFFFFFFFFFFFFFFFFE3E3E3CCCCCCC9C9C9C9C9C9C9C9C9C9C9C9C9
            C9C9C9C9C9C9C9C9C9C9C9DFDFDFFFFFFFFFFFFFFFFFFFFFFFFF}
        end
        object BitBtn1: TBitBtn
          Left = 107
          Top = 14
          Width = 90
          Height = 25
          Caption = '&EXCEL'#48320#54872
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          ParentFont = False
          TabOrder = 2
          OnClick = BitBtn1Click
          Glyph.Data = {
            36030000424D3603000000000000360000002800000010000000100000000100
            18000000000000030000120B0000120B00000000000000000000FFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFF5786585786585786585786585786585786585786
            58578658578658578658FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF578658EC
            F4EDEBF3ECE9F2E8E7F0E6E0ECE0D9E8DADAE9DBD8E7D9578658FFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFF578658E1FEE4E3FAE4E2F8E5E0F6E378B27B1E59
            27304E35D0EED5578658FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF578658E4
            FFE7768D77354B38354B38326C3556915F3B5940D0EED5578658FFFFFFFFFFFF
            FFFFFFFFFFFFFFFFFFFFFFFF578658F3F9F4F1F7F26296676AB16F75C4812764
            328BAA8DD3F2D5578658FFFFFF52483E52483E52483E52483E52483E578658F8
            FBF9F7FAF8DBFFDC44834B569D5EBDFFBEE3EEE4E0EBE1578658FFFFFF52483E
            D1B8A8D1B8A8D1B8A8D1B8A8578658FAFDFBF9FCFA57865895D49C3C83440E5C
            0FE5F0E6E3EEE4578658FFFFFF52483EFFEBDBFFFAE9A38873FFEBDB578658E7
            FFE97DA37F6BA87066A36BDBFFE0478A4C578257D5FED8578658FFFFFF52483E
            FDEDE0FFFAE9A38873FDEDE0578658FFFEFFFDFCFEFEFEFEFCFCFCF6F9F77646
            2EEEF5EEECF3EC578658FFFFFF52483EFFF2E5C4AB9B98877AFFF2E557865857
            865857865857865857865876462E76462E76462E578658578658FFFFFF52483E
            FFFFF7FFFEFEFFFEFDFFFDFDFFFEFEFFF6E252483EFFFFFF76462EFBAE87FBAE
            87FBAE8776462EFFFFFFFFFFFF52483EFFFFF7FFFEFDFFFCF952483E52483E52
            483E52483E76462E76462E76462EFBAE8776462E76462E76462EFFFFFF52483E
            FFFFF8DDCFC3FFFDF652483EF3DECFE7D5C452483EFFFFFFFFFFFFFBAE87FBAE
            8776462EFFFFFFFFFFFFFFFFFF52483EFFFFF9FFFFF4FFFDF652483EF3DECF52
            483EFFFFFFFFFFFFFFFFFFFBAE87FBAE8776462EFFFFFFFFFFFFFFFFFF52483E
            FFFFF7FFFFF7FFFEF252483E52483EFFFFFFFFFFFFFFFFFFFFFFFFFBAE87FBAE
            8776462EFFFFFFFFFFFFFFFFFF52483E52483E52483E52483E52483EFFFFFFFF
            FFFF76462E76462E76462E76462E76462EFFFFFFFFFFFFFFFFFF}
        end
      end
    end
    object Panel4: TPanel
      Left = 1
      Top = 0
      Width = 107
      Height = 19
      BevelOuter = bvNone
      Caption = #51312#54924#51312#44148
      Color = clNavy
      Font.Charset = ANSI_CHARSET
      Font.Color = clWhite
      Font.Height = -12
      Font.Name = 'Arial'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 1
    end
  end
  object pl_Wait2: TPanel
    Left = 311
    Top = 251
    Width = 253
    Height = 56
    BevelInner = bvLowered
    BevelWidth = 2
    Color = 8421631
    TabOrder = 2
    Visible = False
    object Label6: TLabel
      Left = 77
      Top = 23
      Width = 119
      Height = 15
      Caption = #51088#47308#51312#54924' '#51473' '#51077#45768#45796'...'
      Font.Charset = ANSI_CHARSET
      Font.Color = clBlack
      Font.Height = -12
      Font.Name = 'Arial'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Animate1: TAnimate
      Left = 17
      Top = 5
      Width = 272
      Height = 60
      Active = True
      CommonAVI = aviFindComputer
      StopFrame = 1
    end
  end
  object DBNavigator1: TDBNavigator
    Left = 0
    Top = 193
    Width = 1128
    Height = 20
    DataSource = DS1
    VisibleButtons = [nbFirst, nbPrior, nbNext, nbLast]
    Align = alTop
    Hints.Strings = (
      #52395#48264#51704#47196
      #51060#51204#51004#47196
      #45796#51020#51004#47196
      #47560#51648#47561#51004#47196)
    ParentShowHint = False
    ShowHint = True
    TabOrder = 3
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 608
    Width = 1128
    Height = 19
    Panels = <>
  end
  object Panel8: TPanel
    Left = 73
    Top = 157
    Width = 51
    Height = 16
    BevelOuter = bvNone
    Caption = #54869'   '#51064
    Color = 8453888
    Font.Charset = ANSI_CHARSET
    Font.Color = clBlack
    Font.Height = -12
    Font.Name = 'Arial'
    Font.Style = []
    ParentFont = False
    TabOrder = 5
  end
  object Panel11: TPanel
    Left = 20
    Top = 157
    Width = 51
    Height = 16
    BevelOuter = bvNone
    Caption = #48120#54869#51064
    Color = clWhite
    Font.Charset = ANSI_CHARSET
    Font.Color = clBlack
    Font.Height = -12
    Font.Name = 'Arial'
    Font.Style = []
    ParentFont = False
    TabOrder = 6
  end
  object Memo1: TMemo
    Left = 152
    Top = 304
    Width = 561
    Height = 121
    ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
    Lines.Strings = (
      'Memo1')
    TabOrder = 7
    Visible = False
  end
  object DSnm: TDataSource
    DataSet = CDSetnm
    Left = 304
    Top = 512
  end
  object DS1: TDataSource
    DataSet = CDSet1
    Left = 120
    Top = 512
  end
  object DS3: TDataSource
    DataSet = CDSet3
    Left = 230
    Top = 512
  end
  object SaveDialog1: TSaveDialog
    Filter = 'EXCEL FILE|*.xls'
    Options = [ofOverwritePrompt, ofHideReadOnly, ofEnableSizing]
    Left = 348
    Top = 512
  end
  object CDSet1: TADOQuery
    Connection = GADMCOS.ADOConn
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    BeforePost = CDSet1BeforePost
    BeforeDelete = CDSet1BeforeDelete
    Parameters = <>
    SQL.Strings = (
      'SELECT  '#39#39' NM, 0 CNT ,*    FROM GAWRKSAT')
    Left = 80
    Top = 512
    object CDSet1Ca_RecNo: TIntegerField
      DisplayLabel = #49692#49436
      FieldKind = fkCalculated
      FieldName = 'Ca_RecNo'
      ReadOnly = True
      Calculated = True
    end
    object CDSet1ID: TStringField
      Tag = 1
      DisplayLabel = #44060#51064#48264#54840
      FieldName = 'ID'
    end
    object CDSet1NM: TStringField
      Tag = 1
      DisplayLabel = #49457#47749
      FieldName = 'NM'
    end
    object CDSet1Lu_DEPT_CD: TStringField
      Tag = 1
      DisplayLabel = #48512#49436#47749
      FieldKind = fkLookup
      FieldName = 'Lu_DEPT_CD'
      LookupDataSet = GADMCOS.CDSet_dept
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'DEPT_CD'
      LookupCache = True
      Lookup = True
    end
    object CDSet1Lu_JOBTYPE_CD: TStringField
      Tag = 1
      DisplayLabel = #51649#51333
      FieldKind = fkLookup
      FieldName = 'Lu_JOBTYPE_CD'
      LookupDataSet = GADMCOS.CDSet005
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'JOBTYPE_CD'
      LookupCache = True
      Lookup = True
    end
    object CDSet1Lu_POSRK_CD: TStringField
      Tag = 1
      DisplayLabel = #51649#44553
      FieldKind = fkLookup
      FieldName = 'Lu_POSRK_CD'
      LookupDataSet = GADMCOS.CDSet007
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'POSRK_CD'
      LookupCache = True
      Lookup = True
    end
    object CDSet1ACPTNO: TStringField
      DisplayLabel = #51217#49688#48264#54840
      FieldName = 'ACPTNO'
    end
    object CDSet1SDTE: TStringField
      Tag = 2
      DisplayLabel = #44540#53468#49884#51089#51068
      FieldName = 'SDTE'
      EditMask = '9999-99-99;0;_'
    end
    object CDSet1SEQ: TIntegerField
      FieldName = 'SEQ'
    end
    object CDSet1EDTE: TStringField
      Tag = 2
      DisplayLabel = #44540#53468#51333#47308#51068
      FieldName = 'EDTE'
      EditMask = '9999-99-99;0;_'
    end
    object CDSet1DTE_CNT: TBCDField
      DisplayLabel = #51068#49688
      FieldName = 'DTE_CNT'
      Precision = 12
      Size = 0
    end
    object CDSet1CNT: TIntegerField
      DisplayLabel = #49892#51068#49688
      FieldName = 'CNT'
    end
    object CDSet1Lu_CLS_CD: TStringField
      Tag = 1
      DisplayLabel = #44540#53468#44396#48516
      FieldKind = fkLookup
      FieldName = 'Lu_CLS_CD'
      LookupDataSet = GADMCOS.CDSet0033
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'CLS_CD'
      LookupCache = True
      Lookup = True
    end
    object CDSet1Lu_RSN_CD: TStringField
      Tag = 1
      DisplayLabel = #44540#53468#49324#50976
      FieldKind = fkLookup
      FieldName = 'Lu_RSN_CD'
      LookupDataSet = GADMCOS.CDSet003r
      LookupKeyFields = 'RSN_CD'
      LookupResultField = 'RSN_NM'
      KeyFields = 'RSN_CD'
      LookupCache = True
      Lookup = True
    end
    object CDSet1CLS_CD: TStringField
      DisplayLabel = #44540#53468#44396#48516#53076#46300
      FieldName = 'CLS_CD'
    end
    object CDSet1RSN_CD: TStringField
      DisplayLabel = #44540#53468#49324#50976#53076#46300
      FieldName = 'RSN_CD'
    end
    object CDSet1YN: TStringField
      Tag = 1
      DisplayLabel = #44208#51116#50668#48512
      FieldName = 'YN'
      Size = 1
    end
    object CDSet1REM: TStringField
      Tag = 1
      DisplayLabel = #51201#50836
      FieldName = 'REM'
      Size = 100
    end
    object CDSet1DEPT_CD: TStringField
      FieldName = 'DEPT_CD'
    end
    object CDSet1JOBTYPE_CD: TStringField
      FieldName = 'JOBTYPE_CD'
    end
    object CDSet1POSRK_CD: TStringField
      FieldName = 'POSRK_CD'
    end
    object CDSet1COST_UNT_CD: TStringField
      FieldName = 'COST_UNT_CD'
    end
    object CDSet1EDIT_ID: TStringField
      FieldName = 'EDIT_ID'
    end
    object CDSet1OCC_DTE: TStringField
      FieldName = 'OCC_DTE'
    end
    object CDSet1MONY: TBCDField
      DisplayLabel = #44552#50529
      FieldName = 'MONY'
      Precision = 12
      Size = 0
    end
    object CDSet1BOKJI_YN: TStringField
      FieldName = 'BOKJI_YN'
    end
    object CDSet1EDIT_DTE: TStringField
      FieldName = 'EDIT_DTE'
      Size = 10
    end
  end
  object CDSet3: TADOQuery
    Connection = GADMCOS.ADOConn
    LockType = ltBatchOptimistic
    BeforeDelete = CDSet3BeforeDelete
    Parameters = <>
    Left = 192
    Top = 512
    object CDSet3DTE: TStringField
      DisplayLabel = #44540#53468#51068#51088
      FieldName = 'DTE'
      EditMask = '!9999-99-00;0; '
    end
    object CDSet3CLS_CD: TStringField
      DisplayLabel = #53076#46300
      FieldName = 'CLS_CD'
    end
    object CDSet3CODNAME: TStringField
      DisplayLabel = #44540#53468#44396#48516
      FieldName = 'CODNAME'
    end
    object CDSet3ID: TStringField
      FieldName = 'ID'
      Visible = False
    end
    object CDSet3SDTE: TStringField
      FieldName = 'SDTE'
      Visible = False
    end
  end
  object CDSetnm: TADOQuery
    Connection = GADMCOS.ADOConn
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    Parameters = <>
    SQL.Strings = (
      'SELECT * FROM GAINSAMT')
    Left = 264
    Top = 512
    object CDSetnmLu_DEPT_CD: TStringField
      DisplayLabel = #49548#49549#48512#49436
      FieldKind = fkLookup
      FieldName = 'Lu_DEPT_CD'
      LookupDataSet = GADMCOS.CDSet099
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'DEPT_CD'
      Lookup = True
    end
    object CDSetnmLu_JOBTYPE_CD: TStringField
      DisplayLabel = #51649#51333
      FieldKind = fkLookup
      FieldName = 'Lu_JOBTYPE_CD'
      LookupDataSet = GADMCOS.CDSet005
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'JOBTYPE_CD'
      Lookup = True
    end
    object CDSetnmLu_POSRK_CD: TStringField
      DisplayLabel = #51649#44553
      FieldKind = fkLookup
      FieldName = 'Lu_POSRK_CD'
      LookupDataSet = GADMCOS.CDSet007
      LookupKeyFields = 'CCD'
      LookupResultField = 'CODNAME'
      KeyFields = 'POSRK_CD'
      Lookup = True
    end
    object CDSetnmID: TStringField
      FieldName = 'ID'
    end
    object CDSetnmNM: TStringField
      FieldName = 'NM'
    end
    object CDSetnmJOBTYPE_CD: TStringField
      FieldName = 'JOBTYPE_CD'
    end
    object CDSetnmPOSRK_CD: TStringField
      FieldName = 'POSRK_CD'
    end
    object CDSetnmDEPT_CD: TStringField
      FieldName = 'DEPT_CD'
    end
  end
  object CDSet4: TADOQuery
    Connection = GADMCOS.ADOConn
    Parameters = <>
    Left = 48
    Top = 512
    object CDSet3DEPT_CD: TStringField
      FieldName = 'DEPT_CD'
    end
    object CDSet3DEPT_NM: TStringField
      FieldName = 'DEPT_NM'
      Size = 50
    end
  end
  object ADOQuery1: TADOQuery
    Connection = GADMCOS.ADOConn
    Parameters = <>
    Left = 160
    Top = 512
  end
end
