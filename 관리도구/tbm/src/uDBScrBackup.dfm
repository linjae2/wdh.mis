object frmdbsrcbackup: Tfrmdbsrcbackup
  Left = 253
  Top = 149
  Width = 870
  Height = 640
  Caption = 'frmdbsrcbackup'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = #44404#47548#52404
  Font.Style = []
  FormStyle = fsMDIChild
  OldCreateOrder = False
  Position = poDefault
  Visible = True
  OnClose = FormClose
  OnDestroy = FormDestroy
  PixelsPerInch = 96
  TextHeight = 12
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 862
    Height = 613
    Align = alClient
    BevelInner = bvLowered
    BorderWidth = 4
    TabOrder = 2
    object Panel2: TPanel
      Left = 6
      Top = 6
      Width = 333
      Height = 601
      Align = alLeft
      BevelInner = bvLowered
      BorderWidth = 4
      TabOrder = 0
      object DBGrid1: TDBGrid
        Left = 6
        Top = 62
        Width = 321
        Height = 533
        Align = alClient
        BorderStyle = bsNone
        DataSource = DataSource1
        ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
        Options = [dgEditing, dgAlwaysShowEditor, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
        ReadOnly = True
        TabOrder = 0
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -12
        TitleFont.Name = #44404#47548#52404
        TitleFont.Style = []
        OnDblClick = DBGrid1DblClick
        Columns = <
          item
            Expanded = False
            FieldName = 'db'
            Width = 30
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'type'
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'name'
            Width = 220
            Visible = True
          end>
      end
      object Panel6: TPanel
        Left = 6
        Top = 6
        Width = 321
        Height = 56
        Align = alTop
        BorderWidth = 8
        TabOrder = 1
        object RadioGroup1: TRadioGroup
          Left = 9
          Top = 9
          Width = 303
          Height = 33
          Align = alTop
          Caption = ' Type '
          Columns = 4
          ItemIndex = 0
          Items.Strings = (
            'ALL'
            'TR'
            'P'
            'V')
          TabOrder = 0
          OnClick = RadioGroup1Click
        end
      end
    end
    object Panel3: TPanel
      Left = 339
      Top = 6
      Width = 517
      Height = 601
      Align = alClient
      BevelInner = bvLowered
      BorderWidth = 4
      TabOrder = 1
      object Panel5: TPanel
        Left = 6
        Top = 6
        Width = 505
        Height = 58
        Align = alTop
        BevelInner = bvLowered
        BorderWidth = 4
        TabOrder = 0
      end
      object Panel4: TPanel
        Left = 6
        Top = 64
        Width = 505
        Height = 531
        Align = alClient
        BevelInner = bvLowered
        BorderWidth = 4
        TabOrder = 1
        object Memo1: TMemo
          Left = 6
          Top = 6
          Width = 493
          Height = 519
          Align = alClient
          BorderStyle = bsNone
          ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
          ReadOnly = True
          ScrollBars = ssBoth
          TabOrder = 0
          WordWrap = False
        end
      end
    end
  end
  object Button1: TButton
    Left = 358
    Top = 28
    Width = 75
    Height = 25
    Caption = 'Export'
    TabOrder = 0
    OnClick = Button1Click
  end
  object Button2: TButton
    Left = 749
    Top = 27
    Width = 75
    Height = 25
    Caption = 'Close'
    TabOrder = 1
    OnClick = Button2Click
  end
  object ADOQuery1: TADOQuery
    Active = True
    Connection = frmMainMDI.ADOConnection1
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      
        'select db_name() db, type, name from sysobjects where type in ('#39 +
        'TR'#39','#39'V'#39','#39'P'#39')')
    Left = 54
    Top = 138
    object ADOQuery1db: TStringField
      FieldName = 'db'
      Size = 30
    end
    object ADOQuery1type: TStringField
      FieldName = 'type'
      FixedChar = True
      Size = 2
    end
    object ADOQuery1name: TStringField
      FieldName = 'name'
      Size = 30
    end
  end
  object DataSource1: TDataSource
    DataSet = ADOQuery1
    Left = 132
    Top = 140
  end
  object ADOQuery2: TADOQuery
    Connection = frmMainMDI.ADOConnection1
    Parameters = <>
    Left = 401
    Top = 156
  end
end
