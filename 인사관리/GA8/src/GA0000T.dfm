object GA0000S: TGA0000S
  Left = 438
  Top = 141
  AutoScroll = False
  Caption = #50696#48708#44400#44288#47532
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
  PixelsPerInch = 96
  TextHeight = 12
  object MainMenu0: TMainMenu
    Left = 132
    Top = 34
    object MenuItem282: TMenuItem
      Caption = #53076#46300#44288#47532
      object N1: TMenuItem
        Caption = #48337#50669#53076#46300#44288#47532
        OnClick = N1Click
      end
    end
    object MenuItem393: TMenuItem
      Caption = #50696#48708#44400#44288#47532
      object MenuItem397: TMenuItem
        Caption = #50696#48708#44400#44288#47532
        OnClick = N74Click
      end
      object MenuItem398: TMenuItem
        Caption = #50696#48708#44400#54788#54889#51312#54924
        OnClick = N82Click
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
      object N11: TMenuItem
        Caption = #50500#51060#53080' '#51221#47148
        OnClick = N11Click
      end
      object N6: TMenuItem
        Caption = '-'
      end
      object N13: TMenuItem
        Caption = #47784#46160' '#45803#44592
        OnClick = N13Click
      end
    end
    object N2: TMenuItem
      Caption = #46020#50880#47568
      Visible = False
      object N3: TMenuItem
        Caption = #50629#47924#54868#47732' '#49444#47749#49436
        ShortCut = 8304
      end
      object N4: TMenuItem
        Caption = #54868#47732#49444#47749#49436#52636#47141
        ShortCut = 8313
      end
    end
    object N8: TMenuItem
      Caption = #51333#47308
      OnClick = N8Click
    end
  end
end
