object GMAIN: TGMAIN
  Left = 494
  Top = 179
  Width = 1240
  Height = 848
  ActiveControl = StatusBar1
  Caption = 'GMAIN '#51116#44256#51088#49328' '#44288#47532
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  FormStyle = fsMDIForm
  KeyPreview = True
  Menu = MainMenu2
  OldCreateOrder = True
  Position = poDefaultPosOnly
  WindowState = wsMaximized
  WindowMenu = N9
  OnClose = FormClose
  OnCreate = FormCreate
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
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
    Top = 770
    Width = 1224
    Height = 20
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
    Left = 92
    Top = 37
    object file2: TMenuItem
      Caption = 'File'
      object N1: TMenuItem
        Caption = #44277#51648#49324#54637
        Visible = False
        OnClick = N1Click
      end
      object N4: TMenuItem
        Caption = #44208#51116#46972#51064#51648#51221
        OnClick = N4Click
      end
      object N2: TMenuItem
        Caption = '-'
        Visible = False
      end
      object Excel1: TMenuItem
        Caption = 'Excel '#49341#51077
        OnClick = Excel1Click
      end
      object X2: TMenuItem
        Caption = #51333#47308'(&X)'
        OnClick = X1Click
      end
    end
    object N38: TMenuItem
      Caption = #47932#54408#52397#44396#51613#49849#51064
      object N39: TMenuItem
        Caption = #47932#54408#52397#44396#51613#49849#51064
        OnClick = N39Click
      end
      object Gold1: TMenuItem
        Caption = 'Gold'
        OnClick = Gold1Click
      end
    end
    object N231: TMenuItem
      Caption = #44396#47588#50836#44396
      object N37: TMenuItem
        Caption = #44396#47588'/'#48156#51452' '#46321#47197
        OnClick = N37Click
      end
      object N277: TMenuItem
        Bitmap.Data = {
          F6000000424DF600000000000000760000002800000010000000100000000100
          04000000000080000000120B0000120B00001000000000000000000000000000
          800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00555555555555
          5555000050000005555544F00BFBFBF0555544F0BFBF0000055544F0FBFBFBFB
          F05544F0BFBF0000000544F0F000FBFBF00544F0B0B000000F000000F0F000FB
          FB0F555500BFBFBFB0F455555500FBFB0F44555555550000F44455555555550F
          4444555555555550044455555555555550045555555555555550}
        Caption = #44228#50557
        object N262: TMenuItem
          Caption = #51068#48152#44228#50557' '#44396#47588#50836#44396#44288#47532
          OnClick = N262Click
        end
        object N305: TMenuItem
          Caption = #45800#44032#44228#50557' '#44396#47588#50836#44396' '#44288#47532
          OnClick = N305Click
        end
        object N333: TMenuItem
          Caption = #44228#50557' '#51060#54665' '#54788#54889' '#51312#54924
          OnClick = N333Click
        end
        object N334: TMenuItem
          Caption = #45800#44032#44228#50557' '#47564#47308' '#46020#47000' '#47749#49464#49436#51312#54924
          OnClick = N334Click
        end
        object N349: TMenuItem
          Caption = #48120' '#45800#44032#44228#50557' '#47932#54408#47749#49464' '#52636#47141
          OnClick = N349Click
        end
      end
      object N278: TMenuItem
        Caption = #45225#54408' '#51648#49884
        object N263: TMenuItem
          Caption = #45225#54408' '#51648#49884' '#44288#47532
          OnClick = N263Click
        end
        object N268: TMenuItem
          Caption = #51221#44592' '#48156#51452' '#45225#54408' '#51648#49884' '#44288#47532
          OnClick = N268Click
        end
        object N330: TMenuItem
          Caption = #45225#54408#51648#49884#49436' '#51312#54924'/'#52636#47141
          OnClick = N330Click
        end
        object N20: TMenuItem
          Caption = #47932#54408#48324' '#52397#44396#54788#54889
          OnClick = N20Click
        end
        object N31: TMenuItem
          Caption = '-'
        end
        object N30: TMenuItem
          Caption = #45225#54408#51648#49884' '#45824#48708' '#51077#44256#54788#54889
          OnClick = N30Click
        end
        object N331: TMenuItem
          Caption = #45225#54408#51648#49884#48324' '#47932#54408' '#48120#51060#54665' '#54788#54889' '#51312#54924
          OnClick = N331Click
        end
        object N312: TMenuItem
          Caption = #47932#54408#48324' '#45225#54408#51648#49884#51060#54665' '#54788#54889' '#51312#54924
          OnClick = N312Click
        end
      end
      object N396: TMenuItem
        Caption = #44396#47588#50836#44396
        object N315: TMenuItem
          Caption = #44396#47588#50836#44396' '#44288#47532'('#44288#47532#48512#49436')'
          OnClick = N315Click
        end
        object N319: TMenuItem
          Caption = #44396#47588#50836#44396' '#44288#47532'('#49888#52397#48512#49436')'
          OnClick = N319Click
        end
        object N321: TMenuItem
          Caption = #44396#47588#50836#44396' '#44288#47532'('#49324#50857#48512#49436')-'#52712#54633
          Visible = False
          OnClick = N321Click
        end
        object N320: TMenuItem
          Caption = #44396#47588#50836#44396' '#44288#47532'('#49324#50857#48512#49436')'
          Visible = False
          OnClick = N320Click
        end
        object N332: TMenuItem
          Caption = #44396#47588#50836#44396' '#51652#54665#49324#54637' '#51312#54924
          OnClick = N332Click
        end
        object N35: TMenuItem
          Caption = '-'
        end
        object N36: TMenuItem
          Caption = #51068#48152' '#44396#47588#50836#44396' '#45824#48708' '#51077#44256#54788#54889
          OnClick = N36Click
        end
      end
      object N317: TMenuItem
        Caption = #51088#48376#51201' '#51648#52636' '#49849#51064#49436' '#52636#47141
        OnClick = N317Click
      end
      object N7: TMenuItem
        Caption = #49440#45225' '#44396#47588' '#50836#44396' '#44288#47532
        Enabled = False
        Visible = False
      end
      object N34: TMenuItem
        Caption = #54408#47785#48324' '#45800#44032#44228#50557#51221#48372' '#52636#47141
        OnClick = N34Click
      end
    end
    object N260: TMenuItem
      Caption = #51116#44256#44288#47532
      object N386: TMenuItem
        Bitmap.Data = {
          F6000000424DF600000000000000760000002800000010000000100000000100
          04000000000080000000C40E0000C40E00001000000000000000000000000000
          BF0000BF000000BFBF00BF000000BF00BF00BFBF0000C0C0C000808080000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00777777777700
          000077777777770FFFFF77777777770FFFFF77777777770FFFFF777777777700
          000070000077477777777FEFE077447777777EFEF044444777777FEFE0774477
          77777000007747777777777777777700000077777777770FFFFF77777777770F
          FFFF77777777770FFFFF77777777770000007777777777777777}
        Caption = #51077' '#44256
        object N264: TMenuItem
          Caption = #51077#44256' '#44288#47532
          OnClick = N264Click
        end
        object N265: TMenuItem
          Caption = #44592#53440' '#51077#44256' '#44288#47532
          Visible = False
          OnClick = N265Click
        end
        object N318: TMenuItem
          Caption = #44144#47000' '#47749#49464#49436' '#52636#47141
          OnClick = N318Click
        end
      end
      object N387: TMenuItem
        Bitmap.Data = {
          F6000000424DF600000000000000760000002800000010000000100000000100
          04000000000080000000C40E0000C40E00001000000000000000000000000000
          BF0000BF000000BFBF00BF000000BF00BF00BFBF0000C0C0C000808080000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00777777777777
          77770000000777777777FFFFFF0777777777FFFFFF0777777777FFFFFF077777
          777700000007777777777777770000077477777777FEFE077447777777EFEF04
          4444777777FEFE07744777777700000774770000000777777777FFFFFF077777
          7777FFFFFF0777777777FFFFFF07777777770000000777777777}
        Caption = #48520' '#52636
        object N266: TMenuItem
          Caption = #48520#52636' '#44288#47532
          OnClick = N266Click
        end
        object N267: TMenuItem
          Caption = #44592#53440' '#48520#52636' '#44288#47532
          OnClick = N267Click
        end
        object N33: TMenuItem
          Caption = #48520#52636' '#52376#52824#50557' '#51665#44228#54364
          OnClick = N33Click
        end
      end
      object N302: TMenuItem
        Caption = #44144#47000#52376' '#48152#45225#44288#47532
        OnClick = N302Click
      end
      object miGE4105S0: TMenuItem
        Caption = #51116#44256#51312#51221' '#44288#47532
        OnClick = miGE4105S0Click
      end
      object miGE4105S1: TMenuItem
        Caption = #50557#54408' '#51116#44256#51312#51221' '#44288#47532
        OnClick = miGE4105S1Click
      end
      object N273: TMenuItem
        Bitmap.Data = {
          4E010000424D4E01000000000000760000002800000012000000120000000100
          040000000000D800000000000000000000001000000010000000000000000000
          BF0000BF000000BFBF00BF000000BF00BF00BFBF0000C0C0C000808080000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00DDDDDDDDDDDD
          DDDDDD000000DDDDDDDDDDDDDDDDDD000000D000000000000DD00D000000D0FF
          FFFFFFFF0D000D000000D0FFFFFFF0000800DD000000D0FFFFFF0877808DDD00
          0000D0FFFFF0877E880DDD000000D0FFFFF07777870DDD000000D0FFFFF07E77
          870DDD000000D0FFFFF08EE7880DDD000000D0FFFFFF087780DDDD000000D0FF
          FFFFF0000DDDDD000000D0FFFFFFFFFF0DDDDD000000D0FFFFFFF0000DDDDD00
          0000D0FFFFFFF070DDDDDD000000D0FFFFFFF00DDDDDDD000000DD00000000DD
          DDDDDD000000DDDDDDDDDDDDDDDDDD000000}
        Caption = #51312' '#54924
        object N390: TMenuItem
          Caption = #48264#54840' '#51312#54924
          object N289: TMenuItem
            Caption = #51077#44256#48264#54840' '#51312#54924
            OnClick = N289Click
          end
          object N290: TMenuItem
            Caption = #48520#52636#48264#54840' '#51312#54924
            OnClick = N290Click
          end
          object N306: TMenuItem
            Caption = #52397#44396#48264#54840' '#51312#54924
            OnClick = N306Click
          end
          object N307: TMenuItem
            Caption = #44228#50557' '#48264#54840' '#51312#54924
            OnClick = N307Click
          end
          object N308: TMenuItem
            Caption = #44396#47588' '#48264#54840' '#51312#54924
            OnClick = N308Click
          end
          object N336: TMenuItem
            Caption = #51204#54364#48264#54840' '#51312#54924
            OnClick = N336Click
          end
          object N337: TMenuItem
            Caption = #48152#51077#48264#54840' '#51312#54924
            OnClick = N337Click
          end
          object N12: TMenuItem
            Caption = #48152#45225#48520#52636#48264#54840' '#51312#54924
            OnClick = N12Click
          end
          object N338: TMenuItem
            Caption = #51312#51221#48264#54840' '#51312#54924
            OnClick = N338Click
          end
          object N309: TMenuItem
            Caption = #45225#54408#51648#49884#48264#54840' '#51312#54924
            OnClick = N309Click
          end
        end
        object N299: TMenuItem
          Bitmap.Data = {
            66010000424D6601000000000000760000002800000014000000140000000100
            040000000000F000000000000000000000001000000010000000000000000000
            8000008000000080800080000000800080008080000080808000C0C0C0000000
            FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00888888888888
            8888888800008888888888888888888800008888888888888888888800008808
            88808880888088880000800000000000000000080000880880CCC0AAA0DDD088
            0000880880CCC0AAA0DDD0880000800880CCC0AAA0DDD0880000880880CCC0AA
            A0DDD0880000880880CCC0AAA0DDD08800008008800000AAA0DDD08800008808
            888880AAA0DDD088000088088888800000DDD088000080088888888880DDD088
            000088088888888880DDD0880000880888888888800000880000800888888888
            8888888800008888888888888888888800008888888888888888888800008888
            88888888888888880000}
          Caption = #44592#44036#48324' '#51077#52636#44256' '#54788#54889' '#51312#54924
          OnClick = N299Click
        end
        object N300: TMenuItem
          Caption = #47932#54408' '#51116#44256' '#54788#54889' '#51312#54924
          OnClick = N300Click
        end
        object N335: TMenuItem
          Caption = #50504#51204#51116#44256#47049' '#51060#54616' '#54408#47785' '#51312#54924
          OnClick = N335Click
        end
      end
      object N288: TMenuItem
        Bitmap.Data = {
          4E010000424D4E01000000000000760000002800000012000000120000000100
          040000000000D800000000000000000000001000000010000000000000000000
          BF0000BF000000BFBF00BF000000BF00BF00BFBF0000C0C0C000808080000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00DDDDDDDDDDDD
          DDDDDD000000DDD00000000000DDDD000000DD0777777777070DDD000000D000
          000000000070DD000000D0777777FFF77000DD000000D077777799977070DD00
          0000D0000000000000770D000000D0777777777707070D000000DD0000000000
          70700D000000DDD0FFFFFFFF07070D000000DDDD0FCCCCCF0000DD000000DDDD
          0FFFFFFFF0DDDD000000DDDDD0FCCCCCF0DDDD000000DDDDD0FFFFFFFF0DDD00
          0000DDDDDD000000000DDD000000DDDDDDDDDDDDDDDDDD000000DDDDDDDDDDDD
          DDDDDD000000DDDDDDDDDDDDDDDDDD000000}
        Caption = #52636' '#47141
        object N391: TMenuItem
          Caption = #54788#54889' '#52636#47141
          object N294: TMenuItem
            Caption = #47932#54408' '#51116#44256' '#54788#54889' '#52636#47141
            OnClick = N294Click
          end
          object N293: TMenuItem
            Caption = #47932#54408' '#49688#48520' '#54788#54889' '#52636#47141
            OnClick = N293Click
          end
          object N295: TMenuItem
            Caption = #47932#54408' '#48320#46041' '#51665#44228' '#45824#51109' '
            OnClick = N295Click
          end
          object N11: TMenuItem
            Caption = #49345#50948' '#51077#44256#47049' '#54408#47785' '#54788#54889
            OnClick = N11Click
          end
          object miGE4510S0: TMenuItem
            Caption = #49548#47784#49892#51201' '#54788#54889' '#52636#47141
            OnClick = miGE4510S0Click
          end
        end
        object N367: TMenuItem
          Caption = #44228#51221#48324
          object N291: TMenuItem
            Caption = #44228#51221#48324' '#47932#54408' '#51077#52636#44256' '#54788#54889' '#52636#47141
            OnClick = N291Click
          end
          object N292: TMenuItem
            Caption = #44228#51221#48324' '#44160#49688' '#45236#50669#49436' '#52636#47141
            OnClick = N292Click
          end
          object N344: TMenuItem
            Caption = #44228#51221#48324' '#48520#52636#48512#49436' '#54788#54889' '#52636#47141
            OnClick = N344Click
          end
          object N40: TMenuItem
            Caption = #44228#51221#48324' '#48520#52636#48512#49436' ('#45380#44036')'#50900#48324#54788#54889
            OnClick = N40Click
          end
          object N1102: TMenuItem
            Caption = #44228#51221#48324' '#48520#52636#48512#49436' '#54788#54889'('#50557#51228#48512') '#52636#47141
            OnClick = N1102Click
          end
          object N381: TMenuItem
            Caption = #44228#51221#48324' '#47932#54408#48324' '#48152#45225#50529' '#54788#54889' '#52636#47141
            OnClick = N381Click
          end
          object N15: TMenuItem
            Caption = #44228#51221#48324' '#45225#54408#51648#49884' '#45236#50669#49436' '#52636#47141
            OnClick = N15Click
          end
          object N32: TMenuItem
            Caption = #44228#51221#48324' '#44396#47588#50696#49328' '#51665#54665#45236#50669
            OnClick = N32Click
          end
          object N345: TMenuItem
            Caption = #44284#48324' '#51652#47308#51116#47308' '#49548#47784#49892#51201' '
            OnClick = N345Click
          end
        end
        object N379: TMenuItem
          Caption = #47749#49464' '#52636#47141
          object N296: TMenuItem
            Caption = #47932#54408' '#51077#44256' '#47749#49464' '#52636#47141
            OnClick = N296Click
          end
          object N297: TMenuItem
            Caption = #47932#54408' '#48520#52636' '#47749#49464' '#52636#47141
            OnClick = N297Click
          end
          object N351: TMenuItem
            Caption = #47932#54408' '#51116#44256' '#51312#51221#47749#49464' '#52636#47141
            OnClick = N351Click
          end
        end
        object N368: TMenuItem
          Caption = #51109#48708#48324' '#51116#44256' '#54788#54889' '#48143' '#49548#47784' '#49892#51201' '#52636#47141
          OnClick = N368Click
        end
        object N314: TMenuItem
          Caption = #51109#44592#51201#52404' '#48143' '#51200#50984#54408#47749#49464
          OnClick = N314Click
        end
        object N364: TMenuItem
          Caption = #44144#47000#52376#48324
          object N339: TMenuItem
            Caption = #44144#47000#52376#48324' '#47932#54408#51077#44256' '#47749#49464
            OnClick = N339Click
          end
        end
        object N365: TMenuItem
          Caption = #44552#50529#48324
          object N340: TMenuItem
            Caption = #51077#44256#44552#50529#48324' '#51077#44256' '#54788#54889' '#52636#47141
            OnClick = N340Click
          end
          object N346: TMenuItem
            Caption = #48520#52636#44552#50529#48324' '#48520#52636#54788#54889' '#52636#47141
            OnClick = N346Click
          end
        end
        object N360: TMenuItem
          Caption = #48512#49436#48324' '#47932#54408' '#48520#52636' '#47749#49464' '#52636#47141
          OnClick = N360Click
        end
        object N362: TMenuItem
          Caption = #47932#54408#48324' '#49688#47161#48512#49436#47749#49464' '#52636#47141
          OnClick = N362Click
        end
        object N373: TMenuItem
          Caption = #46041#51068#49457#48516' '#47932#54408#44396#51077#54788#54889' '#52636#47141
          OnClick = N373Click
        end
        object N376: TMenuItem
          Caption = #50557#54408
          object N375: TMenuItem
            Caption = #45380#48324' '#50900#48324' '#49888#44508#50557#54408#47749#49464' '#52636#47141
            OnClick = N375Click
          end
          object N377: TMenuItem
            Caption = #49888#44508' '#50557#54408#49324#50857#54788#54889' '#52636#47141
            OnClick = N377Click
          end
          object N378: TMenuItem
            Caption = #49688#51077' '#51032#50557#54408' '#49324#50857#54788#54889' '#52636#47141
            OnClick = N378Click
          end
          object a1: TMenuItem
            Caption = #47560#50557'.'#54693#51221' '#51032#50557#54408' '#44288#47532#45824#51109
            OnClick = a1Click
          end
        end
        object N385: TMenuItem
          Caption = #54952#45733#48324' '#47932#54408#45236#50669' '#52636#47141
          OnClick = N385Click
        end
        object N370: TMenuItem
          Caption = #51648#51221' '#54408#47785#48324
          Enabled = False
          object N369: TMenuItem
            Caption = #45800#49688#51648#51221' '#54408#47785#51032' '#49324#50857#54788#54889' '#52636#47141
            OnClick = N369Click
          end
          object N371: TMenuItem
            Caption = #48373#49688#51648#51221' '#54408#47785#51032' '#49324#50857#54788#54889' '#52636#47141
            OnClick = N371Click
          end
        end
        object N363: TMenuItem
          Caption = #51228#51312#54924#49324#48324
          Enabled = False
          object N341: TMenuItem
            Caption = #51228#51312#54924#49324#48324' '#47932#54408#51077#44256#54788#54889' '#52636#47141
            OnClick = N341Click
          end
          object N383: TMenuItem
            Caption = #51228#50557#54924#49324#48324' '#49692#50948' '#54788#54889' '#52636#47141
            OnClick = N383Click
          end
        end
        object CARD1: TMenuItem
          Caption = #51116#44256#51088#49328' '#44288#47532' CARD '#52636#47141
          object N3: TMenuItem
            Caption = #51116#44256#51088#49328' '#44288#47532' CARD '#52636#47141
            OnClick = N3Click
          end
          object GE5508S01: TMenuItem
            Caption = #51068#48152#50557#54408' '#44288#47532#52852#46300' (GE5508S0)'
            OnClick = GE5508S01Click
          end
          object GE5604S01: TMenuItem
            Caption = #53685#44228#50557#54408#52636#47141' (GE5604S0 )'
            OnClick = GE5604S01Click
          end
        end
      end
      object N304: TMenuItem
        Caption = #47560#44048#51068' '#44288#47532
        Visible = False
        OnClick = N304Click
      end
    end
    object miPREPAYMENT: TMenuItem
      Caption = #49440#45225#44288#47532
      object N21: TMenuItem
        Caption = #49440#45225' '#45225#54408#51648#49884' '#44288#47532
        OnClick = N21Click
      end
      object N22: TMenuItem
        Caption = #49440#45225' '#51077#44256' '#44288#47532
        OnClick = N22Click
      end
      object N23: TMenuItem
        Caption = #49440#45225' '#48520#52636' '#44288#47532
        OnClick = N23Click
      end
      object N24: TMenuItem
        Caption = #49440#45225' '#48152#45225#48520#52636' '#44288#47532
        OnClick = N24Click
      end
      object N25: TMenuItem
        Caption = #49440#45225' '#51221#47532' '#44288#47532
        OnClick = N25Click
      end
      object N26: TMenuItem
        Bitmap.Data = {
          4E010000424D4E01000000000000760000002800000012000000120000000100
          040000000000D800000000000000000000001000000010000000000000000000
          BF0000BF000000BFBF00BF000000BF00BF00BFBF0000C0C0C000808080000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00DDDDDDDDDDDD
          DDDDDD000000DDDDDDDDDDDDDDDDDD000000D000000000000DD00D000000D0FF
          FFFFFFFF0D000D000000D0FFFFFFF0000800DD000000D0FFFFFF0877808DDD00
          0000D0FFFFF0877E880DDD000000D0FFFFF07777870DDD000000D0FFFFF07E77
          870DDD000000D0FFFFF08EE7880DDD000000D0FFFFFF087780DDDD000000D0FF
          FFFFF0000DDDDD000000D0FFFFFFFFFF0DDDDD000000D0FFFFFFF0000DDDDD00
          0000D0FFFFFFF070DDDDDD000000D0FFFFFFF00DDDDDDD000000DD00000000DD
          DDDDDD000000DDDDDDDDDDDDDDDDDD000000}
        Caption = #51312#54924'/'#52636#47141
        object N27: TMenuItem
          Caption = #49440#45225#51116#44256#54788#54889
          OnClick = N27Click
        end
        object N28: TMenuItem
          Caption = #49440#45225#51077#52636#44256#54788#54889
          OnClick = N28Click
        end
      end
    end
    object N261: TMenuItem
      Caption = #44277#53685#44288#47532
      object N269: TMenuItem
        Caption = #47932#54408' '#53076#46300
        object N392: TMenuItem
          Caption = #47932#54408#53076#46300' '#44288#47532
          OnClick = N392Click
        end
        object N279: TMenuItem
          Caption = #47932#54408#53076#46300' '#51312#54924
          OnClick = N279Click
        end
        object N284: TMenuItem
          Caption = #47932#54408#45824#51109
          OnClick = N284Click
        end
        object N324: TMenuItem
          Caption = #47932#54408' '#47112#53076#46300#48320#44221' '#51060#47141' '#51312#54924
          OnClick = N324Click
        end
      end
      object N270: TMenuItem
        Caption = #50557#54408' '#53076#46300
        ImageIndex = 0
        object N393: TMenuItem
          Caption = #50557#54408' '#53076#46300' '#44288#47532
          OnClick = N393Click
        end
        object N285: TMenuItem
          Caption = #50557#54408' '#45824#51109
          OnClick = N285Click
        end
      end
      object N271: TMenuItem
        Caption = #44144'  '#47000'  '#52376
        object N394: TMenuItem
          Caption = #44144#47000#52376' '#44288#47532
          OnClick = N394Click
        end
        object N280: TMenuItem
          Caption = #44144#47000#52376' '#51312#54924
          OnClick = N280Click
        end
        object N286: TMenuItem
          Caption = #44144#47000#52376' '#45824#51109
          OnClick = N286Click
        end
      end
      object N272: TMenuItem
        Caption = #51228#51312' '#54924#49324
        object N395: TMenuItem
          Caption = #51228#51312#54924#49324' '#44288#47532
          OnClick = N395Click
        end
        object N282: TMenuItem
          Caption = #51228#51312#54924#49324' '#51312#54924
          OnClick = N282Click
        end
        object N287: TMenuItem
          Caption = #51228#51312#54924#49324' '#45824#51109
          OnClick = N287Click
        end
      end
      object N316: TMenuItem
        Caption = #44288#47532#48512#49436#48324
        object N274: TMenuItem
          Caption = #44288#47532#48512#49436#48324' '#44228#51221#44284#47785#44288#47532
          OnClick = N274Click
        end
        object N275: TMenuItem
          Caption = #44288#47532#48512#49436#48324' '#44144#47000#52376#44288#47532
          OnClick = N275Click
        end
        object N276: TMenuItem
          Caption = #44288#47532#48512#49436#48324' '#51228#51312#54924#49324#44288#47532
          OnClick = N276Click
        end
        object N6: TMenuItem
          Caption = #44288#47532#48512#49436#48324' '#49440#51221#54924#49324#44288#47532
          OnClick = N6Click
        end
        object N8: TMenuItem
          Caption = #44288#47532#48512#49436#48324' '#47932#54408#48516#47448#44288#47532
          OnClick = N8Click
        end
        object N19: TMenuItem
          Caption = #44288#47532#48512#49436#48324' '#49884#51089#47932#54408#44288#47532
          OnClick = N19Click
        end
      end
      object N281: TMenuItem
        Caption = #48512#49436' '#51312#54924
        OnClick = N281Click
      end
      object N283: TMenuItem
        Caption = #51204#54364' '#48264#54840' '#51312#54924
        OnClick = N283Click
      end
      object N5: TMenuItem
        Caption = #50900#54217#44512#49324#50857#47049' '#44228#49328
        OnClick = N5Click
      end
    end
    object CaseCart1: TMenuItem
      Caption = 'CaseCart'
      object N13: TMenuItem
        Caption = #48152#45225' '#44288#47532
        OnClick = N13Click
      end
      object List1: TMenuItem
        Caption = 'List  '#51312#54924
        OnClick = List1Click
      end
    end
    object N29: TMenuItem
      Caption = #51116#44256#45800#44032#51116#44228#49328
      OnClick = N29Click
    end
    object N9: TMenuItem
      Caption = #52285
      object N10: TMenuItem
        Caption = #44228#45800#49885' '#48372#44592
        OnClick = N10Click
      end
      object N14: TMenuItem
        Caption = #49688#51649' '#48148#46161#54032#49885' '#48372#44592
        OnClick = N14Click
      end
      object N16: TMenuItem
        Caption = #49688#54217' '#48148#46161#54032#49885' '#48372#44592
        OnClick = N16Click
      end
      object N17: TMenuItem
        Caption = #50500#51060#53080' '#51221#47148
        OnClick = N17Click
      end
      object N18: TMenuItem
        Caption = #47784#46304#52285' '#45803#44592
        OnClick = N18Click
      end
    end
    object menuExe: TMenuItem
      Caption = #54532#47196#44536#47016#51060#46041
      OnClick = menuExeClick
    end
    object Version: TMenuItem
      Caption = 'Version 100222'
      Enabled = False
      object Version0812241: TMenuItem
        Caption = 'Version 081224'
        Visible = False
      end
    end
  end
  object ImageList1: TImageList
    Height = 24
    Left = 166
    Top = 34
  end
end
