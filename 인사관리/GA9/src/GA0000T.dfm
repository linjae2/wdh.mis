object GA0000S: TGA0000S
  Left = 462
  Top = 170
  AutoScroll = False
  Caption = #52264#47049#44288#47532
  ClientHeight = 554
  ClientWidth = 767
  Color = clBtnFace
  Font.Charset = HANGEUL_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = #44404#47548#52404
  Font.Style = []
  FormStyle = fsMDIForm
  Menu = MainMenu0
  OldCreateOrder = True
  Position = poScreenCenter
  WindowState = wsMaximized
  WindowMenu = Windows1
  OnClose = FormClose
  OnCreate = FormCreate
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 12
  object MainMenu0: TMainMenu
    Left = 134
    Top = 50
    object MenuItem393: TMenuItem
      Caption = #52264#47049#44288#47532
      object MenuItem397: TMenuItem
        Caption = #51452#52264#52264#47049' '#44288#47532
        OnClick = MenuItem397Click
      end
      object MenuItem398: TMenuItem
        Caption = #51452#52264#52264#47049' '#54788#54889#51312#54924
        OnClick = MenuItem398Click
      end
      object N3: TMenuItem
        Caption = '-'
      end
      object N1: TMenuItem
        Caption = #51452#52264#52264#47049' '#53216#54256#44288#47532
        OnClick = N1Click
      end
      object N9: TMenuItem
        Caption = #51452#52264#52264#47049' '#53216#54256#54032#47588#54788#54889' '#51312#54924
        OnClick = N9Click
      end
    end
    object Windows1: TMenuItem
      Caption = 'Windows'
      object N_CasCade: TMenuItem
        Caption = #48148#46161#54032' '#48176#50676
        OnClick = N_CasCadeClick
      end
      object N_Tile: TMenuItem
        Caption = #44228#45800#49885' '#48176#50676
        OnClick = N_TileClick
      end
      object ArrangIcon: TMenuItem
        Caption = #50500#51060#53080' '#51221#47148
        OnClick = ArrangIconClick
      end
      object N6: TMenuItem
        Caption = '-'
      end
      object N7: TMenuItem
        Caption = #47784#46160' '#45803#44592
      end
    end
    object N10: TMenuItem
      Caption = #46020#50880#47568
      object N11: TMenuItem
        Caption = #50629#47924#54868#47732' '#49444#47749#49436
        ShortCut = 8304
        OnClick = N11Click
      end
      object N12: TMenuItem
        Caption = #54868#47732#49444#47749#49436#52636#47141
        ShortCut = 8313
        OnClick = N12Click
      end
    end
    object N8: TMenuItem
      Caption = #51333#47308
      OnClick = N8Click
    end
  end
end
