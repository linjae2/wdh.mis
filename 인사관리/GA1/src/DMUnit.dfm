object DM: TDM
  OldCreateOrder = False
  OnCreate = DataModuleCreate
  Left = 456
  Top = 282
  Height = 150
  Width = 215
  object Database1: TDatabase
    DriverName = 'SYBASE'
    HandleShared = True
    LoginPrompt = False
    SessionName = 'Default'
    Left = 32
    Top = 48
  end
  object Qry: TQuery
    AfterOpen = QryAfterOpen
    Left = 90
    Top = 23
  end
  object SEL: TQuery
    AfterOpen = SELAfterOpen
    Left = 122
    Top = 63
  end
  object IUD: TQuery
    AfterOpen = SELAfterOpen
    Left = 146
    Top = 15
  end
end
