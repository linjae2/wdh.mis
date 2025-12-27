object WVRFM1002: TWVRFM1002
  Left = 454
  Top = 337
  ActiveControl = EditPassword
  BorderStyle = bsDialog
  Caption = 'WVRFM1002-'#48708#48128#48264#54840' '#48320#44221
  ClientHeight = 201
  ClientWidth = 401
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = #44404#47548
  Font.Style = []
  OldCreateOrder = False
  Position = poMainFormCenter
  DesignSize = (
    401
    201)
  PixelsPerInch = 96
  TextHeight = 12
  object Label3: TLabel
    Left = 47
    Top = 67
    Width = 76
    Height = 12
    Alignment = taRightJustify
    Caption = #54788#51116' '#48708#48128#48264#54840
  end
  object Label4: TLabel
    Left = 59
    Top = 105
    Width = 64
    Height = 12
    Alignment = taRightJustify
    Caption = #49352' '#48708#48128#48264#54840
  end
  object Label5: TLabel
    Left = 99
    Top = 131
    Width = 24
    Height = 12
    Alignment = taRightJustify
    Caption = #54869#51064
  end
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 401
    Height = 51
    Align = alTop
    Color = clWhite
    TabOrder = 0
    object Label1: TLabel
      Left = 7
      Top = 5
      Width = 98
      Height = 13
      Caption = #48708#48128#48264#54840' '#48320#44221
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label2: TLabel
      Left = 26
      Top = 28
      Width = 364
      Height = 12
      Caption = #54788#51116' '#49324#50857#51473#51064' '#48708#48128#48264#54840#47484' '#51077#47141#54616#49884#44256' '#49352' '#48708#48128#48264#54840#47484' '#51077#47141#54616#49901#49884#50836'.'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = []
      ParentFont = False
    end
  end
  object ButtonOk: TButton
    Left = 241
    Top = 169
    Width = 75
    Height = 25
    Anchors = [akRight, akBottom]
    Caption = #54869#51064'(&O)'
    Default = True
    Enabled = False
    TabOrder = 1
    OnClick = ButtonOkClick
  end
  object ButtonCancel: TButton
    Left = 319
    Top = 169
    Width = 75
    Height = 25
    Anchors = [akRight, akBottom]
    Cancel = True
    Caption = #52712#49548'(&C)'
    TabOrder = 2
    Visible = False
    OnClick = ButtonCancelClick
  end
  object EditPassword: TEdit
    Left = 127
    Top = 63
    Width = 193
    Height = 20
    ImeName = 'Microsoft IME 2003'
    MaxLength = 7
    PasswordChar = #7
    TabOrder = 3
    OnChange = EditPasswordChange
  end
  object EditNewPassword: TEdit
    Left = 127
    Top = 101
    Width = 193
    Height = 20
    ImeName = 'Microsoft IME 2003'
    MaxLength = 7
    PasswordChar = #7
    TabOrder = 4
    OnChange = EditPasswordChange
    OnExit = EditNewPasswordExit
  end
  object EditConfirmPassword: TEdit
    Left = 127
    Top = 127
    Width = 193
    Height = 20
    ImeName = 'Microsoft IME 2003'
    MaxLength = 7
    PasswordChar = #7
    TabOrder = 5
    OnChange = EditPasswordChange
  end
end
