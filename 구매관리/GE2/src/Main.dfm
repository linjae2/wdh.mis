object GMAIN: TGMAIN
  Left = 2193
  Top = 194
  Width = 925
  Height = 555
  ActiveControl = StatusBar1
  Caption = '[GE2] '#50557#51228#48512' '#49324#50857#48512#49436' '#51116#44256#44288#47532
  Color = clSilver
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  FormStyle = fsMDIForm
  Icon.Data = {
    0000010001002020100000000000E80200001600000028000000200000004000
    0000010004000000000080020000000000000000000000000000000000000000
    000000008000008000000080800080000000800080008080000080808000C0C0
    C0000000FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF000000
    0000000000000000000000000000000000000000000000000000000000000000
    0000000000000000000000000000000000000000000000000000000000000000
    0000000000000330000000000000000000000033303303303300000000000000
    0003303330333003003300000000000000033003330330002333000000000000
    0030000033003033333000000000000033333330000003330003330000000803
    33333333333333300233330000000F033333333333333302333BB03000004F83
    33333333333333333BB003BB00004FF3333333333333B33BB0033BBB00004FF3
    33333333B3BB3BB0033BBBB000004FF83B333B3B3B3BBBB03BBBBB0300F04FFF
    33B3B3B3BBBBBBBBBBBB00330FF04FFF8B3B3333BBBBBBBBBB0033330FF044FF
    F8BBB03033BBBBB330333330FFF444FFF8BB0BB3003B330003333330FF44444F
    F88B3BBB300000033333B33FFF44444FFF3BB0BBB3000333B33BB38FF4444444
    FF003B0BB333333BBBBBB3FFF44444444FF00030BBBBBBBBBBBBBBFF44444444
    0000000303BBB3300000BFF444444400000000000000000000000FF444440000
    0000000000000000000000444444000000000000000000000000000044440000
    0000000000000000000000000444000000000000000000000000000000040000
    000000000000000000000000000000000000000000000000000000000000FFFF
    FFFFFFFFFFFFFFFF1FFFFF8003FFFC0000FFF800007FF800007FE000003F0000
    001F0000001F0000000F00000007000000070000000000000000000000000000
    00000000000000000000000000000000000000000000000000000000000000C0
    00000FE01F003FFFFF80FFFFFFC0FFFFFFF0FFFFFFF8FFFFFFFEFFFFFFFF}
  Menu = MainMenu2
  OldCreateOrder = True
  Position = poDefaultPosOnly
  WindowState = wsMaximized
  WindowMenu = N48
  OnClose = FormClose
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Label2: TLabel
    Left = 80
    Top = 72
    Width = 393
    Height = 13
    Caption = #48512#49436#47484' '#49548#49549#48512#49436#53076#46300#47196' '#49688#51221#54620' '#54980' '#51089#50629#54616#49884#44592' '#48148#46989#45768#45796'.'
    Font.Charset = ANSI_CHARSET
    Font.Color = clRed
    Font.Height = -13
    Font.Name = #44404#47548#52404
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Label1: TLabel
    Left = 80
    Top = 48
    Width = 492
    Height = 13
    Caption = #48376#50896' '#48156#47161#49324#54637' '#48120#51077#47141#51004#47196' '#51064#54644' '#48512#49436#44032' '#53952#47540' '#49688#46020' '#51080#51004#45768' '#44033' '#54868#47732#50640#49436
    Font.Charset = ANSI_CHARSET
    Font.Color = clRed
    Font.Height = -13
    Font.Name = #44404#47548#52404
    Font.Style = [fsBold]
    ParentFont = False
  end
  object lbl_EnvCaption: TLabel
    Left = 13
    Top = 12
    Width = 214
    Height = 16
    Caption = #44060#48156#48143' '#53580#49828#53944' '#54872#44221#51077#45768#45796'.'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clRed
    Font.Height = -16
    Font.Name = #44404#47548#52404
    Font.Style = [fsBold]
    ParentFont = False
    Transparent = True
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 471
    Width = 909
    Height = 26
    Panels = <
      item
        Width = 70
      end
      item
        Width = 50
      end>
  end
  object MainMenu2: TMainMenu
    AutoHotkeys = maManual
    Left = 160
    Top = 112
    object f1: TMenuItem
      Caption = 'File'
      object N85: TMenuItem
        Caption = #44208#51116#46972#51064' '#51648#51221
        OnClick = N85Click
      end
      object N82: TMenuItem
        Caption = #44277#51648#49324#54637
        GroupIndex = 5
        Visible = False
        OnClick = N82Click
      end
      object N6: TMenuItem
        Caption = '-'
        GroupIndex = 5
        Visible = False
      end
      object N46: TMenuItem
        Caption = #51333#47308'(&X)'
        GroupIndex = 5
        ImageIndex = 9
        OnClick = N46Click
      end
    end
    object N8: TMenuItem
      Caption = #52397#44396#44288#47532
      GroupIndex = 5
      object N13: TMenuItem
        Caption = #47932#54408' '#52397#44396' '#46321#47197
        OnClick = N13Click
      end
      object SET2: TMenuItem
        Caption = #52397#44396' SET '#46321#47197
        OnClick = SET2Click
      end
      object N14: TMenuItem
        Caption = #52397#44396#45236#50669' '#51312#54924'/ '#52636#47141
        OnClick = N14Click
      end
    end
    object N15: TMenuItem
      Caption = #46321#47197#44288#47532
      GroupIndex = 5
      object miNGE5203S0: TMenuItem
        Caption = #44592#53440#51077#44256' '#46321#47197
        OnClick = miNGE5203S0Click
      end
      object N25: TMenuItem
        Caption = #44592#53440#48520#52636' '#46321#47197
        OnClick = N25Click
      end
      object N16: TMenuItem
        Caption = #52397#44396' '#48520#52636' '#46321#47197
        OnClick = N16Click
      end
      object N80: TMenuItem
        Caption = #48152#45225#49849#51064
        OnClick = N80Click
      end
      object N78: TMenuItem
        Caption = #50557#54408' '#51116#44256#46321#47197
        object N21: TMenuItem
          Caption = #51068#48152#50557#54408' '#49892#51116#44256' '#46321#47197
          OnClick = N21Click
        end
        object N66: TMenuItem
          Caption = #53685#44228#50557#54408' '#49324#50857#54788#54889' '#51665#44228' '#44288#47532
          OnClick = N66Click
        end
      end
      object N77: TMenuItem
        Caption = #51068#48152#47932#54408' '#51116#44256#46321#47197
        object N18: TMenuItem
          Caption = #51068#48152#47932#54408' '#49892#51116#44256' '#46321#47197
          OnClick = N18Click
        end
        object N79: TMenuItem
          Caption = #51068#48152#47932#54408' '#49324#50857#47049' '#46321#47197
          OnClick = N79Click
        end
      end
      object N17: TMenuItem
        Caption = #48152#45225#44288#47532
        Visible = False
        object N19: TMenuItem
          Caption = #48152#45225#46321#47197'/ '#51076#49345#51333#47308
          OnClick = N19Click
        end
        object N28: TMenuItem
          Caption = #48708#54408#48152#45225
          OnClick = N28Click
        end
        object N20: TMenuItem
          Caption = #51076#49345#50557#54408#48152#45225
          OnClick = N20Click
        end
      end
      object N22: TMenuItem
        Caption = #53685#44228' '#50557#54408
        Visible = False
        object N23: TMenuItem
          Caption = #49324#50857#47049' '#46321#47197
          OnClick = N23Click
        end
        object N24: TMenuItem
          Caption = #49892#51116#44256' '#46321#47197
          OnClick = N24Click
        end
      end
      object OCS1: TMenuItem
        Caption = 'OCS '#49324#50857#47049' '#46321#47197
        Enabled = False
        Visible = False
        OnClick = OCS1Click
      end
    end
    object N30: TMenuItem
      Caption = #44277#53685#44288#47532
      GroupIndex = 5
      object N31: TMenuItem
        Caption = #49324#50857#48512#49436#50557#54408#46321#47197
        OnClick = N31Click
      end
      object N32: TMenuItem
        Caption = #50557#54408#53076#46300#51312#54924
        OnClick = N32Click
      end
      object N49: TMenuItem
        Caption = #48512#49436#53076#46300#51312#54924
        OnClick = N49Click
      end
      object N81: TMenuItem
        Caption = #50557#54408#45824#51109' '#52636#47141
        OnClick = N81Click
      end
    end
    object N33: TMenuItem
      Caption = #51312#54924#44288#47532
      GroupIndex = 5
      object N34: TMenuItem
        Caption = #51077#44256#45236#50669
        OnClick = N34Click
      end
      object N35: TMenuItem
        Tag = 1
        Caption = #51116#44256#54788#54889
        OnClick = N34Click
      end
      object N36: TMenuItem
        Tag = 2
        Caption = #44592#44036#48324#51077#52636#44256#54788#54889
        OnClick = N34Click
      end
      object N37: TMenuItem
        Caption = #51204#54364#48264#54840
        object N4: TMenuItem
          Caption = #53685#44228#48264#54840
          OnClick = N4Click
        end
      end
      object N75: TMenuItem
        Caption = #48512#49436#51312#54924
        OnClick = N75Click
      end
    end
    object N38: TMenuItem
      Caption = #52636#47141#44288#47532
      GroupIndex = 5
      object N1: TMenuItem
        Caption = #47932#54408' '#51077#44256#47749#49464
        OnClick = N1Click
      end
      object N2: TMenuItem
        Caption = #47932#54408' '#48520#52636#47749#49464
        OnClick = N2Click
      end
      object N3: TMenuItem
        Caption = #50900#47568#51116#44256#47932#54408#47749#49464
        OnClick = N3Click
      end
      object N5: TMenuItem
        Caption = #47932#54408#48152#45225#47749#49464
        OnClick = N5Click
      end
      object N7: TMenuItem
        Caption = #53685#44228#50557#54408#52636#47141
        OnClick = N7Click
      end
      object N9: TMenuItem
        Caption = #51068#48152#50557#54408' '#44288#47532#52852#46300
        OnClick = N9Click
      end
      object N61: TMenuItem
        Caption = #51116#44256#45572#46973#54788#54889
        OnClick = N61Click
      end
      object N70: TMenuItem
        Caption = #51109#44592#51201#52404' '#48143' '#51200#50984#54408#47749#49464
        OnClick = N70Click
      end
      object N71: TMenuItem
        Caption = #50900#48324' '#49888#44508#50557#54408' '#49324#50857#54788#54889
        OnClick = N71Click
      end
      object N72: TMenuItem
        Caption = #49688#51077#51032#50557#54408' '#49324#50857#54788#54889
        OnClick = N72Click
      end
      object N73: TMenuItem
        Caption = #50900#54217#44512' '#49324#50857#47049
        OnClick = N73Click
      end
      object N74: TMenuItem
        Caption = #49324#50857#44552#50529#48324' '#49692#50948#54788#54889
        OnClick = N74Click
      end
      object N76: TMenuItem
        Caption = #48337#46041#48708#54408#54788#54889
        OnClick = N76Click
      end
    end
    object N39: TMenuItem
      Caption = #51228#51228#44288#47532
      Enabled = False
      GroupIndex = 5
      object N47: TMenuItem
        Caption = #51077#44256#46321#47197
        OnClick = miNGE5203S0Click
      end
      object N10: TMenuItem
        Caption = '-'
      end
      object BOM1: TMenuItem
        Caption = #49373#49328'BOM'#44288#47532
        OnClick = BOM1Click
      end
      object N11: TMenuItem
        Caption = #49373#49328#54408#51656#44288#47532
        OnClick = N11Click
      end
      object N12: TMenuItem
        Caption = #49373#49328#51648#49884#44288#47532
        OnClick = N12Click
      end
      object N26: TMenuItem
        Caption = '-'
      end
      object N62: TMenuItem
        Caption = #51228#51228' '#51077#44256#44288#47532
        OnClick = N62Click
      end
      object N42: TMenuItem
        Caption = '-'
      end
      object N53: TMenuItem
        Caption = #51228#51228#51312#54924
        object N55: TMenuItem
          Caption = #51312#51228#49892' '#51228#51228' '#50557#54408#52852#46300' '#51312#54924'/ '#52636#47141
          OnClick = N55Click
        end
        object N56: TMenuItem
          Caption = #45380#46020#48324' '#51228#51228' '#45236#50669' '#51312#54924'/ '#52636#47141
          OnClick = N56Click
        end
        object N51: TMenuItem
          Caption = #50900#48324' '#49373#49328#45236#50669' '#51312#54924'/ '#52636#47141
          OnClick = N51Click
        end
        object N52: TMenuItem
          Caption = #51068#51088#48324' '#49373#49328#45236#50669' '#51312#54924'/ '#52636#47141
          OnClick = N52Click
        end
        object N29: TMenuItem
          Caption = #51312#51228#49892' '#51228#51228' '#49688#48520#54788#54889' '#51312#54924'/ '#52636#47141
          Hint = '1'
          OnClick = N29Click
        end
        object N50: TMenuItem
          Caption = #44592#44036#48324' '#51228#51228' '#49373#49328#45236#50669' '#51312#54924'/ '#52636#47141
          OnClick = N50Click
        end
        object N59: TMenuItem
          Caption = #51228#51228#48324' '#48520#52636' '#54788#54889' '#51312#54924'/ '#52636#47141
          OnClick = N59Click
        end
        object N60: TMenuItem
          Caption = #48512#49436#48324' '#51228#51228' '#48520#52636' '#54788#54889' '#51312#54924'/ '#52636#47141
          OnClick = N60Click
        end
      end
      object N54: TMenuItem
        Caption = #50896#47308#51312#54924
        object N58: TMenuItem
          Caption = #50896#47308' '#50557#54408' '#52852#46300' '#51312#54924'/ '#52636#47141
          OnClick = N58Click
        end
        object N57: TMenuItem
          Caption = #50896#47308' '#50557#54408' '#49688#48520#54788#54889' '#51312#54924'/ '#52636#47141
          Hint = '2'
          OnClick = N29Click
        end
      end
      object N27: TMenuItem
        Caption = #49373#49328#48264#54840' '#51312#54924
        OnClick = N27Click
      end
      object N67: TMenuItem
        Caption = #51228#51228#50896#44032' '#51312#54924
        OnClick = N67Click
      end
    end
    object N40: TMenuItem
      Caption = #51076#49345#50557#44288#47532
      GroupIndex = 5
      object N41: TMenuItem
        Caption = #51077#44256#46321#47197
        OnClick = N41Click
      end
    end
    object N43: TMenuItem
      Caption = #45380#46020#47560#44048#44288#47532
      GroupIndex = 5
      object N44: TMenuItem
        Caption = #51060#50900#52376#47532
        OnClick = N44Click
      end
      object N45: TMenuItem
        Caption = #47560#44048#51068#51088' '#46321#47197
        OnClick = N45Click
      end
      object N83: TMenuItem
        Caption = '-'
      end
      object N84: TMenuItem
        Caption = #51116#44256' '#51116#44228#49328
        OnClick = N84Click
      end
    end
    object N48: TMenuItem
      Caption = #52285
      GroupIndex = 5
      object N63: TMenuItem
        Caption = #44228#45800#49885' '#48372#44592
        OnClick = N63Click
      end
      object N64: TMenuItem
        Caption = #49688#51649' '#48148#46161#54032#49885' '#48372#44592
        OnClick = N64Click
      end
      object N65: TMenuItem
        Caption = #49688#54217' '#48148#46161#54032#49885' '#48372#44592
        OnClick = N65Click
      end
      object N68: TMenuItem
        Caption = #50500#51060#53080#51221#47148
        OnClick = N68Click
      end
      object N69: TMenuItem
        Caption = #47784#46304#52285#45803#44592
        OnClick = N69Click
      end
    end
    object mnuExe: TMenuItem
      Caption = #54532#47196#44536#47016#51060#46041
      GroupIndex = 5
      OnClick = mnuExeClick
    end
    object Version0904281: TMenuItem
      Caption = 'Version 100222'
      Default = True
      Enabled = False
      GroupIndex = 5
      RadioItem = True
      object Version0904282: TMenuItem
        Caption = 'Version 090428'
        Visible = False
      end
    end
  end
end
