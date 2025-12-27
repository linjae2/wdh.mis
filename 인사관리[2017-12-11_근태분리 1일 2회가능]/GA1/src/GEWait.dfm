object GEWaitFrm: TGEWaitFrm
  Left = 265
  Top = 161
  BorderStyle = bsDialog
  Caption = '처리 중...'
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
    Width = 301
    Height = 15
    Caption = '지금 해당 작업을 처리하고 있습니다.'
    Color = clLime
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clBlack
    Font.Height = -15
    Font.Name = '굴림체'
    Font.Style = [fsBold]
    ParentColor = False
    ParentFont = False
    Transparent = True
  end
  object Label2: TLabel
    Left = 126
    Top = 42
    Width = 216
    Height = 15
    Caption = '잠시만 기다려 주십시오...'
    Color = clLime
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clRed
    Font.Height = -15
    Font.Name = '굴림체'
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
    Active = False
    CommonAVI = aviFindComputer
    StopFrame = 8
  end
end
