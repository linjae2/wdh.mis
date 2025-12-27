object DM: TDM
  OldCreateOrder = False
  Left = 0
  Top = 377
  Height = 264
  Width = 397
  object sybdb: TDatabase
    DriverName = 'SYBASE'
    LoginPrompt = False
    SessionName = 'Default'
    Left = 8
    Top = 8
  end
  object syb: TQuery
    Left = 48
    Top = 9
  end
  object oradb: TDatabase
    DatabaseName = 'EZVAN'
    DriverName = 'ORACLE'
    LoginPrompt = False
    Params.Strings = (
      'SERVER NAME=58.102.133.99:1521/sdhd'
      'DATABASE NAME=EZVAN'
      'NET PROTOCOL=TNS'
      'OPEN MODE=READ/WRITE'
      'SCHEMA CACHE SIZE=8'
      'LANGDRIVER='
      'SQLQRYMODE='
      'SQLPASSTHRU MODE=SHARED NOAUTOCOMMIT'
      'SCHEMA CACHE TIME=-1'
      'MAX ROWS=-1'
      'BATCH COUNT=200'
      'ENABLE SCHEMA CACHE=FALSE'
      'SCHEMA CACHE DIR='
      'ENABLE BCD=FALSE'
      'ENABLE INTEGERS=FALSE'
      'LIST SYNONYMS=NONE'
      'ROWSET SIZE=20'
      'BLOBS TO CACHE=64'
      'BLOB SIZE=32'
      'OBJECT MODE=TRUE'
      'USER NAME=tester'
      'PASSWORD=tester'
      ''
      '')
    SessionName = 'Default'
    Left = 8
    Top = 56
  end
  object ora: TQuery
    Left = 48
    Top = 56
  end
  object syb1: TQuery
    Left = 88
    Top = 9
  end
end
