object GG0000S: TGG0000S
  Left = 415
  Top = 237
  Width = 663
  Height = 508
  Caption = 'GG0000S-'#51109#48708#44288#47532
  Color = clSilver
  Font.Charset = HANGEUL_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = #44404#47548
  Font.Style = []
  FormStyle = fsMDIForm
  Menu = MainMenuGG
  OldCreateOrder = False
  PopupMenu = GG0000SPopupMenu
  Position = poDefault
  Visible = True
  WindowState = wsMaximized
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object MainMenuGG: TMainMenu
    Left = 52
    Top = 44
    object File1: TMenuItem
      Caption = '&File'
      object mm_Close_All: TMenuItem
        Caption = #47784#46304' '#52285' '#45803#44592
        OnClick = mm_Close_AllClick
      end
      object mm_Exit: TMenuItem
        Caption = #51333#47308
        OnClick = mm_ExitClick
      end
    end
    object N1: TMenuItem
      Caption = #51109#48708#44592#48376
      object mm_1010: TMenuItem
        Caption = #51109#48708#49884#49828#53596#51221#48372#46321#47197
        Enabled = False
        GroupIndex = 1
        Visible = False
        OnClick = mm_1010Click
      end
      object mm_1020: TMenuItem
        Caption = #51109#48708#44592#52488#53076#46300#44288#47532
        GroupIndex = 1
        OnClick = mm_1020Click
      end
      object mm_1030: TMenuItem
        Caption = #51109#48708#47785#47197#51312#54924
        GroupIndex = 1
        OnClick = mm_1030Click
      end
      object mm_1040: TMenuItem
        Caption = #51109#48708#44592#48376#44288#47532
        GroupIndex = 1
        OnClick = mm_1040Click
      end
    end
    object N2: TMenuItem
      Caption = #49688#47532#51032#47280
      object mm_1080: TMenuItem
        Caption = #49688#47532' '#51032#47280' '#44288#47532
        OnClick = mm_1080Click
      end
      object mm_1100: TMenuItem
        Caption = #49688#47532#51032#47280#45236#50669#51312#54924'/'#51217#49688
        OnClick = mm_1100Click
      end
    end
    object N3: TMenuItem
      Caption = #51109#48708#49688#47532#54788#54889
      object mm_1130: TMenuItem
        Caption = #51109#48708#51333#54633#54788#54889#51312#54924
        OnClick = mm_1130Click
      end
      object mm_1160: TMenuItem
        Caption = #51089#50629#44208#44284#51312#54924
        OnClick = mm_1160Click
      end
      object mm_1200: TMenuItem
        Caption = #51109#48708#51060#47141#52852#46300#48156#54665
        OnClick = mm_1200Click
      end
      object mm_1220: TMenuItem
        Caption = #51109#48708#49688#47532#45236#50669#48156#54665
        OnClick = mm_1220Click
      end
    end
    object N4: TMenuItem
      Caption = #45824#52636
      object mm_1230: TMenuItem
        Caption = #45824#52636' '#51032#47280' '#44288#47532
        OnClick = mm_1230Click
      end
    end
    object mm_Window: TMenuItem
      Caption = '&Window'
      object mm_Tile_Vertical: TMenuItem
        Caption = 'Tile &Vertically'
        OnClick = mm_Tile_VerticalClick
      end
      object mm_Tile_Horizontal: TMenuItem
        Caption = 'Tile &Horizontal'
        OnClick = mm_Tile_HorizontalClick
      end
      object mm_Cascade: TMenuItem
        Caption = '&Cascade'
        ShortCut = 16500
        OnClick = mm_CascadeClick
      end
      object mm_Minimize_All: TMenuItem
        Caption = '&Minimize All'
        OnClick = mm_Minimize_AllClick
      end
      object mm_Normal_All: TMenuItem
        Caption = '&Normal All'
        OnClick = mm_Normal_AllClick
      end
      object mm_Previous: TMenuItem
        Caption = '&Previous Window'
        OnClick = mm_PreviousClick
      end
      object mm_Next: TMenuItem
        Caption = '&Next Window'
        OnClick = mm_NextClick
      end
    end
    object N5: TMenuItem
      Caption = #46020#50880#47568
      object N6: TMenuItem
        Caption = #50629#47924#54868#47732#49444#47749#49436
        ShortCut = 112
        OnClick = N6Click
      end
      object N7: TMenuItem
        Caption = #54868#47732#49444#47156#49436#52636#47141
        ShortCut = 121
        OnClick = N7Click
      end
    end
  end
  object GG0000SPopupMenu: TPopupMenu
    Left = 52
    Top = 93
    object pm_1010: TMenuItem
      Caption = #49884#49828#53596#51221#48372
      OnClick = mm_1010Click
    end
    object pm_1040: TMenuItem
      Caption = #44592#48376#44288#47532
      OnClick = mm_1020Click
    end
    object pm_Exit: TMenuItem
      Caption = #51333#47308
      OnClick = pm_ExitClick
    end
  end
end
