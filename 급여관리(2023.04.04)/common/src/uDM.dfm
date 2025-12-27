object DM: TDM
  OldCreateOrder = False
  OnCreate = DataModuleCreate
  OnDestroy = DataModuleDestroy
  Left = 550
  Top = 523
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
  object syb1: TQuery
    Left = 88
    Top = 9
  end
  object SEL: TQuery
    AfterOpen = SELAfterOpen
    Left = 128
    Top = 16
  end
  object IUD: TQuery
    SessionName = 'Default'
    Left = 208
    Top = 8
  end
end
