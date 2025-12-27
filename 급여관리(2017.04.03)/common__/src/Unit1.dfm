object Form1: TForm1
  Left = 192
  Top = 138
  Width = 870
  Height = 640
  Caption = 'Form1'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object DBGrid1: TDBGrid
    Left = 40
    Top = 104
    Width = 721
    Height = 273
    DataSource = DataSource1
    ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
    Options = [dgEditing, dgAlwaysShowEditor, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
    TabOrder = 0
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
  end
  object Button1: TButton
    Left = 112
    Top = 416
    Width = 497
    Height = 153
    Caption = 'Button1'
    TabOrder = 1
    OnClick = Button1Click
  end
  object ADOConn: TADOConnection
    Connected = True
    ConnectionString = 
      'Provider=Sybase.ASEOLEDBProvider.2;Initial Catalog=mis;Password=' +
      'mis123;User ID=mis;Data Source=MIS;Extended Properties="";Persis' +
      't Security Info=True;Server Name=172.16.90.232;Network Protocol=' +
      'Winsock;Server Port Address=6000;HA Server Name=172.16.90.232;HA' +
      ' Server Port Address="";Character Set="";Language="";Application' +
      ' Name="";Optimize Prepare=Partial;Select Method=Direct;Raise Err' +
      'or Behavior=MS Compatible;Print Statement Behavior=MS Compatible' +
      ';Extended ErrorInfo=FALSE;Stored Proc Row Count=Last Statement O' +
      'nly;WorkStation ID="";Row Cache Size=50;Enable Quoted Identifier' +
      's=0;Packet Size=1;Default Length For Long Data=1024;UseSybaseLDA' +
      'P=False;SybaseLDAPURL="";SybaseServerName=389;UseLDAPHAServer=0;' +
      'Use SSL=False;Trusted Root File Name=""'
    DefaultDatabase = 'mis'
    LoginPrompt = False
    Provider = 'Sybase.ASEOLEDBProvider.2'
    Left = 17
    Top = 8
  end
  object ADOQuery1: TADOQuery
    Connection = ADOConn
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'select * from request'
      'where week is null'
      '')
    Left = 160
    Top = 40
  end
  object DataSource1: TDataSource
    DataSet = ADOQuery1
    Left = 104
    Top = 48
  end
  object ADOQuery2: TADOQuery
    Connection = ADOConn
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      'select * from request'
      'where week is null')
    Left = 344
    Top = 48
  end
end
