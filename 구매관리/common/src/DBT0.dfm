object DM0: TDM0
  OldCreateOrder = True
  OnCreate = DM0Create
  OnDestroy = DataModuleDestroy
  Left = 842
  Top = 196
  Height = 752
  Width = 718
  object ADOConnection1: TADOConnection
    ConnectionString = 
      'Provider=Sybase.ASEOLEDBProvider.2;Password="";User ID=sa;Initia' +
      'l Catalog=jmis;Persist Security Info=True;Server Name=172.16.90.' +
      '235;Server Port Address=5000 '
    DefaultDatabase = 'jmis'
    LoginPrompt = False
    Provider = 'Sybase.ASEOLEDBProvider.2'
    Left = 424
    Top = 80
  end
  object CDS151: TADOQuery
    Connection = ADOConnection1
    LockType = ltBatchOptimistic
    Parameters = <
      item
        Name = 'I_CODEGUBN'
        Size = -1
        Value = Null
      end>
    SQL.Strings = (
      'SELECT CODEGUBN,CCD,CODNAME,ETC'
      'FROM CCCODEST '
      'WHERE CODEGUBN = :I_CODEGUBN ')
    Left = 80
    Top = 16
  end
  object CDS152: TADOQuery
    Connection = ADOConnection1
    LockType = ltBatchOptimistic
    Parameters = <
      item
        Name = 'I_CODEGUBN'
        Size = -1
        Value = Null
      end>
    SQL.Strings = (
      'SELECT CODEGUBN,CCD,CODNAME,ETC'
      'FROM CCCODEST '
      'WHERE CODEGUBN = :I_CODEGUBN ')
    Left = 80
    Top = 64
  end
  object CDS153: TADOQuery
    Connection = ADOConnection1
    LockType = ltBatchOptimistic
    Parameters = <
      item
        Name = 'I_CODEGUBN'
        Size = -1
        Value = Null
      end>
    SQL.Strings = (
      'SELECT CODEGUBN,CCD,CODNAME,ETC'
      'FROM CCCODEST '
      'WHERE CODEGUBN = :I_CODEGUBN ')
    Left = 80
    Top = 112
  end
  object CDS154: TADOQuery
    Connection = ADOConnection1
    LockType = ltBatchOptimistic
    Parameters = <
      item
        Name = 'I_CODEGUBN'
        Size = -1
        Value = Null
      end>
    SQL.Strings = (
      'SELECT CODEGUBN,CCD,CODNAME,ETC'
      'FROM CCCODEST '
      'WHERE CODEGUBN = :I_CODEGUBN ')
    Left = 80
    Top = 160
  end
  object CDS155: TADOQuery
    Connection = ADOConnection1
    LockType = ltBatchOptimistic
    Parameters = <
      item
        Name = 'I_CODEGUBN'
        Size = -1
        Value = Null
      end>
    SQL.Strings = (
      'SELECT CODEGUBN,CCD,CODNAME,ETC'
      'FROM CCCODEST '
      'WHERE CODEGUBN = :I_CODEGUBN ')
    Left = 80
    Top = 216
  end
  object CDS159: TADOQuery
    Connection = ADOConnection1
    LockType = ltBatchOptimistic
    Parameters = <
      item
        Name = 'I_CODEGUBN'
        Size = -1
        Value = Null
      end>
    SQL.Strings = (
      'SELECT CODEGUBN,CCD,CODNAME,ETC'
      'FROM CCCODEST '
      'WHERE CODEGUBN = :I_CODEGUBN ')
    Left = 80
    Top = 432
  end
  object CDS160: TADOQuery
    Connection = ADOConnection1
    LockType = ltBatchOptimistic
    Parameters = <
      item
        Name = 'I_CODEGUBN'
        Size = -1
        Value = Null
      end>
    SQL.Strings = (
      'SELECT CODEGUBN,CCD,CODNAME,ETC'
      'FROM CCCODEST '
      'WHERE CODEGUBN = :I_CODEGUBN ')
    Left = 80
    Top = 480
  end
  object CDS156: TADOQuery
    Connection = ADOConnection1
    LockType = ltBatchOptimistic
    Parameters = <
      item
        Name = 'I_CODEGUBN'
        Size = -1
        Value = Null
      end>
    SQL.Strings = (
      'SELECT CODEGUBN,CCD,CODNAME,ETC'
      'FROM CCCODEST '
      'WHERE CODEGUBN = :I_CODEGUBN ')
    Left = 78
    Top = 273
  end
  object CDS157: TADOQuery
    Connection = ADOConnection1
    LockType = ltBatchOptimistic
    Parameters = <
      item
        Name = 'I_CODEGUBN'
        Size = -1
        Value = Null
      end>
    SQL.Strings = (
      'SELECT CODEGUBN,CCD,CODNAME,ETC'
      'FROM CCCODEST '
      'WHERE CODEGUBN = :I_CODEGUBN ')
    Left = 80
    Top = 328
  end
  object CDS158: TADOQuery
    Connection = ADOConnection1
    LockType = ltBatchOptimistic
    Parameters = <
      item
        Name = 'I_CODEGUBN'
        Size = -1
        Value = Null
      end>
    SQL.Strings = (
      'SELECT CODEGUBN,CCD,CODNAME,ETC'
      'FROM CCCODEST '
      'WHERE CODEGUBN = :I_CODEGUBN ')
    Left = 80
    Top = 376
  end
  object CDS161: TADOQuery
    Connection = ADOConnection1
    LockType = ltBatchOptimistic
    Parameters = <
      item
        Name = 'I_CODEGUBN'
        Size = -1
        Value = Null
      end>
    SQL.Strings = (
      'SELECT CODEGUBN,CCD,CODNAME,ETC'
      'FROM CCCODEST '
      'WHERE CODEGUBN = :I_CODEGUBN ')
    Left = 160
    Top = 16
  end
  object CDS162: TADOQuery
    Connection = ADOConnection1
    LockType = ltBatchOptimistic
    Parameters = <
      item
        Name = 'I_CODEGUBN'
        Size = -1
        Value = Null
      end>
    SQL.Strings = (
      'SELECT CODEGUBN,CCD,CODNAME,ETC'
      'FROM CCCODEST '
      'WHERE CODEGUBN = :I_CODEGUBN ')
    Left = 160
    Top = 64
  end
  object CDS163: TADOQuery
    Connection = ADOConnection1
    LockType = ltBatchOptimistic
    Parameters = <
      item
        Name = 'I_CODEGUBN'
        Size = -1
        Value = Null
      end>
    SQL.Strings = (
      'SELECT CODEGUBN,CCD,CODNAME,ETC'
      'FROM CCCODEST '
      'WHERE CODEGUBN = :I_CODEGUBN ')
    Left = 160
    Top = 112
  end
  object CDS164: TADOQuery
    Connection = ADOConnection1
    LockType = ltBatchOptimistic
    Parameters = <
      item
        Name = 'I_CODEGUBN'
        Size = -1
        Value = Null
      end>
    SQL.Strings = (
      'SELECT CODEGUBN,CCD,CODNAME,ETC'
      'FROM CCCODEST '
      'WHERE CODEGUBN = :I_CODEGUBN ')
    Left = 160
    Top = 160
  end
  object CDS165: TADOQuery
    Connection = ADOConnection1
    LockType = ltBatchOptimistic
    Parameters = <
      item
        Name = 'I_CODEGUBN'
        Size = -1
        Value = Null
      end>
    SQL.Strings = (
      'SELECT CODEGUBN,CCD,CODNAME,ETC'
      'FROM CCCODEST '
      'WHERE CODEGUBN = :I_CODEGUBN ')
    Left = 160
    Top = 216
  end
  object CDS169: TADOQuery
    Connection = ADOConnection1
    LockType = ltBatchOptimistic
    Parameters = <
      item
        Name = 'I_CODEGUBN'
        Size = -1
        Value = Null
      end>
    SQL.Strings = (
      'SELECT CODEGUBN,CCD,CODNAME,ETC'
      'FROM CCCODEST '
      'WHERE CODEGUBN = :I_CODEGUBN ')
    Left = 160
    Top = 432
  end
  object CDS170: TADOQuery
    Connection = ADOConnection1
    LockType = ltBatchOptimistic
    Parameters = <
      item
        Name = 'I_CODEGUBN'
        Size = -1
        Value = Null
      end>
    SQL.Strings = (
      'SELECT CODEGUBN,CCD,CODNAME,ETC'
      'FROM CCCODEST '
      'WHERE CODEGUBN = :I_CODEGUBN ')
    Left = 160
    Top = 480
  end
  object CDS166: TADOQuery
    Connection = ADOConnection1
    LockType = ltBatchOptimistic
    Parameters = <
      item
        Name = 'I_CODEGUBN'
        Size = -1
        Value = Null
      end>
    SQL.Strings = (
      'SELECT CODEGUBN,CCD,CODNAME,ETC'
      'FROM CCCODEST '
      'WHERE CODEGUBN = :I_CODEGUBN ')
    Left = 160
    Top = 272
  end
  object CDS167: TADOQuery
    Connection = ADOConnection1
    LockType = ltBatchOptimistic
    Parameters = <
      item
        Name = 'I_CODEGUBN'
        Size = -1
        Value = Null
      end>
    SQL.Strings = (
      'SELECT CODEGUBN,CCD,CODNAME,ETC'
      'FROM CCCODEST '
      'WHERE CODEGUBN = :I_CODEGUBN ')
    Left = 160
    Top = 328
  end
  object CDS168: TADOQuery
    Connection = ADOConnection1
    LockType = ltBatchOptimistic
    Parameters = <
      item
        Name = 'I_CODEGUBN'
        Size = -1
        Value = Null
      end>
    SQL.Strings = (
      'SELECT CODEGUBN,CCD,CODNAME,ETC'
      'FROM CCCODEST '
      'WHERE CODEGUBN = :I_CODEGUBN ')
    Left = 160
    Top = 376
  end
  object CDS171: TADOQuery
    Connection = ADOConnection1
    LockType = ltBatchOptimistic
    Parameters = <
      item
        Name = 'I_CODEGUBN'
        Size = -1
        Value = Null
      end>
    SQL.Strings = (
      'SELECT CODEGUBN,CCD,CODNAME,ETC'
      'FROM CCCODEST '
      'WHERE CODEGUBN = :I_CODEGUBN ')
    Left = 240
    Top = 16
  end
  object CDS172: TADOQuery
    Connection = ADOConnection1
    LockType = ltBatchOptimistic
    Parameters = <
      item
        Name = 'I_CODEGUBN'
        Size = -1
        Value = Null
      end>
    SQL.Strings = (
      'SELECT CODEGUBN,CCD,CODNAME,ETC'
      'FROM CCCODEST '
      'WHERE CODEGUBN = :I_CODEGUBN ')
    Left = 240
    Top = 64
  end
  object CDS173: TADOQuery
    Connection = ADOConnection1
    LockType = ltBatchOptimistic
    Parameters = <
      item
        Name = 'I_CODEGUBN'
        Size = -1
        Value = Null
      end>
    SQL.Strings = (
      'SELECT CODEGUBN,CCD,CODNAME,ETC'
      'FROM CCCODEST '
      'WHERE CODEGUBN = :I_CODEGUBN ')
    Left = 240
    Top = 112
  end
  object CDS174: TADOQuery
    Connection = ADOConnection1
    LockType = ltBatchOptimistic
    Parameters = <
      item
        Name = 'I_CODEGUBN'
        Size = -1
        Value = Null
      end>
    SQL.Strings = (
      'SELECT CODEGUBN,CCD,CODNAME,ETC'
      'FROM CCCODEST '
      'WHERE CODEGUBN = :I_CODEGUBN ')
    Left = 240
    Top = 160
  end
  object CDS175: TADOQuery
    Connection = ADOConnection1
    LockType = ltBatchOptimistic
    Parameters = <
      item
        Name = 'I_CODEGUBN'
        Size = -1
        Value = Null
      end>
    SQL.Strings = (
      'SELECT CODEGUBN,CCD,CODNAME,ETC'
      'FROM CCCODEST '
      'WHERE CODEGUBN = :I_CODEGUBN ')
    Left = 240
    Top = 216
  end
  object CDS179: TADOQuery
    Connection = ADOConnection1
    LockType = ltBatchOptimistic
    Parameters = <
      item
        Name = 'I_CODEGUBN'
        Size = -1
        Value = Null
      end>
    SQL.Strings = (
      'SELECT CODEGUBN,CCD,CODNAME,ETC'
      'FROM CCCODEST '
      'WHERE CODEGUBN = :I_CODEGUBN ')
    Left = 240
    Top = 432
  end
  object CDS180: TADOQuery
    Connection = ADOConnection1
    LockType = ltBatchOptimistic
    Parameters = <
      item
        Name = 'I_CODEGUBN'
        Size = -1
        Value = Null
      end>
    SQL.Strings = (
      'SELECT CODEGUBN,CCD,CODNAME,ETC'
      'FROM CCCODEST '
      'WHERE CODEGUBN = :I_CODEGUBN ')
    Left = 240
    Top = 480
  end
  object CDS176: TADOQuery
    Connection = ADOConnection1
    LockType = ltBatchOptimistic
    Parameters = <
      item
        Name = 'I_CODEGUBN'
        Size = -1
        Value = Null
      end>
    SQL.Strings = (
      'SELECT CODEGUBN,CCD,CODNAME,ETC'
      'FROM CCCODEST '
      'WHERE CODEGUBN = :I_CODEGUBN ')
    Left = 240
    Top = 272
  end
  object CDS177: TADOQuery
    Connection = ADOConnection1
    LockType = ltBatchOptimistic
    Parameters = <
      item
        Name = 'I_CODEGUBN'
        Size = -1
        Value = Null
      end>
    SQL.Strings = (
      'SELECT CODEGUBN,CCD,CODNAME,ETC'
      'FROM CCCODEST '
      'WHERE CODEGUBN = :I_CODEGUBN ')
    Left = 240
    Top = 328
  end
  object CDS178: TADOQuery
    Connection = ADOConnection1
    LockType = ltBatchOptimistic
    Parameters = <
      item
        Name = 'I_CODEGUBN'
        Size = -1
        Value = Null
      end>
    SQL.Strings = (
      'SELECT CODEGUBN,CCD,CODNAME,ETC'
      'FROM CCCODEST '
      'WHERE CODEGUBN = :I_CODEGUBN ')
    Left = 240
    Top = 376
  end
  object CDS181: TADOQuery
    Connection = ADOConnection1
    LockType = ltBatchOptimistic
    Parameters = <
      item
        Name = 'I_CODEGUBN'
        Size = -1
        Value = Null
      end>
    SQL.Strings = (
      'SELECT CODEGUBN,CCD,CODNAME,ETC'
      'FROM CCCODEST '
      'WHERE CODEGUBN = :I_CODEGUBN ')
    Left = 320
    Top = 16
  end
  object CDS182: TADOQuery
    Connection = ADOConnection1
    LockType = ltBatchOptimistic
    Parameters = <
      item
        Name = 'I_CODEGUBN'
        Size = -1
        Value = Null
      end>
    SQL.Strings = (
      'SELECT CODEGUBN,CCD,CODNAME,ETC'
      'FROM CCCODEST '
      'WHERE CODEGUBN = :I_CODEGUBN ')
    Left = 320
    Top = 64
  end
  object CDS_EXEC: TADOQuery
    Connection = ADOConnection1
    CursorType = ctDynamic
    LockType = ltBatchOptimistic
    EnableBCD = False
    Parameters = <>
    SQL.Strings = (
      'SELECT CODEGUBN,CCD,CODNAME,ETC'
      'FROM CCCODEST '
      'WHERE CODEGUBN = :I_CODEGUBN ')
    Left = 424
    Top = 24
  end
  object DS151: TDataSource
    DataSet = CDS151
    Left = 120
    Top = 16
  end
  object DS152: TDataSource
    DataSet = CDS152
    Left = 120
    Top = 64
  end
  object DS153: TDataSource
    DataSet = CDS153
    Left = 120
    Top = 112
  end
  object DS154: TDataSource
    DataSet = CDS154
    Left = 120
    Top = 160
  end
  object DS155: TDataSource
    DataSet = CDS155
    Left = 120
    Top = 216
  end
  object DS156: TDataSource
    DataSet = CDS156
    Left = 120
    Top = 272
  end
  object DS157: TDataSource
    DataSet = CDS157
    Left = 120
    Top = 328
  end
  object DS158: TDataSource
    DataSet = CDS158
    Left = 120
    Top = 376
  end
  object DS159: TDataSource
    DataSet = CDS159
    Left = 120
    Top = 432
  end
  object DS160: TDataSource
    DataSet = CDS160
    Left = 120
    Top = 480
  end
  object DS170: TDataSource
    DataSet = CDS170
    Left = 200
    Top = 480
  end
  object DS169: TDataSource
    DataSet = CDS169
    Left = 200
    Top = 432
  end
  object DS168: TDataSource
    DataSet = CDS168
    Left = 200
    Top = 376
  end
  object DS167: TDataSource
    DataSet = CDS167
    Left = 200
    Top = 328
  end
  object DS166: TDataSource
    DataSet = CDS166
    Left = 200
    Top = 272
  end
  object DS165: TDataSource
    DataSet = CDS165
    Left = 200
    Top = 216
  end
  object DS164: TDataSource
    DataSet = CDS164
    Left = 200
    Top = 160
  end
  object DS163: TDataSource
    DataSet = CDS163
    Left = 200
    Top = 112
  end
  object DS162: TDataSource
    DataSet = CDS162
    Left = 200
    Top = 64
  end
  object DS161: TDataSource
    DataSet = CDS161
    Left = 200
    Top = 16
  end
  object DS171: TDataSource
    DataSet = CDS171
    Left = 280
    Top = 16
  end
  object DS172: TDataSource
    DataSet = CDS172
    Left = 280
    Top = 64
  end
  object DS173: TDataSource
    DataSet = CDS173
    Left = 280
    Top = 112
  end
  object DS174: TDataSource
    DataSet = CDS174
    Left = 280
    Top = 160
  end
  object DS175: TDataSource
    DataSet = CDS175
    Left = 280
    Top = 216
  end
  object DS176: TDataSource
    DataSet = CDS176
    Left = 280
    Top = 272
  end
  object DS177: TDataSource
    DataSet = CDS177
    Left = 280
    Top = 328
  end
  object DS178: TDataSource
    DataSet = CDS178
    Left = 280
    Top = 376
  end
  object DS179: TDataSource
    DataSet = CDS179
    Left = 280
    Top = 432
  end
  object DS180: TDataSource
    DataSet = CDS180
    Left = 280
    Top = 480
  end
  object DS182: TDataSource
    DataSet = CDS182
    Left = 361
    Top = 64
  end
  object DS181: TDataSource
    DataSet = CDS181
    Left = 361
    Top = 16
  end
  object CDGee: TADOQuery
    Connection = ADOConnection1
    LockType = ltBatchOptimistic
    Parameters = <
      item
        Name = 'I_EM_DEPT_CD'
        DataType = ftString
        Size = -1
        Value = ''
      end>
    SQL.Strings = (
      'SELECT  EM_DEPT_CD ,  WARD_CD'
      'FROM    GEEMDEPT'
      'WHERE   EM_DEPT_CD = :I_EM_DEPT_CD')
    Left = 416
    Top = 192
  end
  object CDMaker: TADOQuery
    Connection = ADOConnection1
    LockType = ltBatchOptimistic
    Parameters = <
      item
        Name = 'I_MAKER_CD'
        Size = -1
        Value = Null
      end>
    SQL.Strings = (
      'SELECT  MAKER_CD ,   MAKER_NM'
      'FROM    GEMANCOT'
      'WHERE   MAKER_CD LIKE :I_MAKER_CD')
    Left = 416
    Top = 248
  end
  object CDInfo: TADOQuery
    Connection = ADOConnection1
    LockType = ltBatchOptimistic
    Parameters = <
      item
        Name = 'I_WKPERS'
        Size = -1
        Value = Null
      end>
    SQL.Strings = (
      'SELECT  TRT_DEPT DEPT_CD,'
      '        WK_GRD'
      '  FROM  CCUSERMT    '
      ' WHERE  WKPERS = :I_WKPERS')
    Left = 416
    Top = 296
  end
  object CDSetEm: TADOQuery
    Connection = ADOConnection1
    LockType = ltBatchOptimistic
    Parameters = <>
    SQL.Strings = (
      'SELECT DISTINCT'
      '       WARD_CD'
      '  FROM GEEMDEPT     ')
    Left = 416
    Top = 352
  end
  object DS117: TDataSource
    DataSet = CDS117
    Left = 452
    Top = 478
  end
  object CDS117: TADOQuery
    Connection = ADOConnection1
    LockType = ltBatchOptimistic
    Parameters = <
      item
        Name = 'I_CODEGUBN'
        Size = -1
        Value = Null
      end>
    SQL.Strings = (
      'Select  CODEGUBN,'
      '        CCD,'
      '        CODNAME,'
      '        ETC      '
      'from   CCCODEST'
      'Where  CODEGUBN = :I_CODEGUBN')
    Left = 388
    Top = 477
  end
  object OraSession1: TOraSession
    ConnectPrompt = False
    Options.CharLength = 3
    Options.Net = True
    Username = 'SDHD'
    Password = 'medilinx00'
    Server = '192.168.2.179:1521:sdhd'
    AutoCommit = False
    Connected = True
    Left = 504
    Top = 24
  end
  object CDSCode: TADOQuery
    Connection = ADOConnection1
    LockType = ltBatchOptimistic
    Parameters = <
      item
        Name = 'I_CODEGUBN'
        Size = -1
        Value = Null
      end>
    SQL.Strings = (
      'Select  CODEGUBN,'
      '        CCD,'
      '        CODNAME,'
      '        ETC      '
      'from   CCCODEST'
      'Where  CODEGUBN = :I_CODEGUBN')
    Left = 413
    Top = 417
  end
  object OraSession2: TOraSession
    ConnectPrompt = False
    Options.CharLength = 3
    Options.Net = True
    Username = 'sdhd'
    Password = 'medilinx00'
    Server = '58.102.133.99:1521:sdhd'
    AutoCommit = False
    Left = 576
    Top = 120
  end
end
