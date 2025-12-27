object frmMainMDI: TfrmMainMDI
  Left = 292
  Top = 196
  Width = 870
  Height = 640
  Caption = #44288#47532#46020#44396
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = #44404#47548#52404
  Font.Style = []
  FormStyle = fsMDIForm
  Menu = MainMenu1
  OldCreateOrder = False
  Position = poScreenCenter
  Visible = True
  WindowState = wsMaximized
  OnClose = FormClose
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  PixelsPerInch = 96
  TextHeight = 12
  object pl_Connection: TPanel
    Left = 0
    Top = 0
    Width = 862
    Height = 24
    Align = alTop
    BevelOuter = bvLowered
    Caption = 'pl_Connection'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = 10485760
    Font.Height = -12
    Font.Name = #44404#47548#52404
    Font.Style = []
    ParentFont = False
    TabOrder = 0
  end
  object MainMenu1: TMainMenu
    Images = ImageList1
    Left = 76
    Top = 42
    object N1: TMenuItem
      Caption = #44288#47532#46020#44396
      object N2: TMenuItem
        Caption = #53580#51060#48660' '#44288#47532
        OnClick = N2Click
      end
      object N5: TMenuItem
        Caption = #52968#45349#49496#48320#44221
        OnClick = N5Click
      end
      object DBScripting1: TMenuItem
        Caption = 'Comment '#48177#50629'/'#51060#51204
        OnClick = DBScripting1Click
      end
      object N6: TMenuItem
        Caption = #49828#53356#47549#53944' '#48177#50629'/'#51060#51204
        OnClick = N6Click
      end
      object N3: TMenuItem
        Caption = '-'
      end
      object N4: TMenuItem
        Caption = #51333#47308
        OnClick = N4Click
      end
    end
    object Query1: TMenuItem
      Caption = 'Query'
      object Query2: TMenuItem
        Caption = 'Query'
        OnClick = Query2Click
      end
    end
    object LockInfo1: TMenuItem
      Caption = 'Lock Info'
      OnClick = LockInfo1Click
    end
  end
  object ImageList1: TImageList
    Height = 24
    Width = 8
    Left = 177
    Top = 97
  end
  object ADOConnection1: TADOConnection
    Connected = True
    ConnectionString = 
      'Provider=Sybase.ASEOLEDBProvider.2;Initial Catalog=mis;Password=' +
      'mis123;User ID=mis;Extended Properties="";Persist Security Info=' +
      'True;Server Name=172.16.90.236;Network Protocol=Winsock;Server P' +
      'ort Address=3000;HA Server Name="";HA Server Port Address="";Cha' +
      'racter Set="";Language="";Application Name="";Optimize Prepare=P' +
      'artial;Select Method=Direct;Raise Error Behavior=MS Compatible;P' +
      'rint Statement Behavior=MS Compatible;Extended ErrorInfo=FALSE;S' +
      'tored Proc Row Count=Last Statement Only;WorkStation ID="";Row C' +
      'ache Size=50;Enable Quoted Identifiers=0;Packet Size=1;Default L' +
      'ength For Long Data=1024;UseSybaseLDAP=False;SybaseLDAPURL="";Sy' +
      'baseServerName=389;UseLDAPHAServer="";Use SSL=0;Trusted Root Fil' +
      'e Name="";Interfaces File="";Interfaces File Server Name="";Enab' +
      'leSPColumnTypes=True;TruncateTimeTypeFractions=1'
    LoginPrompt = False
    Provider = 'Sybase.ASEOLEDBProvider.2'
    Left = 68
    Top = 148
  end
end
