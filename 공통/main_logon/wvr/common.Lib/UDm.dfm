object DM: TDM
  OldCreateOrder = False
  OnCreate = DataModuleCreate
  OnDestroy = DataModuleDestroy
  Left = 195
  Top = 205
  Height = 308
  Width = 470
  object ADOConnection1: TADOConnection
    ConnectionString = 
      'Provider=Sybase.ASEOLEDBProvider.2;Password=mis123;User ID=mis;P' +
      'ersist Security Info=True;Server Name=172.16.90.236;Server Port ' +
      'Address=3000'
    DefaultDatabase = 'sdh_mis'
    LoginPrompt = False
    Provider = 'Sybase.ASEOLEDBProvider.2'
    Left = 40
    Top = 40
  end
  object ADOQuery1: TADOQuery
    Connection = ADOConnection1
    LockType = ltBatchOptimistic
    Parameters = <>
    Left = 112
    Top = 40
  end
  object ADOQuery0: TADOQuery
    Connection = ADOConnection1
    LockType = ltBatchOptimistic
    Parameters = <>
    Left = 112
    Top = 88
  end
end
