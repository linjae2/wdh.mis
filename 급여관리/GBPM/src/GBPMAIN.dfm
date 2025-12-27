object GBPM: TGBPM
  Left = 193
  Top = 153
  Width = 870
  Height = 500
  Caption = #48512#49436' '#44553#50668' '#49884#49828#53596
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
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object MainMenu1: TMainMenu
    Left = 152
    Top = 72
    object N1: TMenuItem
      Caption = #44553#50668' '#45236#50669' '#44288#47532
      object N3: TMenuItem
        Caption = #44060#51064#48324' '#44553#50668' '#45236#50669' '#51312#54924
        OnClick = N3Click
      end
      object N5: TMenuItem
        Caption = '-'
      end
      object N6: TMenuItem
        Caption = #51333#47308
        OnClick = N6Click
      end
    end
    object N2: TMenuItem
      Caption = #50672#47568#51221#49328' '#44288#47532
      Visible = False
      object N4: TMenuItem
        Caption = #44060#51064#48324' '#50672#47568#51221#49328' '#49345#49464' '#45236#50669' '#51077#47141
        OnClick = N4Click
      end
    end
  end
end
