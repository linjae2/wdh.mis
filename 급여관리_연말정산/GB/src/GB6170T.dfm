object GB6170S: TGB6170S
  Left = 310
  Top = 199
  BorderStyle = bsSingle
  Caption = 'GB6170S-'#51204#44277#51032' '#53748#51649#51088' '#51068#44292' '#51077#47141
  ClientHeight = 560
  ClientWidth = 714
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  FormStyle = fsMDIChild
  KeyPreview = True
  OldCreateOrder = False
  Position = poScreenCenter
  Visible = True
  OnClose = FormClose
  OnKeyDown = FormKeyDown
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object grbx_Basic: TGroupBox
    Left = 0
    Top = 41
    Width = 714
    Height = 41
    Align = alTop
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = #44404#47548#52404
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 1
    object Label9: TLabel
      Left = 18
      Top = 16
      Width = 56
      Height = 13
      Caption = #53748' '#51649' '#51068
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object Label16: TLabel
      Left = 222
      Top = 16
      Width = 56
      Height = 13
      Caption = #53748#51649#49324#50976
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
    end
    object dbed_Ret_Rsn: TDBEdit
      Left = 288
      Top = 12
      Width = 397
      Height = 21
      TabStop = False
      Color = clTeal
      DataField = 'RET_RSN'
      DataSource = DS1
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clAqua
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeMode = imSHanguel
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      ReadOnly = True
      TabOrder = 0
    end
    object DBEdit1: TDBEdit
      Left = 84
      Top = 12
      Width = 85
      Height = 21
      TabStop = False
      Color = 8421440
      DataField = 'RET_DT'
      DataSource = DS1
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clAqua
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = []
      ImeName = #54620#44397#50612'('#54620#44544')'
      ParentFont = False
      ReadOnly = True
      TabOrder = 1
    end
  end
  object Panel5: TPanel
    Left = 0
    Top = 0
    Width = 714
    Height = 41
    Align = alTop
    BevelInner = bvLowered
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = #44404#47548#52404
    Font.Style = []
    ParentFont = False
    TabOrder = 0
    object Label2: TLabel
      Left = 232
      Top = 13
      Width = 91
      Height = 13
      Caption = #45824#54364' '#44060#51064#48264#54840
    end
    object Label38: TLabel
      Left = 32
      Top = 13
      Width = 56
      Height = 13
      Caption = #51089#50629#51068#51088
    end
    object bbt_Query: TBitBtn
      Left = 424
      Top = 5
      Width = 82
      Height = 30
      Caption = #51312#54924'(&F)'
      TabOrder = 2
      OnClick = bbt_QueryClick
      Glyph.Data = {
        76010000424D7601000000000000760000002800000020000000100000000100
        04000000000000010000120B0000120B00001000000000000000000000000000
        800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333300000000
        0000333377777777777733330FFFFFFFFFF033337F3FFF3F3FF733330F000F0F
        00F033337F777373773733330FFFFFFFFFF033337F3FF3FF3FF733330F00F00F
        00F033337F773773773733330FFFFFFFFFF033337FF3333FF3F7333300FFFF00
        F0F03333773FF377F7373330FB00F0F0FFF0333733773737F3F7330FB0BF0FB0
        F0F0337337337337373730FBFBF0FB0FFFF037F333373373333730BFBF0FB0FF
        FFF037F3337337333FF700FBFBFB0FFF000077F333337FF37777E0BFBFB000FF
        0FF077FF3337773F7F37EE0BFB0BFB0F0F03777FF3733F737F73EEE0BFBF00FF
        00337777FFFF77FF7733EEEE0000000003337777777777777333}
      NumGlyphs = 2
    end
    object dtp_DT: TDateTimePicker
      Left = 96
      Top = 10
      Width = 97
      Height = 21
      Date = 36416.659805787040000000
      Time = 36416.659805787040000000
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 0
    end
    object ed_ID: TEdit
      Left = 336
      Top = 10
      Width = 49
      Height = 21
      ImeName = #54620#44397#50612'('#54620#44544')'
      MaxLength = 5
      TabOrder = 1
      OnChange = ed_IDChange
      OnKeyDown = ed_IDKeyDown
    end
    object bbt_Close: TBitBtn
      Left = 617
      Top = 5
      Width = 82
      Height = 30
      Caption = #51333#47308'(&X)'
      TabOrder = 4
      OnClick = bbt_CloseClick
      Glyph.Data = {
        6E040000424D6E04000000000000360000002800000013000000120000000100
        18000000000038040000CE0E0000D80E00000000000000000000BFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFBF
        BFBFFFFFFFBFBFBFFFFFFFFFFFFFBFBFBFFFFFFF000000000000FFFFFFBFBFBF
        FFFFFFBFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBFFFFFFFBFBFBFFFFFFFFFFF
        FFBFBFBFFFFFFFBFBFBFFFFFFFFFFFFF000000FFFF00000000FFFFFFFFFFFFBF
        BFBFBFBFBFBFBFBFBFBFBF000000BFBFBFFFFFFFBFBFBFFFFFFFBFBFBFFFFFFF
        FFFFFFBFBFBFFFFFFFBFBFBF000000FFFF007F7F00000000BFBFBFFFFFFFFFFF
        FFBFBFBFBFBFBF000000BFBFBF000000000000000000000000000000000000FF
        FFFFFFFFFFBFBFBF000000FFFF007F7F007F7F00000000000000000000BFBFBF
        BFBFBF000000BFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBFBF
        BFFFFFFF000000FFFF007F7F007F7F00000000BFBFBFFFFFFFBFBFBFBFBFBF00
        0000BFBFBFFFFFFFFFFFFFFFFFFFFFFFFF000000BFBFBF7F7F7F7F7F7F7F7F7F
        000000FFFF007F7F007F7F00000000BFBFBFFFFFFFBFBFBFBFBFBF000000BFBF
        BFFFFFFFFFFFFFFFFFFFFFFFFF0000000000007F7F7F7F7F7F7F7F7F000000FF
        FF007F7F007F7F00000000BFBFBFFFFFFFBFBFBFBFBFBF000000BFBFBFFFFFFF
        FFFFFFBFBFBFBFBFBF0000007F7F000000007F7F7F7F7F7F000000FFFF007F7F
        7F7F7F00000000BFBFBFFFFFFFBFBFBFBFBFBF000000BFBFBFFFFFFF00000000
        0000000000000000FFFF007F7F000000007F7F7F000000FFFF000000007F7F00
        000000BFBFBFFFFFFFBFBFBFBFBFBF000000BFBFBF000000FFFF00FFFF00FFFF
        00FFFF00FFFF00FFFF007F7F00000000000000FFFF007F7F007F7F00000000BF
        BFBFFFFFFFBFBFBFBFBFBF000000BFBFBF000000FFFF00FFFF00FFFF00FFFF00
        FFFF00FFFF007F7F007F7F7F000000FFFF007F7F007F7F00000000BFBFBFFFFF
        FFBFBFBFBFBFBF000000BFBFBFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFF007F
        7F007F7F7F7F7F7F000000FFFF007F7F007F7F00000000BFBFBFFFFFFFBFBFBF
        BFBFBF000000BFBFBFFFFFFFFFFFFFFFFFFFFFFFFF0000007F7F007F7F7F7F7F
        7F7F7F7F000000FFFF007F7F007F7F00000000BFBFBFFFFFFFBFBFBFBFBFBF00
        0000BFBFBFFFFFFFFFFFFFFFFFFFFFFFFF000000FFFFFF7F7F7F7F7F7F7F7F7F
        7F7F7F000000FFFF007F7F00000000BFBFBFFFFFFFBFBFBFBFBFBF000000BFBF
        BFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF7F7F7F7F7F7F7F7F7F7F7F7F7F
        7F7F000000FFFF00000000BFBFBFFFFFFFBFBFBFBFBFBF000000BFBFBFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF0000000000000000000000000000000000
        00000000000000FFFFFFFFFFFFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000}
    end
    object bbt_Clear: TBitBtn
      Left = 520
      Top = 5
      Width = 82
      Height = 30
      Caption = '&Clear'
      TabOrder = 3
      OnClick = bbt_ClearClick
      Glyph.Data = {
        6E040000424D6E04000000000000360000002800000013000000120000000100
        18000000000038040000CE0E0000C40E00000000000000000000BFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBF7F
        7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F
        7F7F7FBFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000BF
        BFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000BFBFBFBFBF
        BFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000BFBFBFBFBFBFBFBFBF
        BFBFBF000000BFBFBFBFBFBFBFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000BFBFBFBFBFBFBFBFBFBFBFBF00
        0000BFBFBFBFBFBFBFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFF000000BFBFBFBFBFBFBFBFBFBFBFBF000000BFBF
        BFBFBFBFBFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFF000000BFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBF
        BFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFF000000BFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        000000BFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000BF
        BFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000BFBFBFBFBF
        BFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000BFBFBFBFBFBFBFBFBF
        BFBFBF000000BFBFBFBFBFBFBFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000BFBFBFBFBFBFBFBFBFBFBFBF00
        0000BFBFBFBFBFBFBFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFF000000FFFFFF7F7F7FBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000BFBF
        BFBFBFBFBFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF00
        00007F7F7FBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBF
        BFBFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000BFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000BFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
        BFBFBFBFBFBFBFBFBFBFBFBFBFBFBF000000}
    end
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 541
    Width = 714
    Height = 19
    Panels = <>
  end
  object GroupBox1: TGroupBox
    Left = 0
    Top = 82
    Width = 714
    Height = 459
    Align = alClient
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = #44404#47548#52404
    Font.Style = []
    ParentFont = False
    TabOrder = 2
    object Panel3: TPanel
      Left = 245
      Top = 15
      Width = 467
      Height = 442
      Align = alRight
      BevelInner = bvLowered
      Caption = 'Panel3'
      TabOrder = 0
      object Label1: TLabel
        Left = 666
        Top = 34
        Width = 17
        Height = 15
        Caption = #47749
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -15
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
      end
      object lb_Cnt: TLabel
        Left = 618
        Top = 33
        Width = 43
        Height = 17
        Alignment = taRightJustify
        AutoSize = False
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentColor = False
        ParentFont = False
        Layout = tlCenter
      end
      object DBGrid1: TDBGrid
        Left = 2
        Top = 48
        Width = 463
        Height = 392
        TabStop = False
        Align = alBottom
        Color = clSilver
        DataSource = DS_ID
        FixedColor = clTeal
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlue
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgRowSelect]
        ParentFont = False
        ParentShowHint = False
        ReadOnly = True
        ShowHint = False
        TabOrder = 1
        TitleFont.Charset = HANGEUL_CHARSET
        TitleFont.Color = clAqua
        TitleFont.Height = -13
        TitleFont.Name = #44404#47548#52404
        TitleFont.Style = []
        Columns = <
          item
            Alignment = taCenter
            Expanded = False
            FieldName = 'ID'
            Title.Alignment = taCenter
            Title.Caption = #44060#51064#48264#54840
            Width = 60
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'NM'
            Title.Alignment = taCenter
            Title.Caption = #49457'  '#47749
            Width = 60
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'Lu_JikJong'
            Title.Alignment = taCenter
            Title.Caption = #51649'  '#51333
            Width = 120
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'Lu_CostUntNm'
            Title.Alignment = taCenter
            Title.Caption = #48512'  '#49436
            Width = 160
            Visible = True
          end>
      end
      object bbt_Process: TBitBtn
        Left = 14
        Top = 8
        Width = 133
        Height = 35
        Caption = #51068#44292#51077#47141' '#52376#47532
        Enabled = False
        TabOrder = 0
        OnClick = bbt_ProcessClick
        Glyph.Data = {
          76010000424D7601000000000000760000002800000020000000100000000100
          04000000000000010000120B0000120B00001000000000000000000000000000
          800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00555555555555
          555555555555555555555555555555555555555555FF55555555555559055555
          55555555577FF5555555555599905555555555557777F5555555555599905555
          555555557777FF5555555559999905555555555777777F555555559999990555
          5555557777777FF5555557990599905555555777757777F55555790555599055
          55557775555777FF5555555555599905555555555557777F5555555555559905
          555555555555777FF5555555555559905555555555555777FF55555555555579
          05555555555555777FF5555555555557905555555555555777FF555555555555
          5990555555555555577755555555555555555555555555555555}
        NumGlyphs = 2
      end
    end
    object Panel1: TPanel
      Left = 2
      Top = 15
      Width = 243
      Height = 442
      Align = alClient
      BevelInner = bvLowered
      TabOrder = 1
      object lbx_ID: TListBox
        Left = 5
        Top = 100
        Width = 110
        Height = 331
        TabStop = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clNavy
        Font.Height = -15
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        ItemHeight = 15
        ParentFont = False
        TabOrder = 0
      end
      object bbt_Upload: TBitBtn
        Left = 18
        Top = 8
        Width = 163
        Height = 35
        Caption = #45824#49345#51088' '#44032#51256#50724#44592
        Enabled = False
        TabOrder = 1
        OnClick = bbt_UploadClick
        Glyph.Data = {
          D6050000424DD605000000000000360000002800000017000000140000000100
          180000000000A0050000C40E0000C40E00000000000000000000BFBFBF7F7F7F
          0000000000000000000000000000000000000000000000000000000000000000
          00000000000000000000000000000000000000000000000000000000000000FF
          E0C7BFBFBF7F7F7FBFBFBFFFFFFFBFBFBFFFFFFFBFBFBFFFFFFFBFBFBFFFFFFF
          BFBFBFFFFFFFBFBFBFFFFFFFBFBFBFFFFFFFBFBFBFFFFFFFBFBFBFFFFFFFBFBF
          BFFFFFFF000000000000BFBFBF7F7F7FFFFFFFBFBFBFFFFFFFBFBFBFFFFFFFBF
          BFBFFFFFFFBFBFBFFFFFFFBFBFBFFFFFFFBFBFBFFFFFFFBFBFBFFFFFFFBFBFBF
          FFFFFFBFBFBFFFFFFFBFBFBF000000000000BFBFBF7F7F7FBFBFBFFFFFFFBFBF
          BF00000000000000000000000000000000000000000000000000000000000000
          0000000000FFFFFFBFBFBFFFFFFFBFBFBFFFFFFF000000000000BFBFBF7F7F7F
          FFFFFFBFBFBF00000000000000FFFFBFBFBF00FFFFBFBFBF00FFFFBFBFBF00FF
          FFBFBFBF00FFFFBFBFBF00FFFF000000FFFFFFBFBFBFFFFFFFBFBFBF00000000
          0000BFBFBF7F7F7FBFBFBFFFFFFF00000000FFFF00000000FFFFBFBFBF00FFFF
          BFBFBF00FFFFBFBFBF00FFFFBFBFBF00FFFFBFBFBF00FFFF000000FFFFFFBFBF
          BFFFFFFF000000000000BFBFBF7F7F7FFFFFFFBFBFBF000000FFFFFF000000BF
          BFBF00FFFFBFBFBF00FFFFBFBFBF00FFFFBFBFBF00FFFFBFBFBF00FFFFBFBFBF
          000000BFBFBFFFFFFFBFBFBF000000000000BFBFBF7F7F7FBFBFBFFFFFFF0000
          0000FFFFFFFFFF000000BFBFBF00FFFFBFBFBF00FFFFBFBFBF00FFFFBFBFBF00
          FFFFBFBFBF00FFFFBFBFBF000000BFBFBFFFFFFF000000000000BFBFBF7F7F7F
          FFFFFFBFBFBF000000FFFFFF00FFFFFFFFFF0000000000000000000000000000
          00BFBFBF00FFFFBFBFBF00FFFFBFBFBF00FFFF000000FFFFFFBFBFBF00000000
          0000BFBFBF7F7F7FBFBFBFFFFFFF00000000FFFFFFFFFF00FFFFFFFFFF00FFFF
          FFFFFF00FFFFFFFFFF000000000000000000000000000000000000FFFFFFBFBF
          BFFFFFFF000000000000BFBFBF7F7F7FFFFFFFBFBFBF000000FFFFFF00FFFFFF
          FFFF00FFFFFFFFFF00FFFFFFFFFF00FFFFFFFFFF00FFFFFFFFFF00FFFF000000
          FFFFFFBFBFBFFFFFFFBFBFBF000000000000BFBFBF7F7F7FBFBFBFFFFFFF0000
          0000FFFFFFFFFF00FFFFFFFFFF00FFFFFFFFFF00FFFFFFFFFF00FFFFFFFFFF00
          FFFFFFFFFF000000BFBFBFFFFFFFBFBFBFFFFFFF000000000000BFBFBF7F7F7F
          FFFFFFBFBFBF000000FFFFFF00FFFFFFFFFF00FFFFFFFFFF00FFFFFFFFFF00FF
          FFFFFFFF00FFFFFFFFFF00FFFF000000FFFFFFBFBFBFFFFFFFBFBFBF00000000
          0000BFBFBF7F7F7FBFBFBFFFFFFF00000000FFFFFFFFFF00FFFFFFFFFF00FFFF
          000000000000000000000000000000000000000000FFFFFFBFBFBFFFFFFFBFBF
          BFFFFFFF000000000000BFBFBF7F7F7FFFFFFFBFBFBFFFFFFF00000000000000
          0000000000000000FFFFFFBFBFBFFFFFFFBFBFBFFFFFFFBFBFBFFFFFFFBFBFBF
          FFFFFFBFBFBFFFFFFFBFBFBF000000000000BFBFBF7F7F7FBFBFBFFFFFFFBFBF
          BFFFFFFFBFBFBFFFFFFFBFBFBFFFFFFFBFBFBFFFFFFFBFBFBFFFFFFFBFBFBFFF
          FFFFBFBFBFFFFFFFBFBFBFFFFFFFBFBFBFFFFFFF000000000000BFBFBF7F7F7F
          FFFFFFBFBFBFFFFFFFBFBFBFFFFFFFBFBFBFFFFFFFBFBFBFFFFFFFBFBFBFFFFF
          FFBFBFBFFFFFFFBFBFBFFFFFFFBFBFBFFFFFFFBFBFBFFFFFFFBFBFBF00000000
          0000BFBFBF7F7F7F000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          00000000000000000000BFBFBF7F7F7FFFFFFF000000FF0000FF0000FF0000FF
          0000FF0000FF0000FF0000FF0000FF0000FF0000FF0000FF0000FF0000FF0000
          000000FFFFFF000000FFFFFF000000000000BFBFBF7F7F7F7F7F7F7F7F7F7F7F
          7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F
          7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F000000}
        Spacing = 10
      end
      object Panel2: TPanel
        Left = 5
        Top = 68
        Width = 110
        Height = 25
        Caption = #45824#49345#51088' ID'
        Color = clBlack
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clYellow
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 2
      end
      object lbx_ErrorID: TListBox
        Left = 123
        Top = 100
        Width = 110
        Height = 331
        TabStop = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clPurple
        Font.Height = -15
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        ItemHeight = 15
        ParentFont = False
        TabOrder = 3
      end
      object Panel4: TPanel
        Left = 123
        Top = 68
        Width = 110
        Height = 25
        Caption = 'Error ID'
        Color = clBlack
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clRed
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 4
      end
      object ed_OpenFile: TEdit
        Left = 18
        Top = 45
        Width = 217
        Height = 21
        TabStop = False
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        ParentFont = False
        ReadOnly = True
        TabOrder = 5
      end
    end
  end
  object Memo1: TMemo
    Left = 112
    Top = 376
    Width = 401
    Height = 137
    ImeName = #54620#44397#50612'('#54620#44544') (MS-IME98)'
    Lines.Strings = (
      'Memo1')
    TabOrder = 4
    Visible = False
  end
  object DS1: TDataSource
    DataSet = CDSet1
    Left = 600
    Top = 48
  end
  object DS_ID: TDataSource
    DataSet = CDSet_ID
    Left = 432
    Top = 288
  end
  object Opdlg_File: TOpenDialog
    InitialDir = 'C:\'
    Left = 18
    Top = 244
  end
  object CDSet1: TADOQuery
    Connection = GBDMS.ADOConnection1
    CursorType = ctStatic
    LockType = ltBatchOptimistic
    Parameters = <>
    SQL.Strings = (
      ' SELECT   /*'#44060#51064#48264#54840'*/'#9#9'A.ID'#9'ID,    '
      '  '#9#9'/*'#53748#51649#51068#51088'*/'#9#9#9'RET_DT,      '
      '  '#9#9'/*'#51089#50629#51068#51088'*/'#9#9#9'ADJMT_DT,    '
      '  '#9#9'/*'#51473#44036#53748#51649#51068#51088'*/'#9#9'MID_RET_DT,  '
      '  '#9#9'/*'#51649#51333#53076#46300'*/'#9#9#9'JOBTYPE_CD,  '
      '  '#9#9'/*'#49457#47749'*/'#9#9#9'     NM,          '
      '  '#9#9'/*'#51452#48124#46321#47197#48264#54840'*/'#9#9'SSN,         '
      '  '#9#9'/*'#51649#51333#44396#48516'*/'#9#9#9'JOBTYPE1_CD, '
      '  '#9#9'/*'#51649#44553#53076#46300'*/'#9#9#9'POSRK_CD,    '
      '  '#9#9'/*'#52293#51076#54924#44228#45800#50948#53076#46300'*/'#9'COST_UNT_CD, '
      '  '#9#9'/*'#54788#51116#51649#52293#53076#46300'*/'#9#9'CU_DUTY_CD,  '
      '  '#9#9'/*'#54840#48393'*/'#9#9#9'     PYSTEP,      '
      '  '#9#9'/*'#51077#49324#51068#51088'*/'#9#9#9'IN_HOSPI_DT, '
      '  '#9#9'/*'#50672#46973#52376#51204#54868#48264#54840'*/'#9#9'TELEPHONE,   '
      '  '#9#9'/*'#51452#49548'*/'#9#9'B.ADDR'#9'ADDR,        '
      '  '#9#9'/*'#53748#51649#49324#50976'*/'#9#9#9'RET_RSN,     '
      '  '#9#9'/*'#52509#44540#47924#51068#49688'*/'#9#9#9'T_WK_DAYS,   '
      '  '#9#9'/*'#53748#51649#49688#45817'*/'#9#9#9'RET_ALW,     '
      '  '#9#9'/*'#53748#51649#49548#46301#44277#51228'*/'#9#9'RET_INCM_D,  '
      '  '#9#9'/*'#53748#51649#49548#46301#44284#49464#54364#51456'*/'#9'RET_INCM_T,  '
      '  '#9#9'/*'#54217#44512#44284#49464#54364#51456'*/'#9#9'AVR_TAXST,   '
      '  '#9#9'/*'#50672#54217#44512#49328#52636#49464#50529'*/'#9#9'EXP_WORKAT,  '
      '  '#9#9'/*'#49328#52636#49464#50529'*/'#9#9#9'COMPUT_TAX,  '
      '  '#9#9'/*'#49464#50529#44277#51228'*/'#9#9#9'TAXD,        '
      '  '#9#9'/*'#44049#44540#49464'*/'#9#9#9'GATAX,       '
      '  '#9#9'/*'#51452#48124#49464'*/'#9#9#9'RES_TAX,     '
      '  '#9#9'/*'#44048#50529#50900#49688'*/'#9#9#9'DB_MON_CNT,  '
      '  '#9#9'/*'#54028#44204#50900#49688'*/'#9#9#9'PA_MON_CNT,  '
      '  '#9#9'/*'#45572#51201#50900#49688'*/'#9#9#9'ACCU_MON,    '
      '  '#9#9'/*'#45572#51201#45380#49688'*/'#9#9#9'ACCU_YR,     '
      '  '#9#9'/*'#53748#51649#44552#51201#50857#50984'*/'#9#9'RETMN_APP,   '
      '  '#9#9'/*'#51092#50668#44060#50900#51012' 1'#45380#51004#47196'*/'#9'YEAR_YN,     '
      '  '#9#9'/*'#47749#50696#53748#51649#50668#48512'*/'#9#9'HRET_YN,     '
      '  '#9#9'/*'#47749#50696#53748#51649#49688#45817'*/'#9#9'HRET_ALW,    '
      '  '#9#9'/*'#45800#52404#53748#51649#48372#54744#44552'*/'#9#9'RINSU_MONY,  '
      '  '#9#9'/*'#45380#50900#52264'*/'#9#9#9'YMVAC,       '
      '  '#9#9'/*'#54217#44512#51076#44552'*/'#9#9#9'AVR_SALARY,  '
      '  '#9#9'/*'#53748#51649#44552'*/'#9#9#9'RET_MONY,    '
      '  '#9#9'/*'#49345#50668#44552#48324#46020#51648#44553'*/'#9#9'B_OTH_PY,    '
      '  '#9#9'/*'#55092#51068#48324#46020#51648#44553'*/'#9#9'HOLI_PY,     '
      '  '#9#9'/*'#49884#44036#50808#48324#46020#51648#44553'*/'#9#9'OT_PY,       '
      '  '#9#9'/*'#50556#44036#48324#46020#51648#44553'*/'#9#9'NGT_PY,      '
      '  '#9#9'/*'#44397#48124#50672#44552#53748#51649#51204#54872#44552#48376#50896#48512#45812'*/'#9'NPEN_BON, '
      '  '#9#9'/*'#44397#48124#50672#44552#53748#51649#51204#54872#44552#54028#44204#48512#45812'*/'#9'NPEN_PA,  '
      '  '#9#9'/*'#44553#49885#48708' '#54872#51077'*/'#9#9'MEAL_SPRT_RET,      '
      '  '#9#9'/*'#44368#53685#48708' '#54872#51077'*/'#9#9'TRAF_SPRT_RET,      '
      '  '#9#9'/*'#50900#52264#49688#45817' '#54872#51077'*/'#9#9'NOREST_RET,         '
      '  '#9#9'/*'#51032#47308#48372#54744#47308'*/'#9#9#9'CAREINS_MN,         '
      '  '#9#9'/*'#44553#50668' '#54872#51077'*/'#9#9#9'PY_RET,             '
      '  '#9#9'/*'#49464#50529#44277#51228'('#54872#51077')*/'#9#9'TAX_RET,            '
      '  '#9#9'/*'#52292#44428#50517#47448#44552'*/'#9#9#9'CREDIT_ATTMONY,     '
      '  '#9#9'/*'#53685#49345#51076#44552'*/'#9#9#9'NORMAL_SAL,         '
      '  '#9#9'/*'#53748#51649#44552#49892#51077#44552#50529'*/                           '
      '  '#9#9'REAL_RET_MN - CREDIT_ATTMONY'#9'REAL_RET_MN,   '
      '  '#9#9'/*'#50896#52380#51669#49688#50857' '#45572#51201#50900#49688'*/'#9'RPT_ACCU_MON,       '
      '  '#9#9'/*'#50896#52380#51669#49688#50857' '#45572#51201#45380#49688'*/'#9'RPT_ACCU_YR,        '
      '  '#9#9'/*'#51092#50668#44060#50900#48516#44552#50529'*/'#9#9'RPT_MON_MONY,       '
      '  '#9#9'/*'#44048#50529#44552#50529'*/'#9#9#9'RPT_MINUS_MONY,     '
      '  '#9#9'/*96'#45380#51060#54980' '#44540#47924#51068#49688'*/'#9'RPT_96_TERM,        '
      '  '#9#9'/*'#47749#50696#53748#51649#49884' '#51221#45380#44620#51648#51032' '#50900#49688'*/'#9'RPT_HRET_RMD_MON, '
      '  '#9#9'/*'#53748#51649#49688#45817' '#51201#50857#50984'*/'#9#9'RPT_RET_ALW_APP,            '
      '  '#9#9'/*'#48372#46972#47588#48512#45812' '#53748#51649#44552'*/'#9'RPT_BORA_RET_MONY,          '
      '  '#9#9'/*'#48372#46972#47588#48512#45812' '#53748#51649#49688#45817'*/'#9'RPT_BORA_RET_ALW,           '
      '  '#9#9'/*'#48372#46972#47588#48512#45812' '#47749#50696#53748#51649#49688#45817'*/'#9'RPT_BORA_HRET_ALW,     '
      '  '#9#9'/*'#49688#51221#51068'*/'#9#9#9'EDIT_DT,                    '
      '  '#9#9#9#9#9#9#9'EDIT_ID                     '
      '   FROM                                                         '
      '  '#9'( /*'#53748#51649#45236#50669'*/                                            '
      '  '#9'  SELECT * FROM  GBRETIRT                                 '
      '          WHERE ID  = ISNULL('#39'10360'#39', ID)'
      '  '#9'     AND ADJMT_DT LIKE ISNULL('#39'20040421'#39' || '#39'%'#39',ADJMT_DT)) A,'
      '  '#9'( /*'#50672#47568#51221#49328' '#51452#49548'*/                                             '
      
        '  '#9'  SELECT ID, RTRIM(ADDR2)||'#39' '#39'||RTRIM(ADDR) ADDR             ' +
        ' '
      
        '  '#9'   FROM GBYRADJT                                             ' +
        '   '
      '  '#9'   WHERE ID  = ISNULL('#39'10360'#39', ID)'
      
        '  '#9'     AND ADJMT_DT LIKE ISNULL('#39'20040421'#39' ||'#39'%'#39',ADJMT_DT)) B  ' +
        ' '
      
        '   WHERE A.ID = B.ID                                            ' +
        '      '
      '')
    Left = 565
    Top = 49
    object CDSet1Lu_JikJong: TStringField
      FieldKind = fkLookup
      FieldName = 'Lu_JikJong'
      LookupDataSet = GBDMS.Lockup_Query
      LookupKeyFields = 'ID'
      LookupResultField = 'JOBTYPE_NAME'
      KeyFields = 'ID'
      Lookup = True
    end
    object CDSet1Lu_JikGub: TStringField
      FieldKind = fkLookup
      FieldName = 'Lu_JikGub'
      LookupDataSet = GBDMS.Lockup_Query
      LookupKeyFields = 'ID'
      LookupResultField = 'POSRK_NAME'
      KeyFields = 'ID'
      Lookup = True
    end
    object CDSet1Lu_CostUntNm: TStringField
      FieldKind = fkLookup
      FieldName = 'Lu_CostUntNm'
      LookupDataSet = GBDMS.Lockup_Query
      LookupKeyFields = 'ID'
      LookupResultField = 'COST_UNT_CD'
      KeyFields = 'ID'
      Lookup = True
    end
    object CDSet1ID: TStringField
      FieldName = 'ID'
    end
    object CDSet1RET_DT: TStringField
      FieldName = 'RET_DT'
      EditMask = '9999-99-99;0;_'
    end
    object CDSet1ADJMT_DT: TStringField
      FieldName = 'ADJMT_DT'
      EditMask = '9999-99-99;0;_'
    end
    object CDSet1MID_RET_DT: TStringField
      FieldName = 'MID_RET_DT'
      EditMask = '9999-99-99;0;_'
    end
    object CDSet1JOBTYPE_CD: TStringField
      FieldName = 'JOBTYPE_CD'
    end
    object CDSet1NM: TStringField
      FieldName = 'NM'
    end
    object CDSet1SSN: TStringField
      FieldName = 'SSN'
      EditMask = '999999-9999999;0;_'
    end
    object CDSet1JOBTYPE1_CD: TStringField
      FieldName = 'JOBTYPE1_CD'
    end
    object CDSet1POSRK_CD: TStringField
      FieldName = 'POSRK_CD'
    end
    object CDSet1COST_UNT_CD: TStringField
      FieldName = 'COST_UNT_CD'
    end
    object CDSet1CU_DUTY_CD: TStringField
      FieldName = 'CU_DUTY_CD'
    end
    object CDSet1PYSTEP: TStringField
      FieldName = 'PYSTEP'
    end
    object CDSet1IN_HOSPI_DT: TStringField
      FieldName = 'IN_HOSPI_DT'
      EditMask = '9999-99-99;0;_'
    end
    object CDSet1TELEPHONE: TStringField
      FieldName = 'TELEPHONE'
    end
    object CDSet1ADDR: TStringField
      FieldName = 'ADDR'
      Size = 100
    end
    object CDSet1RET_RSN: TStringField
      FieldName = 'RET_RSN'
      Size = 100
    end
    object CDSet1T_WK_DAYS: TIntegerField
      FieldName = 'T_WK_DAYS'
    end
    object CDSet1RET_ALW: TFloatField
      FieldName = 'RET_ALW'
    end
    object CDSet1RET_INCM_D: TFloatField
      FieldName = 'RET_INCM_D'
    end
    object CDSet1RET_INCM_T: TFloatField
      FieldName = 'RET_INCM_T'
    end
    object CDSet1AVR_TAXST: TFloatField
      FieldName = 'AVR_TAXST'
    end
    object CDSet1EXP_WORKAT: TFloatField
      FieldName = 'EXP_WORKAT'
    end
    object CDSet1COMPUT_TAX: TFloatField
      FieldName = 'COMPUT_TAX'
    end
    object CDSet1TAXD: TFloatField
      FieldName = 'TAXD'
      DisplayFormat = '#,###'
    end
    object CDSet1GATAX: TFloatField
      FieldName = 'GATAX'
    end
    object CDSet1RES_TAX: TFloatField
      FieldName = 'RES_TAX'
    end
    object CDSet1PA_MON_CNT: TIntegerField
      FieldName = 'PA_MON_CNT'
      DisplayFormat = '#'
    end
    object CDSet1ACCU_MON: TIntegerField
      FieldName = 'ACCU_MON'
    end
    object CDSet1ACCU_YR: TIntegerField
      FieldName = 'ACCU_YR'
    end
    object CDSet1RETMN_APP: TFloatField
      FieldName = 'RETMN_APP'
    end
    object CDSet1YEAR_YN: TStringField
      FieldName = 'YEAR_YN'
    end
    object CDSet1HRET_YN: TStringField
      FieldName = 'HRET_YN'
    end
    object CDSet1HRET_ALW: TFloatField
      FieldName = 'HRET_ALW'
    end
    object CDSet1RINSU_MONY: TFloatField
      FieldName = 'RINSU_MONY'
      DisplayFormat = '#,###'
    end
    object CDSet1YMVAC: TFloatField
      FieldName = 'YMVAC'
      DisplayFormat = '#,###'
    end
    object CDSet1AVR_SALARY: TFloatField
      FieldName = 'AVR_SALARY'
    end
    object CDSet1RET_MONY: TFloatField
      FieldName = 'RET_MONY'
    end
    object CDSet1B_OTH_PY: TFloatField
      FieldName = 'B_OTH_PY'
      DisplayFormat = '#,###'
    end
    object CDSet1HOLI_PY: TFloatField
      FieldName = 'HOLI_PY'
    end
    object CDSet1OT_PY: TFloatField
      FieldName = 'OT_PY'
    end
    object CDSet1NGT_PY: TFloatField
      FieldName = 'NGT_PY'
    end
    object CDSet1NPEN_BON: TFloatField
      FieldName = 'NPEN_BON'
      DisplayFormat = '#,###'
    end
    object CDSet1NPEN_PA: TFloatField
      FieldName = 'NPEN_PA'
      DisplayFormat = '#,###'
    end
    object CDSet1MEAL_SPRT_RET: TFloatField
      FieldName = 'MEAL_SPRT_RET'
      DisplayFormat = '#,###'
    end
    object CDSet1TRAF_SPRT_RET: TFloatField
      FieldName = 'TRAF_SPRT_RET'
      DisplayFormat = '#,###'
    end
    object CDSet1NOREST_RET: TFloatField
      FieldName = 'NOREST_RET'
      DisplayFormat = '#,###'
    end
    object CDSet1CAREINS_MN: TFloatField
      FieldName = 'CAREINS_MN'
      DisplayFormat = '#,###'
    end
    object CDSet1PY_RET: TFloatField
      FieldName = 'PY_RET'
      DisplayFormat = '#,###'
    end
    object CDSet1TAX_RET: TFloatField
      FieldName = 'TAX_RET'
      DisplayFormat = '#,###'
    end
    object CDSet1CREDIT_ATTMONY: TFloatField
      FieldName = 'CREDIT_ATTMONY'
      DisplayFormat = '#,###'
    end
    object CDSet1NORMAL_SAL: TFloatField
      FieldName = 'NORMAL_SAL'
    end
    object CDSet1REAL_RET_MN: TFloatField
      FieldName = 'REAL_RET_MN'
    end
    object CDSet1EDIT_DT: TStringField
      FieldName = 'EDIT_DT'
    end
    object CDSet1EDIT_ID: TStringField
      FieldName = 'EDIT_ID'
    end
    object CDSet1DB_MON_CNT: TBCDField
      FieldName = 'DB_MON_CNT'
      Precision = 12
      Size = 0
    end
    object CDSet1RPT_ACCU_MON: TIntegerField
      FieldName = 'RPT_ACCU_MON'
    end
    object CDSet1RPT_ACCU_YR: TIntegerField
      FieldName = 'RPT_ACCU_YR'
    end
    object CDSet1RPT_MON_MONY: TBCDField
      FieldName = 'RPT_MON_MONY'
      Precision = 16
      Size = 2
    end
    object CDSet1RPT_MINUS_MONY: TBCDField
      FieldName = 'RPT_MINUS_MONY'
      Precision = 16
      Size = 2
    end
    object CDSet1RPT_96_TERM: TIntegerField
      FieldName = 'RPT_96_TERM'
    end
    object CDSet1RPT_HRET_RMD_MON: TIntegerField
      FieldName = 'RPT_HRET_RMD_MON'
    end
    object CDSet1RPT_RET_ALW_APP: TIntegerField
      FieldName = 'RPT_RET_ALW_APP'
    end
    object CDSet1RPT_BORA_RET_MONY: TBCDField
      FieldName = 'RPT_BORA_RET_MONY'
      Precision = 16
      Size = 2
    end
    object CDSet1RPT_BORA_RET_ALW: TBCDField
      FieldName = 'RPT_BORA_RET_ALW'
      Precision = 16
      Size = 2
    end
    object CDSet1RPT_BORA_HRET_ALW: TBCDField
      FieldName = 'RPT_BORA_HRET_ALW'
      Precision = 16
      Size = 2
    end
  end
  object CDSet_ID: TADOQuery
    Connection = GBDMS.ADOConnection1
    LockType = ltBatchOptimistic
    Parameters = <>
    Left = 389
    Top = 289
    object CDSet_IDID: TStringField
      FieldName = 'ID'
    end
    object CDSet_IDJOBTYPE_CD: TStringField
      FieldName = 'JOBTYPE_CD'
    end
    object CDSet_IDNM: TStringField
      FieldName = 'NM'
    end
    object CDSet_IDENG_NM: TStringField
      FieldName = 'ENG_NM'
      Size = 50
    end
    object CDSet_IDSSN: TStringField
      FieldName = 'SSN'
      EditMask = '999999-9999999;0;_'
    end
    object CDSet_IDJOBTYPE1_CD: TStringField
      FieldName = 'JOBTYPE1_CD'
    end
    object CDSet_IDPOSRK_CD: TStringField
      FieldName = 'POSRK_CD'
    end
    object CDSet_IDNEW_PYSTEP: TStringField
      FieldName = 'NEW_PYSTEP'
    end
    object CDSet_IDOLD_PYSTEP: TStringField
      FieldName = 'OLD_PYSTEP'
    end
    object CDSet_IDCU_DUTY_CD: TStringField
      FieldName = 'CU_DUTY_CD'
    end
    object CDSet_IDCOST_UNT_CD: TStringField
      FieldName = 'COST_UNT_CD'
    end
    object CDSet_IDIN_HOSPI_DT: TStringField
      FieldName = 'IN_HOSPI_DT'
    end
    object CDSet_IDSPSE: TStringField
      FieldName = 'SPSE'
    end
    object CDSet_IDDTAX_SPRT: TIntegerField
      FieldName = 'DTAX_SPRT'
    end
    object CDSet_IDSPRT: TIntegerField
      FieldName = 'SPRT'
    end
    object CDSet_IDROLD_SPRT: TIntegerField
      FieldName = 'ROLD_SPRT'
    end
    object CDSet_IDCRIPPLE: TIntegerField
      FieldName = 'CRIPPLE'
    end
    object CDSet_IDF_HUSEH: TStringField
      FieldName = 'F_HUSEH'
    end
    object CDSet_IDNO_HOUSE: TStringField
      FieldName = 'NO_HOUSE'
    end
    object CDSet_IDDINCME_D: TStringField
      FieldName = 'DINCME_D'
    end
    object CDSet_IDPY_BNK_CD1: TStringField
      FieldName = 'PY_BNK_CD1'
    end
    object CDSet_IDPY_BOOK_1: TStringField
      FieldName = 'PY_BOOK_1'
    end
    object CDSet_IDADDR_ZIP: TStringField
      FieldName = 'ADDR_ZIP'
    end
    object CDSet_IDADDR2: TStringField
      FieldName = 'ADDR2'
      Size = 100
    end
    object CDSet_IDADDR: TStringField
      FieldName = 'ADDR'
      Size = 50
    end
    object CDSet_IDRET_DT: TStringField
      FieldName = 'RET_DT'
    end
    object CDSet_IDLu_CostUntNm: TStringField
      DisplayLabel = #48512#49436
      FieldKind = fkLookup
      FieldName = 'Lu_CostUntNm'
      LookupDataSet = GBDMS.Lockup_Query
      LookupKeyFields = 'ID'
      LookupResultField = 'COST_UNT_NAME'
      KeyFields = 'ID'
      ReadOnly = True
      Lookup = True
    end
    object CDSet_IDLu_JikGub: TStringField
      DisplayLabel = #51649#44553
      FieldKind = fkLookup
      FieldName = 'Lu_JikGub'
      LookupDataSet = GBDMS.Lockup_Query
      LookupKeyFields = 'ID'
      LookupResultField = 'POSRK_NAME'
      KeyFields = 'ID'
      ReadOnly = True
      Lookup = True
    end
    object CDSet_IDLu_JikJong: TStringField
      DisplayLabel = #51649#51333
      DisplayWidth = 20
      FieldKind = fkLookup
      FieldName = 'Lu_JikJong'
      LookupDataSet = GBDMS.Lockup_Query
      LookupKeyFields = 'ID'
      LookupResultField = 'JOBTYPE_NAME'
      KeyFields = 'ID'
      ReadOnly = True
      Lookup = True
    end
  end
  object CDSet_Comm: TADOQuery
    Connection = GBDMS.ADOConnection1
    LockType = ltBatchOptimistic
    Parameters = <
      item
        Name = 'ID_IN'
        Size = -1
        Value = Null
      end>
    SQL.Strings = (
      'SELECT'
      #9#9'/*'#44060#51064#48264#54840'        */'#9'A.ID'#9#9'ID,'
      #9#9'/*'#51649#51333#53076#46300'        */'#9'A.JOBTYPE_CD'#9'JOBTYPE_CD,'
      #9#9'/*'#49457#47749'            */'#9'A.NM'#9#9'NM,'
      #9#9'/*'#49457#47749'('#50689#47928')      */'#9'B.ENG_NM'#9'ENG_NM,'
      #9#9'/*'#51452#48124#46321#47197#48264#54840'    */'#9'A.SSN'#9#9'SSN,'
      #9#9'/*'#51649#51333#44396#48516'        */'#9'A.JOBTYPE1_CD'#9'JOBTYPE1_CD,'
      #9#9'/*'#51649#44553#53076#46300'        */'#9'A.POSRK_CD'#9'POSRK_CD,'
      #9#9'/*'#52572#49888#54840#48393'        */'#9'A.NEW_PYSTEP'#9'NEW_PYSTEP,'
      #9#9'/*'#44396#54840#48393'          */'#9'A.OLD_PYSTEP'#9'OLD_PYSTEP,'
      #9#9'/*'#54788#51116#51649#52293#53076#46300'    */'#9'A.CU_DUTY_CD'#9'CU_DUTY_CD,'
      #9#9'/*'#52293#51076#54924#44228#45800#50948#53076#46300'*/'#9'A.COST_UNT_CD'#9'COST_UNT_CD,'
      #9#9'/*'#51077#49324#51068#51088'        */'#9'A.IN_HOSPI_DT'#9'IN_HOSPI_DT,'
      #9#9'/*'#53748#51649#51068#51088'        */'#9'A.RET_DT'#9'RET_DT,'
      #9#9'/*'#48176#50864#51088'          */'#9'A.SPSE'#9#9'SPSE,'
      #9'  /*'#49464#44277#51228#48512#50577#44032#51313'  */'#9'A.DTAX_SPRT'#9'DTAX_SPRT,'
      #9'  /*'#48512#50577#44032#51313'        */'#9'A.SPRT'#9#9'SPRT,'
      #9'  /*'#44221#47196#48512#50577'        */'#9'A.ROLD_SPRT'#9'ROLD_SPRT,'
      #9'  /*'#51109#50528#51088'          */'#9'A.CRIPPLE'#9'CRIPPLE,'
      #9#9'/*'#50668#51088#49464#45824#51452'      */'#9'A.F_HUSEH'#9'F_HUSEH,'
      #9#9'/*'#47924#51452#53469'          */'#9'A.NO_HOUSE'#9'NO_HOUSE,'
      #9#9'/*'#47582#48268#51060'          */'#9'A.DINCME_D'#9'DINCME_D,'
      #9#9'/*'#51008#54665#53076#46300'1       */'#9'A.PY_BNK_CD1'#9'PY_BNK_CD1,'
      #9#9'/*'#53685#51109#48264#54840'1       */'#9'A.PY_BOOK_1'#9'PY_BOOK_1,'
      #9#9'/*'#50864#54200#48264#54840'        */'#9'B.ADDR_ZIP'#9'ADDR_ZIP,'
      #9#9'/*'#51452#49548'('#49884#44396#46041')    */'#9'C.ZIPNM'#9#9'ADDR2,'
      #9#9'/*'#51452#49548'('#48264#51648')      */'#9'B.ADDR'#9#9'ADDR'
      ' FROM GBSALBCT A, GAINSAMT B, GAZIPNOT C'
      'WHERE A.ID       = :ID_IN'
      '  AND A.ID       *= B.ID'
      '  AND B.ADDR_ZIP *= C.ZIPCODE')
    Left = 389
    Top = 239
    object StringField1: TStringField
      FieldName = 'ID'
    end
    object StringField2: TStringField
      FieldName = 'JOBTYPE_CD'
    end
    object StringField3: TStringField
      FieldName = 'NM'
    end
    object StringField4: TStringField
      FieldName = 'ENG_NM'
      Size = 50
    end
    object StringField5: TStringField
      FieldName = 'SSN'
      EditMask = '999999-9999999;0;_'
    end
    object StringField6: TStringField
      FieldName = 'JOBTYPE1_CD'
    end
    object StringField7: TStringField
      FieldName = 'POSRK_CD'
    end
    object StringField8: TStringField
      FieldName = 'NEW_PYSTEP'
    end
    object StringField9: TStringField
      FieldName = 'OLD_PYSTEP'
    end
    object StringField10: TStringField
      FieldName = 'CU_DUTY_CD'
    end
    object StringField11: TStringField
      FieldName = 'COST_UNT_CD'
    end
    object StringField12: TStringField
      FieldName = 'IN_HOSPI_DT'
    end
    object StringField13: TStringField
      FieldName = 'SPSE'
    end
    object IntegerField1: TIntegerField
      FieldName = 'DTAX_SPRT'
    end
    object IntegerField2: TIntegerField
      FieldName = 'SPRT'
    end
    object IntegerField3: TIntegerField
      FieldName = 'ROLD_SPRT'
    end
    object IntegerField4: TIntegerField
      FieldName = 'CRIPPLE'
    end
    object StringField14: TStringField
      FieldName = 'F_HUSEH'
    end
    object StringField15: TStringField
      FieldName = 'NO_HOUSE'
    end
    object StringField16: TStringField
      FieldName = 'DINCME_D'
    end
    object StringField17: TStringField
      FieldName = 'PY_BNK_CD1'
    end
    object StringField18: TStringField
      FieldName = 'PY_BOOK_1'
    end
    object StringField19: TStringField
      FieldName = 'ADDR_ZIP'
    end
    object StringField20: TStringField
      FieldName = 'ADDR2'
      Size = 100
    end
    object StringField21: TStringField
      FieldName = 'ADDR'
      Size = 50
    end
    object StringField22: TStringField
      FieldName = 'RET_DT'
    end
    object StringField23: TStringField
      DisplayLabel = #48512#49436
      FieldKind = fkLookup
      FieldName = 'Lu_CostUntNm'
      LookupDataSet = GBDMS.Lockup_Query
      LookupKeyFields = 'ID'
      LookupResultField = 'COST_UNT_NAME'
      KeyFields = 'ID'
      ReadOnly = True
      Lookup = True
    end
    object StringField24: TStringField
      DisplayLabel = #51649#44553
      FieldKind = fkLookup
      FieldName = 'Lu_JikGub'
      LookupDataSet = GBDMS.Lockup_Query
      LookupKeyFields = 'ID'
      LookupResultField = 'POSRK_NAME'
      KeyFields = 'ID'
      ReadOnly = True
      Lookup = True
    end
    object StringField25: TStringField
      DisplayLabel = #51649#51333
      DisplayWidth = 20
      FieldKind = fkLookup
      FieldName = 'Lu_JikJong'
      LookupDataSet = GBDMS.Lockup_Query
      LookupKeyFields = 'ID'
      LookupResultField = 'JOBTYPE_NAME'
      KeyFields = 'ID'
      ReadOnly = True
      Lookup = True
    end
  end
end
