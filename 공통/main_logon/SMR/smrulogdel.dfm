object SMRFMLOGDEL: TSMRFMLOGDEL
  Left = 432
  Top = 247
  BorderStyle = bsDialog
  Caption = 'SMRFMLOGDEL-'#47196#44536' '#44592#47197' '#49325#51228
  ClientHeight = 215
  ClientWidth = 392
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = #44404#47548
  Font.Style = []
  OldCreateOrder = False
  Position = poOwnerFormCenter
  OnClose = FormClose
  OnCreate = FormCreate
  OnShow = FormShow
  DesignSize = (
    392
    215)
  PixelsPerInch = 96
  TextHeight = 12
  object Label3: TLabel
    Left = 48
    Top = 72
    Width = 92
    Height = 12
    Caption = #49325#51228' '#44592#51456' '#51648#51221#51068
  end
  object Label4: TLabel
    Left = 19
    Top = 104
    Width = 212
    Height = 12
    Caption = #8251' '#50629#47924#49884#44036' '#51473#50640#45716' '#49325#51228#54616#51648' '#47560#49901#49884#50836'.'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clRed
    Font.Height = -12
    Font.Name = #44404#47548
    Font.Style = []
    ParentFont = False
  end
  object Label5: TLabel
    Left = 35
    Top = 120
    Width = 336
    Height = 12
    Caption = #45824#47049#51032' '#47196#44536#47484' '#49325#51228#54616#45716' '#44221#50864' '#50629#47924' '#54952#50984#51060' '#46504#50612#51656' '#49688' '#51080#49845#45768#45796'.'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clRed
    Font.Height = -12
    Font.Name = #44404#47548
    Font.Style = []
    ParentFont = False
  end
  object Label6: TLabel
    Left = 48
    Top = 152
    Width = 144
    Height = 12
    Caption = #44032#51109' '#50724#47000#46108' '#47196#44536#51032' '#51068#51088#45716
  end
  object Label7: TLabel
    Left = 199
    Top = 152
    Width = 70
    Height = 12
    Caption = '2005/02/01'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clBlue
    Font.Height = -12
    Font.Name = #44404#47548
    Font.Style = [fsBold]
    ParentFont = False
  end
  object Label8: TLabel
    Left = 276
    Top = 152
    Width = 40
    Height = 12
    Caption = #51077#45768#45796'.'
  end
  object DateTimePicker1: TDateTimePicker
    Left = 152
    Top = 68
    Width = 159
    Height = 20
    Date = 38407.442336678240000000
    Time = 38407.442336678240000000
    DateFormat = dfLong
    ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
    TabOrder = 0
  end
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 392
    Height = 41
    Align = alTop
    BevelOuter = bvNone
    Color = clWhite
    TabOrder = 1
    object Label2: TLabel
      Left = 15
      Top = 4
      Width = 88
      Height = 12
      Caption = #47196#44536' '#44592#47197' '#49325#51228
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -12
      Font.Name = #44404#47548
      Font.Style = [fsBold]
      ParentFont = False
    end
    object Label1: TLabel
      Left = 34
      Top = 23
      Width = 280
      Height = 12
      Caption = #51648#51221#51068' '#51060#51204' '#51068#51088#47196' '#44592#47197#46108' '#47784#46304' '#47196#44536#47484' '#49325#51228#54633#45768#45796'.'
    end
  end
  object ButtonDELETE: TButton
    Left = 201
    Top = 186
    Width = 110
    Height = 25
    Anchors = [akRight, akBottom]
    Caption = #49325#51228' '#49849#51064'(&D)'
    TabOrder = 2
    OnClick = ButtonDELETEClick
  end
  object ButtonCANCEL: TButton
    Left = 313
    Top = 186
    Width = 75
    Height = 25
    Anchors = [akRight, akBottom]
    Cancel = True
    Caption = #45803#44592'(&C)'
    TabOrder = 3
    OnClick = ButtonCANCELClick
  end
end
