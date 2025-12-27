object GEWaitFrm: TGEWaitFrm
  Left = 265
  Top = 161
  BorderStyle = bsDialog
  Caption = #52376#47532' '#51473'...'
  ClientHeight = 74
  ClientWidth = 471
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  FormStyle = fsStayOnTop
  OldCreateOrder = True
  Position = poScreenCenter
  OnClose = FormClose
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object Bevel1: TBevel
    Left = 0
    Top = 0
    Width = 471
    Height = 74
    Align = alClient
    Shape = bsFrame
  end
  object Label1: TLabel
    Left = 126
    Top = 18
    Width = 300
    Height = 15
    Caption = #51648#44552' '#54644#45817' '#51089#50629#51012' '#52376#47532#54616#44256' '#51080#49845#45768#45796'.'
    Color = clLime
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clBlack
    Font.Height = -15
    Font.Name = #44404#47548#52404
    Font.Style = [fsBold]
    ParentColor = False
    ParentFont = False
    Transparent = True
  end
  object Label2: TLabel
    Left = 126
    Top = 42
    Width = 215
    Height = 15
    Caption = #51104#49884#47564' '#44592#45796#47140' '#51452#49901#49884#50724'...'
    Color = clLime
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clRed
    Font.Height = -15
    Font.Name = #44404#47548#52404
    Font.Style = [fsBold]
    ParentColor = False
    ParentFont = False
    Transparent = True
  end
  object Animate1: TAnimate
    Left = 36
    Top = 16
    Width = 48
    Height = 45
    CommonAVI = aviFindComputer
    StopFrame = 8
  end
end
