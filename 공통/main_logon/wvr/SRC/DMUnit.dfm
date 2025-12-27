object DM: TDM
  OldCreateOrder = False
  OnCreate = DataModuleCreate
  OnDestroy = DataModuleDestroy
  Left = 660
  Top = 501
  Height = 258
  Width = 215
  object Query1: TQuery
    Left = 88
    Top = 24
  end
  object Database1: TDatabase
    DriverName = 'SYBASE'
    LoginPrompt = False
    SessionName = 'Default'
    Left = 32
    Top = 24
  end
end
