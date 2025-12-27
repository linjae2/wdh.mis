object GB9970S: TGB9970S
  Left = 433
  Top = 228
  BorderStyle = bsSingle
  Caption = '[GB9970S]-'#44553#50668#49548#44553#48516' '#52264#50529' '#44228#49328
  ClientHeight = 287
  ClientWidth = 478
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
  OnCloseQuery = FormCloseQuery
  OnKeyDown = FormKeyDown
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object rg_Jobtype1: TRadioGroup
    Left = 0
    Top = 0
    Width = 478
    Height = 49
    Align = alTop
    Caption = #44396#48516
    Columns = 5
    Font.Charset = HANGEUL_CHARSET
    Font.Color = clBlue
    Font.Height = -13
    Font.Name = #44404#47548#52404
    Font.Style = []
    ItemIndex = 0
    Items.Strings = (
      #51068#48152#51649
      #51204#44277#51032
      #44368#49688#51649
      #45800#49884#44036'I'
      #45800#49884#44036'II')
    ParentFont = False
    TabOrder = 0
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 268
    Width = 478
    Height = 19
    Panels = <>
  end
  object Panel1: TPanel
    Left = 0
    Top = 49
    Width = 478
    Height = 219
    Align = alClient
    BevelInner = bvLowered
    TabOrder = 2
    object Label1: TLabel
      Left = 131
      Top = 75
      Width = 7
      Height = 13
      Caption = '~'
    end
    object Gauge1: TGauge
      Left = 2
      Top = 149
      Width = 474
      Height = 25
      Align = alBottom
      ForeColor = clBlue
      Progress = 0
    end
    object Panel2: TPanel
      Left = 2
      Top = 174
      Width = 474
      Height = 43
      Align = alBottom
      AutoSize = True
      BevelInner = bvLowered
      TabOrder = 0
      object bbt_Exit: TBitBtn
        Left = 282
        Top = 2
        Width = 131
        Height = 38
        Caption = #51333#47308'(&X)'
        TabOrder = 0
        OnClick = bbt_ExitClick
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
      object Memo1: TMemo
        Left = 96
        Top = 8
        Width = 145
        Height = 33
        ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
        Lines.Strings = (
          'Memo1')
        TabOrder = 1
        Visible = False
      end
    end
    object SE_FYear: TSpinEdit
      Left = 16
      Top = 68
      Width = 61
      Height = 26
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      MaxLength = 4
      MaxValue = 5000
      MinValue = 1900
      ParentFont = False
      TabOrder = 1
      Value = 2005
    end
    object SE_FMonth: TSpinEdit
      Left = 78
      Top = 68
      Width = 42
      Height = 26
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      MaxLength = 2
      MaxValue = 12
      MinValue = 1
      ParentFont = False
      TabOrder = 2
      Value = 5
    end
    object SE_LYear: TSpinEdit
      Left = 152
      Top = 68
      Width = 61
      Height = 26
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      MaxLength = 4
      MaxValue = 5000
      MinValue = 1900
      ParentFont = False
      TabOrder = 3
      Value = 2005
    end
    object SE_LMonth: TSpinEdit
      Left = 214
      Top = 68
      Width = 42
      Height = 26
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      MaxLength = 2
      MaxValue = 12
      MinValue = 1
      ParentFont = False
      TabOrder = 4
      Value = 5
    end
    object Panel3: TPanel
      Left = 17
      Top = 44
      Width = 238
      Height = 21
      BevelOuter = bvLowered
      Caption = #51201'  '#50857'  '#44592'  '#44036
      TabOrder = 5
    end
    object bbt_GBA_P_01: TBitBtn
      Left = 283
      Top = 43
      Width = 133
      Height = 52
      Caption = #52264#50529#44228#49328
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 6
      OnClick = bbt_GBA_P_01Click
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
      Layout = blGlyphTop
      NumGlyphs = 2
    end
    object ListBox1: TListBox
      Left = 427
      Top = 64
      Width = 77
      Height = 19
      ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
      ItemHeight = 13
      TabOrder = 7
      Visible = False
    end
    object rg_group: TRadioGroup
      Left = 3
      Top = 4
      Width = 98
      Height = 35
      Columns = 2
      ItemIndex = 0
      Items.Strings = (
        #51204#52404
        #44060#51064)
      TabOrder = 8
      OnClick = rg_groupClick
    end
    object Panel4: TPanel
      Left = 102
      Top = 10
      Width = 373
      Height = 29
      BevelInner = bvLowered
      TabOrder = 9
      Visible = False
      object Label2: TLabel
        Left = 5
        Top = 6
        Width = 48
        Height = 13
        Caption = #44060#51064#48264#54840
      end
      object Label3: TLabel
        Left = 117
        Top = 8
        Width = 48
        Height = 13
        Caption = #49457'        '#47749
      end
      object Label4: TLabel
        Left = 229
        Top = 6
        Width = 48
        Height = 13
        Caption = #48512'        '#49436
      end
      object Edit1: TEdit
        Left = 57
        Top = 3
        Width = 59
        Height = 21
        ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
        TabOrder = 0
      end
      object Edit2: TEdit
        Left = 168
        Top = 3
        Width = 59
        Height = 21
        Color = 14013909
        Enabled = False
        ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
        TabOrder = 1
      end
      object Edit3: TEdit
        Left = 280
        Top = 3
        Width = 86
        Height = 21
        Color = 14013909
        Enabled = False
        ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
        TabOrder = 2
      end
    end
    object BitBtn1: TBitBtn
      Left = 285
      Top = 99
      Width = 131
      Height = 48
      Caption = #44553#50668#48152#50689
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 10
      OnClick = BitBtn1Click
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
      Layout = blGlyphTop
      NumGlyphs = 2
    end
    object Panel5: TPanel
      Left = 17
      Top = 100
      Width = 238
      Height = 21
      BevelOuter = bvLowered
      Caption = #51648'  '#44553'  '#51068'  '#51088
      TabOrder = 11
    end
    object Pay_dte: TDateTimePicker
      Left = 148
      Top = 123
      Width = 105
      Height = 24
      Date = 38621.494876145840000000
      Time = 38621.494876145840000000
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
      ParentFont = False
      TabOrder = 12
    end
    object Panel6: TPanel
      Left = 18
      Top = 124
      Width = 129
      Height = 21
      BevelOuter = bvLowered
      Caption = #51648'  '#44553'  '#51068'  '#51088
      TabOrder = 13
    end
  end
end
