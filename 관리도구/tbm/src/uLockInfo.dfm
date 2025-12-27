object frmLockInfo: TfrmLockInfo
  Left = 269
  Top = 200
  Width = 870
  Height = 640
  Caption = 'frmLockInfo'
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
    Height = 59
    Align = alTop
    BorderWidth = 8
    TabOrder = 0
    object SpeedButton1: TSpeedButton
      Left = 12
      Top = 12
      Width = 100
      Height = 35
      Caption = #49352#47196#44256#52840
      Flat = True
      OnClick = SpeedButton1Click
    end
    object SpeedButton2: TSpeedButton
      Left = 147
      Top = 12
      Width = 100
      Height = 35
      Caption = #45803#44592
      Flat = True
      OnClick = SpeedButton2Click
    end
  end
  object Panel2: TPanel
    Left = 0
    Top = 59
    Width = 862
    Height = 554
    Align = alClient
    BevelInner = bvLowered
    BorderWidth = 8
    TabOrder = 1
    object Splitter1: TSplitter
      Left = 10
      Top = 209
      Width = 842
      Height = 3
      Cursor = crVSplit
      Align = alTop
    end
    object Splitter2: TSplitter
      Left = 10
      Top = 293
      Width = 842
      Height = 3
      Cursor = crVSplit
      Align = alBottom
    end
    object Panel3: TPanel
      Left = 10
      Top = 10
      Width = 842
      Height = 199
      Align = alTop
      BevelInner = bvLowered
      BorderWidth = 8
      TabOrder = 0
      object DBGrid1: TDBGrid
        Left = 10
        Top = 10
        Width = 822
        Height = 179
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
      end
    end
    object Panel4: TPanel
      Left = 10
      Top = 212
      Width = 842
      Height = 81
      Align = alClient
      BevelInner = bvLowered
      BorderWidth = 8
      TabOrder = 1
      object DBGrid2: TDBGrid
        Left = 10
        Top = 10
        Width = 822
        Height = 61
        Align = alClient
        BorderStyle = bsNone
        DataSource = DataSource2
        ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
        Options = [dgEditing, dgAlwaysShowEditor, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
        ReadOnly = True
        TabOrder = 0
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -12
        TitleFont.Name = #44404#47548#52404
        TitleFont.Style = []
      end
    end
    object Panel5: TPanel
      Left = 10
      Top = 296
      Width = 842
      Height = 248
      Align = alBottom
      BevelInner = bvLowered
      BorderWidth = 8
      TabOrder = 2
      object DBGrid3: TDBGrid
        Left = 10
        Top = 10
        Width = 822
        Height = 228
        Align = alClient
        BorderStyle = bsNone
        DataSource = DataSource3
        ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
        Options = [dgEditing, dgAlwaysShowEditor, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
        ReadOnly = True
        TabOrder = 0
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -12
        TitleFont.Name = #44404#47548#52404
        TitleFont.Style = []
        Columns = <
          item
            Expanded = False
            FieldName = 'TNAME'
            Width = 102
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'TCOMMENT'
            Width = 93
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'COLUMNID'
            Width = 53
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'CNAME'
            Width = 122
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'COMMENT'
            Width = 185
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'DATATYPE'
            Width = 68
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'LENGTH'
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'PREC'
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'SCALE'
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'STATUS'
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'NULLYN'
            Width = 49
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'PK'
            Width = 21
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'FLAG'
            Width = 34
            Visible = True
          end>
      end
    end
  end
  object DataSource1: TDataSource
    DataSet = ADOQuery1
    Left = 215
    Top = 123
  end
  object ADOQuery1: TADOQuery
    Active = True
    Connection = frmMainMDI.ADOConnection1
    CursorType = ctStatic
    LockType = ltReadOnly
    Parameters = <>
    SQL.Strings = (
      
        #9'select fid, spid, loid, locktype = v1.name, table_id = id, page' +
        ', row,'
      #9#9'dbname = db_name(dbid), class, context=v2.name'
      
        #9'from master..syslocks l, master..spt_values v1, master..spt_val' +
        'ues v2'
      #9#9'where l.type = v1.number'
      #9#9#9'and v1.type = "L"'
      #9#9#9'and (l.context+2049) = v2.number'
      #9#9#9'and v2.type = "L2"'
      #9'order by fid, spid, loid, dbname, table_id, page, row, locktype')
    Left = 138
    Top = 123
    object ADOQuery1fid: TSmallintField
      FieldName = 'fid'
    end
    object ADOQuery1spid: TSmallintField
      FieldName = 'spid'
    end
    object ADOQuery1loid: TIntegerField
      FieldName = 'loid'
    end
    object ADOQuery1locktype: TStringField
      FieldName = 'locktype'
      Size = 28
    end
    object ADOQuery1table_id: TIntegerField
      FieldName = 'table_id'
    end
    object ADOQuery1page: TIntegerField
      FieldName = 'page'
    end
    object ADOQuery1row: TSmallintField
      FieldName = 'row'
    end
    object ADOQuery1dbname: TStringField
      FieldName = 'dbname'
      Size = 30
    end
    object ADOQuery1class: TStringField
      FieldName = 'class'
      Size = 30
    end
    object ADOQuery1context: TStringField
      FieldName = 'context'
      Size = 28
    end
  end
  object DataSource2: TDataSource
    DataSet = ADOQuery2
    Left = 120
    Top = 285
  end
  object ADOQuery2: TADOQuery
    Active = True
    Connection = frmMainMDI.ADOConnection1
    CursorType = ctStatic
    LockType = ltReadOnly
    Parameters = <
      item
        Name = 'table_id'
        DataType = ftInteger
        Size = 16
        Value = 41100206
      end>
    SQL.Strings = (
      'select * from sysobjects'
      'where id = :table_id')
    Left = 41
    Top = 279
    object ADOQuery2name: TStringField
      FieldName = 'name'
      Size = 30
    end
    object ADOQuery2id: TIntegerField
      FieldName = 'id'
    end
    object ADOQuery2uid: TIntegerField
      FieldName = 'uid'
    end
    object ADOQuery2type: TStringField
      FieldName = 'type'
      FixedChar = True
      Size = 2
    end
    object ADOQuery2userstat: TSmallintField
      FieldName = 'userstat'
    end
    object ADOQuery2sysstat: TSmallintField
      FieldName = 'sysstat'
    end
    object ADOQuery2indexdel: TSmallintField
      FieldName = 'indexdel'
    end
    object ADOQuery2schemacnt: TSmallintField
      FieldName = 'schemacnt'
    end
    object ADOQuery2sysstat2: TIntegerField
      FieldName = 'sysstat2'
    end
    object ADOQuery2crdate: TDateTimeField
      FieldName = 'crdate'
    end
    object ADOQuery2expdate: TDateTimeField
      FieldName = 'expdate'
    end
    object ADOQuery2deltrig: TIntegerField
      FieldName = 'deltrig'
    end
    object ADOQuery2instrig: TIntegerField
      FieldName = 'instrig'
    end
    object ADOQuery2updtrig: TIntegerField
      FieldName = 'updtrig'
    end
    object ADOQuery2seltrig: TIntegerField
      FieldName = 'seltrig'
    end
    object ADOQuery2ckfirst: TIntegerField
      FieldName = 'ckfirst'
    end
    object ADOQuery2cache: TSmallintField
      FieldName = 'cache'
    end
    object ADOQuery2audflags: TIntegerField
      FieldName = 'audflags'
    end
    object ADOQuery2objspare: TIntegerField
      FieldName = 'objspare'
    end
    object ADOQuery2versionts: TVarBytesField
      FieldName = 'versionts'
      Size = 10
    end
    object ADOQuery2loginame: TStringField
      FieldName = 'loginame'
      Size = 30
    end
  end
  object ADOQuery3: TADOQuery
    Active = True
    Connection = frmMainMDI.ADOConnection1
    CursorType = ctStatic
    LockType = ltReadOnly
    Parameters = <
      item
        Name = 'table_id'
        DataType = ftInteger
        Size = 8
        Value = 41100206
      end
      item
        Name = 'table_id2'
        DataType = ftInteger
        Size = 8
        Value = 41100206
      end>
    SQL.Strings = (
      ' select'
      ' --a.id as TABLEID,'
      ' a.name as TNAME,'
      ' f.comment as TCOMMENT,'
      ' b.colid as COLUMNID,'
      ' b.name AS CNAME,'
      ' --f.remarks as TREMARKS,'
      ' e.comment as COMMENT,'
      ' --e.remarks as REMARKS,'
      ' d.name AS DATATYPE,'
      ' b.length AS LENGTH,'
      ' b.prec AS PREC,'
      ' b.scale AS SCALE,'
      ' b.status AS STATUS,'
      ' case when b.status = 8 then '#39#39' else '#39'N'#39' end AS NULLYN,'
      ' case when b.name = c.cname1 or'
      '                                  b.name = c.cname2 or'
      '                                  b.name = c.cname3 or'
      '                                  b.name = c.cname4 or'
      '                                  b.name = c.cname5 or'
      '                                  b.name = c.cname6 or'
      '                                  b.name = c.cname7 or'
      '                                  b.name = c.cname8 or'
      '                                  b.name = c.cname9 or'
      
        '                                  b.name = c.cname10 then '#39'PK'#39' e' +
        'lse '#39#39' end as PK,'
      ' '#39'S'#39' AS FLAG'
      ' from sysobjects a, syscolumns b, systypes d,('
      ' select      aa.name as tname,'
      
        '             isnull(index_col(aa.name, indid, 1),'#39#39') + case when' +
        ' keycnt > 1 then '#39#39' else '#39#39' end cname1,'
      
        '             isnull(index_col(aa.name, indid, 2),'#39#39') + case when' +
        ' keycnt > 2 then '#39#39' else '#39#39' end cname2,'
      
        '             isnull(index_col(aa.name, indid, 3),'#39#39') + case when' +
        ' keycnt > 3 then '#39#39' else '#39#39' end cname3,'
      
        '             isnull(index_col(aa.name, indid, 4),'#39#39') + case when' +
        ' keycnt > 4 then '#39#39' else '#39#39' end cname4,'
      
        '             isnull(index_col(aa.name, indid, 5),'#39#39') + case when' +
        ' keycnt > 5 then '#39#39' else '#39#39' end cname5,'
      
        '             isnull(index_col(aa.name, indid, 6),'#39#39') + case when' +
        ' keycnt > 6 then '#39#39' else '#39#39' end cname6,'
      
        '             isnull(index_col(aa.name, indid, 7),'#39#39') + case when' +
        ' keycnt > 7 then '#39#39' else '#39#39' end cname7,'
      
        '             isnull(index_col(aa.name, indid, 8),'#39#39') + case when' +
        ' keycnt > 8 then '#39#39' else '#39#39' end cname8,'
      
        '             isnull(index_col(aa.name, indid, 9),'#39#39') + case when' +
        ' keycnt > 9 then '#39#39' else '#39#39' end cname9,'
      '             isnull(index_col(aa.name, indid, 10),'#39#39') cname10'
      ' from sysindexes bb, sysobjects aa'
      ' where bb.id = object_id(aa.name)'
      ' and bb.indid > 0'
      ' and bb.status & 2048 = 2048'
      ' and bb.status2 & 2 = 2'
      ' and aa.id = :table_id'
      ' and aa.type = '#39'U'#39
      ' ) c, colcomments e, tabcomments f'
      ' where a.id = b.id'
      ' and b.usertype = d.usertype'
      ' and a.name *= c.tname'
      ' and b.id *= f.tableid'
      ' and b.id *= e.tableid'
      ' and b.colid *= e.columnid'
      ' and a.id = :table_id2'
      ' and a.type = '#39'U'#39
      ' order by a.name, b.colid')
    Left = 49
    Top = 396
    object ADOQuery3TNAME: TStringField
      DisplayWidth = 30
      FieldName = 'TNAME'
      Size = 30
    end
    object ADOQuery3TCOMMENT: TStringField
      DisplayWidth = 23
      FieldName = 'TCOMMENT'
      Size = 100
    end
    object ADOQuery3COLUMNID: TSmallintField
      DisplayWidth = 10
      FieldName = 'COLUMNID'
    end
    object ADOQuery3CNAME: TStringField
      DisplayWidth = 17
      FieldName = 'CNAME'
      Size = 30
    end
    object ADOQuery3COMMENT: TStringField
      DisplayWidth = 19
      FieldName = 'COMMENT'
      Size = 500
    end
    object ADOQuery3DATATYPE: TStringField
      DisplayWidth = 20
      FieldName = 'DATATYPE'
      Size = 30
    end
    object ADOQuery3LENGTH: TIntegerField
      DisplayWidth = 10
      FieldName = 'LENGTH'
    end
    object ADOQuery3PREC: TWordField
      DisplayWidth = 10
      FieldName = 'PREC'
    end
    object ADOQuery3SCALE: TWordField
      DisplayWidth = 10
      FieldName = 'SCALE'
    end
    object ADOQuery3STATUS: TWordField
      DisplayWidth = 10
      FieldName = 'STATUS'
    end
    object ADOQuery3NULLYN: TStringField
      DisplayWidth = 6
      FieldName = 'NULLYN'
      Size = 1
    end
    object ADOQuery3PK: TStringField
      DisplayWidth = 2
      FieldName = 'PK'
      Size = 2
    end
    object ADOQuery3FLAG: TStringField
      DisplayWidth = 4
      FieldName = 'FLAG'
      Size = 1
    end
  end
  object DataSource3: TDataSource
    DataSet = ADOQuery3
    Left = 119
    Top = 400
  end
end
