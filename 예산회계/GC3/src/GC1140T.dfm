object GC1140S: TGC1140S
  Left = 507
  Top = 211
  BorderStyle = bsSingle
  Caption = 'GC1140S  '#51068#51068#51032#47308#49688#51077#44208#51032#44288#47532
  ClientHeight = 606
  ClientWidth = 1013
  Color = clBtnFace
  Font.Charset = HANGEUL_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = #44404#47548#52404
  Font.Style = []
  FormStyle = fsMDIChild
  OldCreateOrder = False
  Position = poScreenCenter
  Visible = True
  OnClose = FormClose
  OnCreate = FormCreate
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 12
  object Panel3: TPanel
    Left = 0
    Top = 0
    Width = 1013
    Height = 606
    Align = alClient
    BevelInner = bvLowered
    BevelOuter = bvNone
    BorderWidth = 4
    TabOrder = 0
    object Panel1: TPanel
      Left = 5
      Top = 5
      Width = 1003
      Height = 46
      Align = alTop
      Caption = '  '
      TabOrder = 0
      object Label1: TLabel
        Left = 15
        Top = 18
        Width = 48
        Height = 12
        Caption = #49688#51077#51068#51088
      end
      object Label3: TLabel
        Left = 160
        Top = 16
        Width = 18
        Height = 12
        Caption = ' - '
      end
      object sbtn_select1: TSpeedButton
        Left = 544
        Top = 6
        Width = 147
        Height = 35
        GroupIndex = 1
        Caption = #44228#51221#44284#47785#48324
        Flat = True
        OnClick = sbtn_select1Click
      end
      object sbtn_select2: TSpeedButton
        Left = 697
        Top = 6
        Width = 147
        Height = 35
        GroupIndex = 1
        Caption = #51032#47308#49688#51061#44552' '#44208#51032#54637#47785#48324
        Flat = True
        OnClick = sbtn_select2Click
      end
      object sbtn_autoslip: TSpeedButton
        Left = 850
        Top = 6
        Width = 147
        Height = 35
        GroupIndex = 1
        Caption = #51032#47308#49688#51061' '#51088#46041#44208#51032
        Flat = True
        OnClick = sbtn_autoslipClick
      end
      object DTP1: TDateTimePicker
        Left = 70
        Top = 13
        Width = 93
        Height = 20
        Date = 36081.560772685200000000
        Time = 36081.560772685200000000
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        ParentFont = False
        TabOrder = 0
      end
      object DTP2: TDateTimePicker
        Left = 178
        Top = 13
        Width = 93
        Height = 20
        Date = 36081.560868055600000000
        Time = 36081.560868055600000000
        Font.Charset = HANGEUL_CHARSET
        Font.Color = clBlack
        Font.Height = -12
        Font.Name = #44404#47548#52404
        Font.Style = []
        ImeName = #54620#44397#50612'('#54620#44544')'
        ParentFont = False
        TabOrder = 1
      end
      object bbtnDateSelector: TBitBtn
        Left = 273
        Top = 13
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
        TabOrder = 2
        OnClick = bbtnDateSelectorClick
      end
    end
    object Panel2: TPanel
      Left = 5
      Top = 555
      Width = 1003
      Height = 46
      Align = alBottom
      Caption = '   '
      TabOrder = 1
      object bbt_Delete: TBitBtn
        Left = 4
        Top = 6
        Width = 165
        Height = 35
        Cursor = crHandPoint
        Hint = #49440#53469#54620' '#54168#51060#51648#44208#51032#49436#47484' '#49325#51228#54633#45768#45796'.'
        Caption = #51076#49884#51665#44228#45236#50669' '#49325#51228'(&D)'
        TabOrder = 0
        OnClick = bbt_DeleteClick
        Glyph.Data = {
          76010000424D7601000000000000760000002800000020000000100000000100
          04000000000000010000130B0000130B00001000000000000000000000000000
          800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
          3333333333333333FF3333333333333003333333333333377F33333333333307
          733333FFF333337773333C003333307733333777FF333777FFFFC0CC03330770
          000077777FF377777777C033C03077FFFFF077FF77F777FFFFF7CC00000F7777
          777077777777777777773CCCCC00000000003777777777777777333330030FFF
          FFF03333F77F7F3FF3F7333C0C030F00F0F03337777F7F77373733C03C030FFF
          FFF03377F77F7F3F333733C03C030F0FFFF03377F7737F733FF733C000330FFF
          0000337777F37F3F7777333CCC330F0F0FF0333777337F737F37333333330FFF
          0F03333333337FFF7F7333333333000000333333333377777733}
        NumGlyphs = 2
      end
      object bbt_exit: TBitBtn
        Left = 898
        Top = 6
        Width = 100
        Height = 35
        Cursor = crHandPoint
        Caption = #51333#47308'(&X)'
        TabOrder = 1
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
    end
    object Panel4: TPanel
      Left = 5
      Top = 51
      Width = 1003
      Height = 504
      Align = alClient
      BevelInner = bvLowered
      BorderWidth = 4
      TabOrder = 2
      object DBGrid2: TDBGrid
        Left = 6
        Top = 6
        Width = 991
        Height = 492
        Align = alClient
        BorderStyle = bsNone
        DataSource = DataSource2
        ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
        Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
        ReadOnly = True
        TabOrder = 1
        TitleFont.Charset = HANGEUL_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -12
        TitleFont.Name = #44404#47548#52404
        TitleFont.Style = []
        Columns = <
          item
            Expanded = False
            FieldName = #50808#47000' '#52264#48320
            Title.Alignment = taCenter
            Width = 116
            Visible = True
          end
          item
            Expanded = False
            FieldName = #51077#50896' '#52264#48320
            Title.Alignment = taCenter
            Width = 112
            Visible = True
          end
          item
            Expanded = False
            FieldName = #45824#48516#47448#47749
            Title.Alignment = taCenter
            Width = 141
            Visible = True
          end
          item
            Expanded = False
            FieldName = #51473#48516#47448#47749
            Title.Alignment = taCenter
            Width = 154
            Visible = True
          end
          item
            Expanded = False
            FieldName = #49548#48516#47448#47749
            Title.Alignment = taCenter
            Width = 181
            Visible = True
          end
          item
            Expanded = False
            FieldName = #51077#50896' '#45824#48320
            Title.Alignment = taCenter
            Width = 129
            Visible = True
          end
          item
            Expanded = False
            FieldName = #50808#47000' '#45824#48320
            Title.Alignment = taCenter
            Width = 119
            Visible = True
          end>
      end
      object DBGrid1: TDBGrid
        Left = 6
        Top = 6
        Width = 991
        Height = 492
        Align = alClient
        BorderStyle = bsNone
        DataSource = DataSource1
        ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
        Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit]
        ReadOnly = True
        TabOrder = 0
        TitleFont.Charset = HANGEUL_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -12
        TitleFont.Name = #44404#47548#52404
        TitleFont.Style = []
        OnDblClick = DBGrid1DblClick
        Columns = <
          item
            Expanded = False
            FieldName = #45216#51676
            Title.Alignment = taCenter
            Width = 79
            Visible = True
          end
          item
            Expanded = False
            FieldName = #44228#51221#44284#47785
            Title.Alignment = taCenter
            Width = 76
            Visible = True
          end
          item
            Expanded = False
            FieldName = #44228#51221#44284#47785#47749
            Title.Alignment = taCenter
            Width = 194
            Visible = True
          end
          item
            Expanded = False
            FieldName = #51201#50836
            Title.Alignment = taCenter
            Width = 361
            Visible = True
          end
          item
            Expanded = False
            FieldName = #52264#48320#44552#50529
            Title.Alignment = taCenter
            Width = 127
            Visible = True
          end
          item
            Expanded = False
            FieldName = #45824#48320#44552#50529
            Title.Alignment = taCenter
            Width = 111
            Visible = True
          end>
      end
      object Panel5: TPanel
        Left = 125
        Top = 92
        Width = 758
        Height = 308
        BorderWidth = 1
        TabOrder = 2
        object Panel6: TPanel
          Left = 2
          Top = 2
          Width = 754
          Height = 51
          Align = alTop
          BevelInner = bvLowered
          BevelOuter = bvNone
          BorderWidth = 4
          Font.Charset = HANGEUL_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = #44404#47548#52404
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 0
          object Panel7: TPanel
            Left = 449
            Top = 5
            Width = 300
            Height = 41
            Align = alRight
            BevelOuter = bvNone
            TabOrder = 0
            object Panel8: TPanel
              Left = 0
              Top = 20
              Width = 150
              Height = 21
              Align = alLeft
              Caption = #51077#50896
              TabOrder = 0
            end
            object Panel9: TPanel
              Left = 0
              Top = 0
              Width = 300
              Height = 20
              Align = alTop
              Caption = #45824#48320
              TabOrder = 1
            end
            object Panel10: TPanel
              Left = 150
              Top = 20
              Width = 150
              Height = 21
              Align = alClient
              Caption = #50808#47000
              TabOrder = 2
            end
          end
          object Panel11: TPanel
            Left = 305
            Top = 5
            Width = 144
            Height = 41
            Align = alClient
            Caption = #44228#51221#44284#47785
            TabOrder = 1
          end
          object Panel15: TPanel
            Left = 5
            Top = 5
            Width = 300
            Height = 41
            Align = alLeft
            BevelOuter = bvNone
            TabOrder = 2
            object Panel16: TPanel
              Left = 0
              Top = 20
              Width = 150
              Height = 21
              Align = alLeft
              Caption = #50808#47000
              TabOrder = 0
            end
            object Panel17: TPanel
              Left = 0
              Top = 0
              Width = 300
              Height = 20
              Align = alTop
              Caption = #52264#48320
              TabOrder = 1
            end
            object Panel18: TPanel
              Left = 150
              Top = 20
              Width = 150
              Height = 21
              Align = alClient
              Caption = #51077#50896
              TabOrder = 2
            end
          end
        end
        object Panel12: TPanel
          Left = 2
          Top = 53
          Width = 754
          Height = 35
          Align = alTop
          BevelInner = bvLowered
          BevelOuter = bvNone
          BorderWidth = 4
          TabOrder = 1
          object Panel13: TPanel
            Left = 449
            Top = 5
            Width = 300
            Height = 25
            Align = alRight
            BevelOuter = bvNone
            TabOrder = 0
            object Panel14: TPanel
              Left = 0
              Top = 0
              Width = 150
              Height = 25
              Align = alLeft
              TabOrder = 0
              DesignSize = (
                150
                25)
              object NumEdit3: TNumEdit
                Left = 3
                Top = 3
                Width = 144
                Height = 20
                Anchors = [akLeft, akTop, akRight, akBottom]
                AutoSize = False
                Color = clBtnFace
                ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
                TabOrder = 0
                Text = '                      0'
                DisplayFormat = '#,##0'
                ErrorMessage = '[No Text]'
              end
            end
            object Panel20: TPanel
              Left = 150
              Top = 0
              Width = 150
              Height = 25
              Align = alClient
              TabOrder = 1
              DesignSize = (
                150
                25)
              object NumEdit4: TNumEdit
                Left = 3
                Top = 3
                Width = 144
                Height = 20
                Anchors = [akLeft, akTop, akRight, akBottom]
                AutoSize = False
                Color = clBtnFace
                ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
                TabOrder = 0
                Text = '                      0'
                DisplayFormat = '#,##0'
                ErrorMessage = '[No Text]'
              end
            end
          end
          object Panel21: TPanel
            Left = 305
            Top = 5
            Width = 144
            Height = 25
            Align = alClient
            Caption = #54788#44552' '#48120#51077#44552
            TabOrder = 1
          end
          object Panel22: TPanel
            Left = 5
            Top = 5
            Width = 300
            Height = 25
            Align = alLeft
            BevelOuter = bvNone
            TabOrder = 2
            object Panel23: TPanel
              Left = 0
              Top = 0
              Width = 150
              Height = 25
              Align = alLeft
              TabOrder = 0
              DesignSize = (
                150
                25)
              object ne_233: TNumEdit
                Left = 3
                Top = 3
                Width = 144
                Height = 20
                Anchors = [akLeft, akTop, akRight, akBottom]
                AutoSize = False
                ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
                TabOrder = 0
                Text = '                      0'
                DisplayFormat = '#,##0'
                ErrorMessage = '[No Text]'
              end
            end
            object Panel25: TPanel
              Left = 150
              Top = 0
              Width = 150
              Height = 25
              Align = alClient
              TabOrder = 1
              DesignSize = (
                150
                25)
              object NumEdit2: TNumEdit
                Left = 3
                Top = 3
                Width = 144
                Height = 20
                Anchors = [akLeft, akTop, akRight, akBottom]
                AutoSize = False
                Color = clBtnFace
                ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
                TabOrder = 0
                Text = '                      0'
                DisplayFormat = '#,##0'
                ErrorMessage = '[No Text]'
              end
            end
          end
        end
        object Panel19: TPanel
          Left = 2
          Top = 88
          Width = 754
          Height = 35
          Align = alTop
          BevelInner = bvLowered
          BevelOuter = bvNone
          BorderWidth = 4
          TabOrder = 2
          object Panel24: TPanel
            Left = 449
            Top = 5
            Width = 300
            Height = 25
            Align = alRight
            BevelOuter = bvNone
            TabOrder = 0
            object Panel26: TPanel
              Left = 0
              Top = 0
              Width = 150
              Height = 25
              Align = alLeft
              TabOrder = 0
              DesignSize = (
                150
                25)
              object NumEdit5: TNumEdit
                Left = 3
                Top = 3
                Width = 144
                Height = 20
                Anchors = [akLeft, akTop, akRight, akBottom]
                AutoSize = False
                Color = clBtnFace
                ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
                TabOrder = 0
                Text = '                      0'
                DisplayFormat = '#,##0'
                ErrorMessage = '[No Text]'
              end
            end
            object Panel27: TPanel
              Left = 150
              Top = 0
              Width = 150
              Height = 25
              Align = alClient
              TabOrder = 1
              DesignSize = (
                150
                25)
              object ne_234: TNumEdit
                Left = 3
                Top = 3
                Width = 144
                Height = 20
                Anchors = [akLeft, akTop, akRight, akBottom]
                AutoSize = False
                ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
                TabOrder = 0
                Text = '                      0'
                DisplayFormat = '#,##0'
                ErrorMessage = '[No Text]'
              end
            end
          end
          object Panel28: TPanel
            Left = 305
            Top = 5
            Width = 144
            Height = 25
            Align = alClient
            Caption = #48120#51077#44552#48516' '#51221#47532
            TabOrder = 1
          end
          object Panel29: TPanel
            Left = 5
            Top = 5
            Width = 300
            Height = 25
            Align = alLeft
            BevelOuter = bvNone
            TabOrder = 2
            object Panel30: TPanel
              Left = 0
              Top = 0
              Width = 150
              Height = 25
              Align = alLeft
              TabOrder = 0
              DesignSize = (
                150
                25)
              object NumEdit7: TNumEdit
                Left = 3
                Top = 3
                Width = 144
                Height = 20
                Anchors = [akLeft, akTop, akRight, akBottom]
                AutoSize = False
                Color = clBtnFace
                ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
                TabOrder = 0
                Text = '                      0'
                DisplayFormat = '#,##0'
                ErrorMessage = '[No Text]'
              end
            end
            object Panel31: TPanel
              Left = 150
              Top = 0
              Width = 150
              Height = 25
              Align = alClient
              TabOrder = 1
              DesignSize = (
                150
                25)
              object NumEdit8: TNumEdit
                Left = 3
                Top = 3
                Width = 144
                Height = 20
                Anchors = [akLeft, akTop, akRight, akBottom]
                AutoSize = False
                Color = clBtnFace
                ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
                TabOrder = 0
                Text = '                      0'
                DisplayFormat = '#,##0'
                ErrorMessage = '[No Text]'
              end
            end
          end
        end
        object Panel32: TPanel
          Left = 2
          Top = 123
          Width = 754
          Height = 35
          Align = alTop
          BevelInner = bvLowered
          BevelOuter = bvNone
          BorderWidth = 4
          TabOrder = 3
          object Panel33: TPanel
            Left = 449
            Top = 5
            Width = 300
            Height = 25
            Align = alRight
            BevelOuter = bvNone
            TabOrder = 0
            object Panel34: TPanel
              Left = 0
              Top = 0
              Width = 150
              Height = 25
              Align = alLeft
              TabOrder = 0
              DesignSize = (
                150
                25)
              object NumEdit9: TNumEdit
                Left = 3
                Top = 3
                Width = 144
                Height = 20
                Anchors = [akLeft, akTop, akRight, akBottom]
                AutoSize = False
                Color = clBtnFace
                ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
                TabOrder = 0
                Text = '                      0'
                DisplayFormat = '#,##0'
                ErrorMessage = '[No Text]'
              end
            end
            object Panel35: TPanel
              Left = 150
              Top = 0
              Width = 150
              Height = 25
              Align = alClient
              TabOrder = 1
              DesignSize = (
                150
                25)
              object ne_235: TNumEdit
                Left = 3
                Top = 3
                Width = 144
                Height = 20
                Anchors = [akLeft, akTop, akRight, akBottom]
                AutoSize = False
                ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
                TabOrder = 0
                Text = '                      0'
                DisplayFormat = '#,##0'
                ErrorMessage = '[No Text]'
              end
            end
          end
          object Panel36: TPanel
            Left = 305
            Top = 5
            Width = 144
            Height = 25
            Align = alClient
            Caption = #44284#45796' '#51077#44552
            TabOrder = 1
          end
          object Panel37: TPanel
            Left = 5
            Top = 5
            Width = 300
            Height = 25
            Align = alLeft
            BevelOuter = bvNone
            TabOrder = 2
            object Panel38: TPanel
              Left = 0
              Top = 0
              Width = 150
              Height = 25
              Align = alLeft
              TabOrder = 0
              DesignSize = (
                150
                25)
              object NumEdit11: TNumEdit
                Left = 3
                Top = 3
                Width = 144
                Height = 20
                Anchors = [akLeft, akTop, akRight, akBottom]
                AutoSize = False
                Color = clBtnFace
                ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
                TabOrder = 0
                Text = '                      0'
                DisplayFormat = '#,##0'
                ErrorMessage = '[No Text]'
              end
            end
            object Panel39: TPanel
              Left = 150
              Top = 0
              Width = 150
              Height = 25
              Align = alClient
              TabOrder = 1
              DesignSize = (
                150
                25)
              object NumEdit12: TNumEdit
                Left = 3
                Top = 3
                Width = 144
                Height = 20
                Anchors = [akLeft, akTop, akRight, akBottom]
                AutoSize = False
                Color = clBtnFace
                ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
                TabOrder = 0
                Text = '                      0'
                DisplayFormat = '#,##0'
                ErrorMessage = '[No Text]'
              end
            end
          end
        end
        object Panel40: TPanel
          Left = 2
          Top = 158
          Width = 754
          Height = 35
          Align = alTop
          BevelInner = bvLowered
          BevelOuter = bvNone
          BorderWidth = 4
          TabOrder = 4
          object Panel41: TPanel
            Left = 449
            Top = 5
            Width = 300
            Height = 25
            Align = alRight
            BevelOuter = bvNone
            TabOrder = 0
            object Panel42: TPanel
              Left = 0
              Top = 0
              Width = 150
              Height = 25
              Align = alLeft
              TabOrder = 0
              DesignSize = (
                150
                25)
              object NumEdit13: TNumEdit
                Left = 3
                Top = 3
                Width = 144
                Height = 20
                Anchors = [akLeft, akTop, akRight, akBottom]
                AutoSize = False
                Color = clBtnFace
                ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
                TabOrder = 0
                Text = '                      0'
                DisplayFormat = '#,##0'
                ErrorMessage = '[No Text]'
              end
            end
            object Panel43: TPanel
              Left = 150
              Top = 0
              Width = 150
              Height = 25
              Align = alClient
              TabOrder = 1
              DesignSize = (
                150
                25)
              object NumEdit14: TNumEdit
                Left = 3
                Top = 3
                Width = 144
                Height = 20
                Anchors = [akLeft, akTop, akRight, akBottom]
                AutoSize = False
                Color = clBtnFace
                ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
                TabOrder = 0
                Text = '                      0'
                DisplayFormat = '#,##0'
                ErrorMessage = '[No Text]'
              end
            end
          end
          object Panel44: TPanel
            Left = 305
            Top = 5
            Width = 144
            Height = 25
            Align = alClient
            Caption = #44284#45796#51077#44552#48516' '#51221#47532
            TabOrder = 1
          end
          object Panel45: TPanel
            Left = 5
            Top = 5
            Width = 300
            Height = 25
            Align = alLeft
            BevelOuter = bvNone
            TabOrder = 2
            object Panel46: TPanel
              Left = 0
              Top = 0
              Width = 150
              Height = 25
              Align = alLeft
              TabOrder = 0
              DesignSize = (
                150
                25)
              object ne_236: TNumEdit
                Left = 3
                Top = 3
                Width = 144
                Height = 20
                Anchors = [akLeft, akTop, akRight, akBottom]
                AutoSize = False
                ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
                TabOrder = 0
                Text = '                      0'
                DisplayFormat = '#,##0'
                ErrorMessage = '[No Text]'
              end
            end
            object Panel47: TPanel
              Left = 150
              Top = 0
              Width = 150
              Height = 25
              Align = alClient
              TabOrder = 1
              DesignSize = (
                150
                25)
              object NumEdit16: TNumEdit
                Left = 3
                Top = 3
                Width = 144
                Height = 20
                Anchors = [akLeft, akTop, akRight, akBottom]
                AutoSize = False
                Color = clBtnFace
                ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
                TabOrder = 0
                Text = '                      0'
                DisplayFormat = '#,##0'
                ErrorMessage = '[No Text]'
              end
            end
          end
        end
        object Panel48: TPanel
          Left = 2
          Top = 193
          Width = 754
          Height = 35
          Align = alTop
          BevelInner = bvLowered
          BevelOuter = bvNone
          BorderWidth = 4
          TabOrder = 5
          object Panel49: TPanel
            Left = 449
            Top = 5
            Width = 300
            Height = 25
            Align = alRight
            BevelOuter = bvNone
            TabOrder = 0
            object Panel50: TPanel
              Left = 0
              Top = 0
              Width = 150
              Height = 25
              Align = alLeft
              TabOrder = 0
              DesignSize = (
                150
                25)
              object ne_238: TNumEdit
                Left = 3
                Top = 3
                Width = 144
                Height = 20
                Anchors = [akLeft, akTop, akRight, akBottom]
                AutoSize = False
                ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
                TabOrder = 0
                Text = '                      0'
                DisplayFormat = '#,##0'
                ErrorMessage = '[No Text]'
              end
            end
            object Panel51: TPanel
              Left = 150
              Top = 0
              Width = 150
              Height = 25
              Align = alClient
              TabOrder = 1
              DesignSize = (
                150
                25)
              object ne_239: TNumEdit
                Left = 3
                Top = 3
                Width = 144
                Height = 20
                Anchors = [akLeft, akTop, akRight, akBottom]
                AutoSize = False
                ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
                TabOrder = 0
                Text = '                      0'
                DisplayFormat = '#,##0'
                ErrorMessage = '[No Text]'
              end
            end
          end
          object Panel52: TPanel
            Left = 305
            Top = 5
            Width = 144
            Height = 25
            Align = alClient
            Caption = #52852#46300#48120#49688#44552' '#54924#51077
            TabOrder = 1
          end
          object Panel53: TPanel
            Left = 5
            Top = 5
            Width = 300
            Height = 25
            Align = alLeft
            BevelOuter = bvNone
            TabOrder = 2
            object Panel54: TPanel
              Left = 0
              Top = 0
              Width = 150
              Height = 25
              Align = alLeft
              TabOrder = 0
              DesignSize = (
                150
                25)
              object NumEdit19: TNumEdit
                Left = 3
                Top = 3
                Width = 144
                Height = 20
                Anchors = [akLeft, akTop, akRight, akBottom]
                AutoSize = False
                Color = clBtnFace
                ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
                TabOrder = 0
                Text = '                      0'
                DisplayFormat = '#,##0'
                ErrorMessage = '[No Text]'
              end
            end
            object Panel55: TPanel
              Left = 150
              Top = 0
              Width = 150
              Height = 25
              Align = alClient
              TabOrder = 1
              DesignSize = (
                150
                25)
              object NumEdit20: TNumEdit
                Left = 3
                Top = 3
                Width = 144
                Height = 20
                Anchors = [akLeft, akTop, akRight, akBottom]
                AutoSize = False
                Color = clBtnFace
                ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
                TabOrder = 0
                Text = '                      0'
                DisplayFormat = '#,##0'
                ErrorMessage = '[No Text]'
              end
            end
          end
        end
        object Panel56: TPanel
          Left = 2
          Top = 228
          Width = 754
          Height = 35
          Align = alTop
          BevelInner = bvLowered
          BevelOuter = bvNone
          BorderWidth = 4
          TabOrder = 6
          object Panel57: TPanel
            Left = 449
            Top = 5
            Width = 300
            Height = 25
            Align = alRight
            BevelOuter = bvNone
            TabOrder = 0
            object Panel58: TPanel
              Left = 0
              Top = 0
              Width = 150
              Height = 25
              Align = alLeft
              TabOrder = 0
              DesignSize = (
                150
                25)
              object NumEdit21: TNumEdit
                Left = 3
                Top = 3
                Width = 144
                Height = 20
                Anchors = [akLeft, akTop, akRight, akBottom]
                AutoSize = False
                Color = clBtnFace
                ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
                TabOrder = 0
                Text = '                      0'
                DisplayFormat = '#,##0'
                ErrorMessage = '[No Text]'
              end
            end
            object Panel59: TPanel
              Left = 150
              Top = 0
              Width = 150
              Height = 25
              Align = alClient
              TabOrder = 1
              DesignSize = (
                150
                25)
              object NumEdit22: TNumEdit
                Left = 3
                Top = 3
                Width = 144
                Height = 20
                Anchors = [akLeft, akTop, akRight, akBottom]
                AutoSize = False
                Color = clBtnFace
                ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
                TabOrder = 0
                Text = '                      0'
                DisplayFormat = '#,##0'
                ErrorMessage = '[No Text]'
              end
            end
          end
          object Panel60: TPanel
            Left = 305
            Top = 5
            Width = 144
            Height = 25
            Align = alClient
            Caption = #49888#50857#52852#46300' '#49688#49688#47308
            TabOrder = 1
          end
          object Panel61: TPanel
            Left = 5
            Top = 5
            Width = 300
            Height = 25
            Align = alLeft
            BevelOuter = bvNone
            TabOrder = 2
            object Panel62: TPanel
              Left = 0
              Top = 0
              Width = 150
              Height = 25
              Align = alLeft
              TabOrder = 0
              DesignSize = (
                150
                25)
              object ne_240: TNumEdit
                Left = 3
                Top = 3
                Width = 144
                Height = 20
                Anchors = [akLeft, akTop, akRight, akBottom]
                AutoSize = False
                ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
                TabOrder = 0
                Text = '                      0'
                DisplayFormat = '#,##0'
                ErrorMessage = '[No Text]'
              end
            end
            object Panel63: TPanel
              Left = 150
              Top = 0
              Width = 150
              Height = 25
              Align = alClient
              TabOrder = 1
              DesignSize = (
                150
                25)
              object ne_241: TNumEdit
                Left = 3
                Top = 3
                Width = 144
                Height = 20
                Anchors = [akLeft, akTop, akRight, akBottom]
                AutoSize = False
                ImeName = #54620#44397#50612' '#51077#47141' '#49884#49828#53596' (IME 2000)'
                TabOrder = 0
                Text = '                      0'
                DisplayFormat = '#,##0'
                ErrorMessage = '[No Text]'
              end
            end
          end
        end
        object Panel64: TPanel
          Left = 2
          Top = 266
          Width = 754
          Height = 40
          Align = alBottom
          BevelOuter = bvNone
          TabOrder = 7
          object Label2: TLabel
            Left = 22
            Top = 10
            Width = 48
            Height = 12
            Caption = #52376#47532#51068#51088
          end
          object bbt_trs: TBitBtn
            Left = 298
            Top = 0
            Width = 159
            Height = 35
            Hint = #49440#53469#54620' '#54168#51060#51648#51221#48372#47484' '#44208#51032#49436#47196' '#51200#51109#54633#45768#45796'.'
            Caption = #51200#51109'(&S)'
            ParentShowHint = False
            ShowHint = True
            TabOrder = 0
            OnClick = bbt_trsClick
            Glyph.Data = {
              76010000424D7601000000000000760000002800000020000000100000000100
              04000000000000010000120B0000120B00001000000000000000000000000000
              800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
              FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
              333333FFFFFFFFFFFFF33000077777770033377777777777773F000007888888
              00037F3337F3FF37F37F00000780088800037F3337F77F37F37F000007800888
              00037F3337F77FF7F37F00000788888800037F3337777777337F000000000000
              00037F3FFFFFFFFFFF7F00000000000000037F77777777777F7F000FFFFFFFFF
              00037F7F333333337F7F000FFFFFFFFF00037F7F333333337F7F000FFFFFFFFF
              00037F7F333333337F7F000FFFFFFFFF00037F7F333333337F7F000FFFFFFFFF
              00037F7F333333337F7F000FFFFFFFFF07037F7F33333333777F000FFFFFFFFF
              0003737FFFFFFFFF7F7330099999999900333777777777777733}
            NumGlyphs = 2
          end
          object dtp_work: TDateTimePicker
            Left = 81
            Top = 6
            Width = 93
            Height = 20
            Date = 36081.560868055600000000
            Time = 36081.560868055600000000
            Font.Charset = HANGEUL_CHARSET
            Font.Color = clBlack
            Font.Height = -12
            Font.Name = #44404#47548#52404
            Font.Style = []
            ImeName = #54620#44397#50612'('#54620#44544')'
            ParentFont = False
            TabOrder = 1
          end
          object bbtn_Save: TBitBtn
            Left = 590
            Top = 0
            Width = 159
            Height = 35
            Hint = #49440#53469#54620' '#54168#51060#51648#51221#48372#47484' '#44208#51032#49436#47196' '#51200#51109#54633#45768#45796'.'
            Caption = #51088#46041#44208#51032
            ParentShowHint = False
            ShowHint = True
            TabOrder = 2
            OnClick = bbtn_SaveClick
            Glyph.Data = {
              76010000424D7601000000000000760000002800000020000000100000000100
              04000000000000010000120B0000120B00001000000000000000000000000000
              800000800000008080008000000080008000808000007F7F7F00BFBFBF000000
              FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
              333333FFFFFFFFFFFFF33000077777770033377777777777773F000007888888
              00037F3337F3FF37F37F00000780088800037F3337F77F37F37F000007800888
              00037F3337F77FF7F37F00000788888800037F3337777777337F000000000000
              00037F3FFFFFFFFFFF7F00000000000000037F77777777777F7F000FFFFFFFFF
              00037F7F333333337F7F000FFFFFFFFF00037F7F333333337F7F000FFFFFFFFF
              00037F7F333333337F7F000FFFFFFFFF00037F7F333333337F7F000FFFFFFFFF
              00037F7F333333337F7F000FFFFFFFFF07037F7F33333333777F000FFFFFFFFF
              0003737FFFFFFFFF7F7330099999999900333777777777777733}
            NumGlyphs = 2
          end
        end
      end
    end
  end
  object DataSource1: TDataSource
    DataSet = ADOQuery1
    Left = 195
    Top = 107
  end
  object ADOQuery1: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    CursorType = ctOpenForwardOnly
    LockType = ltReadOnly
    CommandTimeout = 3600
    Parameters = <>
    SQL.Strings = (
      ' SELECT       a.SEQNO as ['#51068#47144#48264#54840'],'
      '              a.RCPDATE as ['#45216#51676'],'
      '              c.ACCT_CD as ['#44228#51221#44284#47785'],'
      '              t.ACCT_NM as ['#44228#51221#44284#47785#47749'],'
      '              c.REMARK as ['#51201#50836'],'
      
        '              sum(case when (c.CDYN = '#39'D'#39' and sign(a.MONEY) > 0)' +
        ' or (c.CDYN = '#39'C'#39' and sign(a.MONEY) < 0) then a.MONEY else 0 end' +
        ') as ['#52264#48320#44552#50529'], --D_MONY'
      
        '              sum(case when (c.CDYN = '#39'D'#39' and sign(a.MONEY) < 0)' +
        ' or (c.CDYN = '#39'C'#39' and sign(a.MONEY) > 0) then a.MONEY else 0 end' +
        ') as ['#45824#48320#44552#50529']  --C_MONY'
      '          from mis..GCOCSSLP a, mis..GCOCSTXT c, mis..GCCACCTT t'
      '          where a.SEQNO = c.SEQNO'
      '            and c.ACCT_CD = t.ACCT_CD'
      '            and 1=0'
      
        '          group by a.SEQNO, a.RCPDATE, c.ACCT_CD, t.ACCT_NM, c.R' +
        'EMARK'
      '          order by 1')
    Left = 111
    Top = 110
    object ADOQuery1DSDesigner: TIntegerField
      FieldName = #51068#47144#48264#54840
    end
    object ADOQuery1DSDesigner2: TStringField
      FieldName = #45216#51676
      EditMask = '####-##-##;0;'
      Size = 8
    end
    object ADOQuery1DSDesigner3: TStringField
      FieldName = #44228#51221#44284#47785
      Size = 9
    end
    object ADOQuery1DSDesigner4: TStringField
      FieldName = #44228#51221#44284#47785#47749
      Size = 100
    end
    object ADOQuery1DSDesigner5: TStringField
      FieldName = #51201#50836
      Size = 150
    end
    object ADOQuery1DSDesigner6: TBCDField
      FieldName = #52264#48320#44552#50529
      DisplayFormat = '#,##0'
      EditFormat = '0'
      Precision = 32
      Size = 2
    end
    object ADOQuery1DSDesigner7: TBCDField
      FieldName = #45824#48320#44552#50529
      DisplayFormat = '#,##0'
      EditFormat = '0'
      Precision = 32
      Size = 2
    end
  end
  object ADOQuery2: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    CursorType = ctOpenForwardOnly
    LockType = ltReadOnly
    CommandTimeout = 3600
    Parameters = <>
    SQL.Strings = (
      '        SELECT'
      '              a.RCPDATE as ['#45216#51676'],'
      
        '              sum(case when (a.OUTIN = '#39'O'#39') and ((c.CDYN = '#39'D'#39' a' +
        'nd sign(a.MONEY) > 0) or (c.CDYN = '#39'C'#39' and sign(a.MONEY) < 0)) t' +
        'hen a.MONEY else 0 end) as ['#50808#47000' '#52264#48320'], -- O_D_MONY,'
      
        '              sum(case when (a.OUTIN = '#39'I'#39') and ((c.CDYN = '#39'D'#39' a' +
        'nd sign(a.MONEY) > 0) or (c.CDYN = '#39'C'#39' and sign(a.MONEY) < 0)) t' +
        'hen a.MONEY else 0 end) as ['#51077#50896' '#52264#48320'], -- I_D_MONY,'
      '              c.GRPCD as ['#45824#48516#47448'],'
      '              c.GRPNM as ['#45824#48516#47448#47749'],'
      '              c.MIDCD as ['#51473#48516#47448'],'
      '              c.MIDNM as ['#51473#48516#47448#47749'],'
      '              c.ITMCD as ['#49548#48516#47448'],'
      '              c.ITMNM as ['#49548#48516#47448#47749'],'
      
        '              sum(case when (a.OUTIN = '#39'I'#39') and ((c.CDYN = '#39'D'#39' a' +
        'nd sign(a.MONEY) < 0) or (c.CDYN = '#39'C'#39' and sign(a.MONEY) > 0)) t' +
        'hen a.MONEY else 0 end) as ['#51077#50896' '#45824#48320'], -- I_C_MONY,'
      
        '              sum(case when (a.OUTIN = '#39'O'#39') and ((c.CDYN = '#39'D'#39' a' +
        'nd sign(a.MONEY) < 0) or (c.CDYN = '#39'C'#39' and sign(a.MONEY) > 0)) t' +
        'hen a.MONEY else 0 end) as ['#50808#47000' '#45824#48320'] -- O_C_MONY'
      '          from mis..GCOCSSLP a, mis..GCOCSTXT c'
      '          where a.SEQNO = c.SEQNO'
      '            and 1=0'
      
        '          group by a.RCPDATE, c.GRPCD, c.GRPNM, c.MIDCD, c.MIDNM' +
        ', c.ITMCD, c.ITMNM'
      '')
    Left = 110
    Top = 178
    object ADOQuery2DSDesigner: TStringField
      FieldName = #45216#51676
      Size = 8
    end
    object ADOQuery2DSDesigner2: TBCDField
      FieldName = #50808#47000' '#52264#48320
      DisplayFormat = '#,##0'
      EditFormat = '0'
      Precision = 32
      Size = 2
    end
    object ADOQuery2DSDesigner3: TBCDField
      FieldName = #51077#50896' '#52264#48320
      DisplayFormat = '#,##0'
      EditFormat = '0'
      Precision = 32
      Size = 2
    end
    object ADOQuery2DSDesigner4: TStringField
      FieldName = #45824#48516#47448
      Size = 2
    end
    object ADOQuery2DSDesigner5: TStringField
      FieldName = #45824#48516#47448#47749
      Size = 50
    end
    object ADOQuery2DSDesigner6: TStringField
      FieldName = #51473#48516#47448
      Size = 2
    end
    object ADOQuery2DSDesigner7: TStringField
      FieldName = #51473#48516#47448#47749
      Size = 50
    end
    object ADOQuery2DSDesigner8: TStringField
      FieldName = #49548#48516#47448
      Size = 2
    end
    object ADOQuery2DSDesigner9: TStringField
      FieldName = #49548#48516#47448#47749
      Size = 50
    end
    object ADOQuery2DSDesigner10: TBCDField
      FieldName = #51077#50896' '#45824#48320
      DisplayFormat = '#,##0'
      EditFormat = '0'
      Precision = 32
      Size = 2
    end
    object ADOQuery2DSDesigner11: TBCDField
      FieldName = #50808#47000' '#45824#48320
      DisplayFormat = '#,##0'
      EditFormat = '0'
      Precision = 32
      Size = 2
    end
  end
  object DataSource2: TDataSource
    DataSet = ADOQuery2
    Left = 191
    Top = 171
  end
  object ADOCommand1: TADOCommand
    Connection = GCCmnDMS.ADOConnection1
    Parameters = <>
    Left = 278
    Top = 103
  end
  object CDSetACCNO: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    Parameters = <
      item
        Name = 'iBNK_CD'
        Size = -1
        Value = Null
      end
      item
        Name = 'iFUNDS_KND_CD'
        Size = -1
        Value = Null
      end
      item
        Name = 'iACCT_CD'
        Size = -1
        Value = Null
      end
      item
        Name = 'iACCNO'
        Size = -1
        Value = Null
      end>
    SQL.Strings = (
      ' select DISTINCT ACCNO,'
      ' '#9'    BNK_CD,'
      ' '#9'    SEQNO'#9
      '   from GCMSVMBT'
      '  where BNK_CD LIKE :iBNK_CD + '#39'%'#39
      #9'and FUNDS_KND_CD LIKE :iFUNDS_KND_CD + '#39'%'#39
      #9'and ACCT_CD LIKE :iACCT_CD + '#39'%'#39
      #9'and ACCNO LIKE :iACCNO + '#39'%'#39)
    Left = 338
    Top = 103
  end
  object ADOQuery3: TADOQuery
    Connection = GCCmnDMS.ADOConnection1
    Parameters = <>
    Left = 110
    Top = 265
  end
end
