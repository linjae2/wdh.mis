object GASPLHS: TGASPLHS
  Left = 352
  Top = 215
  BorderIcons = []
  BorderStyle = bsSingle
  Caption = #51221#48372#47484' '#49688#51665' '#51473' '#51077#45768#45796'...'
  ClientHeight = 158
  ClientWidth = 470
  Color = clBtnFace
  Font.Charset = HANGEUL_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = #44404#47548#52404
  Font.Style = []
  FormStyle = fsStayOnTop
  OldCreateOrder = True
  Position = poScreenCenter
  OnClose = FormClose
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 470
    Height = 158
    Align = alClient
    BevelInner = bvLowered
    BevelWidth = 4
    Color = 14807551
    TabOrder = 0
    object Label1: TLabel
      Left = 8
      Top = 8
      Width = 454
      Height = 24
      Align = alTop
      Alignment = taCenter
      Caption = #51104#49884#47564' '#44592#45796#47140' '#51452#49901#49884#50836
      Font.Charset = HANGEUL_CHARSET
      Font.Color = 15175448
      Font.Height = -24
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      ParentShowHint = False
      ShowHint = False
      Layout = tlCenter
    end
    object Lbl_Message: TLabel
      Left = 8
      Top = 134
      Width = 454
      Height = 16
      Align = alBottom
      Alignment = taCenter
      Caption = #44592#52488#51221#48372#47484' '#49688#51665' '#51473' '#51077#45768#45796'...'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = 5855743
      Font.Height = -16
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Animate1: TAnimate
      Left = 8
      Top = 55
      Width = 453
      Height = 50
      AutoSize = False
      CommonAVI = aviCopyFiles
      ParentShowHint = False
      ShowHint = False
      StopFrame = 31
    end
  end
end
