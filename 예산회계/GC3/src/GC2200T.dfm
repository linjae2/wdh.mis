object GC2200S: TGC2200S
  Left = 1784
  Top = 275
  BorderIcons = [biSystemMenu, biMaximize]
  BorderStyle = bsSingle
  Caption = 'GC2200S '#51116#47924#51228#54364' '#52636#47141
  ClientHeight = 548
  ClientWidth = 803
  Color = clBtnFace
  Font.Charset = HANGEUL_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = #44404#47548#52404
  Font.Style = []
  FormStyle = fsMDIChild
  OldCreateOrder = True
  Position = poScreenCenter
  Visible = True
  OnClose = FormClose
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 12
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 803
    Height = 548
    Align = alClient
    BevelInner = bvLowered
    BevelOuter = bvNone
    BorderWidth = 8
    TabOrder = 0
    object Panel2: TPanel
      Left = 9
      Top = 9
      Width = 267
      Height = 466
      Align = alLeft
      BevelInner = bvLowered
      BorderWidth = 8
      TabOrder = 0
      object Label5: TLabel
        Left = 15
        Top = 162
        Width = 61
        Height = 12
        Alignment = taRightJustify
        AutoSize = False
        Caption = #49324#50629#51109
      end
      object Label2: TLabel
        Left = 15
        Top = 95
        Width = 61
        Height = 12
        Alignment = taRightJustify
        AutoSize = False
        Caption = #44592#44036#44396#48516
      end
      object Label3: TLabel
        Left = 15
        Top = 67
        Width = 61
        Height = 12
        Alignment = taRightJustify
        AutoSize = False
        Caption = #44592#51456#45380#46020
      end
      object Label4: TLabel
        Left = 15
        Top = 192
        Width = 61
        Height = 12
        Alignment = taRightJustify
        AutoSize = False
        Caption = #52636#47141#48276#50948
      end
      object Label1: TLabel
        Left = 15
        Top = 127
        Width = 61
        Height = 12
        Alignment = taRightJustify
        AutoSize = False
        Caption = #44592#44036
      end
      object pn_fromto: TPanel
        Left = 81
        Top = 119
        Width = 168
        Height = 28
        BevelOuter = bvNone
        TabOrder = 0
        object lbl_cap: TLabel
          Left = 49
          Top = 8
          Width = 112
          Height = 13
          Caption = #50900' '#48512#53552'       '#50900
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = #44404#47548#52404
          Font.Style = []
          ParentFont = False
        end
        object UpDown2: TUpDown
          Left = 131
          Top = 3
          Width = 15
          Height = 20
          Associate = med_to
          Min = 1
          Max = 12
          Position = 1
          TabOrder = 0
          OnClick = UpDown1Click
        end
        object UpDown1: TUpDown
          Left = 30
          Top = 3
          Width = 15
          Height = 20
          Associate = med_from
          Min = 1
          Max = 12
          Position = 1
          TabOrder = 1
          OnClick = UpDown1Click
        end
        object med_from: TMaskEdit
          Left = 0
          Top = 3
          Width = 30
          Height = 20
          ImeName = #54620#44397#50612'('#54620#44544')'
          MaxLength = 2
          TabOrder = 2
          Text = '1'
          OnChange = med_fromChange
          OnExit = med_fromExit
        end
        object med_to: TMaskEdit
          Left = 101
          Top = 3
          Width = 30
          Height = 20
          ImeName = #54620#44397#50612'('#54620#44544')'
          MaxLength = 2
          TabOrder = 3
          Text = '1'
          OnExit = med_fromExit
        end
      end
      object combx_hospi: TComboBox
        Left = 81
        Top = 159
        Width = 153
        Height = 20
        Style = csDropDownList
        ImeName = #54620#44397#50612'('#54620#44544')'
        ItemHeight = 12
        TabOrder = 1
      end
      object combx_kbn2: TComboBox
        Left = 161
        Top = 90
        Width = 74
        Height = 20
        Style = csDropDownList
        ImeName = #54620#44397#50612'('#54620#44544')'
        ItemHeight = 12
        TabOrder = 2
        Visible = False
        OnChange = combx_kbn2Change
        Items.Strings = (
          '1'#48516#44592
          '2'#48516#44592
          '3'#48516#44592
          '4'#48516#44592)
      end
      object combx_kbn1: TComboBox
        Left = 81
        Top = 90
        Width = 74
        Height = 20
        Style = csDropDownList
        ImeName = #54620#44397#50612'('#54620#44544')'
        ItemHeight = 12
        TabOrder = 3
        OnChange = combx_kbn1Change
        Items.Strings = (
          ' '#50900
          #48516#44592
          #48152#44592
          ' '#45380)
      end
      object med_yr: TMaskEdit
        Left = 81
        Top = 63
        Width = 37
        Height = 20
        EditMask = '####;0;'
        ImeName = #54620#44397#50612'('#54620#44544')'
        MaxLength = 4
        TabOrder = 4
        Text = '1900'
        OnChange = med_yrChange
      end
      object UpDown3: TUpDown
        Left = 118
        Top = 63
        Width = 15
        Height = 20
        Associate = med_yr
        Min = 1900
        Max = 9999
        Position = 1900
        TabOrder = 5
        Thousands = False
        OnClick = UpDown3Click
      end
      object combx_levl: TComboBox
        Left = 81
        Top = 187
        Width = 153
        Height = 20
        Style = csDropDownList
        ImeName = #54620#44397#50612'('#54620#44544')'
        ItemHeight = 12
        TabOrder = 6
        Items.Strings = (
          #50836#50557#49885' - '#47785
          #49345#49464#49885' - '#49464#47785
          #49345#49464#49885' - '#48372#51312#44228#51221)
      end
      object Panel3: TPanel
        Left = 10
        Top = 10
        Width = 247
        Height = 41
        Align = alTop
        Caption = #51116#47924#51228#54364' '#52636#47141' '#51312#44148
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlue
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 7
      end
      object Panel6: TPanel
        Left = 10
        Top = 303
        Width = 247
        Height = 153
        Align = alBottom
        BorderWidth = 8
        TabOrder = 8
        object rg_Excel: TRadioGroup
          Left = 9
          Top = 9
          Width = 229
          Height = 135
          Align = alClient
          ItemIndex = 0
          Items.Strings = (
            #51116#47924#49345#53468#54364
            #49552#51061#44228#49328#49436
            #54633#44228#51092#50529#49884#49328#54364'('#45817#50900#45572#44228')')
          TabOrder = 0
        end
      end
      object Panel7: TPanel
        Left = 10
        Top = 262
        Width = 247
        Height = 41
        Align = alBottom
        Caption = 'Excel '#51200#51109' '#51312#44148
        Font.Charset = HANGEUL_CHARSET
        Font.Color = 4227327
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 9
      end
    end
    object Panel4: TPanel
      Left = 276
      Top = 9
      Width = 518
      Height = 466
      Align = alClient
      BorderWidth = 8
      TabOrder = 1
      object Label6: TLabel
        Left = 9
        Top = 109
        Width = 500
        Height = 15
        Align = alTop
        AutoSize = False
      end
      object Label7: TLabel
        Left = 9
        Top = 224
        Width = 500
        Height = 15
        Align = alTop
        AutoSize = False
      end
      object Label8: TLabel
        Left = 9
        Top = 339
        Width = 500
        Height = 15
        Align = alTop
        AutoSize = False
      end
      object rg_bs: TRadioGroup
        Left = 9
        Top = 9
        Width = 500
        Height = 100
        Align = alTop
        Caption = ' '#9635
        Columns = 2
        Enabled = False
        ItemIndex = 0
        Items.Strings = (
          #48372#44256#49885
          #44228#51221#49885
          #51204#50900' '#48143' '#45817#50900' '#45572#44228
          #45817#50900#51613#44048' '#48143' '#45817#50900#45572#44228
          #51204#44592' '#48143' '#51204#45380#46041#44592' '#45824#48708)
        TabOrder = 0
      end
      object rg_pl: TRadioGroup
        Left = 9
        Top = 124
        Width = 500
        Height = 100
        Align = alTop
        Caption = ' '#9635
        Columns = 2
        Enabled = False
        ItemIndex = 0
        Items.Strings = (
          #48372#44256#49885
          #44228#51221#49885
          #51204#50900' '#48143' '#45817#50900#45572#44228
          #45817#50900#51613#44048' '#48143' '#45817#50900#51092#50529
          #51204#44592' '#48143' '#51204#45380#46041#44592' '#45824#48708)
        TabOrder = 1
      end
      object rg_etc: TRadioGroup
        Left = 9
        Top = 239
        Width = 500
        Height = 100
        Align = alTop
        Caption = ' '#9635
        Columns = 2
        Enabled = False
        ItemIndex = 0
        Items.Strings = (
          #54633#44228#51092#50529#49884#49328#54364'('#45817#50900#54633#44228')'
          #54633#44228#51092#50529#49884#49328#54364'('#45817#50900#45572#44228')'
          #44592#48376#44552#48320#46041#44228#49328#49436)
        TabOrder = 2
      end
      object rg_attach: TRadioGroup
        Left = 9
        Top = 354
        Width = 500
        Height = 97
        Align = alTop
        Caption = ' '#9635
        Columns = 2
        Enabled = False
        ItemIndex = 0
        Items.Strings = (
          #51116#44256#51088#49328#47749#49464#49436
          #50976#54805#51088#49328#47749#49464#49436
          #44048#44032#49345#44033#47749#49464#49436
          #52649#45817#44552#47749#49464#49436
          #51109#44592#52264#51077#44552#47749#49464#49436)
        TabOrder = 3
      end
      object rb_bs: TRadioButton
        Tag = 1
        Left = 38
        Top = 6
        Width = 113
        Height = 17
        Caption = #51116#47924#49345#53468#54364
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clPurple
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 4
        OnClick = ReportChange
      end
      object rb_pl: TRadioButton
        Tag = 2
        Left = 38
        Top = 121
        Width = 113
        Height = 17
        Caption = #49552#51061#44228#49328#49436
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clPurple
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 5
        OnClick = ReportChange
      end
      object rb_etc: TRadioButton
        Tag = 3
        Left = 38
        Top = 239
        Width = 113
        Height = 17
        Caption = #44592#53440' '#51116#47924#51228#54364' '
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clPurple
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 6
        OnClick = ReportChange
      end
      object rb_attach: TRadioButton
        Tag = 4
        Left = 38
        Top = 353
        Width = 113
        Height = 17
        Caption = #48512#49549' '#47749#49464#49436
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clPurple
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = [fsBold]
        ParentFont = False
        TabOrder = 7
        OnClick = ReportChange
      end
    end
    object Panel5: TPanel
      Left = 9
      Top = 475
      Width = 785
      Height = 64
      Align = alBottom
      TabOrder = 2
      object bbt_print: TBitBtn
        Left = 299
        Top = 10
        Width = 150
        Height = 45
        Caption = #51116#47924#51228#54364#52636#47141
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        TabOrder = 0
        OnClick = bbt_printClick
        Glyph.Data = {
          76010000424D7601000000000000760000002800000020000000100000000100
          04000000000000010000130B0000130B00001000000000000000000000000000
          800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00300000000000
          00033FFFFFFFFFFFFFFF0888888888888880777777777777777F088888888888
          8880777777777777777F0000000000000000FFFFFFFFFFFFFFFF0F8F8F8F8F8F
          8F80777777777777777F08F8F8F8F8F8F9F0777777777777777F0F8F8F8F8F8F
          8F807777777777777F7F0000000000000000777777777777777F3330FFFFFFFF
          03333337F3FFFF3F7F333330F0000F0F03333337F77773737F333330FFFFFFFF
          03333337F3FF3FFF7F333330F00F000003333337F773777773333330FFFF0FF0
          33333337F3FF7F3733333330F08F0F0333333337F7737F7333333330FFFF0033
          33333337FFFF7733333333300000033333333337777773333333}
        NumGlyphs = 2
      end
      object BitBtnEND: TBitBtn
        Left = 527
        Top = 10
        Width = 150
        Height = 45
        Caption = #51333#47308'(&X)'
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -13
        Font.Name = #44404#47548#52404
        Font.Style = []
        ParentFont = False
        TabOrder = 1
        OnClick = BitBtnENDClick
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
      object bbt_Excel: TBitBtn
        Left = 82
        Top = 10
        Width = 150
        Height = 45
        Hint = 'EXCEL'#47196' '#51200#51109#54633#45768#45796'.'
        Caption = #50641#49472#51200#51109'(&E)'
        ParentShowHint = False
        ShowHint = True
        TabOrder = 2
        OnClick = bbt_ExcelClick
        Glyph.Data = {
          B6050000424DB605000000000000360000002800000015000000160000000100
          18000000000080050000CE0E0000D80E00000000000000000000BFBFBFBFBFBF
          BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
          BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF00BFBFBFBFBFBF
          BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
          BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF00BFBFBFBFBFBF
          BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
          BF0000FF0000FF7F7F007F7F007F7F007F7F007F7F007F7F00007F7F7F7F7F7F
          7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7F7FBFBF
          BF0000FF0000FFFFFF00FFFF00FFFF00FFFF00FFFFFFBFBFBF00FFFF007F7F00
          7F7F007F7F007F7F007F7F007F7F007F7F007F7F007F7F007F7F000000FF0000
          FF0000FF0000FF0000FF0000FFFFFF00FFFFFFBFBFBFBFBFBF00BFBFBFFFFF00
          7F7F007F7F007F7F007F7F007F7F007F7F007F7F007F7F00BFBFBF0000FF0000
          FF0000FF0000FF0000FF0000FFFFFFFFBFBFBFBFBFBFBFBFBF00BFBFBFBFBFBF
          FFFF007F7F007F7F007F7F007F7F007F7F007F7F00BFBFBF7F7F00FFFF00FFFF
          000000FF0000FFFFFF00FFFFFFBFBFBF7F7F00BFBFBFBFBFBF00BFBFBFBFBFBF
          BFBFBFFFFF007F7F007F7F007F7F007F7F00BFBFBF7F7F00FFFF00FFFF00FFFF
          000000FF0000FFFFFFFFBFBFBF7F7F007F7F007F7F00BFBFBF00BFBFBFBFBFBF
          BFBFBFBFBFBFFFFF007F7F007F7F00BFBFBF7F7F00FFFF00FFFF00FFFF00FFFF
          00FFFF00FFFFFFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF00BFBFBFBFBFBF
          BFBFBFBFBFBFBFBFBFFFFF00BFBFBF7F7F00FFFF00FFFF00FFFF00FFFF00FFFF
          00FFFFFFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF00BFBFBFBFBFBF
          BFBFBFBFBFBFBFBFBFBFBFBF7F7F00FFFF00FFFF00FFFF00FFFF00FFFF00FFFF
          FFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF00BFBFBFBFBFBF
          BFBFBFBFBFBFBFBFBF7F7F00FFFF00FFFF00FFFF00FFFF00FFFF00FFFFFFBFBF
          BF7F7F7FBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF00BFBFBFBFBFBF
          BFBFBFBFBFBF7F7F00FFFF00FFFF00FFFF00FFFF00FFFF00FFFFFFBFBFBF7F7F
          007F7F007F7F7FBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF00BFBFBFBFBFBF
          BFBFBF7F7F00FFFF00FFFF00FFFF00FFFF00FFFF00FFFFFFBFBFBF7F7F007F7F
          007F7F007F7F007F7F7FBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF00BFBFBFBFBFBF
          7F7F00FFFF00FFFF00FFFF00FFFF00FFFF00FFFFFFBFBFBFFFFF007F7F007F7F
          007F7F007F7F007F7F007F7F7FBFBFBFBFBFBFBFBFBFBFBFBF00BFBFBF7F7F00
          FFFF00FFFF00FFFF00FFFF00FFFF00FFFFFFBFBFBFBFBFBFBFBFBFFFFF007F7F
          007F7F007F7F007F7F007F7F007F7F7FBFBFBFBFBFBFBFBFBF007F7F00FFFF00
          FFFF00FFFF00FFFF00FFFF00FFFFFFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFFFFF
          007F7F007F7F007F7F007F7F007F7F007F7F7FBFBFBFBFBFBF00BFBFBFFFFFFF
          FFFFFFFFFFFFFFFFFFFFFFFFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
          BFFFFF00FFFF00FFFF00FFFF00FFFF00FFFF007F7F7FBFBFBF00BFBFBFBFBFBF
          BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
          BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF00BFBFBFBFBFBF
          BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
          BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF00BFBFBFBFBFBF
          BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
          BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF00BFBFBFBFBFBF
          BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF
          BFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBFBF00}
      end
    end
  end
  object pupMnu_Prn: TPopupMenu
    AutoPopup = False
    Left = 142
    Top = 332
    object BS: TMenuItem
      Caption = #51116#47924#49345#53468#54364
      object BS_1: TMenuItem
        Caption = #48372#44256#49885
        OnClick = BS_1Click
      end
      object BS_2: TMenuItem
        Caption = #44228#51221#49885
        OnClick = BS_2Click
      end
      object BS_3: TMenuItem
        Caption = #51204#50900' '#48143' '#45817#50900#45572#44228
        OnClick = BS_3Click
      end
      object BS_4: TMenuItem
        Caption = #45817#50900#51613#44048' '#48143' '#45817#50900#51092#50529
        OnClick = BS_4Click
      end
      object BS_5: TMenuItem
        Caption = #51204#44592' '#48143' '#51204#45380#46041#44592' '#45824#48708
        OnClick = BS_5Click
      end
    end
    object PL: TMenuItem
      Caption = #49552#51061#44228#49328#49436
      object PL_1: TMenuItem
        Caption = #48372#44256#49885
        OnClick = PL_1Click
      end
      object PL_2: TMenuItem
        Caption = #44228#51221#49885
        OnClick = PL_2Click
      end
      object PL_3: TMenuItem
        Caption = #51204#50900' '#48143' '#45817#50900#45572#44228
        OnClick = PL_3Click
      end
      object PL_4: TMenuItem
        Caption = #45817#50900#51613#44048' '#48143' '#45817#50900#51092#50529
        OnClick = PL_4Click
      end
      object PL_5: TMenuItem
        Caption = #51204#44592' '#48143' '#51204#45380#46041#44592' '#45824#48708
        OnClick = PL_5Click
      end
    end
    object GITA: TMenuItem
      Caption = #44592#53440#51116#47924#51228#54364
      object GITA_1: TMenuItem
        Caption = #54633#44228#51092#50529#49884#49328#54364'('#45817#50900#45572#44228')'
        OnClick = GITA_2Click
      end
      object GITA_2: TMenuItem
        Caption = #54633#44228#51092#50529#49884#49328#54364'('#45817#50900#54633#44228')'
        OnClick = GITA_1Click
      end
      object GITA_3: TMenuItem
        Caption = #44592#48376#44552#48320#46041#44228#49328#49436
        OnClick = GITA_3Click
      end
    end
    object LIST: TMenuItem
      Caption = #48512#49549#47749#49464#49436
      object LIST_1: TMenuItem
        Caption = #51116#44256#51088#49328#47749#49464#49436
        OnClick = LIST_1Click
      end
      object LIST_2: TMenuItem
        Caption = #50976#54805#51088#49328#47749#49464#49436
        OnClick = LIST_2Click
      end
      object LIST_3: TMenuItem
        Caption = #44048#44032#49345#44033#47749#49464#49436
        OnClick = LIST_3Click
      end
      object LIST_4: TMenuItem
        Caption = #52649#45817#44552#47749#49464#49436
        OnClick = LIST_4Click
      end
      object LIST_5: TMenuItem
        Caption = #51109#44592#52264#51077#44552#47749#49464#49436
        OnClick = LIST_5Click
      end
    end
  end
  object pupMnu_Excel: TPopupMenu
    Left = 224
    Top = 333
    object Excel_BS: TMenuItem
      Caption = #45824#52264#45824#51312#54364' '
      OnClick = Excel_BSClick
    end
    object Excel_PL: TMenuItem
      Caption = #49552#51061#44228#49328#49436
      OnClick = Excel_PLClick
    end
    object Excel_Etc: TMenuItem
      Caption = #54633#44228#51092#50529#49884#49328#54364'('#45817#50900#45572#44228')'
      OnClick = Excel_EtcClick
    end
  end
  object CDSet1: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      '    SELECT PRE.ACCT_BLN                   ACCT_BLN,'
      '      '#9'    PRE.ACCT_CDNM                  ACCT_CDNM,'
      '      '#9'    PRE.LEVL                       LEVL,'
      '      '#9'    PRE.CD_YN                      CD_YN,'
      
        '      '#9'    (case when PRE.CD_YN='#39'D'#39' then isnull(PRE.TOT_AMT,0) +' +
        ' isnull(CURR.CURR_ADD,0)'
      
        '      '#9'          else isnull(CURR.CURR_DIS,0) end)              ' +
        '            DSUM1,'
      '            (case when PRE.CD_YN='#39'C'#39' then 0'
      
        '      '#9'          else isnull(CURR.CURR_AMT,0) + isnull(PRE.TOT_A' +
        'MT ,0) end) CURR_TOTAMT,'
      '      '#9'    (case when PRE.CD_YN='#39'D'#39' then 0'
      
        '      '#9'          else isnull(CURR.CURR_AMT,0) + isnull(PRE.TOT_A' +
        'MT ,0) end) CURRTOT2,'
      
        '      '#9'    (case when PRE.CD_YN='#39'C'#39' then isnull(PRE.TOT_AMT,0) +' +
        ' isnull(CURR.CURR_ADD,0)'
      
        '      '#9'          else isnull(CURR.CURR_DIS,0) end)              ' +
        '            DSUM2'
      '       FROM'
      
        '        /*------------------------------------------------------' +
        '--------------------#'
      
        '        # '#44228#51221#51032' '#51312#54924#49884#51089#50900' '#51204#44620#51648#51032' '#45572#44228#47484' '#44396#54616#45716' INLINE VIEW                    ' +
        ' #'
      
        '        #-------------------------------------------------------' +
        '-------------------*/'
      
        '        ( SELECT (case when CC.LEVL=0 then CC.ACCT_BLN ||'#39'9'#39' els' +
        'e CC.ACCT_BLN end)  ACCT_BLN,'
      
        '      '#9'         (case when CC.ACCT_CD='#39'4820'#39' then '#39'4810'#39' else CC' +
        '.ACCT_CD end)      ACCT_CD,'
      '      '#9'         (case when CC.LEVL =0 then CC.ACCT_NM ||'#39#52509#44228#39
      
        '      '#9'               else (case when CC.ACCT_CD ='#39'4820'#39' then '#39'4' +
        '810'#39' else CC.ACCT_CD end) ||'
      
        '      '#9'                    replicate('#39' '#39', 9-len(case when CC.ACC' +
        'T_CD ='#39'4820'#39' then '#39'4810'#39' else CC.ACCT_CD end)) ||'
      
        '      '#9'                    (case when CC.ACCT_CD='#39'4820'#39' then '#39#52264#44592 +
        #51060#50900#51060#51061#51081#50668#44552#39' else CC.ACCT_NM end) end)  ACCT_CDNM,'
      '      '#9'         CC.LEVL   LEVL ,'
      '      '#9'         CC.CD_YN  CD_YN,'
      
        '      '#9'         (case  CC.CD_YN when '#39'D'#39' then SUM(isnull(MD_SUM,' +
        '0) - isnull(MC_SUM,0))'
      
        '      '#9'                         when '#39'C'#39' then SUM(isnull(MC_SUM,' +
        '0) - isnull(MD_SUM,0)) end)  TOT_AMT'
      
        '      '#9'   FROM  (SELECT convert(varchar, ACCT_BLN) ACCT_BLN, ACC' +
        'T_CD, ACCT_NM, LEVL, CD_YN'
      '      '#9'            FROM GCCACCTT'
      
        '      '#9'           WHERE (    ((TB_YN = '#39'Y'#39') AND (ACCT_CD != '#39'481' +
        '0'#39') )'
      '      '#9'                   OR (ACCT_CD = '#39'4820'#39') )'
      '      '#9'             AND LEVL <= 3 )   CC ,'
      '      '#9'         (SELECT ACCT_CD, MD_SUM, MC_SUM'
      '       '#9'            FROM GCSSSMNT  B'
      '      '#9'           WHERE FIS_YR      = '#39'2004'#39
      '      '#9'             AND FIS_MONTH   <  '#39'04'#39
      
        '                     AND HOSPI       LIKE  isnull(rtrim('#39#39'), '#39'%'#39 +
        ')'
      '      '#9'             AND MGTITEM1 IS NULL'
      '      '#9'             AND MGTITEM2 IS NULL'
      '      '#9'             AND MGTITEM3 IS NULL)  BB'
      '          WHERE  BB.ACCT_CD =* CC.ACCT_CD'
      
        '      '#9' GROUP BY ACCT_BLN, CC.ACCT_CD , CC.ACCT_NM, CC.LEVL, CC.' +
        'CD_YN  )   PRE,'
      
        '        /*------------------------------------------------------' +
        '--------------------#'
      '        # '#44228#51221#51032' '#45817#54644#45380#46020#50752' '#51204#45380#46020' '#51312#54924#44592#44036'(FROM-TO)'#48156#49373#45236#50669#51012' '#44396#54616#45716' INLINE VIEW  #'
      
        '        #-------------------------------------------------------' +
        '-------------------*/'
      '        ( SELECT ACCT_BLN,  ACCT_CD, ACCT_CDNM, LEVL, CD_YN,'
      '                 SUM(PRE_YR)  PREYR_TOTAMT,'
      '                 SUM(CURR_ADD) CURR_ADD,'
      '                 SUM(CURR_DIS) CURR_DIS,'
      '                 SUM(AMT) CURR_AMT'
      '           FROM'
      
        '               (SELECT  (case when B.LEVL= 0 then B.ACCT_BLN ||'#39 +
        '9'#39' else B.ACCT_BLN end)  ACCT_BLN,'
      
        '      '#9'                (case when B.ACCT_CD='#39'4820'#39' then '#39'4810'#39' e' +
        'lse B.ACCT_CD end)   ACCT_CD,'
      
        '      '#9'                (case when B.LEVL= 0 then B.ACCT_NM ||'#39#52509#44228 +
        #39
      
        '      '#9'                      else (case when B.ACCT_CD ='#39'4820'#39' t' +
        'hen '#39'4810'#39' else B.ACCT_CD end) ||'
      
        '      '#9'                           replicate('#39' '#39', 9-len((case whe' +
        'n B.ACCT_CD ='#39'4820'#39' then '#39'4810'#39' else B.ACCT_CD end))) ||'
      
        '      '#9'                           (case when B.ACCT_CD='#39'4820'#39' th' +
        'en '#39#52264#44592#51060#50900#51060#51061#51081#50668#44552#39' else B.ACCT_NM end) end)  ACCT_CDNM,'
      '      '#9'                B.LEVL   LEVL,'
      '      '#9'                B.CD_YN  CD_YN,'
      '                       (case when A.FIS_YR='#39'2004'#39' then 0'
      
        '      '#9'                      else (case B.CD_YN when '#39'D'#39' then is' +
        'null(MD_SUM,0) -isnull(MC_SUM,0)'
      
        '      '#9'                                         when '#39'C'#39' then is' +
        'null(MC_SUM,0) -isnull(MD_SUM,0) end) end) PRE_YR,'
      
        '      '#9'                (case when A.FIS_YR = convert(varchar, co' +
        'nvert(int, '#39'2004'#39')-1) then 0'
      
        '      '#9'                      else (case when B.CD_YN='#39'D'#39' then is' +
        'null(MD_SUM,0) else isnull(MC_SUM,0) end) end) CURR_ADD,'
      
        '      '#9'                (case when A.FIS_YR=convert(varchar, conv' +
        'ert(int, '#39'2004'#39')-1) then 0'
      
        '      '#9'                      else (case when B.CD_YN='#39'D'#39' then is' +
        'null(MC_SUM,0) else isnull(MD_SUM,0) end) end) CURR_DIS,'
      
        '      '#9'                (case when A.FIS_YR=convert(varchar, conv' +
        'ert(int, '#39'2004'#39')-1) then 0'
      
        '      '#9'                      else (case B.CD_YN when '#39'D'#39' then is' +
        'null(MD_SUM,0) -isnull(MC_SUM,0)'
      
        '      '#9'                                         when '#39'C'#39' then is' +
        'null(MC_SUM,0) -isnull(MD_SUM,0) end) end) AMT'
      
        '      '#9'        FROM  (SELECT convert(varchar, ACCT_BLN) ACCT_BLN' +
        ', ACCT_CD, ACCT_NM, LEVL, CD_YN'
      '      '#9'                 FROM GCCACCTT'
      
        '      '#9'                WHERE (    ((TB_YN = '#39'Y'#39') AND (ACCT_CD !=' +
        ' '#39'4810'#39') )'
      '      '#9'                        OR (ACCT_CD = '#39'4820'#39') )'
      '      '#9'                  AND LEVL <= 3 ) B,'
      '      '#9'              GCSSSMNT  A'
      
        '      '#9'       WHERE  A.FIS_YR      BETWEEN convert(varchar, conv' +
        'ert(int, '#39'2004'#39')-1)  AND '#39'2004'#39
      '      '#9'         AND  A.FIS_MONTH   BETWEEN '#39'04'#39' AND  '#39'05'#39
      '                AND  A.HOSPI       LIKE isnull(rtrim('#39#39'), '#39'%'#39')'
      '      '#9'         AND  B.ACCT_CD       = A.ACCT_CD'
      '      '#9'         AND  A.MGTITEM1     IS NULL'
      '      '#9'         AND  A.MGTITEM2     IS NULL'
      '                AND  A.MGTITEM3     IS NULL ) KK'
      
        '              GROUP BY ACCT_BLN, ACCT_CD, ACCT_CDNM, LEVL, CD_YN' +
        '  ) CURR'
      '      WHERE CURR.ACCT_CD =*'#9' PRE.ACCT_CD'
      '  ORDER BY PRE.ACCT_CD')
    Left = 28
    Top = 231
    object CDSet1DSUM1: TBCDField
      DisplayLabel = #45817#50900#54633#44228
      FieldName = 'DSUM1'
      Precision = 32
      Size = 2
    end
    object CDSet1CURR_TOTAMT: TBCDField
      DisplayLabel = #45817#50900#47568#51092#50529
      FieldName = 'CURR_TOTAMT'
      Precision = 32
      Size = 2
    end
    object CDSet1ACCT_CDNM: TStringField
      DisplayLabel = #44228#51221#44284#47785
      FieldName = 'ACCT_CDNM'
      Size = 290
    end
    object CDSet1ACCT_BLN: TStringField
      FieldName = 'ACCT_BLN'
      Visible = False
      Size = 31
    end
    object CDSet1LEVL: TIntegerField
      FieldName = 'LEVL'
      Visible = False
    end
    object CDSet1CD_YN: TStringField
      FieldName = 'CD_YN'
      Visible = False
      Size = 1
    end
    object CDSet1CURRTOT2: TBCDField
      DisplayLabel = #45817#50900#47568#51092#50529
      FieldName = 'CURRTOT2'
      Precision = 32
      Size = 2
    end
    object CDSet1DSUM2: TBCDField
      DisplayLabel = #45817#50900#54633#44228
      FieldName = 'DSUM2'
      Precision = 32
      Size = 2
    end
  end
  object CDSetBS: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      '/*gca_d_02.sql  gca_sel_GCSSSMNT_5*/'
      ''
      
        '     SELECT  PRE.ACCT_BLN                      ACCT_BLN,        ' +
        '                                             /* '#44228#51221#44396#48516'         */'
      
        '             PRE.ACCT_CDNM                     ACCT_CDNM,       ' +
        '                                             /* '#44228#51221#53076#46300#47749'       */'
      
        '             PRE.LEVL                          LEVL,            ' +
        '                                             /* '#44228#51221' LEVL        *' +
        '/'
      
        '             PRE.CD_YN                         CD_YN,           ' +
        '                                             /* '#52264#45824#44396#48516'         */'
      
        '             isnull(CURR.PREYR_AMT,0) + isnull(PRE.PREYR_AMT ,0)' +
        ' PREYR_TOTAMT,                               /* '#51204#44592#45817#50900#47568#45572#44228'   */'
      
        '             isnull(CURR.PREYR_AMT,0)          PREYR_AMT,       ' +
        '                                             /* '#51204#44592#45817#50900#48156#49373#50529'   */'
      
        '             isnull(PRE.CURYR_AMT ,0)          PRE_TOTAMT,      ' +
        '                                             /* '#45817#44592#51204#50900#51060#50900'     */'
      
        '             isnull(CURR.CURR_ADD,0)           CURR_ADD,        ' +
        '                                             /* '#45817#50900#51613#44032'         */'
      
        '             isnull(CURR.CURR_DIS,0)           CURR_DIS,        ' +
        '                                             /* '#45817#50900#44048#49548'         */'
      
        '             isnull(CURR.CURR_AMT,0)           CURR_AMT,        ' +
        '                                             /* '#45817#50900#48156#49373#50529'       */'
      
        '             isnull(CURR.CURR_AMT,0) + isnull(PRE.CURYR_AMT ,0) ' +
        'CURR_TOTAMT                                  /* '#45817#44592#45817#50900#47568' '#45572#44228'  */'
      '      FROM'
      
        '        /*------------------------------------------------------' +
        '-------------------'
      '          '#44228#51221#51032' '#51312#54924#49884#51089#50900' '#51204#44620#51648#51032' '#45572#44228#47484' '#44396#54616#45716' INLINE VIEW'
      
        '         -------------------------------------------------------' +
        '------------------*/'
      
        '        ( SELECT (case when CC.LEVL=0 then convert(varchar,CC.AC' +
        'CT_BLN)||'#39'9'#39' else convert(varchar,CC.ACCT_BLN) end)  ACCT_BLN,'
      '                 CC.ACCT_CD  ACCT_CD,'
      
        '                 (case when CC.LEVL=0 then CC.ACCT_NM ||'#39#52509#44228#39' els' +
        'e CC.ACCT_CD||replicate('#39' '#39', 9-len(CC.ACCT_CD))|| CC.ACCT_NM end' +
        ')  ACCT_CDNM,'
      '                 CC.LEVL   LEVL ,'
      '                 CC.CD_YN  CD_YN,'
      
        '                 (case CC.CD_YN when '#39'D'#39' then isnull(PREYR_MDSUM' +
        ',0) - isnull(PREYR_MCSUM,0)'
      
        '                                when '#39'C'#39' then isnull(PREYR_MCSUM' +
        ',0) - isnull(PREYR_MDSUM,0) end)  PREYR_AMT,'
      
        '                 (case CC.CD_YN when '#39'D'#39' then isnull(CURYR_MDSUM' +
        ',0) - isnull(CURYR_MCSUM,0)'
      
        '                                when '#39'C'#39' then isnull(CURYR_MCSUM' +
        ',0) - isnull(CURYR_MDSUM,0) end)  CURYR_AMT'
      
        '           FROM  GCCACCTT  CC , (SELECT ACCT_CD, SUM((case when ' +
        'FIS_YR ='#39'2004'#39' then 0 else MD_SUM end)) PREYR_MDSUM ,'
      
        '                                                 SUM((case when ' +
        'FIS_YR ='#39'2004'#39' then 0 else MC_SUM end)) PREYR_MCSUM ,'
      
        '                                                 SUM((case when ' +
        'FIS_YR ='#39'2004'#39' then MD_SUM else 0 end)) CURYR_MDSUM ,'
      
        '                                                 SUM((case when ' +
        'FIS_YR ='#39'2004'#39' then MC_SUM else 0 end)) CURYR_MCSUM'
      '                                   FROM GCSSSMNT  B'
      
        '                                  WHERE FIS_YR      IN ( '#39'2004'#39',' +
        ' convert(varchar,convert(int,'#39'2004'#39') -1) )'
      '                                    AND FIS_MONTH   <  '#39'04'#39
      
        '                                    AND HOSPI  LIKE isnull(rtrim' +
        '('#39#39'),'#39'%'#39')'
      '                                    AND MGTITEM1 IS NULL'
      '                                    AND MGTITEM2 IS NULL'
      '                                    AND MGTITEM3 IS NULL'
      '                               GROUP BY ACCT_CD    )  BB'
      '          WHERE  BB.ACCT_CD =* CC.ACCT_CD'
      '            AND  CC.LEVL <= 3'
      '            AND  BS_YN   = '#39'Y'#39' )   PRE,'
      
        '        /*------------------------------------------------------' +
        '------------------'
      '          '#44228#51221#51032' '#45817#54644#45380#46020#50752' '#51204#45380#46020' '#51312#54924#44592#44036'(FROM-TO)'#48156#49373#45236#50669#51012' '#44396#54616#45716' INLINE VIEW'
      
        '          ------------------------------------------------------' +
        '------------------*/'
      '        ( SELECT ACCT_BLN ,  ACCT_CD, ACCT_CDNM, LEVL, CD_YN,'
      '                 SUM(PRE_YR)   PREYR_AMT,'
      '                 SUM(CURR_ADD) CURR_ADD,'
      '                 SUM(CURR_DIS) CURR_DIS,'
      '                 SUM(AMT)      CURR_AMT'
      '           FROM'
      
        '                (SELECT (case when B.LEVL=0 then convert(varchar' +
        ',B.ACCT_BLN)||'#39'9'#39' else convert(varchar,B.ACCT_BLN) end)  ACCT_BL' +
        'N,'
      '                        B.ACCT_CD    ACCT_CD,'
      
        '                       (case when B.LEVL=0 then B.ACCT_NM ||'#39#52509#44228#39 +
        ' else B.ACCT_CD||replicate('#39' '#39', 9-len(B.ACCT_CD))|| B.ACCT_NM en' +
        'd)  ACCT_CDNM,'
      '                        B.LEVL   LEVL,'
      '                        B.CD_YN  CD_YN,'
      '                        (case when  A.FIS_YR = '#39'2004'#39' then 0'
      
        '                              else (case B.CD_YN when '#39'D'#39' then i' +
        'snull(MD_SUM,0) -isnull(MC_SUM,0)'
      
        '                                                 when '#39'C'#39' then i' +
        'snull(MC_SUM,0) -isnull(MD_SUM,0) end) end) PRE_YR,'
      ''
      
        '                        (case when  A.FIS_YR= convert(varchar,co' +
        'nvert(int,'#39'2004'#39')-1) then 0'
      
        '                              else (case B.CD_YN when '#39'D'#39' then i' +
        'snull(MD_SUM,0) else isnull(MC_SUM,0) end) end) CURR_ADD,'
      ''
      
        '                        (case when  A.FIS_YR= convert(varchar,co' +
        'nvert(int,'#39'2004'#39')-1) then 0'
      
        '                              else (case B.CD_YN when '#39'D'#39' then i' +
        'snull(MC_SUM,0) else isnull(MD_SUM,0) end) end) CURR_DIS,'
      ''
      
        '                        (case when  A.FIS_YR= convert(varchar,co' +
        'nvert(int,'#39'2004'#39')-1) then 0'
      
        '                              else (case B.CD_YN when '#39'D'#39' then i' +
        'snull(MD_SUM,0) -isnull(MC_SUM,0)'
      
        '                                                 when '#39'C'#39' then i' +
        'snull(MC_SUM,0) -isnull(MD_SUM,0) end) end) AMT'
      '                  FROM GCCACCTT B, GCSSSMNT  A'
      
        '                 WHERE A.FIS_YR      BETWEEN convert(varchar,con' +
        'vert(int,'#39'2004'#39')-1)  AND '#39'2004'#39
      '                   AND A.FIS_MONTH   BETWEEN '#39'04'#39' AND  '#39'05'#39
      '                   AND A.HOSPI LIKE  isnull(rtrim('#39#39'),'#39'%'#39')'
      '                   AND B.LEVL    <= 3'
      '                   AND BS_YN = '#39'Y'#39
      '                   AND B.ACCT_CD       = A.ACCT_CD'
      '                   AND A.MGTITEM1     IS NULL'
      '                   AND A.MGTITEM2     IS NULL'
      
        '                   AND A.MGTITEM3     IS NULL                   ' +
        '     )  KK'
      
        '              GROUP BY ACCT_BLN, ACCT_CD, ACCT_CDNM, LEVL, CD_YN' +
        '  ) CURR'
      '      WHERE CURR.ACCT_CD  =* PRE.ACCT_CD'
      '  ORDER BY ACCT_BLN, ACCT_CDNM')
    Left = 83
    Top = 236
    object CDSetBSACCT_CDNM: TStringField
      DisplayLabel = #44228#51221#44284#47785
      FieldName = 'ACCT_CDNM'
      Size = 290
    end
    object CDSetBSPRE_TOTAMT: TBCDField
      DisplayLabel = #51204#50900#47568' '#45572#44228
      FieldName = 'PRE_TOTAMT'
      Precision = 32
      Size = 2
    end
    object CDSetBSCURR_ADD: TBCDField
      DisplayLabel = #45817#50900' '#51613#44032
      FieldName = 'CURR_ADD'
      Precision = 32
      Size = 2
    end
    object CDSetBSCURR_DIS: TBCDField
      DisplayLabel = #45817#50900#44048#49548
      FieldName = 'CURR_DIS'
      Precision = 32
      Size = 2
    end
    object CDSetBSCURR_AMT: TBCDField
      DisplayLabel = #45817#50900
      FieldName = 'CURR_AMT'
      Precision = 32
      Size = 2
    end
    object CDSetBSCURR_TOTAMT: TBCDField
      DisplayLabel = #45817#50900#47568#45572#44228
      FieldName = 'CURR_TOTAMT'
      Precision = 32
      Size = 2
    end
    object CDSetBSCD_YN: TStringField
      FieldName = 'CD_YN'
      Visible = False
      Size = 1
    end
    object CDSetBSLEVL: TIntegerField
      FieldName = 'LEVL'
      Visible = False
    end
    object CDSetBSACCT_BLN: TStringField
      FieldName = 'ACCT_BLN'
      Visible = False
      Size = 31
    end
    object CDSetBSPREYR_AMT: TBCDField
      FieldName = 'PREYR_AMT'
      Visible = False
      Precision = 32
      Size = 2
    end
    object CDSetBSPREYR_TOTAMT: TBCDField
      FieldName = 'PREYR_TOTAMT'
      Visible = False
      Precision = 32
      Size = 2
    end
  end
  object CDSetPL: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    CursorType = ctStatic
    Parameters = <>
    SQL.Strings = (
      '/*gca_d_02.sql  gca_sel_GCSSSMNT_4*/'
      ''
      
        '     SELECT  PRE.ACCT_BLN                      ACCT_BLN,        ' +
        '                                             /* '#44228#51221#44396#48516'         */'
      
        '             PRE.ACCT_CDNM                     ACCT_CDNM,       ' +
        '                                             /* '#44228#51221#53076#46300#47749'       */'
      
        '             PRE.LEVL                          LEVL,            ' +
        '                                             /* '#44228#51221' LEVL        *' +
        '/'
      
        '             PRE.CD_YN                         CD_YN,           ' +
        '                                             /* '#52264#45824#44396#48516'         */'
      
        '             isnull(CURR.PREYR_AMT,0) + isnull(PRE.PREYR_AMT ,0)' +
        ' PREYR_TOTAMT,                               /* '#51204#44592#45817#50900#47568#45572#44228'   */'
      
        '             isnull(CURR.PREYR_AMT,0)          PREYR_AMT,       ' +
        '                                             /* '#51204#44592#45817#50900#48156#49373#50529'   */'
      
        '             isnull(PRE.CURYR_AMT ,0)          PRE_TOTAMT,      ' +
        '                                             /* '#45817#44592#51204#50900#51060#50900'     */'
      
        '             isnull(CURR.CURR_ADD,0)           CURR_ADD,        ' +
        '                                             /* '#45817#50900#51613#44032'         */'
      
        '             isnull(CURR.CURR_DIS,0)           CURR_DIS,        ' +
        '                                             /* '#45817#50900#44048#49548'         */'
      
        '             isnull(CURR.CURR_AMT,0)           CURR_AMT,        ' +
        '                                             /* '#45817#50900#48156#49373#50529'       */'
      
        '             isnull(CURR.CURR_AMT,0) + isnull(PRE.CURYR_AMT ,0) ' +
        'CURR_TOTAMT                                  /* '#45817#44592#45817#50900#47568' '#45572#44228'  */'
      '      FROM'
      
        '        /*------------------------------------------------------' +
        '-------------------'
      '          '#44228#51221#51032' '#51312#54924#49884#51089#50900' '#51204#44620#51648#51032' '#45572#44228#47484' '#44396#54616#45716' INLINE VIEW'
      
        '         -------------------------------------------------------' +
        '------------------*/'
      
        '        ( SELECT (case when CC.LEVL=0 then convert(varchar,CC.AC' +
        'CT_BLN)||'#39'9'#39' else convert(varchar,CC.ACCT_BLN) end)  ACCT_BLN,'
      '                 CC.ACCT_CD  ACCT_CD,'
      
        '                 (case when CC.LEVL=0 then CC.ACCT_NM ||'#39#52509#44228#39' els' +
        'e CC.ACCT_CD||replicate('#39' '#39', 9-len(CC.ACCT_CD))|| CC.ACCT_NM end' +
        ')  ACCT_CDNM,'
      '                 CC.LEVL   LEVL ,'
      '                 CC.CD_YN  CD_YN,'
      
        '                 (case CC.CD_YN when '#39'D'#39' then isnull(PREYR_MDSUM' +
        ',0) - isnull(PREYR_MCSUM,0)'
      
        '                                when '#39'C'#39' then isnull(PREYR_MCSUM' +
        ',0) - isnull(PREYR_MDSUM,0) end)  PREYR_AMT,'
      
        '                 (case CC.CD_YN when '#39'D'#39' then isnull(CURYR_MDSUM' +
        ',0) - isnull(CURYR_MCSUM,0)'
      
        '                                when '#39'C'#39' then isnull(CURYR_MCSUM' +
        ',0) - isnull(CURYR_MDSUM,0) end)  CURYR_AMT'
      
        '           FROM  GCCACCTT  CC , (SELECT ACCT_CD, SUM((case when ' +
        'FIS_YR ='#39'2004'#39' then 0 else MD_SUM end)) PREYR_MDSUM ,'
      
        '                                                 SUM((case when ' +
        'FIS_YR ='#39'2004'#39' then 0 else MC_SUM end)) PREYR_MCSUM ,'
      
        '                                                 SUM((case when ' +
        'FIS_YR ='#39'2004'#39' then MD_SUM else 0 end)) CURYR_MDSUM ,'
      
        '                                                 SUM((case when ' +
        'FIS_YR ='#39'2004'#39' then MC_SUM else 0 end)) CURYR_MCSUM'
      '                                   FROM GCSSSMNT  B'
      
        '                                  WHERE FIS_YR      IN ( '#39'2004'#39',' +
        ' convert(varchar,convert(int,'#39'2004'#39') -1) )'
      '                                    AND FIS_MONTH   <  '#39'04'#39
      
        '                                    AND HOSPI  LIKE isnull(rtrim' +
        '('#39#39'),'#39'%'#39')'
      '                                    AND MGTITEM1 IS NULL'
      '                                    AND MGTITEM2 IS NULL'
      '                                    AND MGTITEM3 IS NULL'
      '                               GROUP BY ACCT_CD    )  BB'
      '          WHERE  BB.ACCT_CD =* CC.ACCT_CD            '
      '            AND  CC.LEVL BETWEEN 1 and 3'
      '            AND  CC.PL_YN   = '#39'Y'#39' )   PRE,'
      
        '        /*------------------------------------------------------' +
        '------------------'
      '          '#44228#51221#51032' '#45817#54644#45380#46020#50752' '#51204#45380#46020' '#51312#54924#44592#44036'(FROM-TO)'#48156#49373#45236#50669#51012' '#44396#54616#45716' INLINE VIEW'
      
        '          ------------------------------------------------------' +
        '------------------*/'
      '        ( SELECT ACCT_CD, '
      '                 (ACCT_CD || '#39' '#39' || ACCT_NM) ACCT_NM, '
      '                 LEVL, '
      '                 CD_YN,'
      '                 SUM(PRE_YR)   PREYR_AMT,'
      '                 SUM(CURR_ADD) CURR_ADD,'
      '                 SUM(CURR_DIS) CURR_DIS,'
      '                 SUM(AMT)      CURR_AMT'
      '           FROM'
      '                (SELECT B.ACCT_CD    ACCT_CD,   '#9'              '
      '                        B.ACCT_NM    ACCT_NM, '
      '                        B.LEVL   LEVL,'
      '                        B.CD_YN  CD_YN,'
      '                        (case when  A.FIS_YR = '#39'2004'#39' then 0'
      
        '                              else (case B.CD_YN when '#39'D'#39' then i' +
        'snull(MD_SUM,0) -isnull(MC_SUM,0)'
      
        '                                                 when '#39'C'#39' then i' +
        'snull(MC_SUM,0) -isnull(MD_SUM,0) end) end) PRE_YR,'
      ''
      
        '                        (case when  A.FIS_YR= convert(varchar,co' +
        'nvert(int,'#39'2004'#39')-1) then 0'
      
        '                              else (case B.CD_YN when '#39'D'#39' then i' +
        'snull(MD_SUM,0) else isnull(MC_SUM,0) end) end) CURR_ADD,'
      ''
      
        '                        (case when  A.FIS_YR= convert(varchar,co' +
        'nvert(int,'#39'2004'#39')-1) then 0'
      
        '                              else (case B.CD_YN when '#39'D'#39' then i' +
        'snull(MC_SUM,0) else isnull(MD_SUM,0) end) end) CURR_DIS,'
      ''
      
        '                        (case when  A.FIS_YR= convert(varchar,co' +
        'nvert(int,'#39'2004'#39')-1) then 0'
      
        '                              else (case B.CD_YN when '#39'D'#39' then i' +
        'snull(MD_SUM,0) -isnull(MC_SUM,0)'
      
        '                                                 when '#39'C'#39' then i' +
        'snull(MC_SUM,0) -isnull(MD_SUM,0) end) end) AMT'
      '                  FROM GCCACCTT B, GCSSSMNT  A'
      
        '                 WHERE A.FIS_YR      BETWEEN convert(varchar,con' +
        'vert(int,'#39'2004'#39')-1)  AND '#39'2004'#39
      '                   AND A.FIS_MONTH   BETWEEN '#39'04'#39' AND  '#39'05'#39
      '                   AND A.HOSPI LIKE  isnull(rtrim('#39#39'),'#39'%'#39')'
      '                   AND B.LEVL BETWEEN 1 and 3'
      '                   AND BS_YN = '#39'Y'#39
      '                   AND B.ACCT_CD       = A.ACCT_CD'
      '                   AND A.MGTITEM1     IS NULL'
      '                   AND A.MGTITEM2     IS NULL'
      
        '                   AND A.MGTITEM3     IS NULL                   ' +
        '     )  KK'
      '              GROUP BY  ACCT_CD, ACCT_NM, LEVL, CD_YN ) CURR'
      '      WHERE CURR.ACCT_CD  =* PRE.ACCT_CD'
      '  ORDER BY ACCT_CDNM')
    Left = 134
    Top = 236
    object CDSetPLACCT_CDNM: TStringField
      DisplayLabel = #44228#51221#44284#47785
      FieldName = 'ACCT_CDNM'
      Size = 290
    end
    object CDSetPLPRE_TOTAMT: TBCDField
      DisplayLabel = #51204#50900#47568#45572#44228
      FieldName = 'PRE_TOTAMT'
      Precision = 32
      Size = 2
    end
    object CDSetPLCURR_ADD: TBCDField
      DisplayLabel = #45817#50900#51613#44032
      FieldName = 'CURR_ADD'
      Precision = 32
      Size = 2
    end
    object CDSetPLCURR_DIS: TBCDField
      DisplayLabel = #45817#50900#44048#49548
      FieldName = 'CURR_DIS'
      Precision = 32
      Size = 2
    end
    object CDSetPLCURR_AMT: TBCDField
      DisplayLabel = #45817#50900
      FieldName = 'CURR_AMT'
      Precision = 32
      Size = 2
    end
    object CDSetPLCURR_TOTAMT: TBCDField
      DisplayLabel = #45817#50900#47568#45572#44228
      FieldName = 'CURR_TOTAMT'
      Precision = 32
      Size = 2
    end
    object CDSetPLCD_YN: TStringField
      FieldName = 'CD_YN'
      Visible = False
      Size = 1
    end
    object CDSetPLLEVL: TIntegerField
      FieldName = 'LEVL'
      Visible = False
    end
    object CDSetPLACCT_BLN: TStringField
      FieldName = 'ACCT_BLN'
      Visible = False
      Size = 31
    end
    object CDSetPLPREYR_AMT: TBCDField
      FieldName = 'PREYR_AMT'
      Visible = False
      Precision = 32
      Size = 2
    end
    object CDSetPLPREYR_TOTAMT: TBCDField
      FieldName = 'PREYR_TOTAMT'
      Visible = False
      Precision = 32
      Size = 2
    end
  end
end
