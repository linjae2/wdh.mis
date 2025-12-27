object frmScripter: TfrmScripter
  Left = 316
  Top = 197
  Width = 870
  Height = 640
  Caption = 'frmScripter'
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
  OnCreate = FormCreate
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
    TabOrder = 0
    object Panel2: TPanel
      Left = 6
      Top = 53
      Width = 850
      Height = 554
      Align = alClient
      BevelInner = bvLowered
      BorderWidth = 4
      TabOrder = 0
      object Splitter1: TSplitter
        Left = 229
        Top = 6
        Width = 5
        Height = 542
        Beveled = True
      end
      object Memo1: TMemo
        Left = 234
        Top = 6
        Width = 610
        Height = 542
        Align = alClient
        BorderStyle = bsNone
        ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
        ScrollBars = ssBoth
        TabOrder = 0
        WordWrap = False
      end
      object DBGrid1: TDBGrid
        Left = 6
        Top = 6
        Width = 223
        Height = 542
        Align = alLeft
        BorderStyle = bsNone
        DataSource = DataSource1
        ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
        Options = [dgEditing, dgAlwaysShowEditor, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
        ReadOnly = True
        TabOrder = 1
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -12
        TitleFont.Name = #44404#47548#52404
        TitleFont.Style = []
        OnDblClick = DBGrid1DblClick
      end
    end
    object Panel3: TPanel
      Left = 6
      Top = 6
      Width = 850
      Height = 47
      Align = alTop
      TabOrder = 1
      object Button1: TButton
        Left = 742
        Top = 6
        Width = 100
        Height = 35
        Caption = 'Close'
        TabOrder = 0
        OnClick = Button1Click
      end
      object Button2: TButton
        Left = 240
        Top = 6
        Width = 135
        Height = 35
        Caption = 'All Table Comment'
        TabOrder = 1
        OnClick = Button2Click
      end
      object Button3: TButton
        Left = 384
        Top = 6
        Width = 135
        Height = 35
        Caption = 'All Column Comment'
        TabOrder = 2
        OnClick = Button3Click
      end
      object Button4: TButton
        Left = 585
        Top = 6
        Width = 100
        Height = 35
        Caption = 'Save'
        TabOrder = 3
        OnClick = Button4Click
      end
      object Button5: TButton
        Left = 42
        Top = 6
        Width = 135
        Height = 35
        Caption = 'Table List Open'
        TabOrder = 4
        OnClick = Button5Click
      end
    end
  end
  object ADOQuery1: TADOQuery
    Connection = frmMainMDI.ADOConnection1
    CursorType = ctOpenForwardOnly
    LockType = ltReadOnly
    Parameters = <
      item
        Name = 'tname'
        Size = -1
        Value = Null
      end>
    SQL.Strings = (
      
        'select '#39'insert into tabcomments values (object_id('#39#39#39' + t.name +' +
        ' '#39#39#39'), '#39#39#39' + str_replace(m.comment,'#39#39#39#39','#39' '#39') + '#39#39#39', '#39#39#39'+ m.remar' +
        'ks + '#39#39#39','#39#39'Y'#39#39')'#39
      'from tabcomments m, sysobjects t'
      'where m.tableid = t.id'
      'and t.name like :tname + '#39'%'#39)
    Left = 261
    Top = 86
  end
  object SaveDialog1: TSaveDialog
    Left = 314
    Top = 193
  end
  object ADOQuery3: TADOQuery
    Connection = frmMainMDI.ADOConnection1
    CursorType = ctStatic
    LockType = ltReadOnly
    Parameters = <>
    SQL.Strings = (
      'select t.name'
      'from sysobjects t'
      'where type = '#39'U'#39)
    Left = 47
    Top = 328
  end
  object DataSource1: TDataSource
    DataSet = ADOQuery3
    Left = 52
    Top = 268
  end
end
