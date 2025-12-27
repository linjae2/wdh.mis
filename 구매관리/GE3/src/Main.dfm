object GMAIN: TGMAIN
  Left = 301
  Top = 225
  Width = 783
  Height = 540
  Caption = '[GE3] '#49324#50857#48512#49436' '#44396#47588#50836#44396#44288#47532
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  FormStyle = fsMDIForm
  Menu = MainMenu2
  OldCreateOrder = False
  WindowState = wsMaximized
  OnClose = FormClose
  OnCreate = FormCreate
  OnDestroy = FormDestroy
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
    Top = 474
    Width = 775
    Height = 20
    Panels = <
      item
        Width = 70
      end
      item
        Width = 500
      end
      item
        Width = 50
      end>
  end
  object MainMenu2: TMainMenu
    AutoHotkeys = maManual
    Images = ImageList1
    Left = 112
    Top = 40
    object file2: TMenuItem
      Caption = 'File'
      object X2: TMenuItem
        Caption = #51333#47308'(&X)'
        OnClick = X2Click
      end
    end
    object N231: TMenuItem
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
    end
    object N261: TMenuItem
      Caption = #44277#53685#44288#47532
      object N392: TMenuItem
        Caption = #47932#54408' '#53076#46300' '#44288#47532
        OnClick = N392Click
      end
      object N7: TMenuItem
        Caption = #48512#49436#53076#46300#51312#54924
        OnClick = N7Click
      end
    end
  end
  object ImageList1: TImageList
    Height = 24
    Left = 189
    Top = 40
  end
end
