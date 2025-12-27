object DM: TDM
  OldCreateOrder = False
  OnCreate = DataModuleCreate
  Left = 481
  Top = 204
  Height = 316
  Width = 327
  object ADOQuery1: TADOQuery
    Connection = ADOConnection1
    Parameters = <>
    Left = 120
    Top = 24
  end
  object ADOConnection1: TADOConnection
    ConnectionString = 
      'Provider=Sybase.ASEOLEDBProvider.2;Password=mis123;User ID=mis;P' +
      'ersist Security Info=True;Server Name=172.16.90.236;Server Port ' +
      'Address=3000'
    DefaultDatabase = 'mis'
    LoginPrompt = False
    Provider = 'Sybase.ASEOLEDBProvider.2'
    Left = 121
    Top = 104
  end
end
