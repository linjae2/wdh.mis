object GC3200S: TGC3200S
  Left = 74
  Top = 117
  BorderIcons = [biSystemMenu, biMaximize]
  BorderStyle = bsNone
  Caption = 'GC3200S '#51088#44552#49688#51648#51068'('#50900')'#48372' '#44288#47532
  ClientHeight = 601
  ClientWidth = 999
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
  object Panel2: TPanel
    Left = 0
    Top = 36
    Width = 999
    Height = 523
    Align = alClient
    BevelOuter = bvNone
    BorderWidth = 8
    TabOrder = 2
    object pc_1: TPageControl
      Left = 8
      Top = 8
      Width = 983
      Height = 507
      ActivePage = ts_dd
      Align = alClient
      Style = tsFlatButtons
      TabOrder = 0
      OnChange = pc_1Change
      object ts_dd: TTabSheet
        Caption = #51088#44552#49688#51648#51068#48372
        object sgd_data1: TStringGrid
          Left = 0
          Top = 0
          Width = 975
          Height = 117
          Align = alTop
          ColCount = 6
          DefaultColWidth = 13
          DefaultRowHeight = 18
          RowCount = 10
          Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRowSelect]
          TabOrder = 0
          OnDrawCell = sgd_data1DrawCell
          ColWidths = (
            7
            304
            159
            159
            159
            158)
        end
        object sgd_data2: TStringGrid
          Left = 0
          Top = 142
          Width = 975
          Height = 115
          Align = alClient
          ColCount = 8
          DefaultColWidth = 13
          DefaultRowHeight = 18
          RowCount = 10
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = []
          Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRowSelect]
          ParentFont = False
          TabOrder = 1
          OnDrawCell = sgd_data2DrawCell
          ColWidths = (
            8
            77
            199
            25
            159
            159
            160
            157)
        end
        object sgd_data3: TStringGrid
          Left = 0
          Top = 373
          Width = 975
          Height = 79
          Align = alBottom
          ColCount = 8
          DefaultColWidth = 13
          DefaultRowHeight = 18
          RowCount = 10
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = []
          Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRowSelect]
          ParentFont = False
          TabOrder = 2
          OnDrawCell = sgd_data3DrawCell
          ColWidths = (
            8
            77
            199
            25
            160
            158
            158
            157)
        end
        object sgd_data4: TStringGrid
          Left = 0
          Top = 257
          Width = 975
          Height = 91
          Align = alBottom
          ColCount = 8
          DefaultColWidth = 13
          DefaultRowHeight = 18
          RowCount = 10
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = []
          Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRowSelect]
          ParentFont = False
          TabOrder = 3
          Visible = False
          OnDrawCell = sgd_data4DrawCell
          ColWidths = (
            8
            77
            199
            25
            160
            158
            160
            157)
        end
        object Panel21: TPanel
          Left = 0
          Top = 452
          Width = 975
          Height = 25
          Align = alBottom
          BevelOuter = bvNone
          TabOrder = 4
          object Panel19: TPanel
            Left = 793
            Top = 0
            Width = 157
            Height = 25
            Align = alLeft
            Alignment = taRightJustify
            BevelOuter = bvLowered
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 0
          end
          object Panel16: TPanel
            Left = 316
            Top = 0
            Width = 159
            Height = 25
            Align = alLeft
            Alignment = taRightJustify
            BevelOuter = bvLowered
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 1
          end
          object Panel17: TPanel
            Left = 475
            Top = 0
            Width = 159
            Height = 25
            Align = alLeft
            Alignment = taRightJustify
            BevelOuter = bvLowered
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 2
          end
          object Panel18: TPanel
            Left = 634
            Top = 0
            Width = 159
            Height = 25
            Align = alLeft
            Alignment = taRightJustify
            BevelOuter = bvLowered
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 3
          end
          object Panel24: TPanel
            Left = 0
            Top = 0
            Width = 316
            Height = 25
            Align = alLeft
            Alignment = taRightJustify
            BevelOuter = bvNone
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 4
          end
        end
        object Panel22: TPanel
          Left = 0
          Top = 348
          Width = 975
          Height = 25
          Align = alBottom
          BevelOuter = bvNone
          TabOrder = 5
          object Panel15: TPanel
            Left = 795
            Top = 0
            Width = 159
            Height = 25
            Align = alLeft
            Alignment = taRightJustify
            BevelOuter = bvLowered
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 0
          end
          object Panel14: TPanel
            Left = 634
            Top = 0
            Width = 161
            Height = 25
            Align = alLeft
            Alignment = taRightJustify
            BevelOuter = bvLowered
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 1
          end
          object Panel12: TPanel
            Left = 315
            Top = 0
            Width = 160
            Height = 25
            Align = alLeft
            Alignment = taRightJustify
            BevelOuter = bvLowered
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 2
          end
          object Panel13: TPanel
            Left = 475
            Top = 0
            Width = 159
            Height = 25
            Align = alLeft
            Alignment = taRightJustify
            BevelOuter = bvLowered
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 3
          end
          object Panel25: TPanel
            Left = 0
            Top = 0
            Width = 315
            Height = 25
            Align = alLeft
            Alignment = taRightJustify
            BevelOuter = bvNone
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 4
          end
        end
        object Panel23: TPanel
          Left = 0
          Top = 117
          Width = 975
          Height = 25
          Align = alTop
          BevelOuter = bvNone
          TabOrder = 6
          object Panel8: TPanel
            Left = 0
            Top = 0
            Width = 315
            Height = 25
            Align = alLeft
            BevelOuter = bvLowered
            Caption = #51088' '#44552' '#49688' '#51648' '#52509' '#44228
            Color = clSilver
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 0
          end
          object pn_pre_totsum: TPanel
            Left = 315
            Top = 0
            Width = 160
            Height = 25
            Align = alLeft
            Alignment = taRightJustify
            BevelOuter = bvLowered
            Color = clSilver
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 1
          end
          object pn_dsum: TPanel
            Left = 475
            Top = 0
            Width = 160
            Height = 25
            Align = alLeft
            Alignment = taRightJustify
            BevelOuter = bvLowered
            Color = clSilver
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 2
          end
          object pn_csum: TPanel
            Left = 635
            Top = 0
            Width = 160
            Height = 25
            Align = alLeft
            Alignment = taRightJustify
            BevelOuter = bvLowered
            Color = clSilver
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 3
          end
          object pn_curr_totsum: TPanel
            Left = 795
            Top = 0
            Width = 159
            Height = 25
            Align = alLeft
            Alignment = taRightJustify
            BevelOuter = bvLowered
            Color = clSilver
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = #44404#47548#52404
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 4
          end
        end
      end
      object ts_mm: TTabSheet
        Caption = #51088#44552#49688#51648#50900#48372
        ImageIndex = 3
        object PageControl1: TPageControl
          Left = 0
          Top = 0
          Width = 975
          Height = 477
          ActivePage = ts_MM_1
          Align = alClient
          MultiLine = True
          TabOrder = 0
          object ts_MM_1: TTabSheet
            Caption = #49688#51077#54788#54889
            object sgd_mm1: TStringGrid
              Left = 0
              Top = 0
              Width = 967
              Height = 425
              Align = alClient
              DefaultColWidth = 13
              DefaultRowHeight = 18
              RowCount = 22
              Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRowSelect]
              TabOrder = 0
              OnDrawCell = sgd_mm2DrawCell
              ColWidths = (
                8
                375
                181
                187
                186)
            end
            object Panel26: TPanel
              Left = 0
              Top = 425
              Width = 967
              Height = 25
              Align = alBottom
              BevelOuter = bvNone
              TabOrder = 1
              object Panel4: TPanel
                Left = 0
                Top = 0
                Width = 387
                Height = 25
                Align = alLeft
                BevelOuter = bvLowered
                Caption = #51088' '#44552' '#49688' '#51077' '#52509' '#44228
                Color = clSilver
                Font.Charset = HANGEUL_CHARSET
                Font.Color = clWindowText
                Font.Height = -13
                Font.Name = #44404#47548#52404
                Font.Style = [fsBold]
                ParentFont = False
                TabOrder = 0
              end
              object Panel5: TPanel
                Left = 387
                Top = 0
                Width = 182
                Height = 25
                Align = alLeft
                Alignment = taRightJustify
                BevelOuter = bvLowered
                Color = clSilver
                Font.Charset = HANGEUL_CHARSET
                Font.Color = clWindowText
                Font.Height = -13
                Font.Name = #44404#47548#52404
                Font.Style = [fsBold]
                ParentFont = False
                TabOrder = 1
              end
              object Panel6: TPanel
                Left = 569
                Top = 0
                Width = 187
                Height = 25
                Align = alLeft
                Alignment = taRightJustify
                BevelOuter = bvLowered
                Color = clSilver
                Font.Charset = HANGEUL_CHARSET
                Font.Color = clWindowText
                Font.Height = -13
                Font.Name = #44404#47548#52404
                Font.Style = [fsBold]
                ParentFont = False
                TabOrder = 2
              end
              object Panel7: TPanel
                Left = 756
                Top = 0
                Width = 188
                Height = 25
                Align = alLeft
                Alignment = taRightJustify
                BevelOuter = bvLowered
                Color = clSilver
                Font.Charset = HANGEUL_CHARSET
                Font.Color = clWindowText
                Font.Height = -13
                Font.Name = #44404#47548#52404
                Font.Style = [fsBold]
                ParentFont = False
                TabOrder = 3
              end
            end
          end
          object ts_MM_2: TTabSheet
            Caption = #51648#52636#54788#54889
            ImageIndex = 1
            object sgd_mm2: TStringGrid
              Left = 0
              Top = 0
              Width = 967
              Height = 425
              Align = alClient
              DefaultColWidth = 13
              DefaultRowHeight = 18
              RowCount = 22
              Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRowSelect]
              TabOrder = 0
              OnDrawCell = sgd_mm2DrawCell
              ColWidths = (
                8
                374
                187
                182
                186)
            end
            object Panel27: TPanel
              Left = 0
              Top = 425
              Width = 967
              Height = 25
              Align = alBottom
              TabOrder = 1
              object Panel9: TPanel
                Left = 1
                Top = 1
                Width = 385
                Height = 23
                Align = alLeft
                BevelOuter = bvLowered
                Caption = #51088' '#44552' '#51648' '#52636' '#52509' '#44228
                Color = clSilver
                Font.Charset = HANGEUL_CHARSET
                Font.Color = clWindowText
                Font.Height = -13
                Font.Name = #44404#47548#52404
                Font.Style = [fsBold]
                ParentFont = False
                TabOrder = 0
              end
              object Panel10: TPanel
                Left = 386
                Top = 1
                Width = 187
                Height = 23
                Align = alLeft
                Alignment = taRightJustify
                BevelOuter = bvLowered
                Color = clSilver
                Font.Charset = HANGEUL_CHARSET
                Font.Color = clWindowText
                Font.Height = -13
                Font.Name = #44404#47548#52404
                Font.Style = [fsBold]
                ParentFont = False
                TabOrder = 1
              end
              object Panel11: TPanel
                Left = 573
                Top = 1
                Width = 184
                Height = 23
                Align = alLeft
                Alignment = taRightJustify
                BevelOuter = bvLowered
                Color = clSilver
                Font.Charset = HANGEUL_CHARSET
                Font.Color = clWindowText
                Font.Height = -13
                Font.Name = #44404#47548#52404
                Font.Style = [fsBold]
                ParentFont = False
                TabOrder = 2
              end
              object Panel20: TPanel
                Left = 757
                Top = 1
                Width = 188
                Height = 23
                Align = alLeft
                Alignment = taRightJustify
                BevelOuter = bvLowered
                Color = clSilver
                Font.Charset = HANGEUL_CHARSET
                Font.Color = clWindowText
                Font.Height = -13
                Font.Name = #44404#47548#52404
                Font.Style = [fsBold]
                ParentFont = False
                TabOrder = 3
              end
            end
          end
        end
      end
    end
  end
  object Panel3: TPanel
    Left = 0
    Top = 559
    Width = 999
    Height = 42
    Align = alBottom
    TabOrder = 0
    object bbt_exit: TBitBtn
      Left = 876
      Top = 6
      Width = 90
      Height = 30
      Cursor = crHandPoint
      Caption = #51333#47308'(&X)'
      TabOrder = 0
      OnClick = bbt_exitClick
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
    object bbt_printDD: TBitBtn
      Left = 10
      Top = 6
      Width = 133
      Height = 30
      Caption = #49688#51648#51068#48372#52636#47141'(&P)'
      Enabled = False
      TabOrder = 1
      OnClick = bbt_printDDClick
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
    object bbt_printMM1: TBitBtn
      Left = 143
      Top = 6
      Width = 133
      Height = 30
      Caption = #49688#51648#50900#48372#52636#47141'(&B)'
      Enabled = False
      TabOrder = 2
      OnClick = bbt_printDDClick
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
    object bbt_printMM2: TBitBtn
      Left = 276
      Top = 6
      Width = 133
      Height = 30
      Caption = #51088#44552#45236#50669#52636#47141'(&O)'
      Enabled = False
      TabOrder = 3
      OnClick = bbt_printDDClick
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
    object bbt_Excel: TBitBtn
      Left = 409
      Top = 6
      Width = 112
      Height = 30
      Hint = 'EXCEL'#47196' '#51200#51109#54633#45768#45796'.'
      Caption = #50641#49472#51200#51109'(&E)'
      Enabled = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 4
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
    object bbt_print: TBitBtn
      Left = 522
      Top = 6
      Width = 139
      Height = 30
      Caption = #49688#51648#51068#48372#52636#47141'(&P)'
      Enabled = False
      TabOrder = 5
      Visible = False
      OnClick = bbt_printDDClick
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
  end
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 999
    Height = 36
    Align = alTop
    BevelOuter = bvNone
    TabOrder = 1
    object Label1: TLabel
      Left = 297
      Top = 11
      Width = 48
      Height = 12
      Caption = #44592#51456#51068#51088
    end
    object Label2: TLabel
      Left = 28
      Top = 11
      Width = 36
      Height = 12
      Caption = #49324#50629#51109
    end
    object lbl_dash: TLabel
      Left = 461
      Top = 11
      Width = 9
      Height = 15
      Caption = '~'
      Font.Charset = HANGEUL_CHARSET
      Font.Color = clWindowText
      Font.Height = -15
      Font.Name = #44404#47548#52404
      Font.Style = [fsBold]
      ParentFont = False
    end
    object ed_hospi: TEdit
      Left = 74
      Top = 8
      Width = 31
      Height = 20
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 0
      OnChange = ed_hospiChange
    end
    object combx_hospi: TComboBox
      Left = 105
      Top = 8
      Width = 163
      Height = 20
      Style = csDropDownList
      ImeName = #54620#44397#50612'('#54620#44544')'
      ItemHeight = 12
      TabOrder = 1
      OnChange = combx_hospiChange
    end
    object dtp_from_dte: TDateTimePicker
      Left = 357
      Top = 8
      Width = 102
      Height = 20
      Date = 36130.448076273150000000
      Time = 36130.448076273150000000
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 2
      OnChange = dtp_from_dteChange
    end
    object dtp_to_dte: TDateTimePicker
      Left = 472
      Top = 8
      Width = 102
      Height = 20
      Date = 36130.448076273150000000
      Time = 36130.448076273150000000
      ImeName = #54620#44397#50612'('#54620#44544')'
      TabOrder = 3
      OnChange = dtp_from_dteChange
    end
    object bbt_select: TBitBtn
      Left = 668
      Top = 4
      Width = 90
      Height = 29
      Caption = #51312#54924'(&F)'
      TabOrder = 4
      OnClick = bbt_selectClick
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
    object bbtnDateSelector: TBitBtn
      Left = 576
      Top = 8
      Width = 20
      Height = 20
      Hint = 'getSearchDateRange(DTPR1, DTPR2);'
      Caption = #9679#9679#9679
      Font.Charset = HANGEUL_CHARSET
      Font.Color = 4227327
      Font.Height = -4
      Font.Name = #44404#47548#52404
      Font.Style = []
      ParentFont = False
      TabOrder = 5
      OnClick = bbtnDateSelectorClick
    end
  end
  object pupMnu_Excel: TPopupMenu
    Left = 1038
    Top = 172
    object me_DD: TMenuItem
      Caption = #51088#44552#49688#51648' '#51068#48372
      OnClick = me_DDClick
    end
    object me_MM1: TMenuItem
      Caption = #51088#44552#49688#51648' '#50900#48372
      OnClick = me_MM1Click
    end
    object me_MM2: TMenuItem
      Caption = #51088#44552#49345#49464#45236#50669
      OnClick = me_MM2Click
    end
  end
end
