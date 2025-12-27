object GEWaitFrm: TGEWaitFrm
  Left = 310
  Top = 268
  BorderStyle = bsDialog
  Caption = #52376#47532' '#51473'...'
  ClientHeight = 78
  ClientWidth = 451
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = True
  Position = poScreenCenter
  OnClose = FormClose
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object Bevel1: TBevel
    Left = 0
    Top = 0
    Width = 451
    Height = 78
    Align = alClient
    Shape = bsFrame
  end
  object Label1: TLabel
    Left = 102
    Top = 18
    Width = 300
    Height = 16
    Caption = #51648#44552' '#54644#45817' '#51089#50629#51012' '#52376#47532#54616#44256' '#51080#49845#45768#45796'.'
    Color = clLime
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clPurple
    Font.Height = -16
    Font.Name = #44404#47548#52404
    Font.Style = [fsBold]
    ParentColor = False
    ParentFont = False
    Transparent = True
  end
  object Label2: TLabel
    Left = 102
    Top = 45
    Width = 215
    Height = 16
    Caption = #51104#49884#47564' '#44592#45796#47140' '#51452#49901#49884#50724'...'
    Color = clLime
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clPurple
    Font.Height = -16
    Font.Name = #44404#47548#52404
    Font.Style = [fsBold]
    ParentColor = False
    ParentFont = False
    Transparent = True
  end
  object Animate1: TAnimate
    Left = 31
    Top = 15
    Width = 48
    Height = 50
    CommonAVI = aviFindFile
    StopFrame = 23
  end
end
