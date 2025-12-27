object ProgressDlg: TProgressDlg
  Left = 245
  Top = 108
  BorderStyle = bsToolWindow
  Caption = 'Progress'
  ClientHeight = 187
  ClientWidth = 322
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = #44404#47548#52404
  Font.Style = []
  FormStyle = fsStayOnTop
  OldCreateOrder = True
  Position = poScreenCenter
  PixelsPerInch = 96
  TextHeight = 12
  object Bevel1: TBevel
    Left = 8
    Top = 9
    Width = 294
    Height = 127
    Shape = bsFrame
  end
  object Label1: TLabel
    Left = 35
    Top = 26
    Width = 96
    Height = 12
    Caption = 'Formatting file:'
  end
  object FileLabel: TLabel
    Left = 35
    Top = 56
    Width = 6
    Height = 12
  end
  object CancelBtn: TButton
    Left = 110
    Top = 145
    Width = 100
    Height = 35
    Cancel = True
    Caption = 'Cancel'
    TabOrder = 0
    OnClick = CancelBtnClick
  end
  object ProgressBar1: TProgressBar
    Left = 34
    Top = 95
    Width = 248
    Height = 11
    Smooth = True
    TabOrder = 1
  end
end
