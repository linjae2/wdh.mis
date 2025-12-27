object DelExpertDlg: TDelExpertDlg
  Left = 253
  Top = 187
  Width = 444
  Height = 306
  ActiveControl = CurrentBtn
  Caption = 'Delphi Formatter'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = #44404#47548#52404
  Font.Style = []
  OldCreateOrder = True
  Position = poScreenCenter
  OnActivate = FormActivate
  OnClose = FormClose
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  OnShow = FormShow
  DesignSize = (
    436
    279)
  PixelsPerInch = 96
  TextHeight = 12
  object Label1: TLabel
    Left = 31
    Top = 25
    Width = 132
    Height = 12
    Caption = 'Source code formatter.'
  end
  object Label2: TLabel
    Left = 31
    Top = 53
    Width = 132
    Height = 12
    Caption = 'Author: Egbert van Nes'
  end
  object Label3: TLabel
    Left = 31
    Top = 80
    Width = 78
    Height = 12
    Caption = 'Version 2.4.2'
  end
  object Label4: TLabel
    Left = 31
    Top = 106
    Width = 107
    Height = 13
    Cursor = crHandPoint
    Hint = 'http://www.dow.wau.nl/aew/delforexp.html'
    Caption = 'Home page DelForExp'
    Color = clBtnFace
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clBlue
    Font.Height = -12
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsUnderline]
    ParentColor = False
    ParentFont = False
    ParentShowHint = False
    ShowHint = True
    OnClick = Label4Click
  end
  object CurrentBtn: TButton
    Left = 310
    Top = 41
    Width = 112
    Height = 35
    Hint = 'Reformat the current file'
    Anchors = [akTop, akRight]
    Caption = '&Current File'
    ModalResult = 1
    ParentShowHint = False
    ShowHint = True
    TabOrder = 0
    OnClick = CurrentBtnClick
  end
  object WholeProjBtn: TButton
    Left = 310
    Top = 117
    Width = 113
    Height = 35
    Hint = 'Format all units of project'
    Anchors = [akTop, akRight]
    Caption = '&Whole Project'
    ModalResult = 1
    ParentShowHint = False
    ShowHint = True
    TabOrder = 2
    OnClick = WholeProjBtnClick
  end
  object OptionsButton: TButton
    Left = 310
    Top = 155
    Width = 113
    Height = 35
    Hint = 'Customize rules'
    Anchors = [akTop, akRight]
    Caption = '&Options'
    ParentShowHint = False
    ShowHint = True
    TabOrder = 3
    OnClick = OptionsButtonClick
  end
  object CancelBtn: TButton
    Left = 310
    Top = 193
    Width = 112
    Height = 35
    Anchors = [akTop, akRight]
    Cancel = True
    Caption = 'C&lose'
    ModalResult = 2
    ParentShowHint = False
    ShowHint = False
    TabOrder = 4
  end
  object HelpBtn: TButton
    Left = 310
    Top = 231
    Width = 112
    Height = 35
    Anchors = [akTop, akRight]
    Caption = '&Help'
    TabOrder = 5
    OnClick = HelpBtnClick
  end
  object AllButton: TButton
    Left = 310
    Top = 79
    Width = 112
    Height = 35
    Hint = 'Reformat all open units of project'
    Anchors = [akTop, akRight]
    Caption = '&All Open Files'
    ModalResult = 1
    ParentShowHint = False
    ShowHint = True
    TabOrder = 1
    OnClick = AllButtonClick
  end
  object LoadCftBtn: TButton
    Left = 149
    Top = 191
    Width = 112
    Height = 35
    Anchors = [akTop, akRight]
    Caption = 'Load Config'
    ModalResult = 2
    ParentShowHint = False
    ShowHint = False
    TabOrder = 6
    OnClick = LoadCftBtnClick
  end
  object SaveCftBtn: TButton
    Left = 150
    Top = 229
    Width = 112
    Height = 35
    Anchors = [akTop, akRight]
    Caption = 'Save Config'
    ModalResult = 2
    ParentShowHint = False
    ShowHint = False
    TabOrder = 7
    OnClick = SaveCftBtnClick
  end
  object OpenDialog1: TOpenDialog
    DefaultExt = '*.cfg'
    Filter = 'Config File|*.cfg'
    Title = 'Load Config'
    Left = 20
    Top = 130
  end
  object SaveDialog1: TSaveDialog
    DefaultExt = '*.cfg'
    Filter = 'Config File|*.cfg'
    Title = 'Save Config'
    Left = 61
    Top = 131
  end
end
