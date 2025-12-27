object Form2: TForm2
  Left = 432
  Top = 99
  Width = 1305
  Height = 675
  Caption = 'Form2'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object Button1: TButton
    Left = 584
    Top = 56
    Width = 75
    Height = 25
    Caption = 'Button1'
    TabOrder = 0
    OnClick = Button1Click
  end
  object SMTP111: TIdSMTP
    MaxLineAction = maException
    ReadTimeout = 0
    RecvBufferSize = 8192
    Host = '172.16.90.154'
    Port = 25
    AuthenticationType = atNone
    Password = 'rkdhsdkdl@~!'
    Username = 'Administrator'
    Left = 256
    Top = 231
  end
  object IdSMTP: TIdSMTP
    MaxLineAction = maException
    ReadTimeout = 0
    Port = 25
    AuthenticationType = atNone
    Left = 80
    Top = 80
  end
  object IdMessage: TIdMessage
    AttachmentEncoding = 'MIME'
    BccList = <>
    CCList = <>
    Encoding = meMIME
    Recipients = <>
    ReplyTo = <>
    Left = 640
    Top = 320
  end
end
