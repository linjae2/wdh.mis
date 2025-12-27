object frmLock: TfrmLock
  Left = 319
  Top = 295
  ActiveControl = edPwd
  AlphaBlend = True
  AlphaBlendValue = 100
  BorderIcons = []
  BorderStyle = bsNone
  ClientHeight = 613
  ClientWidth = 862
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = #44404#47548#52404
  Font.Style = []
  FormStyle = fsStayOnTop
  KeyPreview = True
  OldCreateOrder = False
  Position = poDefault
  WindowState = wsMaximized
  OnClose = FormClose
  OnCloseQuery = FormCloseQuery
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  PixelsPerInch = 96
  TextHeight = 12
  object Bevel: TBevel
    Left = 188
    Top = 167
    Width = 328
    Height = 90
  end
  object Label1: TLabel
    Left = 235
    Top = 191
    Width = 236
    Height = 12
    Caption = #51116#47924#54924#44228' '#49884#49828#53596#51008' '#54788#51116' '#51104#44200#51080#49845#45768#45796'.'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clRed
    Font.Height = -12
    Font.Name = #44404#47548#52404
    Font.Style = [fsBold]
    ParentFont = False
    Transparent = True
  end
  object sb_Login: TSpeedButton
    Left = 372
    Top = 212
    Width = 84
    Height = 24
    Caption = #54644#51228
    Flat = True
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clGreen
    Font.Height = -12
    Font.Name = #44404#47548#52404
    Font.Style = []
    ParentFont = False
    OnClick = sb_LoginClick
  end
  object edPwd: TEdit
    Left = 242
    Top = 214
    Width = 121
    Height = 18
    Color = 14674687
    Ctl3D = False
    ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
    ParentCtl3D = False
    PasswordChar = '*'
    TabOrder = 0
    OnKeyDown = edPwdKeyDown
  end
  object Timer1: TTimer
    OnTimer = Timer1Timer
    Left = 239
    Top = 110
  end
end
