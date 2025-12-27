object DM: TDM
  OldCreateOrder = False
  OnCreate = DataModuleCreate
  Left = 391
  Top = 166
  Height = 150
  Width = 215
  object ADOConnection1: TADOConnection
    ConnectionString = 
      'Provider=Sybase.ASEOLEDBProvider.2;Password=mis123;User ID=mis;P' +
      'ersist Security Info=True;Server Name=172.16.90.236;Server Port ' +
      'Address=3000'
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
end
