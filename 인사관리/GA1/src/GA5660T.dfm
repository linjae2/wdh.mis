object GA5660S: TGA5660S
  Left = 115
  Top = 481
  BorderStyle = bsSingle
  Caption = 'GA5660S '#52488#44284#44540#47924' '#50629#47196#46300' '#48143' '#45796#50868#47196#46300
  ClientHeight = 538
  ClientWidth = 880
  Color = clBtnFace
  Font.Charset = ANSI_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = #44404#47548#52404
  Font.Style = []
  FormStyle = fsMDIChild
  OldCreateOrder = True
  Position = poOwnerFormCenter
  Visible = True
  OnClose = FormClose
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 12
  object Panel2: TPanel
    Left = 0
    Top = 0
    Width = 880
    Height = 133
    Align = alTop
    BevelOuter = bvNone
    TabOrder = 0
    object GroupBox1: TGroupBox
      Left = 3
      Top = 3
      Width = 874
      Height = 82
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 0
      object Label13: TLabel
        Left = 11
        Top = 29
        Width = 48
        Height = 12
        Caption = #49548#49549#48512#49436
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clNavy
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object Label2: TLabel
        Left = 327
        Top = 29
        Width = 24
        Height = 12
        Caption = #44592#44036
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clNavy
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object Label1: TLabel
        Left = 448
        Top = 29
        Width = 6
        Height = 12
        Caption = '~'
      end
      object Label3: TLabel
        Left = 303
        Top = 56
        Width = 48
        Height = 12
        Caption = #53945#44540#51068#51088
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clNavy
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object Label4: TLabel
        Left = 591
        Top = 56
        Width = 30
        Height = 12
        Caption = #49457' '#47749
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clNavy
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object Label5: TLabel
        Left = 573
        Top = 29
        Width = 48
        Height = 12
        Caption = #54869#51064#50668#48512
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clNavy
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object Label6: TLabel
        Left = 11
        Top = 56
        Width = 48
        Height = 12
        Caption = #51649#51333#44396#48516
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clNavy
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object Label7: TLabel
        Left = 453
        Top = 56
        Width = 37
        Height = 12
        AutoSize = False
        Caption = '48'#49884#44036
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clNavy
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
      end
      object DTP1: TDateTimePicker
        Left = 357
        Top = 25
        Width = 90
        Height = 22
        Date = 38139.000000000000000000
        Time = 38139.000000000000000000
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clNavy
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        ParentFont = False
        TabOrder = 1
        OnChange = DTP1Change
      end
      object DTP2: TDateTimePicker
        Left = 457
        Top = 25
        Width = 90
        Height = 22
        Date = 38139.000000000000000000
        Time = 38139.000000000000000000
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clNavy
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        ParentFont = False
        TabOrder = 2
        OnChange = DTP1Change
      end
      object RG1: TRadioGroup
        Left = 626
        Top = 16
        Width = 241
        Height = 30
        Columns = 3
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clNavy
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ItemIndex = 0
        Items.Strings = (
          #51204#52404
          #48120#54869#51064
          #54869#51064)
        ParentFont = False
        TabOrder = 3
      end
      object cb_deptcd: TColumnComboBox
        Left = 63
        Top = 24
        Width = 239
        Height = 22
        Color = clWindow
        Ctl3D = True
        Columns = <
          item
            Color = clWindow
            ColumnType = ctText
            Width = 180
            Alignment = taLeftJustify
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = []
          end
          item
            Color = clWindow
            ColumnType = ctText
            Width = 30
            Alignment = taLeftJustify
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = []
          end>
        ComboItems = <>
        EditColumn = -1
        EditHeight = 16
        DropWidth = 239
        DropHeight = 200
        Etched = False
        Flat = False
        FlatParentColor = True
        FlatLineColor = clBlack
        FocusBorder = False
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clNavy
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        GridLines = True
        ItemIndex = -1
        LookupColumn = 0
        ParentCtl3D = False
        ParentFont = False
        ShowItemHint = False
        SortColumn = 0
        Sorted = False
        TabOrder = 0
      end
      object CHK1: TCheckBox
        Left = 495
        Top = 55
        Width = 18
        Height = 13
        TabOrder = 6
      end
      object DTP3: TDateTimePicker
        Left = 357
        Top = 51
        Width = 90
        Height = 22
        Date = 38139.000000000000000000
        Time = 38139.000000000000000000
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clNavy
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        ParentFont = False
        TabOrder = 5
        OnChange = DTP1Change
      end
      object ed_ID: TEdit
        Left = 701
        Top = 51
        Width = 58
        Height = 20
        TabStop = False
        Color = clSilver
        ImeName = #54620#44397#50612'('#54620#44544')'
        MaxLength = 5
        ReadOnly = True
        TabOrder = 8
      end
      object ed_NAME: TEdit
        Left = 625
        Top = 51
        Width = 75
        Height = 20
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clNavy
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        ParentFont = False
        TabOrder = 7
        OnChange = ed_NAMEChange
        OnKeyDown = ed_NAMEKeyDown
      end
      object RG2: TRadioGroup
        Left = 63
        Top = 44
        Width = 148
        Height = 31
        Columns = 2
        ItemIndex = 0
        Items.Strings = (
          #51068#48152#51649
          #45800#49884#44036)
        TabOrder = 4
      end
      object bbt_find: TBitBtn
        Left = 776
        Top = 48
        Width = 90
        Height = 25
        Caption = #51312#54924
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        TabOrder = 9
        OnClick = bbt_findClick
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
    end
    object GroupBox2: TGroupBox
      Left = 3
      Top = 88
      Width = 875
      Height = 43
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clNavy
      Font.Height = -12
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 1
      object Gauge1: TGauge
        Left = 7
        Top = 22
        Width = 493
        Height = 13
        ForeColor = 16576994
        Progress = 0
        Visible = False
      end
      object BitBtn1: TBitBtn
        Left = 506
        Top = 12
        Width = 90
        Height = 25
        Caption = #50676#44592
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        TabOrder = 0
        OnClick = BitBtn1Click
        Glyph.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          20000000000000040000120B0000120B00000000000000000000FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00101010001010
          100010101000101010001010100010101000272A2E0030384000203030002020
          3000101820001010100010101300FFFFFF00FFFFFF00FFFFFF00101010001010
          100070B0D0000090D0000090D0000090D0000090C0001088C0001080B0001080
          B0002078A0002070900010101000FFFFFF00FFFFFF00FFFFFF001010100080C0
          D0001010100080E0FF0060D0FF0050C8FF0050C8FF0040C0F00030B0F00030A8
          F00020A0E0001090D0002068800013131200FFFFFF00FFFFFF001010100080D0
          F0001010100090C0D00070D8FF0060D0FF0060D0FF0050C8FF0050C0FF0040B8
          F00030B0F00030A8F0001088D00010101000FFFFFF00FFFFFF001010100080D8
          F00080C8E0001010100080E0FF0070D0FF0060D8FF0060D0FF0060D0FF0050C8
          FF0040C0F00040B8F00030B0F0002068800026292900FFFFFF001010100090E0
          F00090E0FF00101010001010100070D8FF0060D8FF0060D8FF0060D8FF0060D0
          FF0050D0FF0050C8FF0040B8F00030A0E00013141500FFFFFF001010100090E0
          F000A0E8FF0080C8E0001010100080E0FF0080E0FF0080E0FF0080E0FF0080E0
          FF0080E0FF0080E0FF0070D8FF0070D8FF0050A8D0001716160010101000A0E8
          F000A0E8FF00A0E8FF0010101000101010001010100010101000101010001010
          100010101000101010001010100010101000101010001010100010101000A0E8
          F000A0F0FF00A0E8FF00A0E8FF0080D8FF0060D8FF0060D8FF0060D8FF0060D8
          FF0060D8FF0060D8FF0010101000FFFFFF00FFFFFF00FFFFFF0010101000A0F0
          F000B0F0F000A0F0FF00A0E8FF00A0E8FF0070D8FF0010101000101010001010
          10001010140076462E0076462E0076462E0076462E0076462E0010101000A0D0
          E000B0F0F000B0F0F000A0F0FF00A0E8FF001010100076462E00FDFDFF00FFFF
          FF00FFFFFF00FFFFFF00FBAE8700FBAE870076462E0076462E00FFFFFF001010
          100010101000101010001010100010101000BEC0BB00FBAE870076462E00E6E6
          FF00FBAE8700FBAE870076462E0076462E00FBAE870076462E00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FBAE87007646
          2E0076462E0076462E0076462E00FFFFFF00FBAE870076462E00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FBAE
          8700FBAE8700FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00}
      end
      object BitBtn2: TBitBtn
        Left = 596
        Top = 12
        Width = 90
        Height = 25
        Caption = #51200#51109
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        TabOrder = 1
        OnClick = BitBtn2Click
        Glyph.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          20000000000000040000120B0000120B00000000000000000000FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF003E361B003E36
          1B007F7F7F003E361B007F7F7F007F7F7F003E361B003E361B00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF003E361B003E36
          1B00BFBFBF003E361B00BFBFBF00BFBFBF003E361B003E361B00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF003E361B003E36
          1B00BFBFBF00BFBFBF00BFBFBF00BFBFBF003E361B003E361B00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF003E361B003E36
          1B003E361B003E361B003E361B003E361B003E361B003E361B0052483E005248
          3E0052483E0052483E0052483E0052483E0052483E0052483E003E361B003E36
          1B003E361B003E361B003E361B003E361B003E361B003E361B0052483E00FDF8
          F200FDF8F200FDF8F200FDF8F200FDF8F200FDF8F200FDF8F2003E361B00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF003E361B0052483E00FDF8
          F200FDF8F200FDF8F200FDF8F200FDF8F200FDF8F200FDF8F2003E361B00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF003E361B0052483E00FDF8
          F200C5AC9C00C5AC9C00FDF8F200C5AC9C00C5AC9C0098877A003E361B00FF00
          0000FF000000FF0000009B4C2300FF000000FF0000003E361B0052483E00FDF8
          F200FDF8F200FDF8F200FDF8F200FDF8F200FDF8F200FDF8F200FDF8F2005248
          3E00FFFFFF009B4C2300FBAE87009B4C2300FFFFFF00FFFFFF0052483E00FDF8
          F200C5AC9C00C5AC9C00C5AC9C00C5AC9C00FDF8F200C5AC9C00FDF8F2000000
          00009B4C23009B4C2300FBAE87009B4C23009B4C2300FFFFFF0052483E00FDF8
          F200FDF8F200FDF8F200FDF8F200FDF8F200FDF8F200FDF8F200FDF8F2009B4C
          23009B4C2300FBAE8700FBAE8700FBAE87009B4C23009B4C230052483E00FDF8
          F200C5AC9C00C5AC9C00FDF8F20052483E0052483E0052483E0052483E005248
          3E00FFFFFF009B4C2300FBAE87009B4C2300FFFFFF00FFFFFF0052483E00FDF8
          F200FDF8F200FDF8F200FDF8F20052483E00FDF8F200FDF8F20052483E00FFFF
          FF00FFFFFF009B4C2300FBAE87009B4C2300FFFFFF00FFFFFF0052483E00FDF8
          F200C5AC9C0098877A00FDF8F20052483E00FDF8F20052483E00FFFFFF00FFFF
          FF00FFFFFF009B4C23009B4C23009B4C2300FFFFFF00FFFFFF0052483E00FDF8
          F200FDF8F200FDF8F200FDF8F20052483E0052483E00FFFFFF009B4C23009B4C
          23009B4C23009B4C23009B4C2300FFFFFF00FFFFFF00FFFFFF0052483E005248
          3E0052483E0052483E0052483E0052483E00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00}
      end
      object BitBtn3: TBitBtn
        Left = 776
        Top = 12
        Width = 90
        Height = 25
        Caption = #51333#47308
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        TabOrder = 3
        OnClick = BitBtn3Click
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
      object BitBtn4: TBitBtn
        Left = 686
        Top = 12
        Width = 90
        Height = 25
        Caption = #45796#50868#47196#46300
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clWindowText
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        TabOrder = 2
        OnClick = BitBtn4Click
        Glyph.Data = {
          36040000424D3604000000000000360000002800000010000000100000000100
          20000000000000040000120B0000120B00000000000000000000FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF005786580057865800578658005786
          5800578658005786580057865800578658005786580057865800FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0057865800ECF4ED00EBF3EC00E9F2
          E800E7F0E600E0ECE000D9E8DA00DAE9DB00D8E7D90057865800FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0057865800E1FEE400E3FAE400E2F8
          E500E0F6E30078B27B001E592700304E3500D0EED50057865800FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0057865800E4FFE700768D7700354B
          3800354B3800326C350056915F003B594000D0EED50057865800FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF0057865800F3F9F400F1F7F2006296
          67006AB16F0075C48100276432008BAA8D00D3F2D5005786580052483E005248
          3E0052483E0052483E0052483E0052483E0057865800F8FBF900F7FAF800DBFF
          DC0044834B00569D5E00BDFFBE00E3EEE400E0EBE1005786580052483E00D1B8
          A800D1B8A800D1B8A800D1B8A800D1B8A80057865800FAFDFB00F9FCFA005786
          580095D49C003C8344000E5C0F00E5F0E600E3EEE4005786580052483E00FFEB
          DB00C0A99A00FFFAE900A3887300FFEBDB0057865800E7FFE9007DA37F006BA8
          700066A36B00DBFFE000478A4C0057825700D5FED8005786580052483E00FDED
          E000C1AA9B00FFFAE900A3887300FDEDE00057865800FFFEFF00FDFCFE00FEFE
          FE00FCFCFC00F6F9F70076462E00EEF5EE00ECF3EC005786580052483E00FFF2
          E500C5AC9C00C4AB9B0098877A00FFF2E5005786580057865800578658005786
          58005786580076462E0076462E0076462E00578658005786580052483E00FFFF
          F700FFFEFE00FFFEFE00FFFEFD00FFFDFD00FFFEFE00FFF6E20052483E00FFFF
          FF0076462E0076462E0076462E0076462E0076462E00FFFFFF0052483E00FFFF
          F700FFFEFE00FFFEFD00FFFCF90052483E0052483E0052483E0052483E007646
          2E0076462E0076462E0076462E0076462E0076462E0076462E0052483E00FFFF
          F800DFD0C700DDCFC300FFFDF60052483E00F3DECF00E7D5C40052483E00FFFF
          FF00FFFFFF0076462E00FBAE870076462E00FFFFFF00FFFFFF0052483E00FFFF
          F900FFFFF600FFFFF400FFFDF60052483E00F3DECF0052483E00FFFFF100FFFF
          FF00FFFFFF0076462E00FBAE870076462E00FFFFFF00FFFFFF0052483E00FFFF
          F700FFFFF800FFFFF700FFFEF20052483E0052483E00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF0076462E00FBAE870076462E00FFFFFF00FFFFFF0052483E005248
          3E0052483E0052483E0052483E0052483E00FFFFF400FFFFFF0076462E007646
          2E0076462E0076462E0076462E00FFFFFF00FFFFFF00FFFFFF00}
      end
    end
    object Panel4: TPanel
      Left = 7
      Top = 1
      Width = 107
      Height = 19
      BevelOuter = bvNone
      Caption = #51312#54924#51312#44148
      Color = clNavy
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 2
    end
    object Panel1: TPanel
      Left = 7
      Top = 88
      Width = 144
      Height = 19
      BevelOuter = bvNone
      Caption = #50629#47196#46300' / '#45796#50868#47196#46300
      Color = clNavy
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 3
    end
  end
  object Panel3: TPanel
    Left = 0
    Top = 133
    Width = 880
    Height = 405
    Align = alClient
    BevelOuter = bvNone
    TabOrder = 1
    object sg_Grid: TAdvStringGrid
      Left = 0
      Top = 0
      Width = 880
      Height = 405
      Cursor = crDefault
      Align = alClient
      ColCount = 20
      Ctl3D = False
      DefaultRowHeight = 21
      DefaultDrawing = False
      FixedCols = 0
      RowCount = 5
      FixedRows = 2
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      GridLineWidth = 1
      Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRangeSelect, goDrawFocusSelected, goRowSelect]
      ParentCtl3D = False
      ParentFont = False
      TabOrder = 0
      GridLineColor = clSilver
      ActiveCellShow = False
      ActiveCellFont.Charset = DEFAULT_CHARSET
      ActiveCellFont.Color = clWindowText
      ActiveCellFont.Height = -11
      ActiveCellFont.Name = 'MS Sans Serif'
      ActiveCellFont.Style = [fsBold]
      ActiveCellColor = clGray
      Bands.PrimaryColor = clInfoBk
      Bands.PrimaryLength = 1
      Bands.SecondaryColor = clWindow
      Bands.SecondaryLength = 1
      Bands.Print = False
      AutoNumAlign = False
      AutoSize = False
      VAlignment = vtaTop
      EnhTextSize = False
      EnhRowColMove = True
      SizeWithForm = False
      Multilinecells = False
      DragDropSettings.OleAcceptFiles = True
      DragDropSettings.OleAcceptText = True
      SortSettings.AutoColumnMerge = False
      SortSettings.Column = 0
      SortSettings.Show = False
      SortSettings.IndexShow = False
      SortSettings.IndexColor = clYellow
      SortSettings.Full = True
      SortSettings.SingleColumn = False
      SortSettings.IgnoreBlanks = False
      SortSettings.BlankPos = blFirst
      SortSettings.AutoFormat = True
      SortSettings.Direction = sdAscending
      SortSettings.InitSortDirection = sdAscending
      SortSettings.FixedCols = False
      SortSettings.NormalCellsOnly = False
      SortSettings.Row = 0
      SortSettings.UndoSort = False
      FloatingFooter.Color = clBtnFace
      FloatingFooter.Column = 0
      FloatingFooter.FooterStyle = fsFixedLastRow
      FloatingFooter.Visible = False
      ControlLook.Color = clBlack
      ControlLook.CheckSize = 15
      ControlLook.RadioSize = 10
      ControlLook.ControlStyle = csWinXP
      ControlLook.DropDownAlwaysVisible = False
      ControlLook.FlatButton = False
      ControlLook.ProgressMarginX = 2
      ControlLook.ProgressMarginY = 2
      ControlLook.ProgressXP = False
      EnableBlink = False
      EnableHTML = True
      EnableWheel = True
      Flat = True
      Look = glClassic
      HintColor = clInfoBk
      SelectionColor = 15387318
      SelectionTextColor = clBlack
      SelectionRectangle = False
      SelectionResizer = False
      SelectionRTFKeep = False
      HintShowCells = False
      HintShowLargeText = False
      HintShowSizing = False
      PrintSettings.FooterSize = 0
      PrintSettings.HeaderSize = 0
      PrintSettings.Time = ppNone
      PrintSettings.Date = ppNone
      PrintSettings.DateFormat = 'dd/mm/yyyy'
      PrintSettings.PageNr = ppNone
      PrintSettings.Title = ppNone
      PrintSettings.Font.Charset = DEFAULT_CHARSET
      PrintSettings.Font.Color = clWindowText
      PrintSettings.Font.Height = -11
      PrintSettings.Font.Name = 'MS Sans Serif'
      PrintSettings.Font.Style = []
      PrintSettings.FixedFont.Charset = DEFAULT_CHARSET
      PrintSettings.FixedFont.Color = clWindowText
      PrintSettings.FixedFont.Height = -11
      PrintSettings.FixedFont.Name = 'MS Sans Serif'
      PrintSettings.FixedFont.Style = []
      PrintSettings.HeaderFont.Charset = DEFAULT_CHARSET
      PrintSettings.HeaderFont.Color = clWindowText
      PrintSettings.HeaderFont.Height = -11
      PrintSettings.HeaderFont.Name = 'MS Sans Serif'
      PrintSettings.HeaderFont.Style = []
      PrintSettings.FooterFont.Charset = DEFAULT_CHARSET
      PrintSettings.FooterFont.Color = clWindowText
      PrintSettings.FooterFont.Height = -11
      PrintSettings.FooterFont.Name = 'MS Sans Serif'
      PrintSettings.FooterFont.Style = []
      PrintSettings.Borders = pbSingle
      PrintSettings.BorderStyle = psSolid
      PrintSettings.Centered = True
      PrintSettings.RepeatFixedRows = False
      PrintSettings.RepeatFixedCols = False
      PrintSettings.LeftSize = 0
      PrintSettings.RightSize = 0
      PrintSettings.ColumnSpacing = 0
      PrintSettings.RowSpacing = 0
      PrintSettings.TitleSpacing = 0
      PrintSettings.Orientation = poPortrait
      PrintSettings.PageNumberOffset = 0
      PrintSettings.MaxPagesOffset = 0
      PrintSettings.FixedWidth = 0
      PrintSettings.FixedHeight = 0
      PrintSettings.UseFixedHeight = False
      PrintSettings.UseFixedWidth = False
      PrintSettings.FitToPage = fpNever
      PrintSettings.PageNumSep = '/'
      PrintSettings.NoAutoSize = False
      PrintSettings.NoAutoSizeRow = False
      PrintSettings.PrintGraphics = False
      PrintSettings.UseDisplayFont = True
      HTMLSettings.Width = 100
      HTMLSettings.XHTML = False
      Navigation.AdvanceDirection = adLeftRight
      Navigation.InsertPosition = pInsertBefore
      Navigation.HomeEndKey = heFirstLastColumn
      Navigation.TabToNextAtEnd = False
      Navigation.TabAdvanceDirection = adLeftRight
      ColumnSize.Location = clRegistry
      CellNode.Color = clSilver
      CellNode.ExpandOne = False
      CellNode.NodeColor = clBlack
      CellNode.NodeIndent = 12
      CellNode.ShowTree = True
      MaxEditLength = 0
      Grouping.HeaderColor = clNone
      Grouping.HeaderColorTo = clNone
      Grouping.HeaderTextColor = clNone
      Grouping.MergeHeader = False
      Grouping.MergeSummary = False
      Grouping.Summary = False
      Grouping.SummaryColor = clNone
      Grouping.SummaryColorTo = clNone
      Grouping.SummaryTextColor = clNone
      IntelliPan = ipVertical
      URLColor = clBlue
      URLShow = False
      URLFull = False
      URLEdit = False
      ScrollType = ssNormal
      ScrollColor = clNone
      ScrollWidth = 16
      ScrollSynch = False
      ScrollProportional = False
      ScrollHints = shNone
      OemConvert = False
      FixedFooters = 0
      FixedRightCols = 0
      FixedColWidth = 15
      FixedRowHeight = 21
      FixedRowAlways = True
      FixedFont.Charset = DEFAULT_CHARSET
      FixedFont.Color = clWindowText
      FixedFont.Height = -11
      FixedFont.Name = 'Tahoma'
      FixedFont.Style = [fsBold]
      FixedAsButtons = False
      FloatFormat = '%.2f'
      IntegralHeight = False
      WordWrap = True
      Lookup = False
      LookupCaseSensitive = False
      LookupHistory = False
      BackGround.Top = 0
      BackGround.Left = 0
      BackGround.Display = bdTile
      BackGround.Cells = bcNormal
      Filter = <>
      ColWidths = (
        15
        64
        64
        64
        64
        64
        64
        64
        64
        64
        64
        64
        64
        64
        64
        64
        64
        64
        64
        64)
    end
  end
  object CDSet4: TADOQuery
    Connection = GADMCOS.ADOConn
    Parameters = <>
    Left = 192
    Top = 168
  end
  object OpenDialog1: TOpenDialog
    Filter = #50641#49472#54868#51068'|*.xls'
    Left = 226
    Top = 164
  end
end
