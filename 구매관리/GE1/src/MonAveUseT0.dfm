object MonAveUseS0: TMonAveUseS0
  Left = 250
  Top = 239
  BorderStyle = bsSingle
  Caption = 'MonAveUse-'#50900#54217#44512#49324#50857#47049'/'#51201#51221#51116#44256#47049'/'#50504#51204#51116#44256#47049' '#44228#49328
  ClientHeight = 199
  ClientWidth = 400
  Color = clBtnFace
  Font.Charset = HANGEUL_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = #44404#47548#52404
  Font.Style = []
  FormStyle = fsMDIChild
  OldCreateOrder = False
  Position = poDesktopCenter
  Visible = True
  OnClose = FormClose
  OnCreate = FormCreate
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object SpeedButton1: TSpeedButton
    Left = 12
    Top = 142
    Width = 183
    Height = 45
    Caption = ' '#44228' '#49328
    Flat = True
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clBlue
    Font.Height = -13
    Font.Name = #44404#47548#52404
    Font.Style = []
    Glyph.Data = {
      76010000424D7601000000000000760000002800000020000000100000000100
      04000000000000010000120B0000120B00001000000000000000000000000000
      800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
      FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00500000000055
      555557777777775F55550FFFFFFFFF0555557F5555555F7FFF5F0FEEEEEE0000
      05007F555555777775770FFFFFF0BFBFB00E7F5F5557FFF557770F0EEEE000FB
      FB0E7F75FF57775555770FF00F0FBFBFBF0E7F57757FFFF555770FE0B00000FB
      FB0E7F575777775555770FFF0FBFBFBFBF0E7F5575FFFFFFF5770FEEE0000000
      FB0E7F555777777755770FFFFF0B00BFB0007F55557577FFF7770FEEEEE0B000
      05557F555557577775550FFFFFFF0B0555557FF5F5F57575F55500F0F0F0F0B0
      555577F7F7F7F7F75F5550707070700B055557F7F7F7F7757FF5507070707050
      9055575757575757775505050505055505557575757575557555}
    NumGlyphs = 2
    ParentFont = False
    OnClick = SpeedButton1Click
  end
  object SpeedButton2: TSpeedButton
    Left = 202
    Top = 142
    Width = 183
    Height = 45
    Caption = #51333' '#47308
    Flat = True
    Glyph.Data = {
      76010000424D7601000000000000760000002800000020000000100000000100
      04000000000000010000120B0000120B00001000000000000000000000000000
      800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
      FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00330000000000
      03333377777777777F333301111111110333337F333333337F33330111111111
      0333337F333333337F333301111111110333337F333333337F33330111111111
      0333337F333333337F333301111111110333337F333333337F33330111111111
      0333337F3333333F7F333301111111B10333337F333333737F33330111111111
      0333337F333333337F333301111111110333337F33FFFFF37F3333011EEEEE11
      0333337F377777F37F3333011EEEEE110333337F37FFF7F37F3333011EEEEE11
      0333337F377777337F333301111111110333337F333333337F33330111111111
      0333337FFFFFFFFF7F3333000000000003333377777777777333}
    NumGlyphs = 2
    OnClick = SpeedButton2Click
  end
  object Label3: TLabel
    Left = 21
    Top = 93
    Width = 301
    Height = 13
    Caption = '('#44592#51456#51068#51088' '#51060#51204' '#45824#49345#44592#44036#46041#50504#51032' '#50900#54217#44512#49324#50857#47049','
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clBlue
    Font.Height = -13
    Font.Name = #44404#47548#52404
    Font.Style = []
    ParentFont = False
  end
  object Label4: TLabel
    Left = 147
    Top = 111
    Width = 203
    Height = 13
    Caption = #51201#51221#51116#44256#47049', '#50504#51204#51116#44256#47049#51012#44228#49328')'
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clBlue
    Font.Height = -13
    Font.Name = #44404#47548#52404
    Font.Style = []
    ParentFont = False
  end
  object Panel1: TPanel
    Left = 20
    Top = 8
    Width = 141
    Height = 32
    BevelInner = bvLowered
    TabOrder = 0
    object Label1: TLabel
      Left = 6
      Top = 8
      Width = 35
      Height = 13
      Caption = #48512' '#49436
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object combx_MgtDept: TComboBox
      Left = 54
      Top = 5
      Width = 78
      Height = 21
      ImeName = #54620#44397#50612'('#54620#44544')'
      ItemHeight = 13
      TabOrder = 0
    end
  end
  object Panel2: TPanel
    Left = 193
    Top = 8
    Width = 185
    Height = 32
    BevelInner = bvLowered
    TabOrder = 1
    object Label2: TLabel
      Left = 9
      Top = 8
      Width = 56
      Height = 13
      Caption = #44592#51456#51068#51088
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object dtp_Dte: TDateTimePicker
      Left = 81
      Top = 5
      Width = 97
      Height = 21
      Date = 36368.406509027780000000
      Time = 36368.406509027780000000
      Enabled = False
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 0
    end
  end
  object rgKBN: TRadioGroup
    Left = 20
    Top = 50
    Width = 359
    Height = 35
    BiDiMode = bdLeftToRight
    Caption = #45824#49345#44592#44036
    Columns = 2
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clBlack
    Font.Height = -13
    Font.Name = #44404#47548#52404
    Font.Style = []
    ItemIndex = 0
    Items.Strings = (
      ' 3 '#44060#50900
      '12 '#44060#50900'(1'#45380')')
    ParentBiDiMode = False
    ParentFont = False
    TabOrder = 2
  end
end
