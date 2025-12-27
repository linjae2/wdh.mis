object GA0000S: TGA0000S
  Left = 329
  Top = 330
  AutoScroll = False
  Caption = #51064#49324#44288#47532
  ClientHeight = 549
  ClientWidth = 877
  Color = clBtnFace
  Font.Charset = HANGEUL_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = #44404#47548#52404
  Font.Style = []
  FormStyle = fsMDIForm
  KeyPreview = True
  Menu = MainMenu1
  OldCreateOrder = True
  Position = poScreenCenter
  WindowState = wsMaximized
  WindowMenu = Window1
  OnClose = FormClose
  OnCreate = FormCreate
  OnKeyDown = FormKeyDown
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 12
  object StatusBar1: TStatusBar
    Left = 0
    Top = 530
    Width = 877
    Height = 19
    Panels = <
      item
        Width = 200
      end>
  end
  object ToolBar1: TToolBar
    Left = 0
    Top = 0
    Width = 877
    Height = 29
    Caption = 'ToolBar1'
    DisabledImages = ImageList1
    TabOrder = 1
    Visible = False
    object SpeedButton2: TSpeedButton
      Left = 0
      Top = 2
      Width = 65
      Height = 22
      OnClick = SpeedButton2Click
    end
    object SpeedButton1: TSpeedButton
      Left = 65
      Top = 2
      Width = 128
      Height = 22
      Caption = 'ocs '#45936#51060#53440' '#50629#45936#51060#53944
    end
    object Button2: TButton
      Left = 193
      Top = 2
      Width = 168
      Height = 22
      Caption = #52488#44284#44540#47924#44288#47532'('#49884#44036#50808' '#49688#45817')'
      TabOrder = 1
      OnClick = Button2Click
    end
    object Button3: TButton
      Left = 361
      Top = 2
      Width = 136
      Height = 22
      Caption = #50900#48324#52488#44284#44540#47924#54788#54889
      TabOrder = 2
      OnClick = Button3Click
    end
    object Button1: TButton
      Left = 497
      Top = 2
      Width = 144
      Height = 22
      Caption = #44060#51064#48324' '#52488#44284#44540#47924' '#51312#54924
      TabOrder = 0
      OnClick = Button1Click
    end
    object Button4: TButton
      Left = 641
      Top = 2
      Width = 75
      Height = 22
      Caption = 'Button4'
      TabOrder = 3
      OnClick = Button4Click
    end
  end
  object MainMenu1: TMainMenu
    AutoHotkeys = maManual
    Left = 120
    Top = 64
    object MenuItem4: TMenuItem
      Caption = #53076#46300#44288#47532
      object MenuItem9: TMenuItem
        Caption = #51064#49324#44277#53685#53076#46300#44288#47532
        OnClick = MenuItem9Click
      end
      object MenuItem5: TMenuItem
        Caption = #51649#51333#51649#44553#53076#46300#44288#47532
        OnClick = N116Click
      end
      object N70: TMenuItem
        Caption = #49345#54984#53076#46300#44288#47532
        Visible = False
      end
      object MenuItem7: TMenuItem
        Caption = #50948#50896#54924#53076#46300#44288#47532
        Visible = False
        OnClick = MenuItem7Click
      end
      object MenuItem8: TMenuItem
        Caption = #44540#53468#49324#50976#53076#46300#44288#47532
        OnClick = MenuItem8Click
      end
      object MenuItem11: TMenuItem
        Caption = #48337#50669#53076#46300#44288#47532
        OnClick = MenuItem11Click
      end
      object MenuItem12: TMenuItem
        Caption = #54617#44368#53076#46300#44288#47532
        OnClick = MenuItem12Click
      end
      object N56: TMenuItem
        Caption = '-'
      end
      object N95: TMenuItem
        Caption = #45824#54364#51088#48320#44221
        OnClick = N95Click
      end
      object N57: TMenuItem
        Caption = #51333#47308
        OnClick = N57Click
      end
    end
    object MenuItem13: TMenuItem
      Caption = #49888#49345#44592#47197#44288#47532
      object MenuItem14: TMenuItem
        Caption = #51064#49324#44592#48376#51221#48372#44288#47532
        OnClick = MenuItem14Click
      end
      object D1: TMenuItem
        Caption = #51064#49324#44592#48376#53580#51060#53440#51060#44288#51089#50629
        Visible = False
        OnClick = D1Click
      end
      object MenuItem15: TMenuItem
        Caption = #51064#47932#49324#51652#51221#48372#44288#47532
        OnClick = MenuItem15Click
      end
      object MenuItem16: TMenuItem
        Caption = #49457#47749#48143#51452#48124#46321#47197#48264#54840#51312#54924
        OnClick = MenuItem16Click
      end
      object MenuItem17: TMenuItem
        Caption = #50896#45236#44032#51313#49324#54637#51312#54924
        Visible = False
      end
      object MenuItem18: TMenuItem
        Caption = #50896#45236#52828#51064#52377#49324#54637#44288#47532
        Visible = False
        OnClick = MenuItem18Click
      end
      object MenuItem19: TMenuItem
        Caption = #51649#50896#51312#54924
        OnClick = MenuItem19Click
      end
      object N211: TMenuItem
        Caption = #51649#50896#51312#54924'(2)'
        OnClick = N211Click
      end
      object MenuItem20: TMenuItem
        Caption = #49373#51068#51088#54788#54889
        OnClick = MenuItem20Click
      end
      object MenuItem21: TMenuItem
        Caption = #48708#49345#44540#51649#50896#44288#47532
        Visible = False
        OnClick = MenuItem21Click
      end
      object N17: TMenuItem
        Caption = #48708#49345#44540#51649#50896#51312#54924
        Visible = False
        OnClick = N17Click
      end
      object MenuItem22: TMenuItem
        Caption = '-'
      end
      object N74: TMenuItem
        Caption = #44060#51064' '#51064#49324#51221#48372' '#51088#47308' '#52636#47141
        Visible = False
        OnClick = N74Click
      end
      object N75: TMenuItem
        Caption = #44060#51064' '#51064#49324#51221#48372' '#51088#47308' '#52636#47141'(2)'
        Visible = False
        OnClick = N75Click
      end
      object N310: TMenuItem
        Caption = #44060#51064' '#51064#49324#51221#48372' '#51088#47308' '#52636#47141'(3)'
        OnClick = N310Click
      end
      object MenuItem23: TMenuItem
        Caption = #44033#51333#51613#47749#49436#51064#49604
        OnClick = MenuItem23Click
      end
      object MenuItem24: TMenuItem
        Caption = #51064#49324#53685#44228#54788#54889#51064#49604
        OnClick = MenuItem24Click
      end
      object MenuItem25: TMenuItem
        Caption = #44033#51333#51064#49324#54788#54889#51064#49604
        OnClick = MenuItem25Click
      end
      object N15: TMenuItem
        Caption = #49888#48516#51613#48156#44553
        Visible = False
        OnClick = N15Click
      end
    end
    object MenuItem38: TMenuItem
      Caption = #48156#47161#44288#47532
      object MenuItem39: TMenuItem
        Caption = #51068#44292#48156#47161
        OnClick = MenuItem39Click
      end
      object N210: TMenuItem
        Caption = #51068#44292#48156#47161'_'#49888#44508
        OnClick = N210Click
      end
      object MenuItem41: TMenuItem
        Caption = #54840#48393#51221#44592#49849#44553#45824#49345#51088#44288#47532
        Visible = False
        OnClick = MenuItem41Click
      end
      object N_1: TMenuItem
        Caption = #49345#54984#49324#54637#51068#44292#51077#47141
        OnClick = N_1Click
      end
      object N188: TMenuItem
        Caption = #44284#48324#44216#51649#44368#49688#47749#45800
        Visible = False
        OnClick = N188Click
      end
      object N4: TMenuItem
        Caption = '-'
      end
      object N65: TMenuItem
        Caption = #44540#47924#51648#51060#46041#49324#54637#44288#47532
        OnClick = N65Click
      end
      object N64: TMenuItem
        Caption = '-'
      end
      object MenuItem45: TMenuItem
        Caption = #48156#47161#54788#54889#51064#49604
        OnClick = MenuItem45Click
      end
    end
    object MenuItem46: TMenuItem
      Caption = #44540#47924#49345#54889#44288#47532
      object N1: TMenuItem
        Caption = #48512#49436#44288#47532
        object N5: TMenuItem
          Caption = #48512#49436#48324#44540#53468#51077#47141#48143#44221#51312#48708#49888#52397
          OnClick = N5Click
        end
        object N72: TMenuItem
          Caption = #48512#49436#44540#53468' '#51077#47141' '#50724#47448' '#54869#51064
          Visible = False
          OnClick = N72Click
        end
        object N14: TMenuItem
          Caption = #48512#49436#48324#44540#53468#54788#54889#51312#54924
          OnClick = N14Click
        end
        object N58: TMenuItem
          Caption = '-'
        end
        object N59: TMenuItem
          Caption = #48512#49436#48324#52488#44284#44540#47924#51068#51068#47749#47161#49436#51077#47141
          OnClick = N59Click
        end
        object N60: TMenuItem
          Caption = #48512#49436#48324#52488#44284#44540#47924#51665#44228#51077#47141
          OnClick = N60Click
        end
        object N62: TMenuItem
          Caption = #44060#51064#48324#52488#44284#44540#47924#54788#54889#51064#49604
          Visible = False
          OnClick = N62Click
        end
        object N87: TMenuItem
          Caption = '-'
        end
        object CAPS1: TMenuItem
          Caption = #44060#51064#48324' '#52488#44284#44540#47924' '#54788#54889'(CAPS)'
          Visible = False
          OnClick = CAPS1Click
        end
        object N61: TMenuItem
          Caption = '-'
          Visible = False
        end
        object N89: TMenuItem
          Caption = #45800#49884#44036#44540#47924#51088#44540#47924#49884#44036' '#51077#47141
          Visible = False
          OnClick = N89Click
        end
        object N91: TMenuItem
          Caption = #55148#47581#44540#47196#51088' '#44540#47924#49884#44036' '#51077#47141
          Visible = False
          OnClick = N91Click
        end
        object N63: TMenuItem
          Caption = #48512#49436#48324#45800#49884#44036#44540#47924#51088#44540#47924#49884#44036#51077#47141
          Visible = False
          OnClick = N63Click
        end
        object N66: TMenuItem
          Caption = '-'
          Visible = False
        end
        object N67: TMenuItem
          Caption = #45817#51649#44288#47532'('#51068#48152#51649')'
          Visible = False
          OnClick = N67Click
        end
        object N68: TMenuItem
          Caption = #45817#51649#44288#47532'('#51032#49324#51649')'
          Visible = False
          OnClick = N68Click
        end
        object N73: TMenuItem
          Caption = #45817#51649#44288#47532
          Visible = False
          OnClick = N73Click
        end
      end
      object N3: TMenuItem
        Caption = '-'
      end
      object MenuItem53: TMenuItem
        Caption = #44540#53468#49324#54637#44288#47532
        OnClick = MenuItem53Click
      end
      object MenuItem54: TMenuItem
        Caption = #44540#53468#54788#54889#51312#54924
        OnClick = MenuItem54Click
      end
      object MenuItem55: TMenuItem
        Caption = #50672#44036#44540#53468#54788#54889
        OnClick = MenuItem55Click
      end
      object N1111: TMenuItem
        Caption = #50672#50900#52264#44288#47532'_o'
        Visible = False
        OnClick = N1111Click
      end
      object N99: TMenuItem
        Caption = '-'
      end
      object n90: TMenuItem
        Caption = #50672#50900#52264#44288#47532
        OnClick = n90Click
      end
      object N94: TMenuItem
        Caption = #54252#49345#48143' '#53945#48324#55092#44032' '#44288#47532
        OnClick = N94Click
      end
      object MenuItem56: TMenuItem
        Caption = '-'
      end
      object MenuItem57: TMenuItem
        Caption = #52488#44284#44540#47924#54869#51064
        OnClick = MenuItem57Click
      end
      object N80: TMenuItem
        Caption = #52488#44284#44540#47924' '#50629#47196#46300' '#48143' '#45796#50868#47196#46300
        Visible = False
        OnClick = N80Click
      end
      object MenuItem58: TMenuItem
        Caption = #45800#49884#44036#44540#47924#51088#44540#47924#49884#44036#54869#51064
        Visible = False
        OnClick = MenuItem58Click
      end
      object MenuItem59: TMenuItem
        Caption = #44540#47924#54788#54889#51216#44160#54364#51312#54924
        OnClick = MenuItem59Click
      end
      object N83: TMenuItem
        Caption = '-'
        Visible = False
      end
      object N92: TMenuItem
        Caption = #50900#48324' '#52488#44284#44540#47924#51077#47141
        Visible = False
        OnClick = N92Click
      end
      object N84: TMenuItem
        Caption = #50900#48324' '#52488#44284#44540#47924#44288#47532'(CAPS)'
        Visible = False
        OnClick = N84Click
      end
      object N85: TMenuItem
        Caption = #50900#48324' '#52488#44284#44540#47924#54788#54889
        Visible = False
        OnClick = N85Click
      end
      object CAPS2: TMenuItem
        Caption = #44060#51064#48324' '#52488#44284#44540#47924' '#54788#54889'(CAPS)'
        Visible = False
        OnClick = CAPS1Click
      end
      object N93: TMenuItem
        Caption = #50900#48324' '#52488#44284#44540#47924' '#51665#44228#54364
        Visible = False
        OnClick = N93Click
      end
      object N96: TMenuItem
        Caption = #50900#48324#44540#53468#54788#54889#44288#47532
        Visible = False
        OnClick = N96Click
      end
      object N97: TMenuItem
        Caption = #50900#48324#44540#53468#54788#54889#51312#54924
        Visible = False
        OnClick = N97Click
      end
      object MenuItem61: TMenuItem
        Caption = #44540#47924#54788#54889#51064#49604
        Visible = False
        OnClick = MenuItem61Click
      end
      object MenuItem62: TMenuItem
        Caption = #44540#53468#54788#54889#51064#49604
        Visible = False
        OnClick = MenuItem62Click
      end
    end
    object N50: TMenuItem
      Caption = #44036#54840#48512
      Visible = False
      object N51: TMenuItem
        Caption = #44036#54840#49324#51064#49324#51221#48372#44288#47532
      end
      object N52: TMenuItem
        Caption = #51649#50896#51312#54924
      end
      object N53: TMenuItem
        Caption = '-'
      end
      object N54: TMenuItem
        Caption = #44592#49689#49324#44288#47532
        OnClick = N54Click
      end
      object N55: TMenuItem
        Caption = #52488#44284#44540#47924#51068#44292#51077#47141
      end
    end
    object N2: TMenuItem
      Caption = #51221#50896#44288#47532
      Visible = False
      object N81: TMenuItem
        Caption = #51649#51333'/'#51649#44553#48324'/'#48512#49436#48324' '#51221#50896#46321#47197#44288#47532
        Visible = False
        OnClick = N81Click
      end
      object N82: TMenuItem
        Caption = #51077#49324#51088'/'#53748#49324#51088' '#51312#54924
        OnClick = N82Click
      end
      object N16: TMenuItem
        Caption = #48512#49436#48324' '#51221#50896#46321#47197#44288#47532
        Visible = False
        OnClick = N16Click
      end
      object N18: TMenuItem
        Caption = #51060#51649#47456' '#51312#54924
        OnClick = N18Click
      end
      object N7: TMenuItem
        Caption = #51221#45380#53748#51649' '#51312#54924
        Visible = False
        OnClick = N7Click
      end
      object N6: TMenuItem
        Caption = #51649#50896#44540#49549#45380#49688#51312#54924
        OnClick = N6Click
      end
      object N8: TMenuItem
        Caption = #51221#54788#50896#54364#51064#49604
        Visible = False
        OnClick = N8Click
      end
    end
    object N19: TMenuItem
      Caption = #52292#50857#44288#47532
      Visible = False
      object N20: TMenuItem
        Caption = #52292#50857#51064#50896#46321#47197
        OnClick = N20Click
      end
      object N21: TMenuItem
        Caption = #52292#50857#51025#49884#51088#44288#47532
        OnClick = N21Click
      end
      object N22: TMenuItem
        Caption = #52292#50857#54596#44592#49884#54744#44048#46021#51088#44288#47532
        OnClick = N22Click
      end
      object N23: TMenuItem
        Caption = #52292#50857#54596#44592#49884#54744#49457#51201#44288#47532
        OnClick = N23Click
      end
      object N24: TMenuItem
        Caption = #52292#50857#47732#51217#49892#44592#50948#50896#44288#47532
        OnClick = N24Click
      end
      object N25: TMenuItem
        Caption = #52292#50857#47732#51217#49892#44592#49457#51201#44288#47532
        OnClick = N25Click
      end
      object N26: TMenuItem
        Caption = #52292#50857#54633#44201#51088#44288#47532
        OnClick = N26Click
      end
      object N27: TMenuItem
        Caption = #51076#50857#54980#48372#51088#49436#50676#47749#48512#51312#54924
        OnClick = N27Click
      end
      object N28: TMenuItem
        Caption = #54840#48393#49328#51221
        OnClick = N28Click
      end
      object N29: TMenuItem
        Caption = '-'
      end
      object N30: TMenuItem
        Caption = #52292#50857#54788#54889#51064#49604
        OnClick = N30Click
      end
    end
    object N31: TMenuItem
      Caption = #44256#44284#44288#47532
      Visible = False
      object N32: TMenuItem
        Caption = #44256#44284#44592#51456#54364#53076#46300#44288#47532
        OnClick = N32Click
      end
      object N33: TMenuItem
        Caption = '-'
      end
      object N34: TMenuItem
        Caption = #45733#47141#44256#44284#44288#47532
        object N35: TMenuItem
          Caption = #45733#47141#44256#44284#51088' '#49440#51221
          OnClick = N35Click
        end
        object N39: TMenuItem
          Caption = #49345#49324#45733#47141#54217#44032#51088' '#49440#51221
          Visible = False
          OnClick = N39Click
        end
        object N36: TMenuItem
          Caption = '-'
        end
        object N37: TMenuItem
          Caption = #45733#47141#54588#44256#44284#51088#51312#54924
          OnClick = N37Click
        end
        object N38: TMenuItem
          Caption = '-'
        end
        object N40: TMenuItem
          Caption = #45733#47141#44256#44284#46321#44553' '#48512#50668
          OnClick = N40Click
        end
        object N41: TMenuItem
          Caption = #45733#47141#44256#44284#46321#44553' '#51312#51221
          OnClick = N41Click
        end
      end
      object N42: TMenuItem
        Caption = #50629#51201#44256#44284#44288#47532
        object N43: TMenuItem
          Caption = #50629#51201#44256#44284#51088' '#49440#51221
          OnClick = N43Click
        end
        object N44: TMenuItem
          Caption = #46041#47308#50629#51201#54217#44032#51088' '#49440#51221
          Visible = False
          OnClick = N44Click
        end
        object N45: TMenuItem
          Caption = '-'
        end
        object N46: TMenuItem
          Caption = #50629#51201#54588#44256#44284#51088' '#51312#54924
          OnClick = N46Click
        end
        object N47: TMenuItem
          Caption = '-'
        end
        object N48: TMenuItem
          Caption = #50629#51201#44256#44284#46321#44553' '#48512#50668
          OnClick = N48Click
        end
        object N49: TMenuItem
          Caption = #50629#51201#44256#44284#46321#44553' '#51312#51221
          OnClick = N49Click
        end
      end
      object N78: TMenuItem
        Caption = '-'
      end
      object N79: TMenuItem
        Caption = #44221#47141#54217#51221#54364
        OnClick = N79Click
      end
    end
    object MenuItem108: TMenuItem
      Caption = #44592#53440
      object MenuItem109: TMenuItem
        Caption = #50948#50896#54924#44288#47532
        Visible = False
        OnClick = MenuItem109Click
      end
      object MenuItem110: TMenuItem
        Caption = #51077#49324#51088'/'#53748#49324#51088' '#51312#54924
        OnClick = MenuItem110Click
      end
      object MenuItem111: TMenuItem
        Caption = #45817#51649#51088#44288#47532
        Visible = False
        OnClick = MenuItem111Click
      end
      object N86: TMenuItem
        Caption = '-'
      end
      object N88: TMenuItem
        Caption = #52636#51109#44288#47532
        OnClick = N88Click
      end
      object N9: TMenuItem
        Caption = '-'
        Visible = False
      end
      object N69: TMenuItem
        Caption = #44208#51116#44288#47532
        OnClick = N69Click
      end
      object N71: TMenuItem
        Caption = '-'
      end
      object N10: TMenuItem
        Caption = #49324#50857#51088' '#44288#47532
        OnClick = N10Click
      end
      object ocsmaster1: TMenuItem
        Caption = 'ocs_master'
        Visible = False
        OnClick = ocsmaster1Click
      end
    end
    object Window1: TMenuItem
      Caption = 'Window'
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
    object N76: TMenuItem
      Caption = ' '
    end
    object N77: TMenuItem
      Caption = #44277#51648#49324#54637'['#50836#44396#49324#54637']'
      Visible = False
    end
    object Version100317: TMenuItem
      Caption = 'Version 100317'
      Enabled = False
    end
  end
  object ImageList1: TImageList
    Left = 198
    Top = 64
  end
  object QRCompositeReport1: TQRCompositeReport
    Options = []
    PrinterSettings.Copies = 1
    PrinterSettings.OutputBin = Auto
    PrinterSettings.Duplex = False
    PrinterSettings.FirstPage = 0
    PrinterSettings.LastPage = 0
    PrinterSettings.ExtendedDuplex = 0
    PrinterSettings.UseStandardprinter = False
    PrinterSettings.UseCustomBinCode = False
    PrinterSettings.CustomBinCode = 0
    PrinterSettings.UseCustomPaperCode = False
    PrinterSettings.CustomPaperCode = 0
    PrinterSettings.PrintMetaFile = False
    PrinterSettings.Orientation = poPortrait
    PrinterSettings.PaperSize = A4
    Left = 158
    Top = 64
  end
end
