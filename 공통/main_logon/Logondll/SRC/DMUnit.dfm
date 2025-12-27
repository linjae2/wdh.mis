object DM: TDM
  OldCreateOrder = False
  OnCreate = DataModuleCreate
  Left = 591
  Top = 307
  Height = 150
  Width = 215
  object ADOQuery1: TADOQuery
    Connection = ADOConnection1
    Parameters = <>
    Left = 40
    Top = 16
  end
  object ADOConnection1: TADOConnection
    ConnectionString = 
      'Provider=Sybase.ASEOLEDBProvider.2;Password=mis123;User ID=mis;P' +
      'ersist Security Info=True;Server Name=172.16.90.236;Server Port ' +
      'Address=3000'
    DefaultDatabase = 'mis'
    LoginPrompt = False
    Provider = 'Sybase.ASEOLEDBProvider.2'
    Left = 81
    Top = 136
  end
end
