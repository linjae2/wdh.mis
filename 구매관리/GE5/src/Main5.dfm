object GMAIN5: TGMAIN5
  Left = 266
  Top = 188
  Width = 897
  Height = 490
  Caption = '[GE5] '#49324#50857#48512#49436' '#51116#44256#44288#47532
  Color = 15328486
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
  WindowMenu = Window1
  OnClose = FormClose
  OnCreate = FormCreate
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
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
    Top = 413
    Width = 881
    Height = 19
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
    Images = ImageList1
    Left = 64
    Top = 208
    object N466: TMenuItem
      Caption = 'File'
      GroupIndex = 5
      ImageIndex = 9
      object N25: TMenuItem
        Caption = #44277#51648#49324#54637
        Visible = False
        OnClick = N25Click
      end
      object N46: TMenuItem
        Caption = #51333#47308'(&X)'
        OnClick = N46Click
      end
    end
    object N8: TMenuItem
      Caption = #52397#44396#44288#47532
      GroupIndex = 5
      object N2: TMenuItem
        Caption = #47932#54408#52397#44396' '#46321#47197
        OnClick = N2Click
      end
      object N36: TMenuItem
        Caption = #52397#44396'SET '#46321#47197' [DEV]'
        Visible = False
        OnClick = N36Click
      end
      object SET2: TMenuItem
        Caption = #52397#44396'SET '#46321#47197
        OnClick = SET2Click
      end
      object N3: TMenuItem
        Caption = #52397#44396#45236#50669' '#51312#54924'/ '#52636#47141
        OnClick = N3Click
      end
    end
    object N4: TMenuItem
      Caption = #46321#47197#44288#47532
      GroupIndex = 5
      object N7: TMenuItem
        Caption = #52397#44396' '#48520#52636' '#46321#47197
        OnClick = N7Click
      end
      object N9: TMenuItem
        Caption = #44592#53440#48520#52636' '#46321#47197
        OnClick = N9Click
      end
      object N13: TMenuItem
        Caption = #44592#53440#51077#44256' '#46321#47197
        OnClick = N13Click
      end
      object N5: TMenuItem
        Caption = #49324#50857#47049' '#46321#47197
        OnClick = N5Click
      end
      object N6: TMenuItem
        Caption = #49892#51116#44256' '#46321#47197
        OnClick = N6Click
      end
      object N33: TMenuItem
        Caption = #48152#45225#44288#47532
        object N10: TMenuItem
          Caption = #48152#45225' '#46321#47197'/ '#51076#49345#51333#47308'('#48337#46041')'
          OnClick = N10Click
        end
        object N11: TMenuItem
          Caption = #48708#54408' '#48152#45225
          OnClick = N11Click
        end
      end
      object OCS1: TMenuItem
        Caption = 'OCS '#49324#50857#47049' '#46321#47197
        Enabled = False
        Visible = False
      end
    end
    object N30: TMenuItem
      Caption = #44277#53685#44288#47532
      GroupIndex = 5
      object N31: TMenuItem
        Caption = #47932#54408#44592#48376' '#46321#47197
        OnClick = N31Click
      end
      object N1: TMenuItem
        Caption = #48512#49436#53076#46300' '#51312#54924
        OnClick = N1Click
      end
      object N35: TMenuItem
        Caption = #47932#54408' '#45824#51109' '#52636#47141
        OnClick = N35Click
      end
    end
    object N14: TMenuItem
      Caption = #51312#54924#44288#47532
      GroupIndex = 5
      object N15: TMenuItem
        Caption = #51077#44256' '#45236#50669
        OnClick = N15Click
      end
      object N16: TMenuItem
        Caption = #51116#44256' '#54788#54889
        OnClick = N15Click
      end
      object N17: TMenuItem
        Caption = #44592#44036#48324#51077#52636#44256#54788#54889
        OnClick = N15Click
      end
      object N18: TMenuItem
        Caption = #51204#54364' '#48264#54840
        OnClick = N18Click
      end
      object N34: TMenuItem
        Caption = #48512#49436#51312#54924
        OnClick = N34Click
      end
    end
    object N19: TMenuItem
      Caption = #52636#47141#44288#47532
      GroupIndex = 5
      object N20: TMenuItem
        Caption = #47932#54408' '#51116#44256' '#54788#54889
        OnClick = N20Click
      end
      object N21: TMenuItem
        Caption = #44592#44036#48324' '#51077#52636#44256#54788#54889
        OnClick = N21Click
      end
      object N22: TMenuItem
        Caption = #44592#44036#48324' '#49324#50857#54788#54889
        OnClick = N22Click
      end
    end
    object N23: TMenuItem
      Caption = #45380#46020#47560#44048#44288#47532
      GroupIndex = 5
      object N26: TMenuItem
        Caption = #51060#50900' '#52376#47532
        OnClick = N26Click
      end
      object N24: TMenuItem
        Caption = #47560#44048#45380#46020#46321#47197
        OnClick = N24Click
      end
    end
    object Window1: TMenuItem
      Caption = #12288#52285#12288#12288#12288
      GroupIndex = 5
      object N12: TMenuItem
        Caption = #44228#45800#49885' '#48372#44592
        OnClick = N12Click
      end
      object N27: TMenuItem
        Caption = #49688#51649' '#48148#46161#54032#49885' '#48372#44592
        OnClick = N27Click
      end
      object N28: TMenuItem
        Caption = #49688#54217' '#48148#46161#54032#49885' '#48372#44592
        OnClick = N28Click
      end
      object N29: TMenuItem
        Caption = #50500#51060#53080#51221#47148
        OnClick = N29Click
      end
      object N32: TMenuItem
        Caption = #47784#46304#52285#45803#44592
        OnClick = N32Click
      end
    end
    object menuExe: TMenuItem
      Caption = #54532#47196#44536#47016#51060#46041
      GroupIndex = 5
      OnClick = menuExeClick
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
  object ImageList1: TImageList
    Height = 24
    Width = 8
    Left = 110
    Top = 208
  end
end
