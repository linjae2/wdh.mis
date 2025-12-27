object GA0000S: TGA0000S
  Tag = 1
  Left = 334
  Top = 263
  Width = 497
  Height = 410
  Caption = #48512#49436#44540#53468#44288#47532
  Color = clBtnFace
  Font.Charset = HANGEUL_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = #44404#47548#52404
  Font.Style = []
  FormStyle = fsMDIForm
  Menu = MainMenu1
  OldCreateOrder = True
  Position = poScreenCenter
  WindowState = wsMaximized
  WindowMenu = Window1
  OnClose = FormClose
  OnCreate = FormCreate
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 12
  object ToolBar1: TToolBar
    Left = 0
    Top = 0
    Width = 481
    Height = 29
    Caption = 'ToolBar1'
    TabOrder = 0
    Visible = False
    object BitBtn1: TBitBtn
      Left = 0
      Top = 2
      Width = 75
      Height = 22
      Caption = 'BitBtn1'
      TabOrder = 0
      OnClick = BitBtn1Click
    end
  end
  object MainMenu1: TMainMenu
    AutoHotkeys = maManual
    Left = 44
    Top = 36
    object MenuItem46: TMenuItem
      Caption = #44540#47924#49345#54889#44288#47532
      object MenuItem47: TMenuItem
        Caption = #48512#49436#48324' '#44540#53468#51077#47141
        OnClick = MenuItem47Click
      end
      object N31: TMenuItem
        Caption = #44221#51312#48708' '#49888#52397
        OnClick = N31Click
      end
      object N24: TMenuItem
        Caption = #48512#49436#44540#53468' '#51077#47141' '#50724#47448' '#54869#51064
        Visible = False
        OnClick = N24Click
      end
      object N15: TMenuItem
        Caption = #48512#49436#48324#44540#53468#54788#54889#51312#54924
        OnClick = N15Click
      end
      object CAPS2: TMenuItem
        Caption = 'CAPS'
        Visible = False
        OnClick = CAPS2Click
      end
      object N16: TMenuItem
        Caption = '-'
        Visible = False
      end
      object MenuItem49: TMenuItem
        Caption = #48512#49436#48324#52488#44284#44540#47924#51068#51068#47749#47161#49436#51077#47141
        Visible = False
        OnClick = N5401Click
      end
      object MenuItem50: TMenuItem
        Caption = #48512#49436#48324#52488#44284#44540#47924#51665#44228#51077#47141
        Visible = False
        OnClick = N51Click
      end
      object N18: TMenuItem
        Caption = #44060#51064#48324#52488#44284#44540#47924#54788#54889#51064#49604
        Visible = False
        OnClick = N18Click
      end
      object N17: TMenuItem
        Caption = '-'
        Visible = False
      end
      object MenuItem51: TMenuItem
        Caption = #48512#49436#48324#45800#49884#44036#44540#47924#51088#44540#47924#49884#44036#51077#47141
        Visible = False
        OnClick = N5501Click
      end
      object N29: TMenuItem
        Caption = '-'
        Visible = False
      end
      object CAPS1: TMenuItem
        Caption = #52488#44284#44540#47924' '#54788#54889'(CAPS)'
        Visible = False
        OnClick = CAPS1Click
      end
      object N19: TMenuItem
        Caption = '-'
      end
      object N7: TMenuItem
        Caption = #51333#47308
        OnClick = N7Click
      end
    end
    object N9: TMenuItem
      Caption = #44540#47924#51648#51060#46041
      Visible = False
      object N2: TMenuItem
        Caption = #44540#47924#51648#51060#46041#49324#54637#44288#47532
        OnClick = N2Click
      end
    end
    object N10: TMenuItem
      Caption = #45817#51649#44288#47532
      Visible = False
      object N4: TMenuItem
        Caption = #45817#51649#44288#47532'('#51068#48152#51649')'
        Visible = False
        OnClick = N4Click
      end
      object N8: TMenuItem
        Caption = #45817#51649#44288#47532
        OnClick = N8Click
      end
      object N22: TMenuItem
        Caption = '-'
      end
      object N23: TMenuItem
        Caption = #45817#51649#48708' '#44288#47532
        OnClick = N23Click
      end
    end
    object N14: TMenuItem
      Caption = #44592#53440
      Visible = False
      object N6: TMenuItem
        Caption = #44208#51116#44288#47532
        OnClick = N6Click
      end
      object N20: TMenuItem
        Caption = '-'
      end
      object N21: TMenuItem
        Caption = #44368#49688#44397#50808#50668#54665#51068#51221
        OnClick = N21Click
      end
      object N25: TMenuItem
        Caption = '-'
      end
      object N26: TMenuItem
        Caption = #49324#51652' '#52636#47141
        OnClick = N26Click
      end
    end
    object Window1: TMenuItem
      Caption = 'Window'
      Visible = False
      object N_Tile: TMenuItem
        Caption = #48148#46161#54032' '#48176#50676
        OnClick = N_TileClick
      end
      object N_CasCade: TMenuItem
        Caption = #44228#45800#49885' '#48176#50676
        OnClick = N_CasCadeClick
      end
      object N11: TMenuItem
        Caption = #50500#51060#53080' '#51221#47148
        OnClick = N11Click
      end
      object N12: TMenuItem
        Caption = '-'
      end
      object N13: TMenuItem
        Caption = #47784#46160' '#45803#44592
        OnClick = N13Click
      end
    end
    object N1: TMenuItem
      Caption = #46020#50880#47568
      Visible = False
      object N3: TMenuItem
        Caption = #50629#47924#54868#47732' '#49444#47749#49436
        ShortCut = 8304
      end
      object N5: TMenuItem
        Caption = #54868#47732#49444#47749#49436#52636#47141
        ShortCut = 8313
      end
    end
    object N27: TMenuItem
      Caption = ' '
    end
    object N28: TMenuItem
      Caption = #44277#51648#49324#54637'['#50836#44396#49324#54637']'
      Visible = False
    end
    object Version1002221: TMenuItem
      Caption = 'Ver 2021.04.19'
      Enabled = False
    end
    object N30: TMenuItem
      Caption = #53580#49828#53944
      Visible = False
      OnClick = N30Click
    end
  end
end
