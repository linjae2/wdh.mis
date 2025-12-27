object GASPLHS: TGASPLHS
  Left = 318
  Top = 295
  BorderStyle = bsNone
  Caption = 'SPLASH Form'
  ClientHeight = 92
  ClientWidth = 444
  Color = clBtnFace
  Font.Charset = HANGEUL_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = #44404#47548#52404
  Font.Style = []
  OldCreateOrder = True
  Position = poScreenCenter
  OnClose = FormClose
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 444
    Height = 92
    Align = alClient
    BevelInner = bvLowered
    BevelWidth = 4
    Color = 14807551
    TabOrder = 0
    object Label1: TLabel
      Left = 123
      Top = 23
      Width = 254
      Height = 21
      Caption = #51104#49884#47564' '#44592#45796#47140' '#51452#49901#49884#50724
      Color = 14807551
      Font.Charset = HANGEUL_CHARSET
      Font.Color = 15175448
      Font.Height = -21
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      ParentShowHint = False
      ShowHint = False
    end
    object Lbl_Message: TLabel
      Left = 131
      Top = 56
      Width = 241
      Height = 16
      Caption = #44592#52488#51221#48372#47484' '#49688#51665' '#51473' '#51077#45768#45796'...'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = 5855743
      Font.Height = -16
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Animate1: TAnimate
      Left = 33
      Top = 23
      Width = 60
      Height = 48
      AutoSize = False
      Color = 14807551
      CommonAVI = aviFindComputer
      ParentColor = False
      ParentShowHint = False
      ShowHint = False
      StopFrame = 8
    end
  end
end
