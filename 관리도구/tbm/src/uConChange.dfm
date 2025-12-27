object fConChange: TfConChange
  Left = 375
  Top = 328
  BorderStyle = bsToolWindow
  Caption = #50672#44208#51221#48372
  ClientHeight = 231
  ClientWidth = 409
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = #44404#47548#52404
  Font.Style = []
  KeyPreview = True
  OldCreateOrder = False
  Position = poScreenCenter
  OnKeyDown = FormKeyDown
  PixelsPerInch = 96
  TextHeight = 12
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 409
    Height = 231
    Align = alClient
    BevelInner = bvLowered
    BevelOuter = bvNone
    BorderWidth = 8
    TabOrder = 0
    object Label1: TLabel
      Left = 58
      Top = 101
      Width = 59
      Height = 12
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'DB'
    end
    object Label2: TLabel
      Left = 58
      Top = 124
      Width = 59
      Height = 12
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'User'
    end
    object Label3: TLabel
      Left = 58
      Top = 147
      Width = 59
      Height = 12
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Password'
    end
    object Label4: TLabel
      Left = 58
      Top = 78
      Width = 59
      Height = 12
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Server'
    end
    object Label5: TLabel
      Left = 253
      Top = 80
      Width = 24
      Height = 12
      Caption = 'Port'
    end
    object sbOk: TSpeedButton
      Left = 85
      Top = 175
      Width = 100
      Height = 35
      Caption = 'Ok'
      OnClick = sbOkClick
    end
    object sbCancel: TSpeedButton
      Left = 197
      Top = 175
      Width = 100
      Height = 35
      Caption = 'Cancel'
      OnClick = sbCancelClick
    end
    object Label6: TLabel
      Left = 58
      Top = 45
      Width = 59
      Height = 12
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Alias'
    end
    object e_server: TEdit
      Left = 124
      Top = 74
      Width = 121
      Height = 20
      ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
      TabOrder = 1
    end
    object e_port: TEdit
      Left = 288
      Top = 74
      Width = 47
      Height = 20
      ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
      TabOrder = 2
    end
    object e_db: TEdit
      Left = 124
      Top = 97
      Width = 121
      Height = 20
      ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
      TabOrder = 3
    end
    object e_user: TEdit
      Left = 124
      Top = 120
      Width = 121
      Height = 20
      ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
      TabOrder = 4
    end
    object e_password: TEdit
      Left = 124
      Top = 143
      Width = 121
      Height = 20
      ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
      PasswordChar = '*'
      TabOrder = 5
    end
    object e_Alias: TEdit
      Left = 124
      Top = 41
      Width = 121
      Height = 20
      ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
      TabOrder = 0
    end
  end
end
