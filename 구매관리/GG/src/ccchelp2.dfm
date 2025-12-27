object CCHELPS2: TCCHELPS2
  Left = 125
  Top = 155
  BorderStyle = bsSingle
  Caption = 'CCHELPS2 업무화면 설명서'
  ClientHeight = 460
  ClientWidth = 771
  Color = clBtnFace
  Font.Charset = HANGEUL_CHARSET
  Font.Color = clWindowText
  Font.Height = -15
  Font.Name = '굴림체'
  Font.Style = []
  Menu = MainMenu1
  OldCreateOrder = True
  Position = poScreenCenter
  Scaled = False
  OnClose = FormClose
  OnDestroy = FormDestroy
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 15
  object Panel2: TPanel
    Left = 0
    Top = 0
    Width = 771
    Height = 437
    Align = alClient
    TabOrder = 0
    object ried_help: TRichEdit
      Left = 1
      Top = 1
      Width = 769
      Height = 435
      Align = alClient
      ImeName = '한국어(한글)'
      ScrollBars = ssBoth
      TabOrder = 0
    end
    object ed_formid: TEdit
      Left = 10
      Top = 6
      Width = 80
      Height = 23
      TabStop = False
      Color = clBtnFace
      ImeName = '한국어(한글)'
      ReadOnly = True
      TabOrder = 1
      Visible = False
      OnEnter = ed_formidEnter
    end
    object ed_formname: TEdit
      Left = 90
      Top = 6
      Width = 80
      Height = 23
      Color = clBtnFace
      ImeName = '한국어(한글)'
      TabOrder = 2
      Visible = False
    end
  end
  object stb_msg: TStatusBar
    Left = 0
    Top = 437
    Width = 771
    Height = 23
    Panels = <>
    SimplePanel = True
    SizeGrip = False
  end
  object MainMenu1: TMainMenu
    Left = 171
    Top = 4
    object N1: TMenuItem
      Caption = '설명서화일'
      object N2: TMenuItem
        Caption = '내용출력'
        ShortCut = 16464
        OnClick = N2Click
      end
      object N3: TMenuItem
        Caption = '내용저장'
        ShortCut = 16467
        OnClick = N3Click
      end
      object N5: TMenuItem
        Caption = '종  료'
        ShortCut = 32883
        OnClick = N5Click
      end
    end
  end
end
