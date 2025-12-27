object GC9000S: TGC9000S
  Left = 350
  Top = 215
  Width = 744
  Height = 526
  Caption = 'GC9000S'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  FormStyle = fsMDIForm
  Menu = MainMenu1
  OldCreateOrder = True
  WindowState = wsMaximized
  WindowMenu = N1
  OnCreate = FormCreate
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object sb_main: TStatusBar
    Left = 0
    Top = 460
    Width = 736
    Height = 20
    Panels = <
      item
        Width = 150
      end
      item
        Width = 500
      end
      item
        Width = 100
      end>
  end
  object MainMenu1: TMainMenu
    AutoHotkeys = maManual
    Images = ImageList1
    Left = 112
    Top = 56
    object N1: TMenuItem
      Caption = #44256#51221#51088#49328
      object GC9100: TMenuItem
        Caption = #44048#44032#49345#44033
        OnClick = GC9100Click
      end
      object N2: TMenuItem
        Caption = #48512#49436#48324#44256#51221#51088#49328#47749#49464
        OnClick = N2Click
      end
    end
  end
  object ImageList1: TImageList
    Height = 24
    Width = 24
    Left = 93
    Top = 114
  end
  object CdSETCOMM: TADOQuery
    Parameters = <>
    Left = 196
    Top = 84
  end
end
