object DM: TDM
  OldCreateOrder = False
  OnCreate = DataModuleCreate
  Left = 696
  Top = 304
  Height = 272
  Width = 325
  object Query1: TQuery
    SessionName = 'Default'
    Left = 136
    Top = 24
  end
  object Database1: TDatabase
    DatabaseName = 'ocs'
    DriverName = 'SYBASE'
    HandleShared = True
    LoginPrompt = False
    SessionName = 'Default'
    BeforeDisconnect = Database1BeforeDisconnect
    Left = 64
    Top = 40
  end
end
