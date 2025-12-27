object ConfirmForm: TConfirmForm
  Left = 412
  Top = 318
  BorderStyle = bsDialog
  Caption = #49892#54665
  ClientHeight = 109
  ClientWidth = 281
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = #44404#47548
  Font.Style = []
  OldCreateOrder = False
  Position = poMainFormCenter
  PixelsPerInch = 96
  TextHeight = 12
  object Label1: TLabel
    Left = 13
    Top = 16
    Width = 254
    Height = 46
    AutoSize = False
    Caption = #50612#46500' '#51089#50629#51012' '#50896#54616#49901#45768#44620'?'
    WordWrap = True
  end
  object ExecuteButton: TButton
    Left = 10
    Top = 71
    Width = 85
    Height = 25
    Caption = #50676#44592'(&O)'
    ModalResult = 1
    TabOrder = 0
  end
  object SaveButton: TButton
    Left = 97
    Top = 71
    Width = 85
    Height = 25
    Caption = #51200#51109'(&S)'
    ModalResult = 6
    TabOrder = 1
  end
  object CloseButton: TButton
    Left = 184
    Top = 71
    Width = 85
    Height = 25
    Caption = #52712#49548'(&C)'
    ModalResult = 2
    TabOrder = 2
  end
end
