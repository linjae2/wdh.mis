object MsgForm: TMsgForm
  Left = 449
  Top = 403
  BorderStyle = bsNone
  Caption = 'MsgForm'
  ClientHeight = 45
  ClientWidth = 352
  Color = clSkyBlue
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = #44404#47548
  Font.Style = []
  FormStyle = fsStayOnTop
  OldCreateOrder = False
  OnClose = FormClose
  OnCreate = FormCreate
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 12
  object Panel2: TPanel
    Left = 0
    Top = 0
    Width = 352
    Height = 45
    Align = alClient
    Color = clMoneyGreen
    ParentBackground = False
    TabOrder = 0
    object Panel3: TPanel
      Left = 1
      Top = 1
      Width = 350
      Height = 14
      Align = alTop
      BevelOuter = bvNone
      Color = clMoneyGreen
      ParentBackground = False
      TabOrder = 0
      DesignSize = (
        350
        14)
      object Label1: TLabel
        Left = 6
        Top = 3
        Width = 54
        Height = 12
        Caption = 'OCS '#47700#51068
      end
      object SpeedButtonCLOSE: TSpeedButton
        Left = 330
        Top = 2
        Width = 15
        Height = 11
        Cursor = crHandPoint
        Anchors = [akTop, akRight]
        Flat = True
        Glyph.Data = {
          DE010000424DDE01000000000000760000002800000024000000120000000100
          0400000000006801000000000000000000001000000000000000000000000000
          80000080000000808000800000008000800080800000C0C0C000808080000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
          333333333333333333333333000033338833333333333333333F333333333333
          0000333911833333983333333388F333333F3333000033391118333911833333
          38F38F333F88F33300003339111183911118333338F338F3F8338F3300003333
          911118111118333338F3338F833338F3000033333911111111833333338F3338
          3333F8330000333333911111183333333338F333333F83330000333333311111
          8333333333338F3333383333000033333339111183333333333338F333833333
          00003333339111118333333333333833338F3333000033333911181118333333
          33338333338F333300003333911183911183333333383338F338F33300003333
          9118333911183333338F33838F338F33000033333913333391113333338FF833
          38F338F300003333333333333919333333388333338FFF830000333333333333
          3333333333333333333888330000333333333333333333333333333333333333
          0000}
        NumGlyphs = 2
        OnClick = SpeedButtonCLOSEClick
      end
    end
    object Panel4: TPanel
      Left = 1
      Top = 15
      Width = 350
      Height = 29
      Align = alClient
      BevelOuter = bvNone
      Color = clMoneyGreen
      ParentBackground = False
      TabOrder = 1
      DesignSize = (
        350
        29)
      object Panel1: TPanel
        Left = 3
        Top = 1
        Width = 344
        Height = 26
        Anchors = [akLeft, akTop, akRight, akBottom]
        BevelOuter = bvLowered
        Color = 12123386
        ParentBackground = False
        TabOrder = 0
        OnClick = MsgLabelClick
        DesignSize = (
          344
          26)
        object MsgLabel: TLabel
          Left = 5
          Top = 7
          Width = 332
          Height = 12
          Cursor = crHandPoint
          Anchors = [akLeft, akTop, akRight, akBottom]
          AutoSize = False
          Caption = '1'#44060#51032' '#49352' '#47700#51068#51060' '#51080#49845#45768#45796'.'
          Color = clSkyBlue
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = #44404#47548
          Font.Style = []
          ParentColor = False
          ParentFont = False
          Transparent = True
          OnClick = MsgLabelClick
        end
      end
    end
  end
  object CloseTimer: TTimer
    Enabled = False
    Interval = 3000
    OnTimer = CloseTimerTimer
    Left = 104
  end
  object ShowTimer: TTimer
    Enabled = False
    Interval = 15
    OnTimer = ShowTimerTimer
    Left = 72
  end
end
