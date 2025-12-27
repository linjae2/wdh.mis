object DM: TDM
  OldCreateOrder = False
  Left = 758
  Top = 220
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
    DatabaseName = 'oradb'
    DriverName = 'ORACLE'
    LoginPrompt = False
    SessionName = 'Default'
    Left = 8
    Top = 56
  end
  object ora: TQuery
    Left = 48
    Top = 56
  end
end
