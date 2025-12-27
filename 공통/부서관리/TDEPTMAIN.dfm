object TMAINS: TTMAINS
  Left = 309
  Top = 232
  Width = 870
  Height = 640
  Caption = #48512#49436#44288#47532
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  FormStyle = fsMDIForm
  Menu = MainMenu1
  OldCreateOrder = False
  WindowState = wsMaximized
  OnClose = FormClose
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object MainMenu1: TMainMenu
    Left = 64
    Top = 88
    object N1: TMenuItem
      Caption = #44592#52488#44288#47532
      object N2: TMenuItem
        Caption = #48512#49436#44288#47532
        OnClick = N2Click
      end
    end
    object N3: TMenuItem
      Caption = #51333#47308
      OnClick = N3Click
    end
  end
  object Database1: TDatabase
    AliasName = 'deptcode'
    Connected = True
    DatabaseName = 'dept'
    LoginPrompt = False
    SessionName = 'Default'
    Left = 56
    Top = 16
  end
  object Query1: TQuery
    DatabaseName = 'dept'
    Left = 240
    Top = 48
  end
end
